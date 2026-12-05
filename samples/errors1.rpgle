**free
ctl-opt main(main) dftactgrp(*no) actgrp(*new);

//====================================================================
// TOPIC: ERROR HANDLING IN RPGLE
//====================================================================
//
// Why Error Handling?
// -------------------
// Programs can fail due to:
//
// - Division by zero
// - Invalid array index
// - Missing files
// - Missing libraries
// - Failed API calls
// - Unexpected system messages
//
// Without error handling:
// Program crashes
//
// With error handling:
// Program continues safely
//
// Syntax:
//
// monitor;
//
//     Code that might fail;
//
// on-error;
//
//     Error handling code;
//
// endmon;

dcl-proc main;

    dcl-s gAmount  zoned(13:2);
    dcl-s gDivisor zoned(13:2);
    dcl-s gResult  zoned(13:2);

    gAmount  = 100;
    gDivisor = 0;

    monitor;

        gResult = gAmount / gDivisor;

    // on-error;
    //     gResult = 0;
    //     snd-msg 'Division failed, result set to zero.';

        // %status Returns the runtime error code.
        // select;
        // when %status = 00102;
        //     snd-msg 'Division by zero detected.';
        // when %status = 00121;
        //     snd-msg 'Array out of index bound';
        // other;
        //     snd-msg 'Unexpected Error:' + %char(%status);
        // endsl;

    on-error 00102;
        gResult = 0;
        snd-msg 'Division by zero, using zero as result.';
    
    on-error 00121;
        gResult = 0;
        snd-msg 'Other error';
    endmon;

    snd-msg 'Division = ' + %editc(gResult:'4');

end-proc;

