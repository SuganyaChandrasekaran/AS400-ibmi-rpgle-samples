**free
ctl-opt main(main) dftactgrp(*no) actgrp(*new);

dcl-proc main;

    // Indicator ind can have only *ON or *OFF (like Boolean)
    dcl-s isAdult ind inz(*on);
    dcl-s myAge int(10) inz(10);
    dcl-s score int(10);  
    dcl-s option int(10);  

    snd-msg 'Initial isAdult= ' + %char(isAdult) %target(*self:2);

    isAdult = (myAge >= 18);
    score = 75;
    option = 1;

    if isAdult;
        snd-msg 'isAdult= ' + %char(isAdult) %target(*self:2);
    else;
       snd-msg 'isAdult or Not = ' + %char(isAdult) %target(*self:2);
    endif;


    //multiple ifs  
    if score >= 90;
        snd-msg 'Excellent';
    elseif score >= 70;
        snd-msg 'Good';
    elseif score >=50;
        snd-msg 'Pass';
    else;
        snd-msg 'Fail';
    endif;

    select; //when-in(list); when-is(value)
    when option = 1;
         snd-msg 'Option 1';
    when option = 2;
         snd-msg 'Option 2';
    when option = 3;
         snd-msg 'Option 3';
    other;
         snd-msg 'Invalid variables';
    endsl;


end-proc;
