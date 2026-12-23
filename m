Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97473606A338
	for <xen-devel@archiver.kernel.org>; Wed, 23 Dec 2026 10:18:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aol.com header.i=@aol.com header.a=rsa-sha256 header.s=a2048 header.b=oPWHej8m
Received: from list by lists.xenproject.org with outflank-mailman.1546390.1721362 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgJPm-0003Zh-35; Wed, 23 Dec 2026 10:17:46 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1546390.1721362; Wed, 23 Dec 2026 10:17:46 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgJPm-0003Za-05; Wed, 23 Dec 2026 10:17:46 +0000
Received: by outflank-mailman (input) for mailman id 1546390;
 Wed, 23 Dec 2026 10:17:45 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@aol.com>) id 1xgJPk-0003Ub-Vo
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 10:17:45 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgJPj-0089Xa-Nf
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 11:17:43 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b2b9fbe-8faa-0a2a0a5109dd-0a2a450aacbc-42
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 11:17:43 +0100
Received: from [74.6.130.123] (helo=sonic316-13.consmr.mail.bf2.yahoo.com)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b2b9fc6-f2d2-0a2a450a0019-4a06827ba8c5-3
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 11:17:43 +0100
Received: from sonic.gate.mail.ne1.yahoo.com by
 sonic316.consmr.mail.bf2.yahoo.com with HTTP; Wed, 23 Dec 2026 10:17:42 +0000
Received: by hermes--production-ir2-7c4859dc89-vw2vb (Yahoo Inc. Hermes SMTP
 Server) with ESMTPA ID 38b12e7ddabc4a85ad6aa45c68b8d6be; 
 Wed, 23 Dec 2026 10:17:39 +0000 (UTC)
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
 t=1798021062; bh=hP5LAn6ZN+ZAjxAHVQXQKWhoZjEvuWCZ/QhLAVNEYXk=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type;
 b=oPWHej8meFYuGPisHyNk1c/2iJc7wYBFTr/3Jmcf3xyAcIpKDu9LDsrzs0VGMqNaJwFCVjA8FVV
 CJ2LnEjAAcbjK3o88NwzDE8DwV4LLVvee5KWMe/uWud8uhcQBWYsapy+h4lQlNBfuDaZT4+jSS3u8
 xuocfXVv9+gWIwjasXJZsSm/qttP7/THmTPhgy0XiBOL0IvQG0dsTzBRFTqaM9Cc1LfQcQ4TGVxKt
 D9iaV3i2uddXhmM9//apjwf2myDPg7OgHbCSbCL6IktnhR76jm85p8FFvP0IHqzn7oRCc24G5Z+yZ
 6XvSlvRdrE2hreWZEebqxJL2U39f6a2cc7tQ==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1798021062; bh=tPvdCDDYYciyJNyMPY6r3oMj0hdZZKyUixWHm6wmcR3=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=G566EX3IJOF3mLLJ4aJAnBCRnp2
 AptVziH46zduUpriI7hJ5xHdEVuJTp1n4Tsupwh1OSnJykeWEuTDIeyYd4G1luQoRdAdjBeiP/h9b
 ililKEpKF6R/1dSDmUU8bUeLudVYZA6RMf/Q2QVSWE5ulZpIWeE4u/FMd/w8V89New7tb//Mc6av/
 sCfqUBmUz/qZHXMceR1Y2jp37AfY/Dt1NG6ggkr8SI13W6Vbzx4rhlFoir+9OoyV9KEfPHkmGcSq3
 2iZZNzkt/Z5yINM8vYnyP9xCUP5pjmJ18FcBExiT6yhGpJ9YSUU//NpllRv1rU5OnTtooICoJS5Rv
 PlotOTw==
