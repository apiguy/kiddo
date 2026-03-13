
module Kiddo::Visual
	class ListBox < System::Windows::Controls::ListBox
		def initialize(content=nil)
			if content
				@data_source = content
				self.items_source = @data_source
			end
		end
		
		def bind_to(data)
			if @data_source == data
				# TODO: Figure out a better way to refresh databinding.
				self.items_source = nil
				@data_source = data
				self.items_source = @data_source
			else
				@data_source = data
				self.items_source = @data_source
			end
		end
	end
end