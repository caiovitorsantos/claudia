# Envia o aviso de IA de terceiro (RF-28) a um grupo: ao entrar num grupo novo e pelo botão do painel.
# Não saiu (limite de envio, wa-service fora): levanta, e o Sidekiq tenta de novo.
class SendAiNoticeJob
  include Sidekiq::Job

  def perform(group_id)
    group = WhatsappGroup.find_by(id: group_id)
    raise "aviso de IA não enviado" if group && !group.deliver_ai_notice
  end
end
