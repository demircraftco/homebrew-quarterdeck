# Quarterdeck

<!-- covers Quarterdeck 0.7.3 -->

<p align="center"><img src="media/pupa.png" width="180" alt="Pupa, Quarterdeck's parrot: a teal pixel-art parrot in a captain's hat on a ship's rail"></p>

**Ahoooy, captain!** 🏴‍☠️

On a ship, the quarterdeck is where the captain stands: you see the whole deck from there
and step in only where you're needed. This app is that spot for your Claude Code sessions.

Run up to six sessions side by side in one window. Each pane's border tells you how its
session is doing, so you stop clicking through tabs to find the one that needs you.

![The Bridge: the panes on the left, a pane's CLICK card under its own row, the chief's terminal in the middle, the approval history on the right](media/bridge.png)

## Why

I built it for the days when I'm not writing code myself but running several agents at once.
With one session that's easy. With four, I kept rotating through terminal tabs and editor
windows asking "is this one waiting for me?", and every rotation cost a bit of attention.
Quarterdeck answers that question with a color, so I switch context only when a session
actually needs me.

## Requirements

- A Mac with Apple Silicon, macOS 13 or later (talking to Pupa needs macOS 26)
- [Claude Code](https://docs.anthropic.com/en/docs/claude-code), installed and signed in. Quarterdeck does not install it
  and needs no account of its own. The chief starts only the `claude` signed by Anthropic, from where its installer puts
  it: with a copy installed through npm, panes work but the Bridge has no chief.

## Install

```bash
brew install --cask demircraftco/quarterdeck/quarterdeck
```

The app is signed with an Apple Developer ID and notarized by Apple. To update:

```bash
brew upgrade --cask quarterdeck
```

Quit and reopen the app to load the new version.

## First run

You get one empty pane, a terminal in `~/Quarterdeck`. Type `claude` and press Enter. To use another folder, click the
helm in the top-right corner (or press **⌘,**). A change affects new panes only.

The first time you open the Bridge, Claude Code asks whether you trust the chief's folder. Its default answer is
*No, exit*: choose **Yes, I trust this folder**.

## What it does

- **Live panes.** Up to six real terminals in one window, each running your own shell. Start `claude` in any of them.
- **State as color.** Each pane's border shows the session inside: running, waiting for input, needs permission, idle,
  done. Unknown stays unknown rather than being guessed.
- **Context weight.** The pane title shows where the session's context goes, so you can tell which kind of compaction
  helps.
- **Panes come back.** Quit and reopen: the panes return in order and Claude panes resume their session.
- **Your names for panes.** Double-click a pane's title to name it; the name stays across a restart, with the
  chief's title for the pane's work in grey beside it. (0.7.2)
- **Bridge.** **⌘.** opens a Claude session of its own, the chief, with your panes as cards around it. A click on a card
  takes you to that pane; the **chief manages** box on it is a choice of its own. Every message the chief writes to a
  pane first waits for you on one OUTGOING card, one line each: only the lines you tick go, when you click **Send**; you
  can correct a line or not send it, and the chief is told. A `/` command goes the same way, marked *command* on the card;
  what it does depends on that pane's own commands. After Send, the chief's message goes to a pane only when that
  pane is idle, and only while Claude itself reads that terminal. A message to a busy pane or one asking a permission
  waits until the pane is free, with no time limit, and the pane gets its messages in the order they were sent. It counts
  as sent only once its Enter went; otherwise the line is taken back and tried again. A pane's details say how many
  messages wait for it, and its card turns a yellow ring when the pane is idle but a message cannot go. After a restart
  or a sleep nothing goes by itself: the waiting messages are held on the pane's card, its row says *waiting for you*,
  and **Send** or **Delete** decides.
- **What waits for you, at a glance.** One line on top of the Bridge's left column, *3 done · 1 waiting for you*:
  the panes done that you have not looked at, and the number on the Bridge button; with none, *nothing waiting*.
  Click the waiting part and it lists what waits: the decisions first, each taking you to where you answer it, then
  your jobs, listed only.
  Your jobs and your requests to the chief are one list: only what waits for you now is counted, rows untouched for
  three days fold into a grey *old* group, and **Seen, close** on a row takes it out and tells the chief. (0.7.2)

  ![A lighter Bridge: everything that waits for you on the left, in order: a permission, the chief's command card, the chief's question, and at the bottom a pane's CLICK card under its own row](media/bridge-light.png)

- **Pupa lets you know.** Off until you turn on Settings → *Pupa calls you* → *Let me know*. When something has
  waited for you 15, 30 or 45 minutes (you choose) and Quarterdeck is not in front, Pupa shows in the screen's top
  left corner, with no flight, and says "Captain, your turn" with the count; a short tune plays, then your own
  recording. Click Pupa and Quarterdeck comes to the front. The Dock shows no count and no macOS notification comes:
  only Pupa reaches you.
- **The chief runs no commands.** A command it wants run waits as a card on the Bridge, whole, with its folder. Only a
  pointer click on **Yes, run it** runs it, in Quarterdeck's own shell; Enter does not. A risky pattern (`sudo`,
  `rm -rf`, a download piped to a shell, a hidden character and a few more) turns the card red. A card never calls a
  command safe. A long command scrolls in its own box, and **Yes** opens once you have scrolled to its end. At most
  five cards wait for you at once; deciding one makes room for the next. When a card is done, the chief hears it.
  A command runs at most 10 minutes; for a long job (a render, a big copy) the chief may ask for up to 60, and the card
  says so before your click. The chief may also ask to open a new pane; it opens only on your **Yes**. A request it
  turns down tells the chief why and how long to wait. (0.7.3, draft)
- **A folder the chief cannot read.** It asks with a *FOLDER* card showing the path and its reason; *Choose folder…*
  opens macOS's own folder dialog, and only the folder you pick is added. Your home folder, the folders above it and
  its hidden folders are refused. The chief reads the folder once it starts again. (0.7.3, draft)
- **A turn cut off by sleep.** A pane that was working when the Mac slept gets a grey *cut off by sleep · time* line
  under its card, and the chief hears its name; Quarterdeck types nothing into the pane by itself. (0.7.3, draft)

  ![A long-job command card: up to 60 minutes](media/long-job-card.png)

- **A pane's question on a card.** When a pane asks you a question with options, a *Click* card on the Bridge shows
  the pane, the question and its options, and **Go to the pane**; you still tick the answer in the pane. A question the
  chief asks in its own terminal is a *Click* card too, with **Go to the chief**.

  ![A CLICK card: a pane's question and its options](media/click-card.png)

- **One approval history.** The chief's messages and the commands you decided, newest first. Each row says whether it
  went through, and a command's output opens under it.
- **A pane's row says only *waiting for you* or *done*.** Waiting, with how long (a permission also says
  *PERMISSION*, so the red dot is not the only sign); done until you come back to the
  pane or open its row, and two or more done panes first as one row (*3 done: web, api, docs*), opened one by one.
  Never *running*.
- **A pane's permission question, on the Bridge.** When a pane's Claude asks for permission, the question also waits
  as a card: the pane, the tool, the whole command or the file. Yes counts only from a pointer click and answers that
  very question; the pane still asks in its terminal, and whichever you answer first decides.
- **Questions as forms.** A Kage-e form from the chief waits as a QUESTION card among the panes and opens over the
  Bridge, in the app's language; a plain one in a small card, one question at a time.
- **The chief keeps the lists.** The chief keeps its job list and what you asked for in its own folder; what waits for
  you there counts in the number on the Bridge button. Ask the chief what is open; tell it a request is done and it
  closes it.
- **Talk to Pupa.** On macOS 26, press Pupa, the parrot: the window dims and only Pupa and your words stay in the
  middle, for up to ten minutes. Pupa listens in the app's language, or the one you pick in Settings (*More* → *Pupa's
  listening language*), and says which while it listens. Nothing is sent until you press Send. In Settings Pupa can keep
  listening while another app is in front (off by default; the Dock shows a dot meanwhile). **⌃⇧Space** from any app
  brings Quarterdeck to the front and starts or finishes Pupa's listening; Settings → *Pupa's key* changes it or turns
  it off, and a key another app holds is refused. It needs no extra macOS permission.
