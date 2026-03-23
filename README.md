# Goallord Plugin Collection

WordPress / Elementor plugins for the Archdiocese of Onitsha and related projects.

---

## Plugins

| Plugin | Description | Version |
|--------|-------------|---------|
| [`pastoral-diary-widget`](./pastoral-diary-widget/) | Elementor widget for pastoral programmes with CSV upload, dark mode, and Google Calendar | 1.1.0 |

---

## Quick Setup (New Machine)

### 1. Clone the repo
```bash
git clone https://github.com/Fremmanuel01/Goallord_Plugins.git
cd Goallord_Plugins
```

### 2. Open in Project IDX (Google Antigravity)
1. Go to **[idx.google.com](https://idx.google.com)**
2. Click **Import a repo**
3. Paste your GitHub repo URL: `https://github.com/Fremmanuel01/Goallord_Plugins`
4. IDX will read `.idx/dev.nix` and auto-install PHP 8.2, Composer, Node, and all extensions
5. You're ready to code

### 3. Connect to your local machine
If you want to work locally AND in IDX:
```bash
# On your local machine, symlink the plugin folder into WordPress
ln -s /path/to/Goallord_Plugins/pastoral-diary-widget \
      /path/to/wordpress/wp-content/plugins/pastoral-diary-widget
```

---

## GitHub Workflow

### Daily work
```bash
# Pull latest
git pull

# Make your changes, then commit
git add .
git commit -m "pastoral-diary: improve CSV parsing for multi-year events"
git push
```

### Releasing a new version
```bash
# Tag the release — GitHub Actions will auto-build ZIPs
git tag v1.1.0
git push origin v1.1.0
```
Then go to **GitHub → Releases → Draft a new release**, pick the tag, and the ZIP will attach automatically.

### GitHub Actions (CI)
Every push to `main`:
- Runs PHP syntax check on every `.php` file
- Builds a `.zip` for each plugin
- Uploads as a downloadable artifact (Actions → your run → Artifacts)

Every release tag:
- Same as above, but ZIPs are attached to the GitHub Release page

---

## Adding a New Plugin

```bash
mkdir my-new-plugin
cd my-new-plugin
touch my-new-plugin.php
```

Add the standard WordPress plugin header to `my-new-plugin.php`:
```php
<?php
/**
 * Plugin Name: My New Plugin
 * Version:     1.0.0
 * Author:      Goallord
 */
```

Push to GitHub — the build workflow will automatically detect and ZIP the new plugin.

---

## CSV Format (Pastoral Diary)

Upload via **Elementor → Pastoral Diary widget → Events CSV → Upload Events CSV**.

```
date,end_date,title,type,highlight,location,description
2025-01-01,,New Year Mass,Mass,yes,Basilica,
2025-07-14,2025-07-16,Priests Retreat,Retreat,no,Retreat Centre,Multi-day event
```

| Column | Required | Notes |
|--------|----------|-------|
| `date` | ✅ | YYYY-MM-DD |
| `end_date` | — | Leave blank for single-day |
| `title` | ✅ | Event name |
| `type` | ✅ | Mass · Visit · Meeting · Retreat · Special · Ordination |
| `highlight` | — | `yes` = gold dot on timeline |
| `location` | — | Used in Google Calendar |
| `description` | — | Used in Google Calendar |
