# Ruby Cookbook

A comprehensive collection of Ruby code examples and recipes for common programming tasks.

## Contents

### Basics
- [Strings](basics/strings.rb) - String manipulation, formatting, and operations
- [Arrays](basics/arrays.rb) - Array operations, iteration, and transformations
- [Hashes](basics/hashes.rb) - Hash manipulation and common patterns
- [Numbers](basics/numbers.rb) - Numeric operations and conversions
- [Control Flow](basics/control_flow.rb) - Conditionals, loops, and flow control

### Object-Oriented Programming
- [Classes and Objects](oop/classes.rb) - Class definition, initialization, and instance methods
- [Inheritance](oop/inheritance.rb) - Class inheritance and super
- [Modules and Mixins](oop/modules.rb) - Module usage and mixing in functionality
- [Class Methods](oop/class_methods.rb) - Class-level methods and variables

### File and I/O
- [Reading Files](file_io/reading_files.rb) - Various ways to read files
- [Writing Files](file_io/writing_files.rb) - Writing and appending to files
- [CSV Operations](file_io/csv_operations.rb) - Reading and writing CSV files
- [JSON Operations](file_io/json_operations.rb) - Parsing and generating JSON

### Functional Programming
- [Blocks and Procs](functional/blocks_procs.rb) - Working with blocks and Proc objects
- [Lambdas](functional/lambdas.rb) - Lambda functions and closures
- [Enumerables](functional/enumerables.rb) - map, select, reduce, and more

### Metaprogramming
- [Dynamic Methods](metaprogramming/dynamic_methods.rb) - define_method and method_missing
- [Class Macros](metaprogramming/class_macros.rb) - Creating DSL-like class methods
- [Reflection](metaprogramming/reflection.rb) - Inspecting objects and classes

### Testing
- [RSpec Examples](testing/rspec_examples.rb) - Unit testing with RSpec
- [Minitest Examples](testing/minitest_examples.rb) - Testing with Minitest

### Web and APIs
- [HTTP Requests](web/http_requests.rb) - Making HTTP requests
- [Web Scraping](web/web_scraping.rb) - Scraping websites with Nokogiri
- [JSON APIs](web/json_apis.rb) - Working with REST APIs

### Database
- [SQLite](database/sqlite_examples.rb) - SQLite database operations
- [ActiveRecord Basics](database/activerecord_basics.rb) - ORM with ActiveRecord

### Common Patterns
- [Error Handling](patterns/error_handling.rb) - Exception handling patterns
- [Design Patterns](patterns/design_patterns.rb) - Common design patterns in Ruby
- [Regular Expressions](patterns/regex.rb) - Regex patterns and matching

### ActiveSupport Examples
- [Core Extensions](activesupport/core_extensions.rb) - String, Array, Hash, and Object extensions
- [Time & Date Extensions](activesupport/time_extensions.rb) - Temporal manipulation and time zones
- [Concern Examples](activesupport/concern_examples.rb) - Modular design with ActiveSupport::Concern
- [Caching & Memoization](activesupport/caching_examples.rb) - Performance optimization patterns
- [Serialization](activesupport/serialization_examples.rb) - JSON, XML, and custom data formats
- [Inflector & String Manipulation](activesupport/inflector_examples.rb) - Text processing and inflection
- [Notifications & Instrumentation](activesupport/notifications_examples.rb) - Event-driven architecture
- [Advanced Patterns](activesupport/advanced_patterns.rb) - Elegant patterns combining multiple features

## Usage

Each file is a standalone Ruby script with examples. Run any file directly:

```bash
ruby basics/strings.rb
ruby oop/classes.rb
ruby activesupport/core_extensions.rb
```

### ActiveSupport Examples

The ActiveSupport examples demonstrate elegant Ruby patterns following the Rails doctrine:

- **Optimize for programmer happiness** - Code that's a joy to read and write
- **Exalt beautiful code** - Patterns that showcase Ruby's expressiveness
- **Convention over configuration** - Sensible defaults that work out of the box
- **The menu is omakase** - Curated, opinionated choices that work well together

Each example includes:
- Comprehensive demonstrations of ActiveSupport features
- Real-world patterns and use cases
- Elegant code that follows Rails conventions
- Performance considerations and best practices
- Error handling and edge cases

## Installation

Clone this repository:

```bash
git clone https://github.com/barisozmen/ruby-cookbook.git
cd ruby-cookbook
```

Install dependencies:

```bash
bundle install
```

## Requirements

- Ruby 3.0 or higher
- Bundler

## Contributing

Feel free to add more examples and recipes!

## License

MIT
