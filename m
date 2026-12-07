Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3714606A326
	for <xen-devel@archiver.kernel.org>; Mon,  7 Dec 2026 10:50:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z7MdqdEe
Received: from list by lists.xenproject.org with outflank-mailman.1517160.1705922 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaWIT-0007mF-1Q; Mon, 07 Dec 2026 10:50:17 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1517160.1705922; Mon, 07 Dec 2026 10:50:17 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaWIS-0007m8-V5; Mon, 07 Dec 2026 10:50:16 +0000
Received: by outflank-mailman (input) for mailman id 1517160;
 Mon, 07 Dec 2026 10:50:15 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <xakep.amatop@gmail.com>) id 1xaWIR-0007m2-KH
 for xen-devel@lists.xenproject.org; Mon, 07 Dec 2026 10:50:15 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xaWIQ-00A8kN-PP
 for xen-devel@lists.xenproject.org; Mon, 07 Dec 2026 11:50:14 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <xakep.amatop@gmail.com>)
 id 6b168f5c-e002-0a2a0a5209dd-0a2a450ac2c4-46
 for <xen-devel@lists.xenproject.org>; Mon, 07 Dec 2026 11:50:14 +0100
Received: from [209.85.167.49] (helo=mail-lf1-f49.google.com)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <xakep.amatop@gmail.com>)
 id 6b168f66-f2d2-0a2a450a0019-d155a731e58f-3
 for <xen-devel@lists.xenproject.org>; Mon, 07 Dec 2026 11:50:14 +0100
Received: by mail-lf1-f49.google.com with SMTP id
 2adb3069b0e04-5bccecba199so2946479e87.1
 for <xen-devel@lists.xenproject.org>; Mon, 07 Dec 2026 02:50:14 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:MIME-Version"
ARC-Seal: i=1; a=rsa-sha256; t=1796640614; cv=none;
        d=google.com; s=arc-20260327;
        b=pQYLKKtcWA/n1mkLB5vp7Ifzn+hWQydYyf3Yt6UjHy9IZMM7+I9KTUv2xIy05hZl3I
         jOUGT/ETITV94VqzD6d+sDOIawaEnWh2d94pap0JVQ+kN6/Kqe1MpWjcnQ746AsVLQI7
         6Y6MwHvSlYgIWGUGQqTy/I8WYzRP/hOGRFD+6rysrNP0dTj9dyYQkSv4HoVNT1tZTZjv
         BI1cwji/QaxuGzt2hKsX26G+a52pAOFVLmicaxXcDfqQGZJuLIZPJV9VrQ/CSziXC219
         DBJemLJSAACr+vm5W0ZhgBhFfRAS1mWyj705hQ/Ce7+mo6RFDQQxh81tKBgpElDOk3db
         HxxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=TBKpqaL43cJnc5KN6IUwx9d+BfY0wJfdkcWNHzZq4P8=;
        fh=VHq6Wm2B/qspyNANs5HNVcQeCGjjvGEFTLpNnTZ06ac=;
        b=qflVeesNy5qWdNQdPk+on2Etyk4h34pNFLOK6F4psFtUwMWZDCaH7OYMKXu2k5Xstw
         ft6nuRbXdTa5Atkt3m6rFtambtTo1tiHNTjzoyVMlLnIHcXKOF+6QsVdfeaL/TB+FMI7
         sbEcty+WPwZZ6cJLK/csvcn+p0ZViYSigv9FjDDd4rP0b/nmJxOctSfTwIBHRTMfmMN1
         VrwbftDhQM7zujS+TS/+3pHrBF6V3siRk/hq91ERWA3vcYhC/S2OBEcJjAZ63XpW1E++
         /6ZcqrTJvEEoGEVeW/hLMoc/2gjMDrebjfTNuZE77ASxvJ/BUqWuTZ93f8RGugf0/2Fn
         tB5g==;
        darn=lists.xenproject.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796640614; x=1797245414; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TBKpqaL43cJnc5KN6IUwx9d+BfY0wJfdkcWNHzZq4P8=;
        b=z7MdqdEeFuDfHVmQgeVjLzXzA0I+MkcAeMg5YJGTdslOFmvms7LvGWrpvhbyXxqruf
         D+4XpBcZ9+WFrvAvxSpNzG1Wl65nG703o4RIc2PnJQcHo9D8mZpomMaWrT8KZdQ3R9UA
         YvBlnwVH1aUeQ0eUVU37EOepunF2n7dIOsoouKGln7Y2Rp4c+LdP6Tw0ZNJXBC9pneJp
         fTKofgmP7OKRk5cOSRQZIw3Hl+ybKnqpCornMXBvviY5TavLjLfmcIiGs7I4HtOLqgbD
         AgnKDiwN0uhvZq4vgv6yC3SnvEbn16cO8lvd6Re86jbOnAIPCsO1Zk9GQ5x962V3Vlpo
         vsLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796640614; x=1797245414;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TBKpqaL43cJnc5KN6IUwx9d+BfY0wJfdkcWNHzZq4P8=;
        b=kfSY8ts36idITBZeuPPJyDNm6/qEUiz/KcydRFxNj847ENY7K0mgOUuuNZJ9NcSduW
         dXC88JeqF1+tBi9t/qa0k3mnADFfq8IVcxtMo672WW2T5yDtS1DyIiusjN1XQKozke2h
         ZPBfiyV2DUusSZk0qZMBGLu27iG6URcsL46Fnqct0l+WoWeWp6BRVcDY7cXVNn2N6QSn
         yvktQrXeeBICy+mAg0YSsSTH5WmKK0sTlKrZuQKx7YAzD3/14ieqhEyR2Lemq5b7N5Wv
         ZYT7QJTg/rdGjHxYbMn0agMdW1ECWbm882u/cvPhHzKmq72DT7KRZb3qnhqQ8BgJ3+Ho
         Fnog==
X-Forwarded-Encrypted: i=1; AL+hErHIeTajdS4LZ5C+9l0O22aFGTnPkDMWPHWQCCL03K2VJqB7J0KvtxxJ/MIRL2F27r/oeOU6bNrdpug=@lists.xenproject.org
X-Gm-Message-State: AB4q+uFhilMsOzpqFafNsZHwKNd/4W+DEhSGqzvYfVEH/GonI74AetLk
	mpDsTFOiAhsR0pnzhqu3wui4YpoD3ZJcrjWR2YSAerPpv+hNIxzIYBIYApYnlgtXCsXXZBrhJPH
	iD9zOeaiMACpJlbFl67gtZKnw/Xd2/Iw=
X-Gm-Gg: AZFdTZedbvhlYAg4UOddXzbKzY2oZtnj7zSuArGAokEvwUiyZwm9RSemJ3HhaEKsllO
	m2PMmcK7JRbFGWQ/La4GHyWOHjjgIavxXl5/KtxV1YoYbbrK+jnVAXIrz8XFGaUaLD0BhdWQRgZ
	JNCBeYbKesuWYGL1eFg33rvfNIQm0sVTLJxoupoWYvKeUB8IYs3wdh4ZjzFMsTZfLgkTILHuZvC
	kZJEoBfqx8bozLEaEsF1Zb4MhxbrbQvt7Lobp68CWexzibXCczwmm/2Je8iXP5vwSq5aFmTMlDd
	qrvn2F9SPHU457EUnPs7ripZ+P87vttWztMVRZSOvIzWA1HQm+Es3VUPREhWxBj8ogtlv4rH41t
	dQAcxCnOApXonET9QwPzMKVtVRCItlPrd//QugQ==
X-Received: by 2002:a05:6512:ac1:b0:5c3:a778:9d06 with SMTP id
 2adb3069b0e04-5c3a7789ee2mr11418e87.64.1796640613810; Mon, 07 Dec 2026
 02:50:13 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261204001627.193748-1-mykola_kvach@epam.com> <037689dd-c4d6-471e-a78a-aa76b23b6755@amd.com>
In-Reply-To: <037689dd-c4d6-471e-a78a-aa76b23b6755@amd.com>
From: Mykola Kvach <xakep.amatop@gmail.com>
Date: Mon, 7 Dec 2026 12:50:02 +0200
X-Gm-Features: Aa3M54rpP5QXgosd1vIh1wLJAi3WX6FOnlsuCIQM2rfqehtpZFm-GQcqxlOfHQo
Message-ID: <CAGeoDV_CChDZTvX-D4VBm853jOvCjWac+tjMqNgShohyJbzbGQ@mail.gmail.com>
Subject: Re: [PATCH] xen/arm: vgic: ignore SGI bits in GICv2 pending-register writes
To: "Orzel, Michal" <michal.orzel@amd.com>
Cc: Mykola Kvach <Mykola_Kvach@epam.com>, 
	"xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, 
	Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>, 
	Bertrand Marquis <bertrand.marquis@arm.com>, Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-purgate-ID: tlsNG-4011c0/1796640614-4BED2CFC-734B3F24/0/0
