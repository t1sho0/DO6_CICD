#!/bin/bash

TG_BOT_TOKEN="6373669730:AAGgQE5374DXEGUJrBSLBFZ_RxB_2An9Cy8"
USER_ID="2035879309"
URL="https://api.telegram.org/bot$TG_BOT_TOKEN/sendMessage"

TEXT="Success! CI/CD is done.%0A%0AProject:+$CI_PROJECT_NAME%0ABranch:+$CI_COMMIT_REF_NAME%0AURL:+$CI_PROJECT_URL/pipelines/$CI_PIPELINE_ID"

curl -s -X POST $URL -d chat_id=$USER_ID -d text="$TEXT"