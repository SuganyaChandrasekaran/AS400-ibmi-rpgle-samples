**free
ctl-opt main(main) dftactgrp(*no) actgrp(*new);

dcl-proc main;

    dcl-s i int(10);
    dcl-s value int(10);

    for i = 1 to 10;

        value = i;
        if value = 6;
            snd-msg 'Value Found:' + %char(value);
            leave;
        endif;

        snd-msg 'Processing Value ' + %char(value);

    endfor;

    i = 1;
    dow i <= 10;
        if i = 6;
            snd-msg 'Do while Value found:' + %char(i);
            leave;
        endif;

        snd-msg 'processing Value:' + %char(i);
        
        i += 1; // we have control the counters manually in do while loop. if we dont have counters loop will never end.
    enddo;

end-proc;
