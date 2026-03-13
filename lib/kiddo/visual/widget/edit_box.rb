
module Kiddo::Visual
	class EditBox < System::Windows::Controls::TextBox
		def initialize(content=nil)
			self.text = content if content
				
			self.text_wrapping = TextWrapping.wrap
			self.accepts_return = true
		end
	end
end