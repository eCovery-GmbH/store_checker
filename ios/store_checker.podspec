#
# To learn more about a Podspec see http://guides.cocoapods.org/syntax/podspec.html.
# Run `pod lib lint store_checker.podspec` to validate before publishing.
#
Pod::Spec.new do |s|
  s.name             = 'store_checker'
  s.version          = '1.9.0'
  s.summary          = 'Find the origin of the currently installed apk/ipa.'
  s.description      = <<-DESC
A new flutter plugin project.
                       DESC
  s.homepage         = 'http://example.com'
  s.license          = { :file => '../LICENSE' }
  s.author           = { 'Your Company' => 'email@example.com' }
  s.source           = { :path => '.' }
  s.source_files     = 'store_checker/Sources/store_checker/**/*.swift'
  s.dependency 'Flutter'
  s.platform = :ios, '13.0'

  # Flutter.framework does not contain a i386 slice.
  s.pod_target_xcconfig = { 'DEFINES_MODULE' => 'YES', 'EXCLUDED_ARCHS[sdk=iphonesimulator*]' => 'i386' }
  s.swift_version = '5.0'

  s.resource_bundles = { 'store_checker_privacy' => ['store_checker/Sources/store_checker/PrivacyInfo.xcprivacy'] }
end
