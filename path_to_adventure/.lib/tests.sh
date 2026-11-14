declare -A __PTA_TESTS

function __pta_check_safe_for_tests {
    # Does DIR exist?
    if [ -v DIR ]; then
        # Is DIR a mountpoint?
        if mountpoint -q $DIR; then
            # Is DIR an overlay mountpoint?
            if mount | grep "$DIR" | grep -q "type overlay"; then
                return 0
            fi
        fi
        # OR 
        # Am I running in a container?
        if grep -q "/containers" /proc/self/mountinfo; then
            return 0
        fi
        # OR
        # Am I running in a disposable DIR, like in a CI pipeline
        if [[ -n "$PTA_TEST_SANDBOX" ]]; then
            return 0
        fi
    fi
    return 1
}

function __pta_test_add_test {
    name=$1
    test=$2
    dbg "Test ${name} added to test suite"
    __PTA_TESTS[$name]=$test
}

function __pta_print_test {
    local test="$1"
    local result="$2"
    local pad="..........................................."
    local column_width=${#pad}
    printf '%s ' "$test"
    printf '%.*s' $(( column_width - ${#test} )) $pad
    printf ' %s\n' $result
}

function __pta_run_tests {
    __pta_check_safe_for_tests || return 1
    local pass=${__PTA_TEST_PASS:-$'\e[32mP\e[0m'}
    local fail=${__PTA_TEST_FAIL:-$'\e[31mF\e[0m'}
    declare -a failed_tests=()
    for test in $(echo "${!__PTA_TESTS[@]}" | tr ' ' '\n' | sort); do
        ${__PTA_TESTS[$test]}; result=$?
        disp=$( [ $result -eq 0 ] && echo $pass || echo $fail)
        if (( result )); then
            failed_tests+=($test)
        fi
        __pta_print_test "${test}" "$disp"
    done     
    return ${#failed_tests[@]}
}

function __pta_test_points_for {
    local points="$1"
    shift
    local cmd="$@"

    local prev_points=$(score -q)
    # echo "Running $cmd"
    eval "$cmd"
    local now_points=$(score -q)
    [[ $((now_points - prev_points)) -eq $points ]]
}

