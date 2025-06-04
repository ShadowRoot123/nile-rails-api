class RenameAutherToAuthorInBooks < ActiveRecord::Migration[8.0]
  def change
    rename_column :books, :auther, :author
  end
end
