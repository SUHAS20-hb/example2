	
import uvm_pkg::*;
module top;
	`include "uvm_macros.svh"
	
initial
	run_test("test");

endmodule





class trans extends uvm_sequence_item;
	
	`uvm_object_utils_begin(trans)
			`uvm_field_int(data,UVM_ALL_ON)
			`uvm_field_int(wr_address,UVM_ALL_ON)
			`uvm_field_int(rd_address,UVM_ALL_ON)
	`uvm_object_utils_end

	function new(string name="trans");
		super.new(name);
	endfunction
	
	rand int data;
	rand bit[11:0] wr_address;
	rand bit [11:0] rd_address;
	
	constraint tag { 
			data inside {[10:1000]};
			wr_address!=rd_address;
			}
endclass


class monitor extends uvm_monitor;

	`uvm_component_utils(monitor)
		
	function new(string name="monitor",uvm_component parent);
		super.new(name,parent);
	
	endfunction

	trans tra;
	uvm_analysis_port #(trans) a_port;
	
	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
	
		a_port=new("a_port",this);
	endfunction
	
	
	task run_phase(uvm_phase phase);
		super.run_phase(phase);
	
	repeat(10)
		begin
		tra=trans::type_id::create("tra");
		assert(tra.randomize());
		a_port.write(tra);
		end
	endtask

endclass



class score_board extends uvm_scoreboard;
	
	`uvm_component_utils(score_board)
	
	function new(string name="score_board",uvm_component parent);	
		super.new(name,parent);
	
	endfunction


	uvm_analysis_imp #(trans,score_board) g_imp_sb;

	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
	
		g_imp_sb=new("g_imp_sb",this);
		
	endfunction

	function void write(trans th);
		
		`uvm_info("SCOREBOARD","FROM SCORE BOARD",UVM_LOW)
		th.print();	
	
	endfunction

endclass

class ref_model extends uvm_component;
		
	`uvm_component_utils(ref_model)

	function new(string name="ref_model",uvm_component parent);
		super.new(name,parent);
	
	endfunction

	uvm_analysis_imp #(trans,ref_model) g_imp_ref;		

	function void build_phase(uvm_phase phase);	
		super.build_phase(phase);
		g_imp_ref=new("g_imp_ref",this);
	
	endfunction

	function void write(trans th);
		
		
		`uvm_info("REF MODEL","FROM REFRENCE MODEL",UVM_LOW)
		th.print();	
	
	endfunction

	
endclass
	


class test extends uvm_test;
	
	`uvm_component_utils(test)
	
	function new(string name="test",uvm_component parent);
		super.new(name,parent);
	endfunction


	monitor monh;
	score_board sbh;
	ref_model refh;

	
	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
				
			monh=monitor::type_id::create("monh",this);
			sbh=score_board::type_id::create("sbh",this);
			refh=ref_model::type_id::create("refh",this);
	endfunction	
	

	function void connect_phase(uvm_phase phase);
		super.connect_phase(phase);
			
		monh.a_port.connect(sbh.g_imp_sb);
		monh.a_port.connect(refh.g_imp_ref);
		
	endfunction

	
endclass
