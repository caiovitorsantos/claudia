class FriendlyDefaultSignature < ActiveRecord::Migration[8.1]
  # Só troca a assinatura que ainda é a padrão antiga; a que o humano editou fica como está.
  SIGNATURES = {
    "_😒 Cynth.ia_ | _— Cynth.ia, contra a vontade_ | _Cynth.ia. De nada, eu acho._ | _ugh. — Cynth.ia_" =>
      "_Cynth.ia_ | _— Cynth.ia 😊_ | _Qualquer coisa, é só chamar. — Cynth.ia_ | _Até a próxima! — Cynth.ia_",
    "_😒 Cynth.ia_ | _— Cynth.ia, against her will_ | _Cynth.ia. You're welcome, I guess._ | _ugh. — Cynth.ia_" =>
      "_Cynth.ia_ | _— Cynth.ia 😊_ | _Anything else, just ask. — Cynth.ia_ | _See you next time! — Cynth.ia_",
    "_😒 Cynth.ia_ | _— Cynth.ia, a regañadientes_ | _Cynth.ia. De nada, supongo._ | _ugh. — Cynth.ia_" =>
      "_Cynth.ia_ | _— Cynth.ia 😊_ | _Para lo que necesites, avisa. — Cynth.ia_ | _¡Hasta la próxima! — Cynth.ia_"
  }.freeze

  def up
    # Grupo novo nasce com o default da coluna (pt-BR); o de outro idioma é traduzido ao trocar o locale.
    change_column_default :whatsapp_groups, :signature, from: SIGNATURES.keys.first, to: SIGNATURES.values.first
    SIGNATURES.each { |old, new| execute sanitize("UPDATE whatsapp_groups SET signature = ? WHERE signature = ?", new, old) }
  end

  def down; end

  private

  def sanitize(sql, *binds) = ActiveRecord::Base.sanitize_sql_array([ sql, *binds ])
end
