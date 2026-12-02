Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F84B606A333
	for <xen-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:23:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=DQoZBPlq
Received: from list by lists.xenproject.org with outflank-mailman.1509833.1702460 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYhUT-000351-9o; Wed, 02 Dec 2026 10:23:09 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1509833.1702460; Wed, 02 Dec 2026 10:23:09 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYhUT-00034Q-3d; Wed, 02 Dec 2026 10:23:09 +0000
Received: by outflank-mailman (input) for mailman id 1509833;
 Wed, 02 Dec 2026 10:23:08 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a236477695000637a@swg.vates.tech>)
 id 1xYhUS-0002ry-2S
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 10:23:08 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYhUR-009idt-F4
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 11:23:07 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a236477695000637a@swg.vates.tech>)
 id 6b0ff17e-e002-0a2a0a5209dd-0a2a45078f68-46
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 11:23:07 +0100
Received: from [185.255.28.35] (helo=prod-mta-13-02.swg-srv.net)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a236477695000637a@swg.vates.tech>)
 id 6b0ff18b-b4ea-0a2a45070019-b9ff1c239047-3
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 11:23:07 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-02.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a236477695000637a.007 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Wed, 02 Dec 2026 10:23:02 +0000
Received: from localhost.localdomain
 (areims-651-1-80-194.w90-18.abo.wanadoo.fr [90.18.187.194])
 (Authenticated sender: anthony.perard)
 by mail2.vates.fr (Postfix) with ESMTPSA id 30ABB83457;
 Wed,  2 Dec 2026 11:23:02 +0100 (CET)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=vates.tech header.i="@vates.tech" header.h="From:Subject:Date:Message-ID:To:Cc:MIME-Version:Content-Type:In-Reply-To:References:Feedback-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vates.tech;
 q=dns/txt; s=selector1; bh=xah9wkqUPHniCIS41nB8DRFtUap6RLm3OrGH2ueEQOc=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:in-reply-to:references:feedback-id;
 b=DQoZBPlqBC7GQgDv6yR0vgQRBO/b929h9rxW1Q8XW/RsC12dvnlCPfRGxovF5BCLxiYX11zGb
 eY2yDZrgnz3Qjxk61ZyG197u4mcmKxmYjrD+BfllSmEAUasufKOv4Qtd8KubyX9K2uiFJ/UB71W
 hils0PFMwUtdDOXxTHxjZhfyytZtB+eK/20ZZBHZUcoARWbWeITC7UdB0kYAhTKe7XV6rv+gyn8
 7wpbAflHDnz7gZklcTIONF8lYgfod3bvqh1h/sXO6gdqOrpcocajFYQxYE/6MGq16Kz9dj5905Q
 udjV6xibS/EqP5mmBWdcG8O5i1nVDtLN81QbGGusUjSw==
X-Zone-Loop: f31f3436cc618110d990acef206323af726db3a64a4e
x-campaign-type: default
x-transaction-id: 16357bd2-5e60-465f-bc06-0e99da160170
x-swg-uid: 01-c66cef43-a79b-4f2b-b403-75161fa0cae3
X-Mailer: Sweego
Message-ID:
 <1796206982.8631fc262581453bbf619ec5b2062170.1a236477695000637a@vates.tech>
x-swg-bid: 1796206982.8631fc262581453bbf619ec5b2062170.1a236477695000637a
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [PATCH v5 16/22] xen/arm: vsmmuv3: Insert vIRQ properties into
 vIOMMU device tree node
From: Anthony PERARD <anthony.perard@vates.tech>
To: Milan Djokic <milan_djokic@epam.com>
Cc: xen-devel@lists.xenproject.org, Rahul Singh <rahul.singh@arm.com>, 
 Anthony PERARD <anthony.perard@vates.tech>, Juergen Gross <jgross@suse.com>, 
 Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>, 
 Bertrand Marquis <bertrand.marquis@arm.com>, 
 Michal Orzel <michal.orzel@amd.com>, 
 Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
In-Reply-To: <cf1f3be236c99fa0a0ed1b25f9e580a0be3c411f.1793726692.git.milan_djokic@epam.com>
References: <cover.1793726692.git.milan_djokic@epam.com>
 <cf1f3be236c99fa0a0ed1b25f9e580a0be3c411f.1793726692.git.milan_djokic@epam.com>
Date: Wed, 02 Dec 2026 11:22:49 +0100
X-BM-Disclaimer: Yes
Content-Type: multipart/alternative; boundary="-=Part.30d.78b0fb0de4ec7859.1a2364774c4.dfd03ed799b5a190=-"
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1796206982340
X-purgate-ID: tlsNG-ef75cf/1796206987-A6CDFAE4-83D20F0A/0/0
X-purgate-type: clean
X-purgate-size: 3865
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

---=Part.30d.78b0fb0de4ec7859.1a2364774c4.dfd03ed799b5a190=-
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi Milan,

