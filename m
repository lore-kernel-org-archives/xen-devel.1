Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EED61606A330
	for <xen-devel@archiver.kernel.org>; Thu,  3 Dec 2026 16:54:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=e3/Q/d80
Received: from list by lists.xenproject.org with outflank-mailman.1512757.1704710 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZA4E-00033H-3A; Thu, 03 Dec 2026 16:53:58 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1512757.1704710; Thu, 03 Dec 2026 16:53:58 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZA4E-000336-0U; Thu, 03 Dec 2026 16:53:58 +0000
Received: by outflank-mailman (input) for mailman id 1512757;
 Thu, 03 Dec 2026 16:53:57 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a23cd3a147000c7df@swg.vates.tech>)
 id 1xZA4C-0002xx-SL
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 16:53:56 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZA4C-00DBER-8S
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 17:53:56 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a23cd3a147000c7df@swg.vates.tech>)
 id 6b119ea0-bab6-0a2a0a5309dd-0a2a450ce6ce-12
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 17:53:56 +0100
Received: from [185.255.28.35] (helo=prod-mta-13-02.swg-srv.net)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a23cd3a147000c7df@swg.vates.tech>)
 id 6b119ea0-f479-0a2a450c0019-b9ff1c23b0a5-5
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 17:53:56 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-02.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a23cd3a147000c7df.007 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Thu, 03 Dec 2026 16:53:52 +0000
Received: from localhost.localdomain
 (areims-651-1-80-194.w90-18.abo.wanadoo.fr [90.18.187.194])
 (Authenticated sender: anthony.perard)
 by mail2.vates.fr (Postfix) with ESMTPSA id 3B8AE834FF;
 Thu,  3 Dec 2026 17:53:51 +0100 (CET)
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
 q=dns/txt; s=selector1; bh=VuDfOFOobjlZmfPWgifykTpAkXJpHGKsx7X0jdRT5pU=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:in-reply-to:references:feedback-id;
 b=e3/Q/d80jvdyD/H6PJWg+yf73JWXoJL5XSsAfctLAvoyH9JjGB3bu0KfwNXXCeeU8iYon05zN
 2eaPDve5VRyYEG84yzULjWRwJ4ndf2WsYl8WIHJxmIdQpEe5rZhSvDdOMUBscQD1cOFuaGsWgay
 qXTC2cAKhlNPUxjiLWz7RN+qDimvRVaEvW9vZPDYnvUyGJAJHNqjgriRqF73R6nZ4iDyXaeT9d3
 +zs0Oct9+9DnYbNe94tH0LFF0lNFguceelaNLL+0mDFY76klEotsUfSeqg57hbNjvJP9YqR+GwX
 YeI/wYxw37ZwyvURBP4QKFBpZHalbBfLl1rmm1IVKzpA==
X-Zone-Loop: 08eb656f9d31a97c25877a2a85bf0c83581d63f97b01
x-campaign-type: default
x-transaction-id: 78b2f05b-452c-4ccf-a233-056fb1031449
x-swg-uid: 01-5c883958-5431-4561-8bbc-3a384c205edd
X-Mailer: Sweego
Message-ID:
 <1796316832.8631fc262581453bbf619ec5b2062170.1a23cd3a147000c7df@vates.tech>
x-swg-bid: 1796316832.8631fc262581453bbf619ec5b2062170.1a23cd3a147000c7df
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [PATCH 4/4] libxl: Add emulated TPM support on ARM
From: Anthony PERARD <anthony.perard@vates.tech>
To: Jason Andryuk <jason.andryuk@amd.com>
Cc: xen-devel@lists.xenproject.org, 
 Stefano Stabellini <stefano.stabellini@amd.com>, 
 Anthony PERARD <anthony.perard@vates.tech>, Juergen Gross <jgross@suse.com>, 
 Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>, 
 Bertrand Marquis <bertrand.marquis@arm.com>, 
 Michal Orzel <michal.orzel@amd.com>, 
 Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>, 
 Stefano Stabellini <stefano.stabellini@xilinx.com>
In-Reply-To: <20261106231526.482418-5-jason.andryuk@amd.com>
References: <20261106231526.482418-1-jason.andryuk@amd.com>
 <20261106231526.482418-5-jason.andryuk@amd.com>
Date: Thu, 03 Dec 2026 17:53:44 +0100
X-BM-Disclaimer: Yes
Content-Type: multipart/alternative; boundary="-=Part.3a9.53af08f1587c65a7.1a23cd39ea8.14733d08c080289c=-"
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1796316831401
X-purgate-ID: tlsNG-d25034/1796316836-51D34A5B-BA8E19C8/0/0
X-purgate-type: clean
X-purgate-size: 4771
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

---=Part.3a9.53af08f1587c65a7.1a23cd39ea8.14733d08c080289c=-
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi Jason,

> QEMU's ARM "xenpvh" machine runs as an IOREQ server and, when given a
> "tpm-base-addr" machine property, instantiates a TPM TIS sysbus device
> at that address connected to the "tpm0" TPM backend=2E  Hook the existin=
g

Could you add a comment in the code about "tpm0"? To me, "tpm0" in the
previous patch is just a random string internal to libxl, which could be
change=2E

