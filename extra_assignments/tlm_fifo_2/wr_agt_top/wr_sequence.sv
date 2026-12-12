class wr_sequence extends uvm_sequence #(trans);

	configur cfg_s;

	`uvm_object_utils(wr_sequence)
	
	function new(string name="wr_sequence");
		super.new(name);

	endfunction
	
	int no_of_trans;
		
	
	task body();
		
		if(!uvm_config_db #(configur)::get(null,"","configur",cfg_s))
			`uvm_fatal("SEQUENCE","cannot get the config")

		this.no_of_trans=cfg_s.no_of_trans;


		repeat(no_of_trans)
		begin
			req=trans::type_id::create("req");
			start_item(req);
			assert(req.randomize);
			finish_item(req);
		end
	
	endtask

endclass
