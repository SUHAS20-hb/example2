module top;

	import uvm_pkg::*;

	`include "uvm_macros.svh"

	initial
		run_test("test");
endmodule


import uvm_pkg::*;

class trans extends uvm_sequence_item;
	
`uvm_object_utils_begin(trans)
	`uvm_field_int(start,UVM_ALL_ON)
	`uvm_field_int(stop,UVM_ALL_ON)
	`uvm_field_int(delay,UVM_ALL_ON)
`uvm_object_utils_end


	function new(string name="trans");
		super.new(name);
	endfunction
	
	rand bit start,stop;
	rand int delay;

	constraint tag { delay inside {[23:58]};}

endclass



class component_a extends uvm_component;

	`uvm_component_utils(component_a)
	
	function new(string name="component_a",uvm_component parent);
		super.new(name,parent);
	
	endfunction

	uvm_blocking_get_imp #(trans,component_a) g_imp;

	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		
		`uvm_info("A","Building",UVM_LOW)
		g_imp=new("g_imp",this);
	
	endfunction


	task get(output trans t_h1);
		trans t_h; 
		t_h=trans::type_id::create("t_h");
		t_h.randomize();
		t_h1=t_h;
	endtask

endclass



class component_b extends component_a;

	`uvm_component_utils(component_b)

	function new(string name="component_b",uvm_component parent);
		super.new(name,parent);
	
	endfunction

	trans tra;

	uvm_blocking_get_export #(trans) g_export,g_export1;


	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		
		`uvm_info("B","Building",UVM_LOW)
		g_export=new("g_export",this);
		g_export1=new("g_export1",this);
	endfunction


endclass


class component_c extends component_a;

	`uvm_component_utils(component_c)
	
	function new(string name="component_c",uvm_component parent);
		super.new(name,parent);
	
	endfunction

	trans tra;

	uvm_blocking_get_port #(trans) g_port;


	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
	
		`uvm_info("C","Building",UVM_LOW)
		g_port=new("g_port",this);
	
	endfunction

	function void connect_phase(uvm_phase phase);
		super.connect_phase(phase);
		`uvm_info("C","Connecting",UVM_LOW)
	endfunction
	
	task run_phase(uvm_phase phase);
		super.run_phase(phase);

		`uvm_info("B","Running",UVM_LOW)
		for(int i=0;i<10;i++)
			begin
				g_port.get(tra);
				tra.print();
			end
	endtask

	
endclass


class test extends uvm_test;
	
	`uvm_component_utils(test)
		
	function new(string name="test",uvm_component parent);
		super.new(name,parent);
	
	endfunction
	
	component_a a_h;
		
	component_b b_h;

	component_c c_h;


	function void build_phase(uvm_phase phase);
		super.build_phase(phase);

		`uvm_info("test","Building",UVM_LOW)
		a_h=component_a::type_id::create("a_h",this);

		b_h=component_b::type_id::create("b_h",this);

		c_h=component_c::type_id::create("c_h",this);


	endfunction

	function void connect_phase(uvm_phase phase);
		super.connect_phase(phase);
		`uvm_info("test","Connecting",UVM_LOW)
		
	
		c_h.g_port.connect(b_h.g_export);
	
		b_h.g_export.connect(b_h.g_export1);

		b_h.g_export1.connect(a_h.g_imp);

	endfunction

	function void start_of_simulation_phase(uvm_phase phase);
		super.start_of_simulation_phase(phase);
	
		`uvm_info("test","Sos",UVM_LOW)
		uvm_root::get.print_topology;

		factory.print;
	endfunction


	task run_phase(uvm_phase phase);
		super.run_phase(phase);

		`uvm_info("test","Running",UVM_LOW)
	phase.raise_objection(this);
	
//	wait(b_h.e.triggered);
		
	#100;
	phase.drop_objection(this);
		
	endtask

endclass


