Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D425E606A31D
	for <xen-devel@archiver.kernel.org>; Tue,  8 Dec 2026 14:25:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=ZuLhPqUY
Received: from list by lists.xenproject.org with outflank-mailman.1518473.1707214 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaw7m-0008Rv-Uw; Tue, 08 Dec 2026 14:24:58 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1518473.1707214; Tue, 08 Dec 2026 14:24:58 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaw7m-0008Ro-RY; Tue, 08 Dec 2026 14:24:58 +0000
Received: by outflank-mailman (input) for mailman id 1518473;
 Tue, 08 Dec 2026 14:24:57 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92) id 1xaw7l-0008Rg-Nn
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 14:24:57 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xaw7k-00BYaa-QV
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 15:24:56 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2560b0d13000ad91@swg.vates.tech>)
 id 6b18132d-2eae-0a2a0a5409dd-0a2a4503ac92-42
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 15:24:56 +0100
Received: from [185.255.28.18] (helo=prod-mta-13.swg-srv.net)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2560b0d13000ad91@swg.vates.tech>)
 id 6b181338-fae8-0a2a45030019-b9ff1c12957f-3
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 15:24:56 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a2560b0d13000ad91.007 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Tue, 08 Dec 2026 14:24:54 +0000
Received: from [100.68.94.6] (areims-651-1-80-194.w90-18.abo.wanadoo.fr
 [90.18.187.194]) (Authenticated sender: baptiste.le-duc)
 by mail2.vates.fr (Postfix) with ESMTPSA id B493E81EB4;
 Tue,  8 Dec 2026 15:24:53 +0100 (CET)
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
 q=dns/txt; s=selector1; bh=4nMrUQKKAoX57N9OdzmwFPBAlRiozEa917kmic9WLsE=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:content-transfer-encoding:in-reply-to:references:feedback-id;
 b=ZuLhPqUYIfdRfGbVtnnDDNPi34R4+aq2+u8fLM5V/Z64wNiCP47YcxMHigyhYsspZfThDKadu
 2wY2MX1i6ax1nhEwX/dZEal/NOLAQl1eKdlk92FI5Be3BsIYFMrjAxWBVwOlklv0TVMaoLcBVP6
 C+mr2Z/lNK/W3qcu8qj1QxTtw/niroy3HV8nflQItlTXD4vtrx6pARLQab0tB+Jd6YEWddDUObz
 PjSbIaf/ih4M5dBuCw+lhRuuXhoeCEWRXyBgnB7y3PIQoXzbjS6SWAdosL+av1lkr70yEOXtZnE
 E1y9KPzONVQJP4Y/ImxUkfPhEr9iRVGJ7LhlYTfiLXtA==
X-Zone-Loop: d97d65f5a2db67dc390d09f4f2d30452bd9343a1f5e3
x-campaign-type: default
x-transaction-id: 864997e4-770f-4774-99fc-6f5672b4d2b9
x-swg-uid: 01-a212e50c-e73f-4145-9138-ca25815ceb00
X-Mailer: Sweego
Message-ID:
 <1796739894.8631fc262581453bbf619ec5b2062170.1a2560b0d13000ad91@vates.tech>
x-swg-bid: 1796739894.8631fc262581453bbf619ec5b2062170.1a2560b0d13000ad91
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] xen/riscv: look up exception table entries by faulting
 address
From: Baptiste Le Duc <baptiste.le-duc@vates.tech>
To: Jan Beulich <jbeulich@suse.com>
Cc: Oleksii Kurochko <oleksii.kurochko@gmail.com>, 
 Baptiste Le Duc <baptiste.le-duc@vates.tech>, 
 xen-devel@lists.xenproject.org, Bruno Verachten <gounthar@gmail.com>, 
 Alistair Francis <alistair.francis@wdc.com>, 
 Connor Davis <connojdavis@gmail.com>, 
 Andrew Cooper <andrew.cooper3@citrix.com>, 
 Anthony PERARD <anthony.perard@vates.tech>, 
 Michal Orzel <michal.orzel@amd.com>, Julien Grall <julien@xen.org>, 
 =?utf-8?q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>, 
 Stefano Stabellini <sstabellini@kernel.org>
