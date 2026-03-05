Gem::Specification.new do |s|
  s.name = 'bk-apimatic-sdk'
  s.version = '1.0.0'
  s.summary = 'The Boku API lets merchants register a consumer\'s wallet (opt-in) and then charge it via simple XML-over-HTTPS requests.'
  s.description = 'The Boku Direct Payments API is a payment gateway API that enables merchants to accept payments through local payment methods such as digital wallets and carrier/mobile billing. It acts as a bridge between merchants and payment issuers (wallets, mobile carriers, etc.).'
  s.authors = ['Awais Rafique']
  s.email = ['awais.rafique@apimatic.io']
  s.homepage = 'https://www.apimatic.io/'
  s.licenses = ['MIT']
  s.metadata  = {
}

  s.add_dependency('apimatic_core_interfaces', '~> 0.2.3')
  s.add_dependency('apimatic_core', '~> 0.3.20')
  s.add_dependency('apimatic_faraday_client_adapter', '~> 0.1.6')
  s.add_development_dependency('minitest', '~> 5.24.0')
  s.add_development_dependency('minitest-proveit', '~> 1.0')
  s.required_ruby_version = ['>= 2.6']
  s.files = Dir['{bin,lib,man,test,spec}/**/*', 'README*', 'LICENSE*']
  s.require_paths = ['lib']
end
