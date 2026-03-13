require 'PresentationCore'
require 'PresentationFramework'

include System::Windows
include Kiddo::Visual

class FrameworkElement
	
	def fade_out(&block)
		anim = FadeAnimation.new
		anim.fade self, :out, &block
		anim.begin
	end
	
	def fade_in(&block)
		anim = FadeAnimation.new
		anim.fade self, :in, &block
		anim.begin
	end
			
end