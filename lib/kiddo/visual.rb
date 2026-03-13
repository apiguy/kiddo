require 'PresentationCore'
require 'PresentationFramework'
require 'kiddo/visual/draw_handler'
require 'kiddo/visual/animation/fade_animation'
require 'kiddo/visual/animation/extension/framework_element'

Dir[File.dirname(__FILE__) + './visual/layout/*.rb'].each do |file| 
  require 'kiddo/visual/layout/' + File.basename(file, File.extname(file))
end

Dir[File.dirname(__FILE__) + './visual/widget/*.rb'].each do |file| 
  require 'kiddo/visual/widget/' + File.basename(file, File.extname(file))
end

Dir[File.dirname(__FILE__) + './visual/trigger/*.rb'].each do |file| 
  require 'kiddo/visual/trigger/' + File.basename(file, File.extname(file))
end

include System::Windows::Controls
include System::Windows::Data
include System::Windows::Media::Imaging