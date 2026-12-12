/************************************************************************
  
Copyright 2019 - Maven Silicon Softech Pvt Ltd.  
  
www.maven-silicon.com 
  
All Rights Reserved. 
This source code is an unpublished work belongs to Maven Silicon Softech Pvt Ltd. 
It is not to be shared with or used by any third parties who have not enrolled for our paid 
training courses or received any written authorization from Maven Silicon.
  
Filename		:   wr_test.sv

Descrition 		: 	Test class for dual port ram_testbench
  
Author Name		:   Putta Satish

Support e-mail	: 	For any queries, reach out to us on "techsupport_vm@maven-silicon.com" 

Version			:	1.0

************************************************************************/

//------------------------------------------
// CLASS DESCRIPTION
//------------------------------------------

// Extend wr_test from uvm_test
class wr_test extends uvm_test;

   // Factory Registration

	`uvm_component_utils(wr_test)
   
	agent ag;

	//------------------------------------------
	// METHODS
	//------------------------------------------

	// Standard UVM Methods:
	extern function new(string name = "wr_test",uvm_component parent);
	extern virtual function void build_phase(uvm_phase phase);
	extern virtual function void connect_phase(uvm_phase phase);
	extern virtual function void end_of_elaboration_phase(uvm_phase phase);
	extern virtual function void start_of_simulation_phase(uvm_phase phase);
	extern virtual task run_phase(uvm_phase phase);
	extern virtual function void extract_phase(uvm_phase phase);
	extern virtual function void check_phase(uvm_phase phase);
	extern virtual function void report_phase(uvm_phase phase);

endclass

function wr_test::new(string name="wr_test", uvm_component parent);
	super.new(name,parent);
endfunction

       
  
function void wr_test::build_phase(uvm_phase phase);
		super.build_phase(phase);
			factory.set_type_override_by_type(driver::get_type,driver2::get_type,1);
			factory.set_type_override_by_type(generator::get_type,generator2::get_type,1);

			ag=agent::type_id::create("ag",this);

		`uvm_info("TEST:","BUILD PHASE is starting",UVM_LOW)
endfunction


function void wr_test::connect_phase(uvm_phase phase);
		super.connect_phase(phase);
		`uvm_info("TEST:","CONNECT PHASE is starting",UVM_LOW)
endfunction		


function void wr_test::end_of_elaboration_phase(uvm_phase phase);
		super.end_of_elaboration_phase(phase);
		`uvm_info("TEST:","EOE PHASE is starting",UVM_LOW)
		uvm_top.print_topology;
endfunction

//-----------------  Add UVM start_of_simulation() phase   -------------------//
function void wr_test::start_of_simulation_phase(uvm_phase phase);
		super.start_of_simulation_phase(phase);
		`uvm_info("TEST:","SOS PHASE is starting",UVM_LOW)
endfunction



task wr_test::run_phase(uvm_phase phase);
		super.run_phase(phase);
	phase.raise_objection(this);
	#10;
	phase.drop_objection(this);
	#100;
	
endtask

//-----------------  Add UVM extract() phase   -------------------//

function void wr_test::extract_phase(uvm_phase phase);
		super.extract_phase(phase);
		`uvm_info("TEST:","EXTRACT PHASE is starting",UVM_LOW)
endfunction

function void wr_test::check_phase(uvm_phase phase);
		super.check_phase(phase);
		`uvm_info("TEST:","CHECK PHASE is starting",UVM_LOW)
endfunction


 
//-----------------  Add UVM check() phase   -------------------//
function void wr_test::report_phase(uvm_phase phase);
		super.report_phase(phase);
		`uvm_info("TEST:","REPORT PHASE is starting",UVM_LOW)
endfunction



/*

class wr_test2 extends wr_test;
	
	
	`uvm_component_utils(wr_test2)

	
   	agent2 ag2;
   
	extern function new(string name = "wr_test2",uvm_component parent);
	extern virtual function void build_phase(uvm_phase phase);
	extern virtual function void connect_phase(uvm_phase phase);
	extern virtual function void end_of_elaboration_phase(uvm_phase phase);
	extern virtual function void start_of_simulation_phase(uvm_phase phase);
	extern virtual task run_phase(uvm_phase phase);
	extern virtual function void extract_phase(uvm_phase phase);
	extern virtual function void check_phase(uvm_phase phase);
	extern virtual function void report_phase(uvm_phase phase);


endclass


function wr_test2::new(string name="wr_test2", uvm_component parent);
	super.new(name,parent);
endfunction

       
  
function void wr_test2::build_phase(uvm_phase phase);
		super.build_phase(phase);
		ag2=agent2::type_id::create("ag2",this);
		`uvm_info("TEST:","BUILD PHASE is starting",UVM_LOW)
		factory.set_type_override_by_type(agent::get_type,agent2::get_type,1);

endfunction


function void wr_test2::connect_phase(uvm_phase phase);
		super.connect_phase(phase);
		`uvm_info("TEST:","CONNECT PHASE is starting",UVM_LOW)
endfunction		


function void wr_test2::end_of_elaboration_phase(uvm_phase phase);
		super.end_of_elaboration_phase(phase);
		`uvm_info("TEST:","EOE PHASE is starting",UVM_LOW)
		uvm_top.print_topology;
endfunction

//-----------------  Add UVM start_of_simulation() phase   -------------------//
function void wr_test2::start_of_simulation_phase(uvm_phase phase);
		super.start_of_simulation_phase(phase);
		`uvm_info("TEST:","SOS PHASE is starting",UVM_LOW)
endfunction



task wr_test2::run_phase(uvm_phase phase);
		super.run_phase(phase);
	phase.raise_objection(this);
	#10;
	phase.drop_objection(this);
	#100;
	
endtask

//-----------------  Add UVM extract() phase   -------------------//

function void wr_test2::extract_phase(uvm_phase phase);
		super.extract_phase(phase);
		`uvm_info("TEST:","EXTRACT PHASE is starting",UVM_LOW)
endfunction

function void wr_test2::check_phase(uvm_phase phase);
		super.check_phase(phase);
		`uvm_info("TEST:","CHECK PHASE is starting",UVM_LOW)
endfunction


 
//-----------------  Add UVM check() phase   -------------------//
function void wr_test2::report_phase(uvm_phase phase);
		super.report_phase(phase);
		`uvm_info("TEST:","REPORT PHASE is starting",UVM_LOW)
endfunction

*/
