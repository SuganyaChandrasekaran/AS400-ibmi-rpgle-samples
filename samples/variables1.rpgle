**free
ctl-opt main(main) dftactgrp(*no) actgrp(*new);

dcl-proc main;

    // Declare constants(dcl-c) - UPPERCASE
    dcl-c COMPANYNAME 'DCG Corporation';
    dcl-c MAXCUSTOMERS 100;
    dcl-c TAXRATE 0.23; 

    // Declare standalone(dcl-s) variables - lowercase CamelCase for multiple words.
        //CHARACTER TYPES
    dcl-s messageToUsers char(30);
    dcl-s varyingName varchar(20);    
    dcl-s fixedName char(20) inz('Default Name');
        //NUMERIC Types
    dcl-s price packed(9:2); //possible values 999999999.99 - used for currency value,decimal, database values
    dcl-s total Zoned(5); //possible values -99999 or 0 or 99999  file variables to display fields
    dcl-s count int(10) inz(8); //value 8 counters,loop, indexes. inz -- initialization of fields
    
    dcl-s counter int(10);

    messageToUsers = 'Learning RPG';
    price = 99.99;
    //COMPANYNAME = 'Other company Name'

    snd-msg 'messageToUsers= ' + messageToUsers  %target(*self:2);
    snd-msg 'COMPANYNAME= ' + COMPANYNAME  %target(*self:2);

    total = price * TAXRATE;

    snd-msg ('total= ' + %char(total))  %target(*self:2);

end-proc;
