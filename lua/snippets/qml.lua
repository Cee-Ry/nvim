-- QML keywords, types, and component snippets for LuaSnip
-- Provides keyword completions (which qmlls does not emit) and common QML patterns
local ls = require("luasnip")
local s = ls.snippet
local t = ls.text_node
local i = ls.insert_node
local c = ls.choice_node
local fmt = require("luasnip.extras.fmt").fmt

local snippets = {
  -- ═══════════════════════════════════════
  --  QML Keywords & Directives
  -- ═══════════════════════════════════════

  s({ trig = "import", dscr = "QML module import" }, fmt("import {}", { i(1, "QtQuick") })),

  s(
    { trig = "pragma", dscr = "QML pragma directive" },
    fmt("pragma {}", {
      c(1, {
        t("Singleton"),
        t("ComponentBehavior: Bound"),
        t("ValueTypeBehavior: Addressable"),
        t("FunctionSignatureBehavior: Enforced"),
      }),
    })
  ),

  s(
    { trig = "component", dscr = "Inline QML component declaration" },
    fmt(
      [[component {}: {} {{
  {}
}}]],
      { i(1, "MyComponent"), i(2, "Item"), i(3, "") }
    )
  ),

  s(
    { trig = "enum", dscr = "QML enum declaration" },
    fmt(
      [[enum {} {{
  {}
}}]],
      { i(1, "MyEnum"), i(2, "Value1,\n  Value2") }
    )
  ),

  s({ trig = "id", dscr = "QML object id" }, fmt("id: {}", { i(1, "root") })),

  s(
    { trig = "property", dscr = "QML property declaration" },
    fmt("property {} {}: {}", { i(1, "var"), i(2, "name"), i(3, "value") })
  ),

  s(
    { trig = "readonly", dscr = "Read-only QML property" },
    fmt("readonly property {} {}: {}", { i(1, "var"), i(2, "name"), i(3, "value") })
  ),

  s(
    { trig = "required", dscr = "Required QML property" },
    fmt("required property {} {}", { i(1, "var"), i(2, "name") })
  ),

  s(
    { trig = "default", dscr = "Default QML property alias" },
    fmt("default property alias {}: {}.{}", { i(1, "content"), i(2, "container"), i(3, "data") })
  ),

  s(
    { trig = "alias", dscr = "QML property alias" },
    fmt("property alias {}: {}.{}", { i(1, "name"), i(2, "target"), i(3, "property") })
  ),

  s({ trig = "signal", dscr = "QML signal declaration" }, fmt("signal {}({})", { i(1, "triggered"), i(2, "") })),

  s(
    { trig = "function", dscr = "QML/JS function declaration" },
    fmt(
      [[function {}({}) {{
  {}
}}]],
      { i(1, "name"), i(2, ""), i(3, "") }
    )
  ),

  s(
    { trig = "on", dscr = "QML signal handler" },
    fmt(
      [[on{}: {{
  {}
}}]],
      { i(1, "Clicked"), i(2, "") }
    )
  ),

  -- Short keyword aliases
  s({ trig = "prop", dscr = "property <type> <name>: <value>" }, fmt("property {} {}: {}", { i(1, "var"), i(2, "name"), i(3, "value") })),
  s({ trig = "rprop", dscr = "readonly property" }, fmt("readonly property {} {}: {}", { i(1, "var"), i(2, "name"), i(3, "value") })),
  s({ trig = "reqprop", dscr = "required property" }, fmt("required property {} {}", { i(1, "var"), i(2, "name") })),
  s({ trig = "dprop", dscr = "default property alias" }, fmt("default property alias {}: {}.{}", { i(1, "content"), i(2, "container"), i(3, "data") })),
  s({ trig = "palias", dscr = "property alias" }, fmt("property alias {}: {}.{}", { i(1, "name"), i(2, "target"), i(3, "property") })),
  s({ trig = "sig", dscr = "signal declaration" }, fmt("signal {}({})", { i(1, "triggered"), i(2, "") })),
  s(
    { trig = "fn", dscr = "function declaration" },
    fmt(
      [[function {}({}) {{
  {}
}}]],
      { i(1, "name"), i(2, ""), i(3, "") }
    )
  ),

  -- ═══════════════════════════════════════
  --  QML Built-in Types (Keywords)
  -- ═══════════════════════════════════════

  s({ trig = "int", dscr = "QML int type" }, t("int")),
  s({ trig = "real", dscr = "QML real type" }, t("real")),
  s({ trig = "double", dscr = "QML double type" }, t("double")),
  s({ trig = "string", dscr = "QML string type" }, t("string")),
  s({ trig = "bool", dscr = "QML bool type" }, t("bool")),
  s({ trig = "var", dscr = "QML var type" }, t("var")),
  s({ trig = "color", dscr = "QML color type" }, t("color")),
  s({ trig = "url", dscr = "QML url type" }, t("url")),
  s({ trig = "list", dscr = "QML list<T> type" }, fmt("list<{}>", { i(1, "QtObject") })),
  s({ trig = "font", dscr = "QML font type" }, t("font")),
  s({ trig = "rect", dscr = "QML rect value type" }, t("rect")),
  s({ trig = "point", dscr = "QML point value type" }, t("point")),
  s({ trig = "size", dscr = "QML size value type" }, t("size")),
  s({ trig = "date", dscr = "QML date value type" }, t("date")),
  s({ trig = "vector2d", dscr = "QML vector2d value type" }, t("vector2d")),
  s({ trig = "vector3d", dscr = "QML vector3d value type" }, t("vector3d")),
  s({ trig = "vector4d", dscr = "QML vector4d value type" }, t("vector4d")),
  s({ trig = "quaternion", dscr = "QML quaternion value type" }, t("quaternion")),
  s({ trig = "matrix4x4", dscr = "QML matrix4x4 value type" }, t("matrix4x4")),

  -- ═══════════════════════════════════════
  --  Common Imports
  -- ═══════════════════════════════════════

  s({ trig = "imp", dscr = "import statement" }, fmt("import {}", { i(1, "QtQuick") })),
  s({ trig = "impq", dscr = "import QtQuick" }, t("import QtQuick")),
  s({ trig = "impc", dscr = "import QtQuick.Controls" }, t("import QtQuick.Controls")),
  s({ trig = "impl", dscr = "import QtQuick.Layouts" }, t("import QtQuick.Layouts")),
  s({ trig = "impw", dscr = "import QtQuick.Window" }, t("import QtQuick.Window")),
  s({ trig = "impe", dscr = "import QtQuick.Effects" }, t("import QtQuick.Effects")),
  s({ trig = "imps", dscr = "import QtQuick.Shapes" }, t("import QtQuick.Shapes")),
  s({ trig = "impqs", dscr = "import Quickshell" }, t("import Quickshell")),

  -- ═══════════════════════════════════════
  --  Core QML Elements
  -- ═══════════════════════════════════════

  s(
    { trig = "item", dscr = "Item block" },
    fmt(
      [[Item {{
  id: {}
  {}
}}]],
      { i(1, "root"), i(2, "") }
    )
  ),

  s(
    { trig = "rectangle", dscr = "Rectangle block" },
    fmt(
      [[Rectangle {{
  width: {}
  height: {}
  color: "{}"
  {}
}}]],
      { i(1, "100"), i(2, "100"), i(3, "#ffffff"), i(4, "") }
    )
  ),

  s(
    { trig = "txt", dscr = "Text block" },
    fmt(
      [[Text {{
  text: "{}"
  color: "{}"
  font.pixelSize: {}
  {}
}}]],
      { i(1, "Hello"), i(2, "#ffffff"), i(3, "14"), i(4, "") }
    )
  ),

  s(
    { trig = "img", dscr = "Image block" },
    fmt(
      [[Image {{
  source: "{}"
  fillMode: Image.{}
  {}
}}]],
      { i(1, ""), i(2, "PreserveAspectFit"), i(3, "") }
    )
  ),

  s(
    { trig = "btn", dscr = "Button block" },
    fmt(
      [[Button {{
  text: "{}"
  onClicked: {{
    {}
  }}
}}]],
      { i(1, "Click"), i(2, "") }
    )
  ),

  s(
    { trig = "win", dscr = "Window block" },
    fmt(
      [[Window {{
  width: {}
  height: {}
  visible: true
  title: "{}"

  {}
}}]],
      { i(1, "800"), i(2, "600"), i(3, "App"), i(4, "") }
    )
  ),

  -- ═══════════════════════════════════════
  --  Positioners & Layouts
  -- ═══════════════════════════════════════

  s(
    { trig = "col", dscr = "Column block" },
    fmt(
      [[Column {{
  spacing: {}
  {}
}}]],
      { i(1, "8"), i(2, "") }
    )
  ),

  s(
    { trig = "row", dscr = "Row block" },
    fmt(
      [[Row {{
  spacing: {}
  {}
}}]],
      { i(1, "8"), i(2, "") }
    )
  ),

  s(
    { trig = "grid", dscr = "Grid block" },
    fmt(
      [[Grid {{
  columns: {}
  spacing: {}
  {}
}}]],
      { i(1, "2"), i(2, "8"), i(3, "") }
    )
  ),

  s(
    { trig = "flow", dscr = "Flow block" },
    fmt(
      [[Flow {{
  spacing: {}
  {}
}}]],
      { i(1, "8"), i(2, "") }
    )
  ),

  s(
    { trig = "clayout", dscr = "ColumnLayout block" },
    fmt(
      [[ColumnLayout {{
  spacing: {}
  {}
}}]],
      { i(1, "8"), i(2, "") }
    )
  ),

  s(
    { trig = "rlayout", dscr = "RowLayout block" },
    fmt(
      [[RowLayout {{
  spacing: {}
  {}
}}]],
      { i(1, "8"), i(2, "") }
    )
  ),

  s(
    { trig = "glayout", dscr = "GridLayout block" },
    fmt(
      [[GridLayout {{
  columns: {}
  rowSpacing: {}
  columnSpacing: {}
  {}
}}]],
      { i(1, "2"), i(2, "8"), i(3, "8"), i(4, "") }
    )
  ),

  -- ═══════════════════════════════════════
  --  Interaction, Views & Models
  -- ═══════════════════════════════════════

  s(
    { trig = "ma", dscr = "MouseArea block" },
    fmt(
      [[MouseArea {{
  anchors.fill: parent
  hoverEnabled: {}
  onClicked: {{
    {}
  }}
}}]],
      { i(1, "true"), i(2, "") }
    )
  ),

  s(
    { trig = "ta", dscr = "TapHandler block" },
    fmt(
      [[TapHandler {{
  onTapped: {{
    {}
  }}
}}]],
      { i(1, "") }
    )
  ),

  s(
    { trig = "hh", dscr = "HoverHandler block" },
    fmt(
      [[HoverHandler {{
  id: {}
  cursorShape: Qt.{}
}}]],
      { i(1, "hoverHandler"), i(2, "PointingHandCursor") }
    )
  ),

  s(
    { trig = "lv", dscr = "ListView block" },
    fmt(
      [[ListView {{
  anchors.fill: parent
  model: {}
  delegate: {}
}}]],
      { i(1, "listModel"), i(2, "Item {}") }
    )
  ),

  s(
    { trig = "rep", dscr = "Repeater block" },
    fmt(
      [[Repeater {{
  model: {}
  delegate: {}
}}]],
      { i(1, "5"), i(2, "Item {}") }
    )
  ),

  s(
    { trig = "lm", dscr = "ListModel block" },
    fmt(
      [[ListModel {{
  ListElement {{ {} }}
}}]],
      { i(1, 'name: "Item 1"') }
    )
  ),

  s({ trig = "le", dscr = "ListElement block" }, fmt("ListElement {{ {} }}", { i(1, 'name: "Item"') })),

  s(
    { trig = "loader", dscr = "Loader block" },
    fmt(
      [[Loader {{
  active: {}
  sourceComponent: {}
}}]],
      { i(1, "true"), i(2, "myComponent") }
    )
  ),

  s(
    { trig = "comp", dscr = "Component block" },
    fmt(
      [[Component {{
  id: {}
  {}
}}]],
      { i(1, "myComponent"), i(2, "") }
    )
  ),

  s(
    { trig = "timer", dscr = "Timer block" },
    fmt(
      [[Timer {{
  interval: {}
  repeat: {}
  running: {}
  onTriggered: {{
    {}
  }}
}}]],
      { i(1, "1000"), i(2, "false"), i(3, "true"), i(4, "") }
    )
  ),

  s(
    { trig = "conn", dscr = "Connections block" },
    fmt(
      [[Connections {{
  target: {}
  function on{}({}) {{
    {}
  }}
}}]],
      { i(1, "targetObj"), i(2, "Signal"), i(3, ""), i(4, "") }
    )
  ),

  -- ═══════════════════════════════════════
  --  Lifecycle & Anchors
  -- ═══════════════════════════════════════

  s(
    { trig = "oncomp", dscr = "Component.onCompleted handler" },
    fmt(
      [[Component.onCompleted: {{
  {}
}}]],
      { i(1, "") }
    )
  ),

  s(
    { trig = "ondest", dscr = "Component.onDestruction handler" },
    fmt(
      [[Component.onDestruction: {{
  {}
}}]],
      { i(1, "") }
    )
  ),

  s({ trig = "afill", dscr = "anchors.fill: parent" }, fmt("anchors.fill: {}", { i(1, "parent") })),
  s({ trig = "acenter", dscr = "anchors.centerIn: parent" }, fmt("anchors.centerIn: {}", { i(1, "parent") })),
  s(
    { trig = "anch", dscr = "anchors group block" },
    fmt(
      [[anchors {{
  {}
}}]],
      { i(1, "fill: parent") }
    )
  ),
  s({ trig = "lfill", dscr = "Layout.fillWidth / fillHeight" }, t({ "Layout.fillWidth: true", "Layout.fillHeight: true" })),

  -- ═══════════════════════════════════════
  --  Animations, States & Transitions
  -- ═══════════════════════════════════════

  s(
    { trig = "beh", dscr = "Behavior on property" },
    fmt(
      [[Behavior on {} {{
  NumberAnimation {{
    duration: {}
    easing.type: Easing.{}
  }}
}}]],
      { i(1, "opacity"), i(2, "200"), i(3, "OutCubic") }
    )
  ),

  s(
    { trig = "nanim", dscr = "NumberAnimation block" },
    fmt(
      [[NumberAnimation {{
  duration: {}
  easing.type: Easing.{}
}}]],
      { i(1, "200"), i(2, "OutCubic") }
    )
  ),

  s(
    { trig = "canim", dscr = "ColorAnimation block" },
    fmt(
      [[ColorAnimation {{
  duration: {}
}}]],
      { i(1, "200") }
    )
  ),

  s(
    { trig = "state", dscr = "State block" },
    fmt(
      [[State {{
  name: "{}"
  PropertyChanges {{
    target: {}
    {}
  }}
}}]],
      { i(1, "active"), i(2, "root"), i(3, "") }
    )
  ),

  s(
    { trig = "trans", dscr = "Transition block" },
    fmt(
      [[Transition {{
  from: "{}"
  to: "{}"
  {}
}}]],
      { i(1, "*"), i(2, "*"), i(3, "NumberAnimation { properties: \"x,y,opacity\"; duration: 200 }") }
    )
  ),

  -- ═══════════════════════════════════════
  --  Qt & Console Helpers
  -- ═══════════════════════════════════════

  s({ trig = "qstr", dscr = "qsTr translation string" }, fmt('qsTr("{}")', { i(1, "text") })),
  s({ trig = "qrgba", dscr = "Qt.rgba color" }, fmt("Qt.rgba({}, {}, {}, {})", { i(1, "1"), i(2, "1"), i(3, "1"), i(4, "1") })),
  s({ trig = "qbinding", dscr = "Qt.binding helper" }, fmt("Qt.binding(() => {})", { i(1, "expr") })),
  s({ trig = "qquit", dscr = "Qt.quit()" }, t("Qt.quit()")),
  s({ trig = "cl", dscr = "console.log" }, fmt("console.log({})", { i(1, "") })),
  s({ trig = "cw", dscr = "console.warn" }, fmt("console.warn({})", { i(1, "") })),
  s({ trig = "cerr", dscr = "console.error" }, fmt("console.error({})", { i(1, "") })),
}

return snippets
