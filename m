Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C1BC606A335
	for <xen-devel@archiver.kernel.org>; Thu,  3 Dec 2026 10:25:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=ZAYVXqGa
Received: from list by lists.xenproject.org with outflank-mailman.1512018.1704329 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZ403-0001Ot-BG; Thu, 03 Dec 2026 10:25:15 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1512018.1704329; Thu, 03 Dec 2026 10:25:15 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZ403-0001Om-8U; Thu, 03 Dec 2026 10:25:15 +0000
Received: by outflank-mailman (input) for mailman id 1512018;
 Thu, 03 Dec 2026 10:25:14 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92) id 1xZ402-0001Og-C0
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 10:25:14 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZ401-001PpV-B6
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 11:25:13 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a23b6fcbd70005c1a@swg.vates.tech>)
 id 6b114381-e002-0a2a0a5209dd-0a2a4507e2f2-36
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 11:25:13 +0100
Received: from [185.255.28.18] (helo=prod-mta-13.swg-srv.net)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a23b6fcbd70005c1a@swg.vates.tech>)
 id 6b114389-b4ea-0a2a45070019-b9ff1c12a8cb-3
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 11:25:13 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a23b6fcbd70005c1a.007 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Thu, 03 Dec 2026 10:25:12 +0000
Received: from [192.168.1.72] (areims-651-1-80-194.w90-18.abo.wanadoo.fr
 [90.18.187.194]) (Authenticated sender: baptiste.le-duc)
 by mail2.vates.fr (Postfix) with ESMTPSA id 5AA788345A;
 Thu,  3 Dec 2026 11:25:11 +0100 (CET)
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
 q=dns/txt; s=selector1; bh=U6eSVyIJ2pa6BgOd7RT54rLkpLW+7Z6p4NUtDjaOBn8=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:content-transfer-encoding:in-reply-to:references:feedback-id;
 b=ZAYVXqGatzCdEhQSbsXWvgUAHdS42jzjwZP37/MAvgkY2zdCAZVPEl0XkpT/l0yyhN7+c42Ts
 JYcSmNVMOn/G3D539mp78yMn8byp56ENGn2ce7+EUSVca24e0er2tllxIGcdx0mngD6nAgNZum2
 t18nQ6zEbcz3Oyvd7d3lY+qhnZlSC7AIAcl/jdzIfJzLQv2zPR3rjB4v7LhQ7YgONPSShuZNNLK
 Xn5jpywV3Fq1xcH5tb270V1PS7VzFShm6F6cLOrTjLceUuO0DAilVasNeif0u3mG701WkgAJMQN
 x7qyhNtkfc7nv1rxzBnM34dZh1Bh3CyoTps++kOd3Heg==
X-Zone-Loop: 3b944281130d87adb80de24426b32225581fac25f1e4
x-campaign-type: default
x-transaction-id: ece1d315-891d-4766-b919-28814ab04030
x-swg-uid: 01-dd0dd150-7ec1-4e87-8802-259cb6e22144
X-Mailer: Sweego
Message-ID:
 <1796293512.8631fc262581453bbf619ec5b2062170.1a23b6fcbd70005c1a@vates.tech>
x-swg-bid: 1796293512.8631fc262581453bbf619ec5b2062170.1a23b6fcbd70005c1a
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] xen/riscv: print the actual FID for unsupported vSBI
 extensions
From: Baptiste Le Duc <baptiste.le-duc@vates.tech>
To: Oleksii Kurochko <oleksii.kurochko@gmail.com>
Cc: xen-devel@lists.xenproject.org, Bruno Verachten <gounthar@gmail.com>, 
 Alistair Francis <alistair.francis@wdc.com>, 
 Baptiste Le Duc <baptiste.le-duc@vates.tech>, 
 Connor Davis <connojdavis@gmail.com>, 
 Andrew Cooper <andrew.cooper3@citrix.com>, 
 Anthony PERARD <anthony.perard@vates.tech>, 
 Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jbeulich@suse.com>, 
 Julien Grall <julien@xen.org>, 
 =?utf-8?q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>, 
 Stefano Stabellini <sstabellini@kernel.org>
In-Reply-To: <20261203090400.38509-1-oleksii.kurochko@gmail.com>
References: <20261203090400.38509-1-oleksii.kurochko@gmail.com>
Date: Thu, 03 Dec 2026 11:25:05 +0100
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796293506; l=1646;
 i=baptiste.le-duc@vates.tech; s=20260810; h=from:subject:message-id;
 bh=kSfTeULFPLDie5KVptZPOzh6iyc8Limt4yWtIaTB2CI=;
 b=cPr63J2TGp0UjEehPdJG0MEyoAKeU90Z4B/xIfRS+l9mVja5h1EN1D1/YrLlGvmJRN+tzE81n
 BJp36AB3COwA/KO4b3xUwFip+Cr8Ogq1IEImawO/1t0F2TVeOs0L4XB
X-Developer-Key: i=baptiste.le-duc@vates.tech; a=ed25519;
 pk=N+BbdvMXRzrCuX/ieh4RWodiAKcLNvI+KjflcZ0oXCo=
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1796293511581
X-purgate-ID: tlsNG-ef75cf/1796293513-350CDAE4-2CF49664/10/73395122804
X-purgate-type: spam
X-purgate-size: 1646
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> vsbi_handle_ecall() reports an unsupported extension with
> "FID #%lu" and regs->a1, but the SBI calling convention puts the
> function ID in a6, already read into fid a few lines up; a1 is the
> second argument.  Print fid instead.
> 
> The decimal format is kept as the SBI spec refers to function IDs
> in decimal (e.g. "FID #3"), which makes the log easy to match
> against the spec.
> 
> Tested on QEMU with a guest module calling EID 0x0a000000, FID 5,
> a1=0x1234: the log read "FID #4660" before and reads "FID #5" now.
> 
> Fixes: e717a5a4 ("xen/riscv: introduce vSBI extension framework")
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Bruno Verachten <gounthar@gmail.com>
> Signed-off-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>
>
Nit (style): the commit message doesn't use the full 80-column width
allowed. I know it is a very small nit, but it can hurt readability.
Here is a version that uses the full width, feel free to skip it:

```
vsbi_handle_ecall() reports an unsupported extension with "FID #%lu" and
regs->a1, but the SBI calling convention puts the function ID in a6,
already read into fid a few lines up; a1 is the second argument. Print
fid instead.

The decimal format is kept as the SBI spec refers to function IDs in
decimal (e.g. "FID #3"), which makes the log easy to match against the
spec.

Tested on QEMU with a guest module calling EID 0x0a000000, FID 5,
a1=0x1234: the log read "FID #4660" before and reads "FID #5" now.
```
Anyway lgtm, thanks!
Reviewed-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>

-- 
Baptiste Le Duc <baptiste.le-duc@vates.tech>

