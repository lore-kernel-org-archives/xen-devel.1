Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D980D606A32C
	for <xen-devel@archiver.kernel.org>; Wed, 16 Dec 2026 16:25:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=sB5EMLb7
Received: from list by lists.xenproject.org with outflank-mailman.1534766.1716018 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdrp8-0006Da-BE; Wed, 16 Dec 2026 16:25:50 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1534766.1716018; Wed, 16 Dec 2026 16:25:50 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdrp8-0006DT-8Y; Wed, 16 Dec 2026 16:25:50 +0000
Received: by outflank-mailman (input) for mailman id 1534766;
 Wed, 16 Dec 2026 16:25:49 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a27fac94c800072f0@swg.vates.tech>)
 id 1xdrp7-0006DN-48
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 16:25:49 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdrp6-00FEdR-HH
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 17:25:48 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a27fac94c800072f0@swg.vates.tech>)
 id 6b22bb82-8faa-0a2a0a5109dd-0a2a450cd4e4-26
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 17:25:48 +0100
Received: from [185.255.28.34] (helo=prod-mta-13-01.swg-srv.net)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a27fac94c800072f0@swg.vates.tech>)
 id 6b22bb8c-f479-0a2a450c0019-b9ff1c22ab03-3
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 17:25:48 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-01.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a27fac94c800072f0.006 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Wed, 16 Dec 2026 16:25:46 +0000
Received: from [100.68.94.6] (areims-651-1-80-194.w90-18.abo.wanadoo.fr
 [90.18.187.194]) (Authenticated sender: baptiste.le-duc)
 by mail2.vates.fr (Postfix) with ESMTPSA id 91C019201DA;
 Wed, 16 Dec 2026 16:25:45 +0000 (UTC)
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
 q=dns/txt; s=selector1; bh=UoPD6d6QF4sm+m0DouYr3IpOQ37+AMZbelZqhisRd+E=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:content-transfer-encoding:in-reply-to:references:feedback-id;
 b=sB5EMLb7gHc1wnNoxJjuGfifSomQubICkjLm+8zTzaB7zY2+wI9jJUYQn5MXkUtfw9l5ckfaU
 atdE5/Cgpu6Z5YOWVYUm2XldVz/cxU7JVz+nA1XckcoI5Ip4Hdc//qxe7tSs62AGdGowwR1YeFR
 gN3SLVRw2XuvV1LTtXlnicyZh0J3fnHJgRKVXQRbzwGIZ9RhfCQcm40o9py1E58jNNaRWXS8Zx0
 sAGS6xv8ZcKqpawFgcfqusnxalCfwoJagM8jarUngHltP7mVCkXOwAUhHYEHmR7p/ZWniM2DmlO
 aKK4d5uj6FYKDcg7wBWvGIL6D3WwawBdGkaKe9deRSDA==
X-Zone-Loop: d8ac52b9a550711a8f12bf2e0bc2e151cd30aff846b0
x-campaign-type: default
x-transaction-id: 4506a5ac-12c2-418c-8d9e-adf16de40646
x-swg-uid: 01-f3f3187e-e369-4e1c-9464-2adf3c7fc232
X-Mailer: Sweego
Message-ID:
 <1797438346.8631fc262581453bbf619ec5b2062170.1a27fac94c800072f0@vates.tech>
x-swg-bid: 1797438346.8631fc262581453bbf619ec5b2062170.1a27fac94c800072f0
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v4 29/42] xen/riscv: wake up a descheduled vCPU on a
 guest external interrupt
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
In-Reply-To: <bc6e8e3c575a23b8e13f55b8f83bf3f8904b0833.1794562488.git.oleksii.kurochko@gmail.com>
References: <cover.1794562488.git.oleksii.kurochko@gmail.com>
 <bc6e8e3c575a23b8e13f55b8f83bf3f8904b0833.1794562488.git.oleksii.kurochko@gmail.com>
Date: Wed, 16 Dec 2026 17:25:37 +0100
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797438340; l=3567;
 i=baptiste.le-duc@vates.tech; s=20260810; h=from:subject:message-id;
 bh=X+GzST/kHM6MHb39x5MKE6uscocUEBlthNp2rqK+qgI=;
 b=L+TRBCZaHyuepaWr4jM7DzC8WmQhFA3oQwSSIV/k54afgDB6tfhwceava6Hl717xIVyJ7dr5W
 PqvFYjQOBOdAQ8DAgGJ5f9Xyu3ZF43QhJqLyrhK3WMWW0Ya0Ny89j4F
X-Developer-Key: i=baptiste.le-duc@vates.tech; a=ed25519;
 pk=N+BbdvMXRzrCuX/ieh4RWodiAKcLNvI+KjflcZ0oXCo=
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1797438345822
X-purgate-ID: tlsNG-d25034/1797438348-51936A5B-77766097/0/0
X-purgate-type: clean
X-purgate-size: 3567
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> [ ... 142 lines skipped ... ]
> +void hgei_interrupt(void)
> +{
> +    unsigned long hgei_mask, flags;
> +    struct vgein_ctrl *vgein = &this_cpu(vgein);
> +
> +    hgei_mask = csr_read(CSR_HGEIP);
> +    hgei_mask &= csr_read(CSR_HGEIE);
> +
> +    csr_clear(CSR_HGEIE, hgei_mask);

Nit: here we are acking the interrupt, right? Could we have a small
comment like:

    /* Ack the interrupt */

> [ ... 29 lines skipped ... ]
>  static void csrs_ctxt_switch_from(struct vcpu *p)
>  {
>      /*
> -     * hedeleg, hideleg, henvcfg, hcounteren, htimedelta and hstateen0 aren't
> -     * saved: neither the guest nor Xen changes them other than by
> +     * hedeleg, hideleg, hie, henvcfg, hcounteren, htimedelta and hstateen0
> +     * aren't saved: neither the guest nor Xen changes them other than by
>       * csrs_ctxt_switch_to() writing them from v->arch.*, which is left
> -     * unchanged after vcpu_csr_init().
> +     * unchanged after vcpu_csr_init(). The exception are the VS-level bits

Nit: s/exception/exceptions

> [ ... 16 lines skipped ... ]
>      csr_write(CSR_VSSTATUS, n->arch.vsstatus);
> +    /*
> +     * Has to come after hideleg and hie: the bits of vsie delegated by
> +     * hideleg alias the VS-level bits of hie, which n->arch.hie has clear.

Nit: I don't think "which n->arch.hie has clear" is a real argument in
that case. In fact, even if hie didn't have these bits cleared, it would
have overwritten the bits of hie.

> [ ... 20 lines skipped ... ]
> +void cf_check imsic_ctxt_switch_from(struct vcpu *p)
> +{
> +    struct vimsic_state *imsic_state = p->arch.vimsic_state;
> +    unsigned long flags;
> +
> +    /*
> +     * A vCPU using the s/w IMSIC VS-file (guest_file_id == 0) has no h/w
> +     * VS-file bound to a physical CPU, so there is nothing to observe.
> +     */
> +    if ( !vcpu_guest_file_id(p) )
> +        return;
> +
> +    read_lock_irqsave(&imsic_state->vsfile_lock, flags);
> +
> +    /*
> +     * The file may still belong to another pCPU. Its bit in this pCPU's
> +     * HGEIE would name a file of this pCPU, so leave HGEIE alone.
> +     */

I have trouble understanding "still", and more generally the comment
here. This function is called for p (i.e. the previous vCPU), right?
If so, p has just run on this pCPU, so how can its file already belong
to another one?

Moreover, in the commit message you only described the switched-in case: 
> A vCPU can be switched in on a pCPU before
> its file has been moved there
without telling about this case you are trying to avoid.

> [ ... 25 lines skipped ... ]
> +void cf_check imsic_ctxt_switch_to(struct vcpu *n)
> +{
> +    struct vimsic_state *imsic_state = n->arch.vimsic_state;
> +    unsigned long flags;
> +
> +    /* A s/w VS-file is never observed through HGEIP. */
> +    if ( !vcpu_guest_file_id(n) )
> +        return;
> +
> +    /*
> +     * The vCPU is about to run, so hstatus.VGEIN delivers the VS-file's
> +     * interrupts to it directly and there is nothing left for Xen to observe.
> +     *
> +     * The file may still belong to another pCPU. Its bit in this pCPU's
> +     * HGEIE would name a file of this pCPU, so leave HGEIE alone.
> +     */

Nit: here it would be worth using the same wording as the one in the commit
message, like:

    The file may not have been moved to this pCPU yet. Its bit in this
    pCPU's HGEIE would name a file of this pCPU, so leave HGEIE alone.

-- 
Baptiste Le Duc <baptiste.le-duc@vates.tech>

