cmake_minimum_required(VERSION 3.22)
project(RohitJiAutoTune VERSION 1.0.0)

include(FetchContent)
FetchContent_Declare(JUCE
  GIT_REPOSITORY https://github.com/juce-framework/JUCE.git
  GIT_TAG 8.0.4
  GIT_SHALLOW TRUE)
FetchContent_MakeAvailable(JUCE)

juce_add_plugin(RohitJiAutoTune
  COMPANY_NAME "Rohit Ji"
  PLUGIN_MANUFACTURER_CODE RohJ
  PLUGIN_CODE AtPr
  FORMATS VST3
  PRODUCT_NAME "Rohit Ji AutoTune"
  IS_SYNTH FALSE
  NEEDS_MIDI_INPUT FALSE
  NEEDS_MIDI_OUTPUT FALSE
  COPY_PLUGIN_AFTER_BUILD FALSE
  VST3_CATEGORIES Fx "Pitch Shift")

juce_generate_juce_header(RohitJiAutoTune)

target_sources(RohitJiAutoTune PRIVATE
  Source/PluginProcessor.cpp
  Source/PluginEditor.cpp)

target_compile_definitions(RohitJiAutoTune PUBLIC
  JUCE_WEB_BROWSER=0
  JUCE_USE_CURL=0
  JUCE_VST3_CAN_REPLACE_VST2=0)

target_link_libraries(RohitJiAutoTune
  PRIVATE juce::juce_audio_utils
  PUBLIC juce::juce_recommended_config_flags juce::juce_recommended_lto_flags)
