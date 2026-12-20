#importonce

// Hardware register names for the C64.
// Started from a constants file found online (original source unknown, see README).
// KERNAL descriptions: https://sta.c64.org/cbm64krnfunc.html

// Misc - Must be categorized later...
// and better names welcome...
.const DEFAULT_IRQ_HANDLER_WITH_CURSOR = $ea31
.const DEFAULT_IRQ_HANDLER_WITHOUT_CURSOR = $ea81

// Interrupt
.const IRQ_SERVICE_ADDRESS      = $0314
.const IRQ_SERVICE_ADDRESS_LO   = $0314
.const IRQ_SERVICE_ADDRESS_HI   = $0315

CIA1: {
	.label DATA_PORT_A    = $dc00
	.label DATA_PORT_B    = $dc01
	.label CONTROL_STATUS = $dc0d
	.label DATA_DIR_A      = $dc02
	.label DATA_DIR_B      = $dc03
	.label TIMER_A_LO      = $dc04
	.label TIMER_A_HI      = $dc05
	.label TIMER_B_LO      = $dc06
	.label TIMER_B_HI      = $dc07
	.label TOD_10THS       = $dc08
	.label TOD_SECONDS     = $dc09
	.label TOD_MINUTES     = $dc0a
	.label TOD_HOURS       = $dc0b
	.label SERIAL_DATA     = $dc0c
	.label TIMER_A_CONTROL = $dc0e
	.label TIMER_B_CONTROL = $dc0f
}

CIA2: {
	.label DATA_PORT_A    = $dd00
	.label DATA_PORT_B    = $dd01
	.label CONTROL_STATUS = $dd0d
	.label DATA_DIR_A      = $dd02
	.label DATA_DIR_B      = $dd03
	.label TIMER_A_LO      = $dd04
	.label TIMER_A_HI      = $dd05
	.label TIMER_B_LO      = $dd06
	.label TIMER_B_HI      = $dd07
	.label TOD_10THS       = $dd08
	.label TOD_SECONDS     = $dd09
	.label TOD_MINUTES     = $dd0a
	.label TOD_HOURS       = $dd0b
	.label SERIAL_DATA     = $dd0c
	.label TIMER_A_CONTROL = $dd0e
	.label TIMER_B_CONTROL = $dd0f
}


VIC: {
	.label SPRITE_0_X               = $d000
	.label SPRITE_0_Y               = $d001
	.label SPRITE_1_X               = $d002
	.label SPRITE_1_Y               = $d003
	.label SPRITE_2_X               = $d004
	.label SPRITE_2_Y               = $d005
	.label SPRITE_3_X               = $d006
	.label SPRITE_3_Y               = $d007
	.label SPRITE_4_X               = $d008
	.label SPRITE_4_Y               = $d009
	.label SPRITE_5_X               = $d00a
	.label SPRITE_5_Y               = $d00b
	.label SPRITE_6_X               = $d00c
	.label SPRITE_6_Y               = $d00d
	.label SPRITE_7_X               = $d00e
	.label SPRITE_7_Y               = $d00f
	.label SPRITE_MSB_X             = $d010 // Sprite 0-7 horizontal position MSB
	.label VERTICAL_CONTROL         = $d011 // RST8 ECM- BMM- DEN- RSEL [   YSCROLL   ]
	.label RASTER_COUNTER           = $d012
	.label LIGHT_PEN_X              = $d013
	.label LIGHT_PEN_Y              = $d014
	.label SPRITE_ENABLE            = $d015
	.label HORIZONTAL_CONTROL       = $d016 //  RES- MCM- CSEL [   XSCROLL   ]
	.label SPRITE_EXPAND_Y          = $d017
	.label MEM_POINTERS             = $d018 // VM13 VM12 VM11 VM10 CB13 CB12 CB11 ----
	.label INTERRUPT_STATUS         = $d019 // IRQ- ---- ---- ---- ILP- IMMC IMBC IRST
	.label INTERRUPT_CONTROL        = $d01a // ---- ---- ---- ---- ELP- EMMC EMBC ERST
	.label SPRITE_PRIORITY          = $d01b
	.label SPRITE_MULTICOLOR        = $d01c
	.label SPRITE_EXPAND_X          = $d01d
	.label SPRITE_COLLISION_SPR     = $d01e
	.label SPRITE_COLLISION_DATA    = $d01f
	.label BORDER_COLOR             = $d020
	.label BACKGROUND_COLOR         = $d021
	.label BACKGROUND_COLOR_1       = $d022
	.label BACKGROUND_COLOR_2       = $d023
	.label BACKGROUND_COLOR_3       = $d024
	.label SPRITE_MULTICOLOR_0      = $d025
	.label SPRITE_MULTICOLOR_1      = $d026
	.label SPRITE_0_COLOR           = $d027
	.label SPRITE_1_COLOR           = $d028
	.label SPRITE_2_COLOR           = $d029
	.label SPRITE_3_COLOR           = $d02a
	.label SPRITE_4_COLOR           = $d02b
	.label SPRITE_5_COLOR           = $d02c
	.label SPRITE_6_COLOR           = $d02d
	.label SPRITE_7_COLOR           = $d02e
}
// KERNAL routines
SID: {
	.label VOICE_1_FREQ_LO         = $d400
	.label VOICE_1_FREQ_HI         = $d401
	.label VOICE_1_PULSE_LO        = $d402
	.label VOICE_1_PULSE_HI        = $d403
	.label VOICE_1_CONTROL         = $d404
	.label VOICE_1_ATTACK_DECAY    = $d405
	.label VOICE_1_SUSTAIN_RELEASE = $d406
	.label VOICE_2_FREQ_LO         = $d407
	.label VOICE_2_FREQ_HI         = $d408
	.label VOICE_2_PULSE_LO        = $d409
	.label VOICE_2_PULSE_HI        = $d40a
	.label VOICE_2_CONTROL         = $d40b
	.label VOICE_2_ATTACK_DECAY    = $d40c
	.label VOICE_2_SUSTAIN_RELEASE = $d40d
	.label VOICE_3_FREQ_LO         = $d40e
	.label VOICE_3_FREQ_HI         = $d40f
	.label VOICE_3_PULSE_LO        = $d410
	.label VOICE_3_PULSE_HI        = $d411
	.label VOICE_3_CONTROL         = $d412
	.label VOICE_3_ATTACK_DECAY    = $d413
	.label VOICE_3_SUSTAIN_RELEASE = $d414
	.label FILTER_CUTOFF_LO       = $d415
	.label FILTER_CUTOFF_HI       = $d416
	.label FILTER_CONTROL         = $d417 // resonance, filter routing
	.label VOLUME                 = $d418 // filter mode, volume
	.label POT_X                  = $d419
	.label POT_Y                  = $d41a
	.label OSCILLATOR_3           = $d41b
	.label ENVELOPE_3             = $d41c
}

