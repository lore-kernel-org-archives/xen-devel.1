Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3DC2606A336
	for <xen-devel@archiver.kernel.org>; Wed, 23 Dec 2026 17:05:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aol.com header.i=@aol.com header.a=rsa-sha256 header.s=a2048 header.b=K4EkYZnc
Received: from list by lists.xenproject.org with outflank-mailman.1546848.1721923 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgPmQ-00055l-B9; Wed, 23 Dec 2026 17:05:34 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1546848.1721923; Wed, 23 Dec 2026 17:05:34 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgPmQ-00055e-8G; Wed, 23 Dec 2026 17:05:34 +0000
Received: by outflank-mailman (input) for mailman id 1546848;
 Wed, 23 Dec 2026 17:05:33 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@aol.com>) id 1xgPmP-00055Y-65
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 17:05:33 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgPmO-00BeO0-JD
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 18:05:32 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b2bff5c-e002-0a2a0a5209dd-0a2a45038c3e-0
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 18:05:32 +0100
Received: from [74.6.131.41] (helo=sonic303-2.consmr.mail.bf2.yahoo.com)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b2bff5b-b64b-0a2a45030019-4a068329873d-3
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 18:05:32 +0100
Received: from sonic.gate.mail.ne1.yahoo.com by
 sonic303.consmr.mail.bf2.yahoo.com with HTTP; Wed, 23 Dec 2026 17:05:31 +0000
Received: by hermes--production-ir2-7c4859dc89-9kgzz (Yahoo Inc. Hermes SMTP
 Server) with ESMTPA ID 4ae1a41d47e2daf1382d2ed12cce96fc; 
 Wed, 23 Dec 2026 17:05:29 +0000 (UTC)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=a2048 header.d=aol.com header.i="@aol.com" header.h="Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aol.com; s=a2048;
 t=1798045531; bh=GNBkHAQyi8HjU6i0JUEOO5fja2Qs9lYgeONyFfu43J0=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type;
 b=K4EkYZncwPw237Z8oZmmJ/cLQeH/fuoNTvzvTZ98YO5wyY7cjnAN+9UYLMdcfecxMSXScUZ/mXg
 jYaHZANMTYX/Z8TlkeSu6ObMOHJgOf251vpZKZeePYcMRv9PzLadx7fksBVN6J0aJR+y15ytDf2vE
 WmGL14P0I9luIIB+EQmCiBbckXo0PPHrEkl8zDujq1iVTFMNamz3Uwbcy6cBjhikepGm1DOGcb1Lw
 4agLa/W4qyNS1yPDPe1A0N9Ii8NDSLxFTgw3fOb0jKgjT6JF6z1eX7IZqZDKyNbJXC4XkBRrZsG5x
 pqmXkPsc3lBz8ho4HQ6B1hbtjxuNYGj/mjuQ==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1798045531; bh=IxeEbkXcCSSl8MSw3yuc5uBVAvi7CRW3c9nwajCz+C/=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=cn/K7DO9DZTcEcftM1peuA1CoHj
 hNaKMZST9J5JgNQr7YPCkw14hxrkrwWlqm0kDYSX/wQn+6wLANiIz+C960udj7eRgSpOGSMdCZZ8g
 7QLmPN0PDJggGZMZbkoTrZjtEqwL9rADGS2V/8l7IECK3l7TTAT0tpEqRqwjA8R1Sx/qL+hEkFIv9
 yU01NlurIOUSD4AIhb6TgOe+nY9C+vVA6LLiVWJaZ7rXntwN4EWIUILK9vqisW2bjATGtWb70DLn/
 ky01j3gbNf8H1+30fSuxlVtQyVBt52Y9ZzyvV19acY5WdHQRqgakQGGe+qCuZvp8kWHVjVs3R81zI
 iPxTZpQ==