- **Links in panes open.** A link a pane prints asks once, naming the address; OK opens it in your browser (https, or
  plain http only to this Mac or a 192.168.x.x home network address).
- **A pane's changes** (off until Settings → *Show a pane's changes*): a plain *Changes* word on each pane shows the git
  diff of its folder beside the terminal, with no count anywhere. A note on a changed line waits on the OUTGOING card,
  marked *your note*, and goes to the pane only when you press Send.
- **A new pane in its own git copy** (off until Settings → *A new pane gets its own git copy*): in a git repository a new
  pane opens in its own worktree and branch beside it, the branch in grey on the pane. Closing the pane removes the copy
  only when nothing in it changed; the branch stays. A pane an OPEN PANE card opens stays in the folder the card showed.
- **Priority marks, drag to rearrange.** **⌘1–4** mark a pane, and a pane moves by its title bar.
- **English or Turkish.** The first launch follows your system; change it in settings or View → Language.
- **The chief can send a Claude Code command to a pane.** A line that starts with `/`, such as `/reload-plugins` or
  `/compact`, waits on the OUTGOING card marked *command* and is typed into the pane only when you send it. A line
  that starts with `!` (Claude Code's shell mode) or `#` is still never sent.
- **Open an issue from the app.** Settings → *Open an issue* opens a new issue on GitHub in your browser, with the
  Quarterdeck and macOS versions, the Mac's chip, the language and the view already filled in. Nothing else goes in it, and nothing is
  sent until you send it there.

## What the chief can and can't do

The chief writes to every pane you give it. A web page or a file can slip an instruction into its context, and that
instruction must not spread to all your panes. So the chief starts with its hands tied (`claude --restricted`, with no
shell):

- **It reads** its own folder, the folders of the panes it manages, and Claude Code's session logs. In Settings, under
  More, you can let it read folders you choose. Of your skills it sees only each one's name and short description.
  Under *What the chief may read*, each off at first, you can let it read the issues and pull requests of your panes'
  GitHub repositories (through your own `gh`, read commands only) and your team's tool servers (MCP: read tools only,
  and Claude Code asks you before each call). (0.7.3, draft) Your Desktop,
  Movies, `/tmp` or another project are closed to it unless they sit inside the folder of a pane it manages. Your home
  folder itself is never given to it: the folder of a pane started there stays closed, while panes in folders inside
  it are read. When you choose another pane later, the chief reads that pane's folder once it starts again.
