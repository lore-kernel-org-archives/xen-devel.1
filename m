Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B07D606A333
	for <xen-devel@archiver.kernel.org>; Tue,  8 Dec 2026 17:15:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=KO2roE4k
Received: from list by lists.xenproject.org with outflank-mailman.1518654.1707375 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaymI-0004kl-0y; Tue, 08 Dec 2026 17:14:58 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1518654.1707375; Tue, 08 Dec 2026 17:14:58 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaymH-0004kd-SU; Tue, 08 Dec 2026 17:14:57 +0000
Received: by outflank-mailman (input) for mailman id 1518654;
 Tue, 08 Dec 2026 17:14:57 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a256a668e6000ad91@swg.vates.tech>)
 id 1xaymH-0004kX-AV
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 17:14:57 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xaymG-00HLeQ-MR
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 18:14:56 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a256a668e6000ad91@swg.vates.tech>)
 id 6b183af2-2eae-0a2a0a5409dd-0a2a45048306-42
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 18:14:56 +0100
Received: from [185.255.28.35] (helo=prod-mta-13-02.swg-srv.net)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a256a668e6000ad91@swg.vates.tech>)
 id 6b183b0a-b57f-0a2a45040019-b9ff1c23a2c1-3
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 18:14:52 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-02.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a256a668e6000ad91.006 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Tue, 08 Dec 2026 17:14:36 +0000
Received: from [100.68.94.6] (areims-651-1-80-194.w90-18.abo.wanadoo.fr
 [90.18.187.194]) (Authenticated sender: baptiste.le-duc)
 by mail2.vates.fr (Postfix) with ESMTPSA id BCA9F820C1;
 Tue,  8 Dec 2026 18:14:34 +0100 (CET)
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
 q=dns/txt; s=selector1; bh=WqtO9mEc2g3HUSKdzgLUb9BhsGUDqoRppeoKa5wJhoQ=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:content-transfer-encoding:in-reply-to:references:feedback-id;
 b=KO2roE4kRnssIzvOiqDYXryQm38CX0+nlWm5/Vgd5zOTInpc0K8scK8VdwLp29reoowk2E9ff
 Oq0YkAtUGAg33TuWjWlDFo9Ok9gVMcb9iHXIomxHst9Egg0SQKSa9t1/+dL6sqFIXe9qL5U+dTl
 BvmNA5uqhnBH269/MDvTiWIhdzL/4ip6hN6r9zhvT04kKFJQUIm+0voUpNx97HXpqjVM/ICHTFc
 Hv9qGt3R62GD7oIBeT/sftfnJUlMnzMt7sJsFQtMSWZTYy7WMhZ9QKUNR6LyahPH3jcT8ZprBhS
 jzUoOhMnKWsOQeQE6OdYIsr/C5f2ObanJHxTRgQjOwaw==
X-Zone-Loop: 72dab16a2b42200df0521fd6d84621462d1430c362aa
x-campaign-type: default
x-transaction-id: 37312a24-507b-411d-b18a-2d42e2e89ae9
x-swg-uid: 01-708043ed-143a-45ab-934a-477b29f70199
X-Mailer: Sweego
Message-ID:
 <1796750076.8631fc262581453bbf619ec5b2062170.1a256a668e6000ad91@vates.tech>
x-swg-bid: 1796750076.8631fc262581453bbf619ec5b2062170.1a256a668e6000ad91
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v4 14/42] xen/riscv: extend exception tables with type
 and data fields
From: Baptiste Le Duc <baptiste.le-duc@vates.tech>
To: Oleksii Kurochko <oleksii.kurochko@gmail.com>
Cc: xen-devel@lists.xenproject.org, 
 Romain Caritey <Romain.Caritey@microchip.com>, 
 Alistair Francis <alistair.francis@wdc.com>, 
 Baptiste Le Duc <baptiste.le-duc@vates.tech>, 
 Connor Davis <connojdavis@gmail.com>, 
 Andrew Cooper <andrew.cooper3@citrix.com>, 
 Anthony PERARD <anthony.perard@vates.tech>, 
 Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jbeulich@suse.com>, 
 Julien Grall <julien@xen.org>, 
 =?utf-8?q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>, 
 Stefano Stabellini <sstabellini@kernel.org>
In-Reply-To: <bd00ba03c1a8a0ba750c6e8402557c4fc5919161.1794562488.git.oleksii.kurochko@gmail.com>
References: <cover.1794562488.git.oleksii.kurochko@gmail.com>
 <bd00ba03c1a8a0ba750c6e8402557c4fc5919161.1794562488.git.oleksii.kurochko@gmail.com>
Date: Tue, 08 Dec 2026 18:14:28 +0100
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796750069; l=3734;
 i=baptiste.le-duc@vates.tech; s=20260810; h=from:subject:message-id;
 bh=XMmkBtoUOhlIWMxXe/E6vBSWfSwAoFNArvsA2/14t+0=;
 b=czWW6dqalQREx2SSr2AhN+Cqu7Dlbvr5SZuSETzQOJGDbvE0Yzw0rBXXy8FTuZYfCJLBOf7ri
 ox3C8B55jDlBN+05SM9oL70aMUWSPsxKqn+X3eXXk9YaVvz/wm7zY0f
