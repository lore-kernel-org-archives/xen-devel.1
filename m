Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07454606A31D
	for <xen-devel@archiver.kernel.org>; Tue, 15 Dec 2026 08:53:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jJJOw3/C
Received: from list by lists.xenproject.org with outflank-mailman.1531536.1713998 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdOI8-0004ZU-0H; Tue, 15 Dec 2026 08:53:48 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1531536.1713998; Tue, 15 Dec 2026 08:53:47 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdOI7-0004ZN-TF; Tue, 15 Dec 2026 08:53:47 +0000
Received: by outflank-mailman (input) for mailman id 1531536;
 Tue, 15 Dec 2026 08:53:47 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <xakep.amatop@gmail.com>) id 1xdOI7-0004ZH-5D
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 08:53:47 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdOI6-000GCj-Al
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 09:53:46 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <xakep.amatop@gmail.com>)
 id 6b210019-8faa-0a2a0a5109dd-0a2a4501ec36-8
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 09:53:46 +0100
Received: from [209.85.208.178] (helo=mail-lj1-f178.google.com)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <xakep.amatop@gmail.com>)
 id 6b21001a-5bcc-0a2a45010019-d155d0b2b04b-3
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 09:53:46 +0100
Received: by mail-lj1-f178.google.com with SMTP id
 38308e7fff4ca-3ace304021eso4530691fa.2
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 00:53:46 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:MIME-Version"
ARC-Seal: i=1; a=rsa-sha256; t=1797324825; cv=none;
        d=google.com; s=arc-20260327;
        b=msQUt56o6FDkSCSfCwAUMaoSSnGfB1doc8oBwciNSlNE7kNimIcRi37v9iVp44TjH3
         eJV2TQn/Qd8+LnEufa1i4Qk0ndz4ZavAibmnhdSgdhpgqptE5Xe1eEQ2Es3yRY1yphxk
         n1Qd/Ntcl+tpPUsAV6DB93250iCBEZk1X+eLM68izl6jYGgIQur+4uJnATF1FHeng81E
         NAXgIjLxneuYmhH+x0Q7IAx5JxABoFhPFJk+1x+fbqN8BCDZL+BgKsjgoKTNUJ20tQVH
         H5HYastya+iTXQBvQSqmXvQftqA7LSBcXg1tPhUsoG4giK76WfLicaEVFaZD3gbkaM3Z
         2lLg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=xqLEqlLO7N/IWx7pdREZieVjlk3r1ZE7LL46O+wbMMs=;
        fh=xECv3R1h6vpa3D8L17vc9eeY/9GVym7taXGDltM39mo=;
        b=FbpmwpWDCoDEyUmlYVlZ8ey9z06s7mtk96pZ46E7pKDnIiKfTXlOmzQS+iEIF0Egkc
         sThCVv1E9mB3dxIwouJSCH6kUVG8wbCYATP1PX6DeRFhhDbq3rCVmKkzIeWzMvgVxYA7
         M7qFubiKEzNmD1um5aub74kIFX+Fo3HEXxxG0Q98VbIe69rX47UsxwOFCJUJDRvT8b2s
         qKkOsTtTRYqqvIT8i8xep40B/sm3OmWc8HsDis4rq57fI8cl3SPy2wobboXkNT0tRAw2
         vPt7FzwRWDwQ6E+KQSGSdWlRks/621t+tX3hVSeIZg2xYVfRFi7+lgxcLwDpV1StK73z
         hkWw==;
        darn=lists.xenproject.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797324825; x=1797929625; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xqLEqlLO7N/IWx7pdREZieVjlk3r1ZE7LL46O+wbMMs=;
        b=jJJOw3/C8LCGH6kDNdv9hoHcuaksxMIx3jrLox82tdLRfawbr84MLsE9Q6bx9xgyr/
         gcSmZeBFD/4zLHGponX6FqJzB1+wwvv74thWtSmze3F6ebT2PmXtOhNJaLcfUIYio2XR
         jLsbvWLOvalLI9x8RRI4XBdseY3jLZjPOhkEdWYAaLFmwRCmp8u+10M4TrS9RD8c3ce2
         emu2O/UBdpHXNuPvZAi+x9C1BGhKhJp/ivAKE1b+vYwl94UvMePjR1k6Yr/+GPbLUtPo
         sE/haJyfgtbTBxZzQxiiwJzrqWjO37a6qeUOqSVDU7x/Hb9wXvKm0lBOJhtE40x2jMOS
         2JYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797324825; x=1797929625;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xqLEqlLO7N/IWx7pdREZieVjlk3r1ZE7LL46O+wbMMs=;
        b=kNhe9IJg+uHqBHYDcJb5xh31A9bFxCtNuNCQ0PkeYqh68elQmOb4EiLhSQR14rbXS3
         FZ0++sN5gab62sX68l1fIKUN2bAmBF4dm/G6ADVpeSGdqSO9GEMTERwu5U5Gq9BHxMsR
         nwRhW/lbqlulfixmm/K5mBeRgA/mYbTSc/mmSSPQFWX1yQEy/4fg4oljrJ2kcXQU9Xzk
         Iw+rDaQK9yVEvRtbn4BRYc2rb+LimaJN8HO6h7aggdZy78ndtl7XOccjOh1ZEVHBEcFH
         MNDG0FqWr2kx9EsYfucTmRIyCRdBlZqS5BZm4cOq7l20HZzCNaJuqSHqyuEvCZ9kkvCb
         uOgw==
