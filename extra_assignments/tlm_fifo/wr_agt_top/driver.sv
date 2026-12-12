class driver extends uvm_driver;

`uvm_component_utils(driver)

uvm_blocking_put_imp #(write_xtn,driver) pp_i;

write_xtn xtn_h2;


function new(string name,uvm_component parent=null);

		super.new(name,parent);
		pp_i=new("pp_i",this);
endfunction


virtual task put(write_xtn xtn_h);
	
	if(xtn_h.xtn_type==GOOD_XTN)
	begin
		xtn_h2=new("xtn_h2");
		xtn_h2.copy(xtn_h);
		xtn_h2.print();	
	end
endtask


endclass



class driver2 extends driver;

`uvm_component_utils(driver2)

// uvm_blocking_put_imp #(write_xtn,driver2) pp_i2;

 write_xtn xtn_h3;


function new(string name,uvm_component parent=null);

		super.new(name,parent);
		//pp_i2=new("pp_i2",this);
endfunction


//virtual task put(write_xtn xtn_h);
virtual task put(write_xtn xtn_h);
	
	if(xtn_h.xtn_type==BAD_XTN)
	begin
		xtn_h3=new("xtn_h3");
		xtn_h3.copy(xtn_h);
		xtn_h3.print();	
	end
endtask


endclass



class driver2 extends driver;
	
	`uvm_component_utils(driver2)

uvm_blocking_get_port #(write_xtn) gp;

	function new(string name,uvm_component parent=null);
		super.new(name,parent);
			gp=new("gp",this);
	endfunction
	
write_xtn ha;
	virtual task run_phase(uvm_phase phase);
		super.run_phase(phase);

		for(int i=0;i<10;i++)
			
		begin
			ha=new("ha");
			assert(ha.randomize);
			gp.get(ha);
		end

	endtask

endclass		
	
