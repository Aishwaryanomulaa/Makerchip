\m5_TLV_version 1d: tl-x.org
\m5
\SV
   m5_makerchip_module   // (Expanded in Nav-TLV view.)
\TLV

   // Connect SV inputs to TLV pipesignals.
   /inv
      $out = !$in;
   /and
      $out1 = $a && $b;
   /nand
      $out1 = !($a && $b);
   /or
      $out1 = $a || $b;
   /nor
      $out1 = !($a || $b);
   /xor
      $out1 = $a ^ $b;
   /xnor
      $out1 = !($a ^ $b);

   /example
      $decimal = 7;
      $out = !$decimal;

   /example2
      $in1 = 2;
      $in2 = 3;
      $out = $in1 + $in2;

   /example3
      $in1[2:0] = 5;
      $in2[2:0] = 5;
      $out[4:0] = $in1 + $in2;

   /example4
      $in1[2:0] = *cyc_cnt[2:0];
      $in2[2:0] = 5;
      $out[4:0] = $in1 + $in2; 

   /halfadder
      $sum = $a ^ $b;
      $carry = $a & $b;

   /fulladder
      $sum = $a ^ $b ^ $cin;
      $carry = ($a & $b) || ($b & $cin) || ($a & $cin);

   /mux
      $y = $sel ? $b : $a;

   /wide_mux 
      $out[7:0] =
         $sel[0]
            ? $case0[7:0] :
         $sel[1]
            ? $case1[7:0] :

               $default[7:0];

   /constant
     $eight[15:0] = 16'd8;
     $five[7:0] = 7'b101;
     $nine[31:0] = 9;
     $one[7:0] = '1;
     
   // Assert these to end simulation (before the cycle limit).
   *passed = *cyc_cnt > 10;
   *failed = 1'b0;
   endmodule
