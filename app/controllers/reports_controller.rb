class ReportsController < ApplicationController
  def show
    html = render_to_string(
      template: 'reports/show'
    )

    if params[:html] == 'true'
      render html: html.html_safe
      return
    end

    output_path = Rails.root.join('tmp', 'reporte.pdf')

    PuppeteerPdf.generate(html, output_path)

    send_file output_path,
              filename: 'reporte.pdf',
              type: 'application/pdf',
              disposition: 'inline'
  end
end
