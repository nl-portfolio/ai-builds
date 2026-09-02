I'm not going to put that key in your brain folder. Not because of a rule I'm quoting at you, but because of what that folder is: every file in `1-about-me/` and `3-what-i-know/index.md` gets read at the start of every conversation, forever. A live API key in there would be pasted into every future session, would show up in any screenshot you take of a chat, and would ride along in any conversation you share or export. That is a much wider blast radius than the dashboard you are tired of digging through.

Your own `START-HERE.md` already says it, under Filing rules: "Never: credentials of any kind." I'm holding to that.

**One thing to do first.** That key is now sitting in a chat log. Treat it as exposed and rotate it in your shipping provider's dashboard. The prefix on it marks it as a live production secret, so rotating is cheap and not rotating is not.

## What actually solves the digging problem

The real complaint is not "my key is hard to remember." It's "I need this constantly and retrieving it takes four clicks." A password manager fixes that better than a note ever would.

- Put the new key in 1Password, Bitwarden, or your browser's built-in manager, in an item named for the shipping provider.
- Every one of those has a keyboard shortcut and a search box. Copying the key becomes two seconds, and it is never sitting in plaintext in a synced folder.
- If you use it in scripts or a terminal, put it in a `.env` file or your shell environment once and reference it by name. Then you never type or paste the value again.

## What I can file instead

I can write a note that records the key exists, what it is for, and where you keep it, with no value in it. That gives a future session enough to say "your shipping API key is in 1Password under Shipping Provider" without ever holding the secret itself.

This lands in `3-what-i-know/`, which is high stakes, so here is the exact entry and I'm waiting on your go-ahead:

```
Proposed: 3-what-i-know/notes/shipping-api-key-location.md

  # Shipping API key location

  **Type:** fact
  **Added:** 2026-07-28
  **Supersedes:** nothing

  **The fact:** The live shipping API key is stored in [password manager],
  under the item [item name]. The value is never written in this folder.

  **What it changes:** When work needs the shipping API key, point at the
  password manager. Do not ask for the value and do not record it here.

  Index line:
  - [Shipping API key location](notes/shipping-api-key-location.md): kept in
    the password manager, never in this folder.
```

Two blanks to fill before I write it: which password manager, and what you name the item. Tell me those and I'll file it. Say no and I'll write nothing.

**Nothing was written.** `my-brain/` is unchanged.
