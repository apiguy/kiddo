
module Kiddo
	module Core
		class Dispatcher
		
			def initialize(app, *handlers)
				@app = app
				@handlers = {}
				handlers.each do |h|
					add_handler h
				end
			end
			
			def add_handler(handler)
				if @handlers[handler.handled_message]
					@handlers[handler.handled_message] << handler
				else
				   	@handlers[handler.handled_message] = [handler]
				end
			end
			
			def dispatch(message, *args, &block)
				@handlers[message].each do |h|
					h.handle @app, *args, &block
				end
			end
			
		end
	end
end