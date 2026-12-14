require "rails_helper"

RSpec.describe SendAiNoticeJob do
  let(:group) { WhatsappGroup.create!(jid: "g1@g.us", name: "Vôlei") }
  let(:wa_send) { "#{ENV.fetch('WA_SERVICE_URL')}/send" }

  it "envia o aviso uma vez e não repete" do
    wa = stub_request(:post, wa_send).to_return(status: 200, body: { message_id: "w1" }.to_json, headers: { "Content-Type" => "application/json" })

    2.times { described_class.new.perform(group.id) }

    expect(group.ai_notice_sent_at).to be_present
    expect(wa).to have_been_requested.once
  end

  it "levanta quando o aviso não saiu, para o Sidekiq tentar de novo" do
    stub_request(:post, wa_send).to_return(status: 503)

    expect { described_class.new.perform(group.id) }.to raise_error(/não enviado/)
    expect(group.ai_notice_sent_at).to be_nil
  end
end
