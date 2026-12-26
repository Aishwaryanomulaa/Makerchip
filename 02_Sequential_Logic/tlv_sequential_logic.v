\m5_TLV_version 1d: tl-x.org
\m5
\SV
   m5_makerchip_module   // (Expanded in Nav-TLV view.)
\TLV
   // Connect SV inputs to TLV pipesignals.
   $reset = *reset;
   $count[1:0] = *cyc_cnt[1:0];
   $sum[2:0] = >>1$count + >>2$count;
   /counter
      $counter[4:0] = $reset ? 0 : (>>1$count + 1);
   /counter1 
      $counter[2:0] = (>>1$counter == 6) ? 0 :
                           (>>1$counter + 1);
   /counter2
      $reset = *reset;
      $counter[2:0] = $reset ? 0 : (>>1$counter == 6) ? 
                                 0 : (>>1$counter + 1);
   /updown_counter
      $up_down = *cyc_cnt[4];
      $count[3:0] = *reset ? 0 :
                     $up_down ? (>>1$count + 1):
                                (>>1$count - 1); 
   /updwn_counter(method_2)
      $b = 1;
      $sum[2:0] = ($sel == 1) ? (>>1$sum + >>1$b) :
         ($sel == 0) ? (>>1$sum - >>1$b) : 0;

   /piplining
   |pipe
      @1
         $a[7:0] = 1 ;
         $b[7:0] = 2;
      @2
         $sum[8:0] = $a + $b;
      
         
   /fib
       $num[31:0] = $reset ? 32'd1 : (>>1$num + >>2$num);

         
   /dflip flop
      $reset = *reset;
      $q = $reset ? 1'b0 : >>1$d;
   
   *passed = *cyc_cnt > 10;
   *failed = 1'b0;

\SV
   endmodule
