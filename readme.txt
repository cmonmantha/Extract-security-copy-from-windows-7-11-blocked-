# Rebuuild

Recover and rebuild old Windows Backup folders automatically.

Rebuuild is a simple Batch tool that scans legacy Windows backup sets (`Backup Files...`) and merges all internal folders into one rebuilt location.

Perfect for recovering games, files, Steam folders, documents, and old backups split across many backup folders.

---

# Why this exists

Old Windows backups often create structures like:

```text id="8d7v0f"
Backup Set 2026-03-18 200046
 ├── Backup Files 1
 ├── Backup Files 2
 ├── Backup Files 100
 ├── Catalogs
```

Your real folders are hidden inside those `Backup Files...` folders.

Rebuuild enters every backup folder, extracts the internal folders, and merges repeated folders automatically.

---

# Features

✅ Auto detects Backup Files folders
✅ Rebuilds original folders
✅ Merges repeated folders automatically
✅ Preserves subfolders and files
✅ Creates output folder automatically
✅ No installation required
✅ Lightweight `.bat`

---

# How to use

## 1. Download

Download:

```text id="ofi8ja"
Rebuuild.bat
```

---

## 2. Place anywhere

Put the file anywhere on your PC.

---

## 3. Run it

Double click:

```text id="6rq2if"
Rebuuild.bat
```

---

## 4. Enter your backup path

Example:

```text id="0n8t3n"
D:\ASSUSFORCE\Backup Set 2026-03-18 200046
```

---

## 5. Wait

The tool will scan:

```text id="kkvzz9"
Backup Files 1
Backup Files 2
Backup Files 3
...
```

And rebuild everything into:

```text id="eqb1se"
D:\Rebuuild
```

(Automatically created on the same drive)

---

# Example

## Input

```text id="x4m5m2"
D:\Backup Set\
 ├── Backup Files 1\Steam\Game A
 ├── Backup Files 2\Steam\Game B
 ├── Backup Files 3\Documents
```

## Output

```text id="04y2ls"
D:\Rebuuild\
 ├── Steam\Game A
 ├── Steam\Game B
 ├── Documents
```

---

# Requirements

* Windows 10 / 11
* Administrator recommended
* Built-in `robocopy`

---

# Safe to use?

Yes.

Rebuuild:

✅ Only copies files
✅ Never deletes source files
✅ Never modifies backup folders

---

# Common Uses

* Recover old game libraries
* Restore Steam folders
* Recover documents/photos
* Merge split Windows backups
* Explore old HDD backups

---

# Troubleshooting

## Path not found

Make sure you enter the full path:

```text id="7adg8g"
D:\Backup Set 2026-03-18 200046
```

---

## No Backup Files folders found

Check that inside the folder you have:

```text id="u7h5yt"
Backup Files 1
Backup Files 2
Catalogs
```

---

# Roadmap

* GUI version
* EXE version
* Progress bar
* Duplicate detector
* Multi-language support

---

# License

MIT License

Free to use and modify.

---

# Author

Created by the Rebuuild project.

---

# Support

If this helped recover your files, star the repo ⭐
