defmodule ApifyClient.Client.CodecTest do
  use ExUnit.Case, async: true

  alias ApifyClient.Client.Decoder
  alias ApifyClient.Client.Encoder
  alias ApifyClient.Schemas

  describe "Decoder" do
    test "decodes lists of structs and nested schemas" do
      json = %{
        "total" => 1,
        "items" => [
          %{"id" => "run-1", "status" => "READY", "startedAt" => "2026-01-02T03:04:05Z"}
        ]
      }

      assert %Schemas.ListOfRuns{total: 1, items: [%Schemas.RunListItem{} = item]} =
               Decoder.decode(json, {Schemas.ListOfRuns, :t})

      assert item.id == "run-1"
      assert item.started_at == ~U[2026-01-02 03:04:05Z]
    end

    test "keeps values that don't fit their type" do
      assert Decoder.decode("not a date", {:string, "date-time"}) == "not a date"
      assert Decoder.decode("text", {Schemas.Run, :t}) == "text"
      assert Decoder.decode(%{"a" => 1}, :map) == %{"a" => 1}
    end

    test "only unwraps declared envelopes" do
      assert {:ok, {Schemas.Run, :t}} = Decoder.envelope({Schemas.RunResponse, :t})
      assert :error = Decoder.envelope({Schemas.Run, :t})
      assert :error = Decoder.envelope(:map)

      assert Decoder.decode_response(%{"data" => 1}, :map) == %{"data" => 1}
    end
  end

  describe "Encoder" do
    test "converts structs to wire names, recursively, without nils" do
      body = %{
        "dataset" => %Schemas.UpdateDatasetRequest{general_access: "RESTRICTED", name: nil}
      }

      assert Encoder.to_wire(body) == %{"dataset" => %{"generalAccess" => "RESTRICTED"}}
    end

    test "keeps false fields" do
      body = %Schemas.UpdateActorRequest{is_public: false}
      assert Encoder.to_wire(body) == %{"isPublic" => false}
    end

    test "formats calendar types as ISO 8601" do
      assert Encoder.to_wire(%{at: ~U[2026-01-02 03:04:05Z]}) == %{at: "2026-01-02T03:04:05Z"}
      assert Encoder.query([{"date", ~D[2026-01-02]}]) == [{"date", "2026-01-02"}]
    end

    test "recognises JSON content types" do
      assert Encoder.json_content_type?("application/json; charset=utf-8")
      assert Encoder.json_content_type?("application/problem+json")
      refute Encoder.json_content_type?("application/jsonl")
      refute Encoder.json_content_type?("text/csv")
    end
  end
end
