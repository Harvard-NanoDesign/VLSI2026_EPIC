let( ( libId libPath )
    libId = ddGetObj( "wdm" )

    when( ddIsId( libId )
        libPath = ddGetObjReadPath( libId )
        load(strcat(libPath "/../../skill/callbacks/load_wdm.il"))
    )
)
