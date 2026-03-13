
module Kiddo::Visual
	class Image < System::Windows::Controls::Image
		
		def initialize(content=nil)
			@bitmap_image = BitmapImage.new
			self.set_source content if content
		end
		
		def set_source(path)
			@bitmap_image.begin_init
			@bitmap_image.uri_source = Uri.new path, UriKind.relative
			@bitmap_image.end_init
			
			self.source = @bitmap_image
		end
		
	end
end