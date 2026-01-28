#!/bin/bash
# ===================================================
# Day-6 Terraform templatefile demo
# This script writes instance info to /tmp/info.txt
# ===================================================

# Write instance name and region
echo "Instance Name: ${instance_name}" > /tmp/info.txt
echo "Region: ${region}" >> /tmp/info.txt

# Conditional logic for extra feature
%{ if enable_feature }
echo "Extra feature ENABLED" >> /tmp/info.txt
%{ else }
echo "Extra feature DISABLED" >> /tmp/info.txt
%{ endif }

# Optional: Print final info to console (for debugging)
cat /tmp/info.txt
