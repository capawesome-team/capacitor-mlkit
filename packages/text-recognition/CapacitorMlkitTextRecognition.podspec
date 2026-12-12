require 'json'

package = JSON.parse(File.read(File.join(__dir__, 'package.json')))

Pod::Spec.new do |s|
  s.name = 'CapacitorMlkitTextRecognition'
  s.version = package['version']
  s.summary = package['description']
  s.license = package['license']
  s.homepage = package['repository']['url']
  s.author = package['author']
  s.source = { :git => package['repository']['url'], :tag => s.version.to_s }
  s.source_files = 'ios/Sources/**/*.{swift,h,m,c,cc,mm,cpp}'
  s.ios.deployment_target = '16.0'
  s.dependency 'Capacitor'
  s.dependency 'GoogleMLKit/TextRecognition', '~> 9.0.0'
  s.dependency 'GoogleMLKit/TextRecognitionChinese', '~> 9.0.0'
  s.dependency 'GoogleMLKit/TextRecognitionDevanagari', '~> 9.0.0'
  s.dependency 'GoogleMLKit/TextRecognitionJapanese', '~> 9.0.0'
  s.dependency 'GoogleMLKit/TextRecognitionKorean', '~> 9.0.0'
  s.swift_version = '5.1'
  s.static_framework = true
end