In-Reply-To: <5f342177-0059-487f-aadb-cfc197b3aa62@suse.com>
References: <20261203165520.163545-1-oleksii.kurochko@gmail.com>
 <1796381323.8631fc262581453bbf619ec5b2062170.1a240abaf230003875@vates.tech>
 <66ec9720-8959-44ec-98b7-4f1d644ff560@gmail.com>
 <5f342177-0059-487f-aadb-cfc197b3aa62@suse.com>
Date: Tue, 08 Dec 2026 15:24:48 +0100
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796739888; l=2279;
 i=baptiste.le-duc@vates.tech; s=20260810; h=from:subject:message-id;
 bh=QJ9L0Do6goPRhKHHmZAYSapJ0fyZAUEQQ6paHW4w+uA=;
 b=CfVxm1gxc2RAePPHGhS9SmuQvBzqU+oqp0FLNdLr6Hd02GVyR1mJkNF62NB1T4IbmPfHCy1B+
 tBoUF+bgd5lDQV6l8mPcRfZLO2MMdWqhi00pG1GfZ0nkK515CubKuUm
X-Developer-Key: i=baptiste.le-duc@vates.tech; a=ed25519;
 pk=N+BbdvMXRzrCuX/ieh4RWodiAKcLNvI+KjflcZ0oXCo=
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1796739893957
X-purgate-ID: tlsNG-33051d/1796739896-6FEC24E9-1271D029/10/73395122804
X-purgate-type: spam
X-purgate-size: 2279
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-08 11:31 +0100, Jan Beulich wrote:
> On 08.12.2026 09:28, Oleksii Kurochko wrote:
> > On 12/4/26 11:48 AM, Baptiste Le Duc wrote:
> >>> fixup_exception() searched the exception table with a key built on its
> >>> own stack: key.insn = pc - &key.insn, the distance from the key.insn
> >>> field to pc. key.insn is an int32_t, so this only works while the stack
> >>> is within 2 GiB of Xen's text. Today that holds, as Xen runs on
> >>> cpu0_boot_stack, which is part of the Xen image, and the existing users
> >>> (csr_read_safe() and the A/D update probe) run at boot.
> >>>
> >>> It stops holding once Xen runs on vCPU stacks: these are allocated with
> >>> vzalloc() in arch_vcpu_create() and sit in the VMAP area, far more than
> >>> 2 GiB away from Xen's text. The distance is then truncated, the address
> >>> the key decodes to lands next to the stack rather than in Xen's text,
> >>> and bsearch() misses the entry, so a fault that is meant to be recovered
> >>> from reaches the BUG_ON() or do_unexpected_trap() in do_trap() and stops
> >>> Xen.
> >>>
> >>> Pass the faulting address itself as the key, with a comparator that
> >>> takes it as such. The entries keep their relative encoding.
> >>>
> >>> Fixes: a651dabf873d ("xen/riscv: add exception table support")
> >>> Assisted-by: Claude:claude-opus-5-5
> >>> Signed-off-by: Bruno Verachten <gounthar@gmail.com>
> >>> Signed-off-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>
> >> I think you are more like a Co-developer of this patches rather than a
> >> submitter based on our internal review. A Co-developer trailer + your
> >> Signed-off-by would fit better imo.
> > 
> > I will add:
> >   Co-authored-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>
> > 
> > after Bruno's Signed-off-by then.
> 
> I don't understand this: What else does your Signed-off-by: indicate? We
> have the situation of patches going through multiple hands elsewhere, and
> those patches only accumulate S-o-b.
> 
> Jan
> 
Hi Jan,

Oleksii mostly wrote the code with Bruno so I suggested to add a
Co-developed-by to credit his share of the code. It is more like a
simple re-take of the code written by Bruno.

Baptiste

-- 
Baptiste Le Duc <baptiste.le-duc@vates.tech>

