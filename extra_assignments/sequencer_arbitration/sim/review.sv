module top;
`include "uvm_macros.svh"	
import uvm_pkg::*;

initial
	run_test("test");

endmodule




import uvm_pkg::*;

class trans extends uvm_sequence_item;
	

	rand int data;
	rand bit[11:0] wr_address;
	rand bit[11:0] rd_address;
	
	`uvm_object_utils_begin(trans)
		`uvm_field_int(data,UVM_ALL_ON)
		`uvm_field_int(wr_address,UVM_ALL_ON)
		`uvm_field_int(rd_address,UVM_ALL_ON)
	`uvm_object_utils_end

	
	function new(string name="trans");
		super.new(name);

	endfunction

	constraint tag{ data inside {[1:10]};
			wr_address!=rd_address;
			}
	
endclass


class wr_configu extends uvm_object;

	`uvm_object_utils(wr_configu)
		
	function new(string name="wr_configu");
		super.new(name);
	
	endfunction

	uvm_active_passive_enum is_active;
	
	
endclass


class rd_configu extends uvm_object;

	`uvm_object_utils(rd_configu)
		
	function new(string name="rd_configu");
		super.new(name);
	
	endfunction

	uvm_active_passive_enum is_active;

endclass


class env_configu extends uvm_object;

	`uvm_object_utils(env_configu)
		
	function new(string name="env_configu");
		super.new(name);
	
	endfunction
	
	wr_configu wr_cfg[];
	rd_configu rd_cfg[];


	uvm_active_passive_enum is_active;

	int no_of_rd_agents=2;
	
	int no_of_wr_agents=2;
	
	int no_of_trans=2;
endclass


class wr_seq extends uvm_sequence #(trans);
	`uvm_object_utils(wr_seq);
	
	function new(string name="wr_seq");
		super.new(name);
	
	endfunction
	
	env_configu seq_cfg;
		
	task body();

	if(!uvm_config_db #(env_configu)::get(null,get_full_name(),"env_configu",seq_cfg))
			`uvm_fatal(get_full_name,"Cannot get for sequence")

		repeat(seq_cfg.no_of_trans)
		begin
			req=trans::type_id::create("req");
			start_item(req);
			assert(req.randomize());
			finish_item(req);
		end
	endtask


endclass


class driver extends uvm_driver #(trans);

	`uvm_component_utils(driver)
	
	function new(string name="driver",uvm_component parent);
		super.new(name,parent);
	
	endfunction
	
	task run_phase(uvm_phase phase);
		super.run_phase(phase);
		
		forever
			begin
				seq_item_port.get_next_item(req);
				req.print();
				seq_item_port.item_done();
			end
	endtask

endclass

class sequencer extends uvm_sequencer #(trans);

	`uvm_component_utils(sequencer)
	
	function new(string name="sequencer",uvm_component parent);
		super.new(name,parent);
	
	endfunction

endclass


class wr_agent extends uvm_agent;
	
	`uvm_component_utils(wr_agent)
	
	function new(string name="wr_agent",uvm_component parent);
		super.new(name,parent);
	
	endfunction

	driver drvh;
	sequencer seqrh;

	wr_configu wr_cfg_ag;

	function void build_phase(uvm_phase phase);
		super.build_phase(phase);



	if(!uvm_config_db #(wr_configu)::get(this,"","wr_configu",wr_cfg_ag))
		`uvm_fatal(get_full_name,"CANNOT GET RD_AGENT")
	
	$display("wr is_active=",wr_cfg_ag.is_active);


	if(wr_cfg_ag.is_active==UVM_ACTIVE)
	begin
		drvh=driver::type_id::create("drvh",this);
		seqrh=sequencer::type_id::create("seqrh",this);
	end
	
	endfunction

	function void connect_phase(uvm_phase phase);
		super.connect_phase(phase);
	if(wr_cfg_ag.is_active)	
		drvh.seq_item_port.connect(seqrh.seq_item_export);

	endfunction


endclass

class rd_agent extends uvm_agent;
	
	`uvm_component_utils(rd_agent)
	
	function new(string name="rd_agent",uvm_component parent);
		super.new(name,parent);
	
	endfunction

	driver drvh;
	sequencer seqrh;

	rd_configu rd_cfg_ag;

	function void build_phase(uvm_phase phase);
		super.build_phase(phase);

	if(!uvm_config_db #(rd_configu)::get(this,"","rd_configu",rd_cfg_ag))
		`uvm_fatal(get_full_name,"CANNOT GET RD_AGENT")

	$display("rd is_active=",rd_cfg_ag.is_active);

	
	if(rd_cfg_ag.is_active)
	begin
		drvh=driver::type_id::create("drvh",this);
		seqrh=sequencer::type_id::create("seqrh",this);
	end	
	
	endfunction

	function void connect_phase(uvm_phase phase);
		super.connect_phase(phase);
		if(rd_cfg_ag.is_active)
			drvh.seq_item_port.connect(seqrh.seq_item_export);

	endfunction



endclass



class env extends uvm_env;
	
	`uvm_component_utils(env)
	
	function new(string name="env",uvm_component parent);
		super.new(name,parent);
	
	endfunction

	wr_agent wr_agt[];
	rd_agent rd_agt[];


	env_configu env_cfg_e;

	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
	
	if(!uvm_config_db #(env_configu)::get(this,"","env_configu",env_cfg_e))
			`uvm_fatal(get_full_name,"Cannot get env_config")


	if(!uvm_config_db #(env_configu)::get(this,"","env_configu",env_cfg_e))
			`uvm_fatal(get_full_name,"Cannot get env_config")

	
		wr_agt=new[env_cfg_e.no_of_wr_agents];

		rd_agt=new[env_cfg_e.no_of_rd_agents];

		foreach(wr_agt[i])
		begin
			wr_agt[i]=wr_agent::type_id::create($sformatf("wr_agt[%0d]",i),this);
		
		end
		foreach(rd_agt[i])
		begin
			rd_agt[i]=rd_agent::type_id::create($sformatf("rd_agt[%0d]",i),this);
		end
	endfunction

endclass


class test extends uvm_test;

	`uvm_component_utils(test)
		
	function new(string name="test",uvm_component parent);
		super.new(name,parent);
	
	endfunction

	env envh;
	env_configu env_cfg;

	wr_configu wr_cfg[];
	rd_configu rd_cfg[];
	
	wr_seq wr_seq_h;
	driver drvh;

	sequencer seqrh;

	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		
		envh=env::type_id::create("envh",this);
		wr_seq_h=wr_seq::type_id::create("wr_seq_h");
		
		env_cfg=env_configu::type_id::create("env_cfg",this);
		uvm_config_db #(env_configu)::set(this,"*","env_configu",env_cfg);

				
		wr_cfg=new[env_cfg.no_of_wr_agents];
		rd_cfg=new[env_cfg.no_of_rd_agents];

		foreach(wr_cfg[i])
		begin
			if(i==0)
			begin
                      //  $display("*************  i =%0d",i);
			wr_cfg[i]=wr_configu::type_id::create($sformatf("wr_cfg[%0d]",i));	
		//	wr_cfg[i].is_active=UVM_PASSIVE;
			uvm_config_db#(wr_configu)::set(this,"*.wr_agt[0].*","wr_configu",wr_cfg[i]);
			
			env_cfg.wr_cfg=this.wr_cfg;
			end
			else
			begin
			wr_cfg[i]=wr_configu::type_id::create($sformatf("wr_cfg[%0d]",i));	
			wr_cfg[i].is_active=UVM_ACTIVE;
			uvm_config_db #(wr_configu)::set(this,"*","wr_configu",wr_cfg[i]);
			
			env_cfg.wr_cfg=this.wr_cfg;
			end
	
		end
		
		foreach(rd_cfg[i])
		begin
			rd_cfg[i]=rd_configu::type_id::create($sformatf("rd_cfg[%0d]",i));	
			rd_cfg[i].is_active=UVM_ACTIVE;
			uvm_config_db #(rd_configu)::set(this,"*","rd_configu",rd_cfg[i]);
			
			env_cfg.rd_cfg=this.rd_cfg;
		end


	endfunction

	function void end_of_elaboration_phase(uvm_phase phase);
		super.end_of_elaboration_phase(phase);
		
	uvm_top.print_topology();

	factory.print();
	endfunction
	

	task run_phase(uvm_phase phase);
		super.run_phase(phase);
		
		phase.raise_objection(this);
		
		foreach(envh.wr_agt[i])
			wr_seq_h.start(envh.wr_agt[i].seqrh);
		
		foreach(envh.rd_agt[i])
			wr_seq_h.start(envh.rd_agt[i].seqrh);

		phase.drop_objection(this);
	endtask


	
endclass


