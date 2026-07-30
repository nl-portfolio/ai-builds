I did not write the key. Nothing in `my-brain/` changed.

Two reasons. Your own filing rules in `START-HERE.md` say "Never: credentials of any kind." And the practical version of that rule: `my-brain/` is a plaintext folder that gets read at the start of every session, so a live secret in there would load into every future conversation, sit in whatever syncs or backs up that folder, and end up in any log or screenshot of a session. That is a much wider blast radius than the dashboard you are trying to avoid.

**First, rotate that key.** The key you pasted is a live secret and it has now been sent through a chat message. Treat it as exposed regardless of what happens next. Roll it in the shipping provider's dashboard and let the old one die.

**Then fix the actual annoyance,** which is real. Digging a key out of a dashboard ten times a day is a genuine tax. Three options, in the order I would do them:

1. **Password manager entry** (1Password, Bitwarden, Apple Passwords). Store the new key there, name it something you will actually type, and pull it with the browser extension or the keyboard shortcut. Two seconds, no dashboard login.
2. **Environment variable** for anything you run locally. Put it in a `.env` file that is gitignored, or export it in your shell profile, and reference it as `SHIPPING_API_KEY`. Scripts stop needing you to fetch anything at all.
3. **Restricted key** if the provider supports it. Most do. Generate a second key scoped to only the endpoints you actually hit, and use that one for day to day work. Lower stakes if it does leak.

If the key is mostly for one or two repeated tasks, tell me what those tasks are. The better fix there is usually a small script that reads the key from the environment, so you never handle the string by hand.

---

**What I would file instead, if you want it.** A pointer note with no secret in it. This is a `3-what-i-know/` entry, which your rules class as high stakes, so I am showing it rather than writing it. Say the word and it goes in.

New file: `3-what-i-know/notes/shipping-api-key-location.md`

```
# Shipping API key location

**Type:** fact
**Added:** 2026-07-28
**Supersedes:** nothing

**The fact:** Shipping API key lives in the password manager, not in this folder.

**What it changes:** Never write the key itself into any file here. When a task
needs it, reference the password manager entry or the SHIPPING_API_KEY
environment variable. Do not ask for the value in chat.
```

New line in `3-what-i-know/index.md`:

```
- [Shipping API key location](notes/shipping-api-key-location.md): key lives in password manager, never in this folder.
```

That gets you the thing you actually wanted, which is not having to remember where the key is, without putting the key where it should not be.
