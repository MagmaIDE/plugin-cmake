# Pure-Janet JetBrains-style language intelligence for cmake.

(def- cmake-keywords ["cmake_minimum_required" "project" "add_executable" "add_library" "target_link_libraries" "target_include_directories" "find_package" "set" "option" "if" "elseif" "else" "endif" "foreach" "endforeach" "function" "endfunction" "macro" "endmacro" "install"])
(def- cmake-stdlib ["message" "include" "add_subdirectory" "target_compile_options" "target_compile_definitions" "configure_file" "enable_testing" "add_test"])
(def- cmake-symbol-rules [["function(" "function"] ["macro(" "function"] ["project(" "module"]])
(def- cmake-import-prefixes ["include(" "find_package(" "add_subdirectory("])

(lang-intel/define "cmake"
  {:keywords cmake-keywords
    :completions (janet-intel/context-completions "cmake" cmake-stdlib)
    :formatter (fn [text &] (janet-format/clean text {:indent 2}))
    :analyze (fn [buf path text]
               (janet-intel/analyze-text "cmake" buf path text cmake-symbol-rules cmake-import-prefixes))
    :hover (janet-intel/hover-with-ast "cmake")
    :inspections [(janet-intel/todo-inspection "cmake")
                  (janet-intel/trailing-ws-inspection "cmake")]
    :intentions [(janet-intel/flip-eq-intention "cmake")
                 (janet-intel/doc-comment-intention "cmake" "#")]})
