# PlexMonitor user guide

PlexMonitor turns your Plex Media Server into a library website. It shows what's in your Movies, TV, Music and Audiobooks libraries, what's playing right now, who watched what, and anything in the library that needs tidying up. Everyone at home can browse it from a computer, phone or TV browser.

This guide covers installing PlexMonitor, setting it up and using the site. For the technical details of the Docker image, see the [README](../README.md).

## Contents

1. [What you need](#1-what-you-need)
2. [Installing](#2-installing)
3. [First-time setup](#3-first-time-setup)
4. [Getting around](#4-getting-around)
5. [Overview](#5-overview)
6. [Library pages](#6-library-pages)
7. [Music and audiobook extras](#7-music-and-audiobook-extras)
8. [Activity: now playing and history](#8-activity-now-playing-and-history)
9. [Cleanup](#9-cleanup)
10. [Collections and playlists](#10-collections-and-playlists)
11. [Settings](#11-settings)
12. [About, refreshes and logs](#12-about-refreshes-and-logs)
13. [Keeping PlexMonitor up to date](#13-keeping-plexmonitor-up-to-date)
14. [Who can do what](#14-who-can-do-what)
15. [Changing setup later](#15-changing-setup-later)
16. [Troubleshooting](#16-troubleshooting)
17. [Privacy](#17-privacy)
18. [Uninstalling](#18-uninstalling)

---

## 1. What you need

- A **Plex Media Server**, and the Plex account that owns it (or has admin access to it).
- One of these to run PlexMonitor on:
  - a **Windows 10 or 11** PC (64-bit), or
  - a **Linux server or NAS** with Docker (and, if you like, Portainer).
- A web browser to use the site. Any modern browser works, on a computer, phone or tablet.

PlexMonitor only reads your library to build the site. It changes Plex only when you ask it to, such as making a collection or fixing an item from the Cleanup list.

## 2. Installing

### Windows

1. Download **PlexMonitor-Setup-&lt;version&gt;.exe** from the [latest release](https://github.com/mrpaulwasserman/plexmonitor-download/releases/latest).
2. Run it. If Windows shows "Windows protected your PC", click **More info**, then **Run anyway**. The installer isn't code-signed, which is why Windows warns.
3. Click through the installer. It doesn't need admin rights. When it finishes, setup opens in your browser (see [First-time setup](#3-first-time-setup)).

The Windows app's site opens in a browser on that PC. To use PlexMonitor from other devices at home, run it in Docker instead.

### Docker: one command

On the server, run:

```bash
curl -fsSL https://raw.githubusercontent.com/mrpaulwasserman/plexmonitor-download/main/install.sh | sh
```

It makes a `plexmonitor` folder in your home folder, picks a free port, starts PlexMonitor and prints a link such as `http://192.168.0.10:8790/setup`. Open that link in any browser at home.

### Docker: Portainer

In Portainer, open **Stacks**, then **Add stack**, paste the stack from the [README](../README.md#with-portainer) and click **Deploy the stack**. Then open `http://<your server>:8790/setup`.

## 3. First-time setup

Setup has three steps.

1. **Sign in.** Click **Sign in with Plex**. A Plex page opens in a new tab; sign in there and approve PlexMonitor. Plex then brings you back, that tab closes, and setup carries on in the first tab.
   - If you prefer, open **Use a Plex token instead** and paste a Plex token.
2. **Choose libraries.** PlexMonitor finds your Plex server and lists its libraries. Untick any you don't want on the site. Home videos and personal libraries start unticked.
3. **Build your library.** PlexMonitor reads your libraries and builds the site. On a large library this takes a few minutes. When it says **Installation complete**, click **Open my library**.

**Covers** (posters and album art) are downloaded separately, because on a big library it can take an hour or more. Click **Download covers now** at the end of setup, or start it later from **Settings > Plex > Covers**. You can keep using the site while they download; a bar at the top shows the progress, and the page refreshes itself when it's done.

## 4. Getting around

The bar at the top of every page has:

- **Tabs:** Overview, Movies, TV, Music, Audiobooks and Activity, plus Cleanup when it's turned on. On a phone, the tabs sit at the bottom of the screen.
- **More** (the ⋯ button), a menu with:
  - **About**: the version, library details, the refresh schedule and the logs.
  - **Help videos**: seven short videos that walk through the site.
  - **Take the tour**: a short walk-through of every page.
  - **Wrapped**: a year in review for one person or everyone (see [Activity](#8-activity-now-playing-and-history)).
  - **Sound effects**: turns the site's sounds on or off.
  - **Send a suggestion**: opens a suggestion form on GitHub (you need a free GitHub account, and suggestions are public).
  - **Report a bug**: opens a bug report form on GitHub with your PlexMonitor version filled in (you need a free GitHub account, and reports are public).
- **Settings** (the gear): themes, pages and other options for the site.
- **Ask** (the speech bubble), when Claude is set up (see **Settings › Claude**): ask questions about the library, such as "Which 90s comedies haven't been watched?", answered by Claude from the site's own data. It's an AI chat, so check anything important.

## 5. Overview

The Overview page is the front page of your library:

- **The colored bar** shows how the total play time splits between movies, TV, music and audiobooks. Click a color to jump to that library.
- **A card for each library** shows its size, its top genres and more.
- **The growth chart** shows how the library has grown over the years. Press **Play** to watch it fill up.
- Further down are the **biggest import days** and a **health score** for each library.

## 6. Library pages

Movies, TV, Music and Audiobooks all work the same way.

### Search

Type in the search box at the top: part of a title, or a director, actor or studio. Suggestions appear as you type, both titles and ways to filter. Pick a suggestion such as **Director: Steven Spielberg**, and the whole page filters down: the counts, quick picks, charts and list all show just those titles.

Press **/** on the keyboard to jump to the search box.

### Quick picks

Quick picks are one-click shortcuts under the search box, such as **Watched**, **Never watched**, **Added in the last week** and **Highest rated (8+)**. Each shows how many titles it matches.

**Watched** and **Never watched** count plays by everyone on your Plex server, not only your own account. Each title's details list who has watched it (**Played by** for music, **Listened by** for audiobooks); click a name to see everything that person has played.

### Filters

Click **Filters** for more control: ranges for year, runtime and rating, and genres (type in **Find a genre** to search them). The button shows how many titles match before you apply.

Every filter shows as a chip. Click a chip's **X** to remove it, or **Clear all** to start over. Filters combine, so you can narrow things down step by step.

### Charts

The charts are clickable. Click a bar, such as **Comedy**, and the page filters to those titles. Click another, such as **2010s** in the decade chart, and you get comedies from the 2010s.

When you have more than one movie or TV library, **By library** shows how many titles each one holds; click a bar to see just that library.

### The list and details

Below the charts is the full list.

- Click a column heading to sort by it.
- Switch between **Table** and **Grid** to see the list as rows or as covers.
- Click a title to open its details: the cover, year, genre, network or studio, and more.
- **Open in Plex** takes you straight to that title in Plex, ready to play.
- **Print** above the list prints it as a clean report, with the filters you used, or saves it as a PDF.

### Editing titles

Click **✎ Edit** in a title's details to fix it in Plex:

- **Cover:** pick a new cover from the ones Plex offers and, if you've added keys in **Settings > Lookups**, from TMDB, Fanart.tv and Discogs.
- **Details:** change the title, year, description, genres and audience rating. Suggestions from TMDB and OMDb appear under each field; click one to use it, or type your own.

**Save** shows what will change and asks you to **Confirm**. Changed fields are locked so Plex keeps them, the old values are backed up first, and **Undo** puts them back. That library's pages update about a minute later.

To change genres on many titles at once, tick them in the list (**Make a collection** starts picking), then choose **✎ Bulk Edit…**. You can add a genre to all of them, remove one, or rename one, up to 200 titles at a time, with one **Undo** for the whole batch.

### Over the Top Fun Facts

At the bottom of each library page, after **Fun facts**, are the big stats for the whole library:

- **Year in Review:** a premiere night show for each year, for everyone or one person. Press **Start the show**: the curtains open, the year's covers spin in 3D, awards such as most played, binge of the year and biggest fan come out of gold envelopes, and the end credits roll. **Skip to the awards**, **Next** and **Stop** (or the right arrow and Esc keys) move it along.
- **Binge detector**, **Rewatch champions** and **Devices** (with the most streams at once), from the watch history.
- **Records**, **Director and actor leaderboards**, **Ratings vs. plays** (hidden gems and guilty pleasures), **Genre DNA** and **Storage efficiency**.
- TV adds **Fastest finish** and a **Hall of Shame** of shows given up on; audiobooks show **Series completeness**.
- **Six degrees** connects any two actors through movies or shows in your own library.

Titles only marked as watched are left out of the watch-history stats. Turn the section off in **Settings > Pages**.

## 7. Music and audiobook extras

**Audiobooks**

- Quick picks include **short listens** (under five hours) and **long ones** (over twenty).
- Click an author in **Top authors** to see every book by them.
- Plays count whole listens: a book counts once for each time it was listened to all the way through, not once per chapter or part.
- The **Series** list keeps each series together, in order, with each book's number, so you always know which one comes next.

**Music**

- Browse by album or artist, or click a genre or artist in the charts.
- The **Playlists** tab shows your Plex playlists.

## 8. Activity: now playing and history

The **Activity** tab has two parts.

- **Now playing** shows what's playing on Plex right now and updates live. For each stream you see the title, who's watching, the device, progress and time left, and the technical details: whether it plays directly or is converted (transcoded), the quality and bitrate, and whether it's on your home network or away from home.
- **Watch & listen history** lists every play Plex has recorded: who watched or listened, what, and when.

In the history:

- **Time range:** the last day, 7, 30 or 90 days, 12 months, all time, or a single year. With **Last 1 day**, the **Over time** chart shows one bar per hour.
- **Filters:** turn libraries on or off, and pick one person or one platform. The tiles, charts and lists all follow what you've chosen. **Reset filters** puts them back.
- **Views:** Over time, Calendar, Time of day, Top titles, People, Devices, Binges and Recent.
- **People:** shows everyone, or only the person you picked. Click a person to see their own plays in the **Recent** view, with the same filters.

### Wrapped

Click **See your year: Wrapped** on the Activity page, or choose **Wrapped** in the **⋯** menu, for a recap of one year. Pick a person (or **Everyone**) and a year. It shows the hours played, top titles, biggest day, longest streak, biggest binge, time of day and more. **Save as image** makes a picture you can send. Turn it off in **Settings › Pages**. Anyone who can open the site can see anyone's recap, the same as Activity.

## 9. Cleanup

The **Cleanup** tab lists things in your library that need attention, grouped by type, such as:

- possible duplicates, and copies kept at different resolutions (a 4K and a 1080p, say)
- missing years, genres or ratings
- albums Plex has split in two

Each group shows how many items it has; click a group to open it. **Find it in Movies** (or TV, Music, Audiobooks) shows the item on its library page, and **Open in Plex** at the end of the row opens that title in Plex.

Each library has a **Refresh** button next to its name (for example **↻ Refresh Movies**). It rebuilds just that library from Plex, so after you fix something in Plex the list shows what's left. The other libraries keep their pages.

What you can do with items:

- **Exclude:** tick items that are fine the way they are, then click **Exclude**. They're hidden from the list.
- **Ask Claude to fix them:** tick items, then click **Ask Claude to fix them**. Claude works on them in Plex; a banner shows it's working, those items are locked meanwhile, and when it's done the fixed items leave the list straight away, and a box shows what Claude fixed (or why it couldn't). The box stays until you click **Close**. **Cancel** (in the floating box or the banner) stops Claude straight away; anything it already changed in Plex stays changed. For anything risky, such as deleting or merging files, Claude checks with you first.

**Ask Claude to fix** appears when Claude is set up: [Claude Code](https://claude.com/claude-code) installed and signed in on the PC that runs PlexMonitor, or a Claude API key in **Settings › Claude** (fixes also need Claude Code installed, which the Docker image includes). With a key, the button shows a cost estimate first. Without either, Cleanup still lists the problems and lets you exclude items; a note on the page says so.

Keeping a 4K and a 1080p copy on purpose? Tick **Hide copies kept at different resolutions** at the top of Cleanup to hide those items. Copies at the same resolution are still listed. **Ask Claude to fix** leaves these items alone.

To hide the Cleanup tab, click the **X** at its top right, or turn it off in **Settings > Pages**.

## 10. Collections and playlists

You can build Plex collections and playlists right from the site:

1. Find what you want with search or filters, for example every James Bond movie.
2. Tick the titles you want, or tick the box at the top of the list to pick the whole page.
3. A bar at the bottom counts what you've picked. Click **Add to collection**.
4. Pick an existing collection (they're listed with their covers and sizes), or type a new name and click **Create**.

PlexMonitor adds the titles to that collection in Plex and tells you when it's done. On the Music page it builds a Plex **playlist** from the albums you pick.

## 11. Settings

Click **Settings** at the top. Changes apply to the site for everyone who uses it. Click **Save** to keep them, or **Cancel** to put everything back. **Reset this tab** puts the tab you're on back to PlexMonitor's defaults (nothing is kept until you click **Save**).

| Section | What's in it |
|---|---|
| **General** | **Theme** (Retro VHS, Arcade Cabinet, Drive-In, Comic Book and more; Holiday changes with the seasons). With the Theme list selected, the up and down arrow keys preview each one. **Color scheme**, **Light or dark**, how play time is shown (hours, days, months or years), and **Extras** such as confetti and sound effects. |
| **Libraries** | PlexMonitor only. Every Plex library with a tick box. Untick one, such as a demo library added by mistake, and click **Save and update the site**: the site rebuilds without it, with its covers and watch history. Tick it again to bring it back. Nothing in Plex changes. |
| **Plex** | **Covers**: download missing covers, or download a library's covers again. **Open in Plex button**: open titles in the Plex web app (app.plex.tv), on your own Plex address, or hide the button. |
| **Pages** | Which tabs people can see, and which sections each page shows. Turn the **Cleanup** tab on or off here. |
| **Quick picks** | Which shortcuts appear on each library page. |
| **Refresh Schedule** | How often the library refreshes: every day at a time, every so many minutes, hours or days (no more often than every 15 minutes), or off. It shows when the next refresh is due, and **Refresh now** starts one straight away: tick the libraries you want rebuilt (all are ticked to start). |
| **Lookups** | Optional free lookup services that **Ask Claude to fix** can use to clean up your Plex data. Each has a card: click **Add key** (or **Add token**), paste the key from your free account and click **Check and save**. **Show me step by step how to get a key** walks you through signing up. **Change** and **Remove** are there once a key is saved. Each card shows how often the service was used, what it found and what it fixed. Keys are kept on the PlexMonitor computer only. See the list below. |
| **Alerts** | Optional. A message on your phone when something is wrong with Plex. See [Health alerts](#health-alerts). |
| **Newsletter** | Optional. A weekly e-mail to family about what's new. See [Weekly newsletter](#weekly-newsletter). |
| **Claude** | Optional. **Claude Code sign-in** shows whether Claude Code is signed in on the PC PlexMonitor runs on; it's used first, on your own Claude plan, and **Use this sign-in for PlexMonitor** turns it off (for example if it's a work account). The card shows when the sign-in runs out (about a month after signing in) and warns a week before; on Windows, **Sign in again** opens Claude Code's sign-in, which you approve in your browser, and the tray icon also warns a few days before it runs out. **Use a 1-year token** avoids the monthly sign-in: run `claude setup-token` in PowerShell on a PC with Claude Code, approve it in the browser, and paste the token it prints (see [Getting a 1-year Claude Code token](#getting-a-1-year-claude-code-token)). **Claude API key**: for PCs and servers without the sign-in, such as Docker; click **Add key** and follow **Show me step by step how to get a key** (a personal Claude Console account, billed for what you use). **Spending**: what the key has cost this month and in all, a link to the Claude log with each run's details, and a monthly limit ($10 to start) that stops Claude when it's reached. On PlexMonitor installs, including Docker, the key can be added or changed from any browser that opens Settings. |

**Save** keeps every tab's changes at once, including a new refresh schedule. If you close Settings with **Cancel**, the **X** or Esc after changing something, it asks whether to save first.

The lookup services on the **Lookups** tab:

| Service | What it adds | Key |
|---|---|---|
| **TMDB** | Descriptions, covers, years and genres for movies and TV shows | API Read Access Token |
| **Fanart.tv** | Covers for movies, TV shows and music albums | Personal API key |
| **OMDb** | IMDb audience ratings, plots, years and genres for movies and TV shows (about 1,000 lookups a day) | API key, e-mailed to you; click the activation link in the e-mail before pasting it |
| **Discogs** | Album years, genres, styles and covers | Personal access token |

Your own choices of sound on or off, recent searches and similar small things are kept in your browser only.

### Health alerts

PlexMonitor can send a message to your phone through the free **ntfy** app. Alerts are off until you turn them on in **Settings › Alerts**.

- **Plex isn't answering, and when it's back:** sent after about 3 minutes without an answer.
- **A stream keeps converting its video:** sent when one stream has been converting its video for over 10 minutes (you can change this).
- **A disk is low on space:** off to start. Tick it, set how many GB, and list the folders to watch, one per line, as the PlexMonitor computer sees them. If the disk is in another PC, use its network address, such as `\\SERVER\d$`. In Docker, only folders the container can see work.

To set it up:

1. Install **ntfy** on your phone from the App Store or Google Play.
2. In the app, tap **+** and enter the topic shown in **Settings › Alerts**.
3. Tick **Send me alerts**, choose the alerts you want and click **Save alerts**.
4. Click **Send a test** and check your phone.

Keep the topic private: anyone who knows it can read your alerts. **Make a new one** replaces it. Alerts say what's wrong, never who is watching or what. They go through ntfy's public server unless you enter your own, and they stop while the PlexMonitor computer is off or asleep.

### Weekly newsletter

A weekly e-mail with what's new, what's popular and a pick for each person. It never says who watched what, and nobody sees anyone else's address. It's off until you turn it on in **Settings › Newsletter**.

1. Choose the **Day** and **Time**, and type **Your name**.
2. Under **Send it to**, add each person's e-mail address and pick their Plex account, so their pick suits them. **Not on Plex** gives a general pick.
3. Under **Send it from**, choose your mail service, and enter your e-mail address and an app password (see below).
4. Click **Preview** to see it, and **Send a test to me** to get one yourself.
5. Tick **Send the newsletter** and click **Save newsletter**.

**Getting an app password.** An app password is a separate code your mail service makes for one program, so your real password never goes into PlexMonitor. For Gmail (the same steps, and those for Yahoo, iCloud and other services, are in PlexMonitor: **Show me step by step how to get an app password**):

1. **Turn on 2-Step Verification** at [myaccount.google.com/signinoptions/twosv](https://myaccount.google.com/signinoptions/twosv), if it isn't on already.
2. **Open App passwords** at [myaccount.google.com/apppasswords](https://myaccount.google.com/apppasswords) and sign in.
3. **Name it**, for example PlexMonitor, and click **Create**.
4. **Copy the 16 letters** Google shows. It shows them only once.
5. **Paste them** in the **App password** box and click **Send a test to me**.

The app password and addresses are kept in a settings file on the PlexMonitor computer, not encrypted, and never go on the site. Anyone who has an app password could also read that mailbox, so consider a free account just for the newsletter. Delete the app password on the same Google page to stop it working. Outlook.com and Hotmail can't be used, because they don't accept passwords from other programs.

**In Docker,** anyone who can open the site can see and change these settings, including the addresses, and what you type travels over your home network without encryption. The saved password is never shown.

### Getting a 1-year Claude Code token

Claude Code's normal sign-in runs out about once a month. A token lasts a year, so **Ask** and **Ask Claude to fix** keep working without signing in again. It uses your Claude plan (Pro, Max, Team or Enterprise) the same way the sign-in does. The same steps are in PlexMonitor: **Settings › Claude › Use a 1-year token › Show me step by step how to get a token**.

1. **Open PowerShell.** Click Start, type **PowerShell** and press **Enter**. Any PC with Claude Code works; it doesn't have to be the one PlexMonitor runs on.
2. **Check Claude Code is installed.** Type this and press **Enter**:

   ```
   claude --version
   ```

   You should see a version number, for example `2.1.347 (Claude Code)`. If PowerShell says *'claude' is not recognized*, install Claude Code from [claude.com/claude-code](https://claude.com/claude-code) first.
3. **Ask for a token.** Type this and press **Enter**:

   ```
   claude setup-token
   ```

   PowerShell says *This will guide you through long-lived (1-year) auth token setup for your Claude account*, and your browser opens.
4. **Approve it in the browser.** If you're asked to, sign in to your Claude account (the one with your Claude plan). The page says *Claude Code would like to connect to your Claude chat account*. Click **Authorize**. When it says *You're all set up for Claude Code*, close that tab and go back to PowerShell.
5. **Copy the token.** PowerShell now shows something like this (the real token is about 100 characters):

   ```
   ✔ Long-lived authentication token created

   Your OAuth token (valid for 1 year):

   sk-ant-oat01-Xy7Qm2…9fKpLw-AbCdEf
   ```

   Select the whole token with the mouse, from `sk-ant-oat01-` to the last character, and press **Ctrl+C**. A long token may wrap onto a second line: select all of it. It's shown only once.
6. **Paste it into PlexMonitor.** In **Settings › Claude**, on the **Claude Code sign-in** card, click **Use a 1-year token** (or **Replace token**), click in the box, press **Ctrl+V** and click **Check and save**. PlexMonitor checks it with one tiny question. When it works, the card says, for example, **Token until Dec 18, 2027**.
7. **Clear the screen.** Back in PowerShell, type `cls` and press **Enter**, then close it, so the token isn't left on screen.

You can ignore the line *Use this token by setting: export CLAUDE_CODE_OAUTH_TOKEN=&lt;token&gt;*: PlexMonitor does that for you. PlexMonitor warns a week before the token runs out; then repeat these steps and click **Replace token**. Keep the token private: anyone with it can use your Claude plan. PlexMonitor keeps it on its own computer only. To stop a token working, revoke it at [claude.ai/settings/claude-code](https://claude.ai/settings/claude-code) and make a new one.

## 12. About, refreshes and logs

Open **⋯ > About** to see:

- the **version** of PlexMonitor
- the Plex server, libraries and number of titles
- when the library was last updated, the refresh schedule and when the next refresh is due
- how many covers haven't been downloaded yet
- whether **Ask Claude to fix** is available

**Text size** (Small, Normal, Large or Larger, saved in your browser) is in **Settings › General**; visitors who can't open Settings find it in About. About also has **What's new**, the changes in this version (it opens by itself once after an update), **Take the tour**, the walk-through new visitors see the first time, **Send a suggestion** and **Report a bug**.

To refresh straight away, use **Settings > Refresh Schedule > Refresh now**. It reads the libraries you tick again, so new additions show up without waiting for the next scheduled refresh. An **Updating your library** bar at the top of the page shows its progress, and the page reloads when it's done. If a refresh stops partway, About › Logs shows it with a red dot and the reason. If a refresh is already running, About says so.

**⋯ > Logs** (on PlexMonitor installs) opens PlexMonitor's three logs: the **Library log**, with every library refresh one after another (it also says how the last one ended), the **Claude log**, with one line for every Ask question and Ask Claude to fix run (sign-in or API key, turns, tokens and cost; for the sign-in, what it would have cost on a key, not billed), and the **Program log**, with startups and any problems. Newest lines are at the bottom, and each log keeps its newest 25 MB, dropping the oldest lines as it grows. Click one to read it, or **Download** it to send to someone helping you. Plex tokens and email addresses are hidden in the logs. On Windows, right-clicking the PlexMonitor icon by the clock also gives you **Open logs folder**, **Refresh PlexMonitor library and covers** and **Download missing covers**.

## 13. Keeping PlexMonitor up to date

**Your library** refreshes by itself on the schedule in **Settings > Refresh Schedule** (every day at 3:30 AM to start, in the PlexMonitor computer's time). Use **Refresh now** on that tab to refresh sooner. On Windows the schedule runs while PlexMonitor is running, which it is from sign-in; a refresh missed while the PC was off runs once when it's back.

**PlexMonitor itself:**

- **Windows:** download the newer installer from the [latest release](https://github.com/mrpaulwasserman/plexmonitor-download/releases/latest) and run it. Choose **Update**. Your sign-in, settings and library are kept.
- **Docker:** run the install command again:

  ```bash
  curl -fsSL https://raw.githubusercontent.com/mrpaulwasserman/plexmonitor-download/main/install.sh | sh
  ```

  Or, in the `plexmonitor` folder, run `docker compose pull` and then `docker compose up -d`.
- **Portainer:** open the stack and click **Update the stack** with **Re-pull image and redeploy** turned on.

## 14. Who can do what

PlexMonitor has no logins or passwords.

- **Everyone who can open the site** can use every page and tool: search, Activity, Cleanup, collections, Settings, cover downloads and **Refresh now**.
- **The setup page** is open to any browser until the first setup is done. After that, the Plex sign-in, server and library choices can only be changed on the computer PlexMonitor runs on. Other devices see a short "already set up" note.
- **Alerts and Newsletter settings:** on Windows, only on the PC PlexMonitor runs on; in Docker, anyone who can open the site.
- **Other websites** can't send changes to PlexMonitor, and your Plex token never reaches a browser.

Because there's no password, anyone on your home Wi-Fi can change PlexMonitor's settings and, through Cleanup and collections, your Plex library. If you have guests, consider putting them on your router's guest network.

**Who can open the site at all:**

- **Windows app:** only a browser on the same PC.
- **Docker:** any device on your home network, at `http://<your server>:8790/site/`. To keep it to the server only, set `PLEXMONITOR_BIND` to `127.0.0.1` in the compose file.

PlexMonitor isn't reachable from the internet unless you set that up yourself on your router, which isn't recommended.

## 15. Changing setup later

To switch libraries on or off, use **Settings > Libraries**; no setup needed. To sign in to Plex again or switch servers:

- **Windows:** right-click the PlexMonitor icon by the clock and choose **Settings and setup**, or use the setup shortcut in Start menu > PlexMonitor.
- **Docker:** setup only opens on the server itself. From your PC, open an SSH tunnel to the server, using the same port on both sides:

  ```bash
  ssh -N -L 8790:127.0.0.1:8790 <user>@<your server>
  ```

  Then open `http://localhost:8790/setup` on your PC. Close the tunnel when you're done.

## 16. Troubleshooting

**"This site can't be reached" from another device (Windows app).**
The Windows app only answers on its own PC. Use the browser on that PC, or run PlexMonitor in Docker to use it from other devices.

**"This site can't be reached" (Docker).**
Check the container is running with `docker ps`, and that you're using the right port: `docker logs plexmonitor` shows it.

**"Getting your library ready".**
PlexMonitor has just started and is still connecting to Plex. The page reloads itself every few seconds.

**"PlexMonitor is already set up" when you open `/setup`.**
Setup is locked after the first setup. See [Changing setup later](#15-changing-setup-later).

**The browser says "Not secure".**
PlexMonitor uses plain HTTP on your home network, so browsers show this label. The Plex sign-in happens on Plex's own, secure page. In Docker, lookup keys, a Claude key and the newsletter's app password are typed over that plain connection, so only enter them on a network you trust.

**New titles don't show up.**
Use **Settings > Refresh Schedule > Refresh now**, or wait for the next scheduled refresh.

**Covers are missing.**
Start a download from **Settings > Plex > Covers**. Big libraries can take an hour or more.

**Ask or Ask Claude to fix isn't there.**
Open **Settings › Claude**. Either sign in to Claude Code on the PC PlexMonitor runs on (and leave **Use this sign-in for PlexMonitor** ticked), or add a Claude API key. If they disappeared after working before, Claude Code's sign-in has most likely run out (it lasts about a month): click **Sign in** there, or save a 1-year token with **Use a 1-year token** so it only happens once a year. On Windows, fixes with a key also need Claude Code installed. If the monthly limit on the Spending card is reached, Claude pauses until next month or until you raise it.

**Sign-in stopped working** (for example after changing your Plex password).
Sign in again from setup. See [Changing setup later](#15-changing-setup-later).

**Something else went wrong.**
Open **⋯ > Logs**, open the **Library log**, **Claude log** or **Program log** and click **Download**. Share it when you ask for help: Plex tokens and email addresses are already hidden in it.

## 17. Privacy

- Your Plex sign-in is saved only on the computer that runs PlexMonitor:
  - Windows: `%USERPROFILE%\.plex-reports\`
  - Docker: `data/.plex-reports` in the `plexmonitor` folder
- The library site never contains your Plex token, server address or file paths.
- PlexMonitor talks to your Plex server, plex.tv (to sign in), Audible's public catalog (for audiobook series), Wikidata (for movie box office figures), and any lookup services you've added a key for on the **Lookups** tab (TMDB, Fanart.tv, OMDb, Discogs). It downloads public lists from them and matches them on your computer; your library itself isn't sent anywhere.
- If you turn them on, alerts go through ntfy and the newsletter goes through your own mail service, to the people you list.

## 18. Uninstalling

- **Windows:** Start menu > PlexMonitor > **Uninstall PlexMonitor**, or Windows Settings > Apps. It asks whether to also remove your library files and Plex sign-in; choose **No** to keep them for a later reinstall.
- **Docker:** in the `plexmonitor` folder, run `docker compose down`. Then delete the folder to remove your settings, sign-in and library. With Portainer, remove the stack and then the `plexmonitor-data` volume.

---

PlexMonitor isn't affiliated with or endorsed by Plex, Inc.
