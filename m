Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1624E606A32F
	for <xen-devel@archiver.kernel.org>; Sat, 19 Dec 2026 21:08:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=xen.org header.i=@xen.org header.a=rsa-sha256 header.s=20200302mail header.b=tPNajlM6
Received: from list by lists.xenproject.org with outflank-mailman.1542393.1718699 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xf1fR-0005Fy-J7; Sat, 19 Dec 2026 21:08:37 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1542393.1718699; Sat, 19 Dec 2026 21:08:37 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xf1fR-0005Fr-GT; Sat, 19 Dec 2026 21:08:37 +0000
Received: by outflank-mailman (input) for mailman id 1542393;
 Sat, 19 Dec 2026 21:08:36 +0000
Received: from mail.xenproject.org ([104.130.215.37])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <julien@xen.org>) id 1xf1fQ-0005Fi-F5
 for xen-devel@lists.xenproject.org; Sat, 19 Dec 2026 21:08:36 +0000
Received: from xenbits.xenproject.org ([104.239.192.120])
 by mail.xenproject.org with esmtp (Exim 4.98.2)
 (envelope-from <julien@xen.org>) id 1xf1fP-00000008ZE4-3bE4;
 Sat, 19 Dec 2026 21:08:35 +0000
Received: from 2a01cb08929da0000dfe569e36e0b2a7.ipv6.abo.wanadoo.fr
 ([2a01:cb08:929d:a000:dfe:569e:36e0:b2a7])
 by xenbits.xenproject.org with esmtpsa (TLS1.3) tls
 TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256 (Exim 4.98.2)
 (envelope-from <julien@xen.org>) id 1xf1fP-00000006Nw5-2kpI;
 Sat, 19 Dec 2026 21:08:35 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=xen.org;
	s=20200302mail; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:
	References:Cc:To:Subject:MIME-Version:Date:Message-ID;
	bh=TjXoLRJDrONSNmjiz3P0MfaI/4u+zmYcUAqSuatbanU=; b=tPNajlM6iGdm1PG1w+M6QyImtV
	xL+8M1p3pLOM9rMa57X4UswKbASSV+nDzs9oz+ovAk8e6s2zK37Qdrro2ZcydmWxbPhuzMWM4N0Ld
	7/9gEDzinJWTjSsaG8DmghuHjI1Vbe0w1oryjZxdlWap3i9oG88Tt+fksvkKTFvvPxmQ=;
Message-ID: <38a5c85c-acbb-4ad6-997b-ebff3db091ff@xen.org>
Date: Sat, 19 Dec 2026 22:08:32 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 2/2] xen/arm: p2m: split level 1 foreign superpages for
 preemption
To: =?UTF-8?Q?Gabriel_Quint=C3=A1ns_Souto?= <gabi.qs.mail@gmail.com>,
 xen-devel@lists.xenproject.org
Cc: Luca Fancellu <luca.fancellu@arm.com>,
 Stefano Stabellini <sstabellini@kernel.org>,
 Bertrand Marquis <bertrand.marquis@arm.com>,
 Michal Orzel <michal.orzel@amd.com>,
 Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
References: <20261219141625.29763-1-gabi.qs.mail@gmail.com>
 <20261219141625.29763-3-gabi.qs.mail@gmail.com>
Content-Language: en-GB
From: Julien Grall <julien@xen.org>
In-Reply-To: <20261219141625.29763-3-gabi.qs.mail@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Gabriel,

On 19/12/2026 14:16, Gabriel Quintáns Souto wrote:
> Static shared memory can create 1GB foreign mappings, as
> p2m_set_entry() picks the mapping size based only on alignment.
> p2m_put_page() doesn't have a put for level 1, so the references of
> such a mapping are never dropped, the pages are never freed and
> destroying the owner never completes.
> 
> Putting the references of a 1GB block at once would take too long
> without being able to preempt, since relinquish_p2m_mapping() can only
> be preempted between entries. By changing the order to 2MB,
> __p2m_set_entry() can split the superpage and therefore put 2MB
> blocks, allowing the preemption check in relinquish_p2m_mapping() to
> work properly. For that, the check also needs ">=" instead of ">".

I saw Stefano point about keeping the TODO in p2m_put_page(). But I have 
to admit, I don't understand why we don't need to handle the case where 
the mapping are dropped at runtime. Wouldn't this result to the same 
issue you describe in this commit message?

I think we should refuse removing

> 
> The split needs a page from the P2M pool, which may be exhausted when
> the domain is destroyed. Reserve that page when the 1GB foreign mapping
> is created, and give it back to the pool right before the split.

I am also still not convinced that 1GiB static shared memory is useful.
But if there is a desire from the other maintainers to keep it, then I 
am not keen with this approach.

AFAIK, you are able to destroy a dom0less domain but you can't reboot it 
(xl doesn't allow you to create static mappings). Are you planning to 
handle reboot? Even if we were going to support reboot, I am not sure 
how many people would use it. So to me , it feels like a waste of memory.

Have you considered a version where you don't need to allocate memory?
For instance, if we don't plan to handle runtime removal, we could store 
the information about the 1GiB region we want to drop reference 
relinquish (right next to lowest_mapped_gfn) and how far we went through it.

> The hardware domain has no P2M pool, its P2M pages come from the heap,
> so it doesn't reserve the page.

Regardless what I wrote above, I think the key point is the hardware 
domain never reboot today. So you don't need to reserve extra memory. 
Otherwise, you would have a similar problem as relinquish could fail.

[...]

>               /*
>                * For valid mapping, the start will always be aligned as
>                * entry will be removed whilst relinquishing.
>                */
>               rc = __p2m_set_entry(p2m, start, order, INVALID_MFN,
>                                    p2m_invalid, p2m_access_rwx);
> +

Spurious change?

>               if ( unlikely(rc) )
>               {
>                   printk(XENLOG_G_ERR "Unable to remove mapping gfn=%#"PRI_gfn" order=%u from the p2m of domain %d\n", gfn_x(start), order, d->domain_id);

Cheers,

-- 
Julien Grall


