#!/usr/bin/env bash
# Stops Nginx on one instance so it fails the ALB health check.
# The unhealthy-hosts alarm should fire and the ASG should replace the instance.
# Usage: ./scripts/test_alarm.sh
set -euo pipefail

cd "$(dirname "$0")/../envs/dev"
ASG="$(terraform output -raw asg_name)"
REGION="$(terraform output -raw aws_region)"

INSTANCE_ID="$(aws autoscaling describe-auto-scaling-groups \
  --region "$REGION" \
  --auto-scaling-group-names "$ASG" \
  --query "AutoScalingGroups[0].Instances[?LifecycleState=='InService'] | [0].InstanceId" \
  --output text)"

if [[ "$INSTANCE_ID" != i-* ]]; then
  echo "No in-service instance found in $ASG." >&2
  exit 1
fi

echo "Stopping Nginx on $INSTANCE_ID..."
aws ssm send-command \
  --region "$REGION" \
  --instance-ids "$INSTANCE_ID" \
  --document-name AWS-RunShellScript \
  --comment "Alarm test: stop nginx" \
  --parameters 'commands=["systemctl stop nginx"]' \
  --query Command.CommandId --output text

echo "Watch the alarms (Ctrl+C to stop):"
while true; do
  date
  aws cloudwatch describe-alarms \
    --region "$REGION" \
    --alarm-name-prefix "${ASG%%-asg-*}-" \
    --query 'MetricAlarms[].[AlarmName,StateValue]' --output table
  sleep 30
done
