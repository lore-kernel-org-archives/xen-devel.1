Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50D1D606A31F
	for <xen-devel@archiver.kernel.org>; Wed, 30 Dec 2026 10:36:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=ixoXNVSC
Received: from list by lists.xenproject.org with outflank-mailman.1552544.1724051 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xir2h-0002I5-Oq; Wed, 30 Dec 2026 10:36:27 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1552544.1724051; Wed, 30 Dec 2026 10:36:27 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xir2h-0002Hy-MC; Wed, 30 Dec 2026 10:36:27 +0000
Received: by outflank-mailman (input) for mailman id 1552544;
 Wed, 30 Dec 2026 10:36:26 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2c685b8de0004b69@swg.vates.tech>)
 id 1xir2f-0002Hs-QL
 for xen-devel@lists.xenproject.org; Wed, 30 Dec 2026 10:36:26 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xir2f-002twG-7F
 for xen-devel@lists.xenproject.org; Wed, 30 Dec 2026 11:36:25 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2c685b8de0004b69@swg.vates.tech>)
 id 6b34de98-2eae-0a2a0a5409dd-0a2a4509877c-20
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 11:36:24 +0100
Received: from [185.255.28.18] (helo=prod-mta-13.swg-srv.net)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2c685b8de0004b69@swg.vates.tech>)
 id 6b34dea8-be1a-0a2a45090019-b9ff1c12b4db-3
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 11:36:24 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a2c685b8de0004b69.007 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Wed, 30 Dec 2026 10:36:22 +0000
Received: from [192.168.1.37] (lfbn-lyo-1-344-32.w2-7.abo.wanadoo.fr
 [2.7.177.32]) (Authenticated sender: baptiste.le-duc)
 by mail2.vates.fr (Postfix) with ESMTPSA id 42A4C92003E;
 Wed, 30 Dec 2026 10:36:21 +0000 (UTC)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=vates.tech header.i="@vates.tech" header.h="From:Subject:Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:In-Reply-To:References:Feedback-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vates.tech;
 q=dns/txt; s=selector1; bh=hxzwiD8HlGzP4yo5N1sWRPs1YCljPvBKSOCHuwVa3dg=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:content-transfer-encoding:in-reply-to:references:feedback-id;
 b=ixoXNVSChWMOOE7Tbjv6wdIJldweVxDUCqW5lb/ccY/UH6xO6vXDbkT8L9XRJqi+DJg5rMxBf
 fs+1prS9a2XXA4o0kV6n7rEN7fTODmHDFADoAVzd+9RjzBgrwvenbQTsStTGiNJnv2iQSUJT1QX
 1FE+tq919Dk+RMCtozCO4dwry81kbDEUQsaFfm+0gfaUBRtw5Tq86iKsFtg5BoeqBFTDthcSWOW
 HAEfbHgcEeEXAMFdv/NS4xnsvWp/LTtoSgVDmgPdTnwiV1YgORZUcru2sa6a9ObDCuj4Ndt7Uyl
 RgM82JdSAnF7Ix93zapCMLuTeuWns7uwxUxmOYupN9og==
X-Zone-Loop: a5ad63eae13194973adfe9ccb02f457058b9ef224aac
x-campaign-type: default
x-transaction-id: e5c4d270-201f-4f95-bbd2-6650868369f4
x-swg-uid: 01-74e6e6a6-8fe0-46c1-bb6f-345530c0694c
X-Mailer: Sweego
Message-ID:
 <1798626982.8631fc262581453bbf619ec5b2062170.1a2c685b8de0004b69@vates.tech>
x-swg-bid: 1798626982.8631fc262581453bbf619ec5b2062170.1a2c685b8de0004b69
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 2/2] xen/riscv: check that IMSIC identity counts are
 64 * n - 1
From: Baptiste Le Duc <baptiste.le-duc@vates.tech>
To: Oleksii Kurochko <oleksii.kurochko@gmail.com>
Cc: xen-devel@lists.xenproject.org, 
 Alistair Francis <alistair.francis@wdc.com>, 
 Baptiste Le Duc <baptiste.le-duc@vates.tech>, 
 Connor Davis <connojdavis@gmail.com>, 
 Andrew Cooper <andrew.cooper3@citrix.com>, 
 Anthony PERARD <anthony.perard@vates.tech>, 
 Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jan@xenproject.org>, 
 Julien Grall <julien@xen.org>, 
 =?utf-8?q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>, 
 Stefano Stabellini <sstabellini@kernel.org>
In-Reply-To: <8e69877e4a5c61704add7db324e55fa49c2ee863.1798539673.git.oleksii.kurochko@gmail.com>
References: <cover.1798539673.git.oleksii.kurochko@gmail.com>
 <8e69877e4a5c61704add7db324e55fa49c2ee863.1798539673.git.oleksii.kurochko@gmail.com>
Date: Wed, 30 Dec 2026 11:36:06 +0100
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798626975; l=900;
 i=baptiste.le-duc@vates.tech; s=20260810; h=from:subject:message-id;
 bh=mRnIPg7xIuDvUBMfI3saVH+iFbLrvQ9JlkWI52hN38o=;
 b=Mh2V6UXX8MGzwpN0iTvT59YnbhxCiHkfQoe3lyO3F60yiyRv0+9DEaqxMvgNqNSoDxkOpOh1g
 QlyB8gii7zdDDh7oNoCK1f92GaWvigP2XOLhWo+Gvj6IpAVNZePoIJd
X-Developer-Key: i=baptiste.le-duc@vates.tech; a=ed25519;
 pk=N+BbdvMXRzrCuX/ieh4RWodiAKcLNvI+KjflcZ0oXCo=
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1798626981484
X-purgate-ID: tlsNG-bad1c0/1798626984-BF6D2034-E9BD99BE/0/0
X-purgate-type: clean
X-purgate-size: 900
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> According to the AIA spec, the number of identities an interrupt file
> implements is one less than a multiple of 64. Only the range of
> riscv,num-ids and riscv,num-guest-ids is checked though, so a host IMSIC
> node with e.g. 100 there is accepted, although no such file can exist.
> 
> The number is also reported to guests, in riscv,num-ids of their IMSIC
> node. A guest which does check it refuses to use its IMSIC then, while Xen
> reports nothing. Reject such a host node at boot instead.
> 
> GUEST_IMSIC_MAX_MSIS, which the number reported to guests is limited to,
> is of the required form already.

Do we actually need GUEST_IMSIC_MAX_MSIS? Now that the number of
identities is validated, couldn't it be reported to the guest as is? The
comment only says that the value is inspired by QEMU, so is there other
reason?

-- 
Baptiste Le Duc <baptiste.le-duc@vates.tech>

