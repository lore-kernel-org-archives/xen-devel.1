Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47813606A31A
	for <xen-devel@archiver.kernel.org>; Mon, 21 Dec 2026 08:00:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aol.com header.i=@aol.com header.a=rsa-sha256 header.s=a2048 header.b=Zhn9naXI
Received: from list by lists.xenproject.org with outflank-mailman.1543694.1718970 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfYJT-0007qm-Kv; Mon, 21 Dec 2026 08:00:07 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1543694.1718970; Mon, 21 Dec 2026 08:00:07 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfYJT-0007qd-Fd; Mon, 21 Dec 2026 08:00:07 +0000
Received: by outflank-mailman (input) for mailman id 1543694;
 Mon, 21 Dec 2026 08:00:06 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@aol.com>) id 1xfYJR-0007Uq-SG
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 08:00:06 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfYJQ-004Tv5-Gu
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 09:00:04 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b28dc84-e002-0a2a0a5209dd-0a2a4507c634-0
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 09:00:04 +0100
Received: from [74.6.128.31] (helo=sonic304-56.consmr.mail.bf2.yahoo.com)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b28dc83-b4ea-0a2a45070019-4a06801f8d89-3
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 09:00:04 +0100
Received: from sonic.gate.mail.ne1.yahoo.com by
 sonic304.consmr.mail.bf2.yahoo.com with HTTP; Mon, 21 Dec 2026 08:00:02 +0000
Received: by hermes--production-ir2-7c4859dc89-vw2vb (Yahoo Inc. Hermes SMTP
 Server) with ESMTPA ID 5e9ba30b06bee38dd44bae0ad9bf864f; 
 Mon, 21 Dec 2026 08:00:01 +0000 (UTC)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=a2048 header.d=aol.com header.i="@aol.com" header.h="Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aol.com; s=a2048;
 t=1797840002; bh=vSfovGkum3MlXxw0oGmWTHUwgcmjiLugBGF8zb6ezPU=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type;
 b=Zhn9naXIKqXehnOSvj7cuMc68WBmK/VhAJe/9eoP+fmSujx7FYcqKEZSZVRf9ph5f84HfPe/B4M
 iHEvXZJT++hjVUwjyAs/zHNVLiLLF4yrYfpMerkyrfreRfhoGIm0fAb4z3zxeNjWyiQLrZIsEaQoi
 SNFy0smylbADnJeHcEaQBz2wyoTCAhfkaRstr6vCzgzuFKwCepdNc8KMkZRRy5k8c3kvrh5fAlN7f
 WCbebuJdxdid8KyxbghxejY0gxzL9yl2OzwIt3zagsbzdHESxKXsWPytdnrFmUJ6fXakks3u3rUw7
 fTovYWQfTegSxaOokEfFKIRmK2XnE3+gdq3w==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797840002; bh=rONTAoMEspsYPafi5t7RwmM6yyIuUZ5/vvq1BSmm3M2=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=Q/K9XgMS7xpgC0W+B3aY+UQAR6f
 8M6FegxshHVrBWxix6uD9CGbHMZYCm9964RTBsoYirw+DhBBo7K7Ca+KiMHh54YDbcU60DDccRtC+
 PaxWgo3BY0Al0cfEFZLrDF7uod3SFAYg+2uUzIl+6lPQOJyp0noJlSPahCPeGEUt/7nL+aSwoj6nW
 QNQjVyKi5DZc+I38HHOZ57QLnIkuCMSUVCcFEbH7JNo0EH+WgqX4QOa/JqatoVpvEuRwZMZ8pNISb
 fix96qgx7tNEpSUoWXxNljaXFiXkxP9Z2kRQPR5AAEu2IUSwQJrK+KXd2kOmnh04jDzZmjbwY3poY
 wAA25qA==
