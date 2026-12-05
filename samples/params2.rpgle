**free
ctl-opt main(main) dftactgrp(*no) actgrp(*new);

dcl-proc main;

    dcl-pr PARAMS1 extpgm('SUGANIBMI1/PARAMS1');
        *n char(20);
        *n char(2) const options(*nopass);
    end-pr;
    
    dcl-s customerName char(20);

    customerName = 'Suganya';
    PARAMS1(customerName);
    customerName = 'Chandrasekaran';
    PARAMS1(customerName: '28');

end-proc;



