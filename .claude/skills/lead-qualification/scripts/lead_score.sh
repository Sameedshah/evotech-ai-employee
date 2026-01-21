# Lead Qualification Calculator
#!/bin/bash

# Simple script to calculate qualification scores
# Usage: ./lead_score.sh [company_size] [budget] [timeline] [authority]

calc_score() {
    # Basic scoring logic: budget weight 40%, others 20% each
    local budget=$1 timeline=$2 tech_fit=$3 authority=$4
    
    score=$((budget * 4 + timeline * 2 + tech_fit * 2 + authority * 2))
    echo "$score/100 qualification score"
}

# Example usage
# calc_score 8 7 6 8