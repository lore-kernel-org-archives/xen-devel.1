Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54185606A31A
	for <xen-devel@archiver.kernel.org>; Sun, 20 Dec 2026 09:46:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=xen.org header.i=@xen.org header.a=rsa-sha256 header.s=20200302mail header.b=KY3cWrZx
Received: from list by lists.xenproject.org with outflank-mailman.1542909.1718725 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfDUn-0000UH-Jn; Sun, 20 Dec 2026 09:46:25 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1542909.1718725; Sun, 20 Dec 2026 09:46:25 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfDUn-0000U9-Gb; Sun, 20 Dec 2026 09:46:25 +0000
Received: by outflank-mailman (input) for mailman id 1542909;
 Sun, 20 Dec 2026 09:46:24 +0000
Received: from mail.xenproject.org ([104.130.215.37])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <julien@xen.org>) id 1xfDUm-0000U2-0y
 for xen-devel@lists.xenproject.org; Sun, 20 Dec 2026 09:46:24 +0000
Received: from xenbits.xenproject.org ([104.239.192.120])
 by mail.xenproject.org with esmtp (Exim 4.98.2)
 (envelope-from <julien@xen.org>) id 1xfDUl-0000000Aj62-2XGn;
 Sun, 20 Dec 2026 09:46:23 +0000
Received: from 2a01cb08929da0000dfe569e36e0b2a7.ipv6.abo.wanadoo.fr
 ([2a01:cb08:929d:a000:dfe:569e:36e0:b2a7])
 by xenbits.xenproject.org with esmtpsa (TLS1.3) tls
 TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256 (Exim 4.98.2)
 (envelope-from <julien@xen.org>) id 1xfDUk-000000012cX-1j64;
 Sun, 20 Dec 2026 09:46:22 +0000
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
	bh=JZS+u7uITPKC7DyueioMTKIw3tIIA89TOVwsE/uOb9k=; b=KY3cWrZxNQmar4N5zmFErhwwg9
	zXNwGpddw6NhHm0cqVys+J4eFZ8CoHGkAJi826Xn48D3dWKwPLo90smh6BBm71Tv0u5TPTtbpi0zO
	rqpsZRLnT07CmAI7bnFtjOh6XQdTmEi9yzynpRutyflwnnX12R1IS2z6G1s/jO5cFSms=;
Message-ID: <6bc2ace6-81c8-4fae-bb32-350f51c5ab6b@xen.org>
Date: Sun, 20 Dec 2026 10:46:18 +0100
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
 <38a5c85c-acbb-4ad6-997b-ebff3db091ff@xen.org>
 <DNP350AUKAHU.9LDAPM6YRNRR@gmail.com>
Content-Language: en-GB
From: Julien Grall <julien@xen.org>
In-Reply-To: <DNP350AUKAHU.9LDAPM6YRNRR@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Gabriel,

On 19/12/2026 23:07, Gabriel Quintáns Souto wrote:
> On Sat Dec 19, 2026 at 10:08 PM CET, Julien Grall wrote:
>> Hi Gabriel,
>>
>> On 19/12/2026 14:16, Gabriel Quintáns Souto wrote:
>>> Static shared memory can create 1GB foreign mappings, as
>>> p2m_set_entry() picks the mapping size based only on alignment.
>>> p2m_put_page() doesn't have a put for level 1, so the references of
>>> such a mapping are never dropped, the pages are never freed and
>>> destroying the owner never completes.
>>>
>>> Putting the references of a 1GB block at once would take too long
>>> without being able to preempt, since relinquish_p2m_mapping() can only
>>> be preempted between entries. By changing the order to 2MB,
>>> __p2m_set_entry() can split the superpage and therefore put 2MB
>>> blocks, allowing the preemption check in relinquish_p2m_mapping() to
>>> work properly. For that, the check also needs ">=" instead of ">".
>>
>> I saw Stefano point about keeping the TODO in p2m_put_page(). But I have
>> to admit, I don't understand why we don't need to handle the case where
>> the mapping are dropped at runtime. Wouldn't this result to the same
>> issue you describe in this commit message?
>>
> 
> It would, but it's a different path from the one fixed here. I agreed
> to keep the TODO because I was planning to work on the other paths in
> follow-up series, so that it could eventually be removed.

I am fine with that. It wasn't overly clear from the cover letter that 
this will be left as a follow-up.

