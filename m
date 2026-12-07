Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A628606A31D
	for <xen-devel@archiver.kernel.org>; Mon,  7 Dec 2026 11:05:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=QcsMFFit
Received: from list by lists.xenproject.org with outflank-mailman.1517208.1705978 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaWWe-0003dg-DV; Mon, 07 Dec 2026 11:04:56 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1517208.1705978; Mon, 07 Dec 2026 11:04:56 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaWWe-0003dZ-9O; Mon, 07 Dec 2026 11:04:56 +0000
Received: by outflank-mailman (input) for mailman id 1517208;
 Mon, 07 Dec 2026 11:04:55 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2502d85ed0009f0f@swg.vates.tech>)
 id 1xaWWd-0003dT-Ca
 for xen-devel@lists.xenproject.org; Mon, 07 Dec 2026 11:04:55 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xaWWc-007WwO-Hx
 for xen-devel@lists.xenproject.org; Mon, 07 Dec 2026 12:04:54 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2502d85ed0009f0f@swg.vates.tech>)
 id 6b1692d5-bab6-0a2a0a5309dd-0a2a4503d464-6
 for <xen-devel@lists.xenproject.org>; Mon, 07 Dec 2026 12:04:54 +0100
Received: from [185.255.28.35] (helo=prod-mta-13-02.swg-srv.net)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2502d85ed0009f0f@swg.vates.tech>)
 id 6b1692d6-fae8-0a2a45030019-b9ff1c238ee1-3
 for <xen-devel@lists.xenproject.org>; Mon, 07 Dec 2026 12:04:54 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-02.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a2502d85ed0009f0f.004 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Mon, 07 Dec 2026 11:04:50 +0000
Received: from l14 (areims-651-1-80-194.w90-18.abo.wanadoo.fr [90.18.187.194])
 (Authenticated sender: anthony.perard)
 by mail2.vates.fr (Postfix) with ESMTPSA id CFD6182199;
 Mon,  7 Dec 2026 12:04:49 +0100 (CET)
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
 q=dns/txt; s=selector1; bh=Nbbhb9E/T4D5L2sxXnSFSGixUGYLMBVSKOkf9pAGtE8=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:in-reply-to:references:feedback-id;
 b=QcsMFFitMgubCy80lsgc+RWdP2Fu2r97f0vq3yBoXdH3je1ehyEPv+ZWJ2vdyV2kkrhBpxE4m
 lBSs20K2EovnsserlExPzxKMWRqPanM2mqNiGr6xjsO0rd+bWQs063ghSUncORNWNda8y6XqsED
 hn4T3thv30Balk+TJj12R3oFZI1RSc+i7t+X3YVZDGANeu68tvVzfFB97mciDn9pC1pW0ijGCtv
 ef0AcHnKHqYWv+L33JwPENFDhIKOOdihTALa+a2XX+k7JBpRR4Dlg7I7wQy8Fq8YNTBk5AGhNH2
 DSRZgiZIT0QJwMb9DeM9Cz938rOGPzibmwKDlmCCP3lA==
X-Zone-Loop: f614759e0cba08754a2af78c6f44152e28f14e55a216
x-campaign-type: default
x-transaction-id: 7447a8b1-7d21-41bf-9826-56f4819c7374
x-swg-uid: 01-07da7bb5-d9b2-4ded-9d3c-ce708b1c04f6
X-Mailer: Sweego
Message-ID:
 <1796641490.8631fc262581453bbf619ec5b2062170.1a2502d85ed0009f0f@vates.tech>
x-swg-bid: 1796641490.8631fc262581453bbf619ec5b2062170.1a2502d85ed0009f0f
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
Date: Mon, 7 Dec 2026 12:04:49 +0100
From: Anthony PERARD <anthony.perard@vates.tech>
To: Andrew Cooper <andrew.cooper3@citrix.com>
Cc: xen-devel@lists.xenproject.org, Doug Goldstein <cardoe@cardoe.com>,
	Stefano Stabellini <sstabellini@kernel.org>
Subject: Re: [XEN PATCH] CI: Update Arch Linux iasl dependency
References: <1796641077.8631fc262581453bbf619ec5b2062170.1a2502736e80009f0f@vates.tech>
 <0e020c53-0db5-4913-a56c-4f719c695c90@citrix.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <0e020c53-0db5-4913-a56c-4f719c695c90@citrix.com>
X-BM-Disclaimer: Yes
Content-Type: multipart/alternative; boundary="-=Part.41e.57ea4f6c9381773a.1a2502d840f.d550a1b4b27e1e8d=-"
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1796641489936
X-purgate-ID: tlsNG-33051d/1796641494-6E4CF4E9-F20B11F5/0/0
X-purgate-type: clean
X-purgate-size: 869
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

---=Part.41e.57ea4f6c9381773a.1a2502d840f.d550a1b4b27e1e8d=-
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 07, 2026 at 11:00:08AM +0000, Andrew Cooper wrote:
> On 07/12/2026 10:57 am, Anthony PERARD wrote:
> > Installing 'iasl' used to install the 'acpica' package, but that's not
> > the case anymore=2E (The "provides:iasl" have been removed=2E)
> >
> > Signed-off-by: Anthony PERARD <anthony=2Eperard@vates=2Etech>
>=20
> Acked-by: Andrew Cooper <andrew=2Ecooper3@citrix=2Ecom>
>=20
> I presume this was the failure from the scheduled rebuild then?

Yes!

> 2=2E658 error: target not found: iasl

Cheers,


-- 
Anthony Perard | Vates XCP-ng Developer

XCP-ng & Xen Orchestra - Vate=
s solutions

web: https://vates=2Etech
---=Part.41e.57ea4f6c9381773a.1a2502d840f.d550a1b4b27e1e8d=---

