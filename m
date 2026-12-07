Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC9E6606A31D
	for <xen-devel@archiver.kernel.org>; Mon,  7 Dec 2026 17:14:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=MDIx0Y6l
Received: from list by lists.xenproject.org with outflank-mailman.1517678.1706472 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xacIK-0007Sz-7b; Mon, 07 Dec 2026 17:14:32 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1517678.1706472; Mon, 07 Dec 2026 17:14:32 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xacIK-0007Ss-4K; Mon, 07 Dec 2026 17:14:32 +0000
Received: by outflank-mailman (input) for mailman id 1517678;
 Mon, 07 Dec 2026 17:14:31 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <hfranco@baylibre.com>) id 1xacIJ-0007Sm-CH
 for xen-devel@lists.xenproject.org; Mon, 07 Dec 2026 17:14:31 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xacII-00EFpE-Cv
 for xen-devel@lists.xenproject.org; Mon, 07 Dec 2026 18:14:30 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <hfranco@baylibre.com>)
 id 6b16e96c-bab6-0a2a0a5309dd-0a2a450ba7bc-8
 for <xen-devel@lists.xenproject.org>; Mon, 07 Dec 2026 18:14:30 +0100
Received: from [74.125.82.180] (helo=mail-dy1-f180.google.com)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <hfranco@baylibre.com>)
 id 6b16e974-b7e8-0a2a450b0019-4a7d52b4bc47-3
 for <xen-devel@lists.xenproject.org>; Mon, 07 Dec 2026 18:14:29 +0100
Received: by mail-dy1-f180.google.com with SMTP id
 5a478bee46e88-387486ad5abso6258986eec.0
 for <xen-devel@lists.xenproject.org>; Mon, 07 Dec 2026 09:14:29 -0800 (PST)
Received: from [127.0.1.1] ([2804:14c:4c5:8bf0:7e24:4050:2451:2bf])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-387521bb842sm42413213eec.15.2026.12.07.09.14.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 09:14:26 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=google header.d=baylibre.com header.i="@baylibre.com" header.h="Cc:To:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796663668; x=1797268468; darn=lists.xenproject.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=dmfxEFnlwa4gTV9ramD1a4wGKbetFq5zx7qNfeASBSk=;
        b=MDIx0Y6lZB40peJsat3wwBFjP1bzrQe74DQQ3yXl3l7BobKbcewQtNB702n0IARqWL
         zLAxRceEPnnpogR3iMtAjBbOxX0yEHacgMSEK7Wmmr95DBUrfmM4XQok2DklR0pWR1zE
         PtL5YxypyyplFnAyF+7PVWe0BMOi/es6Fh5/mB6dn44uO1yPu5MGPDrdaVV/byz6F9ti
         Qx7DHCjoO44E98BItnvbEgERbzyB4U0Ip8xCnpDVrdkPX4jlWAUCsdcyfQR1wdyvC5iw
         Ebs+seigKQWLuwYYGzZamdfCf4FEo2DANTsRPaagJ+1BsqpU8efJvs/J8WUmJvhWtAKW
         bpKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796663668; x=1797268468;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=dmfxEFnlwa4gTV9ramD1a4wGKbetFq5zx7qNfeASBSk=;
        b=jQ5ARF17U7zP+6l18VQeeLkKFsdulFhe3kH2Ajgx7P0pHX2OyTt7knYBTlIH8hix0a
         BDkPs8Q6tt3uV4hqzziEm2tYRfkRacJw//E9yE/pGR2JXTD8GOAf0tZlF1AFeGgvOu5Z
         Vw8vQnSSMT3uYwysrHd0S67gzyRISksn32nD3LLr3o+R5JJwI80L3eR9HJIcmCpBfqtm
         ANhr5/6OvQXpdkZDhrJAC2BO+bOQcqEmbsEKiP/vb8mPzKA9RksbkEN9AjBnKUf27QuY
         asE8+jpvGv0sS55kvB8Sn9XqYSPxPuIcIJJVzHAV5J9U/KfqKeEBJeB7v0mOmQpEfeXe
         WuaQ==
X-Gm-Message-State: AB4q+uG56sv6rVfWyDuRYlxEdKhtBI2r6053Mu/KjRBY/2FU21kGJ8D0
	4w1MQSyjAMhhqkfQFGwzqWqKkLdFjTgSU5PSMNEhF3PFiPSg0m28GcnnpfabyZFSoCs=
X-Gm-Gg: AZFdTZd+dPcf9saOLBNybcGF4k7RFXACqaoDEnTGoKWcaltYMB11mx9l7E5rO2JFmD3
	owC6O5e2y/86NSIKqU0bFHlBt37QII1qoLpB9QroGfOZUQ+kx2W0eGpkmfd+rjy5uNDtdq+yPm/
	rYv21DpNFYjNxVH3gfA5eGnR55Lg22WiTb9XDEpm8YUJFYIx6aPxYi0x33b15yMwCj3WAVkJLJs
	h4lceSti6mSaU6k8qfC9u7v3NqyHEaozqG9/NUnBSvUDjIfgXwR1yTxYbT2WKztPyb5+Ni1P8+t
	kHurUERWAwMj5mCLTIIO1jwOpl797wnTy1qlgMiw6ypBZ+NotczYXRDeCRH66u1LVMIk9JuDC+K
	EaKzoCi+vgIDtn/XT+5dn38I+plbdKqM1knRmEb4KooIOP7nvvMEYnTSm+vIW87b1jy6UynQX36
	qHa/OR9lXgdQeDDWC1dLY8pkW7HZfNr6bVf4az4w3zes7RNa8uyobFcTQkgNtXrFrsnoT3d51Ta
	A3pUn8cTXmgF71tV5Vhe/9i1vt3NhKkGQ4Lwwitm4PPNbvERcegJc+zlMEMCpNIOBQeLZ6PdGB9
	2KJLYyPAvUE2Dla0FxPwWh0aEUcn/O5sbFTfDkKjpMxZGh1ncazAR7CBlU2Y5DmDt7O5jmEliqe
	T9YWf0YYvKUObMBupcjkTjPFl5C1YmqY=
