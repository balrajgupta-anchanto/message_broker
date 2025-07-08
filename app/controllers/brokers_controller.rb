
require 'rest-client'
require 'json'
class BrokersController < ApplicationController
  before_action :set_broker, only: %i[ show edit update destroy ]

  def publish_message(publisher,message,topic)
    messages = Topic[topic]
    if message.blank?
      Topic[topic] = topic
    end
    #Find subscribers
    list = Subscribers[topic]
    headers = { 'Content-Type' => 'application/json', 'Accept' => 'application/json' }
    payload = {publisher: publisher, message: message, topic: topic}
    list.each do |sub|
      #Post message
      response = RestClient.post(sub[:url], payload.to_json, headers)
    end
    render json: { success: 'Message published successfully' }, status: :ok
  end

  def subscribe_to_topic(topic,subscriber,url)
    Subscribers[topic] ||= []
    Subscribers[topic] << { subscriber: subscriber, url: url }
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_broker
      @broker = Broker.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def broker_params
      params.fetch(:broker, {})
    end
end
