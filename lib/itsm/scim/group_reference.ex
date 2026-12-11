defmodule Itsm.Scim.GroupReference do
  use Ecto.Schema
  import Ecto.Changeset

  @primary_key false
  schema "scim_group_references" do
    field :group_id, :binary_id, primary_key: true
    field :user_id, :binary_id, primary_key: true

    timestamps(type: :utc_datetime)
  end

  def changeset(struct, attrs) do
    struct
    |> cast(attrs, [:group_id, :user_id])
    |> validate_required([:group_id, :user_id])
  end
end
