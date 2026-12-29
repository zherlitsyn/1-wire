//--------------------------------------------------------------------------------
//-- Company:  zherlitsyn
//-- Engineer: zherlitsyn
//--
//-- Create Date:    16:32:07 07/29/2025
//-- Design Name:
//-- Module Name:    onewire
//-- Project Name:   onewire_ise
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
module onewire(
    input             clk,
    input             rst,
    input             sigin,
    output reg        sigout,
    output reg        alarm,
    output reg [63:0] tick,
    output reg [ 7:0] scratchpadcrc,
    output reg [63:0] scratchpadr,
    input      [63:0] scratchpadw,
    input             scratchpadupd,
    input      [63:0] rom,
    input      [15:0] envtemp,

    // Private
    output reg [ 3:0] session,
    output reg [31:0] duration0,
    output reg [31:0] duration1,
    output reg [31:0] duration2,
    output reg [ 7:0] command,
    output reg [ 2:0] commandcnt,
    output reg [ 5:0] romcnt,
    output reg [ 7:0] crc_c,
    output reg [ 7:0] crc_q,
    output reg [ 1:0] crcstate,
    output reg [ 2:0] scratchpadcnt,
    output reg [ 3:0] scratchpadbyte,
    output reg        flag,
    output reg        selected,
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

    // Conversion time table
    reg  [31:0] convtime [ 3:0];

    // Integer part of envtemp
    wire [ 7:0] envtempi;
    assign envtempi = envtemp[11:4];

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
        input [15:0] temp;
    begin
        if ($signed(envtempi) > $signed(getnbyte(scratchpad, 2))  ||
            $signed(envtempi) < $signed(getnbyte(scratchpad, 3)))
            isalarm = 1;
        else
            isalarm = 0;
    end
    endfunction

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            session        = SESSION_IDLE;
            duration0      = 0;
            duration1      = 0;
            duration2      = 0;
            command        = 0;
            commandcnt     = 0;
            scratchpadcnt  = 0;
            scratchpadbyte = 0;
            flag           = 0;
            alarm          = 0;
            selected       = 0;
            searchalarm    = 0;

            crc_c          = 0;
            crc_q          = 0;
            crcstate       = CRCSTATE_INVALID;

            // Byte 0: 'h50 - Temperature LSB (50h)
            // Byte 1: 'h05 - Temperature MSB (05h)
            // Byte 2: 'h7F - T_H Register (Alarm condition)
            // Byte 3: 'hFF - T_L Register (Alarm condition)
            // Byte 4: 'h7F - Configuration Register (Resolution)
            //                1F (9bit), 3F (10bit), 5F (11 it), 7F (12bit, def)
            // Byte 5: 'hFF - Reserved (FFh)
            // Byte 6: 'h00 - Reserved
            // Byte 7: 'h10 - Reserved (10h)
            scratchpadr    = 'h1000FF7FFF7F0550;
            // Byte 8: 'h00 - CRC (on reset DCh)
            scratchpadcrc  = 'h00;

            convtime[0]    = (93750  * US); // 93.75 ms (t_CONV/8)
            convtime[1]    = (187500 * US); // 187.5 ms (t_CONV/4) 
            convtime[2]    = (375000 * US); // 375   ms (t_CONV/2) 
            convtime[3]    = (750000 * US); // 750   ms (t_CONV)

            tick           = 0;
        end
        else begin
            tick = tick + 1;

            if (scratchpadupd) begin
                scratchpadr = scratchpadw;
                crcstate    = CRCSTATE_INVALID;
            end

            // Recalculate CRC of scratchpad (Only if required)
            if (crcstate != CRCSTATE_VALID) begin

                if (crcstate == CRCSTATE_CALC) begin
                    crc_c          = crc(crc_q, getnbyte(scratchpadr, scratchpadbyte));
                    scratchpadbyte = scratchpadbyte + 1;
                    crcstate       = CRCSTATE_SWAP;
                end
                else begin
                    if (crcstate == CRCSTATE_SWAP)
                        crc_q = crc_c;
                    else
                        crc_q = 0;

                    crcstate = CRCSTATE_CALC;
                end

                if (scratchpadbyte == 8) begin
                    crcstate       = CRCSTATE_VALID;
                    scratchpadcrc  = crc_c;
                    scratchpadbyte = 0;
                    crc_c          = 0;
                    crc_q          = 0;
                end
            end

            // Measure impulse duration
            if (sigin)
                duration0 = duration0 + 1;
            else
                duration0 = 0;

            // Detected "Reset" command
            if (duration0 >= (480 * US)) begin
                duration0      = 0;
                duration1      = 0;
                duration2      = 0;
                command        = 0;
                commandcnt     = 0;
                romcnt         = 0;
                scratchpadcnt  = 0;
                scratchpadbyte = 0;
                selected       = 0;
                searchalarm    = 0;
                flag           = 0;
                crc_c          = 0;
                crc_q          = 0;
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
                            COMMAND_SEARCHROM:   session = SESSION_SEARCHROM0;
                            COMMAND_SEARCHALARM: begin
                                session     = SESSION_SEARCHROM0;
                                searchalarm = 1;
                            end
                            COMMAND_SKIPROM:     begin
                                session     = SESSION_READCMD;
                                selected    = 1;
                            end
                            default:             session = SESSION_IDLE;
                        endcase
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
                            if (rom[romcnt])
                                sigout = 1;
                            else
                                sigout = 0;
                        end
                        else
                            sigout = 0;

                        if (duration1 >= (60 * US)) begin
                            if (romcnt == 63) begin
                                selected = 1;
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
                        if (duration1 >= (1 * US) && duration1 <= (15 * US)) begin
                            if (rom[romcnt] == 1) begin
                                if (romcnt == 63) begin
                                    selected = 1;
                                    romcnt   = 0;
                                    session  = SESSION_READCMD;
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
                        else if (duration1 >= (60 * US) && duration1 <= (120 * US)) begin
                            if (rom[romcnt] == 0) begin
                                if (romcnt == 63) begin
                                    selected = 1;
                                    romcnt   = 0;
                                    session  = SESSION_READCMD;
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
                        if (((!flag) ? (rom[romcnt]) : (!rom[romcnt])))
                            sigout = 0;
                        else
                            sigout = 1;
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
                        if (duration1 >= (1 * US) && duration1 <= (15 * US)) begin
                            if (rom[romcnt] == 1 && (searchalarm ? alarm : 1)) begin
                                if (romcnt == 63) begin
                                    selected    = 1;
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
                        else if (duration1 >= (60 * US) && duration1 <= (120 * US)) begin
                            if (rom[romcnt] == 0 && (searchalarm ? alarm : 1)) begin
                                if (romcnt == 63) begin
                                    selected    = 1;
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
                                if (getnbit(scratchpadr, scratchpadbyte, scratchpadcnt))
                                    sigout = 0;
                                else
                                    sigout = 1;
                            end
                            else begin
                                if (scratchpadcrc[scratchpadcnt])
                                    sigout = 0;
                                else
                                    sigout = 1;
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
                        if (duration1 >= (1 * US) && duration1 <= (15 * US)) begin
                            scratchpadr = setnbit(scratchpadr, 2 + scratchpadbyte, scratchpadcnt, 1);

                            if (scratchpadcnt == 7)
                                scratchpadbyte = scratchpadbyte + 1;

                            scratchpadcnt = scratchpadcnt + 1;
                        end
                        else if (duration1 >= (60 * US) && duration1 <= (120 * US)) begin
                            scratchpadr = setnbit(scratchpadr, 2 + scratchpadbyte, scratchpadcnt, 0);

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

                    if (!flag) begin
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

                    if (duration2 >= convtime[resolution(scratchpadr)]) begin
                        scratchpadr = settemp(scratchpadr, envtemp);

                        if (isalarm(scratchpadr, envtemp))
                            alarm = 1;
                        else
                            alarm = 0;

                        crcstate  = CRCSTATE_INVALID;
                        duration1 = 0;
                        duration2 = 0;
                        selected  = 0;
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
