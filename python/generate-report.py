from datetime import datetime
import shutil
import subprocess

report_name = f"reports/python-health-report-{datetime.now().strftime('%Y%m%d-%H%M%S')}.txt"

def run_command(command):
    result = subprocess.run(command, shell=True, capture_output=True, text=True)
    return result.stdout + result.stderr

with open(report_name, "w") as report:
    report.write("===== Python Health Report =====\n")
    report.write(f"Generated at: {datetime.now()}\n\n")

    total, used, free = shutil.disk_usage("/")
    used_percent = used / total * 100

    report.write("===== Disk Usage Summary =====\n")
    report.write(f"Disk used: {used_percent:.2f}%\n\n")

    report.write("===== Memory Usage =====\n")
    report.write(run_command("free -h"))
    report.write("\n")

    report.write("===== Top CPU Processes =====\n")
    report.write(run_command("ps aux --sort=-%cpu | head -10"))
    report.write("\n")

print(f"Report generated: {report_name}")