X-Received: by 2002:a05:693c:62cf:b0:387:465a:8e77 with SMTP id 5a478bee46e88-3875218dc24mr11070482eec.16.1796663667759;
        Mon, 07 Dec 2026 09:14:27 -0800 (PST)
From: Hiago De Franco <hfranco@baylibre.com>
Date: Mon, 07 Dec 2026 14:14:09 -0300
Subject: [PATCH] xen/riscv: vtimer: handle expires above STIME_MAX
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-vtimer-fix-v1-1-1a0c0ba860e7@baylibre.com>
X-B4-Tracking: v=1; b=H4sIAGDpFmsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIwNz3bKSzNzUIt20zApdc8vE1GSDNHMzc+MkJaCGgqJUoDDYsOjY2lo
 AcUy7CFwAAAA=
X-Change-ID: 20261207-vtimer-fix-79aec0f7673b
To: xen-devel@lists.xenproject.org
Cc: Alistair Francis <alistair.francis@wdc.com>, 
 Baptiste Le Duc <baptiste.le-duc@vates.tech>, 
 Connor Davis <connojdavis@gmail.com>, 
 Oleksii Kurochko <oleksii.kurochko@gmail.com>, 
 Andrew Cooper <andrew.cooper3@citrix.com>, 
 Anthony PERARD <anthony.perard@vates.tech>, 
 Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jbeulich@suse.com>, 
 Julien Grall <julien@xen.org>, 
 =?utf-8?q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>, 
 Stefano Stabellini <sstabellini@kernel.org>, 
 Ronaldo Nunez <rnunez@baylibre.com>
X-Mailer: b4 0.14.2
X-purgate-ID: tlsNG-42698a/1796663669-AA4DB9EA-D3004C05/0/0
X-purgate-type: clean
X-purgate-size: 3315
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

If expires is far in the future, the current conversion overflows
s_time_t and the result looks like it is already in the past, so the
timer interrupt is injected right away.

This error specially happens with zephyr RTOS as a guest: when it has no
pending timeout it arms the timer up to half of the 64-bit time range
ahead, and re-arms that deadline from its timer interrupt handler. The
vCPU then never leaves the handler.

Linux only arms deadlines a few seconds ahead and is not affected.

A deadline that cannot be represented in s_time_t is never reached, so
handle it like (uint64_t)-1. Stop the timer without injecting anything.

While at it, treat a deadline before Xen booted as expired instead of
letting the subtraction wrap.

Fixes: 2473ddf9b4f9 ("xen/riscv: introduce basic vtimer infrastructure for guests")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Hiago De Franco <hfranco@baylibre.com>
---
This was found while running Zephyr as a dom0less domU next to a Linux
domU on Xen RISC-V (QEMU virt). As soon as Zephyr went idle, its vCPU
got stuck in the timer interrupt handler: the far-away deadline it arms
when there is no pending timeout overflowed in vtimer_set_timer(), was
seen as already expired, and the interrupt was injected again every
time the handler re-armed it.

With this patch applied, Zephyr idles normally and Linux keeps booting
and running as before.
---
 xen/arch/riscv/vtimer.c | 27 ++++++++++++++++++++++++++-
 1 file changed, 26 insertions(+), 1 deletion(-)

diff --git a/xen/arch/riscv/vtimer.c b/xen/arch/riscv/vtimer.c
index d5a8dfcb2edb18367b0af9482878168ce87cfbdd..fd0145d9e11a24ad73c2915759716b87196d51af 100644
--- a/xen/arch/riscv/vtimer.c
+++ b/xen/arch/riscv/vtimer.c
@@ -37,7 +37,7 @@ void vcpu_timer_destroy(struct vcpu *v)
 void vtimer_set_timer(struct vtimer *t, const uint64_t ticks)
 {
     struct vcpu *v = container_of(t, struct vcpu, arch.vtimer);
-    s_time_t expires = ticks_to_ns(ticks - boot_clock_cycles);
+    s_time_t expires;
 
     vcpu_unset_interrupt(v, IRQ_VS_TIMER);
 
@@ -56,6 +56,31 @@ void vtimer_set_timer(struct vtimer *t, const uint64_t ticks)
         return;
     }
 
+    if ( ticks < boot_clock_cycles )
+    {
+        /* Deadline before Xen booted: it has already expired. */
+        expires = 0;
+    }
+    else if ( ticks - boot_clock_cycles > ns_to_ticks(STIME_MAX) )
+    {
+        /*
+         * The deadline is too far ahead to be represented in s_time_t, so
+         * ticks_to_ns() would overflow and the deadline would look like it
+         * already expired, injecting the timer interrupt right away. Some
+         * guests (e.g. Zephyr when idle) arm up to half of the 64-bit time
+         * range, and re-arm the same deadline from the timer interrupt
+         * handler, which ends up as an interrupt storm. Such a deadline is
+         * never reached: handle it as (uint64_t)-1.
+         */
+        stop_timer(&t->timer);
+
+        return;
+    }
+    else
+    {
+        expires = ticks_to_ns(ticks - boot_clock_cycles);
+    }
+
     if ( expires < NOW() )
     {
         /*

---
base-commit: 7865b576a7050809c4d5ec33156ac869e7a9aa77
change-id: 20261207-vtimer-fix-79aec0f7673b

Best regards,
-- 
Hiago


