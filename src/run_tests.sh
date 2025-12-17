#!/bin/bash

function run_test () {
    input=$1
    expected_output=$2

    output=$(./buildlog/DO $(echo "$input"))

    if [ "$output" == "$expected_output" ]; then
        echo "Test passsed: input=$input, output=\"$output\""
    else
        echo "Test failed: input, expected=\"$expected_output\", got=\"$output\""
        exit 1
    fi
}

run_test 1 "Learning to Linux"
run_test 2 "Learning to work with Network"
run_test 3 "Learning to Monitoring" 
run_test 4 "Learning to extra Monitoring"
run_test 5 "Learning to Docker"
run_test 6 "Learning to CI/CD"
run_test "abc" "Bad number!"
run_test 7 "Bad number!"
run_test "" "Bad number of arguments!"
run_test "5 6" "Bad number of arguments!"
run_test "3 abc" "Bad number of arguments!"

echo "All integration test passed successfully!"


