output "sns_topic_arn" {
  value = aws_sns_topic.alerts.arn
}

output "log_group_name" {
   //value = aws_cloudwatch_log_group.ecs_logs.name
   value = var.ecs_log_group_name

 
}
/*
output "sns_topic_alert" {
value=aws_sns_topic.alerts.arn  
}*/
#alarm name → metric name mapping

output "ecs_alarm_name_metric_map" {
  value = merge(
    {
      for a in aws_cloudwatch_metric_alarm.ecs_alarms :
      a.alarm_name => a.metric_name
    },
    {
      for a in aws_cloudwatch_metric_alarm.ecs_memory_alarms :
      a.alarm_name => a.metric_name
    }
  )
}

output "ecs_alarm_metric_names" {
  value = concat(
    [for a in aws_cloudwatch_metric_alarm.ecs_alarms : a.metric_name],
    [for a in aws_cloudwatch_metric_alarm.ecs_memory_alarms : a.metric_name]
  )
}


output "ecs_alarm_names" {
  value = concat(
    [for a in aws_cloudwatch_metric_alarm.ecs_alarms : a.alarm_name],
    [for a in aws_cloudwatch_metric_alarm.ecs_memory_alarms : a.alarm_name]
  )
}
