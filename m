Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0EE2606A31D
	for <xen-devel@archiver.kernel.org>; Tue, 15 Dec 2026 00:48:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=Td/XEhV2
Received: from list by lists.xenproject.org with outflank-mailman.1531084.1713626 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdGiM-0004y2-Ny; Tue, 15 Dec 2026 00:48:22 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1531084.1713626; Tue, 15 Dec 2026 00:48:22 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdGiM-0004xv-L9; Tue, 15 Dec 2026 00:48:22 +0000
Received: by outflank-mailman (input) for mailman id 1531084;
 Tue, 15 Dec 2026 00:48:21 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Volodymyr_Babchuk@epam.com>) id 1xdGiL-0004xc-73
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 00:48:21 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdGiK-00EQtd-0S
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 01:48:20 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Volodymyr_Babchuk@epam.com>)
 id 6b208e08-bab6-0a2a0a5309dd-0a2a450ae754-34
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 01:48:19 +0100
Received: from [40.107.159.82]
 (helo=OSPPR02CU001.outbound.protection.outlook.com)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Volodymyr_Babchuk@epam.com>)
 id 6b208e53-f2d2-0a2a450a0019-286b9f52f78f-4
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 01:48:19 +0100
Received: from MI7PR03MB022160.eurprd03.prod.outlook.com
 (2603:10a6:290:110::17) by AM9PR03MB7677.eurprd03.prod.outlook.com with HTTP
 via P2P; Tue, 15 Dec 2026 00:48:16 +0000
Received: from MI7PR03MB022160.eurprd03.prod.outlook.com
 ([fe80::1e8e:c69d:3e76:259f]) by MI7PR03MB022160.eurprd03.prod.outlook.com
 ([fe80::1e8e:c69d:3e76:259f%7]) with mapi id 15.21.0709.009; Tue, 15 Dec 2026
 00:48:16 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=epam.com header.i="@epam.com" header.h="From:Date:Subject:Message-ID:Content-Type:MIME-Version:x-ms-exchange-senderadcheck"
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YMyWBSCrPQ3vp/We+H0SbFf/j7RfAxwgCjb0OYpnuWLEFJ8Ctbl1GA64pFQ5xCsLmV4X2mH7+6Rxt/IqtRV/xI2Qqr/8M1g0KVhPt/UtRFpSpSTbOiMM4UijoCrmJtEc8VQ6KUK5vvUmfA95VFDtdxCIm8rfvRVvi6zQTkI2G1utVnYIXZZf2IDeZAYfh9NThZJ0IXlYkRNiudrEXjDImd+WwuUHEjxP/A6lt4hyxcFwoyOS6ELk/5u14Rhc4SAuEtiubpqeVhs8aCKxgo1ZF7vfSkojIYRqd/62QlDPKJ152mVuBfQ8rrwJEf9h4j9rJzKjtqZpbwWoz6Ywls6htQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iHpDiwjX+IwroMHrsWtP3E7dcVs9VPkwLcKtQcYGlfo=;
 b=Ys3ZVmHYoCM77AF/opFzOwaNUGns7T6QPeITmwh9Z1FG+21x48ZqY1MeGpBwcojQY01xEXE+pt74Eacn9yitRxEyFGbbU2TimCPMiKtSsQ+/3wZ/LTuoiVPUa0vCwxZH3WI+ll8E9tZSl43rXRYfLPbxP2FSZfZytjwgSk6RG3XkZCQ6wnpGBc4cveuCIq0hLeod3IrZPX0PeD97g28UlLauDxTb9kd5gvI7orCowyUsZx3gWRHkP1vpQEXXdBUy5lFoyCPKrv8/+yDT7Iggxwhk6UgYoJGfdbIknY6RVfvXDMA1+PrJ2BajBJi+q8qnqM7VM0v9QTeVud7AWiHFDA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iHpDiwjX+IwroMHrsWtP3E7dcVs9VPkwLcKtQcYGlfo=;
 b=Td/XEhV2x0Vq9FiOUSOPf7AepQ8PrSg7S52Vshzu11bW7fBUeRAl3VaBLrerRsRYNYiaMmf6vOxbbjNxD1O/jXXNJ5uRzWqXzyWnKIvMpDM3AYoljNJwaKnbRr7yjc1ScAMugvJ/qSXlBZ3n35pmaMuAncHGbL2bW/vpikjyncKFhAqWSFp4EhiZoJppi/emjZerTbJ6ZzrO964d57sjlIWkltwQJ0nvas7k7iif5MUcM93SkgZlSlQeEyqUgJ7o/E7TQJ3PYARHsw7qa5kPmqg1szfIvzA0PHJIsr24X6T1vPq43Zdudae1ToauMhkzcr35PrSeKy6R6iUehBMuhg==
