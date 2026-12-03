Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA841606A322
	for <xen-devel@archiver.kernel.org>; Thu,  3 Dec 2026 06:54:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=Ts2cUqUn
Received: from list by lists.xenproject.org with outflank-mailman.1511601.1703989 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZ0ha-0002oI-UP; Thu, 03 Dec 2026 06:53:58 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1511601.1703989; Thu, 03 Dec 2026 06:53:58 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZ0ha-0002oB-Rr; Thu, 03 Dec 2026 06:53:58 +0000
Received: by outflank-mailman (input) for mailman id 1511601;
 Thu, 03 Dec 2026 06:53:57 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <bp@alien8.de>) id 1xZ0hY-0002nx-Pb
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 06:53:57 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZ0hY-000gz1-5m
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 07:53:56 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <bp@alien8.de>)
 id 6b1111f6-2eae-0a2a0a5409dd-0a2a4508c118-24
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 07:53:56 +0100
Received: from [65.109.113.108] (helo=mail.alien8.de)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <bp@alien8.de>)
 id 6b111203-f659-0a2a45080019-416d716c92a6-3
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 07:53:55 +0100
Received: from localhost (localhost.localdomain [127.0.0.1])
 by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id 4D0D440E0242; 
 Thu,  3 Dec 2026 06:53:55 +0000 (UTC)
Received: from mail.alien8.de ([127.0.0.1])
 by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
 with ESMTP id 4-VazZoQjMyr; Thu,  3 Dec 2026 06:53:52 +0000 (UTC)
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::2b])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest
 SHA256) (No client certificate requested)
 by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id DC42440E01F2;
 Thu,  3 Dec 2026 06:53:41 +0000 (UTC)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=alien8 header.d=alien8.de header.i="@alien8.de" header.h="Date:From:To:Cc:Subject:References:In-Reply-To"
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Authentication-Results: mail.alien8.de (amavisd-new); dkim=pass (4096-bit key)
	header.d=alien8.de
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1796280831; bh=W34XxRJVM6WGxr+88wksyOTt8nqEnetJvo9vewQLTsc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=Ts2cUqUnzopQ3Tgb7Wo4Nw+Z/0e6Uwg/kvxrix59LPkShczrqpIVzNaGzc60ZMjF1
	 k7CBz+EMiLEDEa7FJ7jOdoPuVQL4Lnf4YRxGe6ugdBDHQpLj2e+iTZEvNSCt8CBj3o
	 eNHs/AbDhC9aHyfrBnRigXZrSjTEbD/4qWOt2iEXFByGD2MA510q7ePfsp55tHkp09
	 2atsAQBzjEaITbCU2n/6KAAN9Fqdi7RNAd/yjA0AKM6+8i7Ovr9KHkfXiKQw76GMXC
	 WThaC0UEP7JFINoBx1FjhMUrScsZz0BKb4PYPSjPqgaaUkU8Liwv2Yv2IS9Qq1LCgI
	 dwJ078uM2zGbrsK2aLIIStzFsZDC8gsMzT/i7VuK77iEE4Nx7iW+xfX22HZ0oeSp0r
	 AfuOzrLE8rXpdEDM7d7m9Sfa2Jb4cokZssOwBJQSqYmLAfVC4eQEbLyDLX64BHhl2y
	 c7nWo0fNVA61jfykXVvb7EK9jL26axWhHVPVRPAz32yWT6pcjBVdpACXUSCgLQv+/m
	 ECQQT/nmKKg4wSoTRqhsKSziimjzvFKuFR4LBUI9Qdok24BUCdRTj9R6kqvMuhpaRP
	 v6nn9ys3YjTCDrzBhzmYicGPZH7A6NivyZB9UykFz0uUWeYMD2Dt5L1zmAndr9Unhm
	 ujR6Dtmg+Lr2bmWVNwU67KFI=
Date: Wed, 2 Dec 2026 22:53:38 -0800
From: Borislav Petkov <bp@alien8.de>
To: Teddy Astie <teddy.astie@vates.tech>
Cc: xen-devel@lists.xenproject.org, x86@kernel.org,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>, Juergen Gross <jgross@suse.com>,
	Boris Ostrovsky <boris.ostrovsky@oracle.com>
Subject: Re: [RFC PATCH 2/5] x86/mm/kaslr: Allow memory regions to be
 randomized before setup_arch()
Message-ID: <20261203065338.GCaxER8oPY2PHBAmv5@fat_crate.local>
References: <1796049266.8631fc262581453bbf619ec5b2062170.1a22ce0e79a0009157@vates.tech>
 <20261130143650.113116-2-teddy.astie@vates.tech>
 <1796049448.8631fc262581453bbf619ec5b2062170.1a22ce3ae410009157@vates.tech>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <1796049448.8631fc262581453bbf619ec5b2062170.1a22ce3ae410009157@vates.tech>
X-purgate-ID: tlsNG-c1860d/1796280836-DFAD487B-A2ED4AA4/0/0
X-purgate-type: clean
X-purgate-size: 1425
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 03:36:47PM +0100, Teddy Astie wrote:
> kernel_randomize_memory() is called from setup_arch(), which works
> because on bare metal, the direct map is only populated on demand by
> the early page fault handler until init_mem_mapping().
> 
> This isn't the case for Xen PV, where the direct map is built early
> in xen_start_kernel() and used right away, so the regions need to be
> randomized before that.
> 
> Make kernel_randomize_memory() a no-op once the regions have been
> randomized, so that an early caller isn't overridden by setup_arch().
> Warn if the direct map region turns out to be too small for the final
> max_pfn.

Do not explain the diff in your commit message.

> Signed-off-by: Teddy Astie <teddy.astie@vates.tech>
> Assisted-by: LLM

We don't use that tag anymore.

And since you're using AI, ask it to throw this clumsy version with a static
bool into its virtual trash can and to try again.

It can try again and be more elegant. Dunno, perhaps gate the
kernel_randomize_memory() call in setup_arch() using X86_FEATURE_XENPV or
whatever else CONFIG gunk we use nowadays for this type of
Xen-something-guest-type and put a comment ontop why we're doing that.

For example.

And I'm open to even better suggestions. Who knows, it might surprise us.

Thx.

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette

