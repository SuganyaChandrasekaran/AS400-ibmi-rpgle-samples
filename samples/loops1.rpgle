**free
ctl-opt main(main) dftactgrp(*no) actgrp(*new);

dcl-proc main;

    dcl-s i int(10);
    dcl-s counter int(10) inz(1);

//for Loop
    for i = 1 to 10 by 2;
            snd-msg 'Value:'  + %char(i);
    endfor;

    for i = 10 downto 1 by 2;
            snd-msg 'Second Value:'  + %char(i);
    endfor;

    for i = 1 to 10;

        if i = 5;
            snd-msg 'Number 5 found';
            //leave; //exit from the program
            iter;
        endif;
        snd-msg 'Value' + %char(i);

    endfor;

//do while loop dow - Condition checked BEFORE entering the loop.
    dow counter <= 10;

        snd-msg 'Do while Value:' + %char(counter);
        counter += 1;

    enddo;

//do until dou - Condition checked AFTER executing the loop. Execte atleast one time
    counter = 1;
    dou  counter >= 10;
        snd-msg 'dou Value:' + %char(counter);
        counter += 1; 

    enddo;

end-proc;
