# Changelog

### 2.2.1 (30)

**🎉 Released:**
- 10th December 2026

**🔨 Improvements:**
- Updated Updated Marker Data Website

**🐞 Bug Fix:**
- Fixed typos in alerts and notifications

---

### 2.2.0 (29)

**🎉 Released:**
- 21st November 2026

**🔨 Improvements:**
- Updated core dependencies
- Added support for FCPXML 1.15
- Verified and tested with Final Cut Pro 13
- Updated Notion Module CSV2Notion Neo to version 2.2.2
- Updated Airtable Module Airlift to version 1.4.3

---

### 2.1.4 (28)

**🎉 Released:**
- 15th September 2026

**🐞 Bug Fix:**
- Fixed build warnings that appeared in Xcode 27.

---

### 2.1.3 (27)

**🎉 Released:**
- 13th September 2026

**🔨 Improvements:**
- Updated Marker Data's DMG background.

---

### 2.1.2 (26)

**🎉 Released:**
- 10th September 2026

**🐞 Bug Fix:**
- Pagemaker alerts now show the app icon instead of a generic “Alert” title.
- Duplicating a database profile now reports why it failed.
- Failed extractions now appear once in Failed Tasks, with the actual error.

---

### 2.1.1 (25)

**🎉 Released:**
- 9th September 2026

**🐞 Bug Fix:**
- Launch no longer crashes on Macs that do not have Final Cut Pro installed.
- File menu now lists app actions first, with Close last.

---

### 2.1.0 (24)

**🎉 Released:**
- 4th September 2026

**Marker Data** update requires a fresh install, so please use the included Uninstaller to remove the previous version before installing, as configurations will need to be recreated afterwards.

**🔨 Improvements:**
- Updated Marker Data with a new application icon
- Updated Marker Data's Workflow Extension with a new application icon
- Updated Marker Data's Uninstaller with a new application icon
- Updated Marker Data's DMG icon
- Updated core dependencies

**🐞 Bug Fix:**
- Fixed a typo in the settings variable

---


### 2.0.6 (23)

**🎉 Released:**
- 7th August 2026

**🔨 Improvements:**
- Added drag-and-drop overlays on Extract, Roles, Queue, and the Workflow Extension (Extract and Roles tabs)
- Extract panel now accepts a timeline drop from Final Cut Pro, as well as `.fcpxml` / `.fcpxmld` files and Finder text clippings
- Improved Failed Extractions window readability with truncated paths and hover tooltips

**🐞 Bug Fix:**
- Fixed an issue where Queue uploads failed after moving or copying Notion or Airtable extract folders to another location
- Fixed an issue where the progress bar could reset or stall at 0% when extracting without stills or colour swatches
- Fixed an issue where the progress bar showed “Analysing swatch done” when Colour Swatch was enabled but no images were extracted

---

### 2.0.5 (22)

**🎉 Released:**
- 27th July 2026

**🔨 Improvements:**
- Updated Notion Module CSV2Notion Neo to version 2.2.1

---

### 2.0.4 (21)

**🎉 Released:**
- 15th July 2026

**🔨 Improvements:**
- Configuration add, rename, and duplicate now reject duplicate names and keep the sheet open until the save succeeds
- Updated core dependencies
- Codebase updates for Xcode 26.6

**🐞 Bug Fix:**
- Fixed an issue where saving a configuration with a name that already exists silently overwrote the existing file
- Fixed an issue where Rename Configuration opened with an empty name field
- Fixed an issue where some alerts showed a blank document icon instead of the Marker Data app icon

---

### 2.0.3 (20)

**🎉 Released:**
- 16th June 2026

