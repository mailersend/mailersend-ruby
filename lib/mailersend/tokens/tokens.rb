# frozen_string_literal: true

module Mailersend
  # Tokens endpoint from MailerSend API.
  class Tokens
    attr_accessor :client,
                  :name,
                  :scopes,
                  :token_id,
                  :status

    def initialize(client = Mailersend::Client.new)
      @client = client
      @name = {}
      @scopes = []
      @token_id = {}
      @status = {}
    end

    def create(name:, scopes:, domain_id:, expires_at: nil)
      json = {
        'name' => name,
        'scopes' => scopes,
        'domain_id' => domain_id
      }
      json['expires_at'] = expires_at unless expires_at.nil?
      client.http.post("#{client.api_base_url}/token", json: json)
    end

    def update(token_id:, status:)
      status = {
        status: status
      }
      client.http.put("#{client.api_base_url}/token/#{token_id}/settings", json: status)
    end

    def delete(token_id:)
      client.http.delete("#{client.api_base_url}/token/#{token_id}")
    end
  end
end
