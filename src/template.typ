// Clean, self-contained resume template driven by plain-text YAML and config.yaml.
// All YAML strings are rendered literally as text content (no eval/markup).

#let resume(data: (:), config: (:)) = {
  let font-cfg = config.at("font", default: (:))
  let body-font = font-cfg.at("family", default: "Pretendard")
  let icon-set = font-cfg.at("icon", default: "phosphor")
  let valid-icons = ("phosphor", "fontawesome", "tabler", "material")
  assert(icon-set in valid-icons, message: "Invalid font.icon '" + str(icon-set) + "'. Expected one of: " + valid-icons.join(", "))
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
    margin: (x: 18mm, y: 18mm),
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
    cjk-latin-spacing: auto,
    number-width: "tabular",
  )

  set par(leading: line-spacing, justify: false)
  set list(marker: text(fill: accent, "•"), indent: 0.2em, body-indent: 0.5em, spacing: 0.4em)

  let icon-glyph(ph-code, fa-code, ti-code, mi-code, brand: false) = {
    if icon-set == "fontawesome" or brand {
      let fa-font = if brand { "Font Awesome 6 Brands" } else { "Font Awesome 6 Free Solid" }
      box(text(font: fa-font, size: 9pt, fill: accent, fa-code))
    } else if icon-set == "tabler" {
      box(text(font: "tabler-icons", size: 9.5pt, fill: accent, ti-code))
    } else if icon-set == "material" {
      box(text(font: "Material Icons", size: 9.5pt, fill: accent, mi-code))
    } else {
      box(text(font: "Phosphor-Fill", size: 9.5pt, fill: accent, ph-code))
    }
  }

  let lines-cfg = config.at("lines", default: (:))
  let h-dash = lines-cfg.at("horizontal_dash", default: "solid")
  let h-thick = eval(lines-cfg.at("horizontal_thickness", default: "0.8pt"))
  let v-dash = lines-cfg.at("vertical_dash", default: "solid")
  let v-thick = eval(lines-cfg.at("vertical_thickness", default: "0.8pt"))
  let valid-dashes = ("solid", "dashed", "dotted", "densely-dashed", "loosely-dashed", "densely-dotted", "loosely-dotted", "dash-dotted", "densely-dash-dotted", "loosely-dash-dotted")
  assert(h-dash in valid-dashes, message: "Invalid lines.horizontal_dash '" + str(h-dash) + "'. Expected one of: " + valid-dashes.join(", "))
  assert(v-dash in valid-dashes, message: "Invalid lines.vertical_dash '" + str(v-dash) + "'. Expected one of: " + valid-dashes.join(", "))

  let section-heading(title, ph-icon: none, fa-icon: none, ti-icon: none, mi-icon: none) = block(sticky: true, {
    v(1em)
    if ph-icon != none {
      icon-glyph(ph-icon, fa-icon, ti-icon, mi-icon)
      h(0.5em)
    }
    text(size: heading-size, weight: "bold", fill: accent, tracking: 0.03em, title)
    block(above: 0.4em, below: 0.8em, line(length: 100%, stroke: (paint: muted.lighten(60%), thickness: h-thick, dash: h-dash)))
  })

  // --- Profile Header ---
  let show-portrait = config.at("show_profile_image", default: true)
  let portrait-shape = config.at("profile_image_shape", default: "circle")
  let valid-shapes = ("circle", "rectangle")
  assert(portrait-shape in valid-shapes, message: "Invalid profile_image_shape '" + str(portrait-shape) + "'. Expected one of: " + valid-shapes.join(", "))
  let portrait-radius = if portrait-shape == "rectangle" { 0pt } else { 50% }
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
    contact-parts.push(box([#icon-glyph("\u{e316}", "\u{f3c5}", "\u{f680}", "\u{e0c8}") #h(0.4em) #text(fill: muted, location)]))
  }
  if phone != none and phone != "" {
    contact-parts.push(box([#icon-glyph("\u{e3b8}", "\u{f095}", "\u{fa49}", "\u{e0cd}") #h(0.4em) #text(fill: muted, phone)]))
  }
  if email != none and email != "" {
    contact-parts.push(box([#icon-glyph("\u{e214}", "\u{f0e0}", "\u{fa47}", "\u{e0be}") #h(0.4em) #link("mailto:" + email, text(fill: accent, email))]))
  }
  for item in links {
    let lbl = item.at("label", default: item.at("url", default: ""))
    let url = item.at("url", default: "")
    if url != "" {
      let icon = if url.contains("github.com") {
        icon-glyph("\u{e576}", "\u{f09b}", "\u{f7e7}", "\u{e80b}", brand: true)
      } else if url.contains("linkedin.com") {
        icon-glyph("\u{e2ee}", "\u{f08c}", "\u{10092}", "\u{e80b}", brand: true)
      } else if url.contains("x.com") or url.contains("twitter.com") {
        icon-glyph("\u{e5f8}", "\u{e61b}", "\u{f7b6}", "\u{e80b}", brand: true)
      } else if url.contains("instagram.com") {
        icon-glyph("\u{e2da}", "\u{f16d}", "\u{f799}", "\u{e80b}", brand: true)
      } else if url.contains("youtube.com") or url.contains("youtu.be") {
        icon-glyph("\u{e5f6}", "\u{f167}", "\u{f7ba}", "\u{e80b}", brand: true)
      } else if url.contains("facebook.com") {
        icon-glyph("\u{e234}", "\u{f09a}", "\u{f791}", "\u{e80b}", brand: true)
      } else if url.contains("threads.net") {
        icon-glyph("\u{e288}", "\u{e618}", "\u{f6a6}", "\u{e80b}", brand: true)
      } else if url.contains("bsky.app") {
        icon-glyph("\u{e288}", "\u{e671}", "\u{f6a6}", "\u{e80b}", brand: true)
      } else {
        icon-glyph("\u{e288}", "\u{f0ac}", "\u{f6a6}", "\u{e80b}")
      }
      contact-parts.push(box([#icon #h(0.4em) #link(url, text(fill: accent, lbl))]))
    }
  }

  let header-info = [
    #block(below: 1em, text(size: name-size, weight: "bold", fill: primary, name))
    #if title != "" [
      #block(above: 0em, below: 0.7em, par(leading: 0.45em, text(size: 10.5pt, fill: muted, title)))
    ]
    #if contact-parts.len() > 0 [
      #contact-parts.join(text(fill: muted, "  |  "))
    ]
  ]

  if show-portrait and profile-image != none and profile-image != "" {
    grid(
      columns: (1fr, auto),
      gutter: 2.4em,
      align: (left + horizon, right + horizon),
      header-info,
      box(
        width: 24mm,
        height: 24mm,
        radius: portrait-radius,
        clip: true,
        stroke: 0.8pt + accent,
        image(profile-image, width: 100%, height: 100%, fit: "cover"),
      ),
    )
  } else {
    header-info
  }

  let render-entry(title, sub: "", period: "", items: ()) = {
    block(breakable: false, below: 1.6em, [
      #grid(
        columns: (1fr, auto),
        [
          #text(weight: "bold", fill: primary, title)
          #if sub != "" [ #text(fill: muted, sub) ]
        ],
        text(fill: muted, size: 9pt, period),
      )
      #if items.len() > 0 [
        #block(above: 0.8em, below: 0pt, for bullet in items {
          list.item(text(fill: primary, bullet))
        })
      ]
    ])
  }

  let render-section(sec) = {
    if sec == "experience" [
      #let experience = data.at("experience", default: ())
      #if experience.len() > 0 [
        #section-heading("Experience", ph-icon: "\u{e0ee}", fa-icon: "\u{f0b1}", ti-icon: "\u{fd00}", mi-icon: "\u{e8f9}")
        #for exp in experience {
          let company = exp.at("company", default: "")
          let loc = exp.at("location", default: "")
          let sub = if company != "" { " — " + company } else { "" } + if loc != "" { " (" + loc + ")" } else { "" }
          render-entry(
            exp.at("role", default: ""),
            sub: sub,
            period: exp.at("period", default: ""),
            items: exp.at("items", default: ()),
          )
        }
      ]
    ] else if sec == "education" [
      #let education = data.at("education", default: ())
      #if education.len() > 0 [
        #section-heading("Education", ph-icon: "\u{e62c}", fa-icon: "\u{f19d}", ti-icon: "\u{f6a6}", mi-icon: "\u{e80c}")
        #for edu in education {
          let school = edu.at("school", default: "")
          render-entry(
            edu.at("degree", default: ""),
            sub: if school != "" { " — " + school } else { "" },
            period: edu.at("period", default: ""),
            items: edu.at("items", default: ()),
          )
        }
      ]
    ] else if sec == "references" [
      #let references = data.at("references", default: ())
      #if references.len() > 0 [
        #section-heading("References", ph-icon: "\u{e4d6}", fa-icon: "\u{f0c0}", ti-icon: "\u{f6a6}", mi-icon: "\u{e7ef}")
        #for ref in references {
          let rname = ref.at("name", default: "")
          let rrole = ref.at("role", default: "")
          let rcontact = ref.at("contact", default: "")
          block(breakable: false, below: 0.7em, [
            #text(weight: "bold", fill: primary, rname)
            #if rrole != "" or rcontact != "" [
              #let sub = ()
              #if rrole != "" { sub.push(rrole) }
              #if rcontact != "" { sub.push(rcontact) }
              #block(above: 0.4em, below: 0pt, inset: (left: 1em), text(fill: muted, size: 8.5pt, sub.join("  |  ")))
            ]
          ])
        }
      ]
    ] else if sec == "skills" [
      #let skills = data.at("skills", default: ())
      #if skills.len() > 0 [
        #section-heading("Skills", ph-icon: "\u{e5d4}", fa-icon: "\u{f085}", ti-icon: "\u{f6a6}", mi-icon: "\u{e869}")
        #for grp in skills {
          let category = grp.at("category", default: "")
          let items = grp.at("items", default: ())
          if category != "" or items.len() > 0 {
            [
              #text(weight: "bold", fill: primary, category) \
              #v(2pt)
              #for item in items [
                #box(
                  radius: 2.5pt,
                  fill: accent.lighten(90%),
                  inset: (x: 4pt, y: 1.5pt),
                  text(size: 8.5pt, fill: accent, item),
                )
                #h(2pt)
              ] \
            ]
            v(3pt)
          }
        }
      ]
    ] else if sec == "languages" [
      #let languages = data.at("languages", default: ())
      #if languages.len() > 0 [
        #section-heading("Languages", ph-icon: "\u{e4a2}", fa-icon: "\u{f1ab}", ti-icon: "\u{f6a6}", mi-icon: "\u{e8e2}")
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
    ] else if sec == "other_experience" [
      #let other = data.at("other_experience", default: ())
      #if other.len() > 0 [
        #section-heading("Other Experience", ph-icon: "\u{e46a}", fa-icon: "\u{f0ad}", ti-icon: "\u{f6a6}", mi-icon: "\u{e838}")
        #for item in other {
          let title = item.at("title", default: item.at("role", default: ""))
          let org = item.at("organization", default: item.at("company", default: ""))
          let desc = item.at("description", default: "")
          let items = item.at("items", default: if desc != "" { (desc,) } else { () })
          render-entry(
            title,
            sub: if org != "" { " — " + org } else { "" },
            period: item.at("period", default: ""),
            items: items,
          )
        }
      ]
    ]
  }

  let layout-cfg = config.at("layout", default: (:))
  let left-width = eval(layout-cfg.at("left_width", default: "71%"))
  let right-width = eval(layout-cfg.at("right_width", default: "29%"))
  let left-sections = layout-cfg.at("left", default: ("experience", "education", "other_experience"))
  let right-sections = layout-cfg.at("right", default: ("skills", "languages", "references"))
  let valid-sections = ("experience", "education", "other_experience", "skills", "languages", "references")
  for sec in left-sections + right-sections {
    assert(sec in valid-sections, message: "Invalid layout section '" + str(sec) + "'. Expected one of: " + valid-sections.join(", "))
  }

  let left-pane = [
    #for sec in left-sections {
      render-section(sec)
    }
  ]

  let right-pane = [
    #for sec in right-sections {
      render-section(sec)
    }
  ]

  v(0.6em)
  grid(
    columns: (left-width, right-width),
    gutter: 1.4em,
    stroke: (x, y) => if x == 1 { (left: (paint: muted.lighten(75%), thickness: v-thick, dash: v-dash)) },
    left-pane,
    block(
      inset: (left: 1em),
      right-pane,
    ),
  )
}
