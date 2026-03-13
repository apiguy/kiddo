dir = File.dirname(__FILE__)
$LOAD_PATH.unshift dir unless $LOAD_PATH.include?(dir)

require 'kiddo/core'
require 'kiddo/data'
include Kiddo::Core
include Kiddo::Visual

module Kiddo
	
	DEFAULT_MARGIN = 10
	DEFAULT_WINDOW_WIDTH = 400
	DEFAULT_WINDOW_HEIGHT = 400

	def self.start(options={})
		app = Core::App.instance
		app.configure(options)
		
		yield
		
		app.run
	end
	
	def draw(item, content=nil, options={}, *args, &block)
		
		if (content.is_a? Hash) && (options == {}) 
			options = content
			content = nil
		end
		
		app = Core::App.instance
		app.dispatcher.dispatch "draw", item, content, options, *args, &block
	end
	
	def screen(options={})
		if not options[:named]
			raise "You must name your screen, or you won't be able to use it. (Try :named => \"screen_name\")"
		end
		
		app = Core::App.instance
		screen = Screen.new
		
		app.add_screen screen, options[:named]
		
		original_container = app.active_container
		app.active_container = screen
		
		yield
		
		app.active_container = original_container
	end
	
	def after(hash, &block)
		hash[:instance].send hash[:method] do |sender, args|
			block.call
		end
	end
	
	def bind(object, options={})
		object.bind_to options[:to]	
	end
	
	def hydrate(object, hash={})
		hash.each do |key, val|
			key = key.to_s
			if object.respond_to? key + '='
				object.send key + '=', val
			end
		end
	end
end

include Kiddo