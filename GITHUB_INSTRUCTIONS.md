# How to Upload the Project to GitHub

Repo name to use: **smart-climate-control-8086**

---

## Step 1: Unzip

1. Unzip `smart-climate-control-8086.zip`.
2. Rename the extracted folder `repo` to `smart-climate-control-8086`.

## Step 2: Edit your details

Replace these placeholders in `README.md` and `LICENSE`:

- `[Your Name]`
- `[Roll No.]`
- `[Teacher Name]`

The report PDF has the same placeholders. Ask Claude for a new PDF with your real details.

## Step 3: Run the code and take screenshots

1. Open `Project.asm` in Emu8086, click **Emulate**, then **Run**.
2. Take 6 screenshots and save them in the `screenshots` folder with exactly these names:

| File name | What to show |
|---|---|
| `01-menu.png` | Main menu |
| `02-auto-fan.png` | Auto mode, enter `40` (Fan ON) |
| `03-auto-heater.png` | Auto mode, enter `15` (Heater ON) |
| `04-overheat.png` | Auto mode, enter `55` (Overheat) |
| `05-sensor-fault.png` | Auto mode, enter `85` (Sensor fault) |
| `06-manual-mode.png` | Manual mode, enter `25`, then `F` |

## Step 4: Create the repo on GitHub

1. Go to github.com and click **New repository**.
2. Repository name: `smart-climate-control-8086`
3. Add a short description, for example: *Smart Climate Control System in 8086 Assembly (Emu8086)*
4. Choose **Public** (or Private if your teacher wants that).
5. Leave **Add a README**, **.gitignore** and **license** unchecked. The folder already has them.
6. Click **Create repository** and copy the repo URL.

## Step 5: Upload with Git

Open a terminal inside the `smart-climate-control-8086` folder and run:

```
git init
git add .
git commit -m "Smart Climate Control System - 8086 assembly"
git branch -M main
git remote add origin https://github.com/<your-username>/smart-climate-control-8086.git
git push -u origin main
```

Replace `<your-username>` with your GitHub username.

## Step 6: Check the repo

Open your repo page on GitHub and check that:

- The README shows with the tables and the screenshots.
- `Project.asm` is there.
- `docs/Project_Report.pdf` opens.

## Later changes

```
git add .
git commit -m "Describe what you changed"
git push
```

## Common problems

| Problem | Fix |
|---|---|
| Screenshots not showing in README | File names must match exactly (lowercase, `.png`) |
| `remote origin already exists` | Run `git remote remove origin`, then add it again |
| Login or permission error on push | Use a Personal Access Token as the password, or sign in with GitHub Desktop |
| Empty `screenshots` folder not uploaded | Git ignores empty folders; the `.gitkeep` file is already there, so add your images and it works |
