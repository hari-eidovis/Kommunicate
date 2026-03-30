# Kommunicate iOS Demo
platform :ios, '15.0'
use_frameworks!

target 'KommunicateDemo' do
  pod 'Kommunicate'
end

post_install do |installer|
  # Fix: KMChatDateSectionHeaderView NIB load crash
  # This XIB must keep the KommunicateChatUI_iOS_SDK module on both the File's Owner
  # and top-level view. If the module is missing, UIKit instantiates the top-level
  # object as a plain UIView and crashes with:
  # "setValue:forUndefinedKey: this class is not key value coding-compliant for the key dateLabel."
  xib_path = File.join(installer.sandbox.root,
    'KommunicateChatUI-iOS-SDK/Sources/Views/StoryBoards/KMChatDateSectionHeaderView.xib')
  if File.exist?(xib_path)
    content = File.read(xib_path)
    patched = content.gsub(
      'placeholderIdentifier="IBFilesOwner" id="-1" userLabel="File\'s Owner" customClass="KMChatDateSectionHeaderView"',
      'placeholderIdentifier="IBFilesOwner" id="-1" userLabel="File\'s Owner" customClass="KMChatDateSectionHeaderView" customModule="KommunicateChatUI_iOS_SDK" customModuleProvider="target"'
    )
    patched = patched.gsub(
      '<view contentMode="scaleToFill" id="iN0-l3-epB" customClass="KMChatDateSectionHeaderView">',
      '<view contentMode="scaleToFill" id="iN0-l3-epB" customClass="KMChatDateSectionHeaderView" customModule="KommunicateChatUI_iOS_SDK" customModuleProvider="target">'
    )
    if content != patched
      File.write(xib_path, patched)
      puts "✅ Patched KMChatDateSectionHeaderView.xib (restored customModule)"
    end
  end

  installer.pods_project.targets.each do |target|
    target.build_configurations.each do |config|
      config.build_settings['SWIFT_VERSION'] = '5.0'
    end
  end
end
