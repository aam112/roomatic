defmodule RoommaticAam112.Apartments.Resident do
  use Ecto.Schema
  import Ecto.Changeset
  schema "users" do
    field :email, :string
    belongs_to :residence, RoommaticAam112.Apartments.Apartment,
  foreign_key: :apartment_id, on_replace: :update
  end
  def occupy_changeset(resident, apartment) do
    resident
    |> change(residence: apartment)
    end
    def vacate_changeset(resident) do
    resident
    |> change(residence: nil)
    end
end
