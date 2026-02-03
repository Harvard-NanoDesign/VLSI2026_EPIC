/* ********************************************************************************
Organization     : Nano-Design Group, Harvard University
Address          : 150 Western Avenue, Allston, MA 02140, USA

File             : utils.il
Version          : 0.1.0, Wed Mar 26 2025
Description      : Utility callback procedures for HPH library

Technology       : HPH (Harvard Photonics)
Library          : WDM (Wavelength-Domain Multiplexing)

Created by       : Georgios Kyriazidis, gkyriazidis@g.haravard.edu
Last Modified by : Georgios Kyriazidis, gkyriazidis@g.haravard.edu

Changelog
    - v0.1.0: Initial release
******************************************************************************* */


/*
    Checks current window for desired view type

    Arguments:  string wcount; Desired view type
    Return:     boolean
*/
procedure( HPHcheckViewType(
    view
)
    (view == hiGetCurrentWindow()~>cellView~>cellViewType)
)


/*
    Calculates wavelength of all the channels

    Arguments:  integer wcount;  Number of channels
                float   wcenter; Wavelength of center channel
                float   fsr;     Frequency spacing between channels
    Return:     list<float>
*/
procedure( HPHlistWavelengths(
    wcount
    wcenter
    fsr
)
let( (c0 i wv output)
    c0 = 299792458 ; m/s

    output = ()
    i = (wcount-1)/2
    while( i >= -(wcount-1)/2
        wv = wcenter*c0/(c0+wcenter*i*fsr)
        output = append(output list(wv))

        i=i-1;
    )

    output
) ; let
) ; procedure


/*
    Converts a string to a float list

    Arguments:  string input; String representation of list of floats
    Return:     list<float>
*/
procedure( HPHstringToFloatList(
    input
)
let( (tmp value)
    ;output = evalstring(sprintf(nil "list(%s)" input))
    ; NOTE: Opted for comma seperation because of Verilog-A

    tmp = parseString(input ",")
    output = '()
    foreach( value tmp
        output = append(output list(float(evalstring(value))))
    )

    output
) ; let
) ; procedure


(defmacro HPHfor (var start end step @rest body)
    `(progn
        ,var=,start
        (if ,start<,end then
           (while ,var<=,end
             ,@body
             ,var=,var+,step
           )
        else
           (while ,var>=,end
             ,@body
             ,var=,var+,step
           )
        )
    )
)


procedure(HPHlvsPrintName(fp prefix_name mappedName)
    artFprintf(fp "%s%s " prefix_name mappedName)
)

procedure(HPHlvsPrintModel(fp model)
    artFprintf(fp "%s " model)
);procedure

procedure(HPHlvsPrintConnections(fp inst @optional (termList nil))
let( (instCDF termOrder connections termCons)
    ;printf("%L\n" inst~>conns~>term~>name)
    ;printf("%L\n" inst~>conns~>net~>name)
    connections = HPHterminalsListsToPairs(inst~>conns~>term~>name inst~>conns~>net~>name)
    
    if( termList==nil then
        instCDF = cdfGetInstCDF(inst)
        termList = instCDF->simInfo->auCdl->termOrder
    )
    
    termCons = nil
    foreach( term termList
        termCons = cons(assoc(sprintf(nil "%s" term) connections) termCons)
    )
    termCons = reverse(termCons)

    foreach(cn termCons
        artFprintf(fp "%s " cadr(cn))
    )
)
);procedure

procedure(HPHlvsPrintParams(fp sim arg1)
let((value mapList)
    mapList = sim->propMapping
    foreach( pair sim->instParameters
        if(artMakeString(pair) == "m" then
            artFprintf( fp "%s=1 " pair )
        else
            value=ancGetSimPropValue(arg1 mapList pair)
            artFprintf( fp "%s=%s " pair artMakeString(value) )
        )
    );foreach
);let
);procedure

procedure(HPHlvsPrintTermination(fp)
    artFprintf(fp "\n" )
)


procedure(HPHexpandBus(signal)
let( (buffer sig rng prefix suffix indices)

    sscanf(signal "%[^<(>[{]%c%[0-9:,]%c" sig prefix rng suffix token)
    ;printf("%L:%L\n" prefix suffix)
    if( !((prefix == '\< && suffix == '\>) ||
          (prefix == '\( && suffix == '\)) ||
          (prefix == '\[ && suffix == '\]) ||
          (prefix == '\{ && suffix == '\}) ||
          (prefix == nil && suffix == nil)) then
        error("Start and End delimiters should match.")
    )
    ;printf("%L=%L\n" sig rng)

    indices = nil
    if( rng!=nil then
        rng = parseString(rng ",")
     
        foreach( var rng
        let( (start end)
            sscanf(var "%d:%d" start end)
            if( end==nil then
                indices=cons(atoi(var) indices)
            else
                if( start<end then
                    ;printf("direct\n")
                    ;printf("%L,%L\n" start end)
                    for( i start end
                        indices=cons(i indices)
                    )
                else
                    ;printf("inverse\n")
                    ;printf("%L,%L\n" start end)
                    HPHfor( i start end -1
                        indices=cons(i indices)
                    )
                )
            )
        )
        )

        indices = reverse(indices)
    )

    ;printf("%L\n" indices)
    buffer = nil
    if( length(indices)==0 then
        buffer = cons(sig buffer)
    else
        foreach( index indices
            buffer = cons(sprintf(nil "%s%c%d%c" sig prefix index suffix) buffer)
        )
    )

    reverse(buffer)

) ;let
) ;procedure


procedure(HPHterminalsListsToPairs(listA listB)
    if( (length(listA) != length(listB)) then
        error("Lists should have the same length.")
    )

let( (buffer itemA itemB sigsA sigsB tmpA tmpB)
    
    buffer = nil
    foreach( itemA listA
    let( (sigA rngA startA endA sigB rngB startB endB prefix suffix)
        itemB = car(listB)

        sigsA = HPHexpandBus(itemA)
        sigsB = HPHexpandBus(itemB)

        if( (length(sigsA) != length(sigsB)) then
            error("Segments should have the same length. %L, %L" sigsA sigsB)
        )
        foreach( tmpA sigsA 
            tmpB = car(sigsB)
            buffer = cons(list(tmpA tmpB) buffer)
            sigsB = cdr(sigsB)
        )

        listB = cdr(listB)
    ) ;let
    ) ;foreach

    reverse(buffer)

) ;let
) ;procedure


procedure( HPHlistToCsv(lst @optional (fmt "%g"))
let( (buf)
    buf = ""
    foreach(val lst
        buf = strcat(buf sprintf(nil fmt val) ",")
    )
    when(strlen(buf) > 0
        buf = substring(buf 1 (strlen(buf)-1)) ; drop trailing comma
    )

    buf

) ;let
) ;procedure
