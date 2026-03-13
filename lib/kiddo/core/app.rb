require 'singleton'
require 'kiddo/visual'

module Kiddo
	module Core
		class App
			include Singleton
			
			def initialize
				@named_widgets = {}
				@active_container = Kiddo::Visual::Screen.new
				@screens = {
					"app_default" => @active_container
				}
				@window = System::Windows::Window.new
				@window.content = @active_container
			end
			
			def configure(options={})
				if options[:auto_size] == true
					@window.size_to_content = SizeToContent.width_and_height
				else
					@window.width  = options[:width] || DEFAULT_WINDOW_WIDTH
					@window.height = options[:height] || DEFAULT_WINDOW_HEIGHT
				end
			end
			
			def run
				@app = System::Windows::Application.new
				@app.run @window
			end
			
			def dispatcher
				@dispatcher ||= Dispatcher.new(self, Kiddo::Visual::DrawHandler.new)
			end
			
			def active_container
				@active_container
			end
			
			def active_container=(value)
				@active_container = value
			end
			
			def add_widget(widget, name=nil)
				@active_container.children.add widget
				@named_widgets[name] = widget if name
			end
			
			def add_screen(screen, name)
				@screens[name] = screen
			end
			
			def change_active_screen(name)
				if name == :default
					new_screen = @screens["app_default"]
				elsif @screens.has_key? name
					new_screen = @screens[name]
				else
					raise "Can't change to screen #{name} because I can't seem to find it."
				end
				
				@window.content.fade_out do
					@window.content = new_screen
					@window.content.fade_in
				end
			end
			
			def default_margin
				@default_margin ||= System::Windows::Thickness.new DEFAULT_MARGIN
			end
			
			def default_margin=(value)
				if value.is_a? System::Windows::Thickness
					@default_margin = value
				elsif value.is_a? Numeric
					@default_margin = System::Windows::Thickness.new value
				else
					raise "Could not set margin with value: #{value}"
				end
			end
			
			def locate(name)
				@named_widgets[name] || @screens[name]
			end
		end
	end
end