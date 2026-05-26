FROM ubuntu:22.04

WORKDIR /lab

COPY auth.log .
COPY README.md .
COPY solution.md .
COPY detection-logic.md .
COPY incident-report.md .

CMD ["/bin/bash"]