X-YMail-OSG: 58ruXMgVM1nE0bRvzQwGCVzDSFBGWWj1jJTvH69jwgrNWlJtNd0T69cnJnrl3.g
 iBYO6IpUcLUlB7isb8.MgpLqRWfqZNlbSf5_b1ASx8NHSc4BD0ArKMpZutyx0rnCHpKnfNZlmjZG
 vfB.i60mFAH5ruZlEXU4ezwqegBCdzbRKsoFb8jww2ZaCF0kjud4K0G5pJMWRMcz5B1cW90X_jR4
 y63Uzd2NfhE4DKfith_aVq9zU6B5QMZzU1UnRsbCgeBuLQ3S5reQxX3reHPIOqOEFhJjD6YGV3sg
 ncXcA9MlnpamVb_.fRaHxC7QCmYqy5cX05x7jPifiMBqZxk65uOQAG5jz0nO0oAF4m1_LuszwEMd
 72bPWjlIQABoasanOonALJGk_Xr8ePXsrv5wUvl4JbW5rVWHcWHgFI3mAbiTZO6PN3pK8XtAMVS_
 F8RkJi2.MNzwjj_rdIidyD6hXSxs2zgCZP_vSNCt1jnhsbEsexsso4tuZnIQNtWyRNoyeUxyhwZJ
 9WdTeHTON7Cc6eAhO.GF0YEIaKld7c5bwtc982P0DwB0oiZfpTwHEim.hzvwVTvnBjsz0zcpwcBM
 hmhVoESkLFCsTnvpA2kRwxbzAo22diW6k0iy12P.0wnN6V7618KuNbm7IJq10RdtRRC7Pv6A4bp_
 NnVvHf6I8n6YACMTQCtIo_jwO5Q27WxpEiwe5or35q.iKyaEptK0I.lkCvBJ9woPNsM03KmjDeEP
 5eYKLc7qqmqPn_uDNAqIdbfEFWC1JRjAqZjk_QUwVqDp7ApffeJm4AYGdSSA7OaIJfeAJxH3myp5
 K3JJ5F7xlFlyNJp21_Dj4MVoe1VuPpu2g9WlmF7bdJ9f3neGS0WBjVWeYz0w320vShLidZwRBYcK
 1WkeTyD7S0L6I.5wn1HjdF1.Ww4oiKBrU3u1g2nhI9wx1kx6rDMHzx2p_t01tMm3_0r.2NAyd37x
 Up.wxuMrbgjmdtDLlmbVsjDELEt3xgIHT0RCLY7HHH_r.4KH.hamuuCgYOFwKUSFI3UpVeaAqW9A
 eNerae22MHfkDJ1xRz3auO6JHIJfQ_h2Kmt.F7094xGlX1cxCza.HBO5Fr3U2s4UCGBHr1A61XgT
 xLrVR.VpZ5ldHTxi3daXrfTAb8MBENPoJzDnDAs1QP9UWiHt0VZoMZHAZfiPCF7BbbXZXpm0aHcX
 Jvaz5UqqYlXJ9BEGEQToHWAa8uiajalGaHIoyKVGCAMgRi9g7d2y2KCWUh0wMNiZkl5Jq1ATZogl
 TTHgL9HHedlv3cP0E2dZEjnfbStonHLERUEHNZ8wwYBUMY65OIeU8685RxzkiILQwKrP2aOytnp5
 lunIRheX_Wc7PgZ5pOrbH8VsuI0jCq6jeEwRPCY4G_AUqsDxQgKbTjmmQ34PW9.X70LZ_NjRlUv7
 rJTlzyWi0iDR0b1ZIaqCVKxB6076WSpL3MunRswAT9ZE85cd1KZo9OVtcp7edgE7CTIeX0au1HMI
 zcOQq1k7k2P7TSVFTSnsbkxDdb3NYpNvXkPvLHnGcqE63Kq5bsGXRMPHG_KiaH_h27nMEqrjBnTo
 dZHNs5lWqAwHg.e_jAXD1dOfDhHTngQkHeYVgz_MPVrIMvFtRdvUomlPIliRIBMQ1.B.tr8Bm1rL
 4ssVSrkWG4CgfRVskCy5QRMby1eLl28d8VeHoG05i589DNVLLTVkuO7gQfsYbMFcO.CeKSexFl.z
 eKjZTYcr1Q3gfpUD0LtUzfh9JBbt5g9AftS_tUEPo4EcEkq7WE5z8CLQgXmE_vUEYAr.nlQmwkXw
 _sIDYeyKOu7_KLlHmiv.Bw0fl99Y6Nm.pryh8Faz1KiZ8OxaptBmRbGp5NxItLdrujO7aQOM4xa1
 JE9EpRD5NOhVRGHmfusw6MEZYNJHYhAY2m7M5XUz3kMCGbRlOJubq24NE1zuj1IENc191ZT0YPq3
 ZQntsC70Xvi1HfovFZl5gAP0q.3lNI1TtZBdNqAc7.wRUguDZFGh7L3L2BUBZT0QzSdOAo015zVl
 6VpUWeP549Ew4KqbYspVUJTWCnN5gTSCNtQpqggbAicLE85YT5IgWfjKGtypL6eqycblQgWOPMEF
 hr5Pm3nLOrUfmv3gGxUkNaUL7JC5VzQctRvS3wGL.j5AEUl7Q5ctWhxQ6uydxLqGuda4A10Xceyk
 U9yPf4Bnkv8p_GsAnuPvQNEpI2FHSn2i8rk6AKwH1_zjzyU2WE7CKissexCMshaiLFAVMPZ.S7Wv
 eW9a_sArxyGr3WBWeeYsUXB8Z3oYl0_rTVLo94C09NXkuMpsI7PtWe0WiHAY-