X-Developer-Key: i=baptiste.le-duc@vates.tech; a=ed25519;
 pk=N+BbdvMXRzrCuX/ieh4RWodiAKcLNvI+KjflcZ0oXCo=
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1796750074973
X-purgate-ID: tlsNG-ebf023/1796750096-510DDB50-4710AC6B/0/0
X-purgate-type: clean
X-purgate-size: 3734
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> [ ... 242 lines skipped ... ]
> diff --git a/xen/arch/riscv/include/asm/extable.h b/xen/arch/riscv/include/asm/extable.h
> index 0209b2f3bf..76dadb3b9b 100644
> --- a/xen/arch/riscv/include/asm/extable.h
> +++ b/xen/arch/riscv/include/asm/extable.h
> @@ -3,17 +3,24 @@
>  #ifndef RISCV_EXTABLE_H
>  #define RISCV_EXTABLE_H
>  
> +#include <asm/gpr-num.h>
> +
> +#define EX_TYPE_FIXUP       0
> +#define EX_TYPE_TRAP_INFO   1
> +
>  #ifdef __ASSEMBLER__
I just realized: is this really needed at all? I don't see any .S file
which includes extable.h.
> [ ... 86 lines skipped ... ]
> diff --git a/xen/arch/riscv/include/asm/gpr-num.h b/xen/arch/riscv/include/asm/gpr-num.h
> new file mode 100644
> index 0000000000..6da5450c07
> --- /dev/null
> +++ b/xen/arch/riscv/include/asm/gpr-num.h
> @@ -0,0 +1,53 @@
> +/* SPDX-License-Identifier: GPL-2.0-only */
> +/*
> + * Based on Linux 6.16 arch/riscv/include/asm/gpr-num.h, with the
> + * register list turned into GPR_LIST() instead of being open-coded
> + * with .irp, so that it can also be used outside of assembly.
> + */
> +#ifndef RISCV_GPR_NUM_H
> +#define RISCV_GPR_NUM_H
> +
> +/*
> + * GPRs by ABI name, together with their register number (x0 .. x31).
> + *
> + * This is the single source of truth for the mapping; users expand it with
> + * their own per-register macro. Among them, the layout of struct cpu_user_regs
> + * is checked against this list at build time (see build_assertions() in
> + * domain.c), so neither list can be changed without the other.
> + */
> +#define GPR_LIST(x)                                 \
> +    x(0,  zero) x(1,  ra)  x(2,  sp)  x(3,  gp)     \
> +    x(4,  tp)   x(5,  t0)  x(6,  t1)  x(7,  t2)     \
> +    x(8,  s0)   x(9,  s1)  x(10, a0)  x(11, a1)     \
> +    x(12, a2)   x(13, a3)  x(14, a4)  x(15, a5)     \
> +    x(16, a6)   x(17, a7)  x(18, s2)  x(19, s3)     \
> +    x(20, s4)   x(21, s5)  x(22, s6)  x(23, s7)     \
> +    x(24, s8)   x(25, s9)  x(26, s10) x(27, s11)    \
> +    x(28, t3)   x(29, t4)  x(30, t5)  x(31, t6)
> +
> +/* Number of GPRs described by GPR_LIST(). */
> +#define NR_GPRS 32
> +
> +#ifdef __ASSEMBLER__
Same here.
> [ ... 89 lines skipped ... ]
> diff --git a/xen/arch/riscv/include/asm/riscv_encoding.h b/xen/arch/riscv/include/asm/riscv_encoding.h
> index 481ee2813b..887edce6b6 100644
> --- a/xen/arch/riscv/include/asm/riscv_encoding.h
> +++ b/xen/arch/riscv/include/asm/riscv_encoding.h
> @@ -903,8 +903,13 @@
>  #define REG_OFFSET(insn, pos)		\
>  	(SHIFT_RIGHT((insn), (pos) - LOG_REGBYTES) & REG_MASK)
>  
> +/*
> + * The x0..x31 block of struct cpu_user_regs is not required to sit at the
> + * start of the structure, so anchor the offset at ->zero (x0) rather than
> + * at the structure itself.
> + */
>  #define REG_PTR(insn, pos, regs)	\
> -	(unsigned long *)((unsigned long)(regs) + REG_OFFSET(insn, pos))
> +	(unsigned long *)((unsigned long)&(regs)->zero + REG_OFFSET(insn, pos))

You already explained your choice on v3, thanks for that, but I'm not
quite sure we should keep it as is.

I agree REG_PTR() must not keep relying on x0..x31 sitting at offset 0,
but we now have duplicated logic: regs_gpr_ptr() is also anchored at
->zero in struct cpu_user_regs, so the next layout change has to touch
both.

Looking at the series, the only user REG_PTR() ever had was guest_gpr()
in v2's "add helpers for decoding a trapped load or store", and that
became regs_gpr_ptr() in v3. Nothing in the tree or in the rest of the
series uses REG_PTR(), GET_RS*(), GET_SP() or SET_RD(). So how about
dropping these macros (here or in a separate patch)?

-- 
Baptiste Le Duc <baptiste.le-duc@vates.tech>

