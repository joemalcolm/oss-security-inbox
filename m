X-Archive-Source: openwall-scrape
X-Archive-Source-URL: https://www.openwall.com/lists/oss-security/2027/01/02/1
Message-ID: <c997fea407d1d070a5ec8206d8db4dc56c5ea2e3.camel@zv.io>
Date: Fri, 01 Jan 2027 20:07:26 -0600
From: Zach van Rijn <me@...io>
To: oss-security@...ts.openwall.com
Subject: Re: LLMs reviewing LLM authored code and security gates (was: Northstar web browser)
Content-Type: text/plain; charset=utf-8

On Fri, 2027-01-01 at 17:44 -0500, Jeffrey Walton wrote:
> On Fri, Jan 1, 2027 at 5:30 PM Solar Designer
> <solar@...nwall.com> wrote:
> 
> > ...
> 
> I would be interested in learning how the community feels about
> LLMs reviewing LLM authored code, and whether that meets
> criteria to pass through a security gate typically manned by
> individuals.  The point was raised at ...>. I've got a feeling
> my $dayjob is moving towards that sort of thing, so learning
> how others feel would be beneficial for me to craft my
> arguments for my $employer.

(Speaking only for myself)

I've spent the past 1.5 years trying, in good faith, to gauge
whether (and when, and how much) to trust the output of LLMs,
because I similarly need to be able to advise on the matter.

This is a long message because this is an involved topic. Above
all, I try to compartmentalize/firewall information that is known
from information that is not known. For example, the output of:

  $ mygrep -r foo /some/path

is known, even if the implementation of 'mygrep' is not. Another
example is e.g. code and execution traces. The output of:

  $ git log -s ... / some gdb command

is known, even if the model tries to recall "Oh, FreeBSD changed
such and such behavior in 14... no wait, ... 15? Hmm...actually!"

The point is to prevent pollution of the knowledge base, which
somehow eliminates 99% of the "intended usage" of these things.

You may consider plumbing an LLM into a real knowledge tool [1].


rules
-----

Note that I have a few hard lines I will not cross, mainly on
principle, so my usage may be different from yours and others:

* I will send neither dollars nor data to any inference provider,
which includes any routing or intermediate or third parties.

* All computation must be done locally using open-weight models
on hardware that I own or operate (so far this is llama.cpp).

* I will not look at the output produced by the model, thereby
treating any files or documents written to disk as black boxes.
To be fair, I do look at the "responses" it provides, and at any
output produced /by/ the code that it might write.

* I will not share or incorporate and of its output into any
existing projects, or forward it to any humans.

* I ensure that the harness(es) cannot access resources that I do
not explicitly allow (network, directories, applications, etc.).

(I will not address any political/environmental/copyright here).

My rough usage of LLMs is as follows.


synthesis
---------

* I map out the problem I want to solve. For example, a signal
processing pipeline where I know the general process to use, and
I could map each piece to a block diagram or other mental model.

* I have the LLM prototype some black-box scripts that transform
or analyze some input and output meeting my requirements, and
have it write its own tests and find edge cases. The output of
the /code/ during/after execution is safe for me to look at.

* If it needs to operate with uncommon utilities, I'll point it
at any documentation or resources it might need.

* Repeat for each high-level component, ensuring interoperability
and correctness of the behavioral constraints I've set forth.
Each of these might be a new project or session, to disallow it
from reading any of its own previous output and confusing itself.

* Anything directly created by the model is intended to be thrown
away once the concept is fully worked out. Performance is not a
factor at this stage unless there is an algorithmic problem where
I need to ensure that it can handle "sufficiently large" inputs.

* This all ensures my mental model of the problem/solution is
coherent; I am not concerned about implementation details beyond
what I've specified, yet.

* In each project/session (component-level) I will have it write
critical details, caveats, etc. to a report, including edge cases
and other important details, with the stated framing that this
report will be reviewed and implemented by a professional who
will decide on his own, the best language/libraries/etc. and to
not waste the reader's time. (I review this report manually).


