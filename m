Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71797606A322
	for <xen-devel@archiver.kernel.org>; Fri,  4 Dec 2026 10:49:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=PeHJR3F8
Received: from list by lists.xenproject.org with outflank-mailman.1514069.1705406 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZQqO-00033F-Iy; Fri, 04 Dec 2026 10:48:48 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1514069.1705406; Fri, 04 Dec 2026 10:48:48 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZQqO-000337-Es; Fri, 04 Dec 2026 10:48:48 +0000
Received: by outflank-mailman (input) for mailman id 1514069;
 Fri, 04 Dec 2026 10:48:47 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92) id 1xZQqN-000331-6w
 for xen-devel@lists.xenproject.org; Fri, 04 Dec 2026 10:48:47 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZQqM-00F2p9-DM
 for xen-devel@lists.xenproject.org; Fri, 04 Dec 2026 11:48:46 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a240abaf230003875@swg.vates.tech>)
 id 6b129a84-8faa-0a2a0a5109dd-0a2a4503dab2-22
 for <xen-devel@lists.xenproject.org>; Fri, 04 Dec 2026 11:48:46 +0100
Received: from [185.255.28.35] (helo=prod-mta-13-02.swg-srv.net)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a240abaf230003875@swg.vates.tech>)
 id 6b129a8e-fae8-0a2a45030019-b9ff1c23b1c1-3
 for <xen-devel@lists.xenproject.org>; Fri, 04 Dec 2026 11:48:46 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-02.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a240abaf230003875.007 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Fri, 04 Dec 2026 10:48:43 +0000
Received: from leducb.local (213.40.31.93.rev.sfr.net [93.31.40.213])
 (Authenticated sender: baptiste.le-duc)
 by mail2.vates.fr (Postfix) with ESMTPSA id 25A9481B48;
 Fri,  4 Dec 2026 11:48:42 +0100 (CET)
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
 q=dns/txt; s=selector1; bh=lpYfujIBXteoXhRb8K5dL9g4tcuDsOhI5pvrQr/cvMU=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:content-transfer-encoding:in-reply-to:references:feedback-id;
 b=PeHJR3F8AK4XTdidAe7cpJazv8+OVDVfbcL9ddts3XzMzTHWTFa4URLF7Uwy/2ahMt3ugBVl2
 OyiOosHOz7q3u9LFSRLLCd9GPSvk8sctt3TiX+hI/wwCp0wI3aanXsP5CYOzboTEQZb5RGuAE2J
 jH2kRw7DfvRx/DsMGLQ3T67pIUwZyvcXVGd0ZdQXjBgUfvvP9aY8qC8XckmoMux/OuDChCduUbe
 zpd5GJwth8oc08E6wBzqQe+kzbDN6vKk/cFHOgdX1RYobuCX653nXkWZgmlJ5SDEIw5wmOcHzHf
 dvrgs3iUdmFan2SaTeB/FBwBDIiQJps8zPCvWkCeSViw==
X-Zone-Loop: f2fd1189a8c7d163e9fdd82c24155fd6203bdec6efeb
x-campaign-type: default
x-transaction-id: 6d644527-696a-4ea2-8a4f-f056be01a6b8
x-swg-uid: 01-78d6c165-c22f-4119-afd3-a2919646e2a4
X-Mailer: Sweego
Message-ID:
 <1796381323.8631fc262581453bbf619ec5b2062170.1a240abaf230003875@vates.tech>
x-swg-bid: 1796381323.8631fc262581453bbf619ec5b2062170.1a240abaf230003875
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
In-Reply-To: <20261203165520.163545-1-oleksii.kurochko@gmail.com>
References: <20261203165520.163545-1-oleksii.kurochko@gmail.com>
Date: Fri, 04 Dec 2026 11:48:40 +0100
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796381321; l=2367;
 i=baptiste.le-duc@vates.tech; s=20260810; h=from:subject:message-id;
 bh=q44sYPTsVkcfVSvdtbZvQ3jyCz4uftWzIjS79g4m1hg=;
 b=AfFYcrAP6X0lrgLS3OQ/XtmrOWpzePvXZ4q2BkkNfOyYMP56yPZQEZ8WBsrEl04TmfHd9192k
 aLpcTw7oBijCgfxYcEwVKQrD8M7l7tKkngy5LyHH4TaTQVdZ7uGG5xM
X-Developer-Key: i=baptiste.le-duc@vates.tech; a=ed25519;
 pk=N+BbdvMXRzrCuX/ieh4RWodiAKcLNvI+KjflcZ0oXCo=
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1796381322323
X-purgate-ID: tlsNG-33051d/1796381326-75C804E9-B1A68C73/10/73395122804
X-purgate-type: spam
X-purgate-size: 2367
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> fixup_exception() searched the exception table with a key built on its
> own stack: key.insn = pc - &key.insn, the distance from the key.insn
> field to pc. key.insn is an int32_t, so this only works while the stack
> is within 2 GiB of Xen's text. Today that holds, as Xen runs on
> cpu0_boot_stack, which is part of the Xen image, and the existing users
> (csr_read_safe() and the A/D update probe) run at boot.
> 
> It stops holding once Xen runs on vCPU stacks: these are allocated with
> vzalloc() in arch_vcpu_create() and sit in the VMAP area, far more than
> 2 GiB away from Xen's text. The distance is then truncated, the address
> the key decodes to lands next to the stack rather than in Xen's text,
> and bsearch() misses the entry, so a fault that is meant to be recovered
> from reaches the BUG_ON() or do_unexpected_trap() in do_trap() and stops
> Xen.
> 
> Pass the faulting address itself as the key, with a comparator that
> takes it as such. The entries keep their relative encoding.
> 
> Fixes: a651dabf873d ("xen/riscv: add exception table support")
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Bruno Verachten <gounthar@gmail.com>
> Signed-off-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>
I think you are more like a Co-developer of this patches rather than a
submitter based on our internal review. A Co-developer trailer + your
Signed-off-by would fit better imo.
> [ ... 12 lines skipped ... ]
> --- a/xen/arch/riscv/extable.c
> +++ b/xen/arch/riscv/extable.c
> @@ -42,6 +42,20 @@ static int cf_check cmp_ex(const void *a, const void *b)
>      return (insn_a > insn_b) - (insn_a < insn_b);
>  }
>  
> +/*
> + * bsearch() comparator looking up an exception table entry by address.
> + *
> + * pc_ptr - pointer to the faulting address
> + * ex - exception table entry to compare it with

Arguments in Xen comments follow the kernel-doc form, "@name:
description" (e.g. asm/bitops.h). The "name - description" form is only
used for the function name on the first line. That first line is also
over 80 columns. Something like:

/*
 * cmp_ex_addr - bsearch() comparator finding an extable entry by address
 * @pc_ptr: pointer to the faulting address
 * @ex: exception table entry to compare it with
 */

would fit better imo.

-- 
Baptiste Le Duc <baptiste.le-duc@vates.tech>

