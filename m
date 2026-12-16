Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DD20606A320
	for <xen-devel@archiver.kernel.org>; Wed, 16 Dec 2026 13:59:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=gpYGDBSB
Received: from list by lists.xenproject.org with outflank-mailman.1534394.1715788 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdpXY-0006LI-9N; Wed, 16 Dec 2026 13:59:32 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1534394.1715788; Wed, 16 Dec 2026 13:59:32 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdpXY-0006Jp-4S; Wed, 16 Dec 2026 13:59:32 +0000
Received: by outflank-mailman (input) for mailman id 1534394;
 Wed, 16 Dec 2026 13:59:30 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a27f269df400072f0@swg.vates.tech>)
 id 1xdpXW-000688-Pv
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 13:59:30 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdpXW-00AMne-52
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 14:59:30 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a27f269df400072f0@swg.vates.tech>)
 id 6b22993b-bab6-0a2a0a5309dd-0a2a4501c7b8-16
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 14:59:30 +0100
Received: from [185.255.28.18] (helo=prod-mta-13.swg-srv.net)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a27f269df400072f0@swg.vates.tech>)
 id 6b229941-5bcc-0a2a45010019-b9ff1c12a021-4
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 14:59:30 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a27f269df400072f0.005 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Wed, 16 Dec 2026 13:59:26 +0000
Received: from localhost.localdomain
 (areims-651-1-80-194.w90-18.abo.wanadoo.fr [90.18.187.194])
 (Authenticated sender: anthony.perard)
 by mail2.vates.fr (Postfix) with ESMTPSA id 626999201DA;
 Wed, 16 Dec 2026 13:59:26 +0000 (UTC)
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
 q=dns/txt; s=selector1; bh=ttyKqznvcdolYJOKHeYWgG9nADqleYCbGEJAbFBMp5g=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:in-reply-to:references:feedback-id;
 b=gpYGDBSBK9MqJjoPZ8A6FhqkDPLTfRPjb0C698JeHTgurEtIzvrObIfFUOUcLYq2c2Kpdj5jv
 ROh6V+5sU8E/9+F4tMB3gK+tGlbkkV7wPuwLQtnuh9FzEgQRLjz0UYtjqvE9ikPdI/KnpkRdBpo
 ifIWMlCj1QtaO7+40gUseu7tY2Vw5k9qO7fF9E4imvmJejbqoMKtdUDzfvg0stqzl/kg9jzkEpf
 JeBPqJ5/iC6bp3Onl1bfpKibtrUPNxEMsTluCJ8xk2oGG9yq6mtOwthz5clLhJHLLlVv++/eda9
 OVbvXoYmNO+vp7R3YePpO36p9P5XAZfAR79pO0Kb7qZw==
X-Zone-Loop: 4e64778720488ded46339178e79007c6622af3f97332
x-campaign-type: default
x-transaction-id: 89d8ae9d-21fb-4f97-bfb4-3ebcc8e92d0e
x-swg-uid: 01-3ee45e54-9a55-4c0a-8f3a-5a603f60750c
X-Mailer: Sweego
Message-ID:
 <1797429567.8631fc262581453bbf619ec5b2062170.1a27f269df400072f0@vates.tech>
x-swg-bid: 1797429567.8631fc262581453bbf619ec5b2062170.1a27f269df400072f0
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [PATCH v2 6/9] tools/libs/guest: add XCFLAGS_COMPRESS_LZ4 to
 request LZ4 compression
From: Anthony PERARD <anthony.perard@vates.tech>
To: Marcus Granado <marcus.granado@citrix.com>
Cc: xen-devel@lists.xenproject.org, 
 Andrew Cooper <andrew.cooper3@citrix.com>, 
 =?utf-8?q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>, 
 Frediano Ziglio <freddy77@gmail.com>, 
 Anthony PERARD <anthony.perard@vates.tech>, 
 =?utf-8?q?Marek_Marczykowski-G=C3=B3recki?= <marmarek@invisiblethingslab.com>, 
 Teddy Astie <teddy.astie@vates.tech>
In-Reply-To: <20261020200238.1815766-7-marcus.granado@citrix.com>
References: <20261020200238.1815766-1-marcus.granado@citrix.com>
 <20261020200238.1815766-7-marcus.granado@citrix.com>
Date: Wed, 16 Dec 2026 14:59:18 +0100
X-BM-Disclaimer: Yes
Content-Type: multipart/alternative; boundary="-=Part.90.c4f068351706fc0d.1a27f269c42.f7fe52d9e9b44ff4=-"
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1797429566530
X-purgate-ID: tlsNG-d62444/1797429570-4E7445FD-883C7EBA/0/0
X-purgate-type: clean
X-purgate-size: 924
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

---=Part.90.c4f068351706fc0d.1a27f269c42.f7fe52d9e9b44ff4=-
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi Marcus,

On Tue, 20 Oct 2026 21:02:34 +0100, Marcus Granado <marcus=2Egranado@citri=
x=2Ecom> wrote:
> Nothing sets ctx->save=2Ecompression to XC_SR_COMPRESS_LZ4, so the LZ4
> path in write_batch() is unreachable and a caller of xc_domain_save()
> has no way to ask for compressed PAGE_DATA records=2E
>=20
> Add XCFLAGS_COMPRESS_LZ4 and select LZ4 when it is set=2E  A caller whic=
h
> does not set it sees no change; one which does needs a receiver able to
> decompress LZ4=2E
>=20
> [=2E=2E=2E]

Acked-by: Anthony PERARD <anthony=2Eperard@vates=2Etech>

Thanks,


-- 
Anthony Perard | Vates XCP-ng Developer

XCP-ng & Xen Orchestra - Vate=
s solutions

web: https://vates=2Etech
---=Part.90.c4f068351706fc0d.1a27f269c42.f7fe52d9e9b44ff4=---

