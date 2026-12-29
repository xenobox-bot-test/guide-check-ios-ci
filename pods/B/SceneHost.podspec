Pod::Spec.new do |s|
  s.name = 'SceneHost'
  s.version = '1.0.0'
  s.summary = 'Checks a test spec that needs an app host.'
  s.homepage = 'https://docs.xenobox.dev'
  s.license = { :type => 'MIT', :text => 'MIT' }
  s.author = 'XenoBox'
  s.source = { :git => 'https://github.com/xenobox-bot-test/guide-check-ios-ci.git', :tag => s.version }
  s.ios.deployment_target = '15.0'
  s.swift_version = '5.0'
  s.source_files = 'Sources/*.swift'
  s.test_spec 'Tests' do |t|
    t.source_files = 'Tests/*.swift'
    t.requires_app_host = false
  end
end
