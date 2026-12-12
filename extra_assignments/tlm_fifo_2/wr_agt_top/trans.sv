class trans extends uvm_sequence_item;

	`uvm_object_utils(trans)

	function new(string name="trans");
		super.new(name);
	endfunction

	rand int id;
	rand int phone_no;
	rand int bill;


	virtual function void do_copy(uvm_object rhs);
		trans t1;
			
		if(!($cast(t1,rhs)))
			`uvm_info("COPY_ERROR","Object are of different type",UVM_LOW)
		else
			`uvm_info("COPY_SUCCESS","Objects are of same type",UVM_LOW)
		
		super.do_copy(rhs);
		
		id=t1.id;
		phone_no=t1.phone_no;
		bill=t1.bill;

	endfunction


	virtual function bit do_compare(uvm_object rhs,uvm_comparer comparer);
		trans t1;
			
		if(!($cast(t1,rhs)))
			`uvm_info("COMPARE_ERROR","Object are of different type",UVM_LOW)
		else
			`uvm_info("COMPARE_SUCCESS","Objects are of same type",UVM_LOW)
		
		super.do_compare(rhs,comparer);

		
		return id==t1.id &&
		phone_no==t1.phone_no &&
		bill==t1.bill;

	endfunction


	virtual function void do_print(uvm_printer printer);
		trans t1;
		super.do_print(printer);
			
		printer.print_object("trans t1",t1);
		printer.print_field("CUST ID",this.id,$bits(id),UVM_DEC);
		printer.print_field("Phone no",this.phone_no,$bits(phone_no),UVM_DEC);
		printer.print_field("Billing amount",this.bill,$bits(bill),UVM_DEC);

	endfunction



endclass:trans

