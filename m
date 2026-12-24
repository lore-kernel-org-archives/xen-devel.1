Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08A2B606A31A
	for <xen-devel@archiver.kernel.org>; Thu, 24 Dec 2026 08:38:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=ut6SSnMg
Received: from list by lists.xenproject.org with outflank-mailman.1547670.1722263 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgeKu-0008Qe-No; Thu, 24 Dec 2026 08:38:08 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1547670.1722263; Thu, 24 Dec 2026 08:38:08 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgeKu-0008QW-KD; Thu, 24 Dec 2026 08:38:08 +0000
Received: by outflank-mailman (input) for mailman id 1547670;
 Thu, 24 Dec 2026 08:38:07 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <taka@valinux.co.jp>) id 1xgeKs-0008QQ-4W
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 08:38:07 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgeKp-004dsY-Nk
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 09:38:03 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b2cd9a5-2eae-0a2a0a5409dd-0a2a450ca290-44
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 09:38:03 +0100
Received: from [52.101.125.111]
 (helo=TYVP286CU001.outbound.protection.outlook.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b2cd9e8-f479-0a2a450c0019-34657d6f8931-3
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 09:38:02 +0100
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:458::18)
 by OS7P286MB7004.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:42a::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Thu, 24 Dec
 2026 08:37:58 +0000
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6]) by OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6%4]) with mapi id 15.21.0731.009; Thu, 24 Dec 2026
 08:37:58 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=valinux.co.jp header.i="@valinux.co.jp" header.h="From:Date:Subject:Message-ID:Content-Type:MIME-Version:x-ms-exchange-senderadcheck"
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MVFpezHVrcv9AqfHLbHvdrqLmZI4Ghk2hLdRlnpxaapgRT8vfV8UI48x8e5V5pu3awsbtdZDWdUIyDRXO0FoBSolGZwo7cPjvkt6rRBaoQPai1fkYBcWW8mEYg7/0y6GWBWq2JkTayDgYo/9YUawTHQmCQ37TkmLM4Ab8XG1maRU2C9po8z5k6nSK9HOoHchucU+yL0p26SIxwCBt06U3u14QLrm9q6Goe6mNLGiSc/nkHf8mFaZvO0hQEM/H6MOmPf7Oxyk9/2AJl5JJrQ4QSgkIdOcK3tT5H6xT2UjITQaCAMlS8QJxkJFrq4ICYRCR6w0mt+vLh/XxqYzjVyvDA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=azzXV8+nngzoIfU4j0L7IYwFEbEV317bCAVqjR6XNCg=;
 b=GcO8l/e12gW6PZo1f8fqXL6vipj/CKFG9TtREsXLivvh3C9EjV/FfC4TbvirYkzn7SD18gSriIOC421lMMkN9yVIUm2hZoj3zls08AnsFQviFhg5oyOb0NmHHU197vUUMZDoXSdfeZ1J/E6540YE332EtBWyT94qn8HLFIaX8eTONn1/9k3ZkjyoCL19ypaq7+NSzFF8DbkkMznHDzmeTdcL6fKOKskrewIjWsIbC0mF2w6mYdvycNuSo+WuaBlUjPhr82uENoNWuEH0QDXEnNsfghyEvTKyhBc0be/TVMXTTo+KhVLpRjJdQaCYdnTOb0+eM6Y2GuYviUTWg+fD8Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=azzXV8+nngzoIfU4j0L7IYwFEbEV317bCAVqjR6XNCg=;
 b=ut6SSnMgp9wa4punsZbLpOO9WNYFroFdcqSAxPYBQ9fAbnAo9I+xPPFCPZRQklHOIfXSVjI8kJe57MKcJOT4VizIKU378IiiWbwHTsbiWmckqJmnLJRgNtNABRUl4Dsj6ddZXNykhz6IVU6eIyOjS4OA4ah4UaAWFAfW2Cw94JY=
From: Hirokazu Takahashi <taka@valinux.co.jp>
To: Stefano Stabellini <sstabellini@kernel.org>
CC: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>,
	"michal.orzel@amd.com" <michal.orzel@amd.com>, "jbeulich@suse.com"
	<jbeulich@suse.com>, Julien Grall <julien@xen.org>, Bertrand Marquis
	<bertrand.marquis@arm.com>, Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>, Anthony PERARD
	<anthony.perard@vates.tech>, Jan Beulich <jan@xenproject.org>,
	=?iso-8859-1?Q?Roger_Pau_Monn=E9?= <roger.pau@amd.com>
Subject: RE: [PATCH v4 10/30] xen/arm: acpi: Initial framework for ACPI NUMA
 support
Thread-Topic: [PATCH v4 10/30] xen/arm: acpi: Initial framework for ACPI NUMA
 support
Thread-Index: AQHdkT15CRb7nXQkaEiA5rse1EuNdLdpvuuAgAIY+CA=
Date: Thu, 24 Dec 2026 08:37:57 +0000
Message-ID:
 <OS9P286MB722238EC8C0CB3205D93743B8226A@OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM>
