class wr_agent extends uvm_agent;

	`uvm_component_utils(wr_agent)

	function new(string name="wr_agent",uvm_component parent);

		super.new(name,parent);

	endfunction

	configur cfg_wr_agent;
	
	wr_driver wr_drv_h;
	wr_sequencer wr_seqr_h;
//	wr_monitor wr_monh;

	virtual function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		`uvm_info("AGENT","Building AGENT component DRIVER MONITOR SEQUENCER",UVM_LOW)
		

		
		if(!uvm_config_db #(configur) ::get(this,"","configur",cfg_wr_agent))
			`uvm_fatal("WR_AGENT","cannot get configure")


		if(cfg_wr_agent.is_active==UVM_ACTIVE)
		begin
			wr_drv_h=wr_driver::type_id::create("wr_drv_h",this);
			wr_seqr_h=wr_sequencer::type_id::create("wr_seqr_h",this);
		end
		

	//	wr_drvh=wr_monitor::type_id::create("wr_monh",this);

	endfunction


	virtual function void connect_phase(uvm_phase phase);
		super.connect_phase(phase);
		`uvm_info("AGENT","Connecting agent components",UVM_LOW)

		wr_drv_h.seq_item_port.connect(wr_seqr_h.seq_item_export);
		
	endfunction

	
	virtual function void end_of_elaboration_phase(uvm_phase phase);
		super.end_of_elaboration_phase(phase);
		`uvm_info("AGENT","End of Elobartion of test components",UVM_LOW)
		
	
	endfunction

endclass:wr_agent
