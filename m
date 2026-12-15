Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4073D606A68F
	for <xen-devel@archiver.kernel.org>; Tue, 15 Dec 2026 08:00:56 +0000 (UTC)
Received: from list by lists.xenproject.org with outflank-mailman.1531480.1713941 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdNSq-0002TV-7r; Tue, 15 Dec 2026 08:00:48 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1531480.1713941; Tue, 15 Dec 2026 08:00:48 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdNSq-0002TO-4U; Tue, 15 Dec 2026 08:00:48 +0000
Received: by outflank-mailman (input) for mailman id 1531480;
 Tue, 15 Dec 2026 08:00:46 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <nicola.vetrini@bugseng.com>) id 1xdNSo-0002TI-Nd
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 08:00:46 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdNSn-000NLm-TQ
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 09:00:45 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <nicola.vetrini@bugseng.com>)
 id 6b20f3ac-2eae-0a2a0a5409dd-0a2a450cde52-10
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 09:00:45 +0100
Received: from [162.55.131.47] (helo=support.bugseng.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <nicola.vetrini@bugseng.com>)
 id 6b20f3ad-f479-0a2a450c0019-a237832fbe36-3
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 09:00:45 +0100
Received: from support.bugseng.com (support.bugseng.com [162.55.131.47])
 (Authenticated sender: nicola)
 by support.bugseng.com (Postfix) with ESMTPA id 6C9D24EE0151;
 Tue, 15 Dec 2026 09:00:45 +0100 (CET)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; none
Authentication-Results: bugseng.com; arc=none smtp.remote-ip=162.55.131.47
ARC-Seal: i=1; d=bugseng.com; s=openarc; a=rsa-sha256; cv=none; t=1797321645;
	b=WEyAXaZhhjcKqODS5+rD3oj12SBGDOHWqvB11HxuVZ2Juo/K/L5T3BJ5cNvMf/2HGsDW
	 glpw77r9dZ9ptz4BKhN4ErFKSPFltRMSB3mg/Zmotjt8Vy+2qJ+d6ta+/n5xmdMDyZpkc
	 TFNN4+nvpKMOPVpctRwUKQALFm1CbF/JQEH/SRFjHSk5M/EUGZt/FxBohvd6pDXHrBvOW
	 H5Ep1CIWS7JrKLdR0pjlSMOuS9XeqwPf3YK89+vWMr4oeGubo9oF8RDs1LTbWL2NO9BLC
	 kj+qWU4iphncZGEstxpxZAFWtxs0YDF80pVA9srpD9i9mxoPbadTDt5c32VgNukKT0VqS
	 j3r6X0bZSe+p8gmD/T668GMywesRB26Dm4XZ2FftZle+Ie7lE6coj09umjDB6vmeLIu7S
	 A5wV2wNsHNDHbNmMRdqMSwdlAEwWmcH1EPmqktVuUSXecjVt3LZjY3LW1Y27oKAM8X2uA
	 YxbJ1PZ5KJ/w7oXTQ039N/aCiFrgws1mGLp40kZV9yV24B2ifuFEYoU70MAHYa9Lc4P3E
	 pz8zw687QOUoHPJOUPTXGOicsZktggyhKOukKZjBQsMDymdoI5WdEPgKCYypW9vdyOwUF
	 xgys/23W7vjrbFE/BIawoZsArzfYJUgTlQkP7HBal/RsDR8ixnR5wj2pU4qI1b4=
