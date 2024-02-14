class RenameStreetAdressToStreetAddressInApartments < ActiveRecord::Migration[7.1]
  def change
    rename_column :apartments, :street_adress, :street_address
  end
end
