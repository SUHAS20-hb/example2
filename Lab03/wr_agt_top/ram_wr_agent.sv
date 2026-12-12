/************************************************************************
  
Copyright 2019 - Maven Silicon Softech Pvt Ltd.  
  
www.maven-silicon.com 
  
All Rights Reserved. 
This source code is an unpublished work belongs to Maven Silicon Softech Pvt Ltd. 
It is not to be shared with or used by any third parties who have not enrolled for our paid 
training courses or received any written authorization from Maven Silicon.
  
Filename		:   ram_wr_agent.sv

Description 	: 	Write agent class for Dual port RAM testbench
  
Author Name		:   Putta Satish

Support e-mail	: 	For any queries, reach out to us on "techsupport_vm@maven-silicon.com" 

Version			:	1.0

************************************************************************/

//------------------------------------------
// CLASS DESCRIPTION
//------------------------------------------

// Extend ram_wr_agent from uvm_agent
class ram_wr_agent extends uvm_agent;

   // Factory Registration
	`uvm_component_utils(ram_wr_agent)

	//Declare the ram_wr_driver handle
	ram_wr_driver drv_h;


	//------------------------------------------
	// METHODS
	//------------------------------------------

	//Add all the UVM phases
	extern function new(string name = "ram_wr_agent",uvm_component parent);
	extern function void build_phase(uvm_phase phase);
	extern function void connect_phase(uvm_phase phase);
	extern function void end_of_elaboration_phase(uvm_phase phase);
	extern function void start_of_simulation_phase(uvm_phase phase);
	extern task run_phase(uvm_phase phase);
	extern function void extract_phase(uvm_phase phase);
	extern function void check_phase(uvm_phase phase);
	extern function void report_phase(uvm_phase phase);

endclass


//-----------------  constructor new method  -------------------//



   
// Add UVM phases
// NOTE : Call super.*_phase() in every phase method ,* indicates build,connect,etc  
//        Print using `uvm_info("RAM_AGENT","This is build phase",UVM_LOW)  in all the phases 
    
//-----------------  Add UVM build() phase   -------------------//
// In build phase create the instance of driver 



//-----------------  Add UVM connect() phase   -------------------//
  


//-----------------  Add UVM end_of_elaboration() phase   -------------------//


 
//-----------------  Add UVM start_of_simulation() phase   -------------------//



//-----------------  Add UVM run() phase   -------------------//
// Raise and drop objections  
// With in raising ans dropping the objections add  delay of 100 in the run phase before printing


//-----------------  Add UVM extract() phase   -------------------//

 
//-----------------  Add UVM check() phase   -------------------//


//-----------------  Add UVM report() phase   -------------------//




function ram_wr_agent::new(string name="ram_wr_agent", uvm_component parent );
	super.new(name,parent);
endfunction

       
  


function void ram_wr_agent::build_phase(uvm_phase phase);
		super.build_phase(phase);
		drv_h=ram_wr_driver::type_id::create("drv_h",this);
		`uvm_info("AGENT:","BUILD PHASE is starting",UVM_LOW)
endfunction


function void ram_wr_agent::connect_phase(uvm_phase phase);
		super.connect_phase(phase);
		`uvm_info("AGENT:","CONNECT PHASE is starting",UVM_LOW)
endfunction		

function void ram_wr_agent::end_of_elaboration_phase(uvm_phase phase);
		super.end_of_elaboration_phase(phase);
		`uvm_info("AGENT:","EOE PHASE is starting",UVM_LOW)
endfunction

function void ram_wr_agent::start_of_simulation_phase(uvm_phase phase);
		super.start_of_simulation_phase(phase);
		`uvm_info("AGENT:","SOS PHASE is starting",UVM_LOW)
endfunction



task ram_wr_agent::run_phase(uvm_phase phase);
	super.run_phase(phase);
	phase.raise_objection(this);
	#10;
	phase.drop_objection(this);
	#100;
	
endtask

 function void ram_wr_agent::extract_phase(uvm_phase phase);
		super.extract_phase(phase);
		`uvm_info("AGENT:","EXTRACT PHASE is starting",UVM_LOW)
endfunction

function void ram_wr_agent::check_phase(uvm_phase phase);
		super.check_phase(phase);
		`uvm_info("AGENT:","CHECK PHASE is starting",UVM_LOW)
endfunction


 function void ram_wr_agent::report_phase(uvm_phase phase);
		super.report_phase(phase);
		`uvm_info("AGENT:","REPORT PHASE is starting",UVM_LOW)
endfunction





   


