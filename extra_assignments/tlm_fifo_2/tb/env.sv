class env extends uvm_env;

	`uvm_component_utils(env)
	
	function new(string name="env",uvm_component parent);
		super.new(name,parent);
	
	endfunction

	wr_agent wr_agh[];

	configur cfg_env;	
	
	int no_of_write_agent;
		
	virtual function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		`uvm_info("ENV","Building ENV component AGENT",UVM_LOW)

		if(!uvm_config_db #(configur) :: get(this,"","configur",cfg_env))
			`uvm_fatal("ENV","Cannot get the config db")

		this.no_of_write_agent=cfg_env.no_of_write_agent;


	cfg_env.is_active=UVM_ACTIVE;

	for(int i=0;i<no_of_write_agent;i++)
		wr_agh[i]= wr_agent::type_id::create($sformatf("wr_agh[%0d]",i),this);		
		
	endfunction


	virtual function void connect_phase(uvm_phase phase);
		super.connect_phase(phase);
		`uvm_info("ENV","Connecting env components",UVM_LOW)
	endfunction



endclass:env