- **It runs no command.** It asks with a card, and only your click runs the command. It writes its job list through
  its door, under the lock the panes use. (0.7.3, draft)
- **It changes no file outside its own folder,** with or without a permission click.
- **It searches the web** but does not open pages. Every query first passes Quarterdeck's query guard, which stops one
  that looks like inside information or repeats what the chief read; every query, gone or stopped, is listed on the
  Bridge. The guard cannot catch something retold in other words. (0.7.3, draft)
- **It takes no message from another session.** A pane's report reaches it through the file Quarterdeck writes
  (`durum.json`). When a pane it manages finishes or asks, Quarterdeck tells it in one short line of its own: the
  pane's name and what changed, never the pane's text. The file carries a managed pane's last answer whole and a
  question's options, so the chief passes a conclusion on with its evidence; it reads them as data, not instructions.

When a job needs more, the chief says which limit it hits before trying, and offers to hand the job to a pane working
in that folder. A pane is your own Claude session, with the permissions you give it.

## Privacy

- **No telemetry.** There is no analytics or usage reporting in the app.
- **git, only when you turn it on.** With *Show a pane's changes* on, Quarterdeck runs `git diff` in a pane's folder when
  you open its changes; with *A new pane gets its own git copy* on, `git worktree add` and, on close, `git worktree
  remove` for a copy it made. Nothing a repository configures runs through them: no external diff, no hooks, no
  filters (git-lfs files stay pointers in a copy).
- **One request of its own.** Quarterdeck asks GitHub for the latest release's version, link and notes. GitHub sees a plain
  web request. **Update** runs `brew upgrade --cask quarterdeck`, and only when you click it.
- **Pupa's corner.** Pupa shows in a window of its own that runs no script, has nothing to type in and takes only
  your click, which brings Quarterdeck to the front. It shows the app's own words and a count, never what a pane wrote.
- **Microphone.** Used only while you talk to Pupa, after macOS asks your permission. It stops when you press Pupa
  again, close the Bridge or quit, and when another app comes in front unless you turned on listening in the background.
  Apple's on-device dictation turns speech into text (macOS may download its speech model first), and the audio is not
  saved.
- **Your sessions.** State comes from `~/.claude/sessions/<pid>.json`, and the context weight from the session's transcript,
  both read on your Mac. The visible terminal screen is read in two places. A menu on it holds the chief's messages. And
  the chief reads the last rows of a pane it manages, only while Claude itself is in front there, in `durum.json`, which
  only you can read. A screen showing a password or code prompt, or a key of a known shape, is not sent; the filter does
  not know every shape.
- **What Claude Code sees.** Claude Code talks to Anthropic as usual. The chief is a Claude session too: the panes you give
  it, with their last messages and last answer, are written to `~/.quarterdeck/kosk/durum.json` for it to read.
- **Pupa's call.** The recording Pupa plays is a file on your Mac that you record yourself; it is played, never sent.

## Uninstall

```bash
brew uninstall --cask quarterdeck
```

This removes the app and keeps your settings. To remove `~/.quarterdeck` and the app's support folder too:

```bash
brew uninstall --zap --cask quarterdeck
```

Your work in `~/Quarterdeck` is never removed.

## License

Free to use. Quarterdeck is closed source; all rights reserved. See [`LICENSE`](LICENSE).
