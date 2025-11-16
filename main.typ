#import "includes.typ": *

// Paper metadata
#show: paper.with(
  title: [Your Paper Title],
  authors: (
    (
      name: "Author Name",
      affiliation: "Institution",
      email: "author@example.com"
    ),
  ),
  abstract: include "sections/abstract/abstract.typ",
  keywords: ("typst", "template", "academic writing"),
  date: datetime.today().display(),
)

// Include all sections
#include "sections/introduction/introduction.typ"
#include "sections/methods/methods.typ"
#include "sections/results/results.typ"
#include "sections/discussion/discussion.typ"
#include "sections/conclusion/conclusion.typ"

// Bibliography
#bibliography("refs.yml", title: "References", style: "ieee")
