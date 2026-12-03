-- DOM API snippets for JavaScript / TypeScript
-- These provide quick-access completions for common DOM patterns
local ls = require("luasnip")
local s = ls.snippet
local t = ls.text_node
local i = ls.insert_node
local c = ls.choice_node
local fmt = require("luasnip.extras.fmt").fmt

local snippets = {
  -- ═══════════════════════════════════════
  --  Element Selection
  -- ═══════════════════════════════════════

  s("gid", fmt('document.getElementById("{}")', { i(1, "id") })),

  s("qs", fmt('document.querySelector("{}")', { i(1, "selector") })),

  s("qsa", fmt('document.querySelectorAll("{}")', { i(1, "selector") })),

  s("gcn", fmt('document.getElementsByClassName("{}")', { i(1, "className") })),

  s("gtn", fmt('document.getElementsByTagName("{}")', { i(1, "tagName") })),

  s("gn", fmt('document.getElementsByName("{}")', { i(1, "name") })),

  -- ═══════════════════════════════════════
  --  Element Creation & Manipulation
  -- ═══════════════════════════════════════

  s("ce", fmt('document.createElement("{}")', { i(1, "tagName") })),

  s("ct", fmt("document.createTextNode({})", { i(1, '"text"') })),

  s("cf", fmt("document.createDocumentFragment()", {})),

  s("ac", fmt("{}.appendChild({})", { i(1, "parent"), i(2, "child") })),

  s("rc", fmt("{}.removeChild({})", { i(1, "parent"), i(2, "child") })),

  s("ib", fmt("{}.insertBefore({}, {})", { i(1, "parent"), i(2, "newNode"), i(3, "refNode") })),

  s("rw", fmt("{}.replaceChild({}, {})", { i(1, "parent"), i(2, "newChild"), i(3, "oldChild") })),

  s("cln", fmt("{}.cloneNode({})", { i(1, "node"), i(2, "true") })),

  -- ═══════════════════════════════════════
  --  innerHTML / textContent / outerHTML
  -- ═══════════════════════════════════════

  s("ih", fmt("{}.innerHTML = `{}`", { i(1, "el"), i(2, "") })),

  s("oh", fmt("{}.outerHTML = `{}`", { i(1, "el"), i(2, "") })),

  s("tc", fmt("{}.textContent = {}", { i(1, "el"), i(2, '""') })),

  -- ═══════════════════════════════════════
  --  Attributes
  -- ═══════════════════════════════════════

  s("ga", fmt('{}.getAttribute("{}")', { i(1, "el"), i(2, "attr") })),

  s("sa", fmt('{}.setAttribute("{}", "{}")', { i(1, "el"), i(2, "attr"), i(3, "value") })),

  s("ra", fmt('{}.removeAttribute("{}")', { i(1, "el"), i(2, "attr") })),

  s("ha", fmt('{}.hasAttribute("{}")', { i(1, "el"), i(2, "attr") })),

  s("da", fmt('{}.dataset.{} = "{}"', { i(1, "el"), i(2, "key"), i(3, "value") })),

  -- ═══════════════════════════════════════
  --  Class List
  -- ═══════════════════════════════════════

  s("cla", fmt('{}.classList.add("{}")', { i(1, "el"), i(2, "className") })),

  s("clr", fmt('{}.classList.remove("{}")', { i(1, "el"), i(2, "className") })),

  s("clt", fmt('{}.classList.toggle("{}")', { i(1, "el"), i(2, "className") })),

  s("clc", fmt('{}.classList.contains("{}")', { i(1, "el"), i(2, "className") })),

  s("clrp", fmt('{}.classList.replace("{}", "{}")', { i(1, "el"), i(2, "oldClass"), i(3, "newClass") })),

  -- ═══════════════════════════════════════
  --  Style
  -- ═══════════════════════════════════════

  s("sty", fmt('{}.style.{} = "{}"', { i(1, "el"), i(2, "property"), i(3, "value") })),

  s("gcs", fmt('window.getComputedStyle({}).getPropertyValue("{}")', { i(1, "el"), i(2, "property") })),

  -- ═══════════════════════════════════════
  --  Events
  -- ═══════════════════════════════════════

  s(
    "ael",
    fmt(
      '{}.addEventListener("{}", {})',
      { i(1, "el"), i(2, "event"), i(3, "handler") }
    )
  ),

  s(
    "aelf",
    fmt(
      [[{}.addEventListener("{}", function({}) {{
  {}
}})]],
      { i(1, "el"), i(2, "click"), i(3, "e"), i(4, "") }
    )
  ),

  s(
    "aela",
    fmt(
      [[{}.addEventListener("{}", ({}) => {{
  {}
}})]],
      { i(1, "el"), i(2, "click"), i(3, "e"), i(4, "") }
    )
  ),

  s("rel", fmt('{}.removeEventListener("{}", {})', { i(1, "el"), i(2, "event"), i(3, "handler") })),

  s(
    "dcl",
    fmt(
      [[document.addEventListener("DOMContentLoaded", () => {{
  {}
}})]],
      { i(1, "") }
    )
  ),

  s("pd", fmt("{}.preventDefault()", { i(1, "e") })),

  s("sp", fmt("{}.stopPropagation()", { i(1, "e") })),

  -- ═══════════════════════════════════════
  --  DOM Traversal
  -- ═══════════════════════════════════════

  s("pe", fmt("{}.parentElement", { i(1, "el") })),

  s("pn", fmt("{}.parentNode", { i(1, "el") })),

  s("chn", fmt("{}.children", { i(1, "el") })),

  s("fc", fmt("{}.firstElementChild", { i(1, "el") })),

  s("lc", fmt("{}.lastElementChild", { i(1, "el") })),

  s("ns", fmt("{}.nextElementSibling", { i(1, "el") })),

  s("ps", fmt("{}.previousElementSibling", { i(1, "el") })),

  s("clo", fmt('{}.closest("{}")', { i(1, "el"), i(2, "selector") })),

  s("mat", fmt('{}.matches("{}")', { i(1, "el"), i(2, "selector") })),

  -- ═══════════════════════════════════════
  --  Document Properties & Methods
  -- ═══════════════════════════════════════

  s("dw", fmt("document.write({})", { i(1, "") })),

  s("dtitle", t("document.title")),

  s("durl", t("document.URL")),

  s("dcookie", t("document.cookie")),

  s("dbody", t("document.body")),

  s("dhead", t("document.head")),

  s("dforms", t("document.forms")),

  s("dimages", t("document.images")),

  s("dlinks", t("document.links")),

  -- ═══════════════════════════════════════
  --  Window / BOM
  -- ═══════════════════════════════════════

  s("wih", t("window.innerHeight")),

  s("wiw", t("window.innerWidth")),

  s("woh", t("window.outerHeight")),

  s("wow", t("window.outerWidth")),

  s("wsx", t("window.scrollX")),

  s("wsy", t("window.scrollY")),

  s("wst", fmt("window.scrollTo({}, {})", { i(1, "0"), i(2, "0") })),

  s("wsb", fmt("window.scrollBy({}, {})", { i(1, "0"), i(2, "100") })),

  s("wopen", fmt('window.open("{}", "{}")', { i(1, "url"), i(2, "_blank") })),

  s("wclose", t("window.close()")),

  s("walert", fmt('window.alert("{}")', { i(1, "message") })),

  s("wconfirm", fmt('window.confirm("{}")', { i(1, "message") })),

  s("wprompt", fmt('window.prompt("{}", "{}")', { i(1, "message"), i(2, "default") })),

  s("loc", t("window.location")),

  s("lochref", t("window.location.href")),

  s("lochost", t("window.location.hostname")),

  s("locpath", t("window.location.pathname")),

  s("locproto", t("window.location.protocol")),

  s("locsearch", t("window.location.search")),

  s("lochash", t("window.location.hash")),

  s("locreload", t("window.location.reload()")),

  s("locassign", fmt('window.location.assign("{}")', { i(1, "url") })),

  s("locrep", fmt('window.location.replace("{}")', { i(1, "url") })),

  s("hist", t("window.history")),

  s("histback", t("window.history.back()")),

  s("histfwd", t("window.history.forward()")),

  s("histgo", fmt("window.history.go({})", { i(1, "-1") })),

  s("nav", t("window.navigator")),

  s("navua", t("window.navigator.userAgent")),

  s("navlang", t("window.navigator.language")),

  -- ═══════════════════════════════════════
  --  Timers
  -- ═══════════════════════════════════════

  s(
    "sto",
    fmt(
      [[setTimeout(() => {{
  {}
}}, {})]],
      { i(1, ""), i(2, "1000") }
    )
  ),

  s(
    "si",
    fmt(
      [[setInterval(() => {{
  {}
}}, {})]],
      { i(1, ""), i(2, "1000") }
    )
  ),

  s("cto", fmt("clearTimeout({})", { i(1, "timerId") })),

  s("ci", fmt("clearInterval({})", { i(1, "intervalId") })),

  -- ═══════════════════════════════════════
  --  Fetch / Network
  -- ═══════════════════════════════════════

  s(
    "fetch",
    fmt(
      [[fetch("{}")
  .then(res => res.json())
  .then({} => {{
    {}
  }})
  .catch({} => {{
    console.error({})
  }})]],
      { i(1, "url"), i(2, "data"), i(3, ""), i(4, "err"), i(5, "err") }
    )
  ),

  s(
    "afetch",
    fmt(
      [[const {} = await fetch("{}")
const {} = await {}.json()]],
      { i(1, "response"), i(2, "url"), i(3, "data"), i(4, "response") }
    )
  ),

  -- ═══════════════════════════════════════
  --  LocalStorage / SessionStorage
  -- ═══════════════════════════════════════

  s("lsget", fmt('localStorage.getItem("{}")', { i(1, "key") })),

  s("lsset", fmt('localStorage.setItem("{}", {})', { i(1, "key"), i(2, "value") })),

  s("lsrm", fmt('localStorage.removeItem("{}")', { i(1, "key") })),

  s("lsclear", t("localStorage.clear()")),

  s("ssget", fmt('sessionStorage.getItem("{}")', { i(1, "key") })),

  s("ssset", fmt('sessionStorage.setItem("{}", {})', { i(1, "key"), i(2, "value") })),

  s("ssrm", fmt('sessionStorage.removeItem("{}")', { i(1, "key") })),

  s("ssclear", t("sessionStorage.clear()")),

  -- ═══════════════════════════════════════
  --  Console
  -- ═══════════════════════════════════════

  s("cl", fmt("console.log({})", { i(1, "") })),

  s("cw", fmt("console.warn({})", { i(1, "") })),

  s("cerr", fmt("console.error({})", { i(1, "") })),

  s("ctab", fmt("console.table({})", { i(1, "") })),

  s("cdir", fmt("console.dir({})", { i(1, "") })),

  s("ctime", fmt('console.time("{}")', { i(1, "label") })),

  s("ctimee", fmt('console.timeEnd("{}")', { i(1, "label") })),

  s("cgroup", fmt('console.group("{}")', { i(1, "label") })),

  s("cgrpe", t("console.groupEnd()")),

  -- ═══════════════════════════════════════
  --  insertAdjacentHTML / Element methods
  -- ═══════════════════════════════════════

  s("iah", fmt('{}.insertAdjacentHTML("{}", `{}`)', { i(1, "el"), i(2, "beforeend"), i(3, "") })),

  s("iae", fmt('{}.insertAdjacentElement("{}", {})', { i(1, "el"), i(2, "beforeend"), i(3, "newEl") })),

  s("iat", fmt('{}.insertAdjacentText("{}", "{}")', { i(1, "el"), i(2, "beforeend"), i(3, "text") })),

  s("remove", fmt("{}.remove()", { i(1, "el") })),

  s("after", fmt("{}.after({})", { i(1, "el"), i(2, "newEl") })),

  s("before", fmt("{}.before({})", { i(1, "el"), i(2, "newEl") })),

  s("prepend", fmt("{}.prepend({})", { i(1, "el"), i(2, "child") })),

  s("append", fmt("{}.append({})", { i(1, "el"), i(2, "child") })),

  s("replw", fmt("{}.replaceWith({})", { i(1, "el"), i(2, "newEl") })),

  -- ═══════════════════════════════════════
  --  Scroll methods
  -- ═══════════════════════════════════════

  s("siv", fmt('{}.scrollIntoView({{ behavior: "{}" }})', { i(1, "el"), i(2, "smooth") })),

  s("gbcr", fmt("{}.getBoundingClientRect()", { i(1, "el") })),

  -- ═══════════════════════════════════════
  --  Forms
  -- ═══════════════════════════════════════

  s("fval", fmt("{}.value", { i(1, "input") })),

  s("fchk", fmt("{}.checked", { i(1, "checkbox") })),

  s("ffocus", fmt("{}.focus()", { i(1, "el") })),

  s("fblur", fmt("{}.blur()", { i(1, "el") })),

  s("fsubmit", fmt("{}.submit()", { i(1, "form") })),

  s("freset", fmt("{}.reset()", { i(1, "form") })),

  s("fdis", fmt("{}.disabled = {}", { i(1, "el"), i(2, "true") })),

  -- ═══════════════════════════════════════
  --  requestAnimationFrame / Observers
  -- ═══════════════════════════════════════

  s(
    "raf",
    fmt(
      [[requestAnimationFrame(function {}() {{
  {}
  requestAnimationFrame({})
}})]],
      { i(1, "animate"), i(2, ""), i(3, "animate") }
    )
  ),

  s(
    "io",
    fmt(
      [[const {} = new IntersectionObserver((entries) => {{
  entries.forEach(entry => {{
    if (entry.isIntersecting) {{
      {}
    }}
  }})
}}, {{ threshold: {} }})
{}.observe({})]],
      { i(1, "observer"), i(2, ""), i(3, "0.1"), i(4, "observer"), i(5, "el") }
    )
  ),

  s(
    "mo",
    fmt(
      [[const {} = new MutationObserver((mutations) => {{
  mutations.forEach(mutation => {{
    {}
  }})
}})
{}.observe({}, {{ childList: true, subtree: true }})]],
      { i(1, "observer"), i(2, ""), i(3, "observer"), i(4, "targetNode") }
    )
  ),

  s(
    "ro",
    fmt(
      [[const {} = new ResizeObserver((entries) => {{
  entries.forEach(entry => {{
    {}
  }})
}})
{}.observe({})]],
      { i(1, "observer"), i(2, ""), i(3, "observer"), i(4, "el") }
    )
  ),
}

return snippets
