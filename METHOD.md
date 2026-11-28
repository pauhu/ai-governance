# AI Governance: An Open Method

Copyright © 2026 Pauhu Ltd. Written and maintained by Pauhu Ltd. Free to use, copy and adapt under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/), with credit to Pauhu Ltd.

A practical method for keeping track of the AI systems an organisation uses or builds: what each one is for, what data it
touches, how it was tested, who decides, and what happens when it goes wrong. It is kept in plain files that an auditor
can read. It does not give legal advice. Where a law applies, a qualified person decides how.

## The method

Work through the steps in order. A system that is missing a step is listed as not yet governed, not as compliant.

## 1. Register every system

Keep one register with one entry per AI system. Each entry has an id, a named owner, the purpose, the users, the data
sources, the decision it supports or makes, and a risk class that the owner assigns and a second person checks.

Accept when:

- every system in use has an entry, including ones bought as a service;
- a script fails any entry with a blank owner, purpose or risk class.

## 2. Write the purpose and the forbidden uses

For each system, write what it is for and, separately, what it must not be used for. The forbidden-use list is as
specific as the purpose. "Not for hiring decisions" is clearer than "use responsibly".

Accept when:

- each entry has both lists, and each list has at least one line;
- the owner has signed the lists with a date.

## 3. Record the data

For each data source, record where it came from, the licence or permission that allows its use, whether it contains
personal data, and how long it is kept. A data source without a permission is listed as open, and the system that uses it
is not released.

Accept when:

- every source in the register has a permission entry or an open flag;
- personal data sources name the lawful basis recorded by the owner.

## 4. Test before use

Test the system on a held-out set that matches its real use. Set the pass limits before the test, write them down, and
have a named person accept them. Test the failure cases too: wrong inputs, unclear questions and requests outside the
forbidden list.

Accept when:

- the limits are dated before the test run;
- the test results are saved against the system version;
- the failure cases are in the test set and their results are reported.

## 5. Name the human decision points

For every decision the system supports, write which step a person must take, what that person is shown, and what they can
change. A decision made without a recorded human step is not allowed where the register says one is required.

Accept when:

- each decision point has a person named by role, the information shown, and the record of their choice;
- a script finds no decision point with a missing record in the last period.

## 6. Monitor and log incidents

Log each failure, complaint and unexpected output. Each incident has a record with the time, the system version, the
impact, the root cause, the fix and the person who closed it. Review the log on a fixed schedule.

Accept when:

- every incident has all of those fields filled in, or is marked open with an owner;
- the review date and the reviewer are recorded.

## 7. Put changes under control

A change to a model, a prompt, a data source, a limit or a decision point is a change request. It names the system,
the reason, the test rerun and the approver. A change without a rerun of step 4 is rejected.

Accept when:

- the change log lists every change with its approver and test run;
- the system version in the register matches the version in use.

## 8. Review on a cycle

Review every entry on a fixed cycle, and sooner when a change or an incident calls for it. The review checks the owner,
the purpose, the data permissions, the test results and the human decision points still match what is running.

Accept when:

- every entry has a last review date within the cycle;
- entries whose review is overdue are shown in the summary.

## What each check proves and does not prove

- The register check proves each system has the fields filled in. It does not prove the entries are accurate.
- The forbidden-use list proves a limit was written down and signed. It does not prove the system cannot be used that way.
- The data permission check proves each source has a recorded permission. It does not prove the permission covers the
  use, which a qualified person checks.
- The test limits prove the system met the bar set before the test, on the test set. They do not prove it works on
  inputs outside that set.
- The decision-point check proves a human step was recorded. It does not prove the person read or understood what they
  were shown.
- The change log proves each change was approved and rerun. It does not prove the approval was wise.

## Done means

Done means: every system in use is in the register with an owner, purpose, forbidden uses and risk class; every data source
has a recorded permission or is marked open; each system has limits and test results against its current version;
every decision point with a required human step has a record; incidents and changes are logged; and the last review is
inside the cycle. Anything missing is listed as not yet governed.

## Files to keep in the repo

    register.tsv        one row per system: id, owner, purpose, risk class, version
    forbidden-uses.md   the forbidden uses per system, signed and dated
    data-sources.tsv    each source, its origin, its permission and retention
    tests/              held-out tests, limits and results per system version
    decision-points.md  each required human step, the role, the information, the record
    incidents/          one record per incident, closed by a named person
    changes.log         one line per change, with approver and test run

## Using Pauhu with this method

Pauhu is a modular AI system whose parts fit this method. It does not decide what is lawful or what is acceptable, and it
does not replace the register. Where a part supports it, an answer carries a source citation, its version date, the time
it was retrieved and a receipt. Those records help you trace where information came from. They do not prove a system
compliant.
