// Clean, self-contained resume template driven by plain-text YAML and config.yaml.
// All YAML strings are rendered literally as text content (no eval/markup).

#let resume(data: (:), config: (:)) = {
  let font-cfg = config.at("font", default: (:))
  let body-font = font-cfg.at("family", default: "Pretendard")
  let icon-solid-font = font-cfg.at("icon_solid", default: "Font Awesome 6 Free Solid")
  let icon-brands-font = font-cfg.at("icon_brands", default: "Font Awesome 6 Brands")
  let body-size = eval(font-cfg.at("size", default: "9.5pt"))
  let name-size = eval(font-cfg.at("name_size", default: "20pt"))
  let heading-size = eval(font-cfg.at("heading_size", default: "11pt"))
  let line-spacing = eval(font-cfg.at("line_spacing", default: "0.6em"))

  let color-cfg = config.at("colors", default: (:))
  let primary = rgb(color-cfg.at("primary", default: "#2e3440"))
  let accent = rgb(color-cfg.at("accent", default: "#3b4252"))
  let muted = rgb(color-cfg.at("muted", default: "#434c5e"))
  let bg = rgb(color-cfg.at("background", default: "#ffffff"))

  set page(
    paper: "a4",
    margin: (x: 16mm, y: 15mm),
    fill: bg,
    footer: context {
      let page-num = counter(page).get().first()
      let total-pages = counter(page).final().first()
      grid(
        columns: (1fr, auto),
        text(size: 8pt, fill: muted, "Last updated: " + datetime.today().display("[year]-[month]-[day]")),
        text(size: 8pt, fill: muted, str(page-num) + " / " + str(total-pages)),
      )
    },
  )

  set text(
    font: body-font,
    size: body-size,
    fill: primary,
  )

  set par(leading: line-spacing, justify: false)

  let fa-solid(code) = text(font: icon-solid-font, size: 9pt, fill: accent, code)
  let fa-brand(code) = text(font: icon-brands-font, size: 9pt, fill: accent, code)

  let section-heading(title, icon: none) = {
    v(8pt)
    if icon != none {
      fa-solid(icon)
      h(5pt)
    }
    text(size: heading-size, weight: "bold", fill: accent, title)
    block(above: 2pt, below: 4pt, line(length: 100%, stroke: 0.6pt + accent))
  }

  // --- Profile Header ---
  let profile = data.at("profile", default: (:))
  let name = profile.at("name", default: "")
  let title = profile.at("title", default: "")
  let profile-image = profile.at("profile_image", default: none)
  let email = profile.at("email", default: none)
  let phone = profile.at("phone", default: none)
  let location = profile.at("location", default: none)
  let links = profile.at("links", default: ())

  let contact-parts = ()
  if location != none and location != "" {
    contact-parts.push([#fa-solid("\u{f3c5}") #h(2pt) #text(fill: muted, location)])
  }
  if phone != none and phone != "" {
    contact-parts.push([#fa-solid("\u{f095}") #h(2pt) #text(fill: muted, phone)])
  }
  if email != none and email != "" {
    contact-parts.push([#fa-solid("\u{f0e0}") #h(2pt) #link("mailto:" + email, text(fill: accent, email))])
  }
  for item in links {
    let lbl = item.at("label", default: item.at("url", default: ""))
    let url = item.at("url", default: "")
    if url != "" {
      let icon = if url.contains("github.com") {
        fa-brand("\u{f09b}")
      } else if url.contains("linkedin.com") {
        fa-brand("\u{f08c}")
      } else {
        fa-solid("\u{f0ac}")
      }
      contact-parts.push([#icon #h(2pt) #link(url, text(fill: accent, lbl))])
    }
  }

  let header-info = [
    #text(size: name-size, weight: "bold", fill: primary, name)
    #if title != "" [
      #v(2pt)
      #text(size: 10.5pt, fill: muted, title)
    ]
    #if contact-parts.len() > 0 [
      #v(4pt)
      #contact-parts.join(text(fill: muted, "  |  "))
    ]
  ]

  if profile-image != none and profile-image != "" {
    grid(
      columns: (1fr, auto),
      gutter: 12pt,
      align: (left + horizon, right + horizon),
      header-info,
      box(
        width: 24mm,
        height: 24mm,
        radius: 50%,
        clip: true,
        stroke: 0.8pt + accent,
        image(profile-image, width: 100%, height: 100%, fit: "cover"),
      ),
    )
  } else {
    header-info
  }

  let left-pane = [
    // --- Summary ---
    #let summary = data.at("summary", default: none)
    #if summary != none and summary != "" [
      #section-heading("Summary", icon: "\u{f2bb}")
      #text(fill: primary, summary)
    ]

    // --- Experience ---
    #let experience = data.at("experience", default: ())
    #if experience.len() > 0 [
      #section-heading("Experience", icon: "\u{f0b1}")
      #for exp in experience {
        let role = exp.at("role", default: "")
        let company = exp.at("company", default: "")
        let period = exp.at("period", default: "")
        let exp-loc = exp.at("location", default: "")
        let items = exp.at("items", default: ())

        block(
          inset: (left: 8pt, bottom: 4pt),
          [
            #place(dx: -10.5pt, dy: 2pt, circle(radius: 2pt, fill: accent))
            #grid(
              columns: (1fr, auto),
              [
                #text(weight: "bold", fill: primary, role)
                #if company != "" [ #text(fill: accent, weight: "medium", " — " + company) ]
                #if exp-loc != "" [ #text(fill: muted, " (" + exp-loc + ")") ]
              ],
              text(fill: muted, size: 8.5pt, period),
            )
            #if items.len() > 0 [
              #v(2pt)
              #for bullet in items [
                • #text(fill: primary, bullet) \
              ]
            ]
          ],
        )
        v(2pt)
      }
    ]

    // --- Education ---
    #let education = data.at("education", default: ())
    #if education.len() > 0 [
      #section-heading("Education", icon: "\u{f19d}")
      #for edu in education {
        let degree = edu.at("degree", default: "")
        let school = edu.at("school", default: "")
        let period = edu.at("period", default: "")
        let items = edu.at("items", default: ())

        grid(
          columns: (1fr, auto),
          [
            #text(weight: "bold", fill: primary, degree)
            #if school != "" [ #text(fill: muted, " — " + school) ]
          ],
          text(fill: muted, size: 9pt, period),
        )
        if items.len() > 0 {
          v(2pt)
          for bullet in items {
            [• #text(fill: primary, bullet) \ ]
          }
        }
        v(4pt)
      }
    ]
  ]

  let right-pane = [
    // --- Skills ---
    #let skills = data.at("skills", default: ())
    #if skills.len() > 0 [
      #section-heading("Skills", icon: "\u{f085}")
      #for grp in skills {
        let category = grp.at("category", default: "")
        let items = grp.at("items", default: ())
        if category != "" or items.len() > 0 {
          [
            #text(weight: "bold", fill: primary, category) \
            #text(fill: muted, items.join(", ")) \
          ]
          v(3pt)
        }
      }
    ]

    // --- Languages ---
    #let languages = data.at("languages", default: ())
    #if languages.len() > 0 [
      #section-heading("Languages", icon: "\u{f1ab}")
      #for lang in languages {
        let lname = lang.at("name", default: "")
        let level = lang.at("level", default: "")
        if level != "" {
          [#text(weight: "bold", fill: primary, lname) #text(fill: muted, " (" + level + ")") \ ]
        } else {
          [#text(fill: primary, lname) \ ]
        }
      }
    ]

    // --- Other Experience ---
    #let other = data.at("other_experience", default: ())
    #if other.len() > 0 [
      #section-heading("Other Experience", icon: "\u{f0ad}")
      #for item in other {
        let title = item.at("title", default: "")
        let desc = item.at("description", default: "")
        if title != "" {
          [#text(weight: "bold", fill: primary, title) \ ]
        }
        if desc != "" {
          [#text(fill: muted, desc) \ ]
        }
        v(2pt)
      }
    ]

    // --- References ---
    #let references = data.at("references", default: ())
    #if references.len() > 0 [
      #section-heading("References", icon: "\u{f0c0}")
      #for ref in references {
        let rname = ref.at("name", default: "")
        let rrole = ref.at("role", default: "")
        let rcontact = ref.at("contact", default: "")
        let parts = (rname,)
        if rrole != "" { parts.push(rrole) }
        if rcontact != "" { parts.push(rcontact) }
        text(fill: primary, parts.join(" — "))
        [\ ]
      }
    ]
  ]

  v(6pt)
  grid(
    columns: (71%, 1fr),
    gutter: 12pt,
    left-pane,
    block(
      fill: primary.lighten(95%),
      inset: 10pt,
      radius: 4pt,
      stroke: (left: 0.6pt + muted.lighten(70%)),
      right-pane,
    ),
  )
}
