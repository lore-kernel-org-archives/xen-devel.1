Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8154606A32A
	for <xen-devel@archiver.kernel.org>; Tue,  1 Dec 2026 10:15:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=RY7tLWfZ
Received: from list by lists.xenproject.org with outflank-mailman.1508451.1701364 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYKt7-0002GY-PE; Tue, 01 Dec 2026 10:15:05 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1508451.1701364; Tue, 01 Dec 2026 10:15:05 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYKt7-0002GR-KM; Tue, 01 Dec 2026 10:15:05 +0000
Received: by outflank-mailman (input) for mailman id 1508451;
 Tue, 01 Dec 2026 10:15:04 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a23119c5110004629@swg.vates.tech>)
 id 1xYKt6-0002GL-Qc
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 10:15:04 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYKt5-007M5H-Nt
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 11:15:03 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a23119c5110004629@swg.vates.tech>)
 id 6b0e9e1b-2eae-0a2a0a5409dd-0a2a450cecea-42
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 11:15:03 +0100
Received: from [185.255.28.35] (helo=prod-mta-13-02.swg-srv.net)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a23119c5110004629@swg.vates.tech>)
 id 6b0e9e27-f479-0a2a450c0019-b9ff1c23a15b-3
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 11:15:03 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-02.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a23119c5110004629.007 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Tue, 01 Dec 2026 10:15:02 +0000
Received: from [100.68.94.6] (lfbn-gre-1-56-253.w92-157.abo.wanadoo.fr
 [92.157.33.253]) (Authenticated sender: baptiste.le-duc)
 by mail2.vates.fr (Postfix) with ESMTPSA id 5505D81A6A;
 Tue,  1 Dec 2026 11:15:01 +0100 (CET)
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
 q=dns/txt; s=selector1; bh=B2g0eU/Ei1wLu7abeRCOOZfJw7IP+XhzAN5dheHvHXo=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:content-transfer-encoding:in-reply-to:references:feedback-id;
 b=RY7tLWfZ6SNWgH1PfKaBNiJXJUV0re5kLLZCvEV3zQ+g/d4OEW9fiUif0vsg0S6puTnEJB2Cq
 RkHHjpBaf0EB58b1mQFXlxSf9hX8ZJVGHkDw5z16ejdG7D7ySDkbqO5jUtPNphVFsET49pP7eZ8
 6PWEziYICQx9wlkPusJaaSP/Cv0WmeDPGktCp8J7WZDXGSD04JZMUNCHWl+fggjt8ML5kypJ5q4
 Uy8S/M+rVKyBVTUBo0+eZnu2QOBp/LfGrSNT+inafI/AIT5aTMwWtgHm92Ga27XDal1ReRqWdnY
 NutMxkx97nNmdl+85T+0ij9LPZ4a14nSl0QDDJrC2xXg==
X-Zone-Loop: e12ae0b465dc8301ab362694f4640736666a452b7fa8
x-campaign-type: default
x-transaction-id: 23bb13ff-3fde-414a-a9e9-6519f5b42483
x-swg-uid: 01-31fbf434-33d3-4bf9-9ba3-6457fe624713
X-Mailer: Sweego
Message-ID:
 <1796120102.8631fc262581453bbf619ec5b2062170.1a23119c5110004629@vates.tech>
x-swg-bid: 1796120102.8631fc262581453bbf619ec5b2062170.1a23119c5110004629
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 2/2] xen/riscv: use the SBI SRST extension to reboot in
 machine_restart()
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
 Stefano Stabellini <sstabellini@kernel.org>
In-Reply-To: <MA0PR01MB9217B2C0DE50511F7EE8989BFD412@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
References: <MA0PR01MB92178FEAFBB95A225781351CFD412@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
 <MA0PR01MB9217B2C0DE50511F7EE8989BFD412@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
Date: Tue, 01 Dec 2026 11:14:54 +0100
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796120096; l=1980;
 i=baptiste.le-duc@vates.tech; s=20260810; h=from:subject:message-id;
 bh=zgfYm224UthLRetHP3rVtVHSPOVkqApUj4NWnXMk32Y=;
 b=KR+qKewCEEknTRJKJ8i3yUo37tOfFKKz45jDx2zNdrL397D5cBk22N48Wb4NbWCVUify/sdNB
 Z3dbYqvTy20AUaWV1ZaUek0/8dbSllSg6qIAHRC2o2khkIwbyEy8MTA
X-Developer-Key: i=baptiste.le-duc@vates.tech; a=ed25519;
 pk=N+BbdvMXRzrCuX/ieh4RWodiAKcLNvI+KjflcZ0oXCo=
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1796120101544
X-purgate-ID: tlsNG-d25034/1796120103-778D5A5B-928EFAAD/0/0
X-purgate-type: clean
X-purgate-size: 1980
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> [ ... 118 lines skipped ... ]
>  #include <asm/sbi.h>
> @@ -17,11 +18,10 @@ void machine_halt(void)
>  
>  void machine_restart(unsigned int delay_millisecs)
>  {
> -    /*
> -     * TODO: mdelay(delay_millisecs)
> -     * TODO: Probe for #SRST support, where sbi_system_reset() has a
> -     *       shutdown/reboot parameter.
> -     */
> +    mdelay(delay_millisecs);
mdelay() alone doesn't guarantee that the console output has been flushed
before the reset. Arm and x86 both start machine_restart() with:

    watchdog_disable();
    console_start_sync();
    spin_debug_disable();

- watchdog_disable() isn't needed: CONFIG_WATCHDOG is only set on x86 (NMI
  watchdog), so it expands to a no-op on RISC-V.

- console_start_sync() is the one we want: it drains the serial TX buffer and
  makes any later printk() synchronous.

- spin_debug_disable() isn't needed either: lock debugging checks only run
  once spin_debug_enable() has been called, which only x86 does at boot.
  On RISC-V (as on Arm) they are never active.

Stopping the other harts first (as Arm/x86 do) shouldn't be needed either:
OpenSBI's sbi_system_reset() already sends a HALT IPI to every other hart
in the domain and stops the current one before calling the platform reset
device. As this is an M-mode IPI, it is taken even if the hart is running
with interrupts disabled in S-mode.

So I would go for something like:

void machine_restart(unsigned int delay_millisecs)
{
    /* Flush pending console output and make later printk() synchronous. */
    console_start_sync();

    mdelay(delay_millisecs);

    /* OpenSBI halts the other harts itself before resetting the system. */
    sbi_system_reset(SBI_SRST_RESET_TYPE_COLD_REBOOT,
                     SBI_SRST_RESET_REASON_NONE);

    /* Fall back to halting if SRST isn't supported or failed. */
    machine_halt();
}

What do you think?

-- 
Baptiste Le Duc <baptiste.le-duc@vates.tech>

