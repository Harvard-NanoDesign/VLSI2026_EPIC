let( ( libId libPath )
    libId = ddGetObj( "hph" )

    when( ddIsId( libId )
        libPath = ddGetObjReadPath( libId )
        load(strcat(libPath "/../../skill/callbacks/load_hph.il"))
    )
)
