FROM hashicorp/terraform:latest

ARG VSPHERE_PROVIDER_VERSION=2.15.0

COPY terraform-provider-vsphere_2.15.0_linux_amd64.zip .

RUN echo -e "http://1.1.1.1:8081/repository/alpine/v3.23/main/" > /etc/apk/repositories && \
    apk update && \
    apk add --no-cache wget unzip

RUN mkdir -p /root/.terraform.d/plugins/local/vmware/vsphere/${VSPHERE_PROVIDER_VERSION}/linux_amd64 && \
   unzip terraform-provider-vsphere_${VSPHERE_PROVIDER_VERSION}_linux_amd64.zip -d /tmp/vsphere-provider && \
   mv /tmp/vsphere-provider/terraform-provider-vsphere_v${VSPHERE_PROVIDER_VERSION} /root/.terraform.d/plugins/local/vmware/vsphere/${VSPHERE_PROVIDER_VERSION}/linux_amd64/ && \
   chmod +x /root/.terraform.d/plugins/local/vmware/vsphere/${VSPHERE_PROVIDER_VERSION}/linux_amd64/terraform-provider-vsphere_v${VSPHERE_PROVIDER_VERSION} && \
   rm -rf /tmp/vsphere-provider terraform-provider-vsphere_${VSPHERE_PROVIDER_VERSION}_linux_amd64.zip

ENTRYPOINT [""]