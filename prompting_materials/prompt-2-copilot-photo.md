# Prompt 2 (take-home, also the closing demo): adding original content with GitHub Copilot (or other AI of choice)

1. Navigate to your new repository.
2. Select **Code** → **HTTPS**, then hit the **Copy** icon.
3. Create a new folder on your computer to store your projects if you don't have one already.
4. Run `git clone https.link` (paste the link you copied). Note that you may need to first install git, and you may also need to install a software installer (see [Installing git](#installing-git) below).
   1. After the first-time install, you should run this:

      ```bash
      git config --global user.name "Your Username"
      git config --global user.email "you@example.com"
      ```

   2. You may also want to look into [setting up SSH keys](https://docs.github.com/en/authentication/connecting-to-github-with-ssh/about-ssh).
5. Open GitHub Copilot, attach the recently cloned repo as a folder, then run this prompt:

   > I want you to add a personal photo to the top left of my homepage: [paste file]. Commit the change and push it to the main branch of my attached repository. Please be explicit on what you are doing at a given time as you work through this - I would like transparency in your process.

## Installing git

### Windows

- **Installer:** Grab the setup file from Git or Git for Windows and run it, keeping the default settings (or picking your preferred text editor and `main` as the initial branch name).
- **Package manager:** Run `winget install --id Git.Git -e --source winget` or `choco install git.install` in a terminal.
- **Check it:** Open Command Prompt or Git Bash and run `git --version`.

### macOS

- **Command line tools:** Run `xcode-select --install` in Terminal.
- **Homebrew:** Run `brew install git`.
- **Check it:** Run `git --version` in Terminal.

### Linux

- **Ubuntu / Debian:** Run `sudo apt update && sudo apt install git`.
- **Fedora:** Run `sudo dnf install git`.
- **Arch:** Run `sudo pacman -S git`.
- **Check it:** Run `git --version` in your terminal.
