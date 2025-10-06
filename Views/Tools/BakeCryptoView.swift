import SwiftUI
import CryptoKit


struct BakeCryptoView: View {
    @Environment(\.dismiss) var dismiss
    @Environment(\.colorScheme) var colorScheme
    @State private var inputText: String = ""
    @State private var outputText: String = ""
    @State private var recipe: [RecipeStep] = [
        RecipeStep(tool: .encodeBase64, settings: RecipeSettings())
    ]
    
    var body: some View {
        VStack(spacing: 0) {
            toolbarView
            ScrollView {
                VStack(spacing: 16) {
                    recipeStepsView
                    inputSectionView
                    outputSectionView
                }
                .padding()
            }
        }
        .navigationTitle("Bake Crypto")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button("Done") { dismiss() }
            }
        }
    }
    
    private var toolbarView: some View {
        HStack(spacing: 12) {
            Button(action: executeRecipe) {
                HStack {
                    Image(systemName: "play.fill")
                    Text("Bake")
                }
                .padding(.horizontal, 12)
                .padding(.vertical, 6)
            }
            .buttonStyle(.borderedProminent)
            
            Button(action: { inputText = "" }) {
                Image(systemName: "trash")
            }
            .buttonStyle(.bordered)
            
            if !outputText.isEmpty {
                Button(action: copyToClipboard) {
                    Image(systemName: "doc.on.doc")
                }
                .buttonStyle(.bordered)
            }
            
            Spacer()
            
            Button(action: addRecipeStep) {
                Image(systemName: "plus")
            }
            .buttonStyle(.bordered)
        }
        .padding()
        .background(Color(.systemBackground))
    }
    
    private var recipeStepsView: some View {
        ForEach(recipe.indices, id: \.self) { index in
            RecipeStepView(
                step: $recipe[index],
                onDelete: { deleteStep(at: index) }
            )
        }
    }
    
    private var inputSectionView: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Input")
                .font(.headline)
            TextEditor(text: $inputText)
                .frame(minHeight: 100)
                .padding(8)
                .background(Color(.systemGray6))
                .cornerRadius(10)
        }
    }
    
    private var outputSectionView: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Output")
                .font(.headline)
            TextEditor(text: .constant(outputText))
                .frame(minHeight: 100)
                .padding(8)
                .background(Color(.systemGray6))
                .cornerRadius(10)
                .disabled(true)
        }
    }
    
    private func addRecipeStep() {
        recipe.append(RecipeStep(tool: .encodeBase64, settings: RecipeSettings()))
    }
    
    private func deleteStep(at index: Int) {
        recipe.remove(at: index)
    }
    
    private func copyToClipboard() {
        UIPasteboard.general.string = outputText
    }
    
    private func executeRecipe() {
        var currentText = inputText
        for step in recipe {
            currentText = bakeCrypto(tool: step.tool, input: currentText, settings: step.settings)
        }
        outputText = currentText
    }
}
