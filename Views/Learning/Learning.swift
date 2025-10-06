import SwiftUI

/* use AI to process text to make the information concise and accurate. AI helps detect information that may have errors or does not comply with cybersecurity guidelines, allowing the app to provide more reliable and quality information. */

@MainActor
final class CategoriesStore: ObservableObject {
    @Published private(set) var categories: [any CategoryType]
    
    init() {
        self.categories = Self.createCategories()
    }
    
    private static func createCategories() -> [any CategoryType] {
        [
            Category(
                title: "Introduction",
                image: "shield",
                description: "Learning for CyberSecurity",
                color: .blue,
                topics: [
                    Topic(
                        title: "What is CyberSecurity",
                        difficulty: .beginner,
                        learningContent: [
                            LearningContent(
                                title: "CyberSecurity is",
                                content: "CyberSecurity involves protecting systems, networks, and data from cyber threats such as viruses, malware, and unauthorized access by malicious actors. Cybersecurity teams are typically categorized into three main groups: Red Team, Blue Team, and Purple Team.",
                                examples: [],
                                quiz: Quiz(
                                    questions: [
                                        QuizQuestion(
                                            question: "Which of the following is NOT considered a cyber threat?",
                                            options: [
                                                "Viruses",
                                                "Malware",
                                                "Firewalls",
                                                "Unauthorized access"
                                            ],
                                            correctAnswer: 2,
                                            explanation: "Firewalls are not a Cyber Threat because they are a security tool, not an attack method"
                                        )
                                    ]
                                )
                            )
                        ]
                    ),
                    Topic(
                        title: "What are Security Teams?",
                        difficulty: .beginner,
                        learningContent: [
                            LearningContent(
                                title: "Security Teams are",
                                content: "Security Teams are specialized groups within cybersecurity that work together to protect organizations. Each team has a specific role in maintaining security.",
                                examples: [
                                    Example(
                                        title: "Teams",
                                        description: "There are three main types of security teams in cybersecurity",
                                        subTopic: "Red Team – Ethical hackers who simulate attacks to test defenses.\nBlue Team – Defenders who protect and monitor systems.\nPurple Team – Bridges communication between Red and Blue teams to improve security."
                                    )
                                ],
                                quiz: Quiz(
                                    questions: [
                                        QuizQuestion(
                                            question: "What is the main difference between Red and Blue Teams?",
                                            options: [
                                                "Red Teams attack to test security, while Blue Teams defend systems",
                                                "Red Teams manage networks, while Blue Teams write code",
                                                "Red Teams work externally, while Blue Teams are always internal",
                                                "There is no difference between them"
                                            ],
                                            correctAnswer: 0,
                                            explanation: "Red Teams simulate attacks to find vulnerabilities, while Blue Teams focus on defending and protecting systems"
                                        )
                                    ]
                                )
                            )
                        ]
                    ),
                    Topic(
                        title: "What is The Hat?",
                        difficulty: .beginner,
                        learningContent: [
                            LearningContent(
                                title: "The Hat is",
                                content: "In Cybersecurity, 'The Hat' refers to different types of hackers categorized by their intent and ethics.",
                                examples: [
                                    Example(
                                        title: "Hat Types",
                                        description: "Hackers are typically classified into three categories based on their intent and ethics",
                                        subTopic: "White Hat – Ethical hackers who enhance security.\nBlack Hat – Malicious hackers who exploit systems for personal gain.\nGray Hat – hacks into systems without permission but doesn’t have malicious intent. They often find vulnerabilities and may report them."
                                    )
                                ],
                                quiz: Quiz(
                                    questions: [
                                        QuizQuestion(
                                            question: "Which type of hacker operates ethically to improve security?",
                                            options: [
                                                "Black Hat",
                                                "Red Hat",
                                                "Gray Hat",
                                                "White Hat"
                                            ],
                                            correctAnswer: 3,
                                            explanation: "White Hat hackers are ethical security experts who help strengthen cybersecurity"
                                        )
                                    ]
                                )
                            )
                        ]
                    ),
                    Topic(
                        title: "Key Skills in Cybersecurity",
                        difficulty: .beginner,
                        learningContent: [
                            LearningContent(
                                title: "Essential Cybersecurity Skills",
                                content: "Cybersecurity requires technical skills, problem-solving, and ethical awareness, including knowledge of networks, coding, and cryptography.",
                                examples: [
                                    Example(
                                        title: "Skill Set",
                                        description: "Essential technical and analytical skills needed for cybersecurity professionals",
                                        subTopic: "Technical Skills – Networking, coding, and cryptography\nAnalytical Thinking – Problem-solving and risk assessment\nEthical Mindset – Following security laws\nCommunication – Explaining security concepts"
                                    )
                                ],
                                quiz: Quiz(
                                    questions: [
                                        QuizQuestion(
                                            question: "Which of the following is NOT an essential cybersecurity skill?",
                                            options: [
                                                "Networking and coding",
                                                "Cryptography and risk assessment",
                                                "Cooking and painting",
                                                "Ethical hacking and communication"
                                            ],
                                            correctAnswer: 2,
                                            explanation: "Cybersecurity requires technical, analytical, ethical, and communication skills, while unrelated skills like cooking don't apply"
                                        )
                                    ]
                                )
                            )
                        ]
                    ),
                    Topic(
                        title: "Career Path",
                        difficulty: .beginner,
                        learningContent: [
                            LearningContent(
                                title: "Cybersecurity Career Paths",
                                content: "Cybersecurity offers diverse career paths, including ethical hacking, security analysis, digital forensics, and risk management.",
                                examples: [
                                    Example(
                                        title: "Career Options in Cybersecurity",
                                        description: "Common roles in the cybersecurity field",
                                        subTopic: "Penetration Tester – Simulates cyberattacks to find vulnerabilities.\nSecurity Analyst – Monitors and defends against cyber threats.\nIncident Responder – Investigates and mitigates security breaches.\nCompliance Officer – Ensures security policies meet legal standards."
                                    )
                                ],
                                quiz: Quiz(
                                    questions: [
                                        QuizQuestion(
                                            question: "Which cybersecurity career focuses on testing security by simulating real cyberattacks?",
                                            options: [
                                                "Security Analyst",
                                                "Penetration Tester",
                                                "Incident Responder",
                                                "Compliance Officer"
                                            ],
                                            correctAnswer: 1,
                                            explanation: "A Penetration Tester simulates real-world attacks to identify vulnerabilities in systems, networks, and applications before malicious hackers can exploit them"
                                        )
                                    ]
                                )
                            )
                        ]
                    )
                ]
            ),
            Category(
                title: "Basic Linux",
                image: "apple.terminal",
                description: "Learning Termianl Linux",
                color: .orange,
                topics: [
                    Topic(
                        title: "What is Linux OS?",
                        difficulty: .beginner,
                        learningContent: [
                            LearningContent(
                                title: "Linux Operating System",
                                content: "LiLinux is an open-source OS known for its flexibility, security, and stability, making it ideal for servers, cybersecurity, and development.Kali Linux, one of the top cybersecurity distributions, comes preloaded with powerful penetration testing tools.",
                                examples: [],
                                quiz:
                                    Quiz(
                                        questions: [
                                            QuizQuestion(
                                                question: "Why is Linux widely used in cybersecurity?",
                                                options: [
                                                    "It's expensive",
                                                    "It has built-in antivirus",
                                                    "It's flexible, secure, and stable",
                                                    "It only runs on supercomputers"
                                                ],
                                                correctAnswer: 2,
                                                explanation: "The CyberSecurity team chooses it because it is Flexible, Secure, and Stable.")
                                        ]
                                    )
                            )
                        ]
                    ),
                    Topic(
                        title: "Whai is Kali linx?",
                        difficulty: .beginner,
                        learningContent: [
                            LearningContent(
                                title: "Kali Linux is",
                                content: "Debian-based Linux distribution designed for penetration testing, ethical hacking, and cybersecurity. It comes preloaded with hundreds of security tools for tasks like network analysis, forensics, and vulnerability testing.",
                                examples: [
                                    Example(
                                        title: "Key Features",
                                        description: " Debian-based OS for penetration testing",
                                        subTopic: "Over 600 pre-installed security tools\n Frequently updated for latest exploits\nSupports live boot, virtual machines, and ARM devices\nDeveloped by Offensive Security")
                                ],
                                quiz:
                                    Quiz(
                                        questions:[
                                            QuizQuestion(
                                                question: "What is Kali Linux used for?",
                                                options: [
                                                    "Gaming",
                                                    "Cybersecurity",
                                                    "Video editing",
                                                    "Office work"
                                                ],
                                                correctAnswer: 1,
                                                explanation: "Kali Linux is for cybersecurity, with tools for hacking, testing, and forensics to secure systems.")
                                        ]
                                    )
                            )
                        ]
                    ),
                    Topic(
                        title: "File & Directory",
                        difficulty: .beginner,
                        learningContent: [
                            LearningContent(
                                title: "Understanding Files & Directories in Linux",
                                content: "Linux stores data in the form of files and directories, which are structured differently from Windows.",
                                examples: [
                                    Example(
                                        title: "File vs Directory",
                                        description: "Principle",
                                        subTopic: "File – is a unit of data, such as a document, image, or program.\nDirectory – is like a “folder” that holds files or subdirectories.")
                                ],
                                quiz:
                                    Quiz(
                                        questions: [
                                            QuizQuestion(
                                                question: "What is a file in Linux?",
                                                options: [
                                                    "A type of folder",
                                                    "A hidden system process",
                                                    "A unit of data storage",
                                                    " A Linux command"
                                                ],
                                                correctAnswer: 2,
                                                explanation: "A file in Linux stores data like text, images, and programs. Everything in Linux is a file."
                                            )
                                        ]
                                    )
                            )
                        ]
                    ),
                    Topic(
                        title: "Linux Structure",
                        difficulty: .intermediate,
                        learningContent: [
                            LearningContent(
                                title: "Understanding Linux Filesystem Hierarchy",
                                content: "Linux uses the Filesystem Hierarchy Standard (FHS) structure as per the key requirements.",
                                examples: [
                                    Example(
                                        title: "Key Directories in Linux",
                                        description: "Linux organizes files and directories into a structured hierarchy, making it easy to manage system and user data.",
                                        subTopic: "/home – Folder for each user\n/etc – Stores system configuration files\n/bin – Stores basic system commands\n/var – Stores frequently changed files, such as logs\n")
                                ],
                                quiz: Quiz(
                                    questions: [
                                        QuizQuestion(
                                            question: "Which directory contains user-specific files?",
                                            options: ["/bin",
                                                      "/var",
                                                      "/home",
                                                      "/etc"],
                                            correctAnswer: 2,
                                            explanation: "The `/home` directory stores files for each user in the system."
                                        )
                                    ]
                                )
                            )
                        ]
                    ),
                    Topic(
                          title: "Pathway",
                          difficulty: .intermediate,
                          learningContent: [
                            LearningContent(
                                title: "Understanding Absolute and Relative Paths in Linux",
                                content: "Linux has two main paths",
                                examples: [
                                    Example(
                                        title: "Types of Paths",
                                        description: "In Linux, file paths are used to specify the location of files and directories.",
                                        subTopic: "Absolute Path → e.g. /home/user/Documents/file.txt \nRelative Path → e.g. ./Documents/file.txt")
                                ],
                                quiz:
                                    Quiz(
                                        questions: [
                                            QuizQuestion(
                                                question: "Which type of path starts from the root directory?",
                                                options: ["Relative Path",
                                                          "Absolute Path",
                                                          "Home Path",
                                                          "System Path"
                                                         ],
                                                correctAnswer: 1,
                                                explanation: "An Absolute Path starts from the root `/` and defines the full path to a file or directory."
                                            )
                                        ]
                                    )
                            )
                          ]
                         ),
                    Topic(
                        title: "Linux Command Structure",
                        difficulty: .intermediate,
                        learningContent: [
                            LearningContent(
                                title: "Understanding the Linux Command Structure",
                                content: "In Linux, commands follow a specific structure where the command is followed by optional arguments and options. This structure is important for executing tasks efficiently. The general format of a command is: command [options] [arguments]. The options modify the behavior of the command, and arguments specify the targets of the command.",
                                examples: [
                                    Example(
                                        title: "The basic command structure",
                                        description: "structure in Linux is:",
                                        subTopic: "command [options] [arguments]"),
                                    Example(
                                        title: "Example of a command",
                                        description: "structure in Linux is:",
                                        subTopic: "ls -l /home\nls → List files\n-l → Options to display details\n/home → Argument to show files in /home")
                                ],
                                quiz:
                                    Quiz(
                                        questions: [
                                            QuizQuestion(
                                                question: "What is the correct order for a basic Linux command?",
                                                options: [
                                                    "command [options] [arguments]",
                                                    "options command [arguments]",
                                                    "arguments command [options]",
                                                    "command arguments options"
                                                ],
                                                correctAnswer: 0,
                                                explanation: "The correct order for a basic Linux command is 'command [options] [arguments]'. The options modify the command's behavior, and the arguments specify the target."
                                            )
                                        ]
                                    )
                            )
                        ]
                    ),
                    Topic(
                        title: "Home Directory",
                        difficulty: .intermediate,
                        learningContent: [
                            LearningContent(
                                title: "Understanding the Home Directory",
                                content: "In Linux, the Home Directory is the default directory assigned to each user. It is a place where a user’s personal files, configurations, and settings are stored. When you log in, you are typically placed in your Home Directory. You can access your Home Directory using the command 'cd ~' or simply 'cd'. Each user has their own Home Directory, typically located under '/home/[username]'.",
                                examples: [
                                    Example(
                                        title: "Accessing the Home Directory",
                                        description: "You can access your Home Directory by typing the command:",
                                        subTopic: "cd ~ or cd"
                                    ),
                                    Example(
                                        title: "Viewing the contents of the Home Directory",
                                        description: "To list the files and directories in your Home Directory, use the 'ls' command:",
                                        subTopic: "ls ~"
                                    )
                                ],
                                quiz: Quiz(
                                    questions: [
                                        QuizQuestion(
                                            question: "Where is the Home Directory usually located?",
                                            options: [
                                                "/home/[username]",
                                                "/usr/[username]",
                                                "/var/[username]",
                                                "/root/[username]"
                                            ],
                                            correctAnswer: 0,
                                            explanation: "In Linux, the Home Directory is usually located under '/home/[username]' where '[username]' is the user's name."
                                        )
                                    ]
                                )
                            )
                        ]
                    ),
                    Topic(
                        title: "Basic Linux Commands",
                        difficulty: .intermediate,
                        learningContent: [
                            LearningContent(
                                title: "Introduction to Basic Linux Commands",
                                content: "Linux provides a wide range of commands to interact with the system. Some basic commands include 'ls', 'cd', 'pwd', 'mkdir', and 'rm'. These commands allow you to navigate directories, create or delete files, and view the contents of directories. Mastering these basic commands is essential for any Linux user to work effectively with the system.",
                                examples: [
                                    Example(
                                        title: "Listing the contents of a directory",
                                        description: "The 'ls' command is used to list files and directories.",
                                        subTopic: "ls"
                                    ),
                                    Example(
                                        title: "Changing directories",
                                        description: "The 'cd' command allows you to change directories. Use 'cd [directory]' to navigate to a specific directory.",
                                        subTopic: "cd /home/user"
                                    ),
                                    Example(
                                        title: "Display the current directory",
                                        description: "The 'pwd' command displays the current directory you are in.",
                                        subTopic: "pwd"
                                    ),
                                    Example(
                                        title: "Creating a directory",
                                        description: "The 'mkdir' command is used to create new directories.",
                                        subTopic: "mkdir new_folder"
                                    ),
                                    Example(
                                        title: "Removing a file",
                                        description: "The 'rm' command is used to remove files or directories.",
                                        subTopic: "rm filename"
                                    )
                                ],
                                quiz: Quiz(
                                    questions: [
                                        QuizQuestion(
                                            question: "What does the 'ls' command do?",
                                            options: [
                                                "Lists files and directories",
                                                "Changes directories",
                                                "Displays the current directory",
                                                "Creates a new directory"
                                            ],
                                            correctAnswer: 0,
                                            explanation: "The 'ls' command is used to list files and directories in the current directory."
                                        )
                                    ]
                                )
                            )
                        ]
                    ),
                    Topic(
                        title: "File Globbing",
                        difficulty: .intermediate,
                        learningContent: [
                            LearningContent(
                                title: "Introduction to File Globbing",
                                content: "File globbing is a way to match multiple filenames or directories using wildcard characters. In Linux, globbing is used in shell commands like `ls`, `cp`, `mv`, and `rm` to match groups of files. The most common wildcard characters used for file globbing are the asterisk (*), question mark (?), and square brackets ([]). Globbing simplifies operations on multiple files at once.",
                                examples: [
                                    Example(
                                        title: "Using the asterisk (*)",
                                        description: "The asterisk (*) matches any string of characters, including no characters.",
                                        subTopic: "ls *.txt"
                                    ),
                                    Example(
                                        title: "Using the question mark (?)",
                                        description: "The question mark (?) matches exactly one character.",
                                        subTopic: "ls file?.txt"
                                    ),
                                    Example(
                                        title: "Using square brackets ([])",
                                        description: "Square brackets allow you to match a specific set of characters.",
                                        subTopic: "ls file[123].txt"
                                    )
                                ],
                                quiz: Quiz(
                                    questions: [
                                        QuizQuestion(
                                            question: "What does the asterisk (*) wildcard match?",
                                            options: [
                                                "Any single character",
                                                "Any sequence of characters, including no characters",
                                                "A specific character",
                                                "Only one character"
                                            ],
                                            correctAnswer: 1,
                                            explanation: "The asterisk (*) wildcard matches any sequence of characters, including no characters."
                                        )
                                    ]
                                )
                            )
                        ]
                    ),
                    Topic(
                        title: "Little Piping",
                        difficulty: .intermediate,
                        learningContent: [
                            LearningContent(
                                title: "Introduction to Piping",
                                content: "Piping allows the output of one command to be used as the input for another command. In Linux, the pipe symbol (|) is used to connect commands, enabling the chaining of commands. This helps process data in a streamlined manner, without creating intermediate files.",
                                examples: [
                                    Example(
                                        title: "Listing files and searching with grep",
                                        description: "The output of the 'ls' command can be passed to 'grep' to search for files matching a pattern.",
                                        subTopic: "ls | grep 'file'"
                                    )
                                ],
                                quiz: Quiz(
                                    questions: [
                                        QuizQuestion(
                                            question: "What does the pipe symbol (|) do in Linux?",
                                            options: [
                                                "It concatenates two strings",
                                                "It directs the output of one command to another",
                                                "It loops over the commands",
                                                "It separates multiple commands"
                                            ],
                                            correctAnswer: 1,
                                            explanation: "The pipe symbol (|) directs the output of one command to another command, allowing the output to be used as input."
                                        )
                                    ]
                                )
                            )
                        ]
                    ),
                    Topic(
                        title: "File Permission",
                        difficulty: .intermediate,
                        learningContent: [
                            LearningContent(
                                title: "Understanding File Permissions",
                                content: "In Linux, file permissions determine who can read, write, or execute a file. The three primary types of permissions are read (r), write (w), and execute (x). File permissions are displayed in a 10-character string, such as '-rwxr-xr--'.",
                                examples: [
                                    Example(
                                        title: "Viewing file permissions",
                                        description: "Use the 'ls -l' command to view the file permissions of files in a directory.",
                                        subTopic: "ls -l"
                                    )
                                ],
                                quiz: Quiz(
                                    questions: [
                                        QuizQuestion(
                                            question: "What does the permission 'rwxr-xr--' mean?",
                                            options: [
                                                "Owner has read, write, and execute permissions; group has read and execute permissions; others have read permissions.",
                                                "Owner has read and execute permissions; group has write permissions; others have no permissions.",
                                                "Owner has read, write, and execute permissions; group has no permissions; others have execute permissions.",
                                                "Owner has read and write permissions; group has no permissions; others have write permissions."
                                            ],
                                            correctAnswer: 0,
                                            explanation: "'rwxr-xr--' means that the owner has read, write, and execute permissions; the group has read and execute permissions; and others have only read permissions."
                                        )
                                    ]
                                )
                            )
                        ]
                    ),
                    Topic(
                        title: "Users",
                        difficulty: .intermediate,
                        learningContent: [
                            LearningContent(
                                title: "Managing Users in Linux",
                                content: "Linux allows system administrators to manage users and assign them different privileges. Commands like 'useradd', 'usermod', and 'userdel' help add, modify, and remove users from the system.",
                                examples: [
                                    Example(
                                        title: "Adding a new user",
                                        description: "Use the 'useradd' command to add a new user to the system.",
                                        subTopic: "sudo useradd newuser"
                                    )
                                ],
                                quiz: Quiz(
                                    questions: [
                                        QuizQuestion(
                                            question: "Which command adds a new user in Linux?",
                                            options: [
                                                "useradd",
                                                "adduser",
                                                "createuser",
                                                "newuser"
                                            ],
                                            correctAnswer: 0,
                                            explanation: "'useradd' is the command used to add a new user to the system."
                                        )
                                    ]
                                )
                            )
                        ]
                    ),
                    Topic(
                        title: "Compression & Download",
                        difficulty: .intermediate,
                        learningContent: [
                            LearningContent(
                                title: "File Compression and Download",
                                content: "Linux provides various tools to compress files and directories to save space and facilitate downloading. Common compression utilities include 'tar', 'gzip', and 'zip'. These commands are also used to extract compressed files.",
                                examples: [
                                    Example(
                                        title: "Compressing files using tar",
                                        description: "Use the 'tar' command to create a compressed archive of a directory.",
                                        subTopic: "tar -czf archive.tar.gz /path/to/directory"
                                    )
                                ],
                                quiz: Quiz(
                                    questions: [
                                        QuizQuestion(
                                            question: "What does the 'tar -czf' command do?",
                                            options: [
                                                "Creates a compressed archive using gzip",
                                                "Extracts a tar file",
                                                "Creates a backup of a directory",
                                                "Compresses a directory into a zip file"
                                            ],
                                            correctAnswer: 0,
                                            explanation: "'tar -czf' creates a compressed archive of a directory using gzip compression."
                                        )
                                    ]
                                )
                            )
                        ]
                    )
                ]
            ),
            Category(
                title: "Web Security",
                image: "globe.americas.fill",
                description: "Web functionality and vulnerabilities",
                color: .green,
                topics: [
                    Topic(
                        title: "How Web Application Works",
                        difficulty: .intermediate,
                        learningContent: [
                            LearningContent(
                                title: "Introduction to Web Applications",
                                content: "Web applications consist of two main components: the frontend (client-side) and the backend (server-side). The frontend is what the user interacts with, while the backend handles the logic, database interactions, and serves the required data. Web applications communicate using HTTP requests and responses.",
                                examples: [
                                    Example(
                                        title: "Basic Web Application Flow",
                                        description: "A user requests a webpage by typing a URL in the browser, which sends an HTTP request to the server. The server processes the request and sends an HTTP response with the requested data.",
                                        subTopic: "Browser -> HTTP Request -> Server -> HTTP Response -> User"
                                    )
                                ],
                                quiz: Quiz(
                                    questions: [
                                        QuizQuestion(
                                            question: "What is the primary function of the backend in a web application?",
                                            options: [
                                                "Handling user interface design",
                                                "Serving the requested data and interacting with the database",
                                                "Creating visual elements",
                                                "Displaying content in the browser"
                                            ],
                                            correctAnswer: 1,
                                            explanation: "The backend handles the logic, interacts with databases, and serves the requested data to the frontend."
                                        )
                                    ]
                                )
                            )
                        ]
                    ),
                    Topic(
                        title: "HTTP Methods",
                        difficulty: .intermediate,
                        learningContent: [
                            LearningContent(
                                title: "Common HTTP Methods",
                                content: "HTTP methods define the action to be performed on a specified resource. The most common HTTP methods are GET (retrieve data), POST (send data), PUT (update data), DELETE (delete data), and PATCH (partially update data).",
                                examples: [
                                    Example(
                                        title: "Using GET to retrieve data",
                                        description: "The GET method is used to request data from a specified resource. It should not modify any data on the server.",
                                        subTopic: "GET /users"
                                    )
                                ],
                                quiz: Quiz(
                                    questions: [
                                        QuizQuestion(
                                            question: "What does the GET HTTP method do?",
                                            options: [
                                                "Delete data on the server",
                                                "Send data to the server",
                                                "Request data from the server",
                                                "Update data on the server"
                                            ],
                                            correctAnswer: 2,
                                            explanation: "The GET method is used to retrieve data from the server without modifying anything."
                                        )
                                    ]
                                )
                            )
                        ]
                    ),
                    Topic(
                        title: "HTTP Response",
                        difficulty: .intermediate,
                        learningContent: [
                            LearningContent(
                                title: "Understanding HTTP Response",
                                content: "An HTTP response is sent by the server to the client as a reply to an HTTP request. It consists of a status code, headers, and body (optional), which provide information about the result of the request.",
                                examples: [
                                    Example(
                                        title: "Basic HTTP Response",
                                        description: "An HTTP response contains a status code (e.g., 200 OK), headers (e.g., content type), and the response body (e.g., HTML content).",
                                        subTopic: "HTTP/1.1 200 OK"
                                    )
                                ],
                                quiz: Quiz(
                                    questions: [
                                        QuizQuestion(
                                            question: "What does a 200 OK status code indicate?",
                                            options: [
                                                "Request was successful and the server returned data",
                                                "Request was not found",
                                                "Request resulted in a server error",
                                                "Request was not allowed"
                                            ],
                                            correctAnswer: 0,
                                            explanation: "A 200 OK status code means that the request was successful and the server returned the requested data."
                                        )
                                    ]
                                )
                            )
                        ]
                    ),
                    Topic(
                        title: "HTTP Status Codes",
                        difficulty: .intermediate,
                        learningContent: [
                            LearningContent(
                                title: "Common HTTP Status Codes",
                                content: "HTTP status codes are three-digit numbers returned by the server to indicate the status of the request. Common status codes include 200 (OK), 404 (Not Found), 500 (Internal Server Error), and 403 (Forbidden).",
                                examples: [
                                    Example(
                                        title: "Example of 404 Not Found",
                                        description: "If the requested resource does not exist on the server, a 404 status code is returned.",
                                        subTopic: "HTTP/1.1 404 Not Found"
                                    )
                                ],
                                quiz: Quiz(
                                    questions: [
                                        QuizQuestion(
                                            question: "What does the 404 status code indicate?",
                                            options: [
                                                "Request was successful",
                                                "Resource was not found on the server",
                                                "Server encountered an internal error",
                                                "Request was forbidden"
                                            ],
                                            correctAnswer: 1,
                                            explanation: "The 404 status code indicates that the requested resource could not be found on the server."
                                        )
                                    ]
                                )
                            )
                        ]
                    ),
                    Topic(
                        title: "What is Burp Suite?",
                        difficulty: .advanced,
                        learningContent: [
                            LearningContent(
                                title: "Introduction to Burp Suite",
                                content: "Burp Suite is a popular tool for web application security testing. It is used by security professionals to detect vulnerabilities in web applications. It provides various features like a proxy server, scanner, and intruder for automated and manual testing.",
                                examples: [
                                    Example(
                                        title: "Using Burp Suite Proxy",
                                        description: "Burp Suite's proxy feature allows you to intercept and modify HTTP/S traffic between your browser and the server.",
                                        subTopic: "Intercepting traffic using Burp Proxy"
                                    )
                                ],
                                quiz: Quiz(
                                    questions: [
                                        QuizQuestion(
                                            question: "What is Burp Suite primarily used for?",
                                            options: [
                                                "Performing web application security testing",
                                                "Managing databases",
                                                "Editing HTML pages",
                                                "Monitoring server performance"
                                            ],
                                            correctAnswer: 0,
                                            explanation: "Burp Suite is a tool used for performing web application security testing."
                                        )
                                    ]
                                )
                            )
                        ]
                    ),
                    Topic(
                        title: "Proxy",
                        difficulty: .intermediate,
                        learningContent: [
                            LearningContent(
                                title: "What is a Proxy?",
                                content: "A proxy server is an intermediary between a client and a server. It handles requests from the client and forwards them to the server. Proxies can provide anonymity, security, and caching.",
                                examples: [
                                    Example(
                                        title: "Using a Proxy Server for Web Requests",
                                        description: "A client makes a request to a proxy server, which then forwards the request to the actual server and returns the response back to the client.",
                                        subTopic: "Client -> Proxy -> Server"
                                    )
                                ],
                                quiz: Quiz(
                                    questions: [
                                        QuizQuestion(
                                            question: "What is the purpose of a proxy server?",
                                            options: [
                                                "To cache content for faster access",
                                                "To directly communicate with the server without intermediaries",
                                                "To allow clients to bypass firewalls",
                                                "To modify the content of HTTP responses"
                                            ],
                                            correctAnswer: 0,
                                            explanation: "A proxy server's purpose is to cache content for faster access, improve security, and sometimes anonymize requests."
                                        )
                                    ]
                                )
                            )
                        ]
                    ),
                    Topic(
                        title: "TOP 10 OWASP",
                        difficulty: .advanced,
                        learningContent: [
                            LearningContent(
                                title: "OWASP Top 10 Vulnerabilities",
                                content: "The OWASP Top 10 is a list of the most critical web application security risks, including risks like SQL injection, cross-site scripting (XSS), and broken authentication. This list helps developers understand and mitigate common security threats.",
                                examples: [
                                    Example(
                                        title: "SQL Injection",
                                        description: "SQL injection is a type of attack where the attacker injects malicious SQL queries into input fields to manipulate the database.",
                                        subTopic: "User input -> SQL Query -> Database"
                                    )
                                ],
                                quiz: Quiz(
                                    questions: [
                                        QuizQuestion(
                                            question: "Which of the following is an example of an OWASP Top 10 vulnerability?",
                                            options: [
                                                "Cross-Site Scripting (XSS)",
                                                "Cross-Site Request Forgery (CSRF)",
                                                "Broken Authentication",
                                                "All of the above"
                                            ],
                                            correctAnswer: 3,
                                            explanation: "The OWASP Top 10 includes vulnerabilities like XSS, CSRF, and Broken Authentication."
                                        )
                                    ]
                                )
                            )
                        ]
                    ),
                    Topic(
                        title: "SQL Injection",
                        difficulty: .advanced,
                        learningContent: [
                            LearningContent(
                                title: "Understanding SQL Injection",
                                content: "SQL Injection is a security vulnerability that allows attackers to manipulate SQL queries by injecting malicious SQL code into input fields, which can lead to unauthorized access or manipulation of the database.",
                                examples: [
                                    Example(
                                        title: "SQL Injection Example",
                                        description: "Consider a login form where the username is 'admin' and password is 'password'. A user can input something like 'admin' OR 1=1 to bypass authentication.",
                                        subTopic: "SELECT * FROM users WHERE username = 'admin' AND password = 'password'"
                                    )
                                ],
                                quiz: Quiz(
                                    questions: [
                                        QuizQuestion(
                                            question: "What is SQL Injection?",
                                            options: [
                                                "Injecting malicious SQL code into a query to manipulate the database",
                                                "Sending data to a server to bypass authentication",
                                                "Uploading malicious files to a server",
                                                "Using the HTTP method POST to send SQL queries"
                                            ],
                                            correctAnswer: 0,
                                            explanation: "SQL Injection allows attackers to manipulate SQL queries and gain unauthorized access to the database."
                                        )
                                    ]
                                )
                            )
                        ]
                    ),
                    Topic(
                        title: "Insecure Direct Object Reference (IDOR)",
                        difficulty: .advanced,
                        learningContent: [
                            LearningContent(
                                title: "What is IDOR?",
                                content: "Insecure Direct Object Reference (IDOR) occurs when an attacker is able to access or modify resources they are not authorized to, by manipulating input (e.g., URL parameters, form fields) to reference objects or files on the server.",
                                examples: [
                                    Example(
                                        title: "IDOR Example",
                                        description: "If a user can change the URL from '/user/1' to '/user/2' and access someone else's data, that is an IDOR vulnerability.",
                                        subTopic: "/user/1 -> /user/2"
                                    )
                                ],
                                quiz: Quiz(
                                    questions: [
                                        QuizQuestion(
                                            question: "What is a common way an attacker exploits IDOR?",
                                            options: [
                                                "By injecting SQL code into the server",
                                                "By modifying URLs or form fields to access unauthorized objects",
                                                "By sending unauthorized HTTP requests",
                                                "By modifying file paths"
                                            ],
                                            correctAnswer: 1,
                                            explanation: "Attackers exploit IDOR vulnerabilities by manipulating input such as URLs to access unauthorized resources."
                                        )
                                    ]
                                )
                            )
                        ]
                    ),
                    Topic(
                        title: "Command Injection",
                        difficulty: .advanced,
                        learningContent: [
                            LearningContent(
                                title: "What is Command Injection?",
                                content: "Command Injection occurs when an attacker is able to execute arbitrary commands on the server's operating system through insecure user input. This can lead to unauthorized access or control of the system.",
                                examples: [
                                    Example(
                                        title: "Command Injection Example",
                                        description: "A web application that allows users to ping IP addresses might take user input like 'ping <IP address>'. An attacker can inject malicious commands, such as 'ping 127.0.0.1; rm -rf /'.",
                                        subTopic: "ping <user_input>"
                                    )
                                ],
                                quiz: Quiz(
                                    questions: [
                                        QuizQuestion(
                                            question: "What is the primary risk of command injection?",
                                            options: [
                                                "Unauthorized access to the database",
                                                "Execution of arbitrary commands on the server",
                                                "Cross-site scripting attacks",
                                                "Denial of Service (DoS)"
                                            ],
                                            correctAnswer: 1,
                                            explanation: "Command injection allows attackers to execute arbitrary commands on the server, which can compromise the system."
                                        )
                                    ]
                                )
                            )
                        ]
                    ),
                    Topic(
                        title: "Path Traversal",
                        difficulty: .advanced,
                        learningContent: [
                            LearningContent(
                                title: "Understanding Path Traversal",
                                content: "Path Traversal is a vulnerability that allows an attacker to access files and directories that are stored outside the intended directory by manipulating file paths.",
                                examples: [
                                    Example(
                                        title: "Path Traversal Example",
                                        description: "A URL parameter like '/file?name=../../../etc/passwd' could be used to access sensitive files outside the intended directory.",
                                        subTopic: "/file?name=../../../etc/passwd"
                                    )
                                ],
                                quiz: Quiz(
                                    questions: [
                                        QuizQuestion(
                                            question: "What does a path traversal vulnerability allow an attacker to do?",
                                            options: [
                                                "Access unauthorized files on the server",
                                                "Execute arbitrary commands on the server",
                                                "Inject SQL queries into the database",
                                                "Bypass authentication mechanisms"
                                            ],
                                            correctAnswer: 0,
                                            explanation: "Path traversal allows attackers to access sensitive files and directories outside the intended scope."
                                        )
                                    ]
                                )
                            )
                        ]
                    ),
                    Topic(
                        title: "Malicious File Upload",
                        difficulty: .advanced,
                        learningContent: [
                            LearningContent(
                                title: "What is Malicious File Upload?",
                                content: "Malicious file upload vulnerabilities occur when a web application allows users to upload files that can be executed on the server, potentially leading to remote code execution or compromise.",
                                examples: [
                                    Example(
                                        title: "Malicious File Upload Example",
                                        description: "An attacker might upload a PHP shell disguised as an image, which, when executed, can give them control over the server.",
                                        subTopic: "upload.php?file=malicious.php"
                                    )
                                ],
                                quiz: Quiz(
                                    questions: [
                                        QuizQuestion(
                                            question: "How can a malicious file upload affect a server?",
                                            options: [
                                                "By allowing remote code execution",
                                                "By causing a Denial of Service (DoS)",
                                                "By bypassing authentication",
                                                "By exfiltrating data from the server"
                                            ],
                                            correctAnswer: 0,
                                            explanation: "Malicious file uploads allow attackers to execute arbitrary code on the server, which can lead to system compromise."
                                        )
                                    ]
                                )
                            )
                        ]
                    ),
                    Topic(
                        title: "Inspecting Web Application Behavior",
                        difficulty: .intermediate,
                        learningContent: [
                            LearningContent(
                                title: "Using Browser Developer Tools to Inspect Traffic",
                                content: "Web developers and security testers can use browser developer tools to inspect network traffic, view HTTP requests and responses, and debug issues with web applications.",
                                examples: [
                                    Example(
                                        title: "Inspecting HTTP Requests",
                                        description: "You can use the browser's developer tools to view the HTTP requests sent to the server and the responses received, helping you analyze the communication between the client and server.",
                                        subTopic: "Network Tab in Developer Tools"
                                    )
                                ],
                                quiz: Quiz(
                                    questions: [
                                        QuizQuestion(
                                            question: "What can you inspect using browser developer tools?",
                                            options: [
                                                "User passwords",
                                                "HTTP requests and responses",
                                                "Server file contents",
                                                "The source code of the server"
                                            ],
                                            correctAnswer: 1,
                                            explanation: "You can inspect network traffic, including HTTP requests and responses, to debug web application issues."
                                        )
                                    ]
                                )
                            )
                        ]
                    ),
                    Topic(
                        title: "robots.txt",
                        difficulty: .intermediate,
                        learningContent: [
                            LearningContent(
                                title: "What is robots.txt?",
                                content: "The robots.txt file is used by webmasters to communicate with web crawlers and instruct them which parts of the website should or should not be crawled.",
                                examples: [
                                    Example(
                                        title: "robots.txt Example",
                                        description: "A robots.txt file can contain directives like 'Disallow: /admin/' to prevent crawlers from accessing certain parts of the site.",
                                        subTopic: "User-agent: *\nDisallow: /admin/"
                                    )
                                ],
                                quiz: Quiz(
                                    questions: [
                                        QuizQuestion(
                                            question: "What is the purpose of a robots.txt file?",
                                            options: [
                                                "To prevent web crawlers from accessing certain parts of the site",
                                                "To authenticate users",
                                                "To store server logs",
                                                "To define the structure of the site"
                                            ],
                                            correctAnswer: 0,
                                            explanation: "The robots.txt file is used to instruct web crawlers which parts of the website should not be accessed."
                                        )
                                    ]
                                )
                            )
                        ]
                    )
                ]
            ),
            Category(
                title: "Cryptography",
                image: "lock",
                description: "Learn to decode",
                color: .purple,
                topics: [
                    Topic(
                        title: "Cryptography",
                        difficulty: .advanced,
                        learningContent: [
                            LearningContent(
                                title: "What is Cryptography?",
                                content: "Cryptography is the practice of securing communication and information by transforming data into a format that can only be interpreted by authorized parties. It involves techniques such as encryption, hashing, and encoding.",
                                examples: [
                                    Example(
                                        title: "Cryptography Example",
                                        description: "Cryptography helps protect sensitive information like passwords, credit card numbers, and personal communications.",
                                        subTopic: "Encrypting messages using algorithms like AES or RSA."
                                    )
                                ],
                                quiz: Quiz(
                                    questions: [
                                        QuizQuestion(
                                            question: "What is the main purpose of cryptography?",
                                            options: [
                                                "To protect sensitive information",
                                                "To optimize network speeds",
                                                "To store data in databases",
                                                "To provide access to public data"
                                            ],
                                            correctAnswer: 0,
                                            explanation: "Cryptography is used to secure information and communications from unauthorized access."
                                        )
                                    ]
                                )
                            )
                        ]
                    ),
                    Topic(
                        title: "Encoding",
                        difficulty: .intermediate,
                        learningContent: [
                            LearningContent(
                                title: "What is Encoding?",
                                content: "Encoding is the process of converting data from one format to another to ensure it is readable or usable by certain systems. It is not a form of encryption but is often used for data transfer.",
                                examples: [
                                    Example(
                                        title: "Encoding Example",
                                        description: "For example, URL encoding is used to convert characters into a format suitable for transmission over the Internet.",
                                        subTopic: "URL encoding: %20 for space"
                                    )
                                ],
                                quiz: Quiz(
                                    questions: [
                                        QuizQuestion(
                                            question: "What is the primary purpose of encoding?",
                                            options: [
                                                "To secure data from unauthorized access",
                                                "To transform data into a format suitable for transfer or storage",
                                                "To compress data for faster transmission",
                                                "To provide encryption"
                                            ],
                                            correctAnswer: 1,
                                            explanation: "Encoding is used to transform data into a format that is easier to transfer or store, not for securing it."
                                        )
                                    ]
                                )
                            )
                        ]
                    ),
                    Topic(
                        title: "Binary (Bit, Base 2)",
                        difficulty: .beginner,
                        learningContent: [
                            LearningContent(
                                title: "Binary Number System",
                                content: "The binary number system (Base 2) represents numeric values using two symbols: 0 and 1. Each digit is a bit, and binary is the fundamental system used by computers.",
                                examples: [
                                    Example(
                                        title: "Binary Example",
                                        description: "The decimal number 5 is written as 101 in binary.",
                                        subTopic: "Decimal: 5 -> Binary: 101"
                                    )
                                ],
                                quiz: Quiz(
                                    questions: [
                                        QuizQuestion(
                                            question: "What does the binary system use?",
                                            options: [
                                                "0 and 1",
                                                "A and B",
                                                "0 to 9",
                                                "A to Z"
                                            ],
                                            correctAnswer: 0,
                                            explanation: "The binary system uses only 0 and 1 to represent values."
                                        )
                                    ]
                                )
                            )
                        ]
                    ),
                    Topic(
                        title: "Hexadecimal",
                        difficulty: .intermediate,
                        learningContent: [
                            LearningContent(
                                title: "What is Hexadecimal?",
                                content: "Hexadecimal (or Hex) is a base-16 number system that uses digits 0-9 and letters A-F to represent values. It is often used in programming to simplify the representation of binary data.",
                                examples: [
                                    Example(
                                        title: "Hexadecimal Example",
                                        description: "The decimal number 255 is written as FF in hexadecimal.",
                                        subTopic: "Decimal: 255 -> Hex: FF"
                                    )
                                ],
                                quiz: Quiz(
                                    questions: [
                                        QuizQuestion(
                                            question: "What digits does hexadecimal use?",
                                            options: [
                                                "0 to 9 and A to F",
                                                "0 to 9 and A to Z",
                                                "A to Z",
                                                "0 to 5"
                                            ],
                                            correctAnswer: 0,
                                            explanation: "Hexadecimal uses digits 0-9 and letters A-F to represent values."
                                        )
                                    ]
                                )
                            )
                        ]
                    ),
                    Topic(
                        title: "Base64 Encoding",
                        difficulty: .intermediate,
                        learningContent: [
                            LearningContent(
                                title: "What is Base64?",
                                content: "Base64 is an encoding scheme that represents binary data using only ASCII characters. It is often used to encode data for transmission over media that are designed to deal with text.",
                                examples: [
                                    Example(
                                        title: "Base64 Example",
                                        description: "The string 'hello' is represented as 'aGVsbG8=' in Base64.",
                                        subTopic: "hello -> aGVsbG8="
                                    )
                                ],
                                quiz: Quiz(
                                    questions: [
                                        QuizQuestion(
                                            question: "What is the purpose of Base64 encoding?",
                                            options: [
                                                "To compress data for transmission",
                                                "To represent binary data in an ASCII format",
                                                "To encrypt sensitive information",
                                                "To convert text to binary"
                                            ],
                                            correctAnswer: 1,
                                            explanation: "Base64 encoding is used to represent binary data in a text format, making it easier to transmit over text-based protocols."
                                        )
                                    ]
                                )
                            )
                        ]
                    ),
                    Topic(
                        title: "Base64 Encoding",
                        difficulty: .intermediate,
                        learningContent: [
                            LearningContent(
                                title: "What is Base64?",
                                content: "Base64 is an encoding scheme that represents binary data using only ASCII characters. It is often used to encode data for transmission over media that are designed to deal with text.",
                                examples: [
                                    Example(
                                        title: "Base64 Example",
                                        description: "The string 'hello' is represented as 'aGVsbG8=' in Base64.",
                                        subTopic: "hello -> aGVsbG8="
                                    )
                                ],
                                quiz: Quiz(
                                    questions: [
                                        QuizQuestion(
                                            question: "What is the purpose of Base64 encoding?",
                                            options: [
                                                "To compress data for transmission",
                                                "To represent binary data in an ASCII format",
                                                "To encrypt sensitive information",
                                                "To convert text to binary"
                                            ],
                                            correctAnswer: 1,
                                            explanation: "Base64 encoding is used to represent binary data in a text format, making it easier to transmit over text-based protocols."
                                        )
                                    ]
                                )
                            )
                        ]
                    ),
                    Topic(
                        title: "ASCII",
                        difficulty: .beginner,
                        learningContent: [
                            LearningContent(
                                title: "What is ASCII?",
                                content: "ASCII is a character encoding standard used to represent text in computers. It maps characters such as letters and digits to specific numeric codes.",
                                examples: [
                                    Example(
                                        title: "ASCII Example",
                                        description: "The ASCII value of the letter 'A' is 65.",
                                        subTopic: "'A' -> 65"
                                    )
                                ],
                                quiz: Quiz(
                                    questions: [
                                        QuizQuestion(
                                            question: "What does ASCII represent?",
                                            options: [
                                                "Binary data",
                                                "Character data",
                                                "Graphical data",
                                                "Encrypted data"
                                            ],
                                            correctAnswer: 1,
                                            explanation: "ASCII is a character encoding standard that represents text using numeric codes."
                                        )
                                    ]
                                )
                            )
                        ]
                    ),
                    Topic(
                        title: "XOR Operation",
                        difficulty: .intermediate,
                        learningContent: [
                            LearningContent(
                                title: "What is XOR?",
                                content: "XOR (exclusive OR) is a logical operation that outputs true only when the inputs are different. It is used in cryptography to combine bits in an irreversible way, often for encryption.",
                                examples: [
                                    Example(
                                        title: "XOR Example",
                                        description: "For the binary values 1010 and 1100, XOR gives 0110.",
                                        subTopic: "1010 XOR 1100 -> 0110"
                                    )
                                ],
                                quiz: Quiz(
                                    questions: [
                                        QuizQuestion(
                                            question: "What is the result of XOR when both bits are the same?",
                                            options: [
                                                "1",
                                                "0",
                                                "It cannot be determined",
                                                "True"
                                            ],
                                            correctAnswer: 1,
                                            explanation: "XOR results in 0 when both bits are the same and 1 when they are different."
                                        )
                                    ]
                                )
                            )
                        ]
                    ),
                    Topic(
                        title: "Hash",
                        difficulty: .advanced,
                        learningContent: [
                            LearningContent(
                                title: "What is Hashing?",
                                content: "Hashing is the process of converting data into a fixed-length string of characters, which is typically used for data integrity verification and password storage.",
                                examples: [
                                    Example(
                                        title: "Hashing Example",
                                        description: "The string 'hello' can be hashed using the SHA-256 algorithm to produce '2cf24dba5fb0a30e26e83b2ac5b9e29e1b171cc20bd6b2da5e18b1b7e4f3d485'.",
                                        subTopic: "hello -> 2cf24dba5fb0a30e26e83b2ac5b9e29e1b171cc20bd6b2da5e18b1b7e4f3d485"
                                    )
                                ],
                                quiz: Quiz(
                                    questions: [
                                        QuizQuestion(
                                            question: "What is the main purpose of hashing in cryptography?",
                                            options: [
                                                "To encrypt data",
                                                "To store passwords securely",
                                                "To compress data",
                                                "To transmit data"
                                            ],
                                            correctAnswer: 1,
                                            explanation: "Hashing is used to store data in a secure format, especially for passwords."
                                        )
                                    ]
                                )
                            )
                        ]
                    ),
                    Topic(
                        title: "Caesar Cipher",
                        difficulty: .beginner,
                        learningContent: [
                            LearningContent(
                                title: "What is Caesar Cipher?",
                                content: """
                                    The Caesar Cipher is one of the simplest and most well-known encryption techniques in cryptography. It works by shifting the letters of the alphabet by a fixed number. 
                                    For example, if the shift is 3, 'A' becomes 'D', 'B' becomes 'E', and so on. This technique is a form of substitution cipher.
                                    """,
                                examples: [
                                    Example(
                                        title: "Caesar Cipher Example",
                                        description: """
                                            If we shift the letter 'A' by 3 positions, it becomes 'D'. The word 'HELLO' with a shift of 3 becomes 'KHOOR'.
                                            - Shift of 1: A -> B, B -> C, C -> D, etc.
                                            - Shift of 3: H -> K, E -> H, L -> O, L -> O, O -> R.
                                            """,
                                        subTopic: "Shift by 3"
                                    )
                                ],
                                quiz: Quiz(
                                    questions: [
                                        QuizQuestion(
                                            question: "What is the primary method used by the Caesar Cipher?",
                                            options: [
                                                "Shifting characters by a fixed number",
                                                "Reversing the alphabet",
                                                "Substituting letters randomly",
                                                "Replacing letters with symbols"
                                            ],
                                            correctAnswer: 0,
                                            explanation: """
                                                The Caesar Cipher works by shifting the characters in the alphabet by a fixed number of positions.
                                                For example, a shift of 3 turns 'A' into 'D'.
                                                """
                                        )
                                    ]
                                )
                            )
                        ]
                    )

                ]
            ),
            ChallengeCategory(
                title: "Challenges !",
                image: "lightbulb",
                description: "Test your skills in CyberSecurity !",
                color: .purple,
                levels: [
                    ChallengeLevel(
                        title: "List Files",
                        image: "",
                        question: "Which command is used to list files in a directory?",
                        expectedAnswer: "ls",
                        hints: [
                            Hint(content: "It is one of the most basic Linux commands.", gemCost: 5),
                            Hint(content: "Try 'man ls' for more info.", gemCost: 10)
                        ],
                        difficulty: .beginner,
                        gemReward: 10
                    ),
                    ChallengeLevel(
                        title: "Change Directory",
                        image: "",
                        question: "What command is used to move between directories?",
                        expectedAnswer: "cd",
                        hints: [
                            Hint(content: "It stands for 'change directory'.", gemCost: 5),
                            Hint(content: "Try 'man cd' for more info.", gemCost: 10)
                        ],
                        difficulty: .beginner,
                        gemReward: 10
                    ),
                    ChallengeLevel(
                        title: "Create directories",
                        image: "",
                        question: "Command to create one or more directories",
                        expectedAnswer: "mkdir",
                        hints: [
                            Hint(content: "Is lowercase ", gemCost: 10),
                            Hint(content: "answer : chmod", gemCost: 15)
                        ],
                        difficulty: .beginner,
                        gemReward: 15
                    ),
                        ChallengeLevel(
                            title: "Find a File",
                            image: "",
                            question: "Which command is used to search for a file by name?",
                            expectedAnswer: "find",
                            hints: [
                                Hint(content: "It is a common Linux search command.", gemCost: 10),
                                Hint(content: "Try 'find / -name filename'.", gemCost: 15)
                            ],
                            difficulty: .beginner,
                            gemReward: 15
                        )
                    ,
                    ChallengeLevel(
                        title: "Identify HTTP Method",
                        image: "",
                        question: "Which HTTP method is used to submit data to a server?",
                        expectedAnswer: "POST",
                        hints: [
                            Hint(content: "It is often used in forms.", gemCost: 5),
                            Hint(content: "Opposite of GET.", gemCost: 10),
                            Hint(content: "answer : POST", gemCost: 15)
                        ],
                        difficulty: .beginner,
                        gemReward: 15
                    ),
                    ChallengeLevel(
                        title: "SQL Injection",
                        image: "",
                        question: "What is a simple way to test for SQL injection?",
                        expectedAnswer: "' OR 1=1 --",
                        hints: [
                            Hint(content: "Think about bypassing authentication.", gemCost: 15),
                            Hint(content: "Commonly used in login forms.", gemCost: 25),
                            Hint(content: "answer : ' OR 1=1 --", gemCost: 30)
                        ],
                        difficulty: .intermediate,
                        gemReward: 30
                    ),
                    ChallengeLevel(
                        title: "QR Code",
                        image: "Image",
                        question: "Scan me!",
                        expectedAnswer: "AAPLE",
                        hints: [
                            Hint(content: "Try taking a screenshot and go to the ScanQrCode tool.", gemCost: 5),
                            Hint(content: "answer : AAPLE", gemCost: 10)
                        ],
                        difficulty: .beginner,
                        gemReward: 10
                    ),
                    ChallengeLevel(
                        title: "Base64 Decoding",
                        image: "",
                        question: "Decode the following Base64 string: 'V1dEQzI1'",
                        expectedAnswer: "WWDC25",
                        hints: [
                            Hint(content: "Base64 encodes binary data into text.", gemCost: 10),
                            Hint(content: "Use an online decoder or a terminal command.", gemCost: 20),
                            Hint(content: "answer : WWDC25", gemCost: 20)
                        ],
                        difficulty: .beginner,
                        gemReward: 20
                    ),
                    ChallengeLevel(
                        title: "DeCode Binary",
                        image: "",
                        question: "What does '01000011 01111001 01100010 01100101 01110010' represent?",
                        expectedAnswer: "Cyber",
                        hints: [
                            Hint(content: "Each group of 8 bits is an ASCII character.", gemCost: 10),
                            Hint(content: "Use an ASCII table to decode it.", gemCost: 20),
                            Hint(content: "answer : Cyber", gemCost: 20)
                        ],
                        difficulty: .beginner,
                        gemReward: 20
                    ),
                    ChallengeLevel(
                        title: "Caesar Chipher",
                        image: "",
                        question: "What is the 'FWI' in 3 Shifts in Caesar Cipher?",
                        expectedAnswer: "CTF",
                        hints: [
                            Hint(content: "Go to Bake Crypto in Home", gemCost: 15),
                            Hint(content: "Setting Shif in Caesar to 3", gemCost: 25),
                            Hint(content: "answer : CTF", gemCost: 30)
                        ],
                        difficulty: .intermediate,
                        gemReward: 30
                    ),
                    ChallengeLevel(
                        title: "SHA256 Hash",
                        image: "",
                        question: "Find the original message that generates this SHA256 hash: '5e884898da28047151d0e56f8dc6292773603d0d6aabbdd0efc59db7b3b49b32'.",
                        expectedAnswer: "password",
                        hints: [
                            Hint(content: "SHA256 is one-way, so brute-force may be needed.", gemCost: 20),
                            Hint(content: "Try common hash lookup databases.", gemCost: 30),
                            Hint(content: "answer : password", gemCost: 40)
                        ],
                        difficulty: .advanced,
                        gemReward: 40
                    ),
                    ChallengeLevel(
                        title: "Where The Key",
                        image: "key",
                        question: "12-",
                        expectedAnswer: "bed",
                        hints: [
                            Hint(content: "This is XOR Chipher",gemCost: 20),
                            Hint(content: "Take 12- and put it in the XOR Cipher, then use the Key in the QRCode to see the answer.", gemCost: 30),
                            Hint(content: "answer : bed", gemCost: 40)
                        ],
                        difficulty: .advanced,
                        gemReward: 40)
                ]
            )

        ]
    }
}
