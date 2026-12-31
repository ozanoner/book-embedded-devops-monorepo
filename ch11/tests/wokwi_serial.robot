*** Settings ***
Library      Process
Library      OperatingSystem

*** Variables ***
${WOKWI_CMD}     wokwi-cli
${DURATION}      15s
${OUTPUT DIR}    tmp

*** Test Cases ***
Serial log should contain expected messages
    # Make sure output dir exists before writing stdout there
    Create Directory    ${OUTPUT DIR}

    ${res}=    Run Process    ${WOKWI_CMD}
    ...        shell=True    stdout=${OUTPUT DIR}/wokwi_output.txt    stderr=STDOUT
    ...        timeout=${DURATION}    on_timeout=terminate

    ${out}=    Get File    ${OUTPUT DIR}/wokwi_output.txt

   # 1) "app: Blinky application" appears exactly once
    Should Contain    ${out}    app: Blinky application
    ${ex_cnt}=    Evaluate    '''${out}'''.count('app: Blinky application')
    Should Be Equal As Integers    ${ex_cnt}    1


   # 2) "app: Blinky_dispatch" appears at least three times
    Should Contain    ${out}    app: Blinky_dispatch
    ${bl_cnt}=    Evaluate    '''${out}'''.count('app: Blinky_dispatch')
    ${ok}=       Evaluate    int(${bl_cnt}) >= 3
    Should Be True    ${ok}    msg=Expected at least 3 'Blinky_dispatch' messages, got ${bl_cnt}

Button clicks should log free heap
    Create Directory    ${OUTPUT DIR}

    ${cmd}=    Set Variable    ${WOKWI_CMD} --scenario tests/press_button.yaml --serial-log-file ${OUTPUT DIR}/wokwi_click_serial.txt
    ${res}=    Run Process    ${cmd}
    ...        shell=True    stdout=${OUTPUT DIR}/wokwi_click_output.txt    stderr=STDOUT
    ...        timeout=${DURATION}    on_timeout=terminate

    ${out}=    Get File    ${OUTPUT DIR}/wokwi_click_serial.txt

    Should Match Regexp    ${out}    Free 8-bit accessible DRAM: [0-9]+ bytes
    ${mem_cnt}=    Evaluate    '''${out}'''.count('Free 8-bit accessible DRAM:')
    Should Be Equal As Integers    ${mem_cnt}    4    msg=Expected boot line plus one memory line per click, got ${mem_cnt}

    ${click_cnt}=    Evaluate    '''${out}'''.count('Button clicked!')
    Should Be Equal As Integers    ${click_cnt}    3    msg=Expected 3 'Button clicked!' messages, got ${click_cnt}

    ${led_on}=     Evaluate    '''${out}'''.count('Green LED: ON')
    ${led_off}=    Evaluate    '''${out}'''.count('Green LED: OFF')
    ${led_total}=    Evaluate    int(${led_on}) + int(${led_off})
    Should Be Equal As Integers    ${led_total}    3    msg=Expected 3 green LED state messages, got ${led_total}
