Pod::Spec.new do |s|
  s.name = 'OSYuchengRingSDK'
  s.version = '2.0.0'
  s.summary = 'Yucheng ring iOS SDK binaries for the UTS adapter.'
  s.homepage = 'https://github.com/ChenZhenChun/yucheng-ring-native-sdk'
  s.author = { 'ChenZhenChun' => 'https://github.com/ChenZhenChun' }
  s.license = { :type => 'MulanPSL-2.0', :file => 'LICENSE-iOS' }
  s.source = { :git => "#{s.homepage}.git", :tag => "v#{s.version}" }
  s.platform = :ios, '15.0'
  s.frameworks = 'Foundation', 'CoreBluetooth', 'UIKit', 'MobileCoreServices', 'CryptoKit'
  s.libraries = 'z', 'c++'
  s.requires_arc = true
  s.default_subspec = 'Standalone'
  # Use Core together with OSHuikangRingSDK, whose JL_BLEKit already includes OTA and pairing.
  s.subspec 'Core' do |core|
    core.vendored_frameworks = 'ios/Frameworks/YCProductSDK.framework'
  end
  s.subspec 'Standalone' do |full|
    full.dependency 'OSYuchengRingSDK/Core'
    full.vendored_frameworks = %w[DFUnits JLDialUnit JL_AdvParse JL_BLEKit JL_HashPair JL_OTALib ZipZap].map do |name|
      "ios/Frameworks/#{name}.framework"
    end
  end
end
