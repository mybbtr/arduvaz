# Arduvaz

**English** · [Türkçe](README_TR.md)

A clean, modern and mobile-friendly theme for MyBB 1.8. Arduvaz is Turkish for *slate*, and the theme takes its name from the stone's grey-blue tones: a light background, dark slate accents, the Inter typeface and a card-based layout.

It covers the whole front end: the index, forum and thread pages, profiles, the member list, the user and moderator control panels, private messages, search and more.

The matching Admin CP style lives in its own repository: [mybbtr/arduvaz-admin](https://github.com/mybbtr/arduvaz-admin).

![Index](screenshots/index.png)

## Screenshots

### Forum

| Forum | Thread |
|---|---|
| ![Forum view](screenshots/forumdisplay.png) | ![Thread view](screenshots/showthread.png) |

| Profile | Member list |
|---|---|
| ![Profile](screenshots/profile.png) | ![Member list](screenshots/memberlist.png) |

| User CP |
|---|
| ![User CP](screenshots/usercp.png) |

### Mobile

| Index | Thread |
|---|---|
| <img src="screenshots/mobile-index.png" alt="Mobile index" width="320"> | <img src="screenshots/mobile-showthread.png" alt="Mobile thread" width="320"> |

## Features

- Responsive design: desktop, tablet and phone
- Keeps MyBB's core class names and the ids/names its JavaScript relies on, so quick reply, inline moderation and the other built-in features keep working
- Language friendly: texts come from `{$lang->…}` variables
- Per-page stylesheets: each page loads only the CSS it needs
- SVG icon set (`images/icons.svg`), no external icon library

## Installation

Requirement: MyBB 1.8 (tested on 1.8.41).

### Forum theme

1. Upload the contents of the `images/` folder to `images/arduvaz/` on your forum.
2. Upload `jscripts/arduvaz.js` to your forum's `jscripts/` folder.
3. In the Admin CP, import `dist/arduvaz-theme.xml` from **Templates & Style → Themes → Import a Theme**.
4. Make the theme the default, or let your users choose it.

### Admin CP style

The Admin CP style lives in its own repository: [mybbtr/arduvaz-admin](https://github.com/mybbtr/arduvaz-admin).

## Building from source

The theme source is kept as plain files:

```
templates/   templates (one .html file per template)
css/         stylesheets
theme.json   theme properties and the pages each stylesheet is attached to
images/      icons and images
jscripts/    arduvaz.js
dist/        theme XML, ready to import
```

`build.php` generates `dist/arduvaz-theme.xml` from these files and imports the theme into a running MyBB installation. It is meant to be run from MyBB's root folder (the path is in the `MYBB_ROOT` constant):

```sh
php build.php              # generate the XML and import it
php build.php --no-import  # only generate the XML
```

`deploy.sh` is specific to the Docker setup used for development: it copies the files into the local MyBB checkout and runs `build.php` in the `mybb` container. The path of the local checkout can be changed with the `MYBB_SRC` variable.

Development notes, areas left static and texts that have no language variable yet are in [NOTES.md](NOTES.md) (in Turkish).

## Copyright

© 2026 [MyBB.tr](https://mybb.tr). The theme credit link in the footer must stay visible.
