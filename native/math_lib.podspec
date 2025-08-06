Pod::Spec.new do |s|
  s.name             = 'math_lib'
  s.version          = '0.0.1'
  s.summary          = 'Native math library for FFI'
  s.description      = 'C implementation for FFI demo'
  s.homepage         = 'https://example.com'
  s.license          = { :type => 'MIT' }
  s.author           = { 'Your Name' => 'your.email@example.com' }
  s.source           = { :path => '.' }
  s.source_files     = 'src/**/*.{h,c,cpp}', 'include/**/*.h'
  s.public_header_files = 'include/**/*.h'

  s.ios.deployment_target = '11.0'

  s.pod_target_xcconfig = {
    'DEFINES_MODULE' => 'YES'
  }
end