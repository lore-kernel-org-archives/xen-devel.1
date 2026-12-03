Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A980D606A322
	for <xen-devel@archiver.kernel.org>; Thu,  3 Dec 2026 02:27:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dpQdu80o
Received: from list by lists.xenproject.org with outflank-mailman.1511483.1703905 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYwXv-0007OL-B3; Thu, 03 Dec 2026 02:27:43 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1511483.1703905; Thu, 03 Dec 2026 02:27:43 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYwXv-0007OE-8M; Thu, 03 Dec 2026 02:27:43 +0000
Received: by outflank-mailman (input) for mailman id 1511483;
 Thu, 03 Dec 2026 02:27:41 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xYwXt-0007O8-Cg
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 02:27:41 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYwXs-000Edj-Pa
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 03:27:40 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b10d33b-e002-0a2a0a5209dd-0a2a450b90dc-34
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 03:27:40 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b10d39b-b7e8-0a2a450b0019-aceafc1fc2dc-3
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 03:27:40 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id BF0FD40D70;
 Thu,  3 Dec 2026 02:27:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA81F1F00893;
 Thu,  3 Dec 2026 02:27:36 +0000 (UTC)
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
	s=k20260515; t=1796264858;
	bh=QNxrGupYDp02UQz2AXW85v/69EzibZYaSlIC2/ljFKc=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=dpQdu80oEe7n8Jj6yDLiJEVjFhmzOro+XAc1NEjAaEUPRxTrjedk1Qgk71HnXZB3M
	 f0l8BabigWKhaBU15al3olDcC3rurVEhu8C4lX7cu8Lxxp60Q6VK/53rX2MCVEASGa
	 hwK5F8QR4uTWQs4tOrCZN1U6dHPc/QnaIZpG9yOzQ3/SIaEMnRrTuJ19BBNTNNxdGN
	 cPXn4s1zmFP6m1e7u3yAXJAFDnU74/G+QweWWw/sQCi61uSFK7Lgh8T+3N34CL1i7n
	 R/dja722TrChrL+8eLr8yCWAYfeF1TBz4sDdRHh7GZxsfIMVmUlyxrc3gItsFTQh6l
	 OYRYjrF4wb80w==
Date: Wed, 2 Dec 2026 18:27:35 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Denis Mukhin <dmukhin@ford.com>
cc: xen-devel@lists.xenproject.org, andrew.cooper3@citrix.com, 
    anthony.perard@vates.tech, jbeulich@suse.com, julien@xen.org, 
    michal.orzel@amd.com, roger@xenproject.org, sstabellini@kernel.org, 
    dmukhin@xen.org
Subject: Re: [PATCH v1 09/13] CI: enable on-demand IPI latency test on AMD
 Zen2/Zen3 runners
In-Reply-To: <20261105013701.719658-10-dmukhin@ford.com>
Message-ID: <c7d8423a-a1cc-8a82-5bdb-655f3b38a341@kernel.org>
References: <20261105013701.719658-1-dmukhin@ford.com> <20261105013701.719658-10-dmukhin@ford.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-42698a/1796264860-18CCF9EA-A56AD4FA/0/0
X-purgate-type: clean
X-purgate-size: 1533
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
> Enable IPI latency test on hardware Zen2/Zen3 runners.

This is super nice! Thank you!


> Signed-off-by: Denis Mukhin <dmukhin@ford.com>


Pending the corresponding test being committed to XTF:

Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>


> ---
>  automation/gitlab-ci/test.yaml | 16 ++++++++++++++++
>  1 file changed, 16 insertions(+)
> 
> diff --git a/automation/gitlab-ci/test.yaml b/automation/gitlab-ci/test.yaml
> index 4d7d5e3d9a11..98edf7eb9ff5 100644
> --- a/automation/gitlab-ci/test.yaml
> +++ b/automation/gitlab-ci/test.yaml
> @@ -565,6 +565,14 @@ zen2-xtf-x86_64-gcc-debug:
>      - .xtf-x86_64-gcc-debug
>      - .test-jobs-hardware-xtf
>  
> +zen2-hvm64-interrupt-latency:
> +  extends:
> +    - zen2-xtf-x86_64-gcc-debug
> +    - .test-jobs-perf
> +  variables:
> +    SELECTED_XTF_ONLY: test-hvm64-interrupt-latency
> +    TEST_TIMEOUT_OVERRIDE: 600
> +
>  zen3p-smoke-x86_64-gcc-debug:
>    extends: .zen3p-x86_64
>    script:
> @@ -633,6 +641,14 @@ zen3p-xtf-x86_64-gcc-debug:
>      - .xtf-x86_64-gcc-debug
>      - .test-jobs-hardware-xtf
>  
> +zen3p-hvm64-interrupt-latency:
> +  extends:
> +    - zen3p-xtf-x86_64-gcc-debug
> +    - .test-jobs-perf
> +  variables:
> +    SELECTED_XTF_ONLY: test-hvm64-interrupt-latency
> +    TEST_TIMEOUT_OVERRIDE: 600
> +
>  qemu-smoke-dom0-arm64-gcc:
>    extends: .qemu-arm64
>    script:
> -- 
> 2.55.0
> 

