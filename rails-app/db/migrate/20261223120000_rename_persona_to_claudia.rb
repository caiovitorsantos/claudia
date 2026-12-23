# A persona passou a se chamar Claud.ia: novo padrão da assinatura e, nos grupos, toda assinatura
# (padrão ou personalizada) que cita o nome antigo passa a citar o novo.
class RenamePersonaToClaudia < ActiveRecord::Migration[8.1]
  OLD = "Cynth.ia".freeze
  NEW = "Claud.ia".freeze

  def up
    change_column_default :whatsapp_groups, :signature, column_default_for(:whatsapp_groups, :signature).gsub(OLD, NEW)
    replace_in_signatures(OLD, NEW)
  end

  def down
    change_column_default :whatsapp_groups, :signature, column_default_for(:whatsapp_groups, :signature).gsub(NEW, OLD)
    replace_in_signatures(NEW, OLD)
  end

  private

  def column_default_for(table, column)
    connection.columns(table).find { |c| c.name == column.to_s }.default
  end

  def replace_in_signatures(from, to)
    execute "UPDATE whatsapp_groups SET signature = REPLACE(signature, #{connection.quote(from)}, #{connection.quote(to)}) WHERE signature LIKE #{connection.quote("%#{from}%")}"
  end
end
