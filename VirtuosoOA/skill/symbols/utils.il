procedure( replicateSymbol(
    lib
    name
)
    srcId = dbOpenCellViewByType( lib name "symbol" )
    dstId = dbCopyCellView(srcId lib name "spectre" nil nil t)
    dbClose(dstId)
    ;dstId = dbCopyCellView(srcId lib name "hspiceD" nil nil t)
    ;dbClose(dstId)
    ;dstId = dbCopyCellView(srcId lib name "auLvs" nil nil t)
    ;dbClose(dstId)
    ;dstId = dbCopyCellView(srcId lib name "auCdl" nil nil t)
    ;dbClose(dstId)
    dbClose(srcId)
)