References: <20261221112107.338468-1-taka@valinux.co.jp>
 <20261221112107.338468-11-taka@valinux.co.jp>
 <62d7437e-ec1f-475e-1985-1d5168ba7a0e@kernel.org>
In-Reply-To: <62d7437e-ec1f-475e-1985-1d5168ba7a0e@kernel.org>
Accept-Language: ja-JP, en-US
Content-Language: ja-JP
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: OS9P286MB7222:EE_|OS7P286MB7004:EE_
x-ms-office365-filtering-correlation-id: 1a329ff5-13a0-4861-eab2-08df61993666
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|261223233116899003|23010399003|1800799024|376014|7416014|366016|261021121427099003|261026121527099003|56012099006|38070700021|261102123227099003|4143699003|10067099003|22082099003|18002099003;
x-microsoft-antispam-message-info:
 OXSjLi7b0WJrZvmubDet7QlxH/2JIQzKWgd/+PdbUm5eXBEx9WGjcptFusJxkPDjUJopja2yv4z2LtZ2QnGWxOV8gHwkxMSEiUusi9N+H+R2dl9K2v+1Bbykt7b0ooJLeRKFh8GTmuQF6hMmnXZs5jzyqP8+FpCyHgfnGlmDGIZCsApaizx7ieQAIUV4X/u+xJq8VfYs2hCft2ImNst45HjFHLkksT7l2Dh2/tEdxT4S922ADnZtQipJcwglPkhFH/1sfKfWGYm3jq4L32dCMjRuA9bEfMHEIO6jOUap4lOcqTt2pf+Xez1+4IWScWZ95BB6UqtS4AEqEe0E8G7+WTMw8Qo6d53C+eaUu8UP5Cxr+XaTQLozCa1stk23OuY5++JGwf5mIh/vJn97QFd9d1it3I1nMGDtSjYHkkyN9Kot6wz10BLVKLPRHFefhH10eyXea8xnV1DPyAPUf3OMQcrYotcqHY7TPmEJK/GGg8H1Wmg5Y9X7DsbmCpM0bywvdTgk2VFUdmKwc3OJzbRGXzdof4btDQOAzArOqYxQB4M65pE7ScQAKsBjDnX2A7WuVMI8HUQE7mVfiuRzpa4ssZdxI7SpF68TLV/7KGN2h5ccS83bySmfLzRqFN/G7XOmTxGlCztrUZIdFNGnT1qYgxVr5u7lhslhp/JCebKxNprmUBvlctGt/Hu5FIoTjR5sWc/cPxz1LvZxm8nG+CtSou24lUu2aV/yKuzfDWqtTAE=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:ja;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(23010399003)(1800799024)(376014)(7416014)(366016)(261021121427099003)(261026121527099003)(56012099006)(38070700021)(261102123227099003)(4143699003)(10067099003)(22082099003)(18002099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?eDYpUQyQVk5jvLoL3JSA9iOK2acDFJWXx041PvMGe3FOBCW6o7VXkto72E?=
 =?iso-8859-1?Q?0k54VJ3I6FnGbgMBBJj3Ws4gD/+RsaUAnZRgnzO+q5Fakt5Fmzr6ZFAlBD?=
 =?iso-8859-1?Q?NHareNG8PbnDztu07IKZqJyHOxKDo9QcxlTGVb/RDAZ5HxabDm3ViVbwWc?=
 =?iso-8859-1?Q?c2NA5ix1AMXSEZG2eG9etSCBZZnh0ye0GBigFMdBSFxZ2jY2IkeGE+Jkfn?=
 =?iso-8859-1?Q?zwgMjHpu7utFpbefea2ik+5j9gru6gcAnMdhjsM5vTF3wPIk98RAHrE+zn?=
 =?iso-8859-1?Q?YYWeVG6beh3sW4b1cJC56FXtNdOoX3/p91DMQefrPy4L1v0RuAPXmmIzPE?=
 =?iso-8859-1?Q?vurfQgbP+4u+QaYFTXQdcUyn+9oPBNz1JKa4TpXK724Fu1I/0qL1EsbHxW?=
 =?iso-8859-1?Q?dGSd8uCUAtd4BGAsNZnyXvjLBh04yqygtzjBVsSODSCVKKjq33P2j2YB73?=
 =?iso-8859-1?Q?hXP727EdJ18PM+7iJEv0pxORTzugvHdxAPrwD3UzVm9tjOan7WTmz1Skou?=
 =?iso-8859-1?Q?pHD2A1FZ+X/QDy4yVcv0GMuXWspyQ2KKVjiTSkCYNCzFDzOqaF3jTkpvB4?=
 =?iso-8859-1?Q?9zqswTs6FClS4KBOky6jtkegSu5wuNeHWTvOCLEvE4pyYgknZwfLOIocL8?=
 =?iso-8859-1?Q?PaEJ+uJmvXCkhpKD+C6tK+K45qVXHBJERJpqUJJKjE66pTlt0ypKaQNm/j?=
 =?iso-8859-1?Q?x8MhSP934AmQE7pYUa423RTX90/uxcHemhQOGC3MR9yC9aIVrWZrYEP0Fz?=
 =?iso-8859-1?Q?4nmb1zJ8JYks3VUjhX1NInMnkt5x6SRUac9SNpF0w6dD9f56c31BdGd9qE?=
 =?iso-8859-1?Q?DifoxOXJXZDQZ7kig0M4mN/G8/usuvFQLT9PIV7s3P3eHZ0q6MDZyzU6r3?=
 =?iso-8859-1?Q?XwTIeObGpuBAJZY26YW+n54FEMojW2ZfCx+zQJAblHLAIrgM4OehG8D3Ta?=
 =?iso-8859-1?Q?WPpM5FiygRu8Krwn7PV1OyrcLjqekQ/CyzttlrenOKZmdhyyLUEzdqoS3T?=
 =?iso-8859-1?Q?LtxTYlqsGmT3FD0TSrH3g119MOMYpCA/VXInXGgwwoe3suVNOmw4spCYzO?=
 =?iso-8859-1?Q?43N8qOlmN8MoAfgKnXY54yIowiTltdHc9R4p9gNrZCSN7HmKcQQG12hnT+?=
 =?iso-8859-1?Q?puL0hREFvgn7FbfuTcutisCMwv/g2nB0bgkG8Ke9LpB6KOuHn6HXTxZNwu?=
 =?iso-8859-1?Q?q42klCcHhcxUR4LW0Nb88OapXjLj2BqGLyjfELXtz6p5CicDAAhWMDmAYw?=
 =?iso-8859-1?Q?L6Oon9smp2v8SU0YA14f9Qi53FEU719grmrjcWuCShU6lCrTqglrq823p6?=
 =?iso-8859-1?Q?jEVgBpG8lJkh3ravfbnuv3miwAxzzJ3GJSzgeREfFs/EzmxVKlkc3uLZBi?=
 =?iso-8859-1?Q?8wnmrRz0/bAJnY2Pj3CprLupJigqB6MRrPx427V9+LEvDrsF9DU+FxPJN1?=
 =?iso-8859-1?Q?6/xcy8wf8HPd36FMOOHs+yY4wKMeO5TWv41KUhfv8oUzQHYW8ASKFbKVNU?=
 =?iso-8859-1?Q?Hxn7CifDbKB3HH4p/tJ0WRwnnv5xSlx2coZ38u08xSBlr2UUVB+uKTCYC4?=
 =?iso-8859-1?Q?UycydKpVAIZNYeHW2wg6Ywpxbq8o1eQT2gftnvRdlpLPPiQC92Iko14wbS?=
 =?iso-8859-1?Q?eD6koMMzzn62c9liJFghWNLJU5HRJXp61ReypUELcLgeqhBdcHJA6YB/0Q?=
 =?iso-8859-1?Q?D5lZFzpbnBJbzDWQy1zxYuyjEgCIV/7egzsD8GKPmoRULB1DOm/PHfAoNl?=
 =?iso-8859-1?Q?3oLwv+35SWWKN0v4Ok1A7lKXv+ylq0GLbA+y6RYkdmUFU4?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 1a329ff5-13a0-4861-eab2-08df61993666
X-MS-Exchange-CrossTenant-originalarrivaltime: 24 Dec 2026 08:37:57.9856
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: z+zSJnvuD0UPTMw5ZiE/6ybSqlKmUjR4lNgYyFAwgUbCIuaS2xXjXqaRFxijatFBQnuyHArVf1xDd7OLfOi9nw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS7P286MB7004
X-purgate-ID: tlsNG-d25034/1798101483-51339A5B-C7CF7C8B/0/0
X-purgate-type: clean
X-purgate-size: 883
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Stefano,

> > diff --git a/xen/common/Kconfig b/xen/common/Kconfig
> > index 79694d9356..24620de012 100644
> > --- a/xen/common/Kconfig
> > +++ b/xen/common/Kconfig
> > @@ -244,8 +244,14 @@ config DEVICE_TREE_NUMA
> >  	  the CPU and memory nodes of a Device Tree defines the NUMA node
> >  	  to which they belong.
> >
> > -	  Note: Implementation for parsing NUMA info from the ACPI SRAT
> > -	  is currently missing.
> > +config GENERIC_ACPI_NUMA
> > +	bool "ACPI based NUMA support"
> > +	depends on HAS_GENERIC_NUMA && ACPI
> > +	select ACPI_NUMA
> > +	select GENERIC_NUMA
>=20
> With GENERIC_ACPI_NUMA=3Dy and HAS_PCI this patch doesn't link:
> pci_physdev_op() calls pxm_to_node() under CONFIG_ACPI_NUMA, and Arm
> only gets pxm_to_node() in the next patch, so this patch breaks
> bisection.

Okay, I will fix it.

Thank you,
Hirokazu Takahashi.

