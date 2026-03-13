
module Kiddo
	module Visual
		class DrawHandler
			
			@@layouts = {
				:flow  => lambda { FlowLayout.new },
				:stack => lambda { StackLayout.new }
			}
			
			@@widgets = {
				:button 	=> lambda { |c, *a| Button.new c },
				:text 		=> lambda { |c, *a| Text.create c },
				:image		=> lambda { |c, *a| Image.new c },
				:edit_line  => lambda { |c, *a| EditLine.new c },
				:edit_box 	=> lambda { |c, *a| EditBox.new c },
				:list_box	=> lambda { |c, *a| ListBox.new c }
			}
		
			def handled_message
				"draw"
			end
			
			def handle(app, drawable, *args, &block)
				if @@layouts.has_key? drawable
					draw_layout app, drawable, *args, &block
				elsif @@widgets.has_key? drawable
					draw_widget app, drawable, *args
				elsif app.locate drawable.to_s
					app.change_active_screen drawable.to_s
				else
					raise "Can't draw a #{drawable}"
				end
			end
			
			def draw_layout(app, drawable, content, options={}, *args)
				original_container = app.active_container
				original_margin = app.default_margin
			
				layout = @@layouts[drawable].call
				layout.margin = app.default_margin
				
				app.add_widget layout, options[:named]
				app.active_container = layout
				app.default_margin = layout.margin_modifier
				
				yield
				
				app.default_margin = original_margin
				app.active_container = original_container
			end
			
			def draw_widget(app, drawable, content, options={})
				widget = @@widgets[drawable].call content
				widget.margin = app.default_margin
				hydrate widget, options
				app.add_widget widget, options[:named]
			end
		end
	end
end