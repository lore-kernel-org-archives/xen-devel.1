Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C63C0606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 12:53:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=P8BBEUjI
Received: from list by lists.xenproject.org with outflank-mailman.1537149.1716833 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeAzJ-0001dk-Cp; Thu, 17 Dec 2026 12:53:37 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1537149.1716833; Thu, 17 Dec 2026 12:53:37 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeAzJ-0001db-9i; Thu, 17 Dec 2026 12:53:37 +0000
Received: by outflank-mailman (input) for mailman id 1537149;
 Thu, 17 Dec 2026 12:53:36 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a28410a2a4000b29b@swg.vates.tech>)
 id 1xeAzI-0001XE-A0
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 12:53:36 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeAzH-006Iv4-Ml
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 13:53:35 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a28410a2a4000b29b@swg.vates.tech>)
 id 6b23db48-2eae-0a2a0a5409dd-0a2a45038a06-24
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 13:53:35 +0100
Received: from [185.255.28.34] (helo=prod-mta-13-01.swg-srv.net)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a28410a2a4000b29b@swg.vates.tech>)
 id 6b23db4e-fae8-0a2a45030019-b9ff1c22a40f-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 13:53:34 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-01.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a28410a2a4000b29b.003 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Thu, 17 Dec 2026 12:53:32 +0000
Received: from bazzite.gpn.vates.fr (88-188-240-210.subs.proxad.net
 [88.188.240.210]) (Authenticated sender: teddy.astie@vates.tech)
 by mail2.vates.fr (Postfix) with ESMTPSA id DA6489201DA;
 Thu, 17 Dec 2026 12:53:31 +0000 (UTC)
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
 q=dns/txt; s=selector1; bh=hWT48E42VJ7BMT4OqZpVNY7xUYgGIbHxRfA+lNwr32s=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:in-reply-to:references:feedback-id;
 b=P8BBEUjI13Fc3+a98ajIG35/O18t581ZicVJ37xaii21e8mBaa7b/+EfWN0VjFsGsy0QloJ7u
 w9oXSOQkXUcQInf58vKG2LPXAIeiSOhM3+MHhyoKJZbeYfyO1ZRBn4+i7AqVM76eZTJuDzrey/G
 o43is0/vF9sRkYW76Cj+pSQdOBkVM5IXpI18vYJYhzQhy+VcdCjtYVLv2YF/cP96DK+T9JvpFHs
 lL+8OoKIkGzuOL/9He/uzbblO3voMkc7FYZ31rYTC91XghBGmjt5uGVVs8oEw0A+5mXPJZWOMEO
 LL/s9OaA8CZ6SeFSn99qJJD8KIxhXFUUIjjxnvsmZtOw==
X-Zone-Loop: f03b9d6d664d7e77f28e5e559e0d852550effe670db6
x-campaign-type: default
x-transaction-id: 0b58c358-b88a-423d-b434-ae2607f57f1c
x-swg-uid: 01-8fc11f9e-77f7-4516-8cbc-393b41f3be14
X-Mailer: Sweego
Message-ID:
 <1797512012.8631fc262581453bbf619ec5b2062170.1a28410a2a4000b29b@vates.tech>
x-swg-bid: 1797512012.8631fc262581453bbf619ec5b2062170.1a28410a2a4000b29b
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
From: Teddy Astie <teddy.astie@vates.tech>
To: xen-devel@lists.xenproject.org
Cc: Teddy Astie <teddy.astie@vates.tech>,
	Tamas K Lengyel <tamas@tklengyel.com>,
	Jan Beulich <jan@xenproject.org>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger.pau@amd.com>
Subject: [PATCH v2 07/12] x86/mem_sharing: Refuse to fork into a domain which already has vCPUs
Date: Thu, 17 Dec 2026 13:53:27 +0100
In-Reply-To: <1797511883.8631fc262581453bbf619ec5b2062170.1a2840eab4a000b29b@vates.tech>
References: <1797511883.8631fc262581453bbf619ec5b2062170.1a2840eab4a000b29b@vates.tech>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-BM-Disclaimer: Yes
Content-Type: multipart/alternative; boundary="-=Part.f1.1eee0ef2eb8c35bf.1a28410a10a.7c3b90fc85b33838=-"
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1797512012042
X-purgate-ID: tlsNG-33051d/1797512014-764FC4E9-0BBFC8D3/0/0
X-purgate-type: clean
X-purgate-size: 1869
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

---=Part.f1.1eee0ef2eb8c35bf.1a28410a10a.7c3b90fc85b33838=-
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

A fork copies its parent's CPU policy with a plain structure assignment,
then creates its vCPUs=2E If the toolstack had already created vCPUs for
the fork, they were configured from the fork's default policy, and are
left inconsistent with the policy copied over them=2E

The CPU policy can't be changed any more once vCPUs exist=2E Apply the
same rule here, and refuse the fork with -EBUSY when the fork already
has vCPUs=2E The known users of XEN_MEMSHR_fork create the fork's domain
and leave the creation of its vCPUs to the fork operation=2E

Memory sharing is experimental, and the inconsistency only concerns the
fork's own state=2E

Fixes: 2c5119d637d4 ("x86/mem_sharing: Copy CPUID and MSR configuration du=
ring vm forking")
Signed-off-by: Teddy Astie <teddy=2Eastie@vates=2Etech>
---
 xen/arch/x86/mm/mem_sharing=2Ec | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/xen/arch/x86/mm/mem_sharing=2Ec b/xen/arch/x86/mm/mem_sharing=
=2Ec
index 5c7a0ff30e=2E=2Ea86c6758a7 100644
--- a/xen/arch/x86/mm/mem_sharing=2Ec
+++ b/xen/arch/x86/mm/mem_sharing=2Ec
@@ -1882,6 +1882,13 @@ static int fork(struct domain *cd, struct domain *d=
)
=20
     if ( !cd->parent )
     {
+        /*
+         * The fork's vCPUs are configured from the CPU policy copied bel=
ow,
+         * so they mustn't exist yet=2E
+         */
+        if ( domain_vcpu(cd, 0) )
+            return -EBUSY;
+
         if ( !get_domain(d) )
         {
             ASSERT_UNREACHABLE();
--=20
2=2E56=2E1



-- 
Teddy Astie | Vates XCP-ng Developer

XCP-ng & Xen Orchestra - Vates s=
olutions

web: https://vates=2Etech
---=Part.f1.1eee0ef2eb8c35bf.1a28410a10a.7c3b90fc85b33838=---

