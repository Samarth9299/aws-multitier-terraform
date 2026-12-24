# Deployment and alarm test: 24 December 2026

Region: ap-south-1 (Mumbai). All times are IST. The environment was destroyed after the test.

| Time | Event |
|---|---|
| 17:58:26 | `terraform apply` started creating resources |
| 18:01:11 | Apply complete: 39 resources in 2 min 45 s |
| 18:02:04 | 12 requests to the load balancer: 6 answered by each instance |
| 18:02:10 | `scripts/test_alarm.sh` stopped Nginx on one instance |
| 18:05:01 | The Auto Scaling Group began replacing the instance |
| 18:05:43 | `unhealthy-hosts` alarm went from OK to ALARM and published to SNS |
| 18:06:12 | The replacement instance was healthy |
| 18:09:43 | Alarm returned to OK |

![Healthy and unhealthy hosts during the test](images/alarm-metrics.png)

The site answering from both instances, in two Availability Zones (the second one is the replacement):

![First instance](images/site-server-1.jpg)
![Replacement instance](images/site-server-2.jpg)

## What the test showed

- **The repair started before the alarm.** The load balancer's metrics reached CloudWatch a few minutes late, so the alarm fired about 3.5 minutes after Nginx stopped, when the instance was already being replaced. The alarm tells you something happened; the Auto Scaling Group does the repair.
- **`no-healthy-hosts` fired once during start-up** (18:02:16 to 18:04:16), before CloudWatch had data showing healthy instances. This is expected on a first deploy.
- **To improve:** the instances launched about 50 seconds before the NAT Gateway was ready. They recovered by themselves, but the Auto Scaling Group should wait for the NAT route.
