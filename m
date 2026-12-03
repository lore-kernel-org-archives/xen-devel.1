Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B61F6606A322
	for <xen-devel@archiver.kernel.org>; Thu,  3 Dec 2026 01:35:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OFhsdLlF
Received: from list by lists.xenproject.org with outflank-mailman.1511409.1703843 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYvjW-0003TZ-9h; Thu, 03 Dec 2026 01:35:38 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1511409.1703843; Thu, 03 Dec 2026 01:35:38 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYvjW-0003TS-6f; Thu, 03 Dec 2026 01:35:38 +0000
Received: by outflank-mailman (input) for mailman id 1511409;
 Thu, 03 Dec 2026 01:35:37 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xYvjV-0003TK-At
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 01:35:37 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYvjU-001myS-MV
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 02:35:36 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b10c767-bab6-0a2a0a5309dd-0a2a4508dc62-2
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 02:35:36 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b10c767-f659-0a2a45080019-aceafc1f97f4-3
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 02:35:36 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 4E76840912;
 Thu,  3 Dec 2026 01:35:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E36821F000C1;
 Thu,  3 Dec 2026 01:35:32 +0000 (UTC)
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
	s=k20260515; t=1796261734;
	bh=j3jZkCBgQZnUP0M7uv//YGP+7hTrMJCx153ejVdnb1c=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=OFhsdLlFfSA7myZw5/iwmE8qvf71mL6pdKs7FKjKveSY9qze2C762Yq+laNI48O7j
	 K7xGCwUSj1a0lq92uUeOPU9jLUQstGRi4FTar3UbvUJX+bNmxzG9opUz/bczM1dx1h
	 pOPuKGMDAgcU9ljSoG0FHtWaze6xnWQY3MEEZXBpps4ihbrf0voHeB0MhNFEyu5u3o
	 xl65JJSbxC4ka8zWZKWCOaAL1LOTQk03eq9Za9I0BYlqCmu53tQQCty3O1fwP5mAwJ
	 xkMlKy3/XRSTks+NOdM9n/NQyJRVQOVLEJ+oQvOnJNTvsg0gZHPd/iEZEYaJYi6cX2
	 HNSftsKlsnxVg==
Date: Wed, 2 Dec 2026 17:35:31 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Denis Mukhin <dmukhin@ford.com>
cc: xen-devel@lists.xenproject.org, andrew.cooper3@citrix.com, 
    anthony.perard@vates.tech, jbeulich@suse.com, julien@xen.org, 
    michal.orzel@amd.com, roger@xenproject.org, sstabellini@kernel.org, 
    dmukhin@xen.org
Subject: Re: [PATCH v1 03/13] CI: unify naming for hypervisor extra
 arguments
In-Reply-To: <20261105013701.719658-4-dmukhin@ford.com>
Message-ID: <bfae43b0-2fd4-76de-5c46-ed73312b43ee@kernel.org>
References: <20261105013701.719658-1-dmukhin@ford.com> <20261105013701.719658-4-dmukhin@ford.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-c1860d/1796261736-DF6D687B-7ACB7094/0/0
X-purgate-type: clean
X-purgate-size: 2328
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
> Update the name of environment variable used to append an extra
> hypervisor arguments to 'EXTRA_XEN_CMDLINE' for consistency
> with existing 'XEN_CMDLINE'.
> 
> Not a functional change.
> 
> Signed-off-by: Denis Mukhin <dmukhin@ford.com>

Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>


> ---
>  automation/gitlab-ci/test.yaml     | 2 +-
>  automation/scripts/qubes-x86_64.sh | 4 ++--
>  2 files changed, 3 insertions(+), 3 deletions(-)
> 
> diff --git a/automation/gitlab-ci/test.yaml b/automation/gitlab-ci/test.yaml
> index f984c34a922e..047c4d513a65 100644
> --- a/automation/gitlab-ci/test.yaml
> +++ b/automation/gitlab-ci/test.yaml
> @@ -177,7 +177,7 @@
>      PCIDEV: "56:00.0"
>      PCIDEV_INTR: "MSI-X"
>      XEN_CONSOLE: "console=com1 com1=115200,8n1"
> -    EXTRA_XEN_OPTS: "fred"
> +    EXTRA_XEN_CMDLINE: "fred"
>      SUT_ADDR: test-22.testnet
>    tags:
>      - qubes-hw22
> diff --git a/automation/scripts/qubes-x86_64.sh b/automation/scripts/qubes-x86_64.sh
> index 73cbdff2be72..580a1e86f1ef 100755
> --- a/automation/scripts/qubes-x86_64.sh
> +++ b/automation/scripts/qubes-x86_64.sh
> @@ -260,14 +260,14 @@ TFTP=/scratch/gitlab-runner/tftp
>  CONTROLLER=control@thor.testnet
>  
>  echo "
> -multiboot2 (http)/gitlab-ci/xen $XEN_CONSOLE loglvl=all guest_loglvl=all dom0_mem=4G console_timestamps=boot watchdog ${EXTRA_XEN_OPTS-} $extra_xen_opts
> +multiboot2 (http)/gitlab-ci/xen $XEN_CONSOLE loglvl=all guest_loglvl=all dom0_mem=4G console_timestamps=boot watchdog ${EXTRA_XEN_CMDLINE-} $extra_xen_opts
>  module2 (http)/gitlab-ci/vmlinuz console=hvc0 root=/dev/ram0 earlyprintk=xen
>  module2 --nounzip (http)/gitlab-ci/initrd-dom0
>  " > $TFTP/grub.cfg
>  
>  echo "#!ipxe
>  
> -kernel /gitlab-ci/xen $XEN_CONSOLE loglvl=all guest_loglvl=all dom0_mem=4G console_timestamps=boot watchdog ${EXTRA_XEN_OPTS-} $extra_xen_opts || reboot
> +kernel /gitlab-ci/xen $XEN_CONSOLE loglvl=all guest_loglvl=all dom0_mem=4G console_timestamps=boot watchdog ${EXTRA_XEN_CMDLINE-} $extra_xen_opts || reboot
>  module /gitlab-ci/vmlinuz console=hvc0 root=/dev/ram0 earlyprintk=xen || reboot
>  module /gitlab-ci/initrd-dom0 || reboot
>  boot
> -- 
> 2.55.0
> 

