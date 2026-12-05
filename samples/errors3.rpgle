**free
ctl-opt main(main) dftactgrp(*no) actgrp(*new);

dcl-proc main;

    dcl-s gName varchar(30);    

    monitor;
        gName = getCustomerName(777);

    on-excp 'CPF9898';
        gName = 'Unknown';
        snd-msg 'Customer was not found, using default name.';
    endmon;
    snd-msg 'Customer name:' + gName;

end-proc;

dcl-proc getCustomerName;
    dcl-pi *n varchar(30);
        pCustomerNumber packed(7) const;
    end-pi;
    dcl-s pName varchar(30);

    //...code that searched the customer....
   
    // if customer doesn't exists
    snd-msg *escape 'Customer not found';
    //endif;

    return pName;

end-proc;