X-YMail-OSG: lGuztxAVM1m6xFWT0TiI27LnltzPMQDQDMUQbx5eJCHIUXx8lHedI1YSNpaE2cz
 iu9eTCY_0XlDa.BWuBCvDNGouODvVWYOWmGjRqNft2h0TkkO4dZULC2hPYgfN_j54a46fwbRYeNL
 4QZbXcsJQ2haLJLVC_.vaQCzNMLJobmR9Gxw8uuuT_m5kJtY9xQ1asMs.Cbteprr8wy84yHx9eDq
 qgwZLU1ciTsK8sPlyflSpdoEgNYmrS.zuwOHY_hIsK4JOyXxDwQNu1Wd8clE43ZqFzjD_zWM_WvU
 DYiMvb0UhDO32F0DEVkoUIbLURSOK.xXmRXFfCZM3Y8sVmokiR3nlzKkQDHzC4abWFeVXFD95x2N
 rubqJjFojoQCFIyw.1stlCK_589ILKddedsEYx_dowBhUqfKlwdyzZzhvePxY3j8SLLhLFdJLiX4
 5fdu0G8761N5Sp8FfPbz_IjtzdtwWiwO_9GGzW0c49VECEqEAaxEfR7u6TGa0TPajPoOuFeS3DuH
 CM9cLhM.bek2BWgEN809nwD7KUBx6PhPVCG8PI_MTqYh5OEgnQ._ZV0IaKDON_MuThCYx5NGW_WK
 9KDJivdq8gzLfpaVbB63riFebL3Bh7KyMu42YcaMJfdP0rc5e5Lt5nmQ_PMz8KCjdEfiRTFo7Vxh
 m9z3HBPRWNI2ykKsHXHgISrtQ9c8kIepFsmNlQaqAJPfd9YZetLBlSawG19ykiF4Hx9jF21f035q
 QvfjskfzCHgiLTFbrOkg.cekEBS_d8UC3LY9rWr5ygDyICGkotbQd_Jslu2doGPH9uaFYDAxhR0A
 ta37Pe7ecrLc_CzNxN4o6hdpLHnu3rzwnLs9Iw1Kl1Bq6ZUyNwHfJHRlizMd3EcAOrEVaiuBLycS
 JDL96R3RQpmwMqCMNkQVADaGbzzB0lNOEg1MWqPAA9h8ZVfg1wLXeZmqXqPG2RxYGm82s.CDt28I
 6Q1EXVlbloHRn0jnIqwN9YAisO.xCjnVjQiEsE.1VJSEmgnuoL9ZoZ3.54IhZUhoM.IELqZttq1t
 yepBtgxfdEihdsO2GsdH9jWsyrVocbxBupoNfkgVh9rJ0IqaYJ.9H.V8bibDiR9_6_w8LhZ3A4nQ
 BCLJkNKMKBF4Vk.gPZvzXyUtofMi_quiwUK7AMqpqiHMwTurt.LvQ0BgCbDEviBrSDtHUclE_QNf
 RquaBH4Vmw0I49Q1oAd0ZDxEXRagKKQo4XD8QNpJG.YvYx.Toam3Co_ZAcmEjQsnxbY9dpiY_aDS
 _.kc8UeXrp67hFO.DGxI8QSXGkZ3TWtxYa9Fxq8FNR6zIWUfhXdFQJbFVEhXe6ZujhgM5fpRm0TI
 BLlMdQYhdYwA2Sp87N3P.BT3tHoGvNCijaU9Lro8N_l9YljqH4O_GGLzlvNM6YQz1QmB3Vc7chaW
 gtB2FPiFufawOl90N0wmIlEhPN8Tqkgzr7YUjZYEGFq41ktrv78uncVnhGbSMRJbkZufTR6gNWmx
 DROQpHfAxlNax9Bw_YlS5cZxbVMS6ZUKSC_URLi9oJ48lAWdoNAj1ZN3XUEflyc9nSOSQh_jng7z
 oH0b7Hfh_MUF8zIefursKH266p2Hdz1UEaaQGuBs5E8tT8daUqDiHBvBg8oBuFicGAg1DMAe8J4G
 zW4Lpq3xgqE64ewvPzVCN.JgKHeFVVVmMCJvKeGma4Pnc8nXlPW8Cfk60dmBPEnIcmRgJSE76mHd
 bKnSLtj1CqxjyvQw8cxxCmweaE6imuThrhSRkYHfg69VGCF3Za4C05t6Uh__vL73imRxrY8Zj5f_
 UnYD8uxy_Tv0mQRoteP7BAJtGC8Zpgo7iUNpmAGhNVZo40sYQpBXhKc4YBds6cfV398lf1mAr8z4
 Rhk5P3e0DK6LLuTtTpFKAOhrrrI88gTyigmeFrldbIjv0E5AZ9pcUw0PYFPfHsay2zrHnhtk6bIU
 DGrBPXL6SYvsAY7nFB3JQzE6hhWpzMjD_Uv51zC.RcztvpI5_FcprwCMsAsgy4K7MdZxocAnsZT4
 pxaJvjvjvGh7ydrtr3a34mTcIETvuD5PNoOx6gViHXwb5XwV0UEwmLtU3JsX19hxlCpxZul1JOZ3
 Og_6Zs58yQOIvzc50DdNW3r.ODj1KSYDCVQtBWRflnnNaj9DFnwY77mFgMgPP.NPulZ8Bb862Hs4
 9Vad_hRMSPb_YrxP5oFz_Gu4rmAlQtVMcut_fHIpxRKXY7KdgZFwmJ_f25U6PxfHXSra2nG.CPoW
 XW62hmYpe92yVd411U.30tmS9k6qSUf8.eD8XN1_OSe4SFtft4qQMWuezdr6NeajgTkY-
