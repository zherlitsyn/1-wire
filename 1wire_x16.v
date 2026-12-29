//--------------------------------------------------------------------------------
//-- Company:  zherlitsyn
//-- Engineer: zherlitsyn
//--
//-- Create Date:    16:32:07 07/29/2025
//-- Design Name:
//-- Module Name:    onewire_ctd16
//-- Project Name:   onewire_ctd16_ise
//-- Target Devices: PXI-7954R (Virtex5 FF676 XC5VLX110 -1)
//-- Tool versions:
//-- Description:
//--
//-- Dependencies:
//--
//-- Revision:
//-- Revision 0.01 - File Created
//-- Additional Comments:
//--
//--------------------------------------------------------------------------------
module onewire_ctd16(
    input             clk,
    input             rst,
    input             sigin,
    output reg        sigout,
    output reg [63:0] tick,
    output reg        alarm0,
    output reg        alarm1,
    output reg        alarm2,
    output reg        alarm3,
    output reg        alarm4,
    output reg        alarm5,
    output reg        alarm6,
    output reg        alarm7,
    output reg        alarm8,
    output reg        alarm9,
    output reg        alarm10,
    output reg        alarm11,
    output reg        alarm12,
    output reg        alarm13,
    output reg        alarm14,
    output reg        alarm15,
    output reg [ 7:0] scratchpadcrc0,
    output reg [ 7:0] scratchpadcrc1,
    output reg [ 7:0] scratchpadcrc2,
    output reg [ 7:0] scratchpadcrc3,
    output reg [ 7:0] scratchpadcrc4,
    output reg [ 7:0] scratchpadcrc5,
    output reg [ 7:0] scratchpadcrc6,
    output reg [ 7:0] scratchpadcrc7,
    output reg [ 7:0] scratchpadcrc8,
    output reg [ 7:0] scratchpadcrc9,
    output reg [ 7:0] scratchpadcrc10,
    output reg [ 7:0] scratchpadcrc11,
    output reg [ 7:0] scratchpadcrc12,
    output reg [ 7:0] scratchpadcrc13,
    output reg [ 7:0] scratchpadcrc14,
    output reg [ 7:0] scratchpadcrc15,
    output reg [63:0] scratchpadr0,
    output reg [63:0] scratchpadr1,
    output reg [63:0] scratchpadr2,
    output reg [63:0] scratchpadr3,
    output reg [63:0] scratchpadr4,
    output reg [63:0] scratchpadr5,
    output reg [63:0] scratchpadr6,
    output reg [63:0] scratchpadr7,
    output reg [63:0] scratchpadr8,
    output reg [63:0] scratchpadr9,
    output reg [63:0] scratchpadr10,
    output reg [63:0] scratchpadr11,
    output reg [63:0] scratchpadr12,
    output reg [63:0] scratchpadr13,
    output reg [63:0] scratchpadr14,
    output reg [63:0] scratchpadr15,
    output reg [ 7:0] crc_c0,
    output reg [ 7:0] crc_c1,
    output reg [ 7:0] crc_c2,
    output reg [ 7:0] crc_c3,
    output reg [ 7:0] crc_c4,
    output reg [ 7:0] crc_c5,
    output reg [ 7:0] crc_c6,
    output reg [ 7:0] crc_c7,
    output reg [ 7:0] crc_c8,
    output reg [ 7:0] crc_c9,
    output reg [ 7:0] crc_c10,
    output reg [ 7:0] crc_c11,
    output reg [ 7:0] crc_c12,
    output reg [ 7:0] crc_c13,
    output reg [ 7:0] crc_c14,
    output reg [ 7:0] crc_c15,
    output reg [ 7:0] crc_q0,
    output reg [ 7:0] crc_q1,
    output reg [ 7:0] crc_q2,
    output reg [ 7:0] crc_q3,
    output reg [ 7:0] crc_q4,
    output reg [ 7:0] crc_q5,
    output reg [ 7:0] crc_q6,
    output reg [ 7:0] crc_q7,
    output reg [ 7:0] crc_q8,
    output reg [ 7:0] crc_q9,
    output reg [ 7:0] crc_q10,
    output reg [ 7:0] crc_q11,
    output reg [ 7:0] crc_q12,
    output reg [ 7:0] crc_q13,
    output reg [ 7:0] crc_q14,
    output reg [ 7:0] crc_q15,
    input      [63:0] scratchpadw0,
    input      [63:0] scratchpadw1,
    input      [63:0] scratchpadw2,
    input      [63:0] scratchpadw3,
    input      [63:0] scratchpadw4,
    input      [63:0] scratchpadw5,
    input      [63:0] scratchpadw6,
    input      [63:0] scratchpadw7,
    input      [63:0] scratchpadw8,
    input      [63:0] scratchpadw9,
    input      [63:0] scratchpadw10,
    input      [63:0] scratchpadw11,
    input      [63:0] scratchpadw12,
    input      [63:0] scratchpadw13,
    input      [63:0] scratchpadw14,
    input      [63:0] scratchpadw15,
    input      [15:0] envtemp0,
    input      [15:0] envtemp1,
    input      [15:0] envtemp2,
    input      [15:0] envtemp3,
    input      [15:0] envtemp4,
    input      [15:0] envtemp5,
    input      [15:0] envtemp6,
    input      [15:0] envtemp7,
    input      [15:0] envtemp8,
    input      [15:0] envtemp9,
    input      [15:0] envtemp10,
    input      [15:0] envtemp11,
    input      [15:0] envtemp12,
    input      [15:0] envtemp13,
    input      [15:0] envtemp14,
    input      [15:0] envtemp15,
    input      [63:0] rom0,
    input      [63:0] rom1,
    input      [63:0] rom2,
    input      [63:0] rom3,
    input      [63:0] rom4,
    input      [63:0] rom5,
    input      [63:0] rom6,
    input      [63:0] rom7,
    input      [63:0] rom8,
    input      [63:0] rom9,
    input      [63:0] rom10,
    input      [63:0] rom11,
    input      [63:0] rom12,
    input      [63:0] rom13,
    input      [63:0] rom14,
    input      [63:0] rom15,
    input      [15:0] enabled,
    input      [15:0] scratchpadupd,
    // Private
    output reg [ 3:0] session,
    output reg [31:0] duration0,
    output reg [31:0] duration1,
    output reg [31:0] duration2,
    output reg [ 7:0] command,
    output reg [ 2:0] commandcnt,
    output reg [ 5:0] romcnt,
    output reg [ 2:0] scratchpadcnt,
    output reg [ 3:0] scratchpadbyte,
    output reg [ 1:0] crcstate,
    output reg [ 3:0] crccnt,
    output reg [15:0] selected,
    output reg [ 1:0] bitrecv,
    output reg        flag,
    output reg        searchalarm
);

    parameter CLKFREQ = 40000000;          // 40 MHz
    parameter US      = CLKFREQ / 1000000; // 1  uS

    // Session type
    parameter [ 3:0] SESSION_IDLE        = 0;  // Idle state (wait "Reset" command)
    parameter [ 3:0] SESSION_PRESENCE0   = 1;  // Presence step 0 (wait 60 uS after reset)
    parameter [ 3:0] SESSION_PRESENCE1   = 2;  // Presence step 1 (impulse 60 uS)
    parameter [ 3:0] SESSION_READCMD     = 3;  // Read command from master
    parameter [ 3:0] SESSION_MATCHCMD    = 4;  // Match command from master
    parameter [ 3:0] SESSION_READROM     = 5;  // Read slaves ROM code (Only for one slave on bus)
    parameter [ 3:0] SESSION_MATCHROM    = 6;  // Select specific slave device by ROM
    parameter [ 3:0] SESSION_SEARCHROM0  = 7;  // Wait master issue read time slot
    parameter [ 3:0] SESSION_SEARCHROM1  = 8;  // Send ROM bit[n] and reversed !bit[n]
    parameter [ 3:0] SESSION_SEARCHROM2  = 9;  // Recive bit from master and compare with ROM bit[n]
    parameter [ 3:0] SESSION_RSCRATCHPAD = 10; // Reads the entire scratchpad including the CRC byte
    parameter [ 3:0] SESSION_WSCRATCHPAD = 11; // Writes data into scratchpad bytes 2, 3, and 4
    parameter [ 3:0] SESSION_CONVERTTEMP = 12; // Initiates temperature conversion

    // ROM commands
    parameter [ 7:0] COMMAND_READROM     = 'h33;
    parameter [ 7:0] COMMAND_MATCHROM    = 'h55;
    parameter [ 7:0] COMMAND_SEARCHROM   = 'hF0;
    parameter [ 7:0] COMMAND_SEARCHALARM = 'hEC;
    parameter [ 7:0] COMMAND_SKIPROM     = 'hCC;

    // Function commands
    parameter [ 7:0] COMMAND_CONVERTTEMP = 'h44;
    parameter [ 7:0] COMMAND_WSCRATCHPAD = 'h4E;
    parameter [ 7:0] COMMAND_RSCRATCHPAD = 'hBE;

    // Not supported
    parameter [ 7:0] COMMAND_CSCRATCHPAD = 'h48;
    parameter [ 7:0] COMMAND_RPWRSUPPLY  = 'hB4;
    parameter [ 7:0] COMMAND_RECALLE2    = 'hB8;

    // CRC states
    parameter [ 1:0] CRCSTATE_VALID   = 0;
    parameter [ 1:0] CRCSTATE_CALC    = 1;
    parameter [ 1:0] CRCSTATE_SWAP    = 2;
    parameter [ 1:0] CRCSTATE_INVALID = 3;
    
    // Bit type
    parameter [ 1:0] BIT_ZERO    = 0;
    parameter [ 1:0] BIT_ONE     = 1;
    parameter [ 1:0] BIT_UNKNOWN = 2;

    // Conversion time table
    reg  [31:0] convtime [ 3:0];

    // Integer part of envtemp
    wire [ 7:0] envtempi [15:0];
    assign envtempi[0]  = envtemp0[11:4];
    assign envtempi[1]  = envtemp1[11:4];
    assign envtempi[2]  = envtemp2[11:4];
    assign envtempi[3]  = envtemp3[11:4];
    assign envtempi[4]  = envtemp4[11:4];
    assign envtempi[5]  = envtemp5[11:4];
    assign envtempi[6]  = envtemp6[11:4];
    assign envtempi[7]  = envtemp7[11:4];
    assign envtempi[8]  = envtemp8[11:4];
    assign envtempi[9]  = envtemp9[11:4];
    assign envtempi[10] = envtemp10[11:4];
    assign envtempi[11] = envtemp11[11:4];
    assign envtempi[12] = envtemp12[11:4];
    assign envtempi[13] = envtemp13[11:4];
    assign envtempi[14] = envtemp14[11:4];
    assign envtempi[15] = envtemp15[11:4];

    // CRC polynomial coefficients: x^8 + x^5 + x^4 + 1
    //                              0x8C (hex)
    // CRC width:                   8 bits
    // CRC shift direction:         right (little endian)
    // Input word width:            8 bits
    function automatic [7:0] crc;
        input [7:0] crcIn;
        input [7:0] data;
    begin
        crc[0] = crcIn[2] ^ crcIn[4] ^ crcIn[5] ^ data[2]  ^ data[4]  ^ data[5];
        crc[1] = crcIn[0] ^ crcIn[3] ^ crcIn[5] ^ crcIn[6] ^ data[0]  ^ data[3] ^ data[5] ^ data[6];
        crc[2] = crcIn[0] ^ crcIn[1] ^ crcIn[4] ^ crcIn[6] ^ crcIn[7] ^ data[0] ^ data[1] ^ data[4] ^ data[6] ^ data[7];
        crc[3] = crcIn[0] ^ crcIn[1] ^ crcIn[4] ^ crcIn[7] ^ data[0]  ^ data[1] ^ data[4] ^ data[7];
        crc[4] = crcIn[0] ^ crcIn[1] ^ crcIn[4] ^ data[0]  ^ data[1]  ^ data[4];
        crc[5] = crcIn[1] ^ crcIn[2] ^ crcIn[5] ^ data[1]  ^ data[2]  ^ data[5];
        crc[6] = crcIn[0] ^ crcIn[2] ^ crcIn[3] ^ crcIn[6] ^ data[0]  ^ data[2] ^ data[3] ^ data[6];
        crc[7] = crcIn[1] ^ crcIn[3] ^ crcIn[4] ^ crcIn[7] ^ data[1]  ^ data[3] ^ data[4] ^ data[7];
    end
    endfunction

    function automatic [7:0] getnbyte;
        input [63:0] val;
        input [ 2:0] nbyte;
    begin
        getnbyte = (val >> (nbyte * 8)) & 'hFF;
    end
    endfunction

    function automatic getnbit;
        input [63:0] val;
        input [ 2:0] nbyte;
        input [ 2:0] nbit;
    begin
        getnbit = val[nbyte * 8 + nbit];
    end
    endfunction

    function automatic [63:0] setnbit;
        input [63:0] val;
        input [ 2:0] nbyte;
        input [ 2:0] nbit;
        input        bit;
    begin
        if (bit)
            setnbit = val | (1 << (nbyte * 8 + nbit));
        else
            setnbit = val & (~(1 << (nbyte * 8 + nbit)));
    end
    endfunction

    function automatic [1:0] resolution;
        input [63:0] scratchpad;
    begin
        resolution = ((scratchpad >> (4 * 8)) & 'h60) >> 5;
    end
    endfunction

    function automatic [63:0] settemp;
        input [63:0] scratchpad;
        input [15:0] temp;
    begin
        settemp = (scratchpad & (~'hFFFF)) | (temp & ((~0) << (3 - resolution(scratchpad))));
    end
    endfunction

    function automatic isalarm;
        input [63:0] scratchpad;
        input [ 7:0] tempi;
    begin
        if ($signed(tempi) >= $signed(getnbyte(scratchpad, 2))  ||
            $signed(tempi) <= $signed(getnbyte(scratchpad, 3)))
            isalarm = 1;
        else
            isalarm = 0;
    end
    endfunction

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            tick            = 0;
            sigout          = 0;
            session         = SESSION_IDLE;
            duration0       = 0;
            duration1       = 0;
            duration2       = 0;
            command         = 0;
            commandcnt      = 0;
            romcnt          = 0;
            scratchpadcnt   = 0;
            scratchpadbyte  = 0;
            crcstate        = CRCSTATE_INVALID;
            crccnt          = 0;
            selected        = 0;
            bitrecv         = BIT_UNKNOWN;
            flag            = 0;
            searchalarm     = 0;
            
            crc_c0          = 0;
            crc_c1          = 0;
            crc_c2          = 0;
            crc_c3          = 0;
            crc_c4          = 0;
            crc_c5          = 0;
            crc_c6          = 0;
            crc_c7          = 0;
            crc_c8          = 0;
            crc_c9          = 0;
            crc_c10         = 0;
            crc_c11         = 0;
            crc_c12         = 0;
            crc_c13         = 0;
            crc_c14         = 0;
            crc_c15         = 0;
            crc_q0          = 0;
            crc_q1          = 0;
            crc_q2          = 0;
            crc_q3          = 0;
            crc_q4          = 0;
            crc_q5          = 0;
            crc_q6          = 0;
            crc_q7          = 0;
            crc_q8          = 0;
            crc_q9          = 0;
            crc_q10         = 0;
            crc_q11         = 0;
            crc_q12         = 0;
            crc_q13         = 0;
            crc_q14         = 0;
            crc_q15         = 0;
            
            alarm0          = 0;
            alarm1          = 0;
            alarm2          = 0;
            alarm3          = 0;
            alarm4          = 0;
            alarm5          = 0;
            alarm6          = 0;
            alarm7          = 0;
            alarm8          = 0;
            alarm9          = 0;
            alarm10         = 0;
            alarm11         = 0;
            alarm12         = 0;
            alarm13         = 0;
            alarm14         = 0;
            alarm15         = 0;
            
            scratchpadcrc0  = 'h00;
            scratchpadcrc1  = 'h00;
            scratchpadcrc2  = 'h00;
            scratchpadcrc3  = 'h00;
            scratchpadcrc4  = 'h00;
            scratchpadcrc5  = 'h00;
            scratchpadcrc6  = 'h00;
            scratchpadcrc7  = 'h00;
            scratchpadcrc8  = 'h00;
            scratchpadcrc9  = 'h00;
            scratchpadcrc10 = 'h00;
            scratchpadcrc11 = 'h00;
            scratchpadcrc12 = 'h00;
            scratchpadcrc13 = 'h00;
            scratchpadcrc14 = 'h00;
            scratchpadcrc15 = 'h00;
            
            // Byte 0: 'h50 - Temperature LSB (50h)
            // Byte 1: 'h05 - Temperature MSB (05h)
            // Byte 2: 'h7F - T_H Register (Alarm condition)
            // Byte 3: 'hFF - T_L Register (Alarm condition)
            // Byte 4: 'h7F - Configuration Register (Resolution)
            //                1F (9bit), 3F (10bit), 5F (11 it), 7F (12bit, def)
            // Byte 5: 'hFF - Reserved (FFh)
            // Byte 6: 'h00 - Reserved
            // Byte 7: 'h10 - Reserved (10h)
            // Byte 8: 'h00 - CRC (on reset DCh)
            scratchpadr0    = 'h1000FF7FFF7F0550;
            scratchpadr1    = 'h1000FF7FFF7F0550;
            scratchpadr2    = 'h1000FF7FFF7F0550;
            scratchpadr3    = 'h1000FF7FFF7F0550;
            scratchpadr4    = 'h1000FF7FFF7F0550;
            scratchpadr5    = 'h1000FF7FFF7F0550;
            scratchpadr6    = 'h1000FF7FFF7F0550;
            scratchpadr7    = 'h1000FF7FFF7F0550;
            scratchpadr8    = 'h1000FF7FFF7F0550;
            scratchpadr9    = 'h1000FF7FFF7F0550;
            scratchpadr10   = 'h1000FF7FFF7F0550;
            scratchpadr11   = 'h1000FF7FFF7F0550;
            scratchpadr12   = 'h1000FF7FFF7F0550;
            scratchpadr13   = 'h1000FF7FFF7F0550;
            scratchpadr14   = 'h1000FF7FFF7F0550;
            scratchpadr15   = 'h1000FF7FFF7F0550;

            convtime[0]     = (93750  * US); // 93.75 ms (t_CONV/8)
            convtime[1]     = (187500 * US); // 187.5 ms (t_CONV/4) 
            convtime[2]     = (375000 * US); // 375   ms (t_CONV/2) 
            convtime[3]     = (750000 * US); // 750   ms (t_CONV)
        end
        else begin
            tick = tick + 1;

            if (scratchpadupd[0])
                scratchpadr0 = scratchpadw0;
            
            if (scratchpadupd[1])
                scratchpadr1 = scratchpadw1;
            
            if (scratchpadupd[2])
                scratchpadr2 = scratchpadw2;
            
            if (scratchpadupd[3])
                scratchpadr3 = scratchpadw3;
            
            if (scratchpadupd[4])
                scratchpadr4 = scratchpadw4;
            
            if (scratchpadupd[5])
                scratchpadr5 = scratchpadw5;
            
            if (scratchpadupd[6])
                scratchpadr6 = scratchpadw6;
            
            if (scratchpadupd[7])
                scratchpadr7 = scratchpadw7;
            
            if (scratchpadupd[8])
                scratchpadr8 = scratchpadw8;
            
            if (scratchpadupd[9])
                scratchpadr9 = scratchpadw9;
            
            if (scratchpadupd[10])
                scratchpadr10 = scratchpadw10;
            
            if (scratchpadupd[11])
                scratchpadr11 = scratchpadw11;
            
            if (scratchpadupd[12])
                scratchpadr12 = scratchpadw12;
            
            if (scratchpadupd[13])
                scratchpadr13 = scratchpadw13;
            
            if (scratchpadupd[14])
                scratchpadr14 = scratchpadw14;
            
            if (scratchpadupd[15])
                scratchpadr15 = scratchpadw15;
            
            if (scratchpadupd)
                crcstate = CRCSTATE_INVALID;

            // Recalculate CRC of scratchpad
            if (crcstate != CRCSTATE_VALID) begin

                if (crcstate == CRCSTATE_CALC) begin
                    crc_c0  = crc(crc_q0,  getnbyte(scratchpadr0,  crccnt));
                    crc_c1  = crc(crc_q1,  getnbyte(scratchpadr1,  crccnt));
                    crc_c2  = crc(crc_q2,  getnbyte(scratchpadr2,  crccnt));
                    crc_c3  = crc(crc_q3,  getnbyte(scratchpadr3,  crccnt));
                    crc_c4  = crc(crc_q4,  getnbyte(scratchpadr4,  crccnt));
                    crc_c5  = crc(crc_q5,  getnbyte(scratchpadr5,  crccnt));
                    crc_c6  = crc(crc_q6,  getnbyte(scratchpadr6,  crccnt));
                    crc_c7  = crc(crc_q7,  getnbyte(scratchpadr7,  crccnt));
                    crc_c8  = crc(crc_q8,  getnbyte(scratchpadr8,  crccnt));
                    crc_c9  = crc(crc_q9,  getnbyte(scratchpadr9,  crccnt));
                    crc_c10 = crc(crc_q10, getnbyte(scratchpadr10, crccnt));
                    crc_c11 = crc(crc_q11, getnbyte(scratchpadr11, crccnt));
                    crc_c12 = crc(crc_q12, getnbyte(scratchpadr12, crccnt));
                    crc_c13 = crc(crc_q13, getnbyte(scratchpadr13, crccnt));
                    crc_c14 = crc(crc_q14, getnbyte(scratchpadr14, crccnt));
                    crc_c15 = crc(crc_q15, getnbyte(scratchpadr15, crccnt));
                    
                    crccnt   = crccnt + 1;
                    crcstate = CRCSTATE_SWAP;
                end
                else begin
                    if (crcstate == CRCSTATE_SWAP) begin
                        crc_q0  = crc_c0;
                        crc_q1  = crc_c1;
                        crc_q2  = crc_c2;
                        crc_q3  = crc_c3;
                        crc_q4  = crc_c4;
                        crc_q5  = crc_c5;
                        crc_q6  = crc_c6;
                        crc_q7  = crc_c7;
                        crc_q8  = crc_c8;
                        crc_q9  = crc_c9;
                        crc_q10 = crc_c10;
                        crc_q11 = crc_c11;
                        crc_q12 = crc_c12;
                        crc_q13 = crc_c13;
                        crc_q14 = crc_c14;
                        crc_q15 = crc_c15;
                    end
                    else begin
                        crccnt  = 0;
                        crc_q0  = 0;
                        crc_q1  = 0;
                        crc_q2  = 0;
                        crc_q3  = 0;
                        crc_q4  = 0;
                        crc_q5  = 0;
                        crc_q6  = 0;
                        crc_q7  = 0;
                        crc_q8  = 0;
                        crc_q9  = 0;
                        crc_q10 = 0;
                        crc_q11 = 0;
                        crc_q12 = 0;
                        crc_q13 = 0;
                        crc_q14 = 0;
                        crc_q15 = 0;
                    end

                    crcstate = CRCSTATE_CALC;
                end

                if (crccnt == 8) begin
                    crcstate        = CRCSTATE_VALID;
                    crccnt          = 0;
                    scratchpadcrc0  = crc_c0;
                    scratchpadcrc1  = crc_c1;
                    scratchpadcrc2  = crc_c2;
                    scratchpadcrc3  = crc_c3;
                    scratchpadcrc4  = crc_c4;
                    scratchpadcrc5  = crc_c5;
                    scratchpadcrc6  = crc_c6;
                    scratchpadcrc7  = crc_c7;
                    scratchpadcrc8  = crc_c8;
                    scratchpadcrc9  = crc_c9;
                    scratchpadcrc10 = crc_c10;
                    scratchpadcrc11 = crc_c11;
                    scratchpadcrc12 = crc_c12;
                    scratchpadcrc13 = crc_c13;
                    scratchpadcrc14 = crc_c14;
                    scratchpadcrc15 = crc_c15;
                    crc_c0          = 0;
                    crc_c1          = 0;
                    crc_c2          = 0;
                    crc_c3          = 0;
                    crc_c4          = 0;
                    crc_c5          = 0;
                    crc_c6          = 0;
                    crc_c7          = 0;
                    crc_c8          = 0;
                    crc_c9          = 0;
                    crc_c10         = 0;
                    crc_c11         = 0;
                    crc_c12         = 0;
                    crc_c13         = 0;
                    crc_c14         = 0;
                    crc_c15         = 0;
                    crc_q0          = 0;
                    crc_q1          = 0;
                    crc_q2          = 0;
                    crc_q3          = 0;
                    crc_q4          = 0;
                    crc_q5          = 0;
                    crc_q6          = 0;
                    crc_q7          = 0;
                    crc_q8          = 0;
                    crc_q9          = 0;
                    crc_q10         = 0;
                    crc_q11         = 0;
                    crc_q12         = 0;
                    crc_q13         = 0;
                    crc_q14         = 0;
                    crc_q15         = 0;
                end
            end

            // Measure impulse duration
            if (sigin)
                duration0 = duration0 + 1;
            else
                duration0 = 0;

            // Detected "Reset" command
            if (duration0 >= (480 * US)) begin
                sigout         = 0;
                duration0      = 0;
                duration1      = 0;
                duration2      = 0;
                command        = 0;
                commandcnt     = 0;
                romcnt         = 0;
                scratchpadcnt  = 0;
                scratchpadbyte = 0;
                crcstate       = CRCSTATE_INVALID;
                selected       = 0;
                bitrecv        = BIT_UNKNOWN;
                flag           = 0;
                searchalarm    = 0;
                session        = SESSION_PRESENCE0;
            end

            case (session)
                SESSION_PRESENCE0: begin
                    duration1 = duration1 + 1;

                    if (sigin)
                        duration1 = 0;

                    if (duration1 > (20 * US)) begin
                        duration1 = 0;
                        sigout    = 1;
                        session   = SESSION_PRESENCE1;
                    end
                end
                SESSION_PRESENCE1: begin
                    duration1 = duration1 + 1;

                    if (duration1 > (112 * US))
                        sigout = 0;

                    if (duration1 > (240 * US)) begin
                        duration1 = 0;
                        session   = SESSION_READCMD;
                    end
                end
                SESSION_READCMD: begin
                    if (sigin) begin
                        duration1 = duration1 + 1;
                    end
                    else begin
                        if (duration1 >= (1 * US) && duration1 <= (15 * US)) begin
                            command[commandcnt] = 1;

                            if (commandcnt == 7)
                                session = SESSION_MATCHCMD;

                            commandcnt = commandcnt + 1;
                        end
                        else if (duration1 >= (60 * US) && duration1 <= (120 * US)) begin
                            command[commandcnt] = 0;

                            if (commandcnt == 7)
                                session = SESSION_MATCHCMD;

                            commandcnt = commandcnt + 1;
                        end

                        duration1 = 0;
                    end
                end
                SESSION_MATCHCMD: begin
                    if (!selected) begin
                        // Device not selected and wait ROM command
                        case (command)
                            COMMAND_READROM:     session = SESSION_READROM;
                            COMMAND_MATCHROM:    session = SESSION_MATCHROM;
                            COMMAND_SKIPROM:     session = SESSION_READCMD;
                            COMMAND_SEARCHROM:   session = SESSION_SEARCHROM0;
                            COMMAND_SEARCHALARM: begin
                                session     = SESSION_SEARCHROM0;
                                searchalarm = 1;
                            end
                            default:             session = SESSION_IDLE;
                        endcase
                        selected = ~0;
                    end
                    else begin
                        // Device selected and wait function command
                        case (command)
                            COMMAND_CONVERTTEMP: session = SESSION_CONVERTTEMP;
                            COMMAND_RSCRATCHPAD: session = SESSION_RSCRATCHPAD;
                            COMMAND_WSCRATCHPAD: session = SESSION_WSCRATCHPAD;
                            default:             session = SESSION_IDLE;
                        endcase
                    end

                    flag       = 0;
                    commandcnt = 0;
                    command    = 0;
                    duration1  = 0;
                end
                SESSION_READROM: begin
                    duration1 = duration1 + 1;

                    if (!flag) begin
                        if (!sigin)
                            duration1 = 0;

                        if (duration1 > (1 * US))
                            flag = 1;
                    end
                    else begin
                        if (duration1 < (28 * US)) begin
                            if (enabled[0] && !rom0[romcnt])
                                sigout = 1;
                            else if (enabled[1] && !rom1[romcnt])
                                sigout = 1;
                            else if (enabled[2] && !rom2[romcnt])
                                sigout = 1;
                            else if (enabled[3] && !rom3[romcnt])
                                sigout = 1;
                            else if (enabled[4] && !rom4[romcnt])
                                sigout = 1;
                            else if (enabled[5] && !rom5[romcnt])
                                sigout = 1;
                            else if (enabled[6] && !rom6[romcnt])
                                sigout = 1;
                            else if (enabled[7] && !rom7[romcnt])
                                sigout = 1;
                            else if (enabled[8] && !rom8[romcnt])
                                sigout = 1;
                            else if (enabled[9] && !rom9[romcnt])
                                sigout = 1;
                            else if (enabled[10] && !rom10[romcnt])
                                sigout = 1;
                            else if (enabled[11] && !rom11[romcnt])
                                sigout = 1;
                            else if (enabled[12] && !rom12[romcnt])
                                sigout = 1;
                            else if (enabled[13] && !rom13[romcnt])
                                sigout = 1;
                            else if (enabled[14] && !rom14[romcnt])
                                sigout = 1;
                            else if (enabled[15] && !rom15[romcnt])
                                sigout = 1;
                            else
                                sigout = 0;
                        end
                        else
                            sigout = 0;

                        if (duration1 >= (60 * US)) begin
                            if (romcnt == 63) begin
                                selected = ~0;
                                romcnt   = 0;
                                session  = SESSION_READCMD;
                            end
                            else
                                romcnt = romcnt + 1;

                            sigout    = 0;
                            flag      = 0;
                            duration1 = 0;
                        end
                    end
                end
                SESSION_MATCHROM: begin
                    if (sigin) begin
                        duration1 = duration1 + 1;
                    end
                    else begin
                        if (duration1 >= (1 * US) && duration1 <= (15 * US))
                            bitrecv = BIT_ONE;
                        else if (duration1 >= (60 * US) && duration1 <= (120 * US))
                            bitrecv = BIT_ZERO;
                        else
                            bitrecv = BIT_UNKNOWN;
                        
                        if (bitrecv != BIT_UNKNOWN) begin
                            if (rom0[romcnt] != bitrecv)
                                selected[0] = 0;
                                
                            if (rom1[romcnt] != bitrecv)
                                selected[1] = 0;
                                
                            if (rom2[romcnt] != bitrecv)
                                selected[2] = 0;
                                
                            if (rom3[romcnt] != bitrecv)
                                selected[3] = 0;
                                
                            if (rom4[romcnt] != bitrecv)
                                selected[4] = 0;
                                
                            if (rom5[romcnt] != bitrecv)
                                selected[5] = 0;
                                
                            if (rom6[romcnt] != bitrecv)
                                selected[6] = 0;
                                
                            if (rom7[romcnt] != bitrecv)
                                selected[7] = 0;
                                
                            if (rom8[romcnt] != bitrecv)
                                selected[8] = 0;
                                
                            if (rom9[romcnt] != bitrecv)
                                selected[9] = 0;
                                
                            if (rom10[romcnt] != bitrecv)
                                selected[10] = 0;
                                
                            if (rom11[romcnt] != bitrecv)
                                selected[11] = 0;
                                
                            if (rom12[romcnt] != bitrecv)
                                selected[12] = 0;
                                
                            if (rom13[romcnt] != bitrecv)
                                selected[13] = 0;
                                
                            if (rom14[romcnt] != bitrecv)
                                selected[14] = 0;
                                
                            if (rom15[romcnt] != bitrecv)
                                selected[15] = 0;
                                
                            if (selected != 0) begin
                                if (romcnt == 63) begin
                                    romcnt  = 0;
                                    session = SESSION_READCMD;
                                end
                                else
                                    romcnt = romcnt + 1;
                            end
                            else begin
                                romcnt  = 0;
                                flag    = 0;
                                session = SESSION_IDLE;
                            end
                        end

                        duration1 = 0;
                    end
                end
                SESSION_SEARCHROM0: begin
                    duration1 = duration1 + 1;

                    if (!sigin)
                        duration1 = 0;

                    if (duration1 > (1 * US))
                        session = SESSION_SEARCHROM1;
                end
                SESSION_SEARCHROM1: begin
                    duration1 = duration1 + 1;

                    if (duration1 < (28 * US)) begin
                        if (enabled[0] && selected[0] && !((!flag) ? (rom0[romcnt]) : (!rom0[romcnt])))
                            sigout = 1;
                        else if (enabled[1]  && selected[1]  && !((!flag) ? (rom1[romcnt])  : (!rom1[romcnt])))
                            sigout = 1;
                        else if (enabled[2]  && selected[2]  && !((!flag) ? (rom2[romcnt])  : (!rom2[romcnt])))
                            sigout = 1;
                        else if (enabled[3]  && selected[3]  && !((!flag) ? (rom3[romcnt])  : (!rom3[romcnt])))
                            sigout = 1;
                        else if (enabled[4]  && selected[4]  && !((!flag) ? (rom4[romcnt])  : (!rom4[romcnt])))
                            sigout = 1;
                        else if (enabled[5]  && selected[5]  && !((!flag) ? (rom5[romcnt])  : (!rom5[romcnt])))
                            sigout = 1;
                        else if (enabled[6]  && selected[6]  && !((!flag) ? (rom6[romcnt])  : (!rom6[romcnt])))
                            sigout = 1;
                        else if (enabled[7]  && selected[7]  && !((!flag) ? (rom7[romcnt])  : (!rom7[romcnt])))
                            sigout = 1;
                        else if (enabled[8]  && selected[8]  && !((!flag) ? (rom8[romcnt])  : (!rom8[romcnt])))
                            sigout = 1;
                        else if (enabled[9]  && selected[9]  && !((!flag) ? (rom9[romcnt])  : (!rom9[romcnt])))
                            sigout = 1;
                        else if (enabled[10] && selected[10] && !((!flag) ? (rom10[romcnt]) : (!rom10[romcnt])))
                            sigout = 1;
                        else if (enabled[11] && selected[11] && !((!flag) ? (rom11[romcnt]) : (!rom11[romcnt])))
                            sigout = 1;
                        else if (enabled[12] && selected[12] && !((!flag) ? (rom12[romcnt]) : (!rom12[romcnt])))
                            sigout = 1;
                        else if (enabled[13] && selected[13] && !((!flag) ? (rom13[romcnt]) : (!rom13[romcnt])))
                            sigout = 1;
                        else if (enabled[14] && selected[14] && !((!flag) ? (rom14[romcnt]) : (!rom14[romcnt])))
                            sigout = 1;
                        else if (enabled[15] && selected[15] && !((!flag) ? (rom15[romcnt]) : (!rom15[romcnt])))
                            sigout = 1;
                        else
                            sigout = 0;
                    end
                    else
                        sigout = 0;

                    if (duration1 >= (60 * US)) begin
                        if (!flag) begin
                            flag    = 1;
                            session = SESSION_SEARCHROM0;
                        end  
                        else begin
                            flag    = 0;
                            session = SESSION_SEARCHROM2;
                        end

                        duration1 = 0;
                        sigout    = 0;
                    end
                end
                SESSION_SEARCHROM2: begin
                    if (sigin) begin
                        duration1 = duration1 + 1;
                    end
                    else begin
                        if (duration1 >= (1 * US) && duration1 <= (15 * US))
                            bitrecv = BIT_ONE;
                        else if (duration1 >= (60 * US) && duration1 <= (120 * US))
                            bitrecv = BIT_ZERO;
                        else
                            bitrecv = BIT_UNKNOWN;
                            
                        if (bitrecv != BIT_UNKNOWN) begin
                            if (rom0[romcnt] != bitrecv || (searchalarm ? !alarm0 : 0))
                                selected[0] = 0;
                            
                            if (rom1[romcnt] != bitrecv || (searchalarm ? !alarm1 : 0))
                                selected[1] = 0;
                                
                            if (rom2[romcnt] != bitrecv || (searchalarm ? !alarm2 : 0))
                                selected[2] = 0;
                                
                            if (rom3[romcnt] != bitrecv || (searchalarm ? !alarm3 : 0))
                                selected[3] = 0;
                                
                            if (rom4[romcnt] != bitrecv || (searchalarm ? !alarm4 : 0))
                                selected[4] = 0;
                                
                            if (rom5[romcnt] != bitrecv || (searchalarm ? !alarm5 : 0))
                                selected[5] = 0;
                                
                            if (rom6[romcnt] != bitrecv || (searchalarm ? !alarm6 : 0))
                                selected[6] = 0;
                                
                            if (rom7[romcnt] != bitrecv || (searchalarm ? !alarm7 : 0))
                                selected[7] = 0;
                                
                            if (rom8[romcnt] != bitrecv || (searchalarm ? !alarm8 : 0))
                                selected[8] = 0;
                                
                            if (rom9[romcnt] != bitrecv || (searchalarm ? !alarm9 : 0))
                                selected[9] = 0;
                                
                            if (rom10[romcnt] != bitrecv || (searchalarm ? !alarm10 : 0))
                                selected[10] = 0;
                                
                            if (rom11[romcnt] != bitrecv || (searchalarm ? !alarm11 : 0))
                                selected[11] = 0;
                                
                            if (rom12[romcnt] != bitrecv || (searchalarm ? !alarm12 : 0))
                                selected[12] = 0;
                                
                            if (rom13[romcnt] != bitrecv || (searchalarm ? !alarm13 : 0))
                                selected[13] = 0;
                                
                            if (rom14[romcnt] != bitrecv || (searchalarm ? !alarm14 : 0))
                                selected[14] = 0;
                                
                            if (rom15[romcnt] != bitrecv || (searchalarm ? !alarm15 : 0))
                                selected[15] = 0;

                            if (selected != 0) begin
                                if (romcnt == 63) begin
                                    searchalarm = 0;
                                    session     = SESSION_READCMD;
                                end
                                else
                                    session = SESSION_SEARCHROM0;

                                romcnt = romcnt + 1;
                            end
                            else begin
                                searchalarm = 0;
                                romcnt      = 0;
                                flag        = 0;
                                session     = SESSION_IDLE;
                            end
                        end

                        duration1 = 0;
                    end
                end
                SESSION_RSCRATCHPAD: begin
                    duration1 = duration1 + 1;

                    if (!flag) begin
                        if (!sigin)
                            duration1 = 0;

                        if (duration1 > (1 * US))
                            flag = 1;
                    end
                    else begin
                        if (duration1 < (28 * US)) begin
                            if (scratchpadbyte < 8) begin
                                if (enabled[0] && selected[0] && !getnbit(scratchpadr0, scratchpadbyte, scratchpadcnt))
                                    sigout = 1;
                                else if (enabled[1] && selected[1] && !getnbit(scratchpadr1,  scratchpadbyte, scratchpadcnt))
                                    sigout = 1;
                                else if (enabled[2] && selected[2] && !getnbit(scratchpadr2,  scratchpadbyte, scratchpadcnt))
                                    sigout = 1;
                                else if (enabled[3] && selected[3] && !getnbit(scratchpadr3,  scratchpadbyte, scratchpadcnt))
                                    sigout = 1;
                                else if (enabled[4] && selected[4] && !getnbit(scratchpadr4,  scratchpadbyte, scratchpadcnt))
                                    sigout = 1;
                                else if (enabled[5] && selected[5] && !getnbit(scratchpadr5,  scratchpadbyte, scratchpadcnt))
                                    sigout = 1;
                                else if (enabled[6] && selected[6] && !getnbit(scratchpadr6,  scratchpadbyte, scratchpadcnt))
                                    sigout = 1;
                                else if (enabled[7] && selected[7] && !getnbit(scratchpadr7,  scratchpadbyte, scratchpadcnt))
                                    sigout = 1;
                                else if (enabled[8] && selected[8] && !getnbit(scratchpadr8,  scratchpadbyte, scratchpadcnt))
                                    sigout = 1;
                                else if (enabled[9] && selected[9] && !getnbit(scratchpadr9,  scratchpadbyte, scratchpadcnt))
                                    sigout = 1;
                                else if (enabled[10] && selected[10] && !getnbit(scratchpadr10, scratchpadbyte, scratchpadcnt))
                                    sigout = 1;
                                else if (enabled[11] && selected[11] && !getnbit(scratchpadr11, scratchpadbyte, scratchpadcnt))
                                    sigout = 1;
                                else if (enabled[12] && selected[12] && !getnbit(scratchpadr12, scratchpadbyte, scratchpadcnt))
                                    sigout = 1;
                                else if (enabled[13] && selected[13] && !getnbit(scratchpadr13, scratchpadbyte, scratchpadcnt))
                                    sigout = 1;
                                else if (enabled[14] && selected[14] && !getnbit(scratchpadr14, scratchpadbyte, scratchpadcnt))
                                    sigout = 1;
                                else if (enabled[15] && selected[15] && !getnbit(scratchpadr15, scratchpadbyte, scratchpadcnt))
                                    sigout = 1;
                                else
                                    sigout = 0;
                            end
                            else begin
                                if (enabled[0] && selected[0] && !scratchpadcrc0[scratchpadcnt])
                                    sigout = 1;
                                else if (enabled[1] && selected[1] && !scratchpadcrc1[scratchpadcnt])
                                    sigout = 1;
                                else if (enabled[2] && selected[2] && !scratchpadcrc2[scratchpadcnt])
                                    sigout = 1;
                                else if (enabled[3] && selected[3] && !scratchpadcrc3[scratchpadcnt])
                                    sigout = 1;
                                else if (enabled[4] && selected[4] && !scratchpadcrc4[scratchpadcnt])
                                    sigout = 1;
                                else if (enabled[5] && selected[5] && !scratchpadcrc5[scratchpadcnt])
                                    sigout = 1;
                                else if (enabled[6] && selected[6] && !scratchpadcrc6[scratchpadcnt])
                                    sigout = 1;
                                else if (enabled[7] && selected[7] && !scratchpadcrc7[scratchpadcnt])
                                    sigout = 1;
                                else if (enabled[8] && selected[8] && !scratchpadcrc8[scratchpadcnt])
                                    sigout = 1;
                                else if (enabled[9] && selected[9] && !scratchpadcrc9[scratchpadcnt])
                                    sigout = 1;
                                else if (enabled[10] && selected[10] && !scratchpadcrc10[scratchpadcnt])
                                    sigout = 1;
                                else if (enabled[11] && selected[11] && !scratchpadcrc11[scratchpadcnt])
                                    sigout = 1;
                                else if (enabled[12] && selected[12] && !scratchpadcrc12[scratchpadcnt])
                                    sigout = 1;
                                else if (enabled[13] && selected[13] && !scratchpadcrc13[scratchpadcnt])
                                    sigout = 1;
                                else if (enabled[14] && selected[14] && !scratchpadcrc14[scratchpadcnt])
                                    sigout = 1;
                                else if (enabled[15] && selected[15] && !scratchpadcrc15[scratchpadcnt])
                                    sigout = 1;
                                else
                                    sigout = 0;
                            end
                        end
                        else
                            sigout = 0;

                        if (duration1 >= (60 * US)) begin
                            if (scratchpadcnt == 7)
                                scratchpadbyte = scratchpadbyte + 1;

                            scratchpadcnt = scratchpadcnt + 1;
                            duration1     = 0;
                            flag          = 0;
                            sigout        = 0;
                        end
                    end

                    if (scratchpadbyte == 9) begin
                        scratchpadbyte = 0;
                        scratchpadcnt  = 0;
                        duration1      = 0;
                        selected       = 0;
                        flag           = 0;
                        sigout         = 0;
                        session        = SESSION_IDLE;
                    end
                end
                SESSION_WSCRATCHPAD: begin
                    if (sigin) begin
                        duration1 = duration1 + 1;
                    end
                    else begin
                        if (duration1 >= (1 * US) && duration1 <= (15 * US))
                            bitrecv = BIT_ONE;
                        else if (duration1 >= (60 * US) && duration1 <= (120 * US))
                            bitrecv = BIT_ZERO;
                        else
                            bitrecv = BIT_UNKNOWN;
                    
                        if (bitrecv != BIT_UNKNOWN) begin
                            if (enabled[0] && selected[0])
                                scratchpadr0 = setnbit(scratchpadr0, 2 + scratchpadbyte, scratchpadcnt, bitrecv);
                                
                            if (enabled[1] && selected[1])
                                scratchpadr1 = setnbit(scratchpadr1, 2 + scratchpadbyte, scratchpadcnt, bitrecv);
                                
                            if (enabled[2] && selected[2])
                                scratchpadr2 = setnbit(scratchpadr2, 2 + scratchpadbyte, scratchpadcnt, bitrecv);
                                
                            if (enabled[3] && selected[3])
                                scratchpadr3 = setnbit(scratchpadr3, 2 + scratchpadbyte, scratchpadcnt, bitrecv);
                                
                            if (enabled[4] && selected[4])
                                scratchpadr4 = setnbit(scratchpadr4, 2 + scratchpadbyte, scratchpadcnt, bitrecv);
                                
                            if (enabled[5] && selected[5])
                                scratchpadr5 = setnbit(scratchpadr5, 2 + scratchpadbyte, scratchpadcnt, bitrecv);
                                
                            if (enabled[6] && selected[6])
                                scratchpadr6 = setnbit(scratchpadr6, 2 + scratchpadbyte, scratchpadcnt, bitrecv);
                                
                            if (enabled[7] && selected[7])
                                scratchpadr7 = setnbit(scratchpadr7, 2 + scratchpadbyte, scratchpadcnt, bitrecv);
                                
                            if (enabled[8] && selected[8])
                                scratchpadr8 = setnbit(scratchpadr8, 2 + scratchpadbyte, scratchpadcnt, bitrecv);
                                
                            if (enabled[9] && selected[9])
                                scratchpadr9 = setnbit(scratchpadr9, 2 + scratchpadbyte, scratchpadcnt, bitrecv);
                                
                            if (enabled[10] && selected[10])
                                scratchpadr10 = setnbit(scratchpadr10, 2 + scratchpadbyte, scratchpadcnt, bitrecv);
                                
                            if (enabled[11] && selected[11])
                                scratchpadr11 = setnbit(scratchpadr11, 2 + scratchpadbyte, scratchpadcnt, bitrecv);
                                
                            if (enabled[12] && selected[12])
                                scratchpadr12 = setnbit(scratchpadr12, 2 + scratchpadbyte, scratchpadcnt, bitrecv);
                                
                            if (enabled[13] && selected[13])
                                scratchpadr13 = setnbit(scratchpadr13, 2 + scratchpadbyte, scratchpadcnt, bitrecv);
                                
                            if (enabled[14] && selected[14])
                                scratchpadr14 = setnbit(scratchpadr14, 2 + scratchpadbyte, scratchpadcnt, bitrecv);
                                
                            if (enabled[15] && selected[15])
                                scratchpadr15 = setnbit(scratchpadr15, 2 + scratchpadbyte, scratchpadcnt, bitrecv);

                            if (scratchpadcnt == 7)
                                scratchpadbyte = scratchpadbyte + 1;

                            scratchpadcnt = scratchpadcnt + 1;
                        end

                        duration1 = 0;
                    end

                    if (scratchpadbyte == 3) begin
                        crcstate       = CRCSTATE_INVALID;
                        scratchpadbyte = 0;
                        scratchpadcnt  = 0;
                        duration1      = 0;
                        selected       = 0;
                        session        = SESSION_IDLE;
                    end
                end
                SESSION_CONVERTTEMP: begin
                    duration1 = duration1 + 1;
                    duration2 = duration2 + 1;

                    if (!flag && selected != 0) begin
                        if (!sigin)
                            duration1 = 0;

                        if (duration1 > (1 * US)) begin
                            flag   = 1;
                            sigout = 1;
                        end
                    end
                    else begin
                        if (duration1 > (60 * US)) begin
                            duration1 = 0;
                            flag      = 0;
                            sigout    = 0;
                        end
                    end

                    if (enabled[0] && selected[0]) begin
                        if (duration2 >= convtime[resolution(scratchpadr0)]) begin
                            scratchpadr0 = settemp(scratchpadr0, envtemp0);

                            if (isalarm(scratchpadr0, envtempi[0]))
                                alarm0 = 1;
                            else
                                alarm0 = 0;

                            selected[0] = 0;
                        end
                    end
                    
                    if (enabled[1] && selected[1]) begin
                        if (duration2 >= convtime[resolution(scratchpadr1)]) begin
                            scratchpadr1 = settemp(scratchpadr1, envtemp1);

                            if (isalarm(scratchpadr1, envtempi[1]))
                                alarm1 = 1;
                            else
                                alarm1 = 0;

                            selected[1] = 0;
                        end
                    end
                    
                    if (enabled[2] && selected[2]) begin
                        if (duration2 >= convtime[resolution(scratchpadr2)]) begin
                            scratchpadr2 = settemp(scratchpadr2, envtemp2);

                            if (isalarm(scratchpadr2, envtempi[2]))
                                alarm2 = 1;
                            else
                                alarm2 = 0;

                            selected[2] = 0;
                        end
                    end
                    
                    if (enabled[3] && selected[3]) begin
                        if (duration2 >= convtime[resolution(scratchpadr3)]) begin
                            scratchpadr3 = settemp(scratchpadr3, envtemp3);

                            if (isalarm(scratchpadr3, envtempi[3]))
                                alarm3 = 1;
                            else
                                alarm3 = 0;

                            selected[3] = 0;
                        end
                    end
                    
                    if (enabled[4] && selected[4]) begin
                        if (duration2 >= convtime[resolution(scratchpadr4)]) begin
                            scratchpadr4 = settemp(scratchpadr4, envtemp4);

                            if (isalarm(scratchpadr4, envtempi[4]))
                                alarm4 = 1;
                            else
                                alarm4 = 0;

                            selected[4] = 0;
                        end
                    end
                    
                    if (enabled[5] && selected[5]) begin
                        if (duration2 >= convtime[resolution(scratchpadr5)]) begin
                            scratchpadr5 = settemp(scratchpadr5, envtemp5);

                            if (isalarm(scratchpadr5, envtempi[5]))
                                alarm5 = 1;
                            else
                                alarm5 = 0;

                            selected[5] = 0;
                        end
                    end
                    
                    if (enabled[6] && selected[6]) begin
                        if (duration2 >= convtime[resolution(scratchpadr6)]) begin
                            scratchpadr6 = settemp(scratchpadr6, envtemp6);

                            if (isalarm(scratchpadr6, envtempi[6]))
                                alarm6 = 1;
                            else
                                alarm6 = 0;

                            selected[6] = 0;
                        end
                    end
                    
                    if (enabled[7] && selected[7]) begin
                        if (duration2 >= convtime[resolution(scratchpadr7)]) begin
                            scratchpadr7 = settemp(scratchpadr7, envtemp7);

                            if (isalarm(scratchpadr7, envtempi[7]))
                                alarm7 = 1;
                            else
                                alarm7 = 0;

                            selected[7] = 0;
                        end
                    end
                    
                    if (enabled[8] && selected[8]) begin
                        if (duration2 >= convtime[resolution(scratchpadr8)]) begin
                            scratchpadr8 = settemp(scratchpadr8, envtemp8);

                            if (isalarm(scratchpadr8, envtempi[8]))
                                alarm8 = 1;
                            else
                                alarm8 = 0;

                            selected[8] = 0;
                        end
                    end
                    
                    if (enabled[9] && selected[9]) begin
                        if (duration2 >= convtime[resolution(scratchpadr9)]) begin
                            scratchpadr9 = settemp(scratchpadr9, envtemp9);

                            if (isalarm(scratchpadr9, envtempi[9]))
                                alarm9 = 1;
                            else
                                alarm9 = 0;

                            selected[9] = 0;
                        end
                    end
                    
                    if (enabled[10] && selected[10]) begin
                        if (duration2 >= convtime[resolution(scratchpadr10)]) begin
                            scratchpadr10 = settemp(scratchpadr10, envtemp10);

                            if (isalarm(scratchpadr10, envtempi[10]))
                                alarm10 = 1;
                            else
                                alarm10 = 0;

                            selected[10] = 0;
                        end
                    end
                    
                    if (enabled[11] && selected[11]) begin
                        if (duration2 >= convtime[resolution(scratchpadr11)]) begin
                            scratchpadr11 = settemp(scratchpadr11, envtemp11);

                            if (isalarm(scratchpadr11, envtempi[11]))
                                alarm11 = 1;
                            else
                                alarm11 = 0;

                            selected[11] = 0;
                        end
                    end
                    
                    if (enabled[12] && selected[12]) begin
                        if (duration2 >= convtime[resolution(scratchpadr12)]) begin
                            scratchpadr12 = settemp(scratchpadr12, envtemp12);

                            if (isalarm(scratchpadr12, envtempi[12]))
                                alarm12 = 1;
                            else
                                alarm12 = 0;

                            selected[12] = 0;
                        end
                    end
                    
                    if (enabled[13] && selected[13]) begin
                        if (duration2 >= convtime[resolution(scratchpadr13)]) begin
                            scratchpadr13 = settemp(scratchpadr13, envtemp13);

                            if (isalarm(scratchpadr13, envtempi[13]))
                                alarm13 = 1;
                            else
                                alarm13 = 0;

                            selected[13] = 0;
                        end
                    end
                    
                    if (enabled[14] && selected[14]) begin
                        if (duration2 >= convtime[resolution(scratchpadr14)]) begin
                            scratchpadr14 = settemp(scratchpadr14, envtemp14);

                            if (isalarm(scratchpadr14, envtempi[14]))
                                alarm14 = 1;
                            else
                                alarm14 = 0;

                            selected[14] = 0;
                        end
                    end
                    
                    if (enabled[15] && selected[15]) begin
                        if (duration2 >= convtime[resolution(scratchpadr15)]) begin
                            scratchpadr15 = settemp(scratchpadr15, envtemp15);

                            if (isalarm(scratchpadr15, envtempi[15]))
                                alarm15 = 1;
                            else
                                alarm15 = 0;

                            selected[15] = 0;
                        end
                    end
                    
                    if (selected == 0) begin
                        crcstate  = CRCSTATE_INVALID;
                        duration1 = 0;
                        duration2 = 0;
                        flag      = 0;
                        sigout    = 0;
                        session   = SESSION_IDLE;
                    end
                end
                default: begin

                end
            endcase
        end
    end

endmodule