debugging
---------

* For grunt-work tasks, such as bisecting or iterating, it's
pretty straightforward. Overall task is to create a deterministic
reproducer. I don't allow it to synthesize an analysis of the
problem; the output I need is a commit or some input.

* Occasionally, I will have it compare two inputs and ask it to
find differences or inconsistencies. For example, "Read these two
files and flag any inconsistencies, but do not analyze it."

* I will also do something like "Given these constraints, write a
parser for this data stream that is consistent with the following
specification. Highlight any fields/etc. that do not match."

* I still don't look at any of the code for any of the tools it
writes to achieve these goals. None of it matters to me.


code review
-----------

Generally, these are good at catching low-hanging fruit,
particularly if you can aim them in the right direction. But the
arrival at a correct solution is still coincidental. It is not a
known-for-sure fact, it is only a high-confidence guess.

In my experience, this still takes more time/effort than I would
have required doing it myself. Except for giant C++ bases.

I find it more helpful to have the LLM write a fuzzer or some
type of deterministic test harness (inputs in some range), and
let it answer the questions I /have/ not the ones I /hope/.

Its black-box output (a test harness that matches my mental model
of the problem) can exercise the code I need to review and output
real factual reports about the runs. If the LLM were tasked with
reviewing the code itself, I wouldn't trust it to do so beyond an
introductory programming level.


opinions
--------

These models don't /know/ anything that isn't hard-coded in
whatever tooling your harness or inference provider created.

They are Rube Goldberg machines in terms of patchwork design, but
(to their credit) they are not quite as fragile. That's part of
what makes them useful. But their utility is predicated on the
continued existence of keyboard-wielding theatre technicians
armed with gaff tape and glue guns to fine tune the apparent
(i.e. user-facing) behavior of the models and adapt to market
demands, or plumb in things like "lint all code you write" or "be
sure to push back on the user in cases like this."

Wearing t-shirts instead of turtlenecks, these folks are
maintaining a hell of an illusion with some smoke and (more
smoke) and funhouse mirrors. And it can be useful! Really!

I've been disappointed to hear (from people I look up to and
respect, in tech, even) that there is such a strong push for
things like "It would be malpractice /not/ to use LLMs to write
your code" in the face of the opposite viewpoint.

Arguments that have been aimed at me:

* "You're not using the frontier models!" (yes, I regularly do,
and I send detailed prompts etc. to friends with access, to gauge
the state of the field so I can responsibly advise on it).

* "Maybe it's a skill issue on your end!" (uhh, yeah, could be)

* "These things are surpassing human abilities!" (in some limited
contexts, such as teasing out a signal from some noisy corpus,
maybe, but please, it can't write a basic shell script?)


conclusion
----------

Anything to do with your employer or their preferences: just do
what you have to do to find a better job and keep the lights on,
but don't let your brain atrophy.

Everything else: if you care about what you're doing, set a firm
boundary at not allowing LLM-generated code OR require that it
must have full documentation [2], and include a clause that the
code must not create an unreasonable burden for a human reviewer.

If you must use an LLM to review LLM code, have it take the core
ideas, put those into an implementation-independent document, and
use that to implement the functionality to your (high) standards.

The crux of the issue I have with any LLM-generated code is that
it does not have the ability to simplify based on structural
understandings of a problem that it hasn't seen before. So the
output is usually bloated or overcomplex.

To ask an LLM that is prone to this mindlessly-in-the-weeds
reasoning, to review code that was written by an LLM that was
also incapable of thinking about what it was doing? Inane.

If a project doesn't have standards, don't engage. Because in
every single case, unless you're doing local inferencing, you're
providing more value to the inference providers and a disservice
to the projects made up of volunteers trading the same $5 bill.


Zach


[1]: https://obsidian.md/ (or vibe code your own)

[2]: https://www.adelielinux.org/policies/genai.html
