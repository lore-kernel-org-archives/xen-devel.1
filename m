Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A831C606A31D
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 23:47:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YliksfVe
Received: from list by lists.xenproject.org with outflank-mailman.1531019.1713591 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdFkz-00082n-5E; Mon, 14 Dec 2026 23:47:01 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1531019.1713591; Mon, 14 Dec 2026 23:47:01 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdFkz-00082g-1h; Mon, 14 Dec 2026 23:47:01 +0000
Received: by outflank-mailman (input) for mailman id 1531019;
 Mon, 14 Dec 2026 23:47:00 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xdFky-00082Y-DE
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 23:47:00 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdFkx-00GyIM-Kf
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 00:46:59 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b207fdb-bab6-0a2a0a5309dd-0a2a45048ce2-14
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 00:46:59 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b207ff1-b57f-0a2a45040019-aceafc1fc67a-3
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 00:46:59 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A1FBC4395B;
 Mon, 14 Dec 2026 23:46:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 845991F00936;
 Mon, 14 Dec 2026 23:46:54 +0000 (UTC)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=k20260515 header.d=kernel.org header.i="@kernel.org" header.h="Date:From:To:cc:Subject:In-Reply-To:References"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797292016;
	bh=Z54DyYszZFD1qZSYiyPjunKKmPkG8E8ymYyyW+LVj2o=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=YliksfVeA1/gmOJloQFvcN7oU2r4xfmiqP3vY+yppCGnOiauzXv67p5qMpHRAAqh3
	 Dx4PFLAYurjQptrvXmLFWjatnA4FYjjCb7qdWhXtXy4FcXMZ7XmehT3kDo1fnBaPHf
	 w7G+ffgNGayQYH7gUa/3EUjM+F9Kz2qHXaJhd480+ERAgIh07G1HCrrzkCB5Qitt6h
	 XP1iuGHkM0ni8yam+mFpE1+7fRbPAZPcPfoi0nNdsW2xFvXmNZlJiH6hVaazATLDsW
	 Q/SbM/+zUMNrjnp8z3kGm1x57hiNWSbwxZo8zQumCzWquo+JqY8bzFAin7TOzixgIs
	 2xEXfGGd/xB/A==
Date: Mon, 14 Dec 2026 15:46:53 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Anandu Padinhare <Anandu.Padinhare@electrifex.com>
cc: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, 
    Alistair Francis <alistair.francis@wdc.com>, 
    Baptiste Le Duc <baptiste.le-duc@vates.tech>, 
    Connor Davis <connojdavis@gmail.com>, 
    Oleksii Kurochko <oleksii.kurochko@gmail.com>, 
    "andrew.cooper3@citrix.com" <andrew.cooper3@citrix.com>, 
    Anthony PERARD <anthony.perard@vates.tech>, 
    Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jbeulich@suse.com>, 
    Julien Grall <julien@xen.org>, 
    =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>, 
    Stefano Stabellini <sstabellini@kernel.org>
