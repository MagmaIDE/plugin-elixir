# Pure-Janet JetBrains-style language intelligence for elixir.

(def- elixir-keywords ["def" "defp" "defmodule" "defstruct" "defprotocol" "defimpl" "defmacro" "do" "end" "fn" "if" "unless" "case" "cond" "with" "for" "try" "rescue" "catch" "after" "raise" "alias" "import" "require" "use" "true" "false" "nil" "when" "in"])
(def- elixir-stdlib ["Enum.map" "Enum.filter" "Enum.reduce" "IO.puts" "IO.inspect" "Map.get" "Map.put" "List.first" "String.split" "GenServer" "Task.async"])
(def- elixir-symbol-rules [["defmodule " "module"] ["def " "function"] ["defp " "function"] ["defmacro " "function"] ["defprotocol " "interface"]])
(def- elixir-import-prefixes ["alias " "import " "require " "use "])

(lang-intel/define "elixir"
  {:keywords elixir-keywords
    :completions (janet-intel/context-completions "elixir" elixir-stdlib)
    :formatter (fn [text &] (janet-format/clean text {:indent 2}))
    :analyze (fn [buf path text]
               (janet-intel/analyze-text "elixir" buf path text elixir-symbol-rules elixir-import-prefixes))
    :hover (janet-intel/hover-with-ast "elixir")
    :inspections [(janet-intel/todo-inspection "elixir")
                  (janet-intel/trailing-ws-inspection "elixir")]
    :intentions [(janet-intel/flip-eq-intention "elixir")
                 (janet-intel/doc-comment-intention "elixir" "#")]})
