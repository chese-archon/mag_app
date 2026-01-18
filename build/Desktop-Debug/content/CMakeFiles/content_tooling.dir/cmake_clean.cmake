file(REMOVE_RECURSE
  "../qml/content/App.qml"
  "../qml/content/BackgroundSettings.qml"
  "../qml/content/ControlPanel.qml"
  "../qml/content/Screen01.ui.qml"
  "../qml/content/Tabbar.qml"
  "../qml/content/TargetSettings.qml"
  "../qml/content/fonts/fonts.txt"
  "../qml/content/images/drone_photo_clear.png"
  "../qml/content/images/drone_place.jpeg"
)

# Per-language clean rules from dependency scanning.
foreach(lang )
  include(CMakeFiles/content_tooling.dir/cmake_clean_${lang}.cmake OPTIONAL)
endforeach()