KERNAL: {
	.label SCINIT = $ff81 // Initialize VIC; restore default input/output to keyboard/screen; clear screen; set PAL/NTSC switch and interrupt timer.
	.label IOINIT = $ff84 // Initialize CIA's, SID volume; setup memory configuration; set and start interrupt timer.
	.label RAMTAS = $ff87 // Clear memory addresses $0002-$0101 and $0200-$03ff; run memory test and set start and end address of BASIC work area accordingly; set screen memory to $0400 and datasette buffer to $033c.
	.label RESTOR = $ff8a // Fill vector table at memory addresses $0314-$0333 with default values.
	.label VECTOR = $ff8d // Copy vector table at memory addresses $0314-$0333 from or into user table.
	.label SETMSG = $ff90 // Set system error display switch at memory address $009d.
	.label LSTNSA = $ff93 // Send LISTEN secondary address to serial bus. (Must call LISTEN beforehands.)
	.label TALKSA = $ff96 // Send TALK secondary address to serial bus. (Must call TALK beforehands.)
	.label MEMBOT = $ff99 // Save or restore start address of BASIC work area.
	.label MEMTOP = $ff9c // Save or restore end address of BASIC work area.
	.label SCNKEY = $ff9f // Query keyboard; put current matrix code into memory address $00cb, current status of shift keys into memory address $028d and PETSCII code into keyboard buffer.
	.label SETTMO = $ffa2 // Unknown. (Set serial bus timeout.)
	.label IECIN  = $ffa5 // Read byte from serial bus. (Must call TALK and TALKSA beforehands.)
	.label IECOUT = $ffa8 // Write byte to serial bus. (Must call LISTEN and LSTNSA beforehands.)
	.label UNTALK = $ffab // Send UNTALK command to serial bus.
	.label UNLSTN = $ffae // Send UNLISTEN command to serial bus.
	.label LISTEN = $ffb1 // Send LISTEN command to serial bus.
	.label TALK   = $ffb4 // Send TALK command to serial bus.
	.label READST = $ffb7 // Fetch status of current input/output device, value of ST variable. (For RS232, status is cleared.)
	.label SETLFS = $ffba // Set file parameters.
	.label SETNAM = $ffbd // Set file name parameters.
	.label OPEN   = $ffc0 // Open file. (Must call SETLFS and SETNAM beforehands.)
	.label CLOSE  = $ffc3 // Close file.
	.label CHKIN  = $ffc6 // Define file as default input. (Must call OPEN beforehands.)
	.label CHKOUT = $ffc9 // Define file as default output. (Must call OPEN beforehands.)
	.label CLRCHN = $ffcc // Close default input/output files (for serial bus, send UNTALK and/or UNLISTEN); restore default input/output to keyboard/screen.
	.label CHRIN  = $ffcf // Read byte from default input (for keyboard, read a line from the screen). (If not keyboard, must call OPEN and CHKIN beforehands.)
	.label CHROUT = $ffd2 // Write byte to default output. (If not screen, must call OPEN and CHKOUT beforehands.)
	.label LOAD   = $ffd5 // Load or verify file. (Must call SETLFS and SETNAM beforehands.)
	.label SAVE   = $ffd8 // Save file. (Must call SETLFS and SETNAM beforehands.)
	.label SETTIM = $ffdb // Set Time of Day, at memory address $00a0-$00a2.
	.label RDTIM  = $ffde // read Time of Day, at memory address $00a0-$00a2.
	.label STOP   = $ffe1 // Query Stop key indicator, at memory address $0091; if pressed, call CLRCHN and clear keyboard buffer.
	.label GETIN  = $ffe4 // Read byte from default input. (If not keyboard, must call OPEN and CHKIN beforehands.)
	.label CLALL  = $ffe7 // Clear file table; call CLRCHN.
	.label UDTIM  = $ffea // Update Time of Day, at memory address $00a0-$00a2, and Stop key indicator, at memory address $0091.
	.label SCREEN = $ffed // Fetch number of screen rows and columns.
	.label PLOT   = $fff0 // Save or restore cursor position.
	.label IOBASE = $fff3 // Fetch CIA #1 base address.

	.label NMI_ADDRESS   = $fffa
	.label RESET_ADDRESS = $fffc
	.label IRQ_ADDRESS   = $fffe
}
