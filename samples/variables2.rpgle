**free
ctl-opt main(main) dftactgrp(*no) actgrp(*new);

dcl-proc main;

    //Constants
    dcl-c TAX 21;

    //Standalone variables
    dcl-s customerName varchar(40) inz('SUGANYA CHANDRASEKARAN');
    dcl-s price zoned(7:2);
    dcl-s totalPrice zoned(9:2);

    //Assign a value to price
    price = 100;

    //Calculate the total price (including taxes)
    totalPrice = price + (price * TAX / 100);

    //Display Results
    snd-msg 'Customer : ' + customerName;
    snd-msg 'Price : ' + %char(price);
    snd-msg 'Total with TAX: ' + %char(totalPrice);  

end-proc;