Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 185E7606A31A
	for <xen-devel@archiver.kernel.org>; Tue, 22 Dec 2026 23:58:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dy2hj+wO
Received: from list by lists.xenproject.org with outflank-mailman.1545690.1720712 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xg9ki-0002Yl-9q; Tue, 22 Dec 2026 23:58:44 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1545690.1720712; Tue, 22 Dec 2026 23:58:44 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xg9ki-0002Yd-75; Tue, 22 Dec 2026 23:58:44 +0000
Received: by outflank-mailman (input) for mailman id 1545690;
 Tue, 22 Dec 2026 23:58:42 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xg9kg-0002YV-Pw
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 23:58:42 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xg9kg-0092uE-71
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 00:58:42 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2b0e81-e002-0a2a0a5209dd-0a2a4502dc44-8
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 00:58:42 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2b0eb0-4900-0a2a45020019-aceafc1f8154-3
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 00:58:41 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 1226C441F2;
 Tue, 22 Dec 2026 23:58:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E9ECA1F000D9;
 Tue, 22 Dec 2026 23:58:38 +0000 (UTC)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=k20260515 header.d=kernel.org header.i="@kernel.org" header.h="Date:From:To:cc:Subject:In-Reply-To:References"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797983920;
	bh=LtlcpqkUMnvCSvpgXzU2t6Wgi1uAmUbpiq+Yg/vlVEY=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=Dy2hj+wO6yxpwEp4R8Cj3LVJlmp8VC2cLz6m0HwLQgDr2Zmg1e0eoCvsJMpxQW1G3
	 yex5n0HBQdXXuAcNdlcIMmdN2lGTbCgYi7hmcR7NSD9On9KF5ECTLf4VMbWHCaXFdQ
	 XZIjJRBzIkgMcQDnOJ+LxWXQHNWiJ5UpJoevBe6GgdK9k3WrkO0+5fXGLtU/4iMvUu
	 TDbOVjFOEWcaSLCOmvrXspC415coFHKjcA8zGQ7PQ+TrxgLu3cLc/O+xRiCloIII59
	 fac7laoK4ie8m7MSk6IuEBvrdRzIX159g2jsjf6UV5L1Lh20LsyDIly6uO91p/nEj0
	 L6V/nUt4UOaBw==
Date: Tue, 22 Dec 2026 15:58:37 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Hirokazu Takahashi <taka@valinux.co.jp>
cc: xen-devel@lists.xenproject.org, michal.orzel@amd.com, jbeulich@suse.com, 
    Jan Beulich <jan@xenproject.org>
Subject: Re: [PATCH v4 08/30] xen/acpi: Update SRAT definitions to ACPI 6.6
In-Reply-To: <20261221112107.338468-9-taka@valinux.co.jp>
Message-ID: <a4def0c4-6ca3-2e43-d9bf-0f096dc78f87@kernel.org>
References: <20261221112107.338468-1-taka@valinux.co.jp> <20261221112107.338468-9-taka@valinux.co.jp>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-720697/1797983922-F218A6C6-C12340B3/0/0
X-purgate-type: clean
X-purgate-size: 4948
X-Spam-Status: No, score=-21.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 21 Dec 2026, Hirokazu Takahashi wrote:
> Update the ACPI SRAT definitions in the Xen headers to conform
> to ACPI 6.6.
> This is required to get the proximity domain information from
> the SRAT GICC Affinity structure for NUMA support on Xen on ARM.
> 
> Signed-off-by: Hirokazu Takahashi <taka@valinux.co.jp>
> Origin: git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable.git e62f8227851d
> Origin: git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable.git aa475a59fff1
> Origin: git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable.git 2dab2b68d25c
> Origin: git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable.git 8a8332f9f812
> Origin: git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable.git 25eea70724b4
> Origin: git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable.git fe1c408d5060
> Origin: git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable.git e19481071d0a
> Origin: git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable.git 146b5e78b3ea

Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>

> ---
> Changes in v4:
> - Support passing NUMA information to Xen when booting via ACPI as well.
> 
>  xen/include/acpi/actbl1.h | 73 +++++++++++++++++++++++++++++++++++++--
>  1 file changed, 70 insertions(+), 3 deletions(-)
> 
> diff --git a/xen/include/acpi/actbl1.h b/xen/include/acpi/actbl1.h
> index 923641fc9e..612fa16fca 100644
> --- a/xen/include/acpi/actbl1.h
> +++ b/xen/include/acpi/actbl1.h
> @@ -950,11 +950,16 @@ enum acpi_srat_type {
>  	ACPI_SRAT_TYPE_CPU_AFFINITY = 0,
>  	ACPI_SRAT_TYPE_MEMORY_AFFINITY = 1,
>  	ACPI_SRAT_TYPE_X2APIC_CPU_AFFINITY = 2,
> -	ACPI_SRAT_TYPE_RESERVED = 3	/* 3 and greater are reserved */
> +	ACPI_SRAT_TYPE_GICC_AFFINITY = 3,
> +	ACPI_SRAT_TYPE_GIC_ITS_AFFINITY = 4,	/* ACPI 6.2 */
> +	ACPI_SRAT_TYPE_GENERIC_AFFINITY = 5,	/* ACPI 6.3 */
> +	ACPI_SRAT_TYPE_GENERIC_PORT_AFFINITY = 6,	/* ACPI 6.4 */
> +	ACPI_SRAT_TYPE_RINTC_AFFINITY = 7,	/* ACPI 6.6 */
> +	ACPI_SRAT_TYPE_RESERVED = 8	/* 8 and greater are reserved */
>  };
>  
>  /*
> - * SRAT Sub-tables, correspond to Type in struct acpi_subtable_header
> + * SRAT Subtables, correspond to Type in struct acpi_subtable_header
>   */
>  
>  /* 0: Processor Local APIC/SAPIC Affinity */
> @@ -966,7 +971,7 @@ struct acpi_srat_cpu_affinity {
>  	u32 flags;
>  	u8 local_sapic_eid;
>  	u8 proximity_domain_hi[3];
> -	u32 reserved;		/* Reserved, must be zero */
> +	u32 clock_domain;
>  };
>  
>  /* Flags */
> @@ -991,6 +996,7 @@ struct acpi_srat_mem_affinity {
>  #define ACPI_SRAT_MEM_ENABLED       (1)	/* 00: Use affinity structure */
>  #define ACPI_SRAT_MEM_HOT_PLUGGABLE (1<<1)	/* 01: Memory region is hot pluggable */
>  #define ACPI_SRAT_MEM_NON_VOLATILE  (1<<2)	/* 02: Memory region is non-volatile */
> +#define ACPI_SRAT_MEM_SPEC_PURPOSE  (1<<3)	/* 03: Memory is intended for specific-purpose usage */
>  
>  /* 2: Processor Local X2_APIC Affinity (ACPI 4.0) */
>  
> @@ -1008,6 +1014,67 @@ struct acpi_srat_x2apic_cpu_affinity {
>  
>  #define ACPI_SRAT_CPU_ENABLED       (1)	/* 00: Use affinity structure */
>  
> +/* 3: GICC Affinity (ACPI 5.1) */
> +
> +struct acpi_srat_gicc_affinity {
> +	struct acpi_subtable_header header;
> +	u32 proximity_domain;
> +	u32 acpi_processor_uid;
> +	u32 flags;
> +	u32 clock_domain;
> +};
> +
> +/* Flags for struct acpi_srat_gicc_affinity */
> +
> +#define ACPI_SRAT_GICC_ENABLED     (1)	/* 00: Use affinity structure */
> +
> +/* 4: GIC ITS Affinity (ACPI 6.2) */
> +
> +struct acpi_srat_gic_its_affinity {
> +	struct acpi_subtable_header header;
> +	u32 proximity_domain;
> +	u16 reserved;
> +	u32 its_id;
> +};
> +
> +/*
> + * Common structure for SRAT subtable types:
> + * 5: ACPI_SRAT_TYPE_GENERIC_AFFINITY
> + * 6: ACPI_SRAT_TYPE_GENERIC_PORT_AFFINITY
> + */
> +
> +#define ACPI_SRAT_DEVICE_HANDLE_SIZE	16
> +
> +struct acpi_srat_generic_affinity {
> +	struct acpi_subtable_header header;
> +	u8 reserved;
> +	u8 device_handle_type;
> +	u32 proximity_domain;
> +	u8 device_handle[ACPI_SRAT_DEVICE_HANDLE_SIZE];
> +	u32 flags;
> +	u32 reserved1;
> +};
> +
> +/* Flags for struct acpi_srat_generic_affinity */
> +
> +#define ACPI_SRAT_GENERIC_AFFINITY_ENABLED     (1)	/* 00: Use affinity structure */
> +#define ACPI_SRAT_ARCHITECTURAL_TRANSACTIONS   (1<<1)	/* ACPI 6.4 */
> +
> +/* 7: RINTC Affinity Structure(ACPI 6.6) */
> +
> +struct acpi_srat_rintc_affinity {
> +	struct acpi_subtable_header header;
> +	u16 reserved;
> +	u32 proximity_domain;
> +	u32 acpi_processor_uid;
> +	u32 flags;
> +	u32 clock_domain;
> +};
> +
> +/* Flags for struct acpi_srat_rintc_affinity */
> +
> +#define ACPI_SRAT_RINTC_ENABLED     (1)	/* 00: Use affinity structure */
> +
>  /* Reset to default packing */
>  
>  #pragma pack()
> -- 
> 2.43.0
> 
> 