ARC-Message-Signature: i=1; d=bugseng.com; s=openarc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797321645;
	h=MIME-Version:Date:From:To:Cc:Subject:In-Reply-To:References:
	 Message-ID:X-Sender:Organization:Content-Type:
	 Content-Transfer-Encoding;
	bh=Gimi603xStMjOtAkJn43PYISd+tAx8cqkMZ+c0DhJ1g=;
	b=UBiLeuG8y2/mIWtkXF7i/LjexOqOs7PYs+B6DaNTbXrOpwKV2bJD5PKt9ubVkAuO6a8z
	 w2i9NOCrLe37DoueBdaSYNWgZDlNGt22GokFQA6Pu8M52jesSuDpZZagznDqBgBD2naG/
	 MXCG/Z7ysFyljcD93DFEROaTAKS+1lgmyCGSstr/hGeSENdVt0hqbjRirKmmphgwZ4EBo
	 uIGEjx6qFGzz5RM9evLwdhku9+h9i9ZPj2V3ZLZWlH14rNxcaEKH2Wh5rOtXMlLZX0Wo1
	 pSAn6BYs0jEQo6RmOO77A3vVq6YuvsGBnIa/DO0ojUM3C6RoyB7Q1Ha5Ii3fJVy3rlY8l
	 4OcPBOZywctyDaywBHQMAeJA3Hxhu1D/iggstZhZ3ZAJEVO8DyEH+q5XnvIAe1ml3xSf7
	 vpSgpyJMUpzXcWF4+l3TPutBbGj/eJWI6xlECOT5XL+gh1LfQ3cnr4iL0Vq30iMBfih/m
	 ewmvmBZ2zx3sgpVWEj95EhFxm8y+7BXpJW7G/vPag3c9ZwcNCdPBxSFHMT6M/C4PjsBhy
	 pte1bE//MIuzZPeEic8hCFDvM5f7JpO4YKw8aiEjbgdsFQtDOXg5faaAPghjoA7i9PoGK
	 Q1cL2h3AOpACFv1Snug5wcZuUpd4pcREeVI+FKz/tk8fyUF3iOiqUAqI671euEU=
ARC-Authentication-Results: i=1; bugseng.com; arc=none smtp.remote-ip=162.55.131.47
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 09:00:45 +0100
From: Nicola Vetrini <nicola.vetrini@bugseng.com>
To: Jan Beulich <jbeulich@suse.com>
Cc: Dmytro Prokopchuk1 <dmytro_prokopchuk1@epam.com>, Doug Goldstein
 <cardoe@cardoe.com>, Stefano Stabellini <sstabellini@kernel.org>, Baptiste
 Le Duc <baptiste.le-duc@vates.tech>, Andrew Cooper
 <andrew.cooper3@citrix.com>, Anthony PERARD <anthony.perard@vates.tech>,
 "michal.orzel | Guest" <michal.orzel@amd.com>, Jan Beulich
 <jan@xenproject.org>, Julien Grall <julien@xen.org>, =?UTF-8?Q?Roger_P?=
 =?UTF-8?Q?au_Monn=C3=A9?= <roger.pau@amd.com>,
 xen-devel@lists.xenproject.org
Subject: Re: [PATCH 05/21] eclair: set the STD.macident limit
In-Reply-To: <7e773253-fa96-45ca-9765-64e6d1245bad@suse.com>
References: <cover.1797276215.git.dmytro_prokopchuk1@epam.com>
 <1e035e95fe5fc2d042bcb4a372f125e65fadd3d3.1797276215.git.dmytro_prokopchuk1@epam.com>
 <7e773253-fa96-45ca-9765-64e6d1245bad@suse.com>
Message-ID: <b0c3ba5f9699f1c13e7d2237b2ea0269@bugseng.com>
X-Sender: nicola.vetrini@bugseng.com
Organization: BUGSENG s.r.l.
Content-Type: text/plain; charset=US-ASCII;
 format=flowed
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-d25034/1797321645-01EC2A5B-D0CAA3E7/0/0
X-purgate-type: clean
X-purgate-size: 784
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-15 08:55, Jan Beulich wrote:
> On 14.12.2026 21:04, Dmytro Prokopchuk1 wrote:
>> From: Nicola Vetrini <nicola.vetrini@bugseng.com>
>> 
>> Give ARM64 and x86_64 an 8192 limit on macros defined in one
>> translation unit, and document it. This replaces the placeholder
>> STD.ppifnest entry.
> 
> What is the choice of 8k based upon?
> 

My rationale was "the smallest power of two that doesn't trigger a 
violation". In GCC (well, CPP to be precise) it's effectively only 
limited by the available memory, but usually it's a good practice to fix 
a sufficiently high value to catch unintended blowup down the line.

-- 
Nicola Vetrini, B.Sc.
Software Engineer
BUGSENG (https://bugseng.com)
LinkedIn: https://www.linkedin.com/in/nicola-vetrini-a42471253

