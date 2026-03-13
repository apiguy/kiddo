
module Kiddo
	module Visual
		class StackLayout < System::Windows::Controls::StackPanel
			def margin_modifier
				System::Windows::Thickness.new 0, 0, 0, 10
			end
		end
	end
end