class agent extends uvm_agent;


	`uvm_component_utils(agent)

	driver drv;
	generator gen;
	
	function new(string name,uvm_component parent=null);
			super.new(name,parent);
				
	endfunction
	
	virtual function void build_phase(uvm_phase phase);
			super.build_phase(phase);
		gen=generator::type_id::create("gen",this);
		drv=driver::type_id::create("drv",this);

	endfunction

	virtual function void connect_phase(uvm_phase phase);

		super.connect_phase(phase);
		`uvm_info("AGENT:","Starting Connect phase",UVM_LOW)
		
		gen.pp.connect(drv.pp_i);
		
	endfunction

	virtual task run_phase(uvm_phase phase);

		`uvm_info("AGENT:","Starting Run phase",UVM_LOW)
		
	endtask	
		
endclass






class agent2 extends agent;


	`uvm_component_utils(agent2)

	driver2 drv2;
	generator2 gen2;
	
	function new(string name,uvm_component parent=null);
			super.new(name,parent);
				
	endfunction
	
	virtual function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		gen2=agent2::type_id::create("gen2",this);
		drv2=agent2::type_id::create("drv2",this);
		factory.set_type_override_by_type(driver::get_type,driver2::get_type,1);
		factory.set_type_override_by_type(generator::get_type,generator2::get_type,1);


	endfunction

	virtual function void connect_phase(uvm_phase phase);

		super.connect_phase(phase);
		`uvm_info("AGENT2:","Starting Connect phase",UVM_LOW)
		
		gen2.pp2.connect(drv2.pp_i2);
		
	endfunction

	virtual task run_phase(uvm_phase phase);

		super.run_phase(phase);
		`uvm_info("AGENT2:","Starting Run phase",UVM_LOW)
		
	endtask	
		
endclass


