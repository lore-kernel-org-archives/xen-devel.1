Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F548606A685
	for <xen-devel@archiver.kernel.org>; Wed,  2 Dec 2026 09:15:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=s3YMTCFF
Received: from list by lists.xenproject.org with outflank-mailman.1509693.1702298 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYgR0-00038n-19; Wed, 02 Dec 2026 09:15:30 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1509693.1702298; Wed, 02 Dec 2026 09:15:29 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYgQz-00038g-SG; Wed, 02 Dec 2026 09:15:29 +0000
Received: by outflank-mailman (input) for mailman id 1509693;
 Wed, 02 Dec 2026 09:15:28 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2360981ef000637a@swg.vates.tech>)
 id 1xYgQy-00038a-PW
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 09:15:28 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYgQx-007x1a-Uk
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 10:15:27 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2360981ef000637a@swg.vates.tech>)
 id 6b0fe1a4-2eae-0a2a0a5409dd-0a2a450ac486-36
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 10:15:27 +0100
Received: from [185.255.28.34] (helo=prod-mta-13-01.swg-srv.net)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2360981ef000637a@swg.vates.tech>)
 id 6b0fe1af-f2d2-0a2a450a0019-b9ff1c22b61b-3
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 10:15:27 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-01.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a2360981ef000637a.008 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Wed, 02 Dec 2026 09:15:22 +0000
Received: from [192.168.1.37] (lfbn-lyo-1-344-32.w2-7.abo.wanadoo.fr
 [2.7.177.32]) (Authenticated sender: baptiste.le-duc)
 by mail2.vates.fr (Postfix) with ESMTPSA id 74E8B834AF;
 Wed,  2 Dec 2026 10:15:21 +0100 (CET)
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
 q=dns/txt; s=selector1; bh=OEcyZx6bGMvhmfoIoO3ihA9JV06GOWnKNQyMWMkXOoM=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:content-transfer-encoding:in-reply-to:references:feedback-id;
 b=s3YMTCFF1TFmTcFVTPdF93F2FBoz4d7lCG+IzSBQJLbgaGYr+x4/gP2oQf/7gIxzjhvjS2j21
 4PRl3C9mmXxyuWaBt5KxUehYT96CQr3tdG7SsBxxqXz1gP1twRGXCojektHyP3U8Vzxv9BaRmOz
 AtKZAOHtAHhVPx6JKEpNnBp+zMQzhkGnrU0P5czGHNyX/DW6ebdD92EIOXFyKhEd5Vlpcj1tSLl
 8RLtA2intTqoLplfLLVVv9Skdn06YUiHGW6SdXPItlTr2irScxHW2OEtmtJnTFAQkT5ALyMT0iA
 HkIh8/5dYw5p/eMC+3i+AEdQj36jAZAp+3Zo4R8o8IeA==
X-Zone-Loop: f8e2e71b91f22c23c670f4a7b916c30e179572d95c27
x-campaign-type: default
x-transaction-id: 333c15a2-0c2b-4ed0-a28b-d610f8eac3c6
x-swg-uid: 01-73ad7cc1-51bc-4216-b777-93ace2d3683d
X-Mailer: Sweego
Message-ID:
 <1796202922.8631fc262581453bbf619ec5b2062170.1a2360981ef000637a@vates.tech>
x-swg-bid: 1796202922.8631fc262581453bbf619ec5b2062170.1a2360981ef000637a
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 2/3] xen/riscv: use the SBI SRST extension to reboot
 in machine_restart()
From: Baptiste Le Duc <baptiste.le-duc@vates.tech>
To: Anandu Padinhare <Anandu.Padinhare@electrifex.com>
Cc: xen-devel@lists.xenproject.org, 
 Alistair Francis <alistair.francis@wdc.com>, 
 Baptiste Le Duc <baptiste.le-duc@vates.tech>, 
 Connor Davis <connojdavis@gmail.com>, 
 Oleksii Kurochko <oleksii.kurochko@gmail.com>, andrew.cooper3@citrix.com, 
 Anthony PERARD <anthony.perard@vates.tech>, 
 Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jbeulich@suse.com>, 
 Julien Grall <julien@xen.org>, roger@xenproject.org, 
 Stefano Stabellini <sstabellini@kernel.org>, 
 Doug Goldstein <cardoe@cardoe.com>
In-Reply-To: <MA0PR01MB9217B56A36DEF5C22193B7FBFD4C2@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
References: <MA0PR01MB9217D3268CB5A83F0AB3D6CCFD4C2@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
 <MA0PR01MB9217B56A36DEF5C22193B7FBFD4C2@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
Date: Wed, 02 Dec 2026 10:15:14 +0100
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796202916; l=1858;
 i=baptiste.le-duc@vates.tech; s=20260810; h=from:subject:message-id;
 bh=eEqp5mYocqXUyMXauCJdLi8aHm8sjvSrXLI7jZEjQPo=;
 b=8RRzzE0O51a3HXyqc8xuqEIFRyeM7WOJfjHHI2+OGYO76zLCshj2/COXAsFV75k4o/bLBwcRJ
 rpnQNVlIKhiC4fgJfrxLZ9rUxpTa9TVhZFg6LsHGAuJQegoqqLlVhRJ
X-Developer-Key: i=baptiste.le-duc@vates.tech; a=ed25519;
 pk=N+BbdvMXRzrCuX/ieh4RWodiAKcLNvI+KjflcZ0oXCo=
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1796202921709
X-purgate-ID: tlsNG-4011c0/1796202927-528DDCFC-B44C7900/0/0
X-purgate-type: clean
X-purgate-size: 1858
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> machine_restart() just calls machine_halt(), which uses the legacy SBI
> v0.1 SHUTDOWN call, so every reboot request, including the one after a
> panic ("Reboot in five seconds..."), powers the system off instead of
> rebooting it. Commit 6471badeeec9 ("RISCV/shutdown: Implement
> machine_{halt,restart}()") left SRST support for later.
> 
> Probe for the SBI System Reset (SRST) extension in sbi_init() and add
> sbi_system_reset(). Use it in machine_restart() to request a cold
> reboot. If SRST isn't available or the call returns, fall back to
> machine_halt() as before. A failed reset request is logged.
> 
> Now that udelay() exists, also honour delay_millisecs before resetting
> or falling back.
> 
> As Arm and x86 do, call console_start_sync() first, so that pending
> console output is flushed before the reset. panic() already does this,
> but other callers, such as the 'R' debug key, don't.
Very clear like that, thanks.
> [ ... 32 lines skipped ... ]
>  
> +/* SBI function IDs for SRST extension */
> +#define SBI_EXT_SRST_RESET              0x0
> +
> +/* SBI SRST reset types and reasons */
Nit: Could we separate types from reasons as the list may evolve?
> [ ... 31 lines skipped ... ]
> +void sbi_system_reset(unsigned int type, unsigned int reason)
> +{
> +    struct sbiret ret;
> +
> +    if ( !sbi_has_srst )
> +        return;
> +
> +    ret = sbi_ecall(SBI_EXT_SRST, SBI_EXT_SRST_RESET, type, reason,
> +                    0, 0, 0, 0);
> +
> +    printk(XENLOG_ERR "%s: type=%u reason=%u failed (error %ld)\n",
> +           __func__, type, reason, ret.error);
__func__ in a plain printk is not needed, the message already says what
failed.
> +}

With that fixed, lgtm!

Reviewed-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>

-- 
Baptiste Le Duc <baptiste.le-duc@vates.tech>

