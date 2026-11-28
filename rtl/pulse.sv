/*
pulse moduel is used to set one key press as one key press
when pressing the key the key singal is high for myultiple clock cycles which makes the
block shift too fast in the game
output is one bit pulse_out that is true only when button changes from falkse to true
*/
module pulse (clk, button_in, pulse_out );
	input logic clk;
   input logic button_in;
   output logic pulse_out;
	
	// internal logic used to store tha last state of key
   logic last_state;
	
	// set the button og key 
   always_ff @(posedge clk) begin
		last_state <= button_in;
   end
	
	// one pulse that is needed 
   assign pulse_out = button_in & ~last_state;

endmodule 