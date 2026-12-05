**free
ctl-opt main(main) dftactgrp(*no) actgrp(*new);

dcl-proc main;
    //Variable-Dimension Arrays (AUTO and VAR)
    //An auto automatic array allocates storage dynamically when the procedure starts.
    //A variable-size array allows the number of active elements to change.

    // *VAR
    // -----
    // - Maximum size is fixed.
    // - Active elements start at 0.
    // - Programmer controls active size using %ELEM().

    // *AUTO
    // ------
    // - Maximum size is fixed.
    // - Array grows automatically.
    // - No need to manage %ELEM() manually.
    
    // WHEN TO USE?
    // ------------
    // Fixed Array:
    //   Months, Days of Week, Status Codes
    //
    // *VAR:
    //   Need explicit control over active elements
    //
    // *AUTO:
    //   Reading files
    //   Reading APIs
    //   Reading JSON
    //   Dynamic lists
    //
    // BEST PRACTICE:
    //   Use %ELEM(array) in loops.

    // dcl-s customerNameS varchar(500) dim(*var:1000);
    dcl-s customerNameS varchar(40) dim(*auto:1000);
    dcl-s customerName varchar(40);

    customerNames(*next) = 'Suganya';
    customerNames(*next) = 'Suresh';
    customerNames(*next) = 'Chandrasekaran';
    customerNames(*next) = 'John';
    customerNames(*next) = 'Mary';
    
    for-each customerName in customerNameS;
        snd-msg customerName;
    endfor;

    customerNames(*next) = 'Other Names';

    for-each customerName in customerNameS;
        snd-msg customerName;
    endfor;

    %elem(customerNames) = 2;
    
    for-each customerName in customerNameS;
        snd-msg customerName;
    endfor;

end-proc;

