Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AF28606A31A
	for <xen-devel@archiver.kernel.org>; Thu, 10 Dec 2026 15:41:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=asnivJ3T
Received: from list by lists.xenproject.org with outflank-mailman.1521804.1709338 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbgGk-0005iw-Qy; Thu, 10 Dec 2026 15:41:18 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1521804.1709338; Thu, 10 Dec 2026 15:41:18 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbgGk-0005ip-Nx; Thu, 10 Dec 2026 15:41:18 +0000
Received: by outflank-mailman (input) for mailman id 1521804;
 Thu, 10 Dec 2026 15:41:16 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92) id 1xbgGi-0005hj-NZ
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 15:41:16 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbgGi-00DZ15-14
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 16:41:16 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b1ac816-e002-0a2a0a5209dd-0a2a450896d0-22
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 16:41:16 +0100
Received: from [209.85.218.52] (helo=mail-ej1-f52.google.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b1ac81b-f659-0a2a45080019-d155da34bdae-3
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 16:41:15 +0100
Received: by mail-ej1-f52.google.com with SMTP id
 a640c23a62f3a-c5258ab8cf2so373596566b.1
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 07:41:15 -0800 (PST)
Received: from [192.168.1.6] (user-109-243-65-71.play-internet.pl.
 [109.243.65.71]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5597983fedsm206676266b.8.2026.12.10.07.41.14
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 10 Dec 2026 07:41:15 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:Content-Type:In-Reply-To:From:Content-Language:References:Cc:To:Subject:User-Agent:MIME-Version:Date:Message-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796917275; x=1797522075; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Oq6HMopk4E1kVaW8RdezPrD16+3N5wUUrqaqZeozAvA=;
        b=asnivJ3T0j6q4tqsKEa03s9f0EAUKh8Mbpc5DxNDCHvmd5k0tC0WMluh4TkgtmPmzz
         hXTCBTi/Tn5q3vx5f4oFUxc3e7dcp2Kqc+XCYN2x5T1157p9wSsjh8BkPPcHv/0RkCL7
         k0E/4dnbsheL9h8EDaq4eTYs9AYFC467bRSdPSPROF5u1Rzuy/x+kGshBaCqn0mQu/yf
         2n62w9MOg/NpCP+/9WTxJDhA47LYf9/jtGJfM/ZHm9xU1pUR3xjKXiDc2D1P/3ZGp9Sa
         9J6dpPuq7l+/AzdrRNPa/RPv69aa8t+PabPZWoDbPTHScMLghzW1JEnyTTyQKC72IFmG
         oYbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796917275; x=1797522075;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Oq6HMopk4E1kVaW8RdezPrD16+3N5wUUrqaqZeozAvA=;
        b=Oel74uFyyqZfvwMWtyUil188zLLhFhfWhlRfTdh93lddOnXhpJIlSeDMPG2VTvqu2o
         t92Sp1yPjGuOqCdLVc3n/YLajwPNhTqtlH8dqbfe+2FuvkPU+fuExXk2cmaMhnqyAP2l
         TjRRIq8DLK7hzx6h9BV9q8uIl4GsyRk61hR/uPVbgEQ/ESKx0JanE+nikop04YVgMz93
         sLstVuAAYKfQWhFyPILCJ14thuMpAxdYj0csZ406CRW0lw4RwphUFoG7slAm2iysnToI
         a1YP5lGGD7x19CaTInkG1quyeraiNq4My5vl1aax6En8f0MwhdB18i9F+P93qrLjLaSe
         E9BQ==
X-Forwarded-Encrypted: i=1; AL+hErEY4SbpIfDTUJ+JeAWj9iWlusfzfIH/IQlQ32BJHepVi0wdjmpWGyoZxg6LG910hqEC0IcwVLkW8IM=@lists.xenproject.org
X-Gm-Message-State: AB4q+uGFJEe4Iczu/+fmDlADN8ezbiDaZj0tEzCTZuKkpouSQdR4+yGs
	Z9fe83voDNkHOFRbdb9jZ7KTYgaHR9KQYeqkmRi0kNPF2iQBtR7r4PKt
X-Gm-Gg: AZFdTZfYN+pA3ckLuWtZ8ShVt31M0tel+WL2zSK/b5qbQmdkL5RH/9VssybfBPSO2kK
	FNRyHvzuoBYa54EdW8EUHrgQFIa84eZe+CGejlMunhFB6mvTM6i8Xtf5mn46fvZxyaJBTv9G8AM
	GSX7Hxx8cTnilR9cNEx0TEcpRAIbvl5rUHEkbUK8kv7dsRMe4wc1IL6lgF5oF7UObGsFHNY/0iT
	ryQK5wEMhKnnPjkE4XqImnEtbNCJnP1JKC6Q8BUJ9t3eomE6nUlzsKrtR1XVKcKx0N8jCrPV0lb
	vARIyzUC2AjUY0S3yVii5FioVqJkah4xNkZBI3BMPXT8Wg7sRRXWMYttdNpBkrMeTi1Nh3U61o5
	9EnkIt+1lUb+7PGJfsnH1xa3Qyj8UwiSEfuLAVLwfKwXNPkTQb4QbhBCjE1QPGGozZQJcvQlobg
	Vwb2d6TxWQYRFeEIelURtIxohuyFqshAAKgUPSXAInPmHpM6V6RrQbdyMn8asMv4jv3xb6EzkTI
	JqjHqidSvictcSxC87YAk7CGmo2byE31DH8o0zBzjrMkRhAROHZ23mPU3tV/goFZLV4NEeajlJv
	uSwaJkTFVTXWLVwAXZhJAfbCJI2AvZvjP95v8zZLrJ9HcZOaCNp8uigvLa+027+0CtWQ2koI+OU
	eNQ==
X-Received: by 2002:a17:906:d288:b0:c40:9839:c892 with SMTP id a640c23a62f3a-c55960b65a8mr347542866b.19.1796917275302;
        Thu, 10 Dec 2026 07:41:15 -0800 (PST)
Message-ID: <c4e24044-f4b9-4c58-b2d4-a39bc271a800@gmail.com>
Date: Thu, 10 Dec 2026 16:41:14 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] xen/mm: refuse to deal with special pages in
 guest_remove_page()
To: Roger Pau Monne <roger.pau@amd.com>, xen-devel@lists.xenproject.org
Cc: Community Manager <community.manager@xenproject.org>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jbeulich@suse.com>,
 Julien Grall <julien@xen.org>, Stefano Stabellini <sstabellini@kernel.org>,
 Teddy Astie <teddy.astie@vates.tech>
References: <20261210104715.42416-1-roger.pau@amd.com>
 <20261210104715.42416-3-roger.pau@amd.com>
Content-Language: en-US
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
In-Reply-To: <20261210104715.42416-3-roger.pau@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-c1860d/1796917276-CDD4887B-FBF5CFDE/10/73395122804
X-purgate-type: spam
X-purgate-size: 1972
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/10/26 11:47 AM, Roger Pau Monne wrote:
> guest_remove_page() logic is designed to deal with guest owned RAM pages,
> that are freed after unmapping from the p2m.  Special pages are not regular
> guest RAM, and hence should not be subject to guest_remove_page().
> 
> Otherwise the shared info page can be unmapped from the p2m using
> XENMEM_decrease_reservation, which drops the allocation reference and
> leaves the refcount of the page as 0, with just the PGC_xen_heap flag set.
> With a reference count of zero no further reference can be taken on the
> page: for example the control domain can no longer foreign map it.  Grant
> table frames are affected in the same way, and PV guests can likewise drop
> the allocation reference of such pages by passing their MFN.
> 
> Return -EPERM for special pages, as is already done for p2m_mmio_direct
> entries.  Special pages must be removed from the p2m with
> XENMEM_remove_from_physmap.
> 
> Failing to take a reference to the shared_info page in
> arch_domain_soft_reset() should now be impossible; add an
> ASSERT_UNREACHABLE() to the error path.
> 
> Signed-off-by: Roger Pau Monné <roger.pau@amd.com>
> ---
>   CHANGELOG.md          |  2 ++
>   xen/arch/x86/domain.c |  3 +++
>   xen/common/memory.c   | 15 +++++++++++----
>   3 files changed, 16 insertions(+), 4 deletions(-)
> 
> diff --git a/CHANGELOG.md b/CHANGELOG.md
> index b6c3193e139f..110925bc748f 100644
> --- a/CHANGELOG.md
> +++ b/CHANGELOG.md
> @@ -10,6 +10,8 @@ The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/)
>    - XEN_DOMCTL_DEV_DT's, FLASK_[GS]ETBOOL's, FLASK_CONTEXT_TO_SID's, and
>      FLASK_DEVICETREE_LABEL's input string sizes need to include the nul
>      terminator.
> + - XENMEM_decrease_reservation no longer removes special pages; use
> +   XENMEM_remove_from_physmap.

Acked-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>

Thanks.

~ Oleksii


