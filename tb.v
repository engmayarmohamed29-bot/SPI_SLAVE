module tb ();
reg  MOSI, SS_n, clk, rst;
wire MISO;

top DUFF (MOSI, SS_n, clk, rst, MISO);

initial begin
    clk = 0;
    forever #1 clk = ~clk;
end

initial begin
   
    rst = 0; 
    SS_n = 1; 
    MOSI = 0;
    //IDLE
    @(negedge clk);
    rst = 1;

    //CHK_CMD
    @(negedge clk);
    SS_n=0;

    //write add
    @(negedge clk);
    MOSI=0;

    @(negedge clk);
    MOSI=0; //D[9]
    @(negedge clk);
    MOSI=0; //D[8]
    @(negedge clk);
    MOSI=0; //D[7]
    @(negedge clk);
    MOSI=0; //D[6]
    @(negedge clk);
    MOSI=1; //D[5]
    @(negedge clk);
    MOSI=1; //D[4]
    @(negedge clk);
    MOSI=0; //D[3]
    @(negedge clk);
    MOSI=0; //D[2]
    @(negedge clk);
    MOSI=1; //D[1]
    @(negedge clk);
    MOSI=1; //D[0]
    
    
    //IDLE
    @(negedge clk);
    SS_n=1;

   //CHK_CMD
    @(negedge clk);
    SS_n=0;

    //write data
    @(negedge clk);
    MOSI=0;

    @(negedge clk);
    MOSI=0; //D[9]
    @(negedge clk);
    MOSI=1; //D[8]
    @(negedge clk);
    MOSI=0; //D[7]
    @(negedge clk);
    MOSI=1; //D[6]
    @(negedge clk);
    MOSI=0; //D[5]
    @(negedge clk);
    MOSI=1; //D[4]
    @(negedge clk);
    MOSI=0; //D[3]
    @(negedge clk);
    MOSI=1; //D[2]
    @(negedge clk);
    MOSI=0; //D[1]
    @(negedge clk);
    MOSI=1; //D[0]
    
    
    //IDLE
    @(negedge clk);
    SS_n=1;

   //CHK_CMD
    @(negedge clk);
    SS_n=0;

   //read add
   @(negedge clk);
    MOSI=1;

    @(negedge clk);
    MOSI=1; //D[9]
    @(negedge clk);
    MOSI=0; //D[8]
    @(negedge clk);
    MOSI=0; //D[7]
    @(negedge clk);
    MOSI=0; //D[6]
    @(negedge clk);
    MOSI=1; //D[5]
    @(negedge clk);
    MOSI=1; //D[4]
    @(negedge clk);
    MOSI=0; //D[3]
    @(negedge clk);
    MOSI=0; //D[2]
    @(negedge clk);
    MOSI=1; //D[1]
    @(negedge clk);
    MOSI=1; //D[0]


    //IDLE
    @(negedge clk);
    SS_n=1;

   //CHK_CMD
    @(negedge clk);
    SS_n=0;

   //read data
   @(negedge clk);
    MOSI=1;
    @(negedge clk);
    MOSI=1; //D[9]
    @(negedge clk);
    MOSI=1; //D[8]
    @(negedge clk);
    MOSI=0; //D[7]
    @(negedge clk);
    MOSI=0; //D[6]
    @(negedge clk);
    MOSI=0; //D[5]
    @(negedge clk);
    MOSI=0; //D[4]
    @(negedge clk);
    MOSI=0; //D[3]
    @(negedge clk);
    MOSI=0; //D[2]
    @(negedge clk);
    MOSI=0; //D[1]
    @(negedge clk);
    MOSI=0; //D[0]
    @(negedge clk);
    @(negedge clk);

    //RECIEVE MIS0
    @(negedge clk); 
    if(MISO==0) $display("test1 pass") ;
    else $display("test1 fail");
    @(negedge clk);
    if(MISO==1) $display("test2 pass") ;
    else $display("test2 fail");
    @(negedge clk); 
    if(MISO==0) $display("test3 pass") ;
    else $display("test3 fail");
    @(negedge clk);
    if(MISO==1) $display("test4 pass") ;
    else $display("test4 fail"); 
    @(negedge clk);
    if(MISO==0) $display("test5 pass") ;
    else $display("test5 fail");
    @(negedge clk); 
    if(MISO==1) $display("test6 pass") ;
    else $display("test6 fail");
    @(negedge clk);
    if(MISO==0) $display("test7 pass") ;
    else $display("test7 fail"); 
    @(negedge clk);
    if(MISO==1) $display("test8 pass") ;
    else $display("test8 fail");
    @(negedge clk);

   
    $stop;
end

endmodule
