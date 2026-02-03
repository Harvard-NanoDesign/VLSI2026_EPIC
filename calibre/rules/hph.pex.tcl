# ********************************************************************************
# Organization     : Nano-Design Group, Harvard University
# Address          : 150 Western Avenue, Allston, MA 02140, USA
#
# File             : hph.pex.tcl
# Version          : 0.1.0, Mon Apr 28 2025
# Description      : Post-Parasitic EXtraction (PEX) netlist processor
#
# Process          : HPH (Harvard Photonics)
# EDA Tool         : Siemens Calibre
#
# Created by       : Georgios Kyriazidis, gkyriazidis@g.harvard.edu
# Last Modified by : Georgios Kyriazidis, gkyriazidis@g.harvard.edu
#
# Changelog
#     - v0.1.0: Initial release
# ********************************************************************************


array set hcells {
    BEND_EULER { "Lin<0>" "Lout<0>" }
}
set schematic_start "mgc_rve_cell_start"
set device_template "mgc_rve_device_template"
set parasitic_template "mgc_rve_parasitic_template"
set node_template "mr_ni"


set filepath [lindex $argv 0]

set backup_filepath "${filepath}.bkp"
file copy -force $filepath $backup_filepath


set infile [open $filepath r]
set lines [read $infile]
close $infile
set lines_list [split $lines "\n"]


set modified_lines {}
set device_index -1
set parasitic_index -1
set nodes [list ]
set node_name {}
set node_lines [list]
foreach line $lines_list {
    if {[regexp "^$schematic_start" $line]} {
        set ports [string map {\" ""} [regexp -all -inline {\"[^\"]+\"} $line]]
    }
    if {[regexp "^$device_template" $line]} {
        set device_index [llength $modified_lines]
    }
    if {(${parasitic_index}==-1) && [regexp "^$parasitic_template" $line]} {
        set parasitic_index [llength $modified_lines]
    }
    if {[regexp "^$device_template" $line]} {
        set device_index [llength $modified_lines]
    }

    if {[regexp "^$node_template" $line]} {
        # Closure previous entry
        if { [llength $node_lines] == 1 } {
            set index [lindex $node_lines 0]
            set modified_lines [lreplace $modified_lines $index $index]
        }

        # Register new
        regexp {mr_ni "([^"]+)"} $line match tmp
        if { [lsearch -exact $ports $tmp] == -1 } {
            set node_name $tmp
        } else {
            set node_name {}
        }
        set node_lines [list ]
    } else {
        if { $node_name != {} } {
            if { [expr {[string first "\"$node_name\"" $line] != -1}] } {
                lappend node_lines [llength $modified_lines]
            }
        }
    }

    foreach cell [array names hcells] {
        set name $cell

        set pattern "(?i)${name}\[^\"\]+"
        regsub -all $pattern $line $name line
    }

    lappend modified_lines $line
}

if {0} {
if {$device_index != -1} {
    set insert_index [expr {$device_index + 1}]
} else {
    set insert_index $parasitic_index
}
if {$insert_index != -1} {
    foreach cell [array names hcells] {
        set name $cell
        set pins $hcells($cell)

        set pin_list [join [lmap pin $pins {format {"%s"} $pin}] " "]
        set new_line "mgc_rve_device_template \"${name}\" ${pin_list}"
        set modified_lines [linsert $modified_lines $insert_index $new_line]  
        
        set insert_index [expr {$insert_index + 1}]
    }
}
}
set modified_content [join $modified_lines "\n"]


set outfile [open $filepath w]
puts $outfile $modified_content
close $outfile


exit 0
