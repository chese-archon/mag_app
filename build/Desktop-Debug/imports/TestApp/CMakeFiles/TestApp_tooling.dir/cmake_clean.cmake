file(REMOVE_RECURSE
  "../../qml/TestApp/Constants.qml"
  "../../qml/TestApp/DirectoryFontLoader.qml"
  "../../qml/TestApp/EventListModel.qml"
  "../../qml/TestApp/EventListSimulator.qml"
)

# Per-language clean rules from dependency scanning.
foreach(lang )
  include(CMakeFiles/TestApp_tooling.dir/cmake_clean_${lang}.cmake OPTIONAL)
endforeach()
