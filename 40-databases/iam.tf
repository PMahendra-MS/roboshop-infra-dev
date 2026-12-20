resource "aws_iam_role" "mongodb" {
    name = "${var.project}-${var.environment}-mangodb"

    assume_role_policy = jsonencode({
        version = "2012-10-17"
        statement = [
          {
            Action = "sts:AssumeRole"
            Effect = "Allow"
            sid    = ""
            Principal = {
                service = "ec2.amazonaws.com"

            }
          },
        ]
    })

    tags = merge (
        local.common_tags,
        {
            Name = "${var.project}-${var.environment}-mongodb"
        }
    )
}