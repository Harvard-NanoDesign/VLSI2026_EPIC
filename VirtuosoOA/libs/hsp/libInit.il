let( ( libId libPath )
    libId = ddGetObj( "hsp" )

    when( ddIsId( libId )
        libPath = ddGetObjReadPath( libId )
        load(strcat(libPath "/../../skill/callbacks/load_hsp.il"))
    )
)
