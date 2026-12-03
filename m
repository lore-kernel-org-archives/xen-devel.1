Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ED84606A322
	for <xen-devel@archiver.kernel.org>; Thu,  3 Dec 2026 10:11:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=AA0S+XxZ
Received: from list by lists.xenproject.org with outflank-mailman.1512005.1704320 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZ3mC-0007el-7T; Thu, 03 Dec 2026 10:10:56 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1512005.1704320; Thu, 03 Dec 2026 10:10:56 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZ3mC-0007ee-4r; Thu, 03 Dec 2026 10:10:56 +0000
Received: by outflank-mailman (input) for mailman id 1512005;
 Thu, 03 Dec 2026 10:10:55 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a23b629fe40005c1a@swg.vates.tech>)
 id 1xZ3mA-0007eX-U5
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 10:10:55 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZ3mA-00DR5T-4M
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 11:10:54 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a23b629fe40005c1a@swg.vates.tech>)
 id 6b114029-2eae-0a2a0a5409dd-0a2a450a9f36-36
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 11:10:54 +0100
Received: from [185.255.28.35] (helo=prod-mta-13-02.swg-srv.net)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a23b629fe40005c1a@swg.vates.tech>)
 id 6b11402d-f2d2-0a2a450a0019-b9ff1c239abd-3
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 11:10:53 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-02.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a23b629fe40005c1a.004 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Thu, 03 Dec 2026 10:10:48 +0000
Received: from [192.168.27.69] (82-67-211-29.subs.proxad.net [82.67.211.29])
 (Authenticated sender: julian.vetter)
 by mail2.vates.fr (Postfix) with ESMTPSA id EB1EB81B85;
 Thu,  3 Dec 2026 11:10:47 +0100 (CET)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=vates.tech header.i="@vates.tech" header.h="From:Subject:Date:Message-ID:To:Cc:MIME-Version:Content-Type:In-Reply-To:References:Feedback-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vates.tech;
 q=dns/txt; s=selector1; bh=m9MVb61fWCRJX98oe8ku0jZPjt+Gs2KP3OqiNpj/gJM=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:in-reply-to:references:feedback-id;
 b=AA0S+XxZbQnWv8nOMxq2QxtADsweInn/j0Ry/KSQlhKkk8tMaOYtlL5I7qtUY3u3qsjTXtFn9
 ULE4gxkySXKE08JLxN7yhcHk/E2ptmNMQyyKg7PbFy5oLhjBOw/5MJm31LzgyYOCf/xhBt/HWGp
 I71e6J+YlChWPMyUkeMFuYg9FbhRKvQzAJkI0GwknH/EwKLoG3mFGiTmkwORsy1pJ/EvozaFY/6
 dGYRIFYb6IoqtHRxeB7hSc2oAnw3HRmGH7DIwEV8G9iKUDttdzml0q+lm8TCJBCTuCqFvWu0G8z
 SGz56bngWeiKuyNR5vkWcHBt9vVpBQ1iNQFF1vWPQ6mw==
X-Zone-Loop: 7be2e6b96ad3af57f9cfda786f5831fa5e5bcc2973c1
x-campaign-type: default
x-transaction-id: f12f6672-b01f-442c-baf6-f6daad82c278
x-swg-uid: 01-9de16ab8-8bc2-4da1-944d-fd30428673a5
X-Mailer: Sweego
Message-ID:
 <1796292648.8631fc262581453bbf619ec5b2062170.1a23b629fe40005c1a@vates.tech>
x-swg-bid: 1796292648.8631fc262581453bbf619ec5b2062170.1a23b629fe40005c1a
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
Date: Thu, 3 Dec 2026 11:10:47 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 0/3] Support multiple ioreq pages
To: Jan Beulich <jbeulich@suse.com>,
 Anthony PERARD <anthony.perard@vates.tech>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 Michal Orzel <michal.orzel@amd.com>, Julien Grall <julien@xen.org>,
 Stefano Stabellini <sstabellini@kernel.org>, xen-devel@lists.xenproject.org
