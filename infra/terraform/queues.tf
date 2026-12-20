resource "aws_sqs_queue" "fraud_events" {
  name               = "fraud-events"
  visibility_timeout = 30
  max_receive_count  = 5
}