X-purgate-type: clean
X-purgate-size: 2865
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Michal,

On Fri, Dec 4, 2026 at 9:46=E2=80=AFAM Orzel, Michal <michal.orzel@amd.com>=
 wrote:
>
>
>
> On 04-Dec-26 01:16, Mykola Kvach wrote:
> > GICv2 tracks pending SGIs per sender. Arm IHI 0048B.b sections 4.3.7
> > and 4.3.8 (see also section 2.3.8) specify that writes to the SGI bits
> > in GICD_ISPENDR0 and GICD_ICPENDR0 are ignored.
> >
> > Updating irq->pending_latch there leaves it inconsistent with the SGI
> > source mask: setting an SGI bit in GICD_ISPENDR0 queues the SGI with
> > irq->source =3D=3D 0, triggering BUG_ON(!src) in vgic_v2_populate_lr() =
and
> > crashing the hypervisor, while clearing an SGI bit in GICD_ICPENDR0
> > drops pending_latch while leaving irq->source non-zero.
> >
> > Mask the SGI bits of the first register before updating pending state.
> > PPI bits in the same access and SPI accesses retain their behaviour.
> >
> > Fixes: 4feaf88d32b8 ("ARM: new VGIC: Add PENDING registers handlers")
> > Assisted-by: Codex:gpt-6.2-astra
> > Signed-off-by: Mykola Kvach <mykola_kvach@epam.com>
> > ---
> >  xen/arch/arm/vgic/vgic-mmio.c | 14 ++++++++++++++
> >  1 file changed, 14 insertions(+)
> >
> > diff --git a/xen/arch/arm/vgic/vgic-mmio.c b/xen/arch/arm/vgic/vgic-mmi=
o.c
> > index d2bcb32cd7..86658a5e77 100644
> > --- a/xen/arch/arm/vgic/vgic-mmio.c
> > +++ b/xen/arch/arm/vgic/vgic-mmio.c
> > @@ -185,6 +185,13 @@ void vgic_mmio_write_spending(struct vcpu *vcpu,
> >      unsigned long flags;
> >      irq_desc_t *desc;
> >
> > +    /*
> > +     * In GICv2, writes to SGI bits in GICD_ISPENDR0 are ignored (Arm =
IHI
> > +     * 0048B.b, 4.3.7); use GICD_SGIR or GICD_SPENDSGIRn instead.
> Here and ...
>
> > +     */
> > +    if ( !intid && vcpu->domain->arch.vgic.version =3D=3D GIC_V2 )
> > +        val &=3D ~GENMASK(VGIC_NR_SGIS - 1, 0);
> > +
> >      for_each_set_bit ( i, val )
> >      {
> >          struct vgic_irq *irq =3D vgic_get_irq(vcpu->domain, vcpu, inti=
d + i);
> > @@ -232,6 +239,13 @@ void vgic_mmio_write_cpending(struct vcpu *vcpu,
> >      unsigned long flags;
> >      irq_desc_t *desc;
> >
> > +    /*
> > +     * In GICv2, writes to SGI bits in GICD_ICPENDR0 are ignored (Arm =
IHI
> > +     * 0048B.b, 4.3.8); use GICD_CPENDSGIRn instead.
> ... here: "use XXX instead" is advice to the guest, not something that he=
lps
> reading the emulation code. These parts can be dropped on commit, so:
> Reviewed-by: Michal Orzel <michal.orzel@amd.com>

Sounds good to me, thanks for the review!

Best regards,
Mykola

>
> ~Michal
>
> > +     */
> > +    if ( !intid && vcpu->domain->arch.vgic.version =3D=3D GIC_V2 )
> > +        val &=3D ~GENMASK(VGIC_NR_SGIS - 1, 0);
> > +
> >      for_each_set_bit ( i, val )
> >      {
> >          struct vgic_irq *irq =3D vgic_get_irq(vcpu->domain, vcpu, inti=
d + i);
>
>

