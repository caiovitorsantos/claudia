class AddRealPhoneToGroupParticipants < ActiveRecord::Migration[8.1]
  def change
    # phone_number guarda o id do WhatsApp (LID) e serve de menção; o telefone de verdade, só para mostrar no painel.
    add_column :group_participants, :real_phone, :string
  end
end
