Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6539A606A31F
	for <xen-devel@archiver.kernel.org>; Tue, 29 Dec 2026 17:13:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=jrLmciFx
Received: from list by lists.xenproject.org with outflank-mailman.1552229.1723918 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xialQ-0001IP-9p; Tue, 29 Dec 2026 17:13:32 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1552229.1723918; Tue, 29 Dec 2026 17:13:32 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xialQ-0001II-5D; Tue, 29 Dec 2026 17:13:32 +0000
Received: by outflank-mailman (input) for mailman id 1552229;
 Tue, 29 Dec 2026 17:13:30 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2c2cad9c8000ce5a@swg.vates.tech>)
 id 1xialO-0001HR-Ng
 for xen-devel@lists.xenproject.org; Tue, 29 Dec 2026 17:13:30 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xialN-005Aiq-Sk
 for xen-devel@lists.xenproject.org; Tue, 29 Dec 2026 18:13:29 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2c2cad9c8000ce5a@swg.vates.tech>)
 id 6b33ea18-8faa-0a2a0a5109dd-0a2a4506949e-28
 for <xen-devel@lists.xenproject.org>; Tue, 29 Dec 2026 18:13:29 +0100
Received: from [185.255.28.35] (helo=prod-mta-13-02.swg-srv.net)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2c2cad9c8000ce5a@swg.vates.tech>)
 id 6b33ea39-3eaf-0a2a45060019-b9ff1c23a36b-3
 for <xen-devel@lists.xenproject.org>; Tue, 29 Dec 2026 18:13:29 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-02.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a2c2cad9c8000ce5a.007 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Tue, 29 Dec 2026 17:13:23 +0000
Received: from [192.168.1.72] (areims-651-1-80-194.w90-18.abo.wanadoo.fr
 [90.18.187.194]) (Authenticated sender: baptiste.le-duc)
 by mail2.vates.fr (Postfix) with ESMTPSA id 087AC920046;
 Tue, 29 Dec 2026 17:13:23 +0000 (UTC)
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
 q=dns/txt; s=selector1; bh=dV4/H+qfiDXk2RtApoLy+/ipBYhWgZTdU+9sP8jOPyE=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:content-transfer-encoding:in-reply-to:references:feedback-id;
 b=jrLmciFxRSiFDdFAgV4FdXG2DW/HnaBTTfTLIMXTCSKHetXSbWDo+Je9j4Bm5GFlyzX/Yzj4U
 56y0gUHgpUV8rXQPDdI3Wg6ewj0wwqvj2HqyECDK6denUd5ICQaGbT2ItRlQaHm4+7HB+CdN8fL
 3TSPC1dHo+aYy9GuhJKHEqMnDjdfQMu7yYD5hq5tJLo4hCm9Lvq2Ju4THwTewZKWxStnVzu1uZE
 35FBlIp7ZcENzuYKbRGDCT38EI8PxwIAr7FTG85DnDSHKmrcb5NVpBWgD0k1ag/XLwDJL/yb6ii
 7juMQ3ahdYUokm6wZ4OSGjFn/Iw6l2VvpKq5yaxHjI7A==
X-Zone-Loop: ebebdf19ad9b4be9ec75f6532d2d23bc64f1a84c82bb
x-campaign-type: default
x-transaction-id: 070705c8-c05c-45e3-a8c6-b6da314b0e7a
x-swg-uid: 01-a7f4a3b9-6474-4dd4-85ae-414a97a3a946
X-Mailer: Sweego
Message-ID:
 <1798564403.8631fc262581453bbf619ec5b2062170.1a2c2cad9c8000ce5a@vates.tech>
x-swg-bid: 1798564403.8631fc262581453bbf619ec5b2062170.1a2c2cad9c8000ce5a
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v5 07/39] xen/riscv: claim the VMID before writing
 HGATP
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
In-Reply-To: <3b8f42277c274188f086f4ac89f3fe58f9406ecd.1798106449.git.oleksii.kurochko@gmail.com>
References: <cover.1798106449.git.oleksii.kurochko@gmail.com>
 <3b8f42277c274188f086f4ac89f3fe58f9406ecd.1798106449.git.oleksii.kurochko@gmail.com>
Date: Tue, 29 Dec 2026 18:13:15 +0100
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798564396; l=2945;
 i=baptiste.le-duc@vates.tech; s=20260810; h=from:subject:message-id;
 bh=C+OUh+SeX0CVktPZeMCt32bVihNxKRnemPFQ8u87klo=;
 b=XCQuDz5KWlIYXu/7QBPTBCUrRB+5IkrB1S7sH/O6Jjj1VPEuwEhDOdBRqONYsC29EI+pJ8RrU
 cFdXQdR4Hu2C+8dYeFujjdPUJu1zhnj7UR3T8ni0kjGm2yo6Kxbucp0
X-Developer-Key: i=baptiste.le-duc@vates.tech; a=ed25519;
 pk=N+BbdvMXRzrCuX/ieh4RWodiAKcLNvI+KjflcZ0oXCo=
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1798564403224
X-purgate-ID: tlsNG-16d1c6/1798564409-85D4F099-131BC77B/0/0
X-purgate-type: clean
X-purgate-size: 2945
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> [ ... 23 lines skipped ... ]
>  - When the domain changes, the hart leaves the old domain's
>    dirty_cpumask while its TLB may still hold that domain's G-stage
>    translations, so it is moved to a new VMID generation, which makes
>    none of them reachable again. It joins the new domain's dirty_cpumask
>    before HGATP is written; a full barrier there, paired with one in
>    p2m_tlb_flush(), guarantees that a concurrent P2M change either
>    reaches the hart with an HFENCE.GVMA or is visible to it before it
>    walks the p2m.
>

Nit: suggested rewording:

    - When the domain changes, the hart stops using the old domain's
      p2m, so it leaves that domain's dirty_cpumask to not be
      interrupted by an HFENCE.GVMA request on each of its later P2M
      changes. The hart's TLB may still hold G-stage translations of
      that domain though, which can become stale as p2m_tlb_flush() no
      longer reaches the hart, so move the hart to a new VMID generation.
      The hart is then added to the new domain's dirty_cpumask before
      HGATP is written, so that p2m_tlb_flush() reaches it. Another hart
      may be changing the new domain's P2M at the same time, and read
      dirty_cpumask just before the switching hart is added to it, so add
      full barriers in p2m_vmid_switch_to() and p2m_tlb_flush().

> [ ... 18 lines skipped ... ]
>  - Describe in the commit message how the VMID is claimed now, and what
>    a stale VMID in HGATP leads to.

I just saw that I didn't ask you to reword the paragraph above, sorry
for that. Feel free to discard it, it's not a blocker.

> [ ... 170 lines skipped ... ]
> +    /*
> +     * Claim the VMID before the caller writes HGATP rather than on guest
> +     * entry: from that write on, speculation may fill the TLB with this
> +     * domain's G-stage entries tagged with that VMID. A stale VMID may
> +     * already have been re-issued to a vCPU of another domain, which would
> +     * then hit these entries.
> +     */
> +    need_flush = vmid_handle_vmenter(&n->arch.vmid);
> +
> +    /*
> +     * A VMID isn't re-used until the generation it was issued in wraps, so a
> +     * G-stage flush is needed only when vmid_handle_vmenter() says so.
> +     */
> +    if ( unlikely(need_flush) )
> +        local_hfence_gvma_all();

HGATP still points at the old domain's p2m here, so the hart may
speculatively refill the entries just flushed, before HGATP is written.
As it already left the old domain's dirty_cpumask, nothing flushes them
afterwards, and another domain can hit them: directly with VMIDs disabled
(both use VMID 0), or once the old VMID is re-issued after a wrap.

Could the flush be moved after the HGATP write, as p2m_handle_vmenter()
did? The sequence would then be:

    claim VMID -> write HGATP -> flush if needed -> write VSATP

-- 
Baptiste Le Duc <baptiste.le-duc@vates.tech>

