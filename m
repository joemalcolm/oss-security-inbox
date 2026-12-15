X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2026/12/15/1
Message-ID: <ayEw-N66vMrPncJy@devuan>
Date: Tue, 15 Dec 2026 13:23:38 +0100
From: Alejandro Colomar <alx+shadow@...nel.org>
To: oss-security@...ts.openwall.com, ~hallyn/shadow@...ts.sr.ht
Cc: Matko Zlatić <matko.zlatic@...il.com>,  serge@...lyn.com, ipedrosa@...hat.com, lwn@....net
Subject: CVE-2026-150246: LPE via AccountsService and shadow-utils - Prefix symlink race to root
Content-Type: text/plain; charset=utf-8

Hi,

Sorry, I sent to linux-distros@ by accident.  The message below was
meant for oss-security@.

BTW, Red Hat allocated CVE-2026-150246 to track this issue.


Have a lovely day!
Alex

> Date: 2026-12-15 13:06:16+0100
> From: Alejandro Colomar <alx+shadow@...nel.org>
>
> Hi!
> 
> I've released publicly shadow-utils versions: 4.20.5, 4.19.5, 4.18.1,
> 4.17.5, 4.16.1, 4.15.4, 4.14.9, and 4.13.1.  Upgrade immediately if
> you're using AccountsService (quite likely, these days), and consider
> upgrading soon if you're not.
> 
> The bug that enables this LPE is decades old, so you can assume your
> version of shadow-utils is vulnerable.
> 
> Below are the details about the security issue (from the previous email,
> to linux-distros@).
> 
> The releases 4.20.5 and 4.19.5 provide tarballs at
> <https://github.com/shadow-maint/shadow/releases/tag/4.20.5>
> and
> <https://github.com/shadow-maint/shadow/releases/tag/4.19.5>.
> For the older releases, we've only provided signed tags, assuming
> distros would not release them pristine, but rather adapt the patches to
> their own stuff.
> 
> If you need any help, let us know.
> 
> I'd like to publicly thank the reporter, Matko, for the very clear and
> detailed report, which allowed us to understand and fix the bug quickly,
> and also for the persistence in reporting the vulnerability.
> 
> 
> Have a lovely day!
> Alex
> 
> > Date: 2026-12-11 14:00:27+0100
> > From: Alejandro Colomar <alx+shadow@...nel.org>
> >
> > Hi!
> > 
> > 
> > === Whole-thread proposed embargo until: 2026-12-15 12:00 UTC ===
> > 
> > There's a local privilege escalation (LPE) vulnerability which grants
> > root to a user.
> > 
> > It works thanks to a combination of incorrect parsing of some
> > command-line options in shadow-utils ('--prefix', and possibly also
> > '--root'), and a root daemon such as AccountsService.
> > 
> > The bug in shadow-utils is present since several decades ago.
> > The code in AccountsService seems correct, but the fact that it's a root
> > daemon is what makes it so bad.  I assume it has been a root daemon
> > since forever.
> > 
> > Due to the damage of the vulnerability, we'll release new versions of
> > versions that were EOL, all the way back to 4.13.x (originally released
> > in 2022).
> > 
> > The vulnerability has been reported in public in AccountsService
> > <https://gitlab.freedesktop.org/accountsservice/accountsservice/-/work_items/157>,
> > but it hasn't received any attention.
> > 
> > There's an exploit published at
> > <https://github.com/Hexxit6/lpe-prefix-symlink>.
> > 
> > The reporter (Matko) also claimed to have written the report for the 5th
> > time when it was sent to us, so we don't know where else this has been
> > reported public.
> > 
> > The report to shadow-utils, however, was made in private (but not
> > encrypted):
> > 
> > 	Date: Sun, 6 Dec 2026 17:30:38 +0100
> > 	From: Matko Zlatić <matko.zlatic@...il.com>
> > 	To: alx@...nel.org
> > 	Cc: ipedrosa@...hat.com, serge@...lyn.com
> > 	Subject: Fwd: LPE via AccountsService - Prefix symlink race to root
> > 	References: <CANnEb6o=WEmKqjLoMJW6J9hLC8TVOykvrUoFuMxEwNA5LVqf-w@...l.gmail.com>
> > 	In-Reply-To: <CANnEb6o=WEmKqjLoMJW6J9hLC8TVOykvrUoFuMxEwNA5LVqf-w@...l.gmail.com>
> > 	Message-ID: <CANnEb6qYfAQw+Hdr+nc8ihWW6BLTzVJkgNzGr3SsxiHcz46KpQ@...l.gmail.com>
> > 
> > Even thought this has been reported in public, we've decided to embargo
> > our work, hoping those reports didn't get enough attention and are not
> > being exploited.  It would't help much being public before a fix is
> > available, given we don't know any mitigations a user can apply.
> > 
> > We now have a fix, so we could go public already if necessary.  However,
> > we think it might be better to keep an embargo until Tuesday, to allow
> > distros to release patched versions.  I assume some distros won't read
> > this until Monday, and it might take a day to do the work, which
> > explains why Tuesday.  Let us know if a different embargo is needed.
> > I propose going public on 2026-12-15.  I'll publish the release at
> > 12:00 UTC (+/- a few minutes).
> > 
> > The fix is large (but relatively simple).  To minimize the amount of
> > private patches, we applied in public some refactors necessary for the
> > fix, without any mentions that it had any relationship with a security
> > fix.
> > 
> > We're aware that it'll be difficult to backport.  That's why I've worked
> > on doing the backporting to all versions 4.13..master.  We'll publish
> > tarballs for 4.20.5 and 4.19.5, and then publish tags for 4.18.1,
> > 4.17.5, 4.16.1, 4.15.4, 4.14.9, and 4.13.1 (these tags are meant to
> > provide the patches publicly, so that they can be picked by anyone; we
> > assume downstream users will have to adapt the patches anyway, and won't
> > publish the upstream releases verbatim).  Let me know if you need any
> > help backporting patches.
> > 
> > We have tested the fix on master, and build-tested the backported
> > patches to all previous releases.
> > 
> > An alternative fix that needs less backporting work would be to ignore
> > the --prefix (and possibly --root) option entirely.  This is simple, as
> > one only needs to remove a loop, and assign NULL instead.  We've opted
> > for a similar approach in groupmems(8), which is not supported upstream,
> > and distros didn't seem to make it very useful either.
> > 
> > I'll reply to this message with patch sets that fix the vulnerability in
> > all versions (including 'master'), with one subthread per version.
> > Be warned that it's a lot of patches; sorry for that in advance!
> > 
> > Below goes the original bug report.
> > 
> > 
> > Have a lovely day!
> > Alex
> > 
> > > Date: 2026-12-06 17:30:38+0100
> > > From: Matko Zlatić <matko.zlatic@...il.com>
> > > To: alx@...nel.org
> > > Cc: ipedrosa@...hat.com, serge@...lyn.com
> > > Subject: Fwd: LPE via AccountsService - Prefix symlink race to root
> > > References: <CANnEb6o=WEmKqjLoMJW6J9hLC8TVOykvrUoFuMxEwNA5LVqf-w@...l.gmail.com>
> > > In-Reply-To: <CANnEb6o=WEmKqjLoMJW6J9hLC8TVOykvrUoFuMxEwNA5LVqf-w@...l.gmail.com>
> > > Message-ID: <CANnEb6qYfAQw+Hdr+nc8ihWW6BLTzVJkgNzGr3SsxiHcz46KpQ@...l.gmail.com>
> > >
> > > This is now my 5th time writing this email. I hope you this finally reaches
> > > someone it concerns, I also created an issue here:
> > > https://gitlab.freedesktop.org/accountsservice/accountsservice/-/work_items/157
> > > .
> > > All the best!
> > >
> > > ---------- Forwarded message ---------
> > > From: Matko Zlatić <matko.zlatic@...il.com>
> > > Date: Fri, Dec 4, 2026 at 10:24 PM
> > > Subject: LPE via AccountsService - Prefix symlink race to root
> > > To: <team@...urity.debian.org>
> > >
> > >
> > > Hi everyone,
> > > I decided to disclose this, because all VR programs have long waiting
> > > queues.
> > > Best regards!
> > >
> > > ## Summary
> > > An unprivileged local user changes their own real name without a password,
> > > then a symlink race in usermod turns that string into a root-owned write to
> > > /etc/passwd.
> > > Target: accountsservice (26.27.3)
> > > Helpers: usermod, shadow-utils (4.13)
> > > Environment: latest Ubuntu 26.04, Kali 2026.3, Debian 13 (GNOME), Mint
> > > 22.3, possibly other distribustions
> > >
> > >
> > > ## POC (https://github.com/Hexxit6/lpe-prefix-symlink)
> > > Run the following command in a bash shell as any user that has a set
> > > password:
> > > ```bash
> > > # run the exploit script
> > > python3 ./exploit.py
> > >
> > > # switch to the user you ran the exploit script to update UID/EID
> > > # we can also update or add a user to /etc/passwd because we are now the
> > > owner
> > > su user
> > > ```
> > >
> > > The separate `exploit-mint.py` exists because Mint and Debian accounts
> > > normally carry a GECOS such as `user,,,`, which AccountsService appends to
> > > the `-c` value, so the daemon resolves `/home/user/pfx,,,` instead of the
> > > comma-free `/home/user/pfx`; the Mint variant creates and flips the
> > > suffixed path while still sending `--prefix=/home/user/pfx` over D-Bus.
> > >
> > >
> > > ## Detailed explanation
> > > ### Step 1: the daemon lets the caller change their own name
> > > The attacker starts by finding the D-Bus object for their own account. The
> > > AccountsService method `FindUserByName` returns the object path, for
> > > example `/org/freedesktop/Accounts/User1000`. The attacker then calls
> > > `SetRealName` on that object.
> > >
> > > In AccountsService’s `upstream/src/user.c`, `user_set_real_name()` first
> > > asks the D-Bus invocation for the caller’s uid:
> > >
> > > ```c {title="upstream/src/user.c"}
> > > if (!get_caller_uid (context, &uid)) {
> > >         throw_error (context, ERROR_FAILED, "identifying caller failed");
> > >         return TRUE;
> > > }
> > > ```
> > >
> > > It then checks whether the target account’s uid is the caller’s uid. If it
> > > is, the action is the self-service action; otherwise it is the
> > > administrative action:
> > >
> > > ```c {title="upstream/src/user.c"}
> > > if (accounts_user_get_uid (ACCOUNTS_USER (user)) == (uid_t) uid)
> > >         action_id = "org.freedesktop.accounts.change-own-user-data";
> > > else
> > >         action_id = "org.freedesktop.accounts.user-administration";
> > > ```
> > >
> > > The only validation on the new name is a comma check:
> > >
> > > ```c {title="upstream/src/user.c"}
> > > if (g_utf8_strchr (real_name, -1, ',') != NULL) {
> > >         throw_error (context, ERROR_FAILED,
> > >                      "setting real name failed: real name '%s' must not
> > > contain commas",
> > >                      real_name);
> > >         return TRUE;
> > > }
> > > ```
> > >
> > > There is no check for a leading `-`, no check for `--`, and no check that
> > > the value could be confused with an option. The daemon then calls
> > > `daemon_local_check_auth()` with the chosen action. polkit answers “yes”
> > > because of `allow_any=yes`, and the callback runs.
> > >
> > > At this point the attacker has done nothing privileged. They have only
> > > asked to change their own display name. The value they chose happens to be:
> > >
> > > ```text
> > > --prefix=/home/user/pfx
> > > ```
> > >
> > > ### Step 2: the name becomes a root helper’s argument
> > > The authorized callback in `upstream/src/user.c` prepares the GECOS value
> > > and builds the command line:
> > >
> > > ```c {title="upstream/src/user.c"}
> > > if (user->gecos != NULL)
> > >         first_comma = g_utf8_strchr (user->gecos, -1, ',');
> > >
> > > if (first_comma != NULL) {
> > >         /* Preserve the existing value of the GECOS
> > >          * except for the first element, full name.
> > >          */
> > >         new_gecos = g_strconcat (name, first_comma, NULL);
> > > } else {
> > >         new_gecos = g_strdup (name);
> > > }
> > >
> > > argv[0] = "/usr/sbin/usermod";
> > > argv[1] = "-c";
> > > argv[2] = new_gecos;
> > > argv[3] = "--";
> > > argv[4] = accounts_user_get_user_name (ACCOUNTS_USER (user));
> > > argv[5] = NULL;
> > > ```
> > >
> > > The comma check in `user_set_real_name()` applies to the new name, not to
> > > the GECOS suffix that may already exist. If the account’s current GECOS is
> > > `User,,,`, the new GECOS becomes `--prefix=/home/user/pfx,,,`. The lab
> > > accounts are created with `useradd` and have an empty GECOS, so in the lab
> > > the value is exactly the attacker’s string. On a real account with commas
> > > already in the GECOS, the attacker has to account for the appended suffix
> > > when placing the symlink, but the injection itself still works.
> > >
> > > The callback then calls `spawn_sync()` from AccountsService’s
> > > `upstream/src/util.c`:
> > >
> > > ```c {title="upstream/src/util.c"}
> > > if (!g_spawn_sync (NULL, (gchar **) argv, NULL, 0, NULL, NULL,
> > >                    NULL, NULL, &status, error))
> > > ```
> > >
> > > `g_spawn_sync()` does not invoke a shell. The `argv` array goes directly to
> > > `execve`. So metacharacters such as `;`, `$()`, or backticks have no
> > > special meaning. The only thing that matters is that `argv[2]` is a single
> > > string that begins with `--prefix=`.
> > >
> > > The `--` at `argv[3]` is a normal `getopt` end-of-options marker. It
> > > protects the username at `argv[4]` from being interpreted as an option. It
> > > does not protect `argv[2]`, because `argv[2]` is the required argument of
> > > `-c`. A `getopt`-style parser will consume it as data even though it starts
> > > with `-`.
> > >
> > > More importantly, `usermod` does not begin with a normal `getopt` pass.
> > >
> > > ### Step 3: shadow-utils scans every argv element for a prefix
> > > Near the start of `main()` in shadow-utils’ `shadow/src/usermod.c`, before
> > > the tool parses its normal options, it calls:
> > >
> > > ```c {title="shadow/src/usermod.c"}
> > > process_root_flag ("-R", argc, argv);
> > > prefix = process_prefix_flag ("-P", argc, argv);
> > > ```
> > >
> > > The implementation of `process_prefix_flag()` is in shadow-utils’
> > > `shadow/lib/prefix_flag.c`:
> > >
> > > ```c {title="shadow/lib/prefix_flag.c"}
> > > for (int i = 0; i < argc; i++) {
> > >         const char *val = strprefix(argv[i], "--prefix=");
> > >
> > >         if (streq(argv[i], "--prefix")
> > >             || val != NULL
> > >             || streq(argv[i], short_opt)) {
> > >                 if (val)
> > >                         prefix = val;
> > >                 else
> > >                         prefix = argv[++i];
> > >         }
> > > }
> > > ```
> > >
> > > This loop has no idea which arguments belong to which option. It does not
> > > know that `argv[1]` is `-c` and `argv[2]` is the argument of `-c`. It just
> > > walks the whole array looking for a prefix spelling. In the exploit,
> > > `argv[2]` is `--prefix=/home/user/pfx`, so `strprefix()` returns a pointer
> > > to `/home/user/pfx`, and that becomes the prefix.
> > >
> > > The same file then sets the database paths:
> > >
> > > ```c {title="shadow/lib/prefix_flag.c"}
> > > passwd_db_file = xaprintf("%s/%s", prefix, PASSWD_FILE);
> > > pw_setdbname(passwd_db_file);
> > >
> > > group_db_file = xaprintf("%s/%s", prefix, GROUP_FILE);
> > > gr_setdbname(group_db_file);
> > > ...
> > > ```
> > >
> > > `PASSWD_FILE` is `"etc/passwd"`, so the passwd database path becomes
> > > `/home/user/pfx/etc/passwd`. The group and other database paths are set the
> > > same way.
> > >
> > > There is a privilege-drop block immediately after the prefix is selected:
> > >
> > > ```c {title="shadow/lib/prefix_flag.c"}
> > > /* Drop privileges */
> > > if ((setregid (getgid (), getgid ()) != 0)
> > >     || (setreuid (getuid (), getuid ()) != 0)) {
> > >         ...
> > >         exit (EXIT_FAILURE);
> > > }
> > >
> > > if (streq(prefix, "") || streq(prefix, "/"))
> > >         return "";
> > > /* should we prevent symbolic link from being used as a prefix? */
> > > ```
> > >
> > > The drop is intended for setuid account-management tools. If an ordinary
> > > user runs a setuid `usermod`, the real uid is the user and the effective
> > > uid is root; `setreuid(getuid(), getuid())` drops the effective root uid.
> > > But here the caller is not an ordinary user invoking a setuid binary. The
> > > caller is the root AccountsService daemon, and it spawned `usermod` as
> > > root. The real uid and effective uid are both 0, so the “drop” keeps uid 0.
> > > It is a no-op.
> > >
> > > The prefix is also checked for being absolute and for not being the empty
> > > string or `/`. `/home/user/pfx` passes both checks. The code comment about
> > > symbolic links is the missing defense: there is no `lstat`, no `O_NOFOLLOW`
> > > on the prefix, and no check that the prefix is a real directory. The prefix
> > > is just a string.
> > >
> > > ### Step 4: the fake database and the watcher
> > > Before sending the D-Bus call, the attacker prepares a directory and a
> > > symlink. The PoC in `report/exploit.py` does this in `build_fake_db()` and
> > > `Watcher`.
> > >
> > > The fake root is `/home/user/pfxA`. It contains an `etc` directory with:
> > >
> > > - `passwd`: a copy of the real `/etc/passwd` with the attacker’s own line
> > > removed, and a new line for the attacker at the end with uid 0 and gid 0.
> > > - `group`: a copy of the real group file, so lookups that need groups still
> > > work.
> > >
> > > The passwd copy is padded with a very large number of blank lines. The PoC
> > > uses one million. The padding is not needed for correctness; it is a
> > > scheduling aid. It keeps `usermod` busy parsing long enough for the
> > > attacker’s watcher thread to run before `usermod` reaches the
> > > close-and-rename stage.
> > >
> > > The attacker then creates:
> > >
> > > ```text
> > > /home/user/pfx -> /home/user/pfxA
> > > ```
> > >
> > > and starts an inotify watcher on `/home/user/pfxA/etc/passwd` for `IN_OPEN`.
> > >
> > > The watcher counts opens. The first open is the account lookup. The second
> > > open is the one that matters. When the count reaches two, the watcher
> > > creates a temporary symlink whose target is `/` and atomically replaces
> > > `pfx` with it:
> > >
> > > ```python
> > > os.symlink("/", tmp)
> > > os.replace(tmp, self.link)
> > > ```
> > >
> > > After that, `/home/user/pfx` points to `/`, so the path
> > > `/home/user/pfx/etc/passwd` denotes `/etc/passwd`.
> > >
> > > ### Step 5: usermod opens the fake database twice
> > > `usermod` begins by finding the account it was asked to modify. In
> > > shadow-utils’ `shadow/src/usermod.c`:
> > >
> > > ```c {title="shadow/src/usermod.c"}
> > > pwd = prefix_getpwnam (user_name);
> > > if (NULL == pwd) {
> > >         eprintf(_("%s: user '%s' does not exist\n"), Prog, user_name);
> > >         exit (E_NOTFOUND);
> > > }
> > > ```
> > >
> > > `prefix_getpwnam()` is in shadow-utils’ `shadow/lib/prefix_flag.c`. When a
> > > prefix is set, it opens the prefixed passwd file with a plain `fopen()`:
> > >
> > > ```c {title="shadow/lib/prefix_flag.c"}
> > > fg = fopen(passwd_db_file, "r");
> > > ...
> > > while (NULL != (pwd = fgetpwent(fg))) {
> > >         if (streq(name, pwd->pw_name))
> > >                 break;
> > > }
> > > ```
> > >
> > > This is the first open. It reads the fake file and finds the attacker’s
> > > line with uid 0.
> > >
> > > Later, `usermod` locks and opens the database for modification:
> > >
> > > ```c {title="shadow/src/usermod.c"}
> > > if (pw_open (O_CREAT | O_RDWR) == 0) {
> > >         eprintf(_("%s: cannot open %s\n"), Prog, pw_dbname());
> > >         fail_exit (E_PW_UPDATE, process_selinux);
> > > }
> > > ```
> > >
> > > `pw_open()` goes through `commonio_open()` in shadow-utils’
> > > `shadow/lib/commonio.c`:
> > >
> > > ```c {title="shadow/lib/commonio.c"}
> > > fd = open (db->filename,
> > >            (db->readonly ? O_RDONLY : O_RDWR)
> > >            | O_NOCTTY | O_NONBLOCK | O_NOFOLLOW | O_CLOEXEC);
> > > ```
> > >
> > > This is the second open. It succeeds because the final component is the
> > > regular file `passwd` inside the fake directory. `O_NOFOLLOW` applies to
> > > that final component. The intermediate component `pfx` is a symlink, and
> > > symlinks in the middle of a path are followed normally. The file descriptor
> > > now refers to the fake file, and `commonio_open()` parses its contents into
> > > memory.
> > >
> > > At this point the watcher sees the second `IN_OPEN` and flips the prefix.
> > > The open file descriptor is unaffected: it still points to the fake inode
> > > that was opened. But the string `db->filename` is still
> > > `/home/user/pfx/etc/passwd`, and that string now resolves to `/etc/passwd`.
> > >
> > > The order matters. If the watcher flipped the prefix before the second
> > > open, `commonio_open()` would open the real `/etc/passwd` and read the real
> > > account entries, so the fake uid 0 would never enter the in-memory
> > > database. The flip has to happen after the second open. It also has to
> > > happen before `commonio_close()` resolves the path again. The watcher’s
> > > inotify event guarantees the “after open” part; the million blank lines
> > > give it time before the close.
> > >
> > > ### Step 6: the close path writes through the re-resolved string
> > > `usermod -c` changes the attacker’s GECOS in the in-memory database. When
> > > `usermod` is done, it calls `pw_close()`, which reaches `commonio_close()`
> > > in shadow-utils’ `shadow/lib/commonio.c`.
> > >
> > > `commonio_close()` sees that the database is open and changed. It calls:
> > >
> > > ```c {title="shadow/lib/commonio.c"}
> > > create_backup(db->filename, db->fp);
> > > ```
> > >
> > > `db->filename` is the string `/home/user/pfx/etc/passwd`. After the flip,
> > > that is `/etc/passwd`. `create_backup()` creates a temporary file next to
> > > that path, copies the fake database from the already-open descriptor, and
> > > renames the temporary file to `/etc/passwd-`. The backup is therefore also
> > > the fake database, but the important target is the next one.
> > >
> > > Then `commonio_close()` builds the final temporary filename:
> > >
> > > ```c {title="shadow/lib/commonio.c"}
> > > if (stprintf_a(tmpf, "%s.cioXXXXXX", db->filename) == -1)
> > >         goto fail;
> > > ```
> > >
> > > Again the string resolves to `/etc/passwd.cioXXXXXX`. The process creates
> > > that temporary file, writes the modified database, flushes it, and calls:
> > >
> > > ```c {title="shadow/lib/commonio.c"}
> > > if (rename(tmpf, db->filename) != 0)
> > >         goto fail;
> > > ```
> > >
> > > The rename target is `/etc/passwd`. `rename()` does not care that the
> > > process opened a different inode earlier; it replaces the directory entry
> > > named by the target string. The temporary file is created and renamed by
> > > root, so the new `/etc/passwd` is installed by root.
> > >
> > > The installed file contains the attacker’s fake account line, with the
> > > GECOS that `usermod` just wrote:
> > >
> > > ```text
> > > user:x:0:0:--prefix=/home/user/pfx:/home/user:/bin/bash
> > > ```
> > >
> > > The attacker’s account now has uid 0 and gid 0. The account still has the
> > > attacker’s home directory and shell.
> > >
> > > ### Step 7: logging in as the rewritten account
> > > `su user` asks for the user’s password and validates it the normal way.
> > > Once the password is accepted, `su` looks up the target account in
> > > `/etc/passwd` to decide which uid and gid to switch to. That lookup now
> > > returns 0 and 0. The process changes to uid 0 and gives the attacker a root
> > > shell.
> > 
> > -- 
> > <https://www.alejandro-colomar.es>
> 
> 
> 
> -- 
> <https://www.alejandro-colomar.es>



-- 
<https://www.alejandro-colomar.es>

Download attachment "signature.asc" of type "application/pgp-signature" (834 bytes)
