include System::ComponentModel

module Kiddo
	module Data
		module NotifyChanged
			include INotifyPropertyChanged
			
			def add_PropertyChanged(handler)
				puts "handler #{handler} added"
				
				if not @notify_changed_handlers
					@notify_changed_handlers = []
				end
				
				@notify_changed_handlers << handler
			end
			
			def remove_PropertyChanged(handler)
				if not @notify_changed_handlers
					@notify_changed_handlers = []
				end
				
				@notify_changed_handlers.delete(handler)
			end
			
			def NotifyPropertyChanged(property_name)
				puts "property #{property_name} changed"
				
				if not @notify_changed_handlers
					@notify_changed_handlers = []
				end
				
				@notify_changed_handlers.each do |handler|
					puts "notifying #{handler}"
					handler.invoke self, PropertyChangedEventArgs.new(property_name)
				end
			end
		
			def NotifyChanged.included(mod)
				mod.class_eval do
					self.instance_methods.each do |name|
						if method_should_notify? name
							make_method_notify self, name
						end
					end
				end
				
				mod.instance_eval do
					def method_added(name)
						if not @method_added_disabled
							if method_should_notify? name
								@method_added_disabled = true
								make_method_notify self, name
								@method_added_disabled = false
							end 
						end
					end
				end	
			end
		end
	end
end

def method_should_notify?(name)
	name.to_s =~ /^\w+[a-zA-Z0-9-]*=$/ && (
		not name.to_s =~ /^__original/
	)
end

def make_method_notify(mod, name)
	new_name = "__original_#{name}".to_sym
	old_name = name.to_sym
	mod.send :alias_method, new_name, old_name
	mod.send :define_method, old_name do |value|
		self.send "__original_#{name}".to_sym, value
		self.send :NotifyPropertyChanged, old_name.to_s.chomp("=")
	end
end