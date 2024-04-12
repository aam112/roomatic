# Script for populating the database. You can run it as:
#
#     mix run priv/repo/seeds.exs
#
# Inside the script, you can read and write to any of your
# repositories directly:
#
#     RoommaticAam112.Repo.insert!(%RoommaticAam112.SomeSchema{})
#
# We recommend using the bang functions (`insert!`, `update!`
# and so on) as they will fail if something goes wrong.

alias RoommaticAam112.Repo
alias RoommaticAam112.Geography.City

RoommaticAam112.Repo.insert!(%City{name: "Seattle", country:
"USA"})

RoommaticAam112.Repo.insert!(%City{name: "Boston", country:
"USA"})

