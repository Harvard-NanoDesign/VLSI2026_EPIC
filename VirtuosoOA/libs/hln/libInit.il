let( ( libId libPath )
    libId = ddGetObj( "hln" )

    when( ddIsId( libId )
        libPath = ddGetObjReadPath( libId )
        load(strcat(libPath "/../../skill/callbacks/load_hln.il"))
    )
)
