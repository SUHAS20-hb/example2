
import uvm_pkg::*;
`include "uvm_macros.svh"


class trans extends uvm_sequence_item;

	
	`uvm_object_utils(trans)

/*	
	typedef uvm_object_registry #(trans) type_id;
		
	static function type_id get_type;
			return type_id::get();
	endfunction

	function string get_type_id;
		get_type_id="trans";
	endfunction

*/
	string q[$]={"yashu1","yashu2","yashu3","yashu4","yashu5"};

	rand int phone_no;

	randc bit[1:0]names;

	rand int phone_bill;	

	
	constraint TAG 
		{
		phone_bill inside {[1:1000]};
		}


	extern function new(string name="tr_h");
	extern function void do_copy(uvm_object rhs);
	extern function bit do_compare(uvm_object rhs,uvm_comparer comparer=null);
	extern function void do_print(uvm_printer printer);
	extern function void do_pack(uvm_packer packer);


	virtual function void set_name(string name);
			super.set_name(name);
	endfunction

endclass

function trans::new(string name="tr_h");
	super.new(name);
endfunction


function void trans::do_copy(uvm_object rhs);
	
	trans tx;

	if(!$cast(tx,rhs))
		`uvm_fatal("do_copy","COPY CAST NOT DONE");
	
	super.do_copy(rhs);
	this.names=tx.names;
	this.q[names]=tx.q[names];
	this.phone_no=tx.phone_no;
	this.phone_bill=tx.phone_bill;
endfunction


function bit trans::do_compare(uvm_object rhs,uvm_comparer comparer=null);
	
	trans tx;

	if(!$cast(tx,rhs))
		begin
		`uvm_fatal("do_compare","COMPARE CAST NOT DONE");
		return 0;
		end

	return	
	super.do_compare(rhs,comparer) &&
	this.q[names]==tx.q[names] &&
	this.phone_no==tx.phone_no &&
	this.phone_bill==tx.phone_bill;

	
endfunction
	

function void trans::do_print(uvm_printer printer);
	super.do_print(printer);
	
	
		printer.print_field("Customer",q[names],64,UVM_STRING);
		printer.print_field("Phone_no",phone_no,$bits(phone_no),UVM_BIN);
		printer.print_field("Phone_bill",phone_bill,$bits(phone_bill),UVM_BIN);
	
	
endfunction



function void trans::do_pack(uvm_packer packer);
	super.do_pack(packer);

	packer.pack_field_int(phone_bill,64);
	packer.pack_field_int(phone_no,64);
	
endfunction



module uvm_top;

	import uvm_pkg::*;

	`include "uvm_macros.svh"
//	`uvm_field_int(yashu,UVM_ALL_ON)

	trans t1,t2,t_copy,t_clone,t_pack;
	bit bitstream[];
	initial

		begin


		
			t1=trans::type_id::create("t1");
			assert(t1.randomize());
			t2=trans::type_id::create("t2");
			assert(t2.randomize());

			t1.print(uvm_default_table_printer);
			t2.print(uvm_default_table_printer);
			

			t_copy=trans::type_id::create("t_copy");
			
			t_copy.copy(t1);
			t_copy.print;		


			if($cast(t_clone,t1.clone))
				$display("success");
			else
				$display("fail");

			t_clone.print;


			t_clone.set_name("t_clone");
			t_clone.print;



/*	
			t_pack=trans::type_id::create("t_pack");

			t_pack.pack(bitstream);
			t_pack.print();
		
			`uvm_info("t_clone","TESTING METHODS",UVM_LOW);
			$display("getting name:",t_clone.get_name());
			$display("getting type:",t_clone.get_type());
			
		
			$display("getting type_name:",t_clone.get_type_name());

		
		//	$display("getting type yashu",yashu.get_type());
*/
		end
endmodule			


	
