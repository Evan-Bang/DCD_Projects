module piano_top (output logic audio_out, output state_type state, output logic [6:0] hex5, output logic [6:0] hex4, output logic [6:0] hex3, output logic [6:0] hex2, output logic [6:0] hex1, output logic [6:0] hex0, input logic [9:0] sw, input logic clk, input logic key1, input logic key0);
    logic tc, play_enable, display_octave;
    notetype note;
    logic [3:0] octave;
    logic [21:0] n_out;
    note_decoder u_note (.note(note), .note_bin(sw[9:7]));
    octave_decoder u_octave (.octave(octave), .octave_in(sw[6:2]));
    fsm u_fsm (.state(state), .key1(key1), .clk(clk), .key0(key0));
    lut u_lut (.n_out(n_out), .note(note), .octave(octave));
    piano_logic u_logic (.display_octave(display_octave), .play_enable(play_enable), .audio_out(audio_out), .state(state), .clk(clk), .tc(tc), .sw(sw[6:2]));
    counter_divider #(22) u_counter (.tc(tc),.clk(clk),.rst(key1),.i_count(n_out),.ena(play_enable));
    svn_seg_decoder u_seg0 (.seg_out(hex0), .bcd_in(octave), .display_on(display_octave));
    svn_seg_decoder u_seg1 (.seg_out(hex1), .bcd_in(4'd0), .display_on(display_octave));
    svn_seg_decoder u_seg3 (.seg_out(hex3), .bcd_in(note[0]), .display_on(1));
    svn_seg_decoder u_seg4 (.seg_out(hex4), .bcd_in(note[1]), .display_on(1));
    svn_seg_decoder u_seg5 (.seg_out(hex5), .bcd_in(note[2]), .display_on(1));
    
    
endmodule