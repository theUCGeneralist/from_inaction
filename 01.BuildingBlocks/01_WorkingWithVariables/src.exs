# Erlang is a development platform for building scalable and reliable systems that constantly provide service with little or no downtime.

# Despite being originally built for telecom systems, Erlang is in no way specialised for this domain. It doesn't contain explicit support for programming telephones, switches, or other telecom devices. Instead, Erlang is a general-purpose development platform that provides special support for technical, nonfunctional challenges, such as concurrency, scalability, fault tolerance, distribution, and high availability.

# The system must be responsive, regardless of the number of connected clients. The effects of unexpected errors must be minimal, instead of affecting the entire system. It's acceptable if an occasional request fails due to a bug, but it's a major problem if the entire system becomes completely unavailable. Ideally, the system should never crash or be taken down, not even during a software upgrade. It should always be up and running, providing service to its clients.

# Elixir targets the Erlang runtime. The result of compiling the Elixir source code is BEAM-compliant bytecode files that can run in a BEAM instance and can normally cooperate with pure Erlang code–you can use Erlang libraries from Elixir, and vice versa. There's nothing you can do in Erlang that can't be done in Elixir, and usually, the Elixir code is as performant as its Erlang counterpart.

# A macro is Elixir code that runs at compile time.

# Due to its macro support and smart compiler architecture, most of Elixir is written in Elixir. Language constructs like if and unless are implemented via Elixir macros. Only the smallest possible core is done in Erlang–everything else is then built on top of it in Elixir!

# Everything in Elixir is an expression that has a return value. This includes not only function calls but also constructs like if and case.

# In Elixir terms, assignment is called binding. When you initialise a variable with a value, the variable is bound to that value.

# Variables can be rebound to a different value.
# Rebinding doesn't mutate the existing memory location. It reserves new memory and reassigns the symbolic name to the new location.

# You should always keep in mind that data is immutable. Once a memory location is occupied with data, it can't be modified until it's released. But variables can be rebound, which makes them point to a different memory location. Thus, variables are mutable, but the data they point to is immutable.

monthly_salary = 10000
monthly_salary |> dbg()

(monthly_salary * 12) |> dbg()

monthly_salary = 13000
monthly_salary |> dbg()

(monthly_salary * 12) |> dbg()
