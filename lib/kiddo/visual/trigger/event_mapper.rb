
module Kiddo::Visual
	class EventMapper
		@@event_map = {
			:is_clicked 	=> "click",
			:gets_focus 	=> "got_focus",
			:loses_focus	=> "lost_focus",
			:gets_mouse 	=> "mouse_enter",
			:loses_mouse 	=> "mouse_leave"
		}
		
		# Returns a method name given a friendly event name
		def self.method_from(event)
			@@event_map[event]
		end
		
		# Returns the event map
		def self.map
			@@event_map
		end
	end
end