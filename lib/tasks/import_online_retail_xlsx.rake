# lib/tasks/import_online_retail_csv.rake
require 'csv'

namespace :import_online_retail_csv do
  desc "Imports data from the online retail CSV file"
  task import: :environment do
    csv_path = Rails.root.join('vendor', 'data', 'online_retail.csv')

    unless File.exist?(csv_path)
      puts "File not found: #{csv_path}"
      return
    end

    puts "Starting import of Online Retail data from #{csv_path}..."

    # Use CSV.foreach for memory-efficient streaming
    CSV.foreach(csv_path, headers: true) do |row|
      # `headers: true` automatically makes each `row` a hash-like object.
      # Now you can access data by header name.
      puts "Importing InvoiceNo: #{row['InvoiceNo']}, CustomerID: #{row['CustomerID']}"

      # Your database creation logic here
      # Order.create(...)
    end

    puts "Finished importing data."
  end
end