X-YMail-OSG: wYClk8kVM1lgwfG6cjI39gu3MTEbPFcV6KnTFMRkF507b6OI7CakLeR2bxT6KNZ
 veTD_AQ0Zc1Zw5AjdIvfAK71XCANhO8oUEjR81qS8xlC_3NeYg9Ky3uNYQ5eHIEIdluYkw5Dt7nM
 DpEJmcgMZwuDQJG_a38ZDf5mmgtnoYPQprF45eeE3PEACQ6JS.atIoV6P6r9L50KVEiZp5UaP.ZE
 nCCRFm9eCk37AEaBzrjkF2ThIU1tAzln93RH4nxypkk6tfVPCFIZvrfn5C1w70guNtPCvmDQ5G1o
 dlK7nEbIpMuukdLE87pOaFMOJqY2CKe7VOnayBUiRJqcKi4z2i_4i0c324nuD17vi_hRBTLlDIBD
 hwdHATPOdYIpNG8U_8gM.xaWlvred2l83q5_SB8fovqsPJPFNntHdbQRvYsa.MfH0iyWR6AfQHXo
 xBloT8aQGYaOMAE2hK_UNiRvG0CU7VF68kq_FzHrLo1N.k5y_YV.a3CswWQjWCbpp39gMrNwvDDH
 kiLJW.SMI_P8I8.ubocEpdyV_zKYbv6SgVbkCMNzytO.cOTZg.VH1ptSBjTvsVGyhU4t07sWP7lH
 QrOJnKzwkCWaJJo8mktaRxkGmGPQ9Yjs0KsexH8Qi6Fl0PfpJ7Ju0MEKaPvhIlNFRyaCExz3UmEw
 gLRO_78K7aLOdSQ6bsV90hH0cELDnCTHhWmzy5iBN5tZ9oqlzCK8_LFsXJp.scIae0bt9haDAgKJ
 VtU17gbkizpgYBvZCv2fuVWZPWwNOt7hmKsC3TGOu2sIaK0c8yEuEyPUirKWwbJ_tRH8HVKcVAsg
 w.iXezSLh1Vwj4eM.x2X_M6EpkY_1nTljvc6onHbKha3MaOlUrDntTf1q3dwdBnYL7gNDmsOi0u2
 hHlx_GoEFddyyEQdysPADdbUjHKckEC94czQhhUlZ4pQgYiSiJKZCfuaSKOSOpai9Q5I6dhuaZOd
 TUKYr3PQBn5FcbiAofJ_lnKf67aMRTAFt17iYuAV4JYzufdSTUlZXPTka.F8oFef635NIHax4FMM
 O3706S2j.32IUfXGYOkTEJ1w4pKm9BV_S17AvCKN19gD9X.KXQ02SLM9I7e5v1ZFoKL2C91HIVtx
 NmO8cQpLTUAvLKpICV6JD2Whckztf3XdYTMHeHIBYdUeEQEScAu8Mfg26TIg4rhrXcZWVvkfaQag
 4o.GZdMJgebGeGwJUicmMCZ762CEpLr54d6nIj.cMN58FbQlsKM88CwYDDxdqBw5Cm5h3AqwWix.
 m_5VoTaUIPu504O4ZQERty1REm.HaUaHtUTsT0hO2Fd2s3H0QDHJ.wnPtqNxxislA3UmGISTL6VM
 G13DjZNdwm6zx8OoIDb2QnIc5tTQXaPQ1aYV5G_64_XdB7rhwKWiMwaTy0PqTemlH5r_s1io4qXq
 JjX2IVT4ajXa1pPq.AN3s4eoSUcWgM4CJR0O1JvnRGV9kDZF9wNIKxyRYESDmTuuV5AN.LXlP5PS
 WyIJd71mPXtDGXGMVqDmXG.brIHGwTWWl02BVqGu8FwnpLZ_vlyt.j7CsWp_Yp9GGC37H.n_jDbp
 AxNEm.Kv4mPPeOP2AyWYkOUNf4MkubFCTeW92h1PRNVRpe23ttXVFkzLVo4oBZi8NzICxWbDXcU2
 3XmbclSM9D2gmHqNt3xvkmbM79grWP8bWrXGt9VJZLCYXCtnnt97uPeCK90.7dLBz8HrpMF9OE4l
 sSdGSmF6cacqOHZb.5uOeR67jhvpaCDjnkqv6P97y1mLmlL.RXfuGQwyuj7GLvpwsXGV0HcUO_wO
 ocFUSaP9TFXgxaSqz9F67s.TE7KZG4ZtcFMa2_RUyD7PdhTLuGtHsvk8Uya5IFcPqLrgOCTs9zp0
 brqGHlXj21no932xPDM8ul8AQktIPtHGq_iqDWyoePO9kuPI3aecoRNunm5M_.lLL0myI9ooijqg
 jmiIaD1RpgoCfbuebZGMQndY0CXdF2wmM8gAXPFc7XYl2MssX7k1jkTFpjyHgA8BQuLTKk.UcG0E
 cNiW7stFhnHRlwMTM7Def8LPcDRMjHxmfumc5wQDI2RXwjAAd9pwsShaQd7y13oSNjff_zSZiGkt
 tV_KP0w.jLgOfERfLsI8LVrkrzS6WY.jept339wdQxcSIkijpZjC5SuE5NPu0VlJpIjyqCz.Jjib
 JVASvgeMKPYO7VAkXGZ3rcJtNagskmMSyk7aBAOVEEk_WVzevKerDE493GU_ABjQRVqvXfwgsIle
 HSbYilQ_X2hN6Bj5MrwtOLjWdqR4c1pmBI0EPjQ0Z6JvOI3AdFRTyzs5Knm9VW.ebnj4-
