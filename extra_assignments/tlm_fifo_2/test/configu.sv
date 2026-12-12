class configur extends uvm_object;

	`uvm_object_utils(configur)


	function new(string name ="configur");
		super.new(name);
	
	endfunction


	uvm_active_passive_enum is_active;

		
	int no_of_write_agent=2;

	int no_of_read_agent=2;

	int no_of_trans=10;


endclass

	
class configur11 extends uvm_object;

	`uvm_object_utils(configur)


	function new(string name ="configur11");
		super.new(name);
	
	endfunction


	uvm_active_passive_enum is_active;

		
	int no_of_write_agent=2;

	int no_of_read_agent=2;

	int no_of_trans=10;


endclass
	
