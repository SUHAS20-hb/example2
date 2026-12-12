/************************************************************************
  
Copyright 2019 - Maven Silicon Softech Pvt Ltd.  
  
www.maven-silicon.com 
  
All Rights Reserved. 
This source code is an unpublished work belongs to Maven Silicon Softech Pvt Ltd. 
It is not to be shared with or used by any third parties who have not enrolled for our paid 
training courses or received any written authorization from Maven Silicon.
  
Filename		:   top.sv

Description		:	Top Module 
  
Author Name		:   Putta Satish

Support e-mail	: 	For any queries, reach out to us on "techsupport_vm@maven-silicon.com" 

Version			:	1.0

************************************************************************/


module top;
  	import uvm_pkg::*;
	
  
	//import ram_pkg
       	 import ram_pkg::*;

	// Declare two handles of write_xtn class wr_copy_xtnh and wr_clone_xtnh 

      	 write_xtn wr_copy_xtnh,wr_clone_xtnh;
   	int b_stream[];
	int nbits;
 	// Declare dynamic array of handles for write_xtn as wr_xtnh
	write_xtn wr_xtnh[];

	// Declare a variable no_trans as int data type and initialize it with value 10.
 	bit comp_success;
        int no_trans=10;
	// Within initial block
 	string s;

		// Allocate the size of above declared array equal to 10

		 
		// Within for loop, Generate ten random transactions	
		// Create 10 tr class objects with different strings using $sformatf 
		// randomize & print the 10 transaction class objects
		
			
	  
	  
		// Copy the 5th transaction item into the 3rd transaction item using copy method 
	

		// Copy the 3rd transaction item into another item(wr_copy_xtnh) using copy method
		// Note : Do create an instance for wr_copy_xtnh
		
		//Print the object wr_copy_xtnh in a tree format
		

		// Call Compare method on the 5th and 3rd transaction items
		

		// Using clone() method copy the 8th item to another item(wr_clone_xtnh)
		// Note : Do not create an instance for wr_clone_xtnh
		
		//Print the object wr_clone_xtnh in a line format
	initial

	begin
		wr_xtnh=new[10];
	
		for(int i=0;i<no_trans;i++)
		begin		
			wr_xtnh[i]=write_xtn::type_id::create($sformatf("PACKET %0d",i));
			assert(wr_xtnh[i].randomize());
			wr_xtnh[i].print(uvm_default_line_printer);
		end
		
	
		wr_copy_xtnh=write_xtn::type_id::create("wr_copy_xtnh");
		

		wr_xtnh[3].copy(wr_xtnh[5]);
		
		wr_copy_xtnh.copy(wr_xtnh[3]);

		
		wr_copy_xtnh.print();
		
		if(wr_xtnh[3].compare(wr_xtnh[5]))
			$display("SUCCESSFull");
		else
			$display("Not SUCCESSfull");


	//	wr_clone_xtnh=write_xtn::type_id::create("wr_clone_xtnh");

		
		if($cast(wr_clone_xtnh,wr_copy_xtnh.clone))
			$display("successfull");
		else
			$display("unsucessfull");

		wr_clone_xtnh.set_name("wr_clone_xtnh");
		
		wr_clone_xtnh.data=1000;
		
		wr_clone_xtnh.print();

		s=wr_copy_xtnh.sprint();
		$display("hello",s);
		

		
		
		
			
	end
 
		


endmodule : top