X-Gm-Message-State: AB4q+uE04pbxB51UBDLAS5GgZI8eHweP6MblyA3IGCTNxc93WLmRlZ5e
	9QIgwJrRfkImiZebwehYGF7Rc0M80pAu8x3O3cd50q2qMu03wQq67zkPr08fCA6RgEoEiKKR5Hl
	XONyTrJgUQYm9VhtKLU5JwRu2Q0QZA9w=
X-Gm-Gg: AZFdTZcz8dyaS0aqAbWtgXmoatbN8OH+vMGgEA8/DiVnV4je9sZ3lL/cQq5/geAu03D
	WyRxb+rtROz5bmZ7REoaiDioB9YYoQY4jrXx1i3EAB2KmGw2tWWpOsWdNMBwoW0iCvPnr+ofv0b
	eob3VVNn5lCzvADoUYbX/C66WskmM2SQXfFNzEEFmMZnfr+L6I0brl+BVYqKY7iPGn6QiMGcH33
	9BHWQ7CENCe//CliTeWQ6UHGWamRHs48dtTnK72IBTZV25D3GxU+JS6j7oQwlCOHztecI5fO5hW
	gctQj4NFrH1kleoxUGeYQBUTdogrvfvUACDE/5iW+uXr3RvNZ4ObEnql1Q+soZlkcdNhg5OYq4/
	+WKeb/47B8OH/ZVGOuCNxEZtAAOKqw0N4VaR+GgbQBg/kOiMjyqT8SElLNs+y9fw76zCbSlWBBx
	c=
X-Received: by 2002:a2e:b8c3:0:b0:3b0:3fac:36d6 with SMTP id
 38308e7fff4ca-3b875c0b653mr5619501fa.14.1797324825269; Tue, 15 Dec 2026
 00:53:45 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261204005128.236457-1-mykola_kvach@epam.com>
In-Reply-To: <20261204005128.236457-1-mykola_kvach@epam.com>
From: Mykola Kvach <xakep.amatop@gmail.com>
Date: Tue, 15 Dec 2026 10:53:33 +0200
X-Gm-Features: Aa3M54rXt-2ZQ7rdO7YB1h1sVWZthARXv4tRPNJ41CkUib_VMizxJZdyIOvILgo
Message-ID: <CAGeoDV8v9JoGoJPUZUFKMyCzMCLL72jJnCiCEsBW2r2r+dAsiA@mail.gmail.com>
Subject: Re: [PATCH] xen/arm: vgic: fix INTID calculation in GICv2 SGIPENDR handlers
To: Mykola Kvach <Mykola_Kvach@epam.com>
Cc: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, 
	Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>, 
	Bertrand Marquis <bertrand.marquis@arm.com>, Michal Orzel <michal.orzel@amd.com>, 
	Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-purgate-ID: tlsNG-d62444/1797324826-4ED415FD-325D0571/0/0
