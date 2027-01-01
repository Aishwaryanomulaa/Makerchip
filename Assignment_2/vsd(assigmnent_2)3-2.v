\m5_TLV_version 1d: tl-x.org
\m5

\SV
   m5_makerchip_module

\TLV

   

   |calc
      @0
         // Stage 1: Input and addition
         $a[7:0] = 8'd24;
         $b[7:0] = 8'd4;
         $c[7:0] = 8'd51;

         $valid_0 = 1'b1;
         $sum[7:0] = $a + $b;

      @1
         // Stage 2: Multiplication
         $valid_1 = $valid_0;
         $product[15:0] = $sum * $c;

      @2
         // Stage 3: Final output
         $valid_out = $valid_1;
         $y[15:0] = $product;

   *passed = *cyc_cnt > 20;
   *failed = 1'b0;

\SV
   endmodule
