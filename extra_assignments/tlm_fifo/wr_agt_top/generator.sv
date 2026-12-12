class generator extends uvm_component;

	`uvm_component_utils(generator)

	uvm_blocking_put_port #(write_xtn) pp;


	function new(string name,uvm_component parent=null);
		super.new(name,parent);
		pp=new("pp",this);
	endfunction

	
	virtual task run_phase(uvm_phase phase);
		
		write_xtn wr_h;

		for(int i=0;i<10;i++) 
			begin
				wr_h=new("wr_h");
				assert(wr_h.randomize());
				pp.put(wr_h);
			end
	
	endtask

endclass


class generator2 extends generator;

	`uvm_component_utils(generator2)

//	uvm_blocking_put_port #(write_xtn) pp2;


	function new(string name,uvm_component parent=null);
		super.new(name,parent);
	//	pp2=new("pp2",this);
	endfunction

	
	virtual task run_phase(uvm_phase phase);
	
		
		write_xtn wr_h;

		for(int i=0;i<20;i++) 
			begin
				wr_h=new("wr_h");
				assert(wr_h.randomize());
				pp.put(wr_h);
			end
	
	endtask

endclass

/*
class generator2 extends generator;

	
	`uvm_component_utils(generator2)
		
	uvm_blocking_get_imp #(write_xtn,generator2) ge_i;
	write_xtn xtn2;

	function new(string name,uvm_component parent=null);
		super.new(name,parent);
		ge_i=new("ge_i",this);
	endfunction

	virtual task get(write_xtn xtn);
		xtn=new;	
		if(xtn.xtn_type==BAD_XTN)
		begin
			xtn2=new("xtn2");
			xtn2.copy(xtn);
			xtn2.print();
		end
	
	endtask


endclass

		
*/
			
