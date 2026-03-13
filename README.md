# Kiddo

A Shoes-inspired, WPF/Silverlight GUI DSL for Ruby.

> Originally published May 27, 2010 on [ihaveaframework.com](https://web.archive.org/web/20100701164640/http://www.ihaveaframework.com/2010/05/introducing-kiddo-a-ruby-dsl-for-building-simple-wpf-and-silverlight-applications/) by Freedom Dumlao.
> Source code was originally hosted on [Bitbucket](https://bitbucket.org/fdumlao/kiddo/src) (now defunct).

---

## Introducing Kiddo: A Ruby DSL for building simple WPF and Silverlight applications

As a long time Ruby lover and deep rooted .NET supporter, I was probably more psyched than anyone I knew when IronRuby 1.0 was finally released. I immediately grabbed and started building some apps with it to see where the boundaries were going to lie between IronRuby and ruby.exe, and so far I've been pleasantly surprised by how many things just work as I'd expect.

I then started to try out some of my favorite libs that I was sure would not work with IronRuby, and I wasn't surprised at all when [_why's amazing Shoes library](http://wiki.github.com/shoes/shoes/okay-well-shoes) didn't work. Being somewhat familiar with Shoes (it's a great DSL for building simple UIs in Ruby) I felt it wouldn't be that difficult to port it over and as it turned out, [someone else had already started the work](http://iqueryable.com/2008/05/20/CreatingCrossPlatformGUIsWithIronRuby.aspx).

As cool as this was, I was never quite satisfied with good 'ol shoes. While it was quite complete, it lacked simple extensibility points, and although easy, it wasn't quite "kid friendly". At the same time on the .NET side of the fence, IronRuby could easily compile XAML to create WPF and Silverlight UIs, but trying to do it declaratively in plain Ruby was no fun at all. And so, the Shoes-inspired, WPF/Silverlight GUI DSL was born.

## Quick Example

Let's start with a quick code example first. We'll build a useful app that we can use to quickly reverse strings whenever we need it.

```ruby
require "kiddo"

Kiddo.start do

  draw :stack do
    draw :text, "Text to reverse:", :font_size => 18
    draw :edit_box, :named => "input"
    draw :text, "Your string will show up here.", :named => "result"
    draw :button, "Reverse It!", :named => "fun_button"
  end

  after :fun_button.is_clicked do
    :result.text = :input.text.reverse
  end

end
```

If you run this, you'll get something like this on your screen:

![Kiddo reverse string app](docs/images/kiddo-before.png)

And if you give it a try...

![Kiddo reverse string result](docs/images/kiddo-after.png)

### So what happened there?

The Kiddo program we created there did 2 things (actually, it did a whole bunch of things, but we only care about two of them). First, it "drew" a user interface that we defined. As you'll read on you'll see that `draw` is one of the core methods of Kiddo. Once it was done drawing, we told it that `after` our button "fun_button" is clicked, we'd like it to reverse the contents of "input" and put the result in "result". It used the names that we defined when we were drawing our widgets (remember when we said `:named => "fun_button"`?) to create references to the widgets for later use. `after` is another core method of Kiddo.

## Guiding Principles of Kiddo

Now, if you're like me, you're probably thinking: *"Why on EARTH do we need something like this? Framework X already exists and can do this harder/better/faster/stronger..."* Don't worry -- my feelings aren't hurt. I agree with you that there are TONS of libraries and frameworks out there for making GUIs like this. So why did I go ahead and do this anyway? Well first of all, it was fun. IronRuby is without question the most fun tool I've used for building .NET code, ever. More importantly though is this. Kiddo is based on some very opinionated ideals. Not ideals of how all software should work, but ideals about "kid friendly" coding, and what place it has in the universe of software creation. Instead of trying to convince you Richard Stallman style that my way of thinking is somehow superior, I'll just share some of the principles that have driven development thus far.

### 1. XML isn't much fun anymore.

So don't get me wrong here. I am 100% a HUGE fan of XAML and friends. Unfortunately, XML doesn't fire up the ol' creative juices quite like it used to. It also comes with some visual (and therefore mental) overhead that you don't necessarily need to think about for simple applications.

### 2. Building WPF and Silverlight apps programmatically stinks.

So all the things that I LOVE about XAML are the same things that make programmatic access to the API a pain. Dependency Properties, Behaviors, and Bindings were not designed with the programmatic API user in mind (and I'm not arguing that they should have been). Kiddo abstracts some of that and makes some assumptions about the rest so you don't have to think about it and can work with members the way you're used to.

### 3. Expressive APIs are learnable, usable, and fun. And that counts.

Seriously it does. I know when I start looking at existing software libraries to fill in gaps in an application I'm working on, I'll go for the more expressive and fun API over the more complete one any day. Why? Because I know I'll be able to learn it quickly, and add to it if needed. And I know that lil' guy is going to grow and become more feature rich as more people who enjoy having fun working with software contribute.

### 4. The core library should be one file.

Woah there. Before you start hurling balls of flaming insults let me explain my thinking here. Gems are great (and Kiddo will be gem-ified) but not always practical. If I'm an IT guy building a quick script, I don't want to have to make sure that my enterprise has the gem installed everywhere just for my script. And in the case of Silverlight you can't use gems at all! Kiddo should be usable by simply dropping the file in place and adding `require "kiddo"` to any ruby script that needs it. This means that the code isn't going to be as pretty as possible, but I believe that as a software developer it's my duty to bear the brunt of complexity so my users don't have to.

## Core Kiddo Methods

In the spirit of keeping things simple, Kiddo has only 5 core methods (right now) that you need to know to get started. You've already seen 2 of them, but I think a bit more detail is in order.

### draw

`draw` does exactly what it sounds like it does. It draws a widget in the Kiddo window based on the definition you provide. The basic syntax is:

```
draw <widget_type> [, widget data] [, widget properties]
```

So if I wanted to draw some text, I would do:

```ruby
draw :text, "Some text to draw", :font_size => 24
```

There are a lot of widgets that Kiddo supports in core already, like: `:text`, `:edit_line`, `:edit_box`, `:drop_down`, `:list_box`, `:button`, `:image`, and `:progressbar`. My plan is to make Kiddo easily extensible so that other/custom widgets could be made available as well.

Kiddo also supports 3 types of layouts -- `:flow`, `:stack`, and `:screen`. `:flow` is basically a WrapPanel that will keep drawing from left to right until it runs out of room (at which point it will wrap and continue drawing elements.) `:stack` will cause each widget to be placed horizontally relative to other widgets in the `:stack`. You can see this in action in the example above.

`:screen` is special, and can't be used with `draw` directly. `:screen` can be used with the `screen` method to create a complete window's worth of widgets that can be swapped in later to replace the contents of the Kiddo main window. Speaking of which...

### screen

`screen` allows you to pre-define a windowful of widgets without actually drawing it yet. The idea is that you could change the view your users see as needed.

For example consider the following app which displays a picture, then allows the user to see information about the picture by clicking a button:

```ruby
require "kiddo"

Kiddo.start do

  screen :named => "image_screen" do
    draw :stack do
      draw :image, "Penguins.jpg"
      draw :button, "See info", :named => "see_info"
    end
  end

  screen :named => "info_screen" do
    draw :stack do
      draw :text, "There are penguins in the picture."
      draw :button, "See image", :named => "see_image"
    end
  end

  draw :image_screen

  after :see_info.is_clicked do
    draw :info_screen
  end

  after :see_image.is_clicked do
    draw :image_screen
  end

end
```

### after and before

These 2 methods represent the key mechanism for defining event handlers. As of the original release, `before` isn't supported, but it was planned. Currently, only a few events are handled by `after`, but they cover the basics: `:is_clicked`, `:gets_focus`, `:loses_focus`, `:gets_mouse` (mouseover), `:loses_mouse` (mouseout). The syntax for using it is:

```
after :<named widget>.<event> <block>
```

For example:

```ruby
after :my_button.is_clicked do
  # this will be executed after my_button is clicked
end
```

### bind

Of all of the API that's been worked on to date -- `bind` is the most likely to see changes in the future. WPF and Silverlight support some very robust data binding and the goal is to work out some way to describe a complicated binding in a simple way. For now though basic collection/dictionary binding is available using:

```
bind <named widget>, :to => <collection|dictionary>
```

An example might be:

```ruby
bind :status_dropdown, :to => ["Active", "Inactive", "Asleep"]
```

## A More Complete Example

Here's the included to-do list app (`example/example-todo.rb`) that demonstrates screens, event handling, data binding, and navigation:

```ruby
require "../lib/kiddo"

Kiddo.start do

  todo_items = []
  completed_items = []

  draw :stack do
    draw :text, "To Do List", :named => "sam", :font_size => 24
    draw :list_box, :named => "todo_list", :height => 180
    draw :edit_line, "Enter new todos here", :named => "input"
    draw :flow do
      draw :button, "Add Entry", :named => "add_button"
      draw :button, "Complete Selected", :named => "complete_button"
    end
    draw :button, "View Completed", :named => "view_completed"
  end

  screen :named => "completed_screen" do
    draw :stack do
      draw :text, "Completed Items", :font_size => 18
      draw :list_box, :named => "complete_list", :height => 200
      draw :button, "Go Back", :named => "back_button"
    end
  end

  after :input.gets_focus do
    :input.text = nil
  end

  after :add_button.is_clicked do
    if :input.text != nil and :input.text != ""
      todo_items << :input.text
      bind :todo_list, :to => todo_items
      :input.text = nil
    end
  end

  after :complete_button.is_clicked do
    index = :todo_list.selected_index
    if index > -1
      item = todo_items[index]
      completed_items << item
      todo_items.delete item

      bind :todo_list, :to => todo_items
      bind :complete_list, :to => completed_items
    end
  end

  after :view_completed.is_clicked do
    draw :completed_screen
  end

  after :back_button.is_clicked do
    draw :app_default
  end

end
```

## Technical Details

- **Runtime:** [IronRuby](https://ironruby.net/) (Ruby on .NET/CLR)
- **UI Framework:** WPF (Windows Presentation Foundation)
- **Platform:** Windows
- **Ruby Compatibility:** Ruby 1.9 (via IronRuby 1.1.x)
- **Originally developed with:** SharpDevelop 3.2

## Project Structure

```
kiddo/
  lib/
    kiddo.rb                          # Main entry point and core DSL methods
    kiddo/
      core.rb                         # Core module loader
      core/
        app.rb                        # Singleton application manager
        dispatcher.rb                 # Command dispatching
        extension/
          object.rb                   # Object extensions for DSL
          symbol.rb                   # Symbol extensions (widget references)
      data.rb                         # Data module loader
      data/
        binding.rb                    # Data binding support
        mutable_string_value_converter.rb
        notify_changed.rb             # Change notification
      visual.rb                       # Visual module loader
      visual/
        draw_handler.rb               # Widget drawing logic
        animation/
          fade_animation.rb           # Fade transition support
          extension/
            framework_element.rb
        layout/
          flow_layout.rb              # Horizontal wrap layout
          screen.rb                   # Swappable screen containers
          stack_layout.rb             # Vertical stack layout
        trigger/
          event_mapper.rb             # Event name to WPF event mapping
        widget/
          button.rb                   # Button widget
          edit_box.rb                 # Multi-line text input
          edit_line.rb                # Single-line text input
          image.rb                    # Image display
          list_box.rb                 # List widget
          text.rb                     # Text label
  example/
    example-todo.rb                   # To-do list demo application
```

## Historical Context

Kiddo was created in May 2010, inspired by _why the lucky stiff's [Shoes](http://shoesrb.com/) library and powered by [IronRuby](https://ironruby.net/), Microsoft's Ruby implementation for .NET. It aimed to make building Windows desktop GUIs as fun and expressive as possible.

IronRuby was discontinued by Microsoft later in 2010, and the last release (1.1.3) was in March 2011. The original source code was hosted on Bitbucket, which has since removed all Mercurial repositories.