X-Sonic-MF: <jbeulich@aol.com>
X-Sonic-ID: 58ff547a-ee92-4012-826f-7208d45e7ff7
Message-ID: <22e47098-2b24-42d2-8284-0a24281b3649@aol.com>
Date: Wed, 23 Dec 2026 11:17:37 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 02/30] xen/arm: Introduce CONFIG_DEVICE_TREE_NUMA
 config option
To: Hirokazu Takahashi <taka@valinux.co.jp>
Cc: michal.orzel@amd.com, Stefano Stabellini <sstabellini@kernel.org>,
 Julien Grall <julien@xen.org>, Bertrand Marquis <bertrand.marquis@arm.com>,
 Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>,
 xen-devel@lists.xenproject.org
References: <20261221112107.338468-1-taka@valinux.co.jp>
 <20261221112107.338468-3-taka@valinux.co.jp>
Content-Language: en-US
From: Jan Beulich <jbeulich@aol.com>
In-Reply-To: <20261221112107.338468-3-taka@valinux.co.jp>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.aol
X-purgate-ID: tlsNG-4011c0/1798021063-53AD4CFC-A4531F08/0/0
X-purgate-type: clean
X-purgate-size: 1807
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 21.12.2026 12:20, Hirokazu Takahashi wrote:
> --- a/xen/common/Kconfig
> +++ b/xen/common/Kconfig
> @@ -149,6 +149,9 @@ config HAS_FAST_MULTIPLY
>  config HAS_GENERIC_CPU_TOPOLOGY
>  	bool
>  
> +config HAS_GENERIC_NUMA
> +	bool
> +
>  config HAS_HWDOM_SYSTEM_SUSPEND
>  	bool
>  
> @@ -228,6 +231,22 @@ config ACPI_CPU_TOPOLOGY
>  config NUMA
>  	bool
>  
> +config GENERIC_NUMA
> +	bool
> +	select NUMA

What's the (logical) difference between NUMA and GENERIC_NUMA? I.e., as
you have only Arm select HAS_GENERIC_NUMA, what's "non-generic" about
x86'es (ACPI-based) support?

> --- a/xen/include/xen/bootinfo.h
> +++ b/xen/include/xen/bootinfo.h
> @@ -5,6 +5,7 @@
>  #include <xen/bootfdt.h>
>  #include <xen/kernel.h>
>  #include <xen/macros.h>
> +#include <xen/numa.h>
>  #include <xen/xmalloc.h>
>  
>  #define NR_MEM_BANKS 256
> @@ -55,6 +56,9 @@ struct shmem_membank_extra {
>  struct membank {
>      paddr_t start;
>      paddr_t size;
> +#ifdef CONFIG_GENERIC_NUMA
> +    nodeid_t numa_id;
> +#endif /* CONFIG_GENERIC_NUMA */
>      union {
>          enum membank_type type;
>  #ifdef CONFIG_STATIC_SHM
> @@ -222,4 +226,23 @@ void fw_unreserved_regions(paddr_t s, paddr_t e,
>   */
>  void discard_initial_modules(void);
>  
> +#ifdef CONFIG_GENERIC_NUMA
> +
> +static inline nodeid_t get_numa_nodeid(const struct membank *bank)
> +{
> +    return numa_disabled() ? 0 : bank->numa_id;
> +}
> +
> +static inline void set_numa_nodeid(struct membank *bank, nodeid_t nid)
> +{
> +    bank->numa_id = numa_disabled() ? 0 : nid;
> +}

The names of these functions need to be less generic. The "memory bank"
aspect must be in their names. Perhaps s/_numa_/_membank_/, as the _nodeid
suffix already carries the NUMA relationship?

Jan