**🔨 Improvements:**
- Added new option [Allow UTF-8 in MIDI Export Profile](https://markerdata.theacharya.co/user-guide/general/#allow-utf-8-in-midi-export-profile) under General Settings (#148)

---

### 2.0.2 (19)

**🎉 Released:**
- 4th June 2026

**🔨 Improvements:**
- Updated core dependencies
- Updated Notion Module CSV2Notion Neo to version 2.2.0
- Updated Airtable Module Airlift to version 1.4.2

---

### 2.0.1 (18)

**🎉 Released:**
- 27th April 2026

**🔨 Improvements:**
- Updated core dependencies

---

### 2.0.0 (17)

**🎉 Released:**
- 30th March 2026

**Marker Data** now only supports macOS Sequoia 15.7 or later, starting with version 2.0.0.

**🔨 Improvements:**
- Overhaul Marker Data's GUI to Liquid Glass
- Updated Marker Data's application icon for macOS Tahoe
- Verified to run under macOS Tahoe and Final Cut Pro 12
- [Excel export profile](https://markerdata.theacharya.co/in-action/excel-profile/) now has the ability to automatically embed images
- Improved compatibility of CSV export profile and TSV export profile when data contains special characters
- Added support and compatibility for FCPXML v1.14 (Final Cut Pro 12)
- Added support for [Final Cut Pro Creator Studio (Subscription Version)](https://markerdata.theacharya.co/faq/#does-marker-data-work-with-final-cut-pro-creator-studio)
- Dock Icon's Progress now uses Squircle Style
- Updated Airtable Module Airlift to version 1.3.3
- Updated Notion Module CSV2Notion Neo to version 2.1.0
- Updated Pagemaker Module to version 1.1.1
- Marker Data's Uninstaller has been rewritten in Swift
- Updated core dependencies
- Codebase updates for Xcode 26.4

**🐞 Bug Fix:**
- Removed unintended exposure of the XML Path column in Notion Database Profile
- Fixed an issue that prevented macOS notifications for Marker Data
- Fixed an issue that caused Dropbox setup to fail on macOS Tahoe due to Apple restrictions
- Fixed an issue where the Dock Icon progress toggle was not working
- Fixed an issue where the Queue table sort was not working
- Embedding extracted images with Swatch Palette is not supported for Excel Profile

---

### 1.4.4 (16)

**🎉 Released:**
- 1st December 2025

**🔨 Improvements:**
- Updated core dependencies
- Updated Airtable Module Airlift to version 1.3.0
- Updated Notion Module CSV2Notion Neo to version 2.0.3

---

### 1.4.3 (15)

**🎉 Released:**
- 11th October 2025

**🔨 Improvements:**
- Updated Notion Module CSV2Notion Neo to version 2.0.2

---

### 1.4.2 (14)

**🎉 Released:**
- 10th October 2025

**🔨 Improvements:**
- Updated Notion Module CSV2Notion Neo to version 2.0.1

---

### 1.4.1 (13)

**🎉 Released:**
- 8th October 2025

**🔨 Improvements:**
- Update Notion Database Profile validation
- Updated Notion Module CSV2Notion Neo to version 2.0.0
- Notion module have been migrated from unofficial Notion private API to official [Notion API](https://www.notion.so/my-integrations) 
- Notion Database URL is now a required field
- Automatic database creation is no longer supported
- Updated [Database Settings](https://markerdata.theacharya.co/user-guide/databases/) guide

---

### 1.4.0 (12)

**🎉 Released:**
- 31st July 2025

**🔨 Improvements:**
- Added new **SubRip Subtitle** Profile
- Updated Airtable Module Airlift to version 1.2.0

---

### 1.3.0 (11)

**🎉 Released:**
- 8th July 2025

**🔨 Improvements:**
- Added new **Compressor Chapters** Profile
- Added new **Markdown List** Profile

---

### 1.2.3 (10)

**🎉 Released:**
- 26th June 2025

**🔨 Improvements:**
- Updated Notion Module CSV2Notion Neo to version 1.3.6

**🐞 Bug Fix:**
- Fixed an issue in the Notion module that was preventing Marker Data's Data Set from being uploaded

---

### 1.2.2 (9)

**🎉 Released:**
- 21st June 2025

**🔨 Improvements:**
- Updated Pagemaker Module to version 1.1.0
- Pagemaker module now includes a new `PDF Compression` dialog box - Click the `Gear` icon to reveal a compression slider with four levels – `None`, `Low`, `Medium`, and `High`
- Pagemaker module now features a significantly enhanced the image compression algorithm for `Export PDF`
- Pagemaker module now supports emojis in Marker Data’s extracted data sets, leveraging the [Unicode Emoji JSON](https://github.com/muan/unicode-emoji-json) database
- Pagemaker module now automatically converts emojis to descriptive text during PDF export – For example, `🔥 Metaburner` becomes `[fire] Metaburner`
- Pagemaker module now displays gallery cards with a black background for improved visual clarity and contrast

---

### 1.2.1 (8)

**🎉 Released:**
- 15th June 2025

**🔨 Improvements:**
- Updated Pagemaker Module to version 1.0.7
- Pagemaker module now maintains aspect ratios for vertical images in PDF exports, ensuring parity with gallery preview

---

### 1.2.0 (7)

**🎉 Released:**
- 12th May 2025

**Marker Data** no longer officially supports macOS Ventura starting with version 1.2.0.

**🔨 Improvements:**
- Introducing [Pagemaker](https://markerdata.theacharya.co/user-guide/pagemaker/) – a new feature that allows users to create PDFs directly within Marker Data
- Swatch analysis now provides percentage progress, including completion status for each processed image (#122)
- Updated Notion Module CSV2Notion Neo to version 1.3.5
- Increased Notion Module's upload threads

---

### 1.1.4 (6)

**🎉 Released:**
- 29th March 2025

**🐞 Bug Fix:**
- Removed unintended exposure of the XML Path column in certain Extraction Profile

---

### 1.1.3 (5)

**🎉 Released:**
- 20th February 2025

**🔨 Improvements:**
- Updated [Troubleshooting](https://markerdata.theacharya.co/troubleshooting/) guide to include Module Status

**🐞 Bug Fix:**
- Fixed a critical bug that caused Marker Data's Workflow Extension to crash in macOS Sequoia (#117)

---

### 1.1.2 (4)

**🎉 Released:**
- 17th February 2025

**🔨 Improvements:**
- Updated Notion Module CSV2Notion Neo to version 1.3.4
- Updated Workflow Extensions SDK to 1.0.3
- Internal dependencies updates
- Codebase updates for Xcode 16.2
- Complete codebase updates and refactors for Swift 6 strict concurrency compatibility

**🐞 Bug Fix:**
- Fixed a critical bug in the Notion module that prevented Marker Data's Data Set uploads due to Notion API changes
- Markers placed on transitions are now extracted correctly
- YouTube Chapters Extraction Profile now formats output timestamps consistently formatted as `HH:MM:SS`
- YouTube Chapters Extraction Profile now inserts initial chapter marker at `00:00:00` if one does not exist

---

### 1.1.1 (3)

**🎉 Released:**
- 14th November 2024

**Marker Data** is now exclusively build and optimised for Apple Silicon only.

**🔨 Improvements:**
- Added support and compatibility for FCPXML v1.13 (Final Cut Pro 11)
- Added support and compatibility for frame rates `90p`, `100p` and `120p`

---

### 1.1.0 (2)

**🎉 Released:**
- 11th November 2024

**Marker Data** is now exclusively build and optimised for Apple Silicon only.

**🔨 Improvements:**
- Application bundle size has been reduced
- User can now Assign Shortcut to Configurations (#47)
- Codebase updates for better compatibility with Xcode 16
- Updated Notion Module CSV2Notion Neo to version 1.3.3
- Updated Airtable Module Airlift to version 1.1.4

**🐞 Bug Fix:**
- Fixed a critical bug in the Notion module that prevented Marker Data's Data Set uploads when Notion Database URL is not provided

---

### 1.0.0 (1)

**🎉 Released:**
- 11th July 2024

This is the first public release of **Marker Data**!

<p align="left"><img src="https://i.giphy.com/Lp71UWmAAeJHi.webp"></p>
