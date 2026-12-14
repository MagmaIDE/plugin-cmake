# Cmake language plugin — CMake build definitions.
(plugin/define
  {:name "cmake"
   :version "0.1.0"
   :description "CMake language support — LSP"
   :author "MagmaIDE"
   :homepage "https://github.com/MagmaIDE/plugin-cmake"
   :entry "main.janet"
   :languages ["cmake"]
   :extensions {"cmake" ["cmake"]}
   :filenames {"cmake" ["CMakeLists.txt"]}
   :lsp {"cmake" {:single-file true}}
   :capabilities [:process-execution :editor-access]})
