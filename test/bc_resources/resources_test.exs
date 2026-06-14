defmodule BcResources.ResourcesTest do
  use ExUnit.Case, async: true

  alias BcResources.Resources
  alias BcResources.Resources.Resource

  describe "categories/0" do
    test "returns the eight categories in order" do
      slugs = Enum.map(Resources.categories(), & &1.slug)

      assert slugs == [
               "understanding",
               "screening",
               "treatment",
               "support",
               "financial",
               "transportation",
               "appearance",
               "caregivers"
             ]
    end

    test "each category has slug, title, icon, and blurb" do
      for category <- Resources.categories() do
        assert is_binary(category.slug)
        assert is_binary(category.title)
        assert is_binary(category.icon)
        assert is_binary(category.blurb)
      end
    end
  end

  describe "get_category/1" do
    test "returns the screening category map" do
      assert %{slug: "screening", title: "Screening & Mammograms"} =
               Resources.get_category("screening")
    end

    test "returns nil for an unknown slug" do
      assert Resources.get_category("does-not-exist") == nil
    end
  end

  describe "list_by_category/0" do
    test "returns one tuple per category in category order" do
      result = Resources.list_by_category()

      assert length(result) == length(Resources.categories())

      assert Enum.map(result, fn {category, _resources} -> category.slug end) ==
               Enum.map(Resources.categories(), & &1.slug)
    end

    test "orders resources :local, then :regional, then :national within a category" do
      order = %{local: 0, regional: 1, national: 2}

      for {_category, resources} <- Resources.list_by_category() do
        ranks = Enum.map(resources, fn resource -> order[resource.scope] end)
        assert ranks == Enum.sort(ranks)
      end
    end

    test "every resource has required fields and a valid scope" do
      for {category, resources} <- Resources.list_by_category(),
          %Resource{} = resource <- resources do
        assert resource.category == category.slug
        assert is_binary(resource.name)
        assert is_binary(resource.description)
        assert resource.scope in [:local, :regional, :national]
      end
    end

    test "includes known local resources" do
      resources =
        Resources.list_by_category()
        |> Enum.flat_map(fn {_category, resources} -> resources end)

      assert Enum.any?(resources, fn resource -> resource.phone == "208-359-9848" end)

      assert Enum.any?(resources, fn resource ->
               resource.name == "Idaho Women's Health Check (Eastern Idaho Public Health)"
             end)
    end
  end
end