>>> The split needs a page from the P2M pool, which may be exhausted when
>>> the domain is destroyed. Reserve that page when the 1GB foreign mapping
>>> is created, and give it back to the pool right before the split.
>>
>> I am also still not convinced that 1GiB static shared memory is useful.
>> But if there is a desire from the other maintainers to keep it, then I
>> am not keen with this approach.
>>
> 
> I gave my opinion on this a few weeks ago, but I understand your point.
> I'm realising it's more complex to fix than it seemed at first, and it
> needs a lot of rework, so in principle I'd go for dropping the 1GB
> foreign mappings, as you originally suggested, unless someone sees a
> reason to keep them.
> 
>> AFAIK, you are able to destroy a dom0less domain but you can't reboot it
>> (xl doesn't allow you to create static mappings). Are you planning to
>> handle reboot? Even if we were going to support reboot, I am not sure
>> how many people would use it. So to me , it feels like a waste of memory.
>>
>> Have you considered a version where you don't need to allocate memory?
>> For instance, if we don't plan to handle runtime removal, we could store
>> the information about the 1GiB region we want to drop reference
>> relinquish (right next to lowest_mapped_gfn) and how far we went through it.
>>

I will reply out-of-order.

 > > Also,> the reserved page comes from the domain's own P2M pool, it's not
> additional memory.

The P2M pool is usually sized to the need of the domain by the user. 
Currently, we don't need those extra pages so one may have configured 
with just enough pages. With your proposal, it means the reserved pool 
would need to increase.

 > I considered it, but this was the simplest option I saw at first.

I have prototyped a version with Google Gemini. From a first look it 
doesn't look too bad. This is not tested:

diff --git a/xen/arch/arm/include/asm/p2m.h b/xen/arch/arm/include/asm/p2m.h
index xxxxxxx..xxxxxxx 100644
--- a/xen/arch/arm/include/asm/p2m.h
+++ b/xen/arch/arm/include/asm/p2m.h
@@ -112,6 +112,13 @@ struct p2m_domain {
      /* Back pointer to domain */
      struct domain *domain;

+    /*
+     * When relinquishing a 1GB foreign superpage, we unmap it immediately
+     * and drain its page references in chunks here to allow preemption
+     * without allocating a P2M page to split it.
+     */
+    mfn_t relinquish_foreign_mfn;
+    unsigned int relinquish_foreign_off;
+
      /* Lock to protect the P2M mapping */
      rwlock_t lock;
diff --git a/xen/arch/arm/mmu/p2m.c b/xen/arch/arm/mmu/p2m.c
index bb14d83..xxxxxxx 100644
--- a/xen/arch/arm/mmu/p2m.c
+++ b/xen/arch/arm/mmu/p2m.c
@@ -1517,6 +1517,8 @@ int p2m_init(struct domain *d)
      rwlock_init(&p2m->lock);
      spin_lock_init(&d->arch.paging.lock);
      INIT_PAGE_LIST_HEAD(&p2m->pages);
+    p2m->relinquish_foreign_mfn = INVALID_MFN;
+    p2m->relinquish_foreign_off = 0;
      INIT_PAGE_LIST_HEAD(&d->arch.paging.p2m_freelist);

      p2m->vmid = INVALID_VMID;
@@ -1572,6 +1574,31 @@ int p2m_teardown(struct domain *d, bool 
allow_preemption)
      return rc;
  }

+static int p2m_drain_foreign_l1(struct p2m_domain *p2m)
+{
+    const unsigned int total_pages = 1U << XEN_PT_LEVEL_ORDER(1);
+    const unsigned int chunk_pages = 1U << XEN_PT_LEVEL_ORDER(2); /* 2MB */
+
+    while ( p2m->relinquish_foreign_off < total_pages )
+    {
+        mfn_t mfn = mfn_add(p2m->relinquish_foreign_mfn,
+                            p2m->relinquish_foreign_off);
+        unsigned int i;
+
+        for ( i = 0; i < chunk_pages; i++ )
+            put_page(mfn_to_page(mfn_add(mfn, i)));
+
+        p2m->relinquish_foreign_off += chunk_pages;
+
+        if ( p2m->relinquish_foreign_off < total_pages &&
+             hypercall_preempt_check() )
+            return -ERESTART;
+    }
+
+    p2m->relinquish_foreign_mfn = INVALID_MFN;
+    p2m->relinquish_foreign_off = 0;
+    return 0;
+}
+
  int relinquish_p2m_mapping(struct domain *d)
  {
      struct p2m_domain *p2m = p2m_get_hostp2m(d);
@@ -1586,6 +1613,14 @@ int relinquish_p2m_mapping(struct domain *d)
      /* No mappings can be added in the P2M after the P2M lock is 
released. */
      p2m_write_lock(p2m);

+    /* Resume draining any previously unmapped 1GB foreign superpage */
+    if ( !mfn_eq(p2m->relinquish_foreign_mfn, INVALID_MFN) )
+    {
+        rc = p2m_drain_foreign_l1(p2m);
+        if ( rc )
+            goto out;
+    }
+
      for ( start = p2m->lowest_mapped_gfn;
            gfn_x(start) < gfn_x(end);
            start = gfn_next_boundary(start, order) )
@@ -1620,6 +1655,18 @@ int relinquish_p2m_mapping(struct domain *d)
                  printk(XENLOG_G_ERR "Unable to remove mapping 
gfn=%#"PRI_gfn" order=%u from the p2m of domain %d\n", gfn_x(start), 
order, d->domain_id);
                  goto out;
              }
+
+            if ( p2m_is_foreign(t) && order == XEN_PT_LEVEL_ORDER(1) )
+            {
+                p2m->relinquish_foreign_mfn = mfn;
+                p2m->relinquish_foreign_off = 0;
+
+                rc = p2m_drain_foreign_l1(p2m);
+                if ( rc )
+                {
+                    p2m->lowest_mapped_gfn = gfn_next_boundary(start, 
order);
+                    goto out;
+                }
+            }
          }
      }

Cheers,

-- 
Julien Grall