From: Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
To: Dmytro Prokopchuk1 <dmytro_prokopchuk1@epam.com>
CC: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, Stefano
 Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>, Bertrand
 Marquis <bertrand.marquis@arm.com>, "michal.orzel | Guest"
	<michal.orzel@amd.com>
Subject: Re: [PATCH 07/21] arm/device: address Misra C:2012 rule 13.1
Thread-Topic: [PATCH 07/21] arm/device: address Misra C:2012 rule 13.1
Thread-Index: AQHdjAZljp1BNLydqke/+RwkvexypLddQ+QA
Date: Tue, 15 Dec 2026 00:48:16 +0000
Message-ID: <87wlpbcqsv.fsf@epam.com>
References: <cover.1797276215.git.dmytro_prokopchuk1@epam.com>
	<fa80c7bdb5e0e366f5b791f8f66b07de08556d0a.1797276215.git.dmytro_prokopchuk1@epam.com>
In-Reply-To:
 <fa80c7bdb5e0e366f5b791f8f66b07de08556d0a.1797276215.git.dmytro_prokopchuk1@epam.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
user-agent: mu4e 1.14.4; emacs 31.1
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-traffictypediagnostic: MI7PR03MB022160:EE_|AM9PR03MB7677:EE_
x-ms-publictraffictype: Email
client-request-id: 637e258c-90f1-4e5b-9d23-9ad248b14f41
request-id: 1898e18b-fe3b-4065-b385-08df5a451b52
x-ms-office365-filtering-correlation-id: 1898e18b-fe3b-4065-b385-08df5a451b52
x-ld-processed: b41b72d0-4e9f-4c26-8a69-f949f367c91d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|1800799024|42112799006|23010399003|366016|56012099006|11063799006|4143699003|261009223027099003|38070700021|22082099003|18002099003|261022105027099003|261022075727099003|261102123227099003|261021121427099003|261021123027099003|261028144727099003|261026140227099003|261026121527099003|10067099003;
x-microsoft-antispam-message-info:
 jMdi0rjZfHjKXBU+IQ6PEKKCklBE0Tsg7lBhBOY6v7HwEeGMAfjxOeBzPXJ9KH4jL+KpKvp6HG3M4yy7yzlBOiNQ+glHGQfeAigi9vJOkrEj0KiSwfNTlntZH7XVxBBMOvw+vXvvDdPqcgZt+h2+Z2O92RW3KK3eKRuPU7+MXhSEqwz6RbIrXKDzT1Va1JFkbcDwIT2UL4sxO0C2fM2r7Hk3e7I7bF56jC62ldU3ZZ9bjSERwzzD3bMvyNroGuIHAy8TFdLyBvLFP80L8fmgaUNOg0dvHJXahvdEzy+h+rzu5sfaPUYPMZ0RlCA3tWVuVMiZKc6G3KEGPY98Bh2Eho9U/rmV2U9OVht6mTVEDC/yFZOZagsytPt8NAqs/eTS/P3dkAFqhScAMi0e0c/dQ38NObjiDTUw+8FWA3F5jOl+q/kw9ZdJAygRHyMbEYjnHMBtYpBusU07ra1flSa3efwAE4jNYGWm7twM1yZhlxIiEl5LtU6CNWc58Bh/LlqaPl3ZHRWfzCfZC82GtD0PlJGYMAt4fn7osHIxkuaxo2ejDcibuJRdrwysqwvyzJWCTrH22MuShAqNKYMPHsl/ZXjXgaW49PHQX0Nh9TVY9Pdh9Hm4uvjXKRe/uTp9pPakepJ2zQkx5qNiuMGszuX8Am7zcL/fXy3J3LuINIpVWivPidHmIV7/iT6w9k3uCQ0mMeSBkZDCU+ykLBi0gooj1Kw3TUPZWPTOi2xGRaHEqws=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(42112799006)(23010399003)(366016)(56012099006)(11063799006)(4143699003)(261009223027099003)(38070700021)(22082099003)(18002099003)(261022105027099003)(261022075727099003)(261102123227099003)(261021121427099003)(261021123027099003)(261028144727099003)(261026140227099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?1qwUi9lgKej3q7JxhCr0qLHsvZx6pbRDMNULcFWH2CyboJ6PSxP+W4CBLl?=
 =?iso-8859-1?Q?9qy83QEfijtClbgNwsg7QKa1KV4A+08TOeWFqjbpliJSfcCMmtzDWnuvKa?=
 =?iso-8859-1?Q?LByKFE2/uhttqN5gCXKCtppg0eBMwv7TFYOG7bcU6hQfnI7JCG2Un4hCqE?=
 =?iso-8859-1?Q?9VTOMnfiTaFT2uiD8rD5HNcumqSVC/ENVcus1qazn8MwCpoT3F9MKL85Nh?=
 =?iso-8859-1?Q?YnQH8wPoVVO4Cl4SsSxX6ppOp2Z/wPXqI/5oE/MLfUlC+VIq8vWD0yHZCN?=
 =?iso-8859-1?Q?YTTTw7oq5cy+rEtE2M+ZKt43lZhVPk2lDxqzBSqsOMhjvRsTz3wB2+4pLE?=
 =?iso-8859-1?Q?fr3Uma1363GaEPuKQQSdyWUjdIVE8ruFA47jaQL6JuY94/Syb6HDkw0L/T?=
 =?iso-8859-1?Q?vnP1/jsIR3sftZD6Ak3Ezmc9Ix4YXeVp3qX1Fgemi8rnqba918KAYQBZXr?=
 =?iso-8859-1?Q?Yn2+4mMj4M8g32lcq40N4TAT9li7fzbWIkBsg8wUsGAQBETC0I+UBVErx7?=
 =?iso-8859-1?Q?BEtJ7FcztAQryhVuooBHXFBN1oIAnWMW1FfDP0MO36tioSdavIbePYu8JJ?=
 =?iso-8859-1?Q?xbPk1Qemi03IvN3sAejRlg7ekTVjTyhXjFQiTdwxmJ9uFP5qpiuhbbvNnR?=
 =?iso-8859-1?Q?3d8lXz6y/x20wqV1Ck2buHcIP/9zVONCPKxCCPeIpt1vn/NtjePbCYNGsa?=
 =?iso-8859-1?Q?Yd6AGRPocBJaJkQ8hvUIBf7ob1Pnd3BcwYl9gXEsv/blyKNKZKhpcnXbNw?=
 =?iso-8859-1?Q?+pqAJcK+3w6SW0CA5gYm0uui8981bYQDEOCX7KMlK6wUh85uLXc3Yo2XW/?=
 =?iso-8859-1?Q?/dEj9BgHd58SYN36hFfmcTBtQFKETp68yW67jxApGVjABVq8raCcsDgX2L?=
 =?iso-8859-1?Q?E82etSqvhwFlgQMyjrENoQAOWodgIZOzcTBQE1aXp0kP4BblqqCBQQ+oRA?=
 =?iso-8859-1?Q?8M+LyC4Yhr8QCB7Mc0iQgCWkmQQrAbp37Ek/1WACLn/yeKScmpAtt05N4D?=
 =?iso-8859-1?Q?RnHl2wlPAxBH2PZG3X+xyKNDwkRo+awhmiM3wsICrESj0DxSe9NLx2Is8f?=
 =?iso-8859-1?Q?eAcVrf28r9PGO6wRSaoWnJ6cA/MRzjETwTmfpYVDfclxx67m9vcfUAW3Mx?=
 =?iso-8859-1?Q?sxF9mR7eRqaYLh6QTwk8M5xJWzYeHmcbjD7F+xdM9yLMw1/H+zmK6UqKLu?=
 =?iso-8859-1?Q?BjMruwJt3hOU6ZOW3bsE+IYSSzdHNs939Y+FOo4NkBQParFscXNLnHfgZC?=
 =?iso-8859-1?Q?R9pSwKhiahRVvIhJ2BPCJMeRCUHrVmK8zOc39Twz2K1rn4HAlRPWLZjZ1J?=
 =?iso-8859-1?Q?5wySMcl9qA7LfsopzmCar58A8MCvY4rv6oJe09hxwRTYWppPiTxLrBappW?=
 =?iso-8859-1?Q?7CdvXijofDalQVm3jcIIxDsYPoxLn8FJnhrIFZ1JUR4BdVjUBRTkd++xwu?=
 =?iso-8859-1?Q?fnHCwr7IMG3at8H4UeePgc+XcA3wkpP3P8o/09dh/MTMjVE9758bA4MHP6?=
 =?iso-8859-1?Q?cW8W0e6GQaYCt6u5bucxvraF6w1DRx+TdGkrIf/VF711JDGuf1OvIA/Ffu?=
 =?iso-8859-1?Q?s5OOOTxTmAtID8gT6FhAikSZHFB5kD5gx2n754R0rW4xycA9G16anjob9f?=
 =?iso-8859-1?Q?PoXkHilK/8bhjBWmYwXGuyrQqcWupDqYOhdxj9vgk/Z0AT2YHcFLFAdkIC?=
 =?iso-8859-1?Q?7/69Gp7f0piXML0ZXHOV7T1XEHTG25jqsswIzXVTT8rGdiZJYAsQM6FXtW?=
 =?iso-8859-1?Q?qikl8UIBssTvCTcTqmXF/vmdR0SLSHSK5VDuR74yM1sleZUm4xuDcGIZna?=
 =?iso-8859-1?Q?PicHrJgIy9+yPrdfZEUdPgjHSZvVjwA=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MI7PR03MB022160.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1898e18b-fe3b-4065-b385-08df5a451b52
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 00:48:16.7197
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: B3hcZWmdtDmb/osI7drru2HSoH98LBdeBUiW8Hsx6+dwR2wWasEKAMYH9B3vCa+4FTzCS8YthtnkCljA3hemthe96wNtnpZKEtfzZ+BjZPM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM9PR03MB7677
X-purgate-ID: tlsNG-4011c0/1797295699-593C4CFC-EAC20A19/0/0
X-purgate-type: clean
X-purgate-size: 2084
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Dmytro,

Dmytro Prokopchuk1 <dmytro_prokopchuk1@epam.com> writes:

> The initializer list of mr_data calls device_get_class(), which is
> covered by Misra C:2012 rule 13.1 ("Initializer lists shall not
> contain persistent side effects"). Use an intermediate variable to
> overcome this, following the existing own_device pattern in the same
> function.
>
> No functional changes.
>
> Signed-off-by: Dmytro Prokopchuk <dmytro_prokopchuk1@epam.com>
> ---
>  xen/arch/arm/device.c | 6 +++---
>  1 file changed, 3 insertions(+), 3 deletions(-)
>
> diff --git a/xen/arch/arm/device.c b/xen/arch/arm/device.c
> index ad50838b9f..4fbe25eb85 100644
> --- a/xen/arch/arm/device.c
> +++ b/xen/arch/arm/device.c
> @@ -254,6 +254,8 @@ int __overlay_init handle_device(struct domain *d, st=
ruct dt_device_node *dev,
>      int res;
>      paddr_t addr, size;
>      bool own_device =3D !dt_device_for_passthrough(dev);
> +    bool is_pci_hostbridge =3D has_vpci(d) &&

I think that it will be more readable if you introduce

bool skip_mapping =3D !own_device ||
                        (has_vpci(d) &&
                        (device_get_class(dev) =3D=3D DEVICE_PCI_HOSTBRIDGE=
))

And put it not there, but right after the comment below


> +                             (device_get_class(dev) =3D=3D DEVICE_PCI_HO=
STBRIDGE);
>      /*
>       * We want to avoid mapping the MMIO in dom0 for the following cases=
:
>       *   - The device is owned by dom0 (i.e. it has been flagged for
> @@ -264,9 +266,7 @@ int __overlay_init handle_device(struct domain *d, st=
ruct dt_device_node *dev,
>      struct map_range_data mr_data =3D {
>          .d =3D d,
>          .p2mt =3D p2mt,
> -        .skip_mapping =3D !own_device ||
> -                        (has_vpci(d) &&
> -                        (device_get_class(dev) =3D=3D DEVICE_PCI_HOSTBRI=
DGE)),
> +        .skip_mapping =3D !own_device || is_pci_hostbridge,
>          .iomem_ranges =3D iomem_ranges,
>          .irq_ranges =3D irq_ranges
>      };

--=20
WBR, Volodymyr=

