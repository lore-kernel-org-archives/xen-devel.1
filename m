Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E88C0606A31A
	for <xen-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:23:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=o49XoZnd
Received: from list by lists.xenproject.org with outflank-mailman.1509835.1702484 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYhUV-0003iC-SD; Wed, 02 Dec 2026 10:23:11 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1509835.1702484; Wed, 02 Dec 2026 10:23:11 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYhUV-0003i0-Nk; Wed, 02 Dec 2026 10:23:11 +0000
Received: by outflank-mailman (input) for mailman id 1509835;
 Wed, 02 Dec 2026 10:23:10 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2364778b2000637a@swg.vates.tech>)
 id 1xYhUU-0003TN-Ha
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 10:23:10 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYhUT-009ib9-U1
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 11:23:09 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2364778b2000637a@swg.vates.tech>)
 id 6b0ff18c-2eae-0a2a0a5409dd-0a2a4507870e-4
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 11:23:09 +0100
Received: from [185.255.28.35] (helo=prod-mta-13-02.swg-srv.net)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2364778b2000637a@swg.vates.tech>)
 id 6b0ff18b-b4ea-0a2a45070019-b9ff1c239047-4
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 11:23:09 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-02.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a2364778b2000637a.008 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Wed, 02 Dec 2026 10:23:03 +0000
Received: from localhost.localdomain
 (areims-651-1-80-194.w90-18.abo.wanadoo.fr [90.18.187.194])
 (Authenticated sender: anthony.perard)
 by mail2.vates.fr (Postfix) with ESMTPSA id B642683461;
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
 q=dns/txt; s=selector1; bh=oGPUcuG61mhTNr2mg1FferoO5uZMz2d5VwXtUJa1H4E=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:in-reply-to:references:feedback-id;
 b=o49XoZndKg+Ts6JhAK2qOFZ6xEf/ha0+46UkYtZzugYbvaSQ3bMY/GG7aXwNwzJQBR5L2XdLp
 VUyGNETK9OL1sZ79lgzzaBXxUgnq7kHbbe233hEOKcNUcSHlez0XhCgdFI8eXru6y6EV32zsZpj
 zPZkK6pWoVPQNIsKwRsxytMSNShS1G938oqvt2bCQ0AuHMsVEPucJeYOxCrVtCJn5/GmIUWjDfg
 ljSsCuSIRw1qiRjs4zWhBZqvNL/v32wDJgOQeuOyT7AzSDTBQSYiAcvx7wgByYoypoDp59smybC
 9b7lPBJYYdq0z2SN3B/OIqVu2XCIyAftzQYX7NHggMug==
X-Zone-Loop: b03054c3ef83eca42f8bb067c43b809a8544f5641924
x-campaign-type: default
x-transaction-id: b4fd73b0-4c56-4b97-9a8e-1f7affc15136
x-swg-uid: 01-089b171d-46b7-41a6-b83b-a3c81a64b8dc
X-Mailer: Sweego
Message-ID:
 <1796206983.8631fc262581453bbf619ec5b2062170.1a2364778b2000637a@vates.tech>
x-swg-bid: 1796206983.8631fc262581453bbf619ec5b2062170.1a2364778b2000637a
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [PATCH v5 21/22] libxl/arm: Introduce domctl command for IOMMU
 vSID mapping
From: Anthony PERARD <anthony.perard@vates.tech>
To: Milan Djokic <milan_djokic@epam.com>
Cc: xen-devel@lists.xenproject.org, 
 Anthony PERARD <anthony.perard@vates.tech>, Juergen Gross <jgross@suse.com>, 
 Andrew Cooper <andrew.cooper3@citrix.com>, 
 Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jbeulich@suse.com>, 
 Julien Grall <julien@xen.org>, 
 =?utf-8?q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>, 
 Stefano Stabellini <sstabellini@kernel.org>, 
 Bertrand Marquis <bertrand.marquis@arm.com>, 
 Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>, 
 "Daniel P. Smith" <dpsmith@apertussolutions.com>
In-Reply-To: <ee5fcdb5f74ab0c367e3006310b556bc4f5250da.1793726692.git.milan_djokic@epam.com>
References: <cover.1793726692.git.milan_djokic@epam.com>
 <ee5fcdb5f74ab0c367e3006310b556bc4f5250da.1793726692.git.milan_djokic@epam.com>
Date: Wed, 02 Dec 2026 11:22:49 +0100
X-BM-Disclaimer: Yes
Content-Type: multipart/alternative; boundary="-=Part.30f.362b050d61c822f8.1a23647770d.2b9e9f56925a2c9f=-"
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1796206982926
X-purgate-ID: tlsNG-ef75cf/1796206989-A74D3AE4-7E26B68D/0/0
X-purgate-type: clean
X-purgate-size: 8754
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

---=Part.30f.362b050d61c822f8.1a23647770d.2b9e9f56925a2c9f=-
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi Milan,

