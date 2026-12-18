[README.md](https://github.com/user-attachments/files/36542887/README.md)
# Task 19: Robot Framework Login and Logout Automation

A keyword-driven browser automation project for [RobotSpareBin Industries](https://robotsparebinindustries.com/). It uses Robot Framework with SeleniumLibrary.

## Objective

1. Launch a browser and navigate to the application.
2. Enter valid demo credentials and submit the login form.
3. Verify successful login by checking the first-name field on the sales landing page.
4. Log out and verify that the login form is visible again.
5. Close the browser, including when the test fails.

## Project structure

```text
RobotFramework_Task19/
├── tests/
│   └── login_logout.robot       # Main Robot test case
├── resources/
│   ├── variables.robot          # URL, browser, demo credentials, timeout
│   ├── locators.robot           # Element selectors
│   └── keywords.robot           # Reusable automation keywords
├── requirements.txt             # Python dependencies
├── .gitignore                   # Files excluded from Git
└── README.md                    # Project documentation
```

## Requirements

- Python with `pip` (use a supported version for your installed Robot Framework/SeleniumLibrary dependencies)
- Google Chrome installed (default browser)
- Internet access for the application and any browser-driver setup
- PyCharm, VS Code, or a terminal

## Setup on Windows (PowerShell)

Open a terminal in the `RobotFramework_Task19` directory:

```powershell
py -m venv .venv
.\.venv\Scripts\Activate.ps1
python -m pip install --upgrade pip
python -m pip install -r requirements.txt
```

If PowerShell blocks activation, run the commands with `.venv\Scripts\python.exe` instead of `python` without activating.

## Run

```powershell
python -m robot -d results tests/login_logout.robot
```

Run by tag:

```powershell
python -m robot -d results -i smoke tests/
```

To select Edge instead of Chrome:

```powershell
python -m robot -d results -v BROWSER:edge tests/login_logout.robot
```

## Demo credentials

The demo website itself publishes these practice credentials:

- Username: `maria`
- Password: `thoushallnotpass`

The keyword resource uses `ROBOT_USERNAME` and `ROBOT_PASSWORD` environment variables when set, falling back to the public demo account. For example, in PowerShell:

```powershell
$env:ROBOT_USERNAME = "maria"
$env:ROBOT_PASSWORD = "thoushallnotpass"
python -m robot -d results tests/login_logout.robot
```

Never commit private, real credentials to GitHub.

## Keyword summary

- `Open Browser And Navigate To Application`: open site and wait for username field.
- `Login With Valid Credentials`: enter username and password, click Log in.
- `Verify Login Is Successful`: check the sales page first-name field and logout button.
- `Logout Of Application`: click Log out and check for the login form.

The test teardown closes browsers even when a test step fails.

## Reports

After running, Robot Framework creates these files in `results/`:

- `report.html`: test summary
- `log.html`: execution steps and failure details
- `output.xml`: machine-readable results

Open `results/report.html` in a browser to view the result. Generated results are ignored by Git.

## Publish to a public GitHub repository

Create a new **public** empty repository in GitHub (for example, `RobotFramework_Task19`). From the project directory:

```powershell
git init
git add .
git commit -m "Add Robot Framework login logout automation"
git branch -M main
git remote add origin https://github.com/YOUR_USERNAME/RobotFramework_Task19.git
git push -u origin main
```

Replace `YOUR_USERNAME` with your GitHub username. If Git prompts you to authenticate, use your configured GitHub authentication method. Open the repository URL in a private/incognito window to confirm it is public and accessible.

## Notes

- `id:username`, `id:password`, and `id:firstname` are based on the application's documented field selectors.
- The login/logout buttons use visible label text as selectors. If the demo page changes, inspect the page and adjust `resources/locators.robot`.
- Browser compatibility and successful execution must be verified on your machine. This package does not include a test execution report.

## References

- [RobotSpareBin Industries demo site](https://robotsparebinindustries.com/)
- [Robocorp login tutorial](https://sema4.ai/docs/automation/courses/beginners-course-python/5-logging-in)
- [Robocorp logout tutorial](https://sema4.ai/docs/automation/courses/beginners-course-python/10-logging-out-and-closing-the-browser)
- [Robot Framework SeleniumLibrary documentation](https://docs.robotframework.org/docs/different_libraries/selenium)
