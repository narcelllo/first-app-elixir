defmodule FizzBuzzTest do
  use ExUnit.Case

  describe "build/1" do
    test "When a valid file is provided, return the converted list. - Quando o arquivo carregado é válido, retorna uma lista convertida." do
      expected_response =
        {:ok,
         [
           1,
           2,
           :Fizz,
           4,
           :Buzz,
           :Fizz,
           7,
           8,
           :Fizz,
           :Buzz,
           11,
           :Fizz,
           13,
           14,
           :FizzBuzz,
           16,
           17,
           :Fizz,
           19,
           :Buzz
         ]}

      assert FizzBuzz.build("numbers.txt") == expected_response
    end

    test "When an invalid file is provided, return an error. - Quando o arquivo carregado é invalido, retorna um erro" do
      expected_response = {:error, "Error reading file: enoent"}
      assert FizzBuzz.build("numbers.csv") == expected_response
    end
  end
end
