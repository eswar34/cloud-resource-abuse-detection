#!/bin/bash
alert=1

for i in $(awk '{print $2}' cloud_events.log | sort | uniq); do
  event=$(grep "$i" cloud_events.log | awk '{print $3}' | sort | uniq | wc -l)
  region=$(grep "$i" cloud_events.log | awk '{print $4}' | sort | uniq)

  if [ "$event" -gt "$alert" ]; then
    echo "---------------------"
    echo "$i is suspicious"
    echo "Resource types created: $event"
    echo "Regions: $region"
  fi
done

