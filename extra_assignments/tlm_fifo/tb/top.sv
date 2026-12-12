/************************************************************************
  
Copyright 2019 - Maven Silicon Softech Pvt Ltd.  
  
www.maven-silicon.com 
  
All Rights Reserved. 
This source code is an unpublished work belongs to Maven Silicon Softech Pvt Ltd. 
It is not to be shared with or used by any third parties who have not enrolled for our paid 
training courses or received any written authorization from Maven Silicon.
  
Filename		:   top.sv

Description 	: 	Top Module
  
Author Name		:   Putta Satish

Support e-mail	: 	For any queries, reach out to us on "techsupport_vm@maven-silicon.com" 

Version			:	1.0

************************************************************************/

module top;

	import uvm_pkg::*;

	// import the  ram_pkg
    
	import ram_pkg::*;
        



initial
begin
//	wr_test w1;
	//wr_test2 w2;

//	if($cast(w1,w2))
	begin
		$display("cast done");
	//	factory.set_type_override_by_type(wr_test::get_type,wr_test2::get_type,1);
		run_test("wr_test");
	end
	//else
		//$display("cast not done");	



	`uvm_info("NEW","Second testcase",UVM_HIGH)				
//	run_test("wr_test2");		
end
endmodule

  