X-purgate-type: clean
X-purgate-size: 2925
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi all,

Gentle ping.

Could one of the Arm maintainers please review this patch?

Best regards,
Mykola


On Fri, Dec 4, 2026 at 2:52=E2=80=AFAM Mykola Kvach <Mykola_Kvach@epam.com>=
 wrote:
>
> GICD_CPENDSGIR (0xf10) and GICD_SPENDSGIR (0xf20) are 16-byte aligned
> regions for SGIs 0..15. However, vgic_mmio_read_sgipend(),
> vgic_mmio_write_sgipendc(), and vgic_mmio_write_sgipends() use
> VGIC_ADDR_TO_INTID(addr, 8), which masks addr with 0x3ff. Because addr
> is a full guest physical address, this gives INTIDs 784..815 instead
> of 0..15.
>
> As a result, any guest access hits ASSERT(intid < VGIC_NR_SGIS) in
> debug builds, or accesses wrong or out-of-bounds entries in
> d->arch.vgic.spis[] in release builds.
>
> Mask addr with 0x0fU instead (as in Linux KVM) and check
> intid + len <=3D VGIC_NR_SGIS in the assertions.
>
> Fixes: a11452f2d330 ("ARM: new VGIC: Add SGIPENDR register handlers")
> Assisted-by: Antigravity:gemini-4-neon
> Signed-off-by: Mykola Kvach <mykola_kvach@epam.com>
> ---
>  xen/arch/arm/vgic/vgic-mmio-v2.c | 12 ++++++------
>  1 file changed, 6 insertions(+), 6 deletions(-)
>
> diff --git a/xen/arch/arm/vgic/vgic-mmio-v2.c b/xen/arch/arm/vgic/vgic-mm=
io-v2.c
> index fc04741ca1..c1bf7da04d 100644
> --- a/xen/arch/arm/vgic/vgic-mmio-v2.c
> +++ b/xen/arch/arm/vgic/vgic-mmio-v2.c
> @@ -183,11 +183,11 @@ static void vgic_mmio_write_target(struct vcpu *vcp=
u,
>  static unsigned long vgic_mmio_read_sgipend(struct vcpu *vcpu,
>                                              paddr_t addr, unsigned int l=
en)
>  {
> -    uint32_t intid =3D VGIC_ADDR_TO_INTID(addr, 8);
> +    uint32_t intid =3D addr & 0x0fU;
>      uint32_t val =3D 0;
>      unsigned int i;
>
> -    ASSERT(intid < VGIC_NR_SGIS);
> +    ASSERT(intid + len <=3D VGIC_NR_SGIS);
>
>      for ( i =3D 0; i < len; i++ )
>      {
> @@ -205,11 +205,11 @@ static void vgic_mmio_write_sgipendc(struct vcpu *v=
cpu,
>                                       paddr_t addr, unsigned int len,
>                                       unsigned long val)
>  {
> -    uint32_t intid =3D VGIC_ADDR_TO_INTID(addr, 8);
> +    uint32_t intid =3D addr & 0x0fU;
>      unsigned int i;
>      unsigned long flags;
>
> -    ASSERT(intid < VGIC_NR_SGIS);
> +    ASSERT(intid + len <=3D VGIC_NR_SGIS);
>
>      for ( i =3D 0; i < len; i++ )
>      {
> @@ -230,11 +230,11 @@ static void vgic_mmio_write_sgipends(struct vcpu *v=
cpu,
>                                       paddr_t addr, unsigned int len,
>                                       unsigned long val)
>  {
> -    uint32_t intid =3D VGIC_ADDR_TO_INTID(addr, 8);
> +    uint32_t intid =3D addr & 0x0fU;
>      unsigned int i;
>      unsigned long flags;
>
> -    ASSERT(intid < VGIC_NR_SGIS);
> +    ASSERT(intid + len <=3D VGIC_NR_SGIS);
>
>      for ( i =3D 0; i < len; i++ )
>      {
> --
> 2.53.0

