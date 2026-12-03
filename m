Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D0E4606A322
	for <xen-devel@archiver.kernel.org>; Thu,  3 Dec 2026 02:29:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E8Sl6960
Received: from list by lists.xenproject.org with outflank-mailman.1511490.1703914 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYwZN-0007pN-LB; Thu, 03 Dec 2026 02:29:13 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1511490.1703914; Thu, 03 Dec 2026 02:29:13 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYwZN-0007pG-IK; Thu, 03 Dec 2026 02:29:13 +0000
Received: by outflank-mailman (input) for mailman id 1511490;
 Thu, 03 Dec 2026 02:29:12 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xYwZM-0007pA-OJ
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 02:29:12 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYwZM-002LwS-1N
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 03:29:12 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b10d3e0-2eae-0a2a0a5409dd-0a2a450284f0-10
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 03:29:12 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b10d3f6-4900-0a2a45020019-aceafc1fece2-3
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 03:29:11 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 9B7D544E61;
 Thu,  3 Dec 2026 02:29:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 09D7E1F000C1;
 Thu,  3 Dec 2026 02:29:07 +0000 (UTC)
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
	s=k20260515; t=1796264949;
	bh=254xzENHKibV6EWN6w+U7ygcc4Qdg3S7UWZi+QWartA=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=E8Sl69608GF5rSj0263oNyuLd/uVZz8ZLIFsAehorkjYlckoe84v5yjnI+WHNLcs+
	 7u127GZIUF9n0qhYI8DQDG9qbyZFpAVOT4HaG6WndE1vdjISIWD/1GRh2VPIuSFfV/
	 iazsINj49vbJVVxunGv6K3V12ppkcaPymR2v2Yydw39923JsNQiuQQwH7Ws7V8al0L
	 syjB0Xsd3p+OMxMR7rJX9zmbhMelzhn6v3rha1mF3DSdcbSMnciD6Tq+VaO45UCNYA
	 r/BGpnKL+Bw5NDTqQ8uASrbpWCtCjtRPwLZ9NIPlAiqzaBfZDh5WMzjKjaMDvXLyiu
	 xXe9X3v9jbBIg==
Date: Wed, 2 Dec 2026 18:29:07 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Denis Mukhin <dmukhin@ford.com>
cc: xen-devel@lists.xenproject.org, andrew.cooper3@citrix.com, 
    anthony.perard@vates.tech, jbeulich@suse.com, julien@xen.org, 
    michal.orzel@amd.com, roger@xenproject.org, sstabellini@kernel.org, 
    dmukhin@xen.org
Subject: Re: [PATCH v1 10/13] CI: x86: attempt to fixup flaky tests
In-Reply-To: <20261105013701.719658-11-dmukhin@ford.com>
Message-ID: <d39f71c1-c28b-878a-63ca-c405964e87f1@kernel.org>
References: <20261105013701.719658-1-dmukhin@ford.com> <20261105013701.719658-11-dmukhin@ford.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-720697/1796264951-F91236C6-889039FD/0/0
X-purgate-type: clean
X-purgate-size: 942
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
> Allow maximum of 2 retries to account for flaky infrastructure
> scripting for powering on the target board.
> 
> Signed-off-by: Denis Mukhin <dmukhin@ford.com>

I am a bit worried because this change would affect every ADL job. I'll
let Marek decide.


> ---
>  automation/gitlab-ci/test.yaml | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/automation/gitlab-ci/test.yaml b/automation/gitlab-ci/test.yaml
> index 98edf7eb9ff5..bf12b9123f1e 100644
> --- a/automation/gitlab-ci/test.yaml
> +++ b/automation/gitlab-ci/test.yaml
> @@ -192,6 +192,10 @@
>  
>  .adl-x86_64:
>    extends: .test-jobs-common
> +  # Account for infra failure
> +  retry:
> +    max: 2
> +    when: script_failure
>    variables:
>      # the test controller runs on RPi4
>      CONTAINER: alpine:qubes-hw-runner
> -- 
> 2.55.0
> 

