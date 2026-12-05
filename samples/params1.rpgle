**free
ctl-opt main(main) dftactgrp(*no) actgrp(*new);

dcl-proc main;

//=================================================================
// BEST PRACTICES
//=================================================================
//
// 1. Use CONST whenever possible.
//
// 2. Use %PASSED before accessing
//    optional parameter.
//
// 3. Use *NOPASS when caller//    may skip parameters.
//
// 4. Use *OMIT when caller
//    explicitly wants to omit a value.
//
// . Use "p" prefix for parameters.

    dcl-pi *n;
        pCustomerName char(20);
        pCustomerAge char(2) const options(*nopass);
    end-pi;

    snd-msg 'The customer name is ' + pCustomerName;
    if %passed(pCustomerAge);
        snd-msg 'and the customer age is ' + pCustomerAge ;
    endif;
    
end-proc;