> diff --git a/tools/libs/ctrl/xc_domain=2Ec b/tools/libs/ctrl/xc_domain=
=2Ec
> index 94cfab0fa173=2E=2E0bd3e45fbd5a 100644
> --- a/tools/libs/ctrl/xc_domain=2Ec
> +++ b/tools/libs/ctrl/xc_domain=2Ec
> @@ -2222,6 +2222,31 @@ int xc_domain_set_llc_colors(xc_interface *xch, u=
int32_t domid,
> =20
>      return ret;
>  }
> +
> +int xc_domain_viommu_allocate_vsid_range(xc_interface *xch,
> +                                         uint32_t domid,
> +                                         uint16_t nr_sids,
> +                                         uint32_t first_psid,
> +                                         uint32_t phandle,
> +                                         uint32_t *first_vsid)
> +{
> +    int err;
> +    struct xen_domctl domctl =3D {};
> +
> +    domctl=2Ecmd =3D XEN_DOMCTL_viommu_alloc_vsid_range;
> +    domctl=2Edomain =3D domid;
> +    domctl=2Eu=2Eviommu_alloc_vsid_range=2Efirst_psid =3D first_psid;
> +    domctl=2Eu=2Eviommu_alloc_vsid_range=2Ephandle =3D phandle;
> +    domctl=2Eu=2Eviommu_alloc_vsid_range=2Enr_sids =3D nr_sids;

Nit: you could initialise the struct with less repetition, I know it's
not common in this file, but it's common enough in libxenctrl, and I
hope you agree the result looks better:

    struct xen_domctl domctl =3D {
        =2Ecmd =3D XEN_DOMCTL_viommu_alloc_vsid_range,
        =2Edomain =3D domid,
        =2Eu=2Eviommu_alloc_vsid_range =3D {
            =2Efirst_psid =3D first_psid,
            =2Ephandle =3D phandle,
            =2Enr_sids =3D nr_sids,
        },
    };

> diff --git a/tools/libs/light/libxl_arm=2Ec b/tools/libs/light/libxl_arm=
=2Ec
> index 0dc3789d08ea=2E=2Ec1e41ed7fedf 100644
> --- a/tools/libs/light/libxl_arm=2Ec
> +++ b/tools/libs/light/libxl_arm=2Ec
> @@ -1342,11 +1342,101 @@ static int copy_partial_fdt(libxl__gc *gc, void=
 *fdt, void *pfdt)
>      return 0;
>  }
> =20
> -static int modify_partial_fdt(libxl__gc *gc, void *pfdt)
> +/*
> + * Store virtualized 'iommus' properties for every node attached to IOM=
MU
> + * and passthroughed to guest=2E
> + * Used as a lookup table for mapping <phandle pSID> -> <vhandle vSID>
> + */
> +struct viommu_stream {
> +    XEN_LIST_ENTRY(struct viommu_stream) entry;
> +    char path[128];          /* DT path, stable across resizes */
> +    uint32_t domid;
> +    fdt32_t *iommus;         /* fully virtualized iommus property */
> +};
> +
> +static XEN_LIST_HEAD(, struct viommu_stream) viommu_stream_list;
> +
> +/*
> + * Helper function which creates mapping of dt node to
> + * to virtualized 'iommus' property
> + * Mappings stored in a global 'viommu_stream_list' to
> + * make it reusable for every fdt resize

The `viommu_stream_list` isn't needed=2E You can call
`viommu_modify_partial_fdt() on the user-provided device tree before
even starting to generate an FDT for the guest=2E That way,
`viommu_stream_list()` will only be called once=2E

> + */
> +static int viommu_get_stream(libxl__gc *gc,
> +                             uint32_t domid,
> +                             const fdt32_t *prop,
> +                             int proplen,
> +                             const char* path, fdt32_t **iommus)
>  {
> -    int nodeoff, proplen, i, r;
> +    int i, r;
> +    uint32_t vsid, psid, phandle;
> +    struct viommu_stream *viommu_stream;
> +
> +    /* Lookup if stream for target device is already allocated */
> +    XEN_LIST_FOREACH(viommu_stream, &viommu_stream_list, entry)
> +    {
> +        if (!strcmp(viommu_stream->path, path) &&
> +            viommu_stream->domid =3D=3D domid) {
> +            *iommus =3D viommu_stream->iommus;
> +            return 0;
> +        }
> +    }
> +
> +    /* Allocate new viommu stream */
> +    viommu_stream =3D malloc(sizeof(struct viommu_stream));
> +    if (!viommu_stream)
> +        return ERROR_NOMEM;

For better or for worse, we don't really do this dance of checking for
allocation failure in libxl=2E Instead, we crash the application=2E

So, could you use the libxl helpers for allocation? That is,
libxl__malloc() or here libxl__zalloc() which can also replace the
memset()=2E You can use `NOGC` instead of `gc` if you really need the
allocation to stick around after libxl is done with the domain creation=2E

> +    memset(viommu_stream, 0, sizeof(struct viommu_stream));
> +    viommu_stream->iommus =3D malloc(proplen);
> +    if (!viommu_stream->iommus) {
> +        free(viommu_stream);
> +        return ERROR_NOMEM;
> +    }
> +    memset(viommu_stream->iommus, 0, proplen);
> +
> +    LOG(DEBUG, "Creating vIOMMU stream for device %s",

Use LOGD() to add the domain id, since it's known to the function=2E

> +        path);
> +
> +    /*
> +     * Virtualize device "iommus" property
> +     * (replace pIOMMU with vIOMMU phandle and pSIDs with mapped vSIDs)
> +     */
> +    for (i =3D 0; i < proplen / 8; ++i) {
> +        /* Allocate new vSID mapped to pSID and physical IOMMU */
> +        phandle =3D fdt32_to_cpu(prop[i * 2]);
> +        psid =3D fdt32_to_cpu(prop[i * 2 + 1]);
> +        r =3D xc_domain_viommu_allocate_vsid_range(CTX->xch, domid, 1, =
psid,
> +                                                 phandle, &vsid);
> +        if (r) {
> +            LOG(ERROR, "Can't allocate new vSID/vRID for guest IOMMU de=
vice");

Use `LOGE` instead, which print `errno` in addition=2E And since you know
the domain id, you can even use `LOGED` to also print the dom id
associated with the error=2E

> +            free(viommu_stream->iommus);
> +            free(viommu_stream);
> +            return r;
> +        }
> +        viommu_stream->iommus[i * 2] =3D cpu_to_fdt32(GUEST_PHANDLE_VSM=
MUV3);
> +        viommu_stream->iommus[i * 2 + 1] =3D cpu_to_fdt32(vsid);
> +        LOG(DEBUG, "Mapped vSID: %u to pSID: %u", vsid, psid);
> +    }
> +
> +    strcpy(viommu_stream->path, path);
> +    viommu_stream->domid =3D domid;
> +    *iommus =3D viommu_stream->iommus;
> +
> +    XEN_LIST_INSERT_HEAD(&viommu_stream_list, viommu_stream, entry);
> +
> +    return 0;
> +}
> +
> +/*
> + * Used to update partial fdt when vIOMMU is enabled
> + * Maps dt properties of IOMMU devices to virtual IOMMU
> + */
> +static int viommu_modify_partial_fdt(libxl__gc *gc, void *pfdt, uint32_=
t domid)
> +{
> +    int nodeoff, proplen, r;
>      const fdt32_t *prop;
>      fdt32_t *prop_c;
> +    char path[128];
> =20
>      nodeoff =3D fdt_path_offset(pfdt, "/passthrough");
>      if (nodeoff < 0)
> @@ -1360,11 +1450,16 @@ static int modify_partial_fdt(libxl__gc *gc, voi=
d *pfdt)
>          if (!prop)
>              continue;
> =20
> -        prop_c =3D libxl__zalloc(gc, proplen);
> +        r =3D fdt_get_path(pfdt, nodeoff, path, sizeof(path));
> +        if ( r < 0 ) {
> +            LOG(ERROR, "Can't get passthrough node path");

You may want to print `r` to have at least some kind of information
about why fdt_get_path() failed=2E It would be even better if there's a
function in fdt that can transform the value in `r` into an error
message=2E

> +            return r;
> +        }
> =20
> -        for (i =3D 0; i < proplen / 8; ++i) {
> -            prop_c[i * 2] =3D cpu_to_fdt32(GUEST_PHANDLE_VSMMUV3);
> -            prop_c[i * 2 + 1] =3D prop[i * 2 + 1];
> +        r =3D viommu_get_stream(gc, domid, prop, proplen, path, &prop_c=
);
> +        if (r) {
> +            LOG(ERROR, "Can't get viommu stream");
> +            return r;
>          }
> =20
>          r =3D fdt_setprop(pfdt, nodeoff, "iommus", prop_c, proplen);
> @@ -1376,7 +1471,6 @@ static int modify_partial_fdt(libxl__gc *gc, void =
*pfdt)
> =20
>      return 0;
>  }
> -

Nit: could you keep that empty line?

>  #else
> =20
>  static int check_partial_fdt(libxl__gc *gc, void *fdt, size_t size)
> @@ -1395,7 +1489,7 @@ static int copy_partial_fdt(libxl__gc *gc, void *f=
dt, void *pfdt)
>      return -FDT_ERR_INTERNAL;
>  }
> =20
> -static int modify_partial_fdt(libxl__gc *gc, void *pfdt)
> +static int viommu_modify_partial_fdt(libxl__gc *gc, void *pfdt, uint32_=
t domid)

Could you change the function name in the previous patch? That would be
better than renaming the same function multiple time throughout the
series=2E

Thanks,


-- 
Anthony Perard | Vates XCP-ng Developer

XCP-ng & Xen Orchestra - Vate=
s solutions

web: https://vates=2Etech
---=Part.30f.362b050d61c822f8.1a23647770d.2b9e9f56925a2c9f=---

