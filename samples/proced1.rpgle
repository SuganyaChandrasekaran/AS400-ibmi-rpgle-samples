**free
ctl-opt main(main) dftactgrp(*no) actgrp(*new);

//Procedure is a reusable block of code that performs a specific task.

// PROCEDURES VS SUBROUTINES
//====================================================================
//
// Procedure
// ---------
// ✔ Receives parameters
// ✔ Returns values
// ✔ Supports local variables
// ✔ Reusable
// ✔ Modern RPG approach
//
//
// Subroutine (BEGSR / ENDSR) older rpg style
// --------------------------
// ✘ Cannot receive parameters
// ✘ Cannot return values
// ✘ No local variables
// ✘ Uses global variables only

dcl-s gCompanyName varchar(40) inz('My Company Inc.');
dcl-proc main;

    dcl-s gTotal packed(9:2);
    dcl-s pSample packed(9:2);
    dcl-s pShipping packed(9:2);

    gTotal = calculatePrice(
        10:
        3:
        10
    );

    snd-msg 'The total amount for this item is ' +%editc(gTotal:'1');

     pShipping = calculateShipping(
        120:
        'INR':
        *on
    );

    snd-msg 'The total Shipping cost for this item is ' +%editc(pShipping:'1');

end-proc;


dcl-proc calculatePrice;

    dcl-pi *n packed(9:2);
        pUnitPrice packed(9:2) const;
        pQuantity  packed(5)   const;
        pDiscount  packed(5:2) const;
    end-pi;
    dcl-s pSubtotal packed(9:2);

    pSubtotal = pUnitPrice * pQuantity;

    return pSubtotal - (pSubtotal * pDiscount / 100);

end-proc;

dcl-proc calculateShipping;

    dcl-pi *n packed(9:2);
        pOrderAmount packed(7:2) const;
        pShipZone char(3) const;
        pIsExpress ind const;
    end-pi;

    dcl-s pBaseFee packed (5:2);
    dcl-s pTotalShip packed(7:2);

    if pOrderAmount >= 200;
        return 0; 
    endif;

    select pShipZone;
    when-is 'INR';
        pBaseFee = 5.99;
    when-is 'EUR';
        pBaseFee = 12.50;
    when-is 'USA';
        pBaseFee = 25;
    endsl;

    if pIsExpress;
        pTotalShip = pBaseFee + 15;
    else;
        pTotalShip = pBaseFee;
    endif;

    return pTotalShip;

end-proc;