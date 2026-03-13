
module Kiddo::Visual
	class Text < System::Windows::Controls::TextBlock
		def self.create(content=nil)
			new_instance = Text.new
			new_instance.text = content
			new_instance
		end
		
		def print_text
			p text
		end
	end
end