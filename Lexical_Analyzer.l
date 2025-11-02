%{

int total =0 ;

%}

%option noyywrap

%%




#.* {total++; fprintf(output,"This is the pre-processor directive: %s\n\n",yytext);}

[''|,|;(|)|{|}|.|_] {total++; fprintf(output,"This is a delimiter: %s\n\n",yytext);}

[[]] {total++; fprintf(output,"This is a delimiter: %s\n\n",yytext);}

"#"|"@"|"$"|"^"|"%"|"^"|"&" {total++; fprintf(output,"This is a special characters: %s\n\n",yytext);}

"["|"]" {total++; fprintf(output,"This is a delimiter: %s\n\n",yytext);}


"="  {total++; fprintf(output,"This is an assignment operator: %s\n\n",yytext);}

"+"|"-"|"*"|"/"  {total++; fprintf(output,"This is arithmatic operator: %s\n\n",yytext);}

"and"|"or"|"not"|"nand"|"xor"|"nor"|"xnor"  {total++; fprintf(output,"This is a logical operator: %s\n\n",yytext);}

"<="|">="|"++"|"!="|"=="|"<"|">"  {total++; fprintf(output,"This is a relational operator: %s\n\n",yytext);}

("int")|("if")|("else")|("while")|("do")|("break")|("continue")|("double")|("float")|("return")|("EOF") {total++; fprintf(output,"This is Keyword: %s\n\n",yytext);}

("return")|("char")|("case")|("sizeof")|("long")|("short")|("typedef")|("switch")|("unsigned")|("void")|("static")|("struct")|("goto") {total++;fprintf(output,"This is Keyword:%s\n",yytext);}

[a-zA-Z_][a-zA-Z0-9_]*\( {total++; fprintf(output,"This is a function: %s\n\n",yytext);}

[a-zA-Z_][a-zA-Z0-9_]* {total++; fprintf(output,"This is an identifier: %s\n\n",yytext);}

[0-9]*"."[0-9]+ {total++;fprintf(output,"This is a fraction : %s\n\n", yytext);} 

[-][0-9]*"."[0-9]+ {total++;fprintf(output,"This is a negative fraction : %s\n\n", yytext);} 

[0-9]+ {total++; fprintf(output,"This is an integer: %s\n\n",yytext);}

"-"[0-9]+ {total++; fprintf(output,"This is a negative integer: %s\n\n",yytext);}

["]([^"\\\n]|\\.|\\\n)*["] {total++; fprintf(output,"this is a string:  %s\n\n",yytext);}

"//".*" "*    {total++;fprintf(output,"this is single a line comment: %s\n\n",yytext);}

\/\*(.*\n)*.*\*\/    {total++;fprintf(output,"this is a multi line comment: %s\n\n",yytext);}


. {fprintf(output,"",yytext);}




[\t\n]+



%%

main()
{
    extern FILE *XmC, *output; 

    char fileName[50];

    printf("Please provide the name of the input file that will be processed: ");

    scanf("%s", fileName);

    XmC = fopen(filename, "r"); 
  
    output = fopen("Output.txt", "w"); 
  
    yylex();

	fprintf(output,"\n\n\n\n\n The number of tokens is: %d",total);
	 
    return 0; 
}