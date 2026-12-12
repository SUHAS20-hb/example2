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
        
	// Declare handle for write_xtn as wr_xtnh	
	write_xtn wr_xtnh;
	short_xtn sh_xtn;
	
	// Add build method
	function void build(int i);
		  // Create an instance of wr_xtnh using factory create()
		  wr_xtnh=write_xtn::type_id::create($sformatf("wr_xtnh %0d",i));
		  
		  // Randomize and print the transactions

		assert(wr_xtnh.randomize());
		wr_xtnh.print(uvm_default_line_printer);
		  
	endfunction
  
	// Within initial 

	initial
	    begin
			// Call build function 5 times (Without Overriding)
        	
			//call factory overriding method
				//Hint : Use factory.set_type_override_by_type Override 
			// Call build function 5 times 
        	
			$display("-------------------------NOT OVERRIDDEN----Parent 1--------------------------");
			

			wr_xtnh=write_xtn::type_id::create("wr_xtnh");
			assert(wr_xtnh.randomize);
			wr_xtnh.print(uvm_default_table_printer);
							

			factory.set_type_override_by_type(write_xtn::get_type(),short_xtn::get_type());
		
			$display("-------------------------OVERRIDDEN-----Parent 1 with child 1-------------------------");


			wr_xtnh=write_xtn::type_id::create("wr_xtnh");
			assert(wr_xtnh.randomize);
			wr_xtnh.print(uvm_default_table_printer);
				


			$display("-------------------------OVERRIDDEN  child 1 with its child ------------------------------");


			factory.set_type_override_by_type(short_xtn::get_type(),short::get_type());

			sh_xtn=short_xtn::type_id::create("sh_xtnh");
			sh_xtn.randomize;
			sh_xtn.print();


		$display(wr_xtnh.get_type_name());
		$display(sh_xtn.get_type_name());
		
		$display(short::get_type);



        	
			$display("-------------------------NOT OVERRIDDEN----Parent 1--------------------------");

			wr_xtnh=write_xtn::type_id::create("wr_xtnh");
			wr_xtnh.randomize;
			wr_xtnh.print();
			
			factory.set_type_override_by_type(write_xtn::get_type(),extra::get_type());


			
			$display("-------------------------OVERRIDDEN-----Parent 1 with child 2-------------------------");

			wr_xtnh=write_xtn::type_id::create("wr_xtnh");
			wr_xtnh.randomize;
			wr_xtnh.print();
			

			
			
end
endmodule

  