Subject: Re: [PATCH v4 1/2] xen/riscv: implement udelay()
In-Reply-To: <MA0PR01MB9217A323B64DED3F56CCE22CFD502@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
Message-ID: <c50b0cb4-87f6-78ff-6dde-b4033eb5d7c2@kernel.org>
References: <MA0PR01MB92178019BB1BF6D05BB8C812FD502@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM> <MA0PR01MB9217A323B64DED3F56CCE22CFD502@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-ebf023/1797292019-C10DDB50-F472C4B1/0/0
X-purgate-type: clean
X-purgate-size: 6754
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 14 Dec 2026, Anandu Padinhare wrote:
> udelay() is still a stub that hits BUG_ON(), so mdelay() can't be used
> on RISC-V, for example to honour the delay in machine_restart().
> 
> Implement udelay() by busy-waiting on the time CSR, as Linux's RISC-V
> __delay() does. Convert the delay to timer ticks once, dividing cpu_khz
> by 1000 first, as x86 does, to avoid overflow in the multiplication.
> Round the division up, so that a timebase below 1 MHz doesn't turn
> every delay into zero ticks, then spin until that many ticks have
> passed.
> 
> cpu_khz is only set by preinit_xen_time(). Before that it is 0, and
> udelay() returns without waiting.
> 
> Assisted-by: Claude
> Signed-off-by: Anandu Padinhare <Anandu.Padinhare@electrifex.com>
> ---
> Changes in v4:
> - Divide cpu_khz by 1000 before multiplying, rounding up, to avoid
>   overflow in the tick calculation, and use do/while so that
>   cpu_relax() runs between any two get_cycles() calls, as x86 does
>   (Jan).
> - Baptiste's v3 Reviewed-by isn't carried over, as the code changed.
> 
> Changes in v3:
> - Move udelay() into time.c (Baptiste).
> 
> Changes in v2:
> - Reword the commit message and return early when cpu_khz is
>   0 (Baptiste).
> 
>  xen/arch/riscv/stubs.c |  7 -------
>  xen/arch/riscv/time.c  | 17 +++++++++++++++++
>  2 files changed, 17 insertions(+), 7 deletions(-)
> 
> diff --git a/xen/arch/riscv/stubs.c b/xen/arch/riscv/stubs.c
> index 3a7953593d..98231e39cc 100644
> --- a/xen/arch/riscv/stubs.c
> +++ b/xen/arch/riscv/stubs.c
> @@ -240,13 +240,6 @@ int guest_physmap_remove_page(struct domain *d, gfn_t gfn, mfn_t mfn,
>      BUG_ON("unimplemented");
>  }
>  
> -/* delay.c */
> -
> -void udelay(unsigned long usecs)
> -{
> -    BUG_ON("unimplemented");
> -}
> -
>  /* guest_access.h */
>  
>  static inline unsigned long raw_clear_guest(void *to, unsigned int len)
> diff --git a/xen/arch/riscv/time.c b/xen/arch/riscv/time.c
> index 97ebe402ae..1d0ba41fd8 100644
> --- a/xen/arch/riscv/time.c
> +++ b/xen/arch/riscv/time.c
> @@ -1,5 +1,6 @@
>  /* SPDX-License-Identifier: GPL-2.0-only */
>  #include <xen/acpi.h>
> +#include <xen/delay.h>
>  #include <xen/device_tree.h>
>  #include <xen/init.h>
>  #include <xen/lib.h>
> @@ -9,6 +10,7 @@
>  
>  #include <asm/cpufeature.h>
>  #include <asm/csr.h>
> +#include <asm/processor.h>
>  
>  unsigned long __ro_after_init cpu_khz; /* CPU clock frequency in kHz. */
>  uint64_t __ro_after_init boot_clock_cycles;
> @@ -29,6 +31,21 @@ s_time_t get_s_time(void)
>      return ticks_to_ns(ticks);
>  }
>  
> +void udelay(unsigned long usecs)
> +{
> +    cycles_t ticks, start;
> +
> +    if ( !cpu_khz )
> +        return;

As Jan wrote, this can go


> +    ticks = usecs * DIV_ROUND_UP(cpu_khz, 1000);

This rounds up the ticks per microsecond, not the total. Round up only
the remainder:

  ticks = (cycles_t)usecs * (cpu_khz / 1000) +
          DIV_ROUND_UP((cycles_t)usecs * (cpu_khz % 1000), 1000);
            

> +    start = get_cycles();
> +
> +    do {
> +        cpu_relax();
> +    } while ( get_cycles() - start < ticks );
> +}
> +
>  /* Set up the timer on the boot CPU (early init function) */
>  static void __init preinit_dt_xen_time(void)


This is what I have in mind, let me know what you think.


---
xen/riscv: implement udelay()

From: Anandu Padinhare <Anandu.Padinhare@electrifex.com>

