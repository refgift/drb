BEGIN
	DENOTED COPYRIGHT;
	COPYRIGHT := "(C) Copyright 2026 Larry B. Daniel, Atlanta, GA.";	

	OUTPUT "Disparaging Remark Beater";
	OUTPUT NEWLINE;

	INTEGER RND;
	INTEGER ACCUMULATOR;
	INTEGER APPLY;

	INTEGER REJECTNEEDED;
	REJECTNEEDED := 197;
	INTEGER REJECT;
	REJECT := 94;

	INTEGER IGNORENEEDED;
	IGNORENEEDED := 208;
	INTEGER IGNORE;
	IGNORE := 105;

	INTEGER  DENIALNEEDED;
 	DENIALNEEDED := 209;
	INTEGER DENIAL;
 	DENIAL := 106;
	
	ACCUMULATOR := 0;

S1:	RND := RANDOM;
	IF RND < 1 THEN RND := 0; 
	RND := RND % 9;
	IF RND = 0 THEN RND := 9;

	IF ACCUMULATOR = 100 THEN JUMP S2; 

	IF ACCUMULATOR = 190 THEN JUMP S3; 

	IF RND = 1 THEN BEGIN 
		ACCUMULATOR := 100;
		YIELD ;
		JUMP S1;
	END
	YIELD ;
	JUMP S1;

S2:	IF RND = 9 THEN BEGIN
		ACCUMULATOR := 190;
		YIELD ;
		JUMP S1;
	END
	YIELD;
	JUMP S1;

S3:	IF RND = 7 THEN ACCUMULATOR := REJECTNEEDED;

	IF ACCUMULATOR = REJECTNEEDED THEN 
	BEGIN
		APPLY := 0; YIELD ;
		APPLY := REJECT; YIELD ;
		APPLY := 0; YIELD ;
		ACCUMULATOR := 0;
	END
	YIELD;
	JUMP S4;

S4:	YIELD ;	
	RND := RANDOM;	
	IF RND < 1 THEN RND := 0; 
	RND := RND % 9;
	IF RND = 0 THEN RND := 9;

	IF ACCUMULATOR = 2 THEN JUMP S5;
	IF ACCUMULATOR = 20 THEN JUMP S6;

	IF RND = 2 THEN ACCUMULATOR := 2;
	JUMP S4;

S5:	YIELD ;
	IF RND = 0 THEN ACCUMULATOR := 20;
	JUMP S4;

S6:	YIELD;
	IF RND = 8 THEN ACCUMULATOR := IGNORENEEDED;
	
	IF ACCUMULATOR = IGNORENEEDED THEN BEGIN
		APPLY := 0; YIELD ;
		APPLY := IGNORE; YIELD ;
		APPLY := 0; YIELD ;
		ACCUMULATOR := 0;
	END
	JUMP S7;		

S7:     YIELD ;                                                                                                                                                                                                
        RND := RANDOM;                                                                                                                                                                                         
        IF RND < 1 THEN RND := 0;                                                                                                                                                                              
        RND := RND % 9;                                                                                                                                                                                        
        IF RND = 0 THEN RND := 9;                                                                                                                                                                              
                                                                                                                                                                                                               
        IF ACCUMULATOR = 2 THEN JUMP S8;                                                                                                                                                                       
        IF ACCUMULATOR = 20 THEN JUMP S9;                                                                                                                                                                      
                                                                                                                                                                                                               
        IF RND = 2 THEN ACCUMULATOR := 2;                                                                                                                                                                      
        JUMP S7;                                                                                                                                                                                               
                                                                                                                                                                                                               
S8:     YIELD ;                                                                                                                                                                                                
        IF RND = 0 THEN ACCUMULATOR := 20;                                                                                                                                                                     
        JUMP S7;                                                                                                                                                                                               
                                                                                                                                                                                                               
S9:     YIELD;                                                                                                                                                                                                 
        IF RND = 9 THEN ACCUMULATOR := DENIALNEEDED;                                                                                                                                                           
                                                                                                                                                                                                               
        IF ACCUMULATOR = DENIALNEEDED THEN BEGIN                                                                                                                                                               
                APPLY := 0; YIELD ;                                                                                                                                                                            
                APPLY := DENIAL; YIELD ;                                                                                                                                                                       
                APPLY := 0; YIELD ;                                                                                                                                                                            
                ACCUMULATOR := 0;                                                                                                                                                                              
        END                                                                                                                                                                                                    
        JUMP S1;

END