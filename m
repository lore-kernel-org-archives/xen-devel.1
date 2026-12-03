Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8D10606A32C
	for <xen-devel@archiver.kernel.org>; Thu,  3 Dec 2026 01:34:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZIk1n6Zv
Received: from list by lists.xenproject.org with outflank-mailman.1511402.1703833 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYvi6-00031m-0c; Thu, 03 Dec 2026 01:34:10 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1511402.1703833; Thu, 03 Dec 2026 01:34:09 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYvi5-00031f-UC; Thu, 03 Dec 2026 01:34:09 +0000
Received: by outflank-mailman (input) for mailman id 1511402;
 Thu, 03 Dec 2026 01:34:08 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xYvi4-00031Z-RP
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 01:34:08 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYvi3-00AM1U-Ov
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 02:34:07 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b10c6d1-2eae-0a2a0a5409dd-0a2a4507a65a-24
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 02:34:07 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b10c70e-b4ea-0a2a45070019-ac6904fedf88-3
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 02:34:07 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 8C6EE60CD9;
 Thu,  3 Dec 2026 01:34:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ECA091F000C1;
 Thu,  3 Dec 2026 01:34:03 +0000 (UTC)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=k20260515 header.d=kernel.org header.i="@kernel.org" header.h="Date:From:To:cc:Subject:In-Reply-To:References"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796261645;
	bh=AlpJdNgr9uxBkEeEDlq0mv1cd00XF2nLXUzmb6RauAc=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=ZIk1n6ZvJGkHBxa2DqCY8ZG5C0y4sEBvkrxg6RcIxDuLHp3letwfQZDFvAbQVZXSI
	 v5hUK0rx2Inv1/7l6wn7qxKf0YwSDM26KpdWNy3qPA4SIeg+Qsq8Dbt4eWxYBzNQtB
	 NobAYjZuGRngrWcH3YEDxE1osU58/kotc9cXeCwRXwZSyQ2S40cvOSmO9tF5d4cG1p
	 +j0fNdFzzL44t0POZdtA1L+MpLBbeY6lmkpt5d+dqDj2hSOtLcsbcpTj1vexyVw8gj
	 iimvOovX5nv/WaR87Tl7zEh6js1GMxTl5DKs8PgxREE6uX/TefR2GLss94ehoMqBrd
	 6sHKfNI6NR0Ww==
Date: Wed, 2 Dec 2026 17:34:02 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Denis Mukhin <dmukhin@ford.com>
cc: xen-devel@lists.xenproject.org, andrew.cooper3@citrix.com, 
    anthony.perard@vates.tech, jbeulich@suse.com, julien@xen.org, 
    michal.orzel@amd.com, roger@xenproject.org, sstabellini@kernel.org, 
    dmukhin@xen.org
Subject: Re: [PATCH v1 02/13] CI: unify hypervisor console parametrization
In-Reply-To: <20261105013701.719658-3-dmukhin@ford.com>
Message-ID: <0f17ea3d-cfbd-cddc-6524-ac11d128f968@kernel.org>
References: <20261105013701.719658-1-dmukhin@ford.com> <20261105013701.719658-3-dmukhin@ford.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-ef75cf/1796261647-348C9AE4-9567BDC1/0/0
X-purgate-type: clean
X-purgate-size: 4661
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 4 Nov 2026, dmukhin@ford.com wrote:
> From: Denis Mukhin <dmukhin@ford.com>
> 
> gitlab CI configuration uses different environment variables for
> passing Xen console arguments to the test jobs.
> 
> Switch all tests uniformly to 'XEN_CONSOLE=' environment variable.
> 
> Not a functional change.
> 
> Signed-off-by: Denis Mukhin <dmukhin@ford.com>

Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>


> ---
>  automation/gitlab-ci/test.yaml                 | 12 ++++++------
>  automation/scripts/qubes-x86_64.sh             |  4 ++--
>  automation/scripts/xilinx-smoke-dom0-x86_64.sh |  2 +-
>  3 files changed, 9 insertions(+), 9 deletions(-)
> 
> diff --git a/automation/gitlab-ci/test.yaml b/automation/gitlab-ci/test.yaml
> index 96127995d7be..f984c34a922e 100644
> --- a/automation/gitlab-ci/test.yaml
> +++ b/automation/gitlab-ci/test.yaml
> @@ -121,7 +121,7 @@
>    variables:
>      CONTAINER: ubuntu:xilinx-hw-runner
>      LOGFILE: xilinx-smoke-x86_64.log
> -    XEN_CMD_CONSOLE: "console=com2 com2=57600,8n1,0x2F8,4"
> +    XEN_CONSOLE: "console=com2 com2=57600,8n1,0x2F8,4"
>      TEST_BOARD: "crater"
>      TEST_TIMEOUT_OVERRIDE: 1000
>    artifacts:
> @@ -144,7 +144,7 @@
>      LOGFILE: smoke-test.log
>      PCIDEV: "03:00.0"
>      PCIDEV_INTR: "MSI-X"
> -    CONSOLE_OPTS: "console=com1 com1=115200,8n1"
> +    XEN_CONSOLE: "console=com1 com1=115200,8n1"
>      SUT_ADDR: test-2.testnet
>    artifacts:
>      paths:
> @@ -165,7 +165,7 @@
>    variables:
>      PCIDEV: "00:1f.6"
>      PCIDEV_INTR: "MSI"
> -    CONSOLE_OPTS: "console=com1 com1=115200,8n1,pci,0"
> +    XEN_CONSOLE: "console=com1 com1=115200,8n1,pci,0"
>      SUT_ADDR: test-3.testnet
>    tags:
>      - qubes-hw3
> @@ -176,7 +176,7 @@
>    variables:
>      PCIDEV: "56:00.0"
>      PCIDEV_INTR: "MSI-X"
> -    CONSOLE_OPTS: "console=com1 com1=115200,8n1"
> +    XEN_CONSOLE: "console=com1 com1=115200,8n1"
>      EXTRA_XEN_OPTS: "fred"
>      SUT_ADDR: test-22.testnet
>    tags:
> @@ -188,7 +188,7 @@
>    variables:
>      PCIDEV: "01:00.0"
>      PCIDEV_INTR: "MSI-X"
> -    CONSOLE_OPTS: "console=com1 com1=115200,8n1,pci,msi,04:00.0"
> +    XEN_CONSOLE: "console=com1 com1=115200,8n1,pci,msi,04:00.0"
>      SUT_ADDR: test-1.testnet
>    tags:
>      - qubes-hw1
> @@ -199,7 +199,7 @@
>    variables:
>      PCIDEV: "01:00.0"
>      PCIDEV_INTR: "MSI-X"
> -    CONSOLE_OPTS: "console=com1 com1=115200,8n1,pci,msi"
> +    XEN_CONSOLE: "console=com1 com1=115200,8n1,pci,msi"
>      SUT_ADDR: test-11.testnet
>    tags:
>      - qubes-hw11
> diff --git a/automation/scripts/qubes-x86_64.sh b/automation/scripts/qubes-x86_64.sh
> index 065f03931bea..73cbdff2be72 100755
> --- a/automation/scripts/qubes-x86_64.sh
> +++ b/automation/scripts/qubes-x86_64.sh
> @@ -260,14 +260,14 @@ TFTP=/scratch/gitlab-runner/tftp
>  CONTROLLER=control@thor.testnet
>  
>  echo "
> -multiboot2 (http)/gitlab-ci/xen $CONSOLE_OPTS loglvl=all guest_loglvl=all dom0_mem=4G console_timestamps=boot watchdog ${EXTRA_XEN_OPTS-} $extra_xen_opts
> +multiboot2 (http)/gitlab-ci/xen $XEN_CONSOLE loglvl=all guest_loglvl=all dom0_mem=4G console_timestamps=boot watchdog ${EXTRA_XEN_OPTS-} $extra_xen_opts
>  module2 (http)/gitlab-ci/vmlinuz console=hvc0 root=/dev/ram0 earlyprintk=xen
>  module2 --nounzip (http)/gitlab-ci/initrd-dom0
>  " > $TFTP/grub.cfg
>  
>  echo "#!ipxe
>  
> -kernel /gitlab-ci/xen $CONSOLE_OPTS loglvl=all guest_loglvl=all dom0_mem=4G console_timestamps=boot watchdog ${EXTRA_XEN_OPTS-} $extra_xen_opts || reboot
> +kernel /gitlab-ci/xen $XEN_CONSOLE loglvl=all guest_loglvl=all dom0_mem=4G console_timestamps=boot watchdog ${EXTRA_XEN_OPTS-} $extra_xen_opts || reboot
>  module /gitlab-ci/vmlinuz console=hvc0 root=/dev/ram0 earlyprintk=xen || reboot
>  module /gitlab-ci/initrd-dom0 || reboot
>  boot
> diff --git a/automation/scripts/xilinx-smoke-dom0-x86_64.sh b/automation/scripts/xilinx-smoke-dom0-x86_64.sh
> index 5379738019a7..0fe96d62534b 100755
> --- a/automation/scripts/xilinx-smoke-dom0-x86_64.sh
> +++ b/automation/scripts/xilinx-smoke-dom0-x86_64.sh
> @@ -146,7 +146,7 @@ cd ..
>  
>  # Load software into TFTP server directory.
>  TFTP="/scratch/gitlab-runner/tftp"
> -XEN_CMDLINE="${XEN_CMD_CONSOLE} ${XEN_CMD_XEN} ${XEN_CMD_DOM0} ${XEN_CMD_EXTRA}"
> +XEN_CMDLINE="${XEN_CONSOLE} ${XEN_CMD_XEN} ${XEN_CMD_DOM0} ${XEN_CMD_EXTRA}"
>  cp -f binaries/xen ${TFTP}/${TEST_BOARD}/xen
>  cp -f binaries/bzImage ${TFTP}/${TEST_BOARD}/vmlinuz
>  cp -f binaries/dom0-rootfs.cpio.gz ${TFTP}/${TEST_BOARD}/initrd-dom0
> -- 
> 2.55.0
> 