> Insert vIRQ properties for event queue and GERROR handling into the
> emulated IOMMU device tree node for dom0less and libxl guests=2E
>=20
> Signed-off-by: Rahul Singh <rahul=2Esingh@arm=2Ecom>
> Signed-off-by: Milan Djokic <milan_djokic@epam=2Ecom>
>
> diff --git a/tools/libs/light/libxl_arm=2Ec b/tools/libs/light/libxl_arm=
=2Ec
> index bbcc989284df=2E=2E72b19d68af10 100644
> --- a/tools/libs/light/libxl_arm=2Ec
> +++ b/tools/libs/light/libxl_arm=2Ec
> @@ -86,8 +86,8 @@ int libxl__arch_domain_prepare_config(libxl__gc *gc,
>  {
>      uint32_t nr_spis =3D 0, cfg_nr_spis =3D d_config->b_info=2Earch_arm=
=2Enr_spis;
>      unsigned int i;
> -    uint32_t vuart_irq, virtio_irq =3D 0;
> -    bool vuart_enabled =3D false, virtio_enabled =3D false;
> +    uint32_t vuart_irq, virtio_irq =3D 0, vsmmu_irq =3D 0;
> +    bool vuart_enabled =3D false, virtio_enabled =3D false, vsmmu_enabl=
ed =3D false;

Could you add the new variable on a new line instead?
Having many variable defined on the same line is just hard to read, and
even more when some are initialized and not other=2E

>      uint64_t virtio_mmio_base =3D GUEST_VIRTIO_MMIO_BASE;
>      uint32_t virtio_mmio_irq =3D GUEST_VIRTIO_MMIO_SPI_FIRST;
>      int rc;
> @@ -97,11 +97,21 @@ int libxl__arch_domain_prepare_config(libxl__gc *gc,
>       * of SPI VIRQ for pl011=2E
>       */
>      if (d_config->b_info=2Earch_arm=2Evuart =3D=3D LIBXL_VUART_TYPE_SBS=
A_UART) {
> -        nr_spis +=3D (GUEST_VPL011_SPI - 32) + 1;
>          vuart_irq =3D GUEST_VPL011_SPI;
> +        nr_spis =3D max(nr_spis, vuart_irq - 32 + 1);

Why is this changed? The comment say to "increment" the number of SPI,
but with max() the value isn't increased anymore=2E The fact that
`nr_spis` is currently `0` is irrelevant=2E

>          vuart_enabled =3D true;
>      }
> =20
> +    /*
> +     * If smmuv3 viommu is enabled then increment the nr_spis to allow
> +     * allocation of SPI VIRQ for VSMMU=2E
> +     */
> +    if (d_config->b_info=2Earch_arm=2Eviommu_type =3D=3D LIBXL_VIOMMU_T=
YPE_SMMUV3) {
> +        vsmmu_irq =3D GUEST_VSMMU_SPI;
> +        nr_spis =3D max(nr_spis, vsmmu_irq - 32 + 1);

Here again, the code say `max()` the comment say `+=3D`=2E

> +        vsmmu_enabled =3D true;
> +    }
> +
>      for (i =3D 0; i < d_config->num_disks; i++) {
>          libxl_device_disk *disk =3D &d_config->disks[i];
> =20
> @@ -170,6 +180,11 @@ int libxl__arch_domain_prepare_config(libxl__gc *gc=
,
>              return ERROR_FAIL;
>          }
> =20
> +        if (vsmmu_enabled && irq =3D=3D vsmmu_irq) {
> +            LOG(ERROR, "Physical IRQ %u conflicting with vSMMUv3 SPI\n"=
, irq);

No need for newline "\n" with `LOG()`=2E

> diff --git a/xen/arch/arm/dom0less-build=2Ec b/xen/arch/arm/dom0less-bui=
ld=2Ec
> index 6bd705102f09=2E=2E9e519ff3da94 100644
> --- a/xen/arch/arm/dom0less-build=2Ec
> +++ b/xen/arch/arm/dom0less-build=2Ec
> @@ -256,6 +257,22 @@ static int __init make_vsmmuv3_node(const struct ke=
rnel_info *kinfo)
>      if ( res )
>          return res;
> =20
> +    res =3D fdt_property_string(fdt, "interrupt-names", "combined");
> +    if ( res )
> +        return res;
> +
> +    set_interrupt(intr, GUEST_VSMMU_SPI, 0xf, DT_IRQ_TYPE_LEVEL_HIGH);
> +
> +    res =3D fdt_property(kinfo->fdt, "interrupts",

There's `fdt` local variable that you can use instead of `kinfo->fdt`,
like every other call in the function=2E

Thanks,


-- 
Anthony Perard | Vates XCP-ng Developer

XCP-ng & Xen Orchestra - Vate=
s solutions

web: https://vates=2Etech
---=Part.30d.78b0fb0de4ec7859.1a2364774c4.dfd03ed799b5a190=---

