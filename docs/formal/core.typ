// ============================================================================
// TEMPLATE: abitofhelp/shared_docs — templates/formal/core.typ
// Template-Version: 2026-11-29
// The master copy lives in shared_docs. A copy of this file exists in each project.
// Changes are NOT propagated automatically in either direction:
//   - Editing the master does not update existing project copies; consumer
//     projects MAY need manual updates (bump Template-Version when you edit).
//   - Editing a project copy does not update the master.
// The project copy and the master may have diverged; compare them before
// relying on either, and port useful changes in whichever direction applies.
// Consumers: add `!core.typ` to .gitignore (the `core.*` rule drops it).
// ============================================================================
// ============================================================================
// File: core.typ
// Purpose: Shared formal-document core for Typst-based project documents.
// Scope: Common cover-page rendering, TOC behavior, page numbering, and
//   shared document tables used by SRS/SDS/STG files.
// Usage: Imported by formal document source files in docs/formal.
// Modification Policy:
//   - Keep this file small and stable.
//   - Put only shared formal-document behavior here.
//   - Do not add project-specific content here.
// Litmus Test for Adding Code Here:
//   Add code here only if it is shared by multiple formal document types
//   and is part of document mechanics rather than project content.
// SPDX-License-Identifier: BSD-3-Clause
// ============================================================================

#let change_history_table(entries) = {
  table(
    columns: (auto, auto, auto, 1fr),
    table.header(
      [Version],
      [Date],
      [Author],
      [Changes],
    ),
    ..entries.map(entry => (
      [#entry.version],
      [#entry.date],
      [#entry.author],
      [#entry.changes],
    )).flatten(),
  )
}

// formal_doc — the shared formal-document shell.
//
// Required fields on `doc`:
//   authors            — sequence of strings
//   copyright          — string
//   license_file       — string
//   project_name       — string  (used for "Applies to <project_name>" label)
//   spdx_license       — string
//   status             — string ("Draft" | "Review" | "Released" |
//                               "Baselined" | "Revised" | "Archived")
//   status_date        — string (ISO date) — rendered as "Last Updated";
//                                semantics: "last release-touch affecting
//                                this document", NOT "last human edit"
//   title              — string
//   version            — string (semver) — doc's own version, independent of
//                                project version; doc-author-owned
//
// Optional fields on `doc` (recommended for new docs; required for full
// metadata convention compliance):
//   applies_to         — string (alire-style version range, e.g. "^1.0",
//                                "^4.0", "^0.1" for pre-1.0 projects).
//                                Default ownership: release process
//                                (mechanically computed as ^{major}.{minor}
//                                of the released version). Author override
//                                allowed for narrow-range docs (migration
//                                guides, deprecated/experimental features).
//                                If absent, renders as "—" placeholder.
#let formal_doc(doc, profile, change_history, body, extra_appendix_body: none) = [
  #set heading(numbering: "1.1.")

  #align(center)[
    #block(above: 2em, below: 1em)[
      = #doc.title
    ]

    #block(above: 0.5em, below: 2em)[
      #strong[#doc.project_name]
    ]
  ]

  #table(
    columns: (auto, 1fr),
    table.header([Document Control], []),
    [Author(s)], [#doc.authors.join(", ")],
    [Document Version], [#doc.version],
    [Applies to #doc.project_name], [#doc.at("applies_to", default: "—")],
    [Status], [#doc.status],
    [Last Updated], [#doc.status_date],
    [SPDX-License-Identifier], [#doc.spdx_license],
    [License File], [#doc.license_file],
    [Copyright], [#doc.copyright],
  )

  #v(1em)

  #table(
    columns: (auto, 1fr),
    table.header([Project Profile], []),
    [Variant], [#profile.variant],
    [Library Role], [#if profile.variant == "library" { profile.library_role } else { "N/A" }],
    [Application Role], [#if profile.variant == "application" { profile.app_role } else { "N/A" }],
    [Assurance], [#profile.assurance],
    [Execution], [#profile.execution],
    [Parallelism], [#profile.parallelism],
    [Platform], [#profile.platform.join(", ")],
    [Execution Environment], [#profile.execution_environment.join(", ")],
    [Processor Architecture], [#profile.processor_architecture.join(", ")],
    [Deployment], [#profile.deployment],
  )

  #pagebreak()

  #outline(title: [Table of Contents])

  #pagebreak()
  #counter(page).update(1)
  #set page(
    footer: context [
      #h(1fr)
      #counter(page).display("1")
      #h(1fr)
    ],
  )

  #body

  #pagebreak()
  = Appendices

  #if extra_appendix_body != none {
    extra_appendix_body
  }

  == Change History
  #change_history_table(change_history)
]
