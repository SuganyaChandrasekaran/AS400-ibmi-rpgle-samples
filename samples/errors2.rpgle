**free
ctl-opt main(main) dftactgrp(*no) actgrp(*new);

dcl-proc main;

    dcl-pr QCMDEXEC extpgm('QCMDEXC');
        *n char(100) const;
        *n packed(15:5) const;
    end-pr;

    dcl-s pCmd char(100);
    dcl-s pCmdLen packed (15:5);

    pCmd = 'CHKOBJ OBJ(SUGANIBMI1/AAA) OBJTYPE(*FILE)';

    monitor;
        QCMDEXEC(pCmd:%len(%trim(pCmd)));

    on-excp 'CPF9801';
        snd-msg 'The File was not found.';
    on-excp 'CPF9810';
         snd-msg 'The Library was not found.';
    endmon; 

end-proc;