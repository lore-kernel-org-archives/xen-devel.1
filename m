Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57233606A33D
	for <xen-devel@archiver.kernel.org>; Thu,  3 Dec 2026 02:31:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SIrejPEm
Received: from list by lists.xenproject.org with outflank-mailman.1511504.1703932 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYwbK-0001MY-5g; Thu, 03 Dec 2026 02:31:14 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1511504.1703932; Thu, 03 Dec 2026 02:31:14 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYwbK-0001MR-33; Thu, 03 Dec 2026 02:31:14 +0000
Received: by outflank-mailman (input) for mailman id 1511504;
 Thu, 03 Dec 2026 02:31:13 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xYwbJ-0001ME-4I
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 02:31:13 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYwbI-00D9bs-HE
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 03:31:12 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b10d445-8faa-0a2a0a5109dd-0a2a4508bf5a-44
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 03:31:12 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b10d46f-f659-0a2a45080019-ac6904fee6b0-3
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 03:31:12 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 1EE7F61122;
 Thu,  3 Dec 2026 02:31:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 792691F000C1;
 Thu,  3 Dec 2026 02:31:09 +0000 (UTC)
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
	s=k20260515; t=1796265070;
	bh=wriWpxvRYC2gLrb2fmvZcqhfI8euy8rfJKAbwu0pRbQ=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=SIrejPEmd6o3DBJljmJBBgykKyeL/q7gsrsvJV85SY6zbb5UHtefD1FN7RXfRPWZG
	 2ghC0IOp+HQM4h+zHMb+2QAbdMbaF5A76XKshwbNH8sTDrtrZjSKzugdCuwU0Ar+jQ
	 pRkZhYX0YmHlpAvBhQpTy+23bmmHxC3Zu13pwrbgeXlgY+49EtSfB0AlNVJi7hiveD
	 JNA/fCeaLcF/jwfKkNRzhRmBuUtQb5m3ZEZR1R59F22IHeN0NNxIgwzyQOYmYtbT9P
	 i63hNx2uwkk0jHgq2Ulivtvbny4I2pc8ld6I47RGib4wQ17bVCNGKopIFLVbYrBvrK
	 fJnR+XBtuIW6A==
Date: Wed, 2 Dec 2026 18:31:08 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Denis Mukhin <dmukhin@ford.com>
cc: xen-devel@lists.xenproject.org, andrew.cooper3@citrix.com, 
    anthony.perard@vates.tech, jbeulich@suse.com, julien@xen.org, 
    michal.orzel@amd.com, roger@xenproject.org, sstabellini@kernel.org, 
    dmukhin@xen.org
Subject: Re: [PATCH v1 12/13] CI: add on-demand XTF test jobs on AMD Zen5
In-Reply-To: <20261105013701.719658-13-dmukhin@ford.com>
Message-ID: <6c04e6d4-9bd0-875a-8dd9-8b0bed47108c@kernel.org>
References: <20261105013701.719658-1-dmukhin@ford.com> <20261105013701.719658-13-dmukhin@ford.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-c1860d/1796265072-CFCD387B-3E978E6E/0/0
X-purgate-type: clean
X-purgate-size: 1616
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
> Add on-demand XTF test jobs: complete run of all tests and
> a standalone interrupt latency test (AVIC).
> 
> Signed-off-by: Denis Mukhin <dmukhin@ford.com>

Pending the XTF test being committed to XTF:

Acked-by: Stefano Stabellini <sstabellini@kernel.org>


> ---
>  automation/gitlab-ci/test.yaml            | 14 ++++++++++++++
>  automation/scripts/include/xtf/qubes-hw21 |  1 +
>  2 files changed, 15 insertions(+)
>  create mode 120000 automation/scripts/include/xtf/qubes-hw21
> 
> diff --git a/automation/gitlab-ci/test.yaml b/automation/gitlab-ci/test.yaml
> index 05dbd0d3e07c..f65758cf3b96 100644
> --- a/automation/gitlab-ci/test.yaml
> +++ b/automation/gitlab-ci/test.yaml
> @@ -276,6 +276,20 @@
>    tags:
>      - qubes-hw21
>  
> +zen5-xtf-x86_64-gcc-debug:
> +  extends:
> +    - .zen5-x86_64
> +    - .xtf-x86_64-gcc-debug
> +    - .test-jobs-hardware-xtf
> +
> +zen5-hvm64-interrupt-latency:
> +  extends:
> +    - zen5-xtf-x86_64-gcc-debug
> +    - .test-jobs-perf
> +  variables:
> +    SELECTED_XTF_ONLY: test-hvm64-interrupt-latency
> +    TEST_TIMEOUT_OVERRIDE: 600
> +
>  # Test jobs
>  build-each-commit-gcc:
>    extends: .test-jobs-common
> diff --git a/automation/scripts/include/xtf/qubes-hw21 b/automation/scripts/include/xtf/qubes-hw21
> new file mode 120000
> index 000000000000..c6b7de7308b6
> --- /dev/null
> +++ b/automation/scripts/include/xtf/qubes-hw21
> @@ -0,0 +1 @@
> +qubes-x86_64
> \ No newline at end of file
> -- 
> 2.55.0
> 