> tpm_* configuration up to it so ARM guests can use an swtpm-backed TPM=
=2E
>=20
> Reserve GUEST_TPM_BASE/GUEST_TPM_SIZE in the ARM guest memory map and
> add a "tcg,tpm-tis-mmio" node to the guest device tree when a TPM
> version is configured=2E  The xenpvh machine has no CRB device, so TIS i=
s
> the default and only interface allowed for both TPM 1=2E2 and 2=2E0=2E
>=20
> Add libxl__arch_pv_pvh_machinearg() returning the QEMU -machine argument
> for a PV/PVH guest=2E  x86 returns plain "xenpv", while ARM uses "xenpvh=
"

"xenpv" and "xenpvh" aren't equivalent machine=2E And, they aren't arch
specific=2E Both exist on both x86 and ARM and have different purpose=2E
I think all the PV backend are only available on "xenpv", and are
missing on "xenpvh"=2E Feel free to check and tell me I'm wrong, as I'm
not completely certain=2E

> and appends tpm-base-addr when a TPM is configured=2E  uint64_t tpm_base
> in ARM's libxl__arch_pvh_machinearg() is to allow PRIx64 to print the
> value=2E  Otherwise the ull argument mismatches PRIx64's %lx format=2E
>=20
> libxl__arch_pv_pvh_machinearg() also handles PV guests=2E  This keeps th=
e
> extra_pv handling identical between PV and PVH guests=2E
>=20
> Signed-off-by: Stefano Stabellini <stefano=2Estabellini@xilinx=2Ecom>
> [ Merge ARM parts with new libxl_dm implementation=2E ]
> Signed-off-by: Jason Andryuk <jason=2Eandryuk@amd=2Ecom>
>
> diff --git a/docs/man/xl=2Ecfg=2E5=2Epod=2Ein b/docs/man/xl=2Ecfg=2E5=2E=
pod=2Ein
> index c12d2dc4db89=2E=2Ee5952d7e27c6 100644
> --- a/docs/man/xl=2Ecfg=2E5=2Epod=2Ein
> +++ b/docs/man/xl=2Ecfg=2E5=2Epod=2Ein
> @@ -823,11 +823,16 @@ value is optional if this is a guest domain=2E
> =20
>  =3Ditem B<tpm_version=3DNUMBER>
> =20
> -Provides an emulated TPM to a QEMU-based HVM guest, backed by B<swtpm(8=
)>=2E
> -The TPM version to emulate is either B<1> for TPM 1=2E2 or B<2> for TPM=
 2=2E0=2E
> +Provides an emulated TPM to a QEMU-based HVM guest, or to an Arm guest,
> +backed by B<swtpm(8)>=2E  The TPM version to emulate is either B<1> for
> +TPM 1=2E2 or B<2> for TPM 2=2E0=2E
>  When this option is not specified, no TPM is provided and the other
>  B<tpm_*> options are ignored=2E
> =20
> +On Arm, QEMU's B<xenpvh> machine is started as an IOREQ server to emula=
te
> +a TPM TIS interface, and the guest device tree gains a
> +C<tcg,tpm-tis-mmio> node describing it=2E

That feels like implementation details that aren't useful in the
manpage, especially about the QEMU machine been used, which could be
changed without impact of the tpm feature=2E=2E=2E The part about which no=
de
in the device tree is been added might be ok, or also implementation
detail that a user might not need to care about if it is standard=2E You
haven't say anything about ACPI on the x86 part ;-)

> +
>  One of B<tpm_statefile> or B<tpm_statedir> is required, but not both=2E
> =20
>  =3Ditem B<tpm_statefile=3D"PATH">
> diff --git a/tools/libs/light/libxl_dm=2Ec b/tools/libs/light/libxl_dm=
=2Ec
> index 843b8e29ebd3=2E=2Eebdd05586efe 100644
> --- a/tools/libs/light/libxl_dm=2Ec
> +++ b/tools/libs/light/libxl_dm=2Ec
> @@ -3892,6 +3898,12 @@ int libxl__need_xenpv_qemu(libxl__gc *gc, libxl_d=
omain_config *d_config)
>          goto out;
>      }
> =20
> +    /* QEMU provides the emulated TPM, e=2Eg=2E via the ARM xenpvh mach=
ine=2E */
> +    if (d_config->b_info=2Etpm=2Eversion) {

This needs the "xenpvh" machine, the function is about the "xenpv"
machine=2E


Overall, that patch confuse both QEMU machine xenpv and xenpvh, but I
don't think they are equivalent=2E They both exist on both x86 and Arm=2E
The x86 xenpvh machine probably miss the TPM but that could by added I
guess=2E

I think that Arm guest which both try to use QEMU's PV backend (like
for using a qcow2 storage) and TPM wouldn't work=2E If that the case, we
might need to start two QEMU, or update QEMU's xenpvh machine to
initialise the PV backend=2E

Thanks,


-- 
Anthony Perard | Vates XCP-ng Developer

XCP-ng & Xen Orchestra - Vate=
s solutions

web: https://vates=2Etech
---=Part.3a9.53af08f1587c65a7.1a23cd39ea8.14733d08c080289c=---

