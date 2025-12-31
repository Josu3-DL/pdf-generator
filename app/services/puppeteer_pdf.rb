require 'puppeteer'

class PuppeteerPdf
  def self.generate(html, output_path)
    Puppeteer.launch(
      headless: true,
      executable_path: '/usr/bin/chromium-browser',
      args: ['--no-sandbox', '--disable-setuid-sandbox']
    ) do |browser|
      page = browser.new_page
      page.set_content(html, wait_until: 'networkidle0')

      page.pdf(
        path: output_path,
        format: 'A4',
        print_background: true,
        margin: {
          top: '10mm',
          bottom: '10mm',
          left: '10mm',
          right: '10mm'
        }
      )
    end
  end
end
