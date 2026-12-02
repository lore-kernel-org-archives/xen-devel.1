Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4905D606A31A
	for <xen-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:23:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=FrJLy7BO
Received: from list by lists.xenproject.org with outflank-mailman.1509834.1702473 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYhUU-0003TQ-DH; Wed, 02 Dec 2026 10:23:10 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1509834.1702473; Wed, 02 Dec 2026 10:23:10 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYhUU-0003TB-AC; Wed, 02 Dec 2026 10:23:10 +0000
Received: by outflank-mailman (input) for mailman id 1509834;
 Wed, 02 Dec 2026 10:23:08 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a236477761000637a@swg.vates.tech>)
 id 1xYhUS-00031j-PK
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 10:23:08 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYhUS-00AuMm-5N
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 11:23:08 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a236477761000637a@swg.vates.tech>)
 id 6b0ff17a-8faa-0a2a0a5109dd-0a2a45018b52-42
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 11:23:08 +0100
Received: from [185.255.28.34] (helo=prod-mta-13-01.swg-srv.net)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a236477761000637a@swg.vates.tech>)
 id 6b0ff18a-5bcc-0a2a45010019-b9ff1c22b199-4
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 11:23:08 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-01.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a236477761000637a.004 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Wed, 02 Dec 2026 10:23:03 +0000
Received: from localhost.localdomain
 (areims-651-1-80-194.w90-18.abo.wanadoo.fr [90.18.187.194])
 (Authenticated sender: anthony.perard)
 by mail2.vates.fr (Postfix) with ESMTPSA id 847658345F;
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
 q=dns/txt; s=selector1; bh=SeqfLRdLgX9e4qQ9tbzyXWF4LRZKpMSmlyY22Rxx7/I=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:in-reply-to:references:feedback-id;
 b=FrJLy7BOLyLBz8Toc61ZR+s75PrkI62FuXEUkzaK3tK3n/mVeLPPQZ7UJQlaUC7ok9qIS2jZN
 GH31ElhzVB49M6g+YyypXIkeH/27XEP6CAWtuq9n7nIWZX0qltX0UFCcQwZOZMRnrO0w/UzwXSE
 Ob+lTdgujE91+jQ2/HJ+oOyrJehWcBTKMOP4VIRpv5EbZ4fHtkZefOkXdf8bfE6hTAl01Gr9oR9
 L48qjXPvLmcltD8p3oUXnNLGuS6uI71/aO2KTfEKCNNet3YabAZWOLqivYUJEqeIfoi2/Thkxcm
 Eodn+yyrWhYYXOZD/aTiIBVA0tXLjKGeYJ/B3dBl5eOA==
X-Zone-Loop: 64e78209326ce3ad837f1fc96698f21a655fac7fe591
x-campaign-type: default
x-transaction-id: 9fcc2a70-25b2-48b5-b23f-cdeddc7023e0
x-swg-uid: 01-84eb45f3-527d-4956-80d9-da75ad27c87a
X-Mailer: Sweego
Message-ID:
 <1796206983.8631fc262581453bbf619ec5b2062170.1a236477761000637a@vates.tech>
x-swg-bid: 1796206983.8631fc262581453bbf619ec5b2062170.1a236477761000637a
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [PATCH v5 18/22] libxl/arm: vIOMMU: Modify the partial device
 tree for iommus
From: Anthony PERARD <anthony.perard@vates.tech>
To: Milan Djokic <milan_djokic@epam.com>
Cc: xen-devel@lists.xenproject.org, Rahul Singh <rahul.singh@arm.com>, 
 Anthony PERARD <anthony.perard@vates.tech>, Juergen Gross <jgross@suse.com>, 
 Luca Fancellu <luca.fancellu@arm.com>
In-Reply-To: <41dd6cb889d346b8c922a6cc4fee8ce69f58280c.1793726692.git.milan_djokic@epam.com>
References: <cover.1793726692.git.milan_djokic@epam.com>
 <41dd6cb889d346b8c922a6cc4fee8ce69f58280c.1793726692.git.milan_djokic@epam.com>
Date: Wed, 02 Dec 2026 11:22:49 +0100
X-BM-Disclaimer: Yes
Content-Type: multipart/alternative; boundary="-=Part.30e.775f0e4bae2c03c4.1a2364775ea.4e338f56f3f0f053=-"
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1796206982635
X-purgate-ID: tlsNG-d62444/1796206988-4E9475FD-3BDBD9EB/0/0
X-purgate-type: clean
X-purgate-size: 3682
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

---=Part.30e.775f0e4bae2c03c4.1a2364775ea.4e338f56f3f0f053=-
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi Milan,

