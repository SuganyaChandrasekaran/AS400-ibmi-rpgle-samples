**free
ctl-opt main(main) dftactgrp(*no) actgrp(*new);

dcl-proc main;

    //Advanced arrays in RPG ( %LIST, FOR-EACH, WHEN-IS, WHEN-IN, %RANGE )
    
    dcl-s i int(10);

    dcl-s customerType char(1);
    dcl-s currentName varchar(20);
    dcl-s names varchar(20) dim(3);
    dcl-s customerAge packed(2);
    dcl-s numbers int(10) dim(5);

    // names(1) = 'Suganya';
    // names(2) = 'Chandrasekaran'; 
    // names(3) = 'Suresh';

    names = %list('Suganya':'Chandrasekaran':'Suresh');
    customerType = 'B';
    customerAge = 33;
    numbers = %list(10:20:30:40:50);

    // if  customerType = 'A' or
    //     customerType = 'B' or
    //     customerType = 'C' or
    //     customerType = 'D'

    //     //some code
    // endif; 

    if customerType in %list('A':'B':'C':'D');
         snd-msg 'Customer Type:' + customerType;
    else;
        snd-msg 'Customer Type Not Found ' + customerType;
    endif;

   for i = 1 to %elem(names);
        snd-msg names(i);
   endfor;

    //foreach without index and counters we can iterate
    for-each CurrentName in names;
        snd-msg 'CurrentName:' + CurrentName;
    endfor;

    //if with %list
    if customerType in  %list('A':'B':'C');
        snd-msg 'Customer type is allowed';
    endif;

    //SELECT using when-in
    select customerType;
    when-in %list('A':'B':'C');
        snd-msg 'Priority Customer';
    when-is 'D';
        snd-msg 'Normal Customer';
    other;
        snd-msg 'Non Priority Customer';
    endsl;

    //SELECT using when-in with range
    select customerAge;
    when-in %range(1:18);
        snd-msg 'Young Customers';
    when-in %range(19:35);
        snd-msg 'Adult Customers';
    when-in %range(36:60);
        snd-msg 'Veteran Customers';
    other;
        snd-msg 'Old customers';
    endsl;

end-proc;