udelay() is still a stub that hits BUG_ON(), so mdelay() can't be used
on RISC-V, for example to honour the delay in machine_restart().

Implement udelay() by busy-waiting on the time CSR, as Linux's RISC-V
__delay() does. Convert the delay to timer ticks once, then spin until
that many ticks have passed.

The conversion rounds up the total, ceil(usecs * cpu_khz / 1000), so
that a short delay on a slow timebase doesn't become zero ticks and a
timebase below 1 MHz doesn't wait a whole tick per microsecond. As x86
does, cpu_khz is split into whole MHz and the remaining kHz to keep the
products small, and the multiplications are done in cycles_t, so they
are 64-bit on RV32 too.

cpu_khz is only set by preinit_xen_time(). Before that it is 0, so the
tick count is 0 and udelay() returns without waiting, as on Arm and
x86.

Signed-off-by: Anandu Padinhare <Anandu.Padinhare@electrifex.com>
Reviewed-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>
Link: https://lore.kernel.org/r/MA0PR01MB9217A323B64DED3F56CCE22CFD502@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM
[stefano: round up the total rather than the ticks per microsecond,
 multiply in cycles_t, drop the cpu_khz == 0 early return, drop
 Assisted-by, reword commit message]
Signed-off-by: Stefano Stabellini <stefano.stabellini@amd.com>
---
 xen/arch/riscv/stubs.c |  7 -------
 xen/arch/riscv/time.c  | 19 +++++++++++++++++++
 2 files changed, 19 insertions(+), 7 deletions(-)

diff --git a/xen/arch/riscv/stubs.c b/xen/arch/riscv/stubs.c
index 3a7953593d93..98231e39cc49 100644
--- a/xen/arch/riscv/stubs.c
+++ b/xen/arch/riscv/stubs.c
@@ -240,13 +240,6 @@ int guest_physmap_remove_page(struct domain *d, gfn_t gfn, mfn_t mfn,
     BUG_ON("unimplemented");
 }
 
-/* delay.c */
-
-void udelay(unsigned long usecs)
-{
-    BUG_ON("unimplemented");
-}
-
 /* guest_access.h */
 
 static inline unsigned long raw_clear_guest(void *to, unsigned int len)
diff --git a/xen/arch/riscv/time.c b/xen/arch/riscv/time.c
index 97ebe402ae41..dfa2dac8c67b 100644
--- a/xen/arch/riscv/time.c
+++ b/xen/arch/riscv/time.c
@@ -1,5 +1,6 @@
 /* SPDX-License-Identifier: GPL-2.0-only */
 #include <xen/acpi.h>
+#include <xen/delay.h>
 #include <xen/device_tree.h>
 #include <xen/init.h>
 #include <xen/lib.h>
@@ -9,6 +10,7 @@
 
 #include <asm/cpufeature.h>
 #include <asm/csr.h>
+#include <asm/processor.h>
 
 unsigned long __ro_after_init cpu_khz; /* CPU clock frequency in kHz. */
 uint64_t __ro_after_init boot_clock_cycles;
@@ -29,6 +31,23 @@ s_time_t get_s_time(void)
     return ticks_to_ns(ticks);
 }
 
+void udelay(unsigned long usecs)
+{
+    cycles_t ticks, start;
+
+    /*
+     * ceil(usecs * cpu_khz / 1000), with cpu_khz split into MHz and the
+     * remaining kHz to keep the products small, as x86 does.
+     */
+    ticks = (cycles_t)usecs * (cpu_khz / 1000) +
+            DIV_ROUND_UP((cycles_t)usecs * (cpu_khz % 1000), 1000);
+    start = get_cycles();
+
+    do {
+        cpu_relax();
+    } while ( get_cycles() - start < ticks );
+}
+
 /* Set up the timer on the boot CPU (early init function) */
 static void __init preinit_dt_xen_time(void)
 {

base-commit: fd1959f8f6f5c9a7cb056eaae65884d9fa4824e4
-- 
2.47.3




