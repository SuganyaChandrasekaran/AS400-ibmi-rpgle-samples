**free
ctl-opt main(main) dftactgrp(*no) actgrp(*new);

dcl-proc main;

    //Sorting and searching data in arrays ( %LOOKUP and SORTA )

    dcl-s numbers zoned(3) dim(5);
    dcl-s position int(10);
    dcl-s position2 int(10);
    dcl-s cities varchar(100) dim(5);
    dcl-s names char(20) dim(5);
    dcl-s name char(20);
    dcl-ds customers qualified dim(3);
        customerNumber int(10);
        customerName varchar(50);
        customerBalance zoned(13:12);
        dcl-ds addresses dim(2);
            name varchar(50);
            number zoned(3);
        end-ds;
    end-ds;

    // dcl-s products varchar(100) dim(3);
    // dcl-s i int(10); 

    // products(1) = 'Products 1';
    // products(2) = 'Products 2';
    // products(3) = 'Products 3';

    // for i = 1 to %elem(products);
    //     if products(i) = 'Product 2';
    //         leave;
    //     endif;
    // endfor;

    numbers = %list(10:20:30:40:50);

    position = %lookup(30:numbers);

    snd-msg 'The position of 30 is ' + %char(position);

    cities = %list('CHENNAI':'BANGALORE':'DELHI':'MUMBAI':'COIMBATORE');

    names = %list('SUGANYA':'CHANDRASEKARAN':'SURESH':'MIKE':'DAVID');

    //sort the list in ascending and descending order;
    sorta(d) names;

    if %lookup('CHENNAI':cities) > 0;
        snd-msg 'CHENNAI is in our array';
    else;
        snd-msg 'CHENNAI is not in our array';
    endif;

    for-each name in names;
        snd-msg name;
    endfor;

    customers(1).customerNumber = 1;
    customers(1).customerName = 'Suganya';
    customers(1).customerBalance = 0;
    customers(1).addresses(1).name   = 'My Address';
    customers(1).addresses(1).number = 3;
    customers(1).addresses(2).name   = 'My Address(2)';
    customers(1).addresses(2).number = 5;

    customers(2).customerNumber = 2;
    customers(2).customerName = 'Chandrasekaran';
    customers(2).customerBalance = 0;

    customers(3).customerNumber = 3;
    customers(3).customerName = 'Suresh';
    customers(3).customerBalance = 0;

    position2  = %lookup(2:customers(*).customerNumber);

    snd-msg 'The Customer is in position ' + %char(position2);

    position2  = %lookup(5:customers(1).addresses(*).number);
    snd-msg 'The address of customer 1 with number 5, is in position ' + %char(position2);

    //sorting  in data structure
    sorta(a) customers(*).customerName;

    for position2 = 1 to %elem(customers);
        snd-msg %char(customers(position2).customerNumber) + ' ' + 
        customers(position2).customerName;
    endfor;
end-proc;