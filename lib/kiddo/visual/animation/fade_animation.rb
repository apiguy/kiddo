include System
include System::Windows
include System::Windows::Media::Animation

module Kiddo
	module Visual
		
		class FadeAnimation
			
			def fade(obj, direction, options={})
				
				@double_an = DoubleAnimation.new
				
				if direction == :out
					@double_an.from = 1.0
					@double_an.to = 0.0
				elsif direction == :in
					@double_an.from = 0.0
					@double_an.to = 1.0
				else
					raise "Invalid value for parameter 'direction': #{direction}. Valid values are :in and :out"
				end
				
				if options.has_key? :duration
					@double_an.duration = TimeSpan.from_milliseconds options[:duration]
				else
					@double_an.duration = TimeSpan.from_milliseconds 500
				end
				
				if block_given?
					@double_an.completed { yield }	
				end
				
				Storyboard.set_target(@double_an, obj)
				Storyboard.set_target_property @double_an, PropertyPath.new(Control.opacity_property)
				
				@storyboard = Storyboard.new
				@storyboard.children.add @double_an
			end
			
			def begin
				@storyboard.begin 
			end
		end
		
	end
end

