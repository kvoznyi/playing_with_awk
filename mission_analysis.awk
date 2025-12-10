index($0, target) && /Completed/ {
    if (index($3, target) && index($4, "Completed")) {
        d = $6 + 0
        if (d > max) {
            max = d
            code = $8
        }
    }
}

END {
    if (code) {
        gsub(/[[:space:]]/, "", code)
        print code
    } else {
        print "No successful missions found for " target
    }
}

awk -F'|' -v target="Mars" -f mission_analysis.awk space_missions.log
