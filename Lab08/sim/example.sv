module test;
	int a;
	initial

		begin
			
			for(int i=0;i<4;i++)
			begin
				#10;
				a=i;
			$display($time,"outside fork:",a);
	

			fork
				$display($time,"Fork:",a);
				
			join_none

			$display("hello");
			end
		end
endmodule
