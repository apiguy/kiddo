
class Object
	def hydrate_from_hash(hash)
		hash.each do |key, val|
			key = key.to_s
			if self.respond_to? key + '='
				self.send key + '=', val
			end
		end
	end
end