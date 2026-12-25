Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50958606A31A
	for <xen-devel@archiver.kernel.org>; Fri, 25 Dec 2026 12:18:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yot1AAkh
Received: from list by lists.xenproject.org with outflank-mailman.1549707.1722925 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xh4F6-0005pp-8V; Fri, 25 Dec 2026 12:17:52 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1549707.1722925; Fri, 25 Dec 2026 12:17:52 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xh4F6-0005pi-3f; Fri, 25 Dec 2026 12:17:52 +0000
Received: by outflank-mailman (input) for mailman id 1549707;
 Fri, 25 Dec 2026 12:17:50 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <deepakdas.linux@gmail.com>) id 1xh4F4-0005pc-H4
 for xen-devel@lists.xenproject.org; Fri, 25 Dec 2026 12:17:50 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xh4F3-000UCV-9k
 for xen-devel@lists.xenproject.org; Fri, 25 Dec 2026 13:17:49 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <deepakdas.linux@gmail.com>)
 id 6b2e5e88-bab6-0a2a0a5309dd-0a2a4502dfe2-46
 for <xen-devel@lists.xenproject.org>; Fri, 25 Dec 2026 13:17:49 +0100
Received: from [74.125.224.54] (helo=mail-yx1-f54.google.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <deepakdas.linux@gmail.com>)
 id 6b2e5eec-4900-0a2a45020019-4a7de036bd65-3
 for <xen-devel@lists.xenproject.org>; Fri, 25 Dec 2026 13:17:49 +0100
Received: by mail-yx1-f54.google.com with SMTP id
 956f58d0204a3-6820c83584cso3009787d50.1
 for <xen-devel@lists.xenproject.org>; Fri, 25 Dec 2026 04:17:48 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:MIME-Version"
ARC-Seal: i=1; a=rsa-sha256; t=1798201067; cv=none;
        d=google.com; s=arc-20260327;
        b=SkowlRO/aaaM9lv4Q0NJz1zKG/toKp2H4+P/T7Fb2BBpTnUDVMj86p9N6y277LJSFh
         xweGUkzwCR3KyhinRAeBm3gWbuWEk70nRArv3Tz9AZZH369XqkZ32h16wQWTgcSGWlNH
         vOQ7oUHuTzHw07zlnLoxLHJ8QH8JdcYgejlxpkmNJ5PYPJro/0evNl/QhwrGC4cYaeZG
         GU6LKhE8VuvAE8NNNMgQ4A4bpvlSt40+yfBodUwGuppgbjphT/EwbZv0KAnD4SzqdrFI
         sd835z4Bsxg8nCd9vNDvz4cIXoFTeH25XvcCBiLt5MWDr/2lLoQqmSHDYi3l+BidNoh6
         ROFQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=vEKaB94jKOj7PEboOKtVEFs1FQK95/kR9961kCt79AA=;
        fh=lmeinkskXGj2tZ87iHSB1fO8vF5Tv/BXLgYSYF4XiVU=;
        b=bgpNvCu6ICQE/dkmCLdV80QsEc/Ep2WWTfe7TcyFH+fH83/yJHwPBCE345y3ka7cvc
         66yG4SyBzGU7OYnRocZ8Vw6fOp30UThf+uTGzoOg8La1zt1WaiBeMyNmQEpOveKkSMdp
         q5M4WqQnox1ouKA6BKyem6nBVzu5Apz2z79Q/XwjTbVPHmuHJIjSDtR82jqdAS1v8lOJ
         V9nfwWayJMzvKc3FCak2aViRnj2niPyT7xs0mgvpCCYXUgk7YawgPTRG2aHML9BTlrLk
         ySZWVOSLCcHfqN8+TvYbNE0VtHpQc64PqfB6U1a1QXDu7fIX79qrMR5Avr0moOjHSCRo
         MfVw==;
        darn=lists.xenproject.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798201067; x=1798805867; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vEKaB94jKOj7PEboOKtVEFs1FQK95/kR9961kCt79AA=;
        b=yot1AAkh8f0UvTcqD6ULN4OTsnWRaF9oJZBKrVGb3kFCBXYccCyJTKzRLMMF0+sN4s
         n4+Jk3hpp1vrMWnJW8AO7dSxuRtJaYfL8Lmm7SIG+gt1CuwmDhjkMzCGVxkZlZQXy0+c
         0lcLFZ8u26PXeblVSMPsBpcetKYk0jDkRJuTOtosL/DSlx3xcEn7NUkmWIlwjtc9qwD0
         lQxJX4sgGviNmMkAXAlPtVbYdnZNWBP3Hd0tB5CXxefm1Ghu50CgbVJfXbRXyz4cPEmZ
         Rinx3qXGKbYMiVI3AD014j1GZQR6yDpI6oOnzoKRhJHbbwpNscHPFpYC0Rr0uPPsog+B
         kiSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798201067; x=1798805867;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vEKaB94jKOj7PEboOKtVEFs1FQK95/kR9961kCt79AA=;
        b=cyhXvAe9qi+5+qX8hFCWUbtEvZGpiAHH/bHKUCbVTQTT/s7H90BKlpGq9KsdLc0rOc
         J3RFCEECGg9Bm9/oGg/U08muKVBjSC7Zr1kizYiOSFqaq6Gh++k08CgFZwzzkk65p+P7
         mkQ90ZR1rC7Ov9hA/nrBaKAy7YrBbPwCl1TEWm8dlLvGx+ZW+Hpp1kqPYYjdOD+ZiZi7
         nFGOFY96R2AdsW1EJ60ZXMjg2Yjfs6GuPvnS9SCW7qSa4XJ02Z3X5eMT4b1ZjKXrd9u5
         vIrEtFbC+QfvaFw2dh3HQ33GBmVRoTSRYb3V9avaO17YiOY7svkncz2dW3UYEm5VvHLs
         caog==
X-Gm-Message-State: AB4q+uFWbQ9Pi/nqBaHf4Yf5AJVcgHLpUi4wIukVatPGFR0DhP4W0afc
	XEvg/vhQs0kug7TW+RwHoLUkovQ0V5m5tLT9l5BrbrLpweGdGMhinTdEpxVSHhucCQ7pOkUXc+p
	ol/IfLv+/v/TEFQqvllucc60tDQClfxg=
X-Gm-Gg: AZFdTZe0rC8eNOuCJasBgFQt9nVTbi27q69nfjTXC10BbekG4YPywCcZztPqZV28fcP
	Mn94USg2AK/2o6m5Q9D1vbW+IZTMIlrOEzeMtCzpugBm07XNadxXoi48YbjvP6jTLn8qO9I0fhu
	W7rLtLbTB7S09JRi0t1p2ZIGQrr0vf/sNppuKA9yVnR7uho/zsWBUZECkI9rYnewg3ziSQ+s+ko
	mQggvGl4AmgIgQ7nSstnorPcW1s82Aa+eJU8UuRfbgOFhpddW5W73Q1Rl+LWA6sKuJUNxO8JVcs
	OjUAnOAhTQ5tTnfWTQAtonjWrvUiL8wOrH+kel+LoJhL6Aw9jGQftuTp12kS5wXUM1c/Y23Ly57
	UocN6JTthkvjKxo1KW+oJbmsmssM+kcHOoIYgK1kGKSPwJzgnZRvftamhbFBxIFUDrPc14C2Isy
	tYbKonCZFlSfEVpUSP704Cr//vRn+TITj2/6CF3L/rbU5a2J1q
X-Received: by 2002:a05:690e:138f:b0:682:230e:4a6f with SMTP id
 956f58d0204a3-682230e525amr2088729d50.27.1798201067611; Fri, 25 Dec 2026
 04:17:47 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261224210611.146084-1-deepakdas.linux@gmail.com>
 <20261224210611.146084-3-deepakdas.linux@gmail.com> <DNTEJ8E5RKKO.1E0AAFDWAB8AZ@gmail.com>
In-Reply-To: <DNTEJ8E5RKKO.1E0AAFDWAB8AZ@gmail.com>
From: Deepak Das <deepakdas.linux@gmail.com>
Date: Fri, 25 Dec 2026 17:47:37 +0530
X-Gm-Features: Aa3M54rx5P8x5dRnneMFEIGFuWH-Fxp8_GAWUUgFxzMaawF4Zb56OAOmaC-e1CA
Message-ID: <CADkO9SN8Xztweg=TPOt0ziH6xFFsKOJTi30X56YQx3=KnHrM4A@mail.gmail.com>
Subject: Re: [PATCH 2/6] xen/arm: vgic: Add hardware-mapped virtual PPIs
To: =?UTF-8?Q?Gabriel_Quint=C3=A1ns_Souto?= <gabi.qs.mail@gmail.com>
Cc: xen-devel@lists.xenproject.org, 
	Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>, 
	Bertrand Marquis <bertrand.marquis@arm.com>, Michal Orzel <michal.orzel@amd.com>, 
	Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>, 
	Leonid Komarianskyi <leonid_komarianskyi@epam.com>, Daisuke Nishimura <nishimura@valinux.co.jp>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-purgate-ID: tlsNG-720697/1798201069-F359C6C6-4CB48A0A/0/0
X-purgate-type: clean
X-purgate-size: 3058
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Gabriel,

Thanks for the review. You are right on both points, and I could
reproduce both on my RK3399 board with this series.

On Fri, 25 Dec 2026 at 06:24, Gabriel Quint=C3=A1ns Souto
<gabi.qs.mail@gmail.com> wrote:
>
> Hi Deepak,
>
> On Thu Dec 24, 2026 at 10:06 PM CET, Deepak Das wrote:
> [...]
> > +    spin_lock_irqsave(&v->arch.vgic.lock, flags);
> > +    irq_to_pending(v, ppi)->desc =3D desc;
> > +    v->arch.vgic.hw_ppi_active |=3D 1U << ppi;
> > +    spin_unlock_irqrestore(&v->arch.vgic.lock, flags);
>
> From reading the code, I think the PPI can get stuck active here. desc
> is NULL until the first PPI. If the guest has the vIRQ enabled and sets i=
t
> pending through ISPENDR before that, the LR has no HW bit. If the PPI the=
n
> fires while that LR is still pending, gic_update_one_lr() only clears QUE=
UED
> and the LR stays without the HW bit. The guest's EOI does not deactivate
> the PPI, but vgic_sync_hw_ppis() clears hw_ppi_active, so nobody does.
> Other vPMU vCPUs on that pCPU, also from other domains, then get no PMU
> interrupt.
>

Yes. I used a small test module in the guest that sets the PPI pending
through GICR_ISPENDR0 before the first overflow, and then lets a
counter overflow while that LR is still pending. The LR has no HW bit,
so the guest's EOI does not deactivate the physical PPI. After that,
perf record got no more PMU interrupts on either of the two vCPUs
pinned to that pCPU.

I moved a vCPU to another pCPU while it was handling
the PMU interrupt, and taking that pCPU offline afterwards never
returned.

> Could you store the physical PPI number once at vCPU creation, instead of=
 the
> desc on each injection? Then the desc can be looked up on the current
> pCPU, which also avoids the problem below. I do that for the virtual
> timer in the new vGIC, which I'm working on. In vgic_vcpu_early_init():
>
>   if ( i =3D=3D virt_ppi )
>   {
>       irq->hw =3D true;
>       irq->hwintid =3D timer_get_irq(TIMER_VIRT_PPI);
>   }
>
> [...]
> > +static void gic_set_hw_ppi_active(const struct pending_irq *p, bool ac=
tive)
> > +{
> > +    struct irq_desc *desc =3D irq_to_desc(p->desc->irq);
> [...]
>
> This uses the desc of the current pCPU, but p->desc is still the one of
> the pCPU that took the PPI. After a migration, set_active_state() sets
> _IRQ_INPROGRESS in the new desc, and gic_update_one_lr() clears it in
> the old one after the EOI. If the PPI does not fire again on the new
> pCPU, release_irq() in patch 3 can wait for that bit forever when the pCP=
U
> goes offline.
>
Yes, I'll do that in v2. The virtual PPI will be linked to the physical
one when the vCPU is created, and the descriptor will always be looked
up on the current pCPU. If the guest sets the virtual PPI pending
itself, v2 will also make the physical PPI active before entering the
guest, so that the EOI always has an active interrupt to deactivate.

I'll send v2 after some more testing.

Regards,
Deepak

> Best regards,
> Gabriel

