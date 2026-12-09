if ENV['CI']
  puts 'CI run detected. We are skipping the RuboCop offense spec, which is expected.'
  return
end

require 'open3'

RSpec.describe 'rubocop' do # rubocop:disable RSpec/DescribeClass
  it 'is not offended' do
    command = self.class.description
    stdout, stderr, status = Open3.capture3('bundle', 'exec', command, '--format', 'simple')
    failure_message = [stderr, stdout].reject(&:empty?).join("\n\n")

    expect(status.success?).to be(true), failure_message
  end
end
