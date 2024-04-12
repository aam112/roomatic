defmodule RoommaticAam112.Apartments.Apartment do
  use Ecto.Schema
  import Ecto.Changeset

  schema "apartments" do
    field :street_address, :string
    field :bedrooms, :integer
    field :rent, :decimal
    field :notes, :string
    belongs_to :city, RoommaticAam112.Geography.City
    has_many :residents, RoommaticAam112.Apartments.Resident
    timestamps(type: :utc_datetime)
  end

  @spec changeset(
          {map(), map()}
          | %{
              :__struct__ => atom() | %{:__changeset__ => map(), optional(any()) => any()},
              optional(atom()) => any()
            },
          :invalid | %{optional(:__struct__) => none(), optional(atom() | binary()) => any()}
        ) :: Ecto.Changeset.t()
  @doc false
  def changeset(apartment, attrs) do
    apartment
    |> cast(attrs, [:street_address, :bedrooms, :rent, :notes, :city_id])
    |> validate_required([:street_address, :bedrooms, :rent, :city_id])
  end

      def resident?(apartment, resident) do
      resident.apartment_id == apartment.id
    end
    

end