> To configure IOMMU in guest for passthrough devices, user will need to
> copy the unmodified "iommus" property from host device tree to partial
> device tree=2E To enable the dom0 linux kernel to configure the IOMMU
> correctly replace the phandle in partial device tree with virtual
> IOMMU phandle when "iommus" property is set=2E
>=20
> Signed-off-by: Rahul Singh <rahul=2Esingh@arm=2Ecom>
> Singed-off-by: Milan Djokic <milan_djokic@epam=2Ecom>

A misspelled tag ;-)

> Reviewed-by: Luca Fancellu <luca=2Efancellu@arm=2Ecom>
>
> diff --git a/tools/libs/light/libxl_arm=2Ec b/tools/libs/light/libxl_arm=
=2Ec
> index 72b19d68af10=2E=2E0dc3789d08ea 100644
> --- a/tools/libs/light/libxl_arm=2Ec
> +++ b/tools/libs/light/libxl_arm=2Ec
> @@ -1342,6 +1342,41 @@ static int copy_partial_fdt(libxl__gc *gc, void *=
fdt, void *pfdt)
>      return 0;
>  }
> =20
> +static int modify_partial_fdt(libxl__gc *gc, void *pfdt)
> +{
> +    int nodeoff, proplen, i, r;
> +    const fdt32_t *prop;
> +    fdt32_t *prop_c;
> +
> +    nodeoff =3D fdt_path_offset(pfdt, "/passthrough");
> +    if (nodeoff < 0)
> +        return nodeoff;
> +
> +    for (nodeoff =3D fdt_first_subnode(pfdt, nodeoff);
> +         nodeoff >=3D 0;
> +         nodeoff =3D fdt_next_subnode(pfdt, nodeoff)) {
> +
> +        prop =3D fdt_getprop(pfdt, nodeoff, "iommus", &proplen);
> +        if (!prop)
> +            continue;
> +
> +        prop_c =3D libxl__zalloc(gc, proplen);
> +
> +        for (i =3D 0; i < proplen / 8; ++i) {

What happen if `proplen` isn't divisible by 8? Especially as `proplen`
is used as is in the `fdt_setprop` call below=2E

> +            prop_c[i * 2] =3D cpu_to_fdt32(GUEST_PHANDLE_VSMMUV3);
> +            prop_c[i * 2 + 1] =3D prop[i * 2 + 1];
> +        }
> +
> +        r =3D fdt_setprop(pfdt, nodeoff, "iommus", prop_c, proplen);
> +        if (r) {
> +            LOG(ERROR, "Can't set the iommus property in partial FDT");
> +            return r;
> +        }
> +    }
> +
> +    return 0;
> +}
> +
>  #else
> =20
>  static int check_partial_fdt(libxl__gc *gc, void *fdt, size_t size)
> @@ -1360,6 +1395,13 @@ static int copy_partial_fdt(libxl__gc *gc, void *=
fdt, void *pfdt)
>      return -FDT_ERR_INTERNAL;
>  }
> =20
> +static int modify_partial_fdt(libxl__gc *gc, void *pfdt)
> +{
> +    LOG(ERROR, "partial device tree not supported");
> +
> +    return ERROR_FAIL;

That's a libxl error code, not an FDT_* one=2E You could return
-FDT_ERR_INTERNAL like copy_partial_fdt() instead=2E

> +}
> +
>  #endif /* ENABLE_PARTIAL_DEVICE_TREE */
> =20
>  #define FDT_MAX_SIZE (1<<20)
> @@ -1482,8 +1524,11 @@ static int libxl__prepare_dtb(libxl__gc *gc, libx=
l_domain_config *d_config,
>          if (d_config->num_pcidevs)
>              FDT( make_vpci_node(gc, fdt, ainfo, dom) );
> =20
> -        if (info->arch_arm=2Eviommu_type =3D=3D LIBXL_VIOMMU_TYPE_SMMUV=
3)
> +        if (info->arch_arm=2Eviommu_type =3D=3D LIBXL_VIOMMU_TYPE_SMMUV=
3) {
>              FDT( make_vsmmuv3_node(gc, fdt, ainfo, dom) );
> +            if (pfdt)
> +                FDT( modify_partial_fdt(gc, pfdt) );

What happens if you call this function repeatedly? Wouldn't it be better
to call it once before the "next_resize" loop?

Thanks,


-- 
Anthony Perard | Vates XCP-ng Developer

XCP-ng & Xen Orchestra - Vate=
s solutions

web: https://vates=2Etech
---=Part.30e.775f0e4bae2c03c4.1a2364775ea.4e338f56f3f0f053=---

