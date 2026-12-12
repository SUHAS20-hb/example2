/************************************************************************
  
Copyright 2019 - Maven Silicon Softech Pvt Ltd.  
  
www.maven-silicon.com 
  
All Rights Reserved. 
This source code is an unpublished work belongs to Maven Silicon Softech Pvt Ltd. 
It is not to be shared with or used by any third parties who have not enrolled for our paid 
training courses or received any written authorization from Maven Silicon.
  
Filename		: 	ram_test.sv

Description 	: 	Test case for Dual port RAM
  
Author Name		: 	Shanthi V A

Support e-mail	: 	For any queries, reach out to us on "techsupport_vm@maven-silicon.com" 

Version			:	1.0

************************************************************************/
//------------------------------------------
// CLASS DESCRIPTION
//------------------------------------------

// Extend ram_base_test from uvm_test;
class ram_base_test extends uvm_test;

   // Factory Registration
	`uvm_component_utils(ram_base_test)

  
    // Declare the ram_env handle
   ram_env envh;
	//Declare a variable no_of agents of int data type & initialize it to 3
    int no_of_agents=5;

	string str="Hello";
	//------------------------------------------
	// METHODS
	//------------------------------------------

	// Standard UVM Methods:
	extern function new(string name = "ram_base_test" , uvm_component parent);
	extern function void build_phase(uvm_phase phase);
	
 endclass
//-----------------  constructor new method  -------------------//
// Define Constructor new() function
function ram_base_test::new(string name = "ram_base_test" , uvm_component parent);
	super.new(name,parent);
endfunction

//-----------------  build() phase method  -------------------//
            
function void ram_base_test::build_phase(uvm_phase phase);
   
    // set the no_of_agents into UVM config DB  "int" 
		

	uvm_config_db #(int)::set(this,"*","int",no_of_agents);


    super.build_phase(phase);
	// create the instance for env
	envh=ram_env::type_id::create("envh",this);



	for(int i=0;i<no_of_agents;i++)
		begin
		if(i==2)
			uvm_config_db#(bit)::set(this,"*.wr_agth[2]*","bit",0);
		else	
			uvm_config_db #(bit)::set(this,$sformatf("*.wr_agth[%0d]*",i),"bit",1);
		end


	uvm_config_db #(string)::set(this,"*.wr_agth*.*","string",str);



endfunction

