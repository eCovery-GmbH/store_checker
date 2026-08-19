#
# To learn more about a Podspec see http://guides.cocoapods.org/syntax/podspec.html.
# Run `pod lib lint store_checker.podspec` to validate before publishing.
#
Pod::Spec.new do |s|
  s.name             = 'store_checker'
  s.version          = '1.9.0'
  s.summary          = 'Find the origin of the currently installed apk/ipa.'
  s.description      = <<-DESC
Flutter plugin that detects whether the running app was installed from an app
store, a beta distribution channel such as TestFlight, or a local source.
                       DESC
  s.homepage         = 'https://github.com/ravitejaavv/store_checker'
  s.license          = { :file => '../LICENSE' }
  s.author           = { 'RaviTeja Aketi' => '33521315+ravitejaavv@users.noreply.github.com' }
  s.source           = { :path => '.' }
  s.source_files     = 'store_checker/Sources/store_checker/**/*.swift'
  s.dependency 'FlutterMacOS'
  s.frameworks = 'Security'
  s.platform = :osx, '10.15'

  s.pod_target_xcconfig = { 'DEFINES_MODULE' => 'YES' }
  s.swift_version = '5.0'

  s.resource_bundles = { 'store_checker_privacy' => ['store_checker/Sources/store_checker/PrivacyInfo.xcprivacy'] }
end
