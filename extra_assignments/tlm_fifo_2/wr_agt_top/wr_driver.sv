class wr_driver extends uvm_driver #(trans);

	`uvm_component_utils(wr_driver)
	
	function new(string name="wr_driver",uvm_component parent);
		super.new(name,parent);
	endfunction

		
		

	task run_phase(uvm_phase phase);
			super.run_phase(phase);
			
			
			seq_item_port.get_next_item(req);
		
		//	drv_to_dut(req);
			req.print();

			seq_item_port.item_done;

	endtask 


	task drv_to_dut(req);
		
	//	req.print();
	
	endtask

endclass
