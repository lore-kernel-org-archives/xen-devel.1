Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D120606A321
	for <xen-devel@archiver.kernel.org>; Mon,  7 Dec 2026 13:05:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=IwGJ+vu8
Received: from list by lists.xenproject.org with outflank-mailman.1517458.1706306 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaYOh-00084H-D0; Mon, 07 Dec 2026 13:04:51 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1517458.1706306; Mon, 07 Dec 2026 13:04:51 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaYOh-00084A-AJ; Mon, 07 Dec 2026 13:04:51 +0000
Received: by outflank-mailman (input) for mailman id 1517458;
 Mon, 07 Dec 2026 13:04:50 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2509b4d390009f0f@swg.vates.tech>)
 id 1xaYOg-000844-Cp
 for xen-devel@lists.xenproject.org; Mon, 07 Dec 2026 13:04:50 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xaYOf-00DXZO-Pn
 for xen-devel@lists.xenproject.org; Mon, 07 Dec 2026 14:04:49 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2509b4d390009f0f@swg.vates.tech>)
 id 6b16aee7-8faa-0a2a0a5109dd-0a2a450aec0a-34
 for <xen-devel@lists.xenproject.org>; Mon, 07 Dec 2026 14:04:49 +0100
Received: from [185.255.28.35] (helo=prod-mta-13-02.swg-srv.net)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2509b4d390009f0f@swg.vates.tech>)
 id 6b16aef1-f2d2-0a2a450a0019-b9ff1c23a435-3
 for <xen-devel@lists.xenproject.org>; Mon, 07 Dec 2026 14:04:49 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-02.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a2509b4d390009f0f.005 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Mon, 07 Dec 2026 13:04:44 +0000
Received: from l14 (areims-651-1-80-194.w90-18.abo.wanadoo.fr [90.18.187.194])
 (Authenticated sender: anthony.perard)
 by mail2.vates.fr (Postfix) with ESMTPSA id D9A6F834F7;
 Mon,  7 Dec 2026 14:04:43 +0100 (CET)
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
 q=dns/txt; s=selector1; bh=hlfDQJnnEDS8uBGF7XqR0Fg85mgtIlgFKZFQXlWCnC0=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:in-reply-to:references:feedback-id;
 b=IwGJ+vu8OKLOjUGJhO8GLyw2QizDSG7l5lTDjIqMVPkKyaP9pDf4wqwa63ArzWlXW185RI1Yz
 9EXRxXifE+Ad/v1csjPCsDhLbHli40y6evAIAOxEX56Ym9CHfGU9zrLO7+AiRUxEcpGyfbfoJYc
 K6PH6PnH3p+jDrFV2Fvg6zaZKtG3jxYCWhDIucmnSQm8gDWBg4jqHbd5iGuk3/0ZM+Bpp0rZVC5
 5zjrPXO3S1NAFAMJGEcNTtxXPaCl1owAvszbcXssjSM9FyOfojNQJdFACoBIDnxOg4+tU8whxT8
 ApHug9KNky5s9UOdGZGjMlpXfuYGTbXlcJVACR9gvGkw==
X-Zone-Loop: 3acb6da4bb401b432744686c16148333fc65a0cc006f
x-campaign-type: default
x-transaction-id: 8c95c330-24b8-4506-9669-af37ce96e0bf
x-swg-uid: 01-faf511c5-1269-4f41-bb1b-7d0a39dbcfa1
X-Mailer: Sweego
Message-ID:
 <1796648684.8631fc262581453bbf619ec5b2062170.1a2509b4d390009f0f@vates.tech>
x-swg-bid: 1796648684.8631fc262581453bbf619ec5b2062170.1a2509b4d390009f0f
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
Date: Mon, 7 Dec 2026 14:04:43 +0100
From: Anthony PERARD <anthony.perard@vates.tech>
To: Roger Pau Monne <roger@xenproject.org>
Cc: xen-devel@lists.xenproject.org,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Michal Orzel <michal.orzel@amd.com>,
	Jan Beulich <jbeulich@suse.com>, Julien Grall <julien@xen.org>,
	Roger Pau =?iso-8859-1?Q?Monn=E9?= <roger.pau@amd.com>,
	Stefano Stabellini <sstabellini@kernel.org>
Subject: Re: [PATCH] MAINTAINERS: update my email address
References: <20261204100959.84694-1-roger@xenproject.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261204100959.84694-1-roger@xenproject.org>
X-BM-Disclaimer: Yes
Content-Type: multipart/alternative; boundary="-=Part.42b.4cbfa67dec10daef.1a2509b4a18.c97bad78a57e667a=-"
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1796648684056
X-purgate-ID: tlsNG-4011c0/1796648689-518C5CFC-FA7DAF81/0/0
X-purgate-type: clean
X-purgate-size: 686
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

---=Part.42b.4cbfa67dec10daef.1a2509b4a18.c97bad78a57e667a=-
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 04, 2026 at 11:09:59AM +0100, Roger Pau Monne wrote:
> Signed-off-by: Roger Pau Monn=C3=A9 <roger@xenproject=2Eorg>
> ---
>  MAINTAINERS | 12 ++++++------
>  1 file changed, 6 insertions(+), 6 deletions(-)

I think you miss one entry that have the wrong addr ;-)

line 397:
    Roger Pau Monn=C3=A9 <roger@xenproject=2Ecom>


-- 
Anthony Perard | Vates XCP-ng Developer

XCP-ng & Xen Orchestra - Vate=
s solutions

web: https://vates=2Etech
---=Part.42b.4cbfa67dec10daef.1a2509b4a18.c97bad78a57e667a=---

