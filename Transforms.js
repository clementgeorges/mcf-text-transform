.pragma library

// ---------- the formats shown in the panel ----------
// label is written in its own case, so each button previews its result.
var formats = [
  { id: "upper",    label: "UPPERCASE" },
  { id: "lower",    label: "lowercase" },
  { id: "sentence", label: "Sentence case" },
  { id: "title",    label: "Title Case" },
  { id: "swap",     label: "sWAP cASE" },
  { id: "camel",    label: "camelCase" },
  { id: "pascal",   label: "PascalCase" },
  { id: "snake",    label: "snake_case" },
  { id: "constant", label: "CONSTANT_CASE" },
  { id: "kebab",    label: "kebab-case" },
  { id: "dot",      label: "dot.case" },
  { id: "slug",     label: "url-slug" }
]

// ---------- character helpers (no unicode regex needed, accents work) ----------
function isDigit(c) { return c >= "0" && c <= "9" }
function isLetter(c) { return c.toLowerCase() !== c.toUpperCase() }
function isWordChar(c) { return isDigit(c) || isLetter(c) }
function isUpper(c) { return isLetter(c) && c === c.toUpperCase() }
function isLower(c) { return isLetter(c) && c === c.toLowerCase() }

function cap(w) {
  var a = Array.from(w)
  return a.length ? a[0].toUpperCase() + a.slice(1).join("").toLowerCase() : ""
}

// Split one line into words. Breaks on spaces/punctuation, camelCase humps
// and acronym ends ("XMLHttpRequest" -> XML, Http, Request).
// Apostrophes are dropped so "don't" stays one word.
function words(line) {
  var a = Array.from(line), out = [], cur = "", prev = ""
  for (var i = 0; i < a.length; i++) {
    var c = a[i]
    if (c === "'" || c === "\u2019") continue
    if (!isWordChar(c)) {
      if (cur !== "") { out.push(cur); cur = "" }
      prev = ""
      continue
    }
    if (cur !== "" && isUpper(c)) {
      var next = i + 1 < a.length ? a[i + 1] : ""
      if (isLower(prev) || isDigit(prev) || (isUpper(prev) && isLower(next))) {
        out.push(cur); cur = ""
      }
    }
    cur += c
    prev = c
  }
  if (cur !== "") out.push(cur)
  return out
}

function stripAccents(s) {
  if (typeof s.normalize !== "function") return s
  return s.normalize("NFD").replace(/[\u0300-\u036f]/g, "")
}

// Code-style cases work line by line, so a list of names converts each line.
function perLine(text, fn) {
  return text.split("\n").map(function (line) {
    var w = words(line)
    return w.length ? fn(w) : ""
  }).join("\n")
}

function sentence(text) {
  var a = Array.from(text.toLowerCase()), out = "", start = true
  for (var i = 0; i < a.length; i++) {
    var c = a[i]
    if (start && isWordChar(c)) { out += c.toUpperCase(); start = false }
    else out += c
    if (c === "." || c === "!" || c === "?" || c === "\n") start = true
  }
  // a lone "i" is always a capital
  return out.replace(/(^|[\s"(\[])i(?=$|[\s.,!?;:"'\u2019)\]])/gm, "$1I")
}

var small = ["a", "an", "and", "as", "at", "but", "by", "for", "if", "in", "nor",
             "of", "on", "or", "so", "the", "to", "up", "via", "vs", "yet"]

function title(text) {
  return text.split("\n").map(function (line) {
    var parts = line.split(/(\s+)/)
    var idx = []
    for (var i = 0; i < parts.length; i++)
      if (/\S/.test(parts[i])) idx.push(i)
    for (var k = 0; k < idx.length; k++) {
      var p = parts[idx[k]].toLowerCase()
      var bare = p.replace(/[^a-z]/g, "")
      var edge = k === 0 || k === idx.length - 1
      if (!edge && small.indexOf(bare) !== -1 && bare === p) continue
      // capitalise the first letter, and the first letter after each hyphen
      var a = Array.from(p), r = "", up = true
      for (var j = 0; j < a.length; j++) {
        if (up && isWordChar(a[j])) { r += a[j].toUpperCase(); up = false }
        else r += a[j]
        if (a[j] === "-") up = true
      }
      parts[idx[k]] = r
    }
    return parts.join("")
  }).join("\n")
}

function swap(text) {
  return Array.from(text).map(function (c) {
    return isUpper(c) ? c.toLowerCase() : isLower(c) ? c.toUpperCase() : c
  }).join("")
}

function lowerJoin(sep) {
  return function (w) { return w.map(function (x) { return x.toLowerCase() }).join(sep) }
}

function apply(id, text) {
  if (!text) return ""
  switch (id) {
  case "upper":    return text.toUpperCase()
  case "lower":    return text.toLowerCase()
  case "sentence": return sentence(text)
  case "title":    return title(text)
  case "swap":     return swap(text)
  case "camel":    return perLine(text, function (w) {
                     return w[0].toLowerCase() + w.slice(1).map(cap).join("") })
  case "pascal":   return perLine(text, function (w) { return w.map(cap).join("") })
  case "snake":    return perLine(text, lowerJoin("_"))
  case "constant": return perLine(text, function (w) {
                     return w.map(function (x) { return x.toUpperCase() }).join("_") })
  case "kebab":    return perLine(text, lowerJoin("-"))
  case "dot":      return perLine(text, lowerJoin("."))
  case "slug":     return lowerJoin("-")(words(stripAccents(text).replace(/\n/g, " ")))
  }
  return text
}

function counts(text) {
  var w = text.trim() === "" ? 0 : text.trim().split(/\s+/).length
  return Array.from(text).length + " chars, " + w + (w === 1 ? " word" : " words")
}
