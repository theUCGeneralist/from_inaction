# A module is a collection of functions, somewhat like a namespace. Every Elixir function must be defined inside a module.

IO.puts("Hello world!")

# As you can see in the example, to call a function of a module you use the syntax ‹‹ Module-Name.function_name(args) ››.

# To define your own module, you use the ‹‹ defmodule ›› expression. Inside the module, you define functions using the ‹‹ def ›› expression.

defmodule Geometry do
  defmodule Rectangle do
    def area(a, b) do
      a * b
    end
  end

  def square_area(a) do
    Rectangle.area(a, a)
  end
end

Geometry.Rectangle.area(4, 3) |> IO.puts()
Geometry.Rectangle.area(9, 5) |> dbg()

# Note that there is nothing special about the dot ‹‹ . ›› character. It's just one of the allowed characters in a module name. The compiled version doesn't record any hierarchical relations between the modules. This is typically used to organise the modules in some meaningful hierarchy that is easier to navigate when reading the code.

# Additionally, this informal scoping can eliminate possible name clashes. For example, consider two libraries, one implementing a JSON encoder and another implementing an XML encoder. If both libraries defined the module called ‹‹ Encoder ››, you couldn't use them both in the same project. However, if the modules are called ‹‹ Json.Encoder ›› and ‹‹ Xml.Encoder ››, then the name clash is avoided. For this reason, it's customery to add some common prefix to all module names in a project. Usually, the application or library name is used for this purpose.

# A function must always be a part of a module.

# As with variables, function names can end with the ‹‹ ? ›› and ‹‹ ! ›› characters. The ‹‹ ? ›› character is often used to indicate a function that returns either ‹‹ true ›› or ‹‹ false ››. Placing the ‹‹ ! ›› character at the end of the name indicates a function that may raise a runtime error.

defmodule InAction.Program do
  def run do
    IO.puts("Hello from InAction.Program")
  end
end

InAction.Program.run()

# In Elixir, everything that has a return value is an ‹‹ expression ››. The return value of a function is the return value of its last expression. There's no explicit return in Elixir.

Geometry.square_area(16) |> dbg()

# Given that Elixir is a functional language, you'll often need to combine functions, passing the result of one function as the argument to the next one. Elixir comes with a built-in operator, ‹‹ |> ››, called the pipe operator, that does exactly this.

-5
|> abs()
|> Integer.to_string()
|> IO.puts()

# More generally, the pipe operator places the result of the previous call as the first argument of the next call.

# Arity describes the number of arguments a function receives. A function is uniquely identified by its containing module, name, and arity.

defmodule InAction.Calculator do
  def add(a, b \\ 1, c, d \\ 4) do
    a + b + c + d
  end
end

InAction.Calculator.add(1, 5) |> dbg()
InAction.Calculator.add(1, 5, 4) |> dbg()
InAction.Calculator.add(1, 5, 4, 7) |> dbg()

# Always keep in mind that default values generate multiple functions of the same name with different arities. The previous code generates three functions, ‹‹ InAction.Calculator.add/2 ››, ‹‹ InAction.Calculator.add/3 ››, and ‹‹ InAction.Calculator.add/4 ››.

# You can also use the ‹‹ defp ›› macro to make the function private. A private function can be used only inside the module it's defined in.

defmodule InAction.TestPrivate do
  defp sum(a, b) do
    a + b
  end

  def double(a) do
    sum(a, a)
  end
end

InAction.TestPrivate.double(5) |> dbg()

# If your module often calls functions from another module, you can import that other module into your own. Importing a module allows you to call its public functions without prefixing them with the module name.

defmodule InAction.TestImport do
  import IO

  def run do
    puts("Calling imported function.")
  end
end

InAction.TestImport.run() |> dbg()

# Aliases can be useful if a module has a long name. For example, if your application is heavily divided into a deeper module hierarchy, it can be cumbersome to reference modules via fully qualified names. Aliases can help with this.

defmodule InAction.TestAlias do
  alias Geometry.Rectangle

  def rectangle_area(a, b) do
    Rectangle.area(a, b)
  end
end

InAction.TestAlias.rectangle_area(7, 8) |> dbg()

# The purpose of module attributes is twofold: they can be used as compile-time constants, and you can register any attribute, which can then be queried at run time.

defmodule InAction.Circle do
  @moduledoc """
  Implements basic circle functions
  """
  @pi 3.14159

  @doc """
  Computes the area of a circle
  """
  @spec area(number) :: number
  def area(r) do
    @pi * r * r
  end

  @doc """
  Computes the circumference of a circle
  """
  @spec circumference(number) :: number
  def circumference(r) do
    2 * @pi * r
  end
end

InAction.Circle.area(1) |> dbg()
InAction.Circle.circumference(1) |> dbg()

# The important thing about the ‹‹ @pi ›› constant is that it exists only during the compilation of the module, when the references to it are inlined.
#
# Moreover, an attribute can be registered, which means it will be stored in the generated binary and can be accessed at run time. Elixir registers some module attributes by default. For example, the attributes ‹‹ @moduledoc ›› and ‹‹ @doc ›› can be used to provide documentation for modules and functions.

# Typespecs provide a way to compensate for the lack of a static type system. This can be useful in conjunction with the ‹‹ dialyzer ›› tool to perform static analysis of your programs. Furthermore, typespecs allow you to better document your functions.
