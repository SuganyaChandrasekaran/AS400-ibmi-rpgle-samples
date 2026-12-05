**free
ctl-opt main(main) dftactgrp(*no) actgrp(*new);

dcl-proc main;

    dcl-s customerNumber zoned(5);
    dcl-s customerName varchar(40);

    customerNumber = 2;

    exec sql include sqlca;

    exec sql
         SELECT customerName INTO :customerName
         FROM SUGANIBMI1.MyCustomers
         WHERE customerNumber = :customerNumber;

    if sqlcode <> 0;
        snd-msg 'Error IN CUSTOMER1 PGM' %target(*self:2);
    else;
        snd-msg 'Name= ' + customerName  %target(*self:2);
    endif;

end-proc;