References: <20260420093820.825969-1-julian.vetter@vates.tech>
 <23816f6d-57eb-4567-b6da-93269e6a1c23@suse.com>
 <1788509352.8631fc262581453bbf619ec5b2062170.1a06b76f0aa000c4f3@vates.tech>
 <98ea7e14-4787-43a2-81ef-a65493e3cd92@suse.com>
Content-Language: en-US
From: Julian Vetter <julian.vetter@vates.tech>
In-Reply-To: <98ea7e14-4787-43a2-81ef-a65493e3cd92@suse.com>
X-BM-Disclaimer: Yes
Content-Type: multipart/alternative; boundary="-=Part.375.9c3b3e8d4c6c159.1a23b629d86.40fab728603f7e49=-"
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1796292648326
X-purgate-ID: tlsNG-4011c0/1796292653-53AD4CFC-46E355DF/0/0
X-purgate-type: clean
X-purgate-size: 3352
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_MUA_MOZILLA,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

---=Part.375.9c3b3e8d4c6c159.1a23b629d86.40fab728603f7e49=-
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable


On 9/4/26 10:27 AM, Jan Beulich wrote:

>> But it looks like both changes in QEMU are for having more vCPU, so
>> having both at the same time might be better=2E

Hello Jan and Anthony,
thank you for your replies and sorry for my late reply=2E I agree, the two=
=20
are independent=2E The only thing they have in common is that each needs=
=20
QEMU to change how it maps the ioreq page(s)=2E

> Growing ioreq_t (in particular the data size it can hold) doesn't have
> anything to do with increased vCPU count, I think=2E
>=20
>> So yes, I'm all for less complexity, but I can't ask for this to be a
>> blocker, especially if the other change might takes years=2E So far, I
>> don't think I've seen any patches for QEMU=2E
>=20
> How exactly a new ioreq_t would want to look like remains to be discusse=
d=2E
> Perhaps we could go an intermediate route here: Add provisions (e=2Eg=2E=
 a
> full page per vCPU, plus a format identifier at the start of that page),
> allowing the enlarged ioreq_t to be put on top, yet without needing any
> (further) changes to the map/unmap logic?
I understand the goal=2E We want to only change the map/unmap logic once=
=2E=20
But I'm not sure a full page per vCPU is the right way to get there=2E

- It wastes most of each page=2E ioreq_t is 32 bytes, so a page per vCPU=
=20
leaves a lot of space unused=2E Even an ioreq_t two or four times as large=
=20
would still fit dozens of slots per page=2E With 256 vCPUs that's 256=20
pages per ioreq server (and up to 8 servers per domain), where 2 pages=20
would be enough=2E

- The series already makes map/unmap independent of the number of pages=2E=
=20
Everything is driven by nr_ioreq_pages(), so a bigger ioreq_t only needs=
=20
that calculation to use the slot size=2E Allocation, vmap(), teardown,=20
is_ioreq_server_page() and the acquire_resource frame indexing would all=
=20
stay as they are=2E I think that meets your goal without the per-vCPU page=
=20
cost=2E

- A page-per-vCPU layout can't be the default, since existing device=20
models expect the packed vcpu_ioreq[] array=2E It would have to be opt-in=
=20
at ioreq server creation, i=2Ee=2E a new interface, and Xen would have to=
=20
support both layouts anyway=2E

- On the Xen side it also means tracking up to HVM_MAX_VCPUS pages per=20
server=2E That breaks the bounded on-stack array you asked for in v6, so=
=20
we'd need a different tracking mechanism=2E

Separately from that question, existing device models keep working=20
unchanged with the packed layout for up to 128 vCPUs=2E

Would you be OK with me sending v7 that keeps the packed layout (with
the remaining v6 comments addressed and nr_ioreq_pages() written in=20
terms of the slot size), and leaving the layout/format negotiation to=20
the ioreq_t to a later work? If you'd prefer patch 3 to wait until the=20
APIC ID work is done, could patches 1 and 2 go in on their own meanwhile?

Thank you=2E

Julian


-- 
Julian Vetter | Vates Hypervisor & Kernel Developer

XCP-ng & Xen Orch=
estra - Vates solutions

web: https://vates=2Etech
---=Part.375.9c3b3e8d4c6c159.1a23b629d86.40fab728603f7e49=---