X-Sonic-MF: <jbeulich@aol.com>
X-Sonic-ID: b50e8c8f-2ed8-4c5c-b7a0-d1934cf994f2
Message-ID: <83a433a1-eaa5-4d51-8690-218c92a27fb6@aol.com>
Date: Wed, 23 Dec 2026 18:05:27 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 10/30] xen/arm: acpi: Initial framework for ACPI NUMA
 support
To: Hirokazu Takahashi <taka@valinux.co.jp>
Cc: michal.orzel@amd.com, Stefano Stabellini <sstabellini@kernel.org>,
 Julien Grall <julien@xen.org>, Bertrand Marquis <bertrand.marquis@arm.com>,
 Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>,
 xen-devel@lists.xenproject.org
References: <20261221112107.338468-1-taka@valinux.co.jp>
 <20261221112107.338468-11-taka@valinux.co.jp>
Content-Language: en-US
From: Jan Beulich <jbeulich@aol.com>
In-Reply-To: <20261221112107.338468-11-taka@valinux.co.jp>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.aol
X-purgate-ID: tlsNG-33051d/1798045532-A045887D-35821988/0/0
X-purgate-type: clean
X-purgate-size: 1549
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 21.12.2026 12:20, Hirokazu Takahashi wrote:
> --- /dev/null
> +++ b/xen/drivers/acpi/srat.c
> @@ -0,0 +1,38 @@
> +/* SPDX-License-Identifier: GPL-2.0-only */
> +/*
> + * ACPI SRAT (System Resource Affinity Table) support
> + */
> +
> +#include <xen/acpi.h>
> +#include <xen/init.h>
> +
> +void __init acpi_numa_slit_init(struct acpi_table_slit *slit)
> +{
> +}
> +
> +void __init
> +acpi_numa_memory_affinity_init(const struct acpi_srat_mem_affinity *ma)
> +{
> +}
> +
> +void __init acpi_numa_arch_fixup(void) {}
> +
> +void __init
> +acpi_numa_processor_affinity_init(const struct acpi_srat_cpu_affinity *pa)
> +{
> +}

These are all generic, yes, but ...

> +void __init
> +acpi_numa_x2apic_affinity_init(const struct acpi_srat_x2apic_cpu_affinity *pa)
> +{
> +}

... this one's clearly an x86-only one.

> --- a/xen/include/xen/acpi.h
> +++ b/xen/include/xen/acpi.h
> @@ -82,7 +82,6 @@ char * __acpi_map_table (paddr_t phys, unsigned long size);
>  bool __acpi_unmap_table(const void *ptr, unsigned long size);
>  int acpi_boot_init (void);
>  int acpi_boot_table_init (void);
> -int acpi_numa_init (void);
>  int erst_init(void);
>  void acpi_hest_init(void);
>  
> @@ -155,6 +154,9 @@ static inline int acpi_init_cpu_topology(void)
>  
>  #ifdef CONFIG_ACPI_NUMA
>  nodeid_t pxm_to_node(unsigned int pxm);
> +int acpi_numa_init(void);
> +#else /* CONFIG_ACPI_NUMA */
> +static inline int acpi_numa_init(void) {return 0;}
Nit: Blanks please immediately inside the figure braces.

Jan

