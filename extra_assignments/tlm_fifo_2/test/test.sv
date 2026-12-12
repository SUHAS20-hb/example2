class test extends uvm_test;
		
	`uvm_component_utils(test)

	function new(string name="test",uvm_component parent);
		super.new(name,parent);
		
	endfunction

	env envh;

	wr_sequence wr_seq_h;
	
	configur cfg;
	
	virtual function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		`uvm_info("TEST","Building test component ENVIRONMENT",UVM_LOW)
		
		cfg=configur::type_id::create("cfg");
			
		uvm_config_db #(configur)::set(this,"*","configur",cfg);
		cfg.is_active=UVM_ACTIVE;

		envh=env::type_id::create("envh",this);
		wr_seq_h=wr_sequence::type_id::create("wr_seq_h");

	endfunction


	virtual function void connect_phase(uvm_phase phase);
		super.connect_phase(phase);
		`uvm_info("TEST","Connecting test components",UVM_LOW)
		
	endfunction

	
	virtual function void end_of_elaboration_phase(uvm_phase phase);
		super.end_of_elaboration_phase(phase);
		`uvm_info("TEST","End of Elobartion of test components",UVM_LOW)
		uvm_top.print_topology();
		factory.print();
	
	endfunction

	virtual function void start_of_simulation_phase(uvm_phase phase);
		super.start_of_simulation_phase(phase);
		`uvm_info("TEST","SOS of test components",UVM_LOW)
		
	endfunction


	virtual task run_phase(uvm_phase phase);
		super.run_phase(phase);
		phase.raise_objection(this);

			wr_seq_h.start(envh.wr_agh[0].wr_seqr_h);
			
		phase.drop_objection(this);

	endtask


	function void extract_phase(uvm_phase phase);
		super.extract_phase(phase);
		`uvm_info("TEST","Extarcting test components",UVM_LOW)
	
	endfunction


	function void check_phase(uvm_phase phase);
		super.check_phase(phase);
		`uvm_info("TEST","Checking test components",UVM_LOW)
	
	endfunction

	function void report_phase(uvm_phase phase);
		super.report_phase(phase);
		`uvm_info("TEST","Reporting test components",UVM_LOW)
	
	endfunction

	
	function void final_phase(uvm_phase phase);
		super.final_phase(phase);
		`uvm_info("TEST","Finalizing test components",UVM_LOW)
	
	endfunction


endclass:test
