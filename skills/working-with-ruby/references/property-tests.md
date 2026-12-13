# Property-based tests with Rantly

A property test states something that must hold for every input, such as
"parsing what `to_s` wrote gives back the same directives", and checks it
against hundreds of generated inputs. It finds the cases nobody thought to
write as examples.

## Choose the library

CI must run the same cases every time, or a failure on one run vanishes
on the next, so choose a library by how it is seeded.

- [Rantly](https://github.com/rantly-rb/rantly) draws from Ruby's global
  random number generator, so `srand` before each property makes a run
  repeatable. This is the simplest to seed.
- `prop_check` shrinks failures to smaller examples, but creates its own
  `Random.new` for every check. Fixing its seed means wrapping each
  generator in one that ignores the generator it is given and draws from
  a seeded `Random` of your own. That works; check that the wrapper keeps
  shrinking useful.
- Check any newer library's release date and its seeding before choosing
  it.

## Set it up

Add `rantly` as a development dependency and copy
[../assets/property_helper.rb](../assets/property_helper.rb) to
`spec/support/property_helper.rb`. It seeds each example tagged
`:property` from `PROPERTY_SEED` and the example's own description, so
results do not depend on the order examples run in, and prints the seed
when one fails. Put properties in `spec/properties/`, requiring the
helper, and describe them with a string so mutant does not select them
(see [mutant.md](mutant.md)).

```bash
bundle exec rspec spec/properties                                         # as CI runs them
RANTLY_COUNT=1000 PROPERTY_SEED=$RANDOM bundle exec rspec spec/properties # more, new cases
```

## Write properties

`property_of { ... }` runs its block on a Rantly generator object with
`instance_eval`, so the example's helper methods and `let` values are not
visible inside it. Assign what the block needs to locals first; for a
reusable generator, make a helper method return a `proc` and run it inside
the block with `call(proc)`:

```ruby
def header_name
  proc { array(range(1, 3)) { sized(range(1, 6)) { string(:lower) } }.join("-") }
end

it "reads names in any case" do
  name = header_name
  property_of { [call(name), range(0, 1_000_000)] }.check do |n, seconds|
    expect(Parser.new("#{n.upcase}=#{seconds}")).to eq(n => seconds.to_s)
  end
end
```

Useful generators: `range`, `choose(*values)`, `boolean`, `array(n) { }`,
`dict(n) { [k, v] }`, `sized(n) { string(:lower) }`, and `string(:ascii)`
for arbitrary text.

Good properties for an HTTP client or parser:

- **Round trips**: build, serialise, parse, compare.
- **Never raises**: arbitrary text into a header parser.
- **Rules that hold across generated scenarios**: across chains of redirects
  through origins written in different ways (`HTTP://`, `:80`, trailing
  dots, IPv6, `user@`), credentials never reach a different origin.
- **Agreement with a reference**: a URL the client follows matches what
  `URI.join` resolves.

Choose generated values from lists of awkward cases (`&`, `=`, `%`, `/`,
spaces, non-ASCII, empty strings) as well as random ones: random strings
rarely hit the boundaries that matter.

## Check the properties

Break the code each property covers and confirm it fails, then restore it.
Run a few other seeds with `RANTLY_COUNT=1000` before merging. RuboCop's
`RSpec/DescribeClass`, `RSpec/ExampleLength` and `RSpec/MultipleExpectations`
do not suit generate-then-check examples; exclude `spec/properties` from
them in `.rubocop.yml`, with the reason as a comment.
