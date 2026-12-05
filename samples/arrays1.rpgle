**free
ctl-opt main(main) dftactgrp(*no) actgrp(*new);

dcl-proc main;

    //Arrays & Data Structures Explained

    //An Array is a collection of elements of the same data type stored under one variable name.
    //In RPGLE, arrays are 1-based, not 0-based. numbers(1) and cannot use numbers(0)
    dcl-s numbers  int(10) dim(5);
    dcl-s i int(10);
    //For an array, INZ(value) initializes every element of the array with the same value unless individual values are specified using INZ(value1 : value2 : ...).
    dcl-s myNumbers packed(5) dim(10) inz(33); 
    dcl-s myLetters char(1) dim(5) inz('X');

    //declaring data structure dcl-ds
    // The QUALIFIED keyword requires accessing subfields using the structure name, such as customer.id and customer.name, which helps avoid naming conflicts.
    dcl-ds customer qualified;
        id int(10);
        name varchar(40);
        balance packed(9:2);
    end-ds;

    dcl-s j int(20);
    dcl-s searchId int(10) inz(2);
    dcl-s found ind inz(*off);

    dcl-ds customers qualified dim(3);
        id int(10);
        name varchar(40);
        balance packed(9:2);
    end-ds;

    // numbers(1) = 10;
    // numbers(2) = 20;
    // numbers(3) = 30;
    // numbers(4) = 40;

    // snd-msg 'Value:' + %char(numbers(1));

    for i = 1 to %elem(numbers);

        numbers(i) = i * 10;

    endfor;

    for i = 1 to %elem(numbers);

        snd-msg 'Value:' + %char(numbers(i));

    endfor;

    snd-msg %char(myNumbers(5));

    myNumbers(5) = 2;
    snd-msg %char(myNumbers(5));

    clear myNumbers; //CLEAR → sets a variable to its type's default value (0, blanks, *OFF).
    snd-msg %char(myNumbers(5));

    reset myNumbers; //RESET → restores a variable to its original INZ() value.
    snd-msg %char(myNumbers(5));

    customer.id = 1;
    customer.name = 'Suganya';
    customer.balance = 1000;

    snd-msg 'Customer Name:' + customer.name;

    customers(1).id = 1;
    customers(1).name = 'Chandrasekaran';
    customers(1).balance = 100.50;
    customers(2).id = 2;
    customers(2).name = 'John';
    customers(2).balance = 80.25;
    customers(3).id = 3;
    customers(3).name = 'Mike';
    customers(3).balance = 50.34;

    for j = 1 to %elem(customers);

        snd-msg 'Customer ' + %char(customers(j).id) + ' is ' + customers(j).name;

        if customers(j).id = searchId;
            snd-msg 'Customer found : ' + customers(j).name;
            snd-msg 'Customer Balance: ' + %char(customers(j).balance);
            found = *on;
            leave;
        endif;
    endfor;

    if not found;
        snd-msg 'Customer Not Found';
    endif;

end-proc;