# Linux-Based Command Line Examination System

A modular command-line examination system developed using Bash scripting on Linux. The application provides user registration, authentication, timed examinations, live countdown timers, persistent result storage and activity logging.

This project was developed as a hands-on exploration of Linux fundamentals, shell scripting, process management and signal handling.

## Features

- User registration with input validation
- Password hashing using SHA-256
- User login and authentication
- Personalized user dashboard
- Multiple-choice examination system
- Live countdown timer for each question
- Automatic timeout handling
- Case-insensitive answer validation
- Automatic score and percentage calculation
- User-specific examination history
- Persistent CSV-based data storage
- Centralized activity logging
- Background process management
- Signal handling and countdown cleanup on Ctrl+C

## Technologies Used

| Technology | Purpose |
|---|---|
| Linux (Ubuntu) | Development environment |
| Bash | Application development |
| CSV | Persistent data storage |
| SHA-256 | Password hashing |
| ANSI escape sequences | Terminal cursor control |
| Linux signals | Interrupt handling |
| VirtualBox | Virtual development environment |

## System Architecture

```text
                    Main Menu
                   /         \
           Registration      Login
                 |             |
             users.csv    Authentication
                               |
                         User Dashboard
                        /      |       \
                  Take Test  Results  Logout
                      |        |
                 Live Timer    |
                      |        |
                  Evaluation   |
                      |        |
                    results.csv

     Application Modules --> Logger --> activity.log
```

The application follows a modular architecture, with individual Bash scripts responsible for specific functionalities.

## Project Structure

```text
command_line_test/
├── main.sh
├── README.md
├── .gitignore
├── database/
│   ├── question.csv
│   ├── users.csv
│   └── results.csv
├── logs/
│   └── activity.log
└── modules/
    ├── registration.sh
    ├── login.sh
    ├── dashboard.sh
    ├── exam.sh
    ├── results.sh
    ├── logger.sh
    └── timer.sh
```

User credentials, examination results and activity logs are generated or maintained locally and excluded from version control.

## Module Description

| Module | Functionality |
|---|---|
| `main.sh` | Application entry point and main menu |
| `registration.sh` | User registration and validation |
| `login.sh` | User authentication |
| `dashboard.sh` | User navigation and session management |
| `exam.sh` | Question processing, answer validation and scoring |
| `results.sh` | Retrieval and display of examination history |
| `logger.sh` | Centralized timestamp-based activity logging |
| `timer.sh` | Live countdown and background process cleanup |

## Installation and Usage

### Prerequisites

- Linux operating system
- Bash shell
- Git
- Standard GNU/Linux command-line utilities
- An ANSI-compatible terminal

### Clone the Repository

```bash
git clone https://github.com/AdithyanAnil0011/linux-command-line-examination-system.git

cd linux-command-line-examination-system
```

### Initialize Local Data Files

```bash
mkdir -p database logs

touch database/users.csv
touch database/results.csv
touch logs/activity.log
```

### Run the Application

```bash
bash main.sh
```

## Application Workflow

1. Register a new user account.
2. Log in using registered credentials.
3. Select an examination from the user dashboard.
4. Answer each multiple-choice question within 15 seconds.
5. View the calculated score and percentage.
6. Access previous examination results.
7. Log out of the application.

## Linux and Bash Concepts Implemented

- Shell variables and functions
- Conditional statements and loops
- Function arguments and return values
- Regular expressions
- Pipes and redirection
- Command substitution
- File handling
- CSV parsing using IFS
- Foreground and background processes
- Process IDs and exit statuses
- Process synchronization using `wait`
- Process termination using `kill`
- Signal handling using `trap`
- Terminal cursor manipulation
- Timed input using `read -t`
- Terminal input handling using `/dev/tty`

### Linux Utilities Used

`grep`, `cut`, `sha256sum`, `date`, `sleep`, `printf`, `kill` and other standard shell commands.

## Activity Logging

The application maintains timestamp-based records of important user activities.

Example:

```text
[06-12-2026 18:30:12] User demo registered successfully
[06-12-2026 18:31:20] User demo logged in successfully
[06-12-2026 18:32:45] User demo completed test with 4 / 5
[06-12-2026 18:33:10] User demo logged out
```

Logs can be monitored in real time using:

```bash
tail -f logs/activity.log
```

## Known Limitations

- Unsalted SHA-256 password hashing is used for educational purposes and is not suitable for production authentication.
- CSV-based storage is intended for simple, local usage.
- Concurrent terminal updates may occasionally cause display glitches.
- The application is designed for a single interactive terminal session.

## Future Enhancements

- Administrator dashboard
- Dynamic question management
- Randomized question selection
- Stronger password hashing with salted key derivation
- SQLite-based database storage
- Automated testing
- Enhanced error handling

## Learning Outcomes

Through this project, I gained practical experience in Linux application development, modular shell scripting, process management, terminal interaction, persistent data handling, debugging and signal handling.

This project serves as a foundation for my further exploration of Linux system programming and Embedded Linux development.

## Author

**Adithyan Anilkumar**

B.Tech Electronics and Communication Engineering  
Indian Institute of Information Technology Kottayam

[LinkedIn](https://www.linkedin.com/in/adithyan-anilkumar-a23129329/)