X-Sonic-MF: <jbeulich@aol.com>
X-Sonic-ID: 401e1cd8-6aa2-472f-8638-e4b1b04ce2a6
Message-ID: <fe892ad3-2ad6-47a9-8588-22ca48d8c3b8@aol.com>
Date: Mon, 21 Dec 2026 08:59:59 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 02/13] x86/passthrough: don't blindly assume vCPU-s exist
To: Andrew Cooper <andrew.cooper3@citrix.com>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>
Cc: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>,
 Julien Grall <julien@xen.org>, Stefano Stabellini <sstabellini@kernel.org>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Teddy Astie <teddy.astie@vates.tech>
References: <1ea6d02b-8fba-4b1e-969c-033d6a7be233@suse.com>
 <ebe22349-be46-4853-a142-ffc934c995ba@suse.com> <ayVl_ExDn4ppnI7G@Mac.lan>
 <012ef0a5-dd9a-41c5-813d-3cf74f5c17f3@citrix.com>
Content-Language: en-US
From: Jan Beulich <jbeulich@aol.com>
In-Reply-To: <012ef0a5-dd9a-41c5-813d-3cf74f5c17f3@citrix.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.aol
X-purgate-ID: tlsNG-ef75cf/1797840004-352CCAE4-A095F9CF/0/0
X-purgate-type: clean
X-purgate-size: 2358
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 18.12.2026 18:07, Andrew Cooper wrote:
> On 18/12/2026 4:57 pm, Roger Pau Monné wrote:
>> On Thu, Nov 26, 2026 at 02:36:20PM +0100, Jan Beulich wrote:
>>> First, pirq_guest_bind() really only needs a vCPU to establish IRQ
>>> affinity, and it already has fallback logic which can be used if the vCPU
>>> passed in is NULL. Have the caller pass in a (guaranteed non-NULL) domain
>>> pointer, making the vCPU one optional.
>>>
>>> Reported-by: Roger Pau Monné <roger.pau@amd.com>
>>>
>>> While altering pirq_guest_bind()'s signature also convert its boolean
>>> parameter to bool.
>>>
>>> Further, while generally hvm_girq_dest_2_vcpu_id() would return only IDs
>>> of valid vCPU-s, for a single-vCPU guest it would return 0 no matter
>>> whether that vCPU was created already. Use domain_vcpu() when consuming
>>> the return value; subsequent code already deals with the pointer being
>>> NULL.
>>>
>>> Fixes: fbe487b996b5 ("PCI passthru: VT-d I/O hooks")
>>> Fixes: 85715f4bc7c9 ("MSI 5/6: add MSI support to passthrough HVM domain")
>>> Fixes:  ("")
>> I think:
>>
>> Fixes: 023e3bc72dc3 ("x86: Make assigned devices' interrupts delivery to right vcpu.")

That's what I have locally. I must have sent a slightly stale patch.

>>> --- a/xen/drivers/passthrough/x86/hvm.c
>>> +++ b/xen/drivers/passthrough/x86/hvm.c
>>> @@ -315,7 +315,7 @@ int pt_irq_create_bind(
>>>               */
>>>              pirq_dpci->dom = d;
>>>              /* bind after hvm_irq_dpci is setup to avoid race with irq handler*/
>>> -            rc = pirq_guest_bind(d->vcpu[0], info, 0);
>>> +            rc = pirq_guest_bind(d, d->vcpu[0], info, 0);
>> You probably want to use domain_vcpu(d, 0) here and on the instance
>> below?
>>
>> I don't think the switch to domain_vcpu() here is strictly needed, but
>> given the context of the series it seems better.  With just the Fixes
>> tag adjusted:
>>
>> Reviewed-by: Roger Pau Monné <roger.pau@amd.com>

Thanks.

>> The switch to domain_vcpu() I leave up to you, maybe there's a reason
>> to not use it here that I'm missing.

Since NULL is tolerable and the vCPU ID is fixed, I thought it can be left
as is, but ...

> We want to end up with no manual d->vcpu[] references, so people can't
> skip the checks.
... if we deem this a goal, I can surely switch.

Jan

