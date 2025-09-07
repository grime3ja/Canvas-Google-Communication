require 'uri'
require 'net/http'
require 'json'
require_relative 'env'

def get_classes_by_year(year)
    uri = URI('https://learn.vccs.edu/api/v1/courses')

    http = Net::HTTP.new(uri.host, uri.port)
    http.use_ssl = true

    request = Net::HTTP::Get.new(uri.request_uri)
    request['Authorization'] = "Bearer #{BEARER}"

    response = http.request(request)

    data = JSON.parse(response.body)
    
    for course in data do
        puts course['name']
    end
end