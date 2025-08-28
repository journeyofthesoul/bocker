function parse_input() {
    [[ $# -gt 0 ]] && while [ "${1:0:2}" == '--' ]; do OPTION=${1:2}; [[ $OPTION =~ = ]] && declare "BOCKER_${OPTION/=*/}=${OPTION/*=/}" || declare "BOCKER_${OPTION}=true"; shift; done

    if [[ "${BOCKER_verbose}" == "true" ]]; then
        echo "Command ran with options:"
        declare -p | grep BOCKER
    fi
}