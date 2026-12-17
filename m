Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 397BD606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 13:32:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=S/OY4mTz
Received: from list by lists.xenproject.org with outflank-mailman.1537267.1716922 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeBaL-0005tX-1m; Thu, 17 Dec 2026 13:31:53 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1537267.1716922; Thu, 17 Dec 2026 13:31:53 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeBaK-0005tQ-TY; Thu, 17 Dec 2026 13:31:52 +0000
Received: by outflank-mailman (input) for mailman id 1537267;
 Thu, 17 Dec 2026 13:31:52 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a28433b17e000b29b@swg.vates.tech>)
 id 1xeBaK-0005tK-3F
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 13:31:52 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeBaJ-008Yhu-7S
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 14:31:51 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a28433b17e000b29b@swg.vates.tech>)
 id 6b23e43d-bab6-0a2a0a5309dd-0a2a4508ccf0-46
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 14:31:51 +0100
Received: from [185.255.28.35] (helo=prod-mta-13-02.swg-srv.net)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a28433b17e000b29b@swg.vates.tech>)
 id 6b23e446-f659-0a2a45080019-b9ff1c238075-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 14:31:51 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-02.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a28433b17e000b29b.006 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Thu, 17 Dec 2026 13:31:50 +0000
Received: from [100.68.94.6] (areims-651-1-80-194.w90-18.abo.wanadoo.fr
 [90.18.187.194]) (Authenticated sender: baptiste.le-duc)
 by mail2.vates.fr (Postfix) with ESMTPSA id 3BD5B9201DA;
 Thu, 17 Dec 2026 13:31:49 +0000 (UTC)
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
 q=dns/txt; s=selector1; bh=w90bVpJqQFE1m7J2e2Zx34ZIq8j2CQF2dJWbs4OvZ0M=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:content-transfer-encoding:in-reply-to:references:feedback-id;
 b=S/OY4mTzP6Ytf8gEwd2yUeiNIJbCsvzN5uBR4LcQ0e2kkZtc/BwiQ7L66bDMLTaZjBM0tC9VT
 nBak7GyVSHYNEOgErEOhFwbxUi8dO6V1NilZu3Y1Sqtt5uPAqe7dT+Q32Bplf+ffLWPfK5oWxiZ
 rDGQ+WfSSDMzh/wlp1Y+BYCRjTb7dTFvwA4HNtDMsqH9+Of8XA9fE7vqdCYJ2UNUXq3f8py+Jfv
 LDMOM8Sv4lWZXtks8av+EtE0kyqxxSbiJo+MOO0BGz+XF1nhDrJ/xdqw/+2R/5KObojn7Wga4si
 KRXdc3Q0T57ErxoJmDVxdzAfRsXFu8u8xzXSpSF3PXQQ==
X-Zone-Loop: c908f7d65a258d4b2e5cd537bbaba16f86451cb00f45
x-campaign-type: default
x-transaction-id: b4bed6fa-7289-42be-b0fc-65e1a6599c73
x-swg-uid: 01-0d0ebfbe-fd5d-4304-a7ff-7676df77e4c2
X-Mailer: Sweego
Message-ID:
 <1797514310.8631fc262581453bbf619ec5b2062170.1a28433b17e000b29b@vates.tech>
x-swg-bid: 1797514310.8631fc262581453bbf619ec5b2062170.1a28433b17e000b29b
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v4 30/42] xen/riscv: implement APLIC-IMSIC-hart sync
 barrier for vCPU migration
From: Baptiste Le Duc <baptiste.le-duc@vates.tech>
To: Oleksii Kurochko <oleksii.kurochko@gmail.com>
Cc: Baptiste Le Duc <baptiste.le-duc@vates.tech>, 
 xen-devel@lists.xenproject.org, 
 Romain Caritey <Romain.Caritey@microchip.com>, 
 Alistair Francis <alistair.francis@wdc.com>, 
 Connor Davis <connojdavis@gmail.com>, 
 Andrew Cooper <andrew.cooper3@citrix.com>, 
 Anthony PERARD <anthony.perard@vates.tech>, 
 Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jbeulich@suse.com>, 
 Julien Grall <julien@xen.org>, 
 =?utf-8?q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>, 
 Stefano Stabellini <sstabellini@kernel.org>
In-Reply-To: <d1e54318-ab14-4ed3-be01-d918cea7a4da@gmail.com>
References: <cover.1794562488.git.oleksii.kurochko@gmail.com>
 <2a550952791c51f2f895e954da6f280a42d13cbe.1794562488.git.oleksii.kurochko@gmail.com>
 <1797504425.8631fc262581453bbf619ec5b2062170.1a2839cdda1000b29b@vates.tech>
 <d1e54318-ab14-4ed3-be01-d918cea7a4da@gmail.com>
Date: Thu, 17 Dec 2026 14:31:43 +0100
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797514303; l=1628;
 i=baptiste.le-duc@vates.tech; s=20260810; h=from:subject:message-id;
 bh=MDBdoZEtvvFCH5qYbyaQKCtdNlqiaqfE1A2BJstWr4A=;
 b=Bdn4AKhEJBcnbga+7/gSE63ayNMzE++bIpwWMrGMMyu33qvqLWNN+8RlOww+E163KMGwEz2Vk
 +fitmOStvp5Aa+gGpz935MnpUMUxzGi6BoyKCd7E9ewKNNqzeaxabwg
X-Developer-Key: i=baptiste.le-duc@vates.tech; a=ed25519;
 pk=N+BbdvMXRzrCuX/ieh4RWodiAKcLNvI+KjflcZ0oXCo=
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1797514309464
X-purgate-ID: tlsNG-c1860d/1797514311-D735D87B-389B50C4/0/0
X-purgate-type: clean
X-purgate-size: 1628
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-17 13:27:33+01:00, Oleksii Kurochko wrote:
> On 12/17/26 11:46 AM, Baptiste Le Duc wrote:
> 
> >> [ ... 88 lines skipped ... ]
> > 
> > I'm not sure this BUILD_BUG_ON() check belongs in this function. Why
> > didn't we put it directly in imsic_parse_node()?
> 
> I'd rather keep it here. It doesn't check what imsic_parse_node()
> parses, but what this function assumes. imsic_parse_node() already
> limits nr_ids to IMSIC_MAX_ID, which is an IMSIC limit, the assumption
> that any such identity fits into the EIID field of genmsi is made only
> here in aplic_genmsi_barrier().
Ok I see, thanks.
> [ ... 50 lines skipped ... ]
> 
>      static unsigned long imsic_eix_isel(unsigned long base, unsigned 
> long id)
>      {
>          return base + (id / BITS_PER_LONG) * (BITS_PER_LONG / 
> IMSIC_EIPx_BITS);
>      }
> 
> with base being IMSIC_EIP0 or IMSIC_EIE0, as the other accessors take
> the register number rather than a bool.
> 
> The suggested commit message will look like:
> 
> xen/riscv: introduce imsic_eix_isel()
> 
> imsic_local_eix_update() open-codes the computation of the *iselect
> value of the eipX or eieX register holding the bit of an interrupt
> identity. The same computation is about to be needed in more places, so
> factor it out into imsic_eix_isel().
> 
> No functional change.
> 
> Suggested-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>
> Signed-off-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>
> 
> 
> What do you think?
Why don't you keep it inline? Instead of that LGTM! Thx.

-- 
Baptiste Le Duc <baptiste.le-duc@vates.tech>

