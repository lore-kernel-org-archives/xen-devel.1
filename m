Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08385606A31D
	for <xen-devel@archiver.kernel.org>; Wed, 16 Dec 2026 16:22:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=pYkMdO2i
Received: from list by lists.xenproject.org with outflank-mailman.1534759.1716011 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdrlb-0005fl-Uw; Wed, 16 Dec 2026 16:22:11 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1534759.1716011; Wed, 16 Dec 2026 16:22:11 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdrlb-0005fe-Qt; Wed, 16 Dec 2026 16:22:11 +0000
Received: by outflank-mailman (input) for mailman id 1534759;
 Wed, 16 Dec 2026 16:22:11 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a27fa9374600072f0@swg.vates.tech>)
 id 1xdrlb-0005fY-53
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 16:22:11 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdrla-00AqGO-96
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 17:22:10 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a27fa9374600072f0@swg.vates.tech>)
 id 6b22ba98-2eae-0a2a0a5409dd-0a2a450bcdfe-42
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 17:22:10 +0100
Received: from [185.255.28.34] (helo=prod-mta-13-01.swg-srv.net)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a27fa9374600072f0@swg.vates.tech>)
 id 6b22bab1-b7e8-0a2a450b0019-b9ff1c22a445-3
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 17:22:10 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-01.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a27fa9374600072f0.003 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Wed, 16 Dec 2026 16:22:05 +0000
Received: from l14 (areims-651-1-80-194.w90-18.abo.wanadoo.fr [90.18.187.194])
 (Authenticated sender: anthony.perard)
 by mail2.vates.fr (Postfix) with ESMTPSA id 54C689201DA;
 Wed, 16 Dec 2026 16:22:05 +0000 (UTC)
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
 q=dns/txt; s=selector1; bh=A9+/AeBQ5NhqeN+KabEmuqiAcMx0Mjs2tb1tNvSbeSI=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:in-reply-to:references:feedback-id;
 b=pYkMdO2ii3v4d+xK8YBMeqhF0AmGBY6cvXZB+Q9OlSONMTUeijMHTSJ2E240Bm0kol9bqVBOG
 +YQkslJZgMXHrA4IiSI0ecHXzgXvkQ9d5KbkHZJALa3To3VFiB+NT8T+d59rYeOE4Hs0jNodj7+
 W78LNhhydfH04LbOath3nNct0my/p5nzXRHIiz9WKVSB+XrswGpYSojcr4/iduYAzgVWwkB/KnM
 jfHiiC+iAEp5fy2tERnXgmo9Ig63ScejKwECDTE/yOFpK3t7KBmmKL6QFIZInGAeedMnnCtNWrd
 JMHBuk1wV40uofuwtyWGVNrtEvvHD38me2uzDs7fCFrw==
X-Zone-Loop: abb7ff32a59806cafa74322f73c09ce32bab9d143045
x-campaign-type: default
x-transaction-id: 0a5ed78c-b317-4f48-9d03-1eea0ad4b6ea
x-swg-uid: 01-c0d2ad93-f428-478a-bdaf-8bb07880a231
X-Mailer: Sweego
Message-ID:
 <1797438125.8631fc262581453bbf619ec5b2062170.1a27fa9374600072f0@vates.tech>
x-swg-bid: 1797438125.8631fc262581453bbf619ec5b2062170.1a27fa9374600072f0
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
Date: Wed, 16 Dec 2026 17:22:05 +0100
From: Anthony PERARD <anthony.perard@vates.tech>
To: Bala Andegue =?iso-8859-1?Q?Fran=E7ois?= Lionnel <balaandeguefrancoislionnel@gmail.com>
Cc: Stephen Cheng <stephen.cheng@citrix.com>,
	xen-devel@lists.xenproject.org
Subject: Re: [PATCH] tools/xenconsoled: fix detection of sscanf() failure in
 xs_gather()
References: <20261127222049.128481-1-balaandeguefrancoislionnel@gmail.com>
 <20261203043613.238744-1-stephen.cheng@citrix.com>
 <CABqoPO4rgbLpfdEXsXBHMTOWh_noeSqRq5tQibW_gGi-UKAPHA@mail.gmail.com>
 <CABqoPO4vUdYr-wqa_HD2j5Zsm42TmnL5D==9pOVD8nuEwBA2UQ@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CABqoPO4vUdYr-wqa_HD2j5Zsm42TmnL5D==9pOVD8nuEwBA2UQ@mail.gmail.com>
X-BM-Disclaimer: Yes
Content-Type: multipart/alternative; boundary="-=Part.ad.a0c8ae2702a551ef.1a27fa9357e.d96e9203b6c11369=-"
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1797438125448
X-purgate-ID: tlsNG-42698a/1797438130-184CB9EA-D09F659C/0/0
X-purgate-type: clean
X-purgate-size: 836
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

---=Part.ad.a0c8ae2702a551ef.1a27fa9357e.d96e9203b6c11369=-
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 11:51:08AM +0100, Bala Andegue Fran=C3=A7ois Lionne=
l wrote:
> Hi Anthony,
>=20
> Gentle ping on this patch, in case it got lost=2E It has a Reviewed-by
> from Stephen Cheng and still applies to current staging=2E
>=20
> It also carries an Assisted-by: tag, which is no longer wanted=2E Could
> you drop it when committing? I can also resend without it if you
> prefer=2E

No, that's fine,

Acked-by: Anthony PERARD <anthony=2Eperard@vates=2Etech>

Thanks,


-- 
Anthony Perard | Vates XCP-ng Developer

XCP-ng & Xen Orchestra - Vate=
s solutions

web: https://vates=2Etech
---=Part.ad.a0c8ae2702a551ef.1a27fa9357e.d96e9203b6c11369=---

