Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1527D606A31F
	for <xen-devel@archiver.kernel.org>; Tue, 15 Dec 2026 01:31:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZYJzito1
Received: from list by lists.xenproject.org with outflank-mailman.1531145.1713697 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdHNh-0008Th-Gt; Tue, 15 Dec 2026 01:31:05 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1531145.1713697; Tue, 15 Dec 2026 01:31:05 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdHNh-0008Ta-Dx; Tue, 15 Dec 2026 01:31:05 +0000
Received: by outflank-mailman (input) for mailman id 1531145;
 Tue, 15 Dec 2026 01:31:04 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xdHNf-0008TR-V8
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 01:31:04 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdHNf-00FFW2-C7
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 02:31:03 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b209826-2eae-0a2a0a5409dd-0a2a4506d1c6-40
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 02:31:03 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b209855-195a-0a2a45060019-aceafc1f9916-3
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 02:31:02 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A65D743939;
 Tue, 15 Dec 2026 01:31:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B15861F01564;
 Tue, 15 Dec 2026 01:30:59 +0000 (UTC)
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
	s=k20260515; t=1797298260;
	bh=yZwGquwE8LR0q1IiDS+kGPbGnBqeV+xoj29A9er/FHE=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=ZYJzito1n8QBkyR9QtVsyYo9d425RA9a6E6BVG0LnV7x2zt1UdIZuZ7rJ5ZFiWbM/
	 OhP8RZIvIADWKvB/Op3V05X1aKe5rNHbeFuY7OWNLdyoAxxccQXhQXD34SF9glvS9T
	 /NZvoEmxBALf2AZxb8NWzA1+R+QcFTmMJWMX8xvVkNalIhtd2FlExp5LT/zZg1xga6
	 a/XZEZ5jGievqGe/y4tebFtZiRvXvJNP1SK/VPszQp9wpthUg2z+03g04weAihTtr9
	 VtRfFgxnfYTG5cluFRvRYYNUSJPBMqmLlKIOqEisWwYZ78l6htMErbDp6xm3sGxP3c
	 zTGy0DiKXYdeA==
Date: Mon, 14 Dec 2026 17:30:58 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Dmytro Prokopchuk1 <dmytro_prokopchuk1@epam.com>
cc: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, 
    Doug Goldstein <cardoe@cardoe.com>, 
    Stefano Stabellini <sstabellini@kernel.org>, 
    Baptiste Le Duc <baptiste.le-duc@vates.tech>
Subject: Re: [PATCH 01/21] automation: use the ECLAIR version 3.15.0
In-Reply-To: <8e777e0a47de1b98e7e6ac3f9373174d2bab81c2.1797276215.git.dmytro_prokopchuk1@epam.com>
Message-ID: <f8a1367e-2197-b132-3a9a-d9d66cae7c8f@kernel.org>
References: <cover.1797276215.git.dmytro_prokopchuk1@epam.com> <8e777e0a47de1b98e7e6ac3f9373174d2bab81c2.1797276215.git.dmytro_prokopchuk1@epam.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-16d1c6/1797298263-FE07177B-95C4C6A7/0/0
X-purgate-type: clean
X-purgate-size: 750
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 14 Dec 2026, Dmytro Prokopchuk1 wrote:
> Run the analysis jobs in the eclair:3.15.0 container which
> has installed the ECLAIR version 3.15.0.
> 
> Signed-off-by: Dmytro Prokopchuk <dmytro_prokopchuk1@epam.com>
> ---
>  automation/gitlab-ci/analyze.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/automation/gitlab-ci/analyze.yaml b/automation/gitlab-ci/analyze.yaml
> index 2f782c38c8..72ba3dbe4f 100644
> --- a/automation/gitlab-ci/analyze.yaml
> +++ b/automation/gitlab-ci/analyze.yaml
> @@ -1,5 +1,6 @@
>  .eclair-analysis:
>    stage: analyze
> +  image: eclair:3.15.0
>    tags:
>      - eclair-analysis
>    variables:


This should probably be the last patch in the series instead of the
first?

