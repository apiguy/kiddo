require "../lib/kiddo"

Kiddo.start do
	
	todo_items = []
	completed_items = []

	draw :stack do
		draw :text, "To Do List", :named => "sam", :font_size => 24
		draw :list_box, :named => "todo_list", :height => 180
		draw :edit_line, "Enter new todos here", :named => "input"
		draw :flow do
			draw :button, "Add Entry", :named => "add_button"
			draw :button, "Complete Selected", :named => "complete_button"
		end
		draw :button, "View Completed", :named => "view_completed"
	end
	
	screen :named => "completed_screen" do
		draw :stack do
			draw :text, "Completed Items", :font_size => 18
			draw :list_box, :named => "complete_list", :height => 200
			draw :button, "Go Back", :named => "back_button"
		end
	end
		
	after :input.gets_focus do
		:input.text = nil
	end
	
	after :add_button.is_clicked do
		if :input.text != nil and :input.text != ""
			puts todo_items
			todo_items << :input.text
			bind :todo_list, :to => todo_items
			:input.text = nil
		end
	end

	after :complete_button.is_clicked do
		index = :todo_list.selected_index
		if index > -1
			item = todo_items[index]
			completed_items << item
			todo_items.delete item
			
			bind :todo_list, :to => todo_items
			bind :complete_list, :to => completed_items
		end
	end
		
	after :view_completed.is_clicked do
		draw :completed_screen
	end
	
	after :back_button.is_clicked do
		draw :app_default
	end

end