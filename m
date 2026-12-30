Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4111606A31F
	for <xen-devel@archiver.kernel.org>; Wed, 30 Dec 2026 06:49:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=ZaG6CpYE
Received: from list by lists.xenproject.org with outflank-mailman.1552471.1724025 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xinUW-0004y8-IP; Wed, 30 Dec 2026 06:48:56 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1552471.1724025; Wed, 30 Dec 2026 06:48:56 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xinUW-0004y1-Fk; Wed, 30 Dec 2026 06:48:56 +0000
Received: by outflank-mailman (input) for mailman id 1552471;
 Wed, 30 Dec 2026 06:48:55 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <taka@valinux.co.jp>) id 1xinUU-0004wO-3I
 for xen-devel@lists.xenproject.org; Wed, 30 Dec 2026 06:48:55 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xinUT-006N5H-4w
 for xen-devel@lists.xenproject.org; Wed, 30 Dec 2026 07:48:53 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b34a92d-e002-0a2a0a5209dd-0a2a4506d04a-26
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 07:48:52 +0100
Received: from [52.101.229.124]
 (helo=TY3P286CU002.outbound.protection.outlook.com)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b34a951-3eaf-0a2a45060019-3465e57ccb67-3
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 07:48:52 +0100
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:458::18)
 by TY3P286MB2802.JPNP286.PROD.OUTLOOK.COM (2603:1096:400:250::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Wed, 30 Dec
 2026 06:48:47 +0000
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6]) by OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6%4]) with mapi id 15.21.0779.007; Wed, 30 Dec 2026
 06:48:47 +0000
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
 b=ees1wWDbvh78DacnMHK+je89lF0nAYlmU3WBoivmVusG2pnRyx8wOqJGVKJgfanObtr1r4XAxz3sdd1G3uDzinHEXpNvRn9oEqvDJpKy7+8pLCnlee/qiAhJIONn0C4+9fcNHhIN+qgzYKyiZHjY522a/PdCNddxtH6E9suZJlo3b5pc054D5ORektzJmDTCseQLCXjWztcG9Xy/ol6qe45UekMYq88hMjtDUnx4BXE5/SykoSnvc/D0z4pM9EEIBcgA1TSHSUCWnsYYWXEOgIervADe14AeTWTemJWyfGw781qeA8DBjuwNc8giQGn4wH9N1buKv+9tcmZzab5T1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XXoRY+n2oDvQaYP6Qoj+UBe+pD25T6dgRfF2LYHqG8c=;
 b=A+0gT5OBNWU4N7NVUDoQ7N8dXpr9s8OA5jyq7MFn1d8W4lce8p7RzJCA1AQDeuqEvMRGdjQfv/OFKoj4Trs4fHpDNJTFkWKhowU9zascRjJX+gjOTh57ANn/zB5DFh/l/XLJqkMlnJrPkbYoKtpHe1/cK0Z9KMgybJsY+uMmhb/cJdW3CoyeM2nGHKTdBBHpWTdos/LLKSXQBe03DIynHBbqFt9qdY+eZUfIsf1sPHnduoyD2qofH4KEF558MjUsxQXgAjqaks1ijDnxxNBbBGe4aaASeLnOcoqr0hM1K0BxE7Zngm3x+ZIf3+fL0TqI+yqSAzuNDSjotKjhbHp4fQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XXoRY+n2oDvQaYP6Qoj+UBe+pD25T6dgRfF2LYHqG8c=;
 b=ZaG6CpYEtFXtKM+XhjBT9JxNQ2xZy6OW+dZcn6vvyt9I1gpWbgpRlhB4K7DShPKSSjo3asLnj+N/gsU4pUHM5ch0VoybNZzvtwPI/lHZDTnlUgL/c8OLR6UwVJax83d75Z6jQqh47XRB5DgKdbhYuJQSIB6avpMQFas+fWEjl9g=
From: Hirokazu Takahashi <taka@valinux.co.jp>
To: Stefano Stabellini <sstabellini@kernel.org>
CC: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>,
	"michal.orzel@amd.com" <michal.orzel@amd.com>, "jbeulich@suse.com"
	<jbeulich@suse.com>, Anthony PERARD <anthony.perard@vates.tech>, Juergen
 Gross <jgross@suse.com>
Subject: RE: [PATCH v4 30/30] tools/libxl: Create 'distance-map' node in DomU
 Device Tree
Thread-Topic: [PATCH v4 30/30] tools/libxl: Create 'distance-map' node in DomU
 Device Tree
Thread-Index: AQHdkT2V34k4qQm8/0OkVnM9v1KQhLdp0LyAgAteNsA=
Date: Wed, 30 Dec 2026 06:48:47 +0000
Message-ID:
 <OS9P286MB7222359AE987DAB474111C228220A@OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM>
References: <20261221112107.338468-1-taka@valinux.co.jp>
 <20261221112107.338468-31-taka@valinux.co.jp>
 <98d7c665-02d3-00f9-3f5c-bbefd613aa78@kernel.org>
In-Reply-To: <98d7c665-02d3-00f9-3f5c-bbefd613aa78@kernel.org>
Accept-Language: ja-JP, en-US
Content-Language: ja-JP
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: OS9P286MB7222:EE_|TY3P286MB2802:EE_
x-ms-office365-filtering-correlation-id: 44255010-c3df-4dbf-291c-08df6640f4a4
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|261223233116899003|1800799024|366016|23010399003|4143699003|56012099006|38070700021|18002099003|22082099003|261028144727099003|261026121527099003|261022105027099003|261026140227099003|10067099003;
x-microsoft-antispam-message-info:
 PGAw4eAwFXHPlwK5yrBbAG67rkK7dSgud/WJ9s0ha/dhwE4QaQH9fhGhffa+Um5pbw+WkiN3RHl2LssIE0bwZrrmmRkwWiFLwU7fXJoCPOIdYeenaFh5zcH9ObE64h+0Vx53hmBcxjfermeWxJvJ3z/uqmGvx0k1LAD+4idZGMOT77bzKfeepMFMP8/wb0TyHNt7foxy/uy+Mo4NwXVPqBtebkn3iutBC0pR6wVblktd2iJNkCkewYUqWDMuw/rMtucRZA+O4gBHgQsoLB+siTFlXFlrwTROgc5xn7Q167Sp1t0i93rJ2MdXY1s9nNhb9TWFzeh3HXzdhJa7wJ8+i2uPNnds5OsZulYtbmpBmtO9Es0JO3Y6YVf/NOqYJ7aIxXuVt9MvPR5mfzjT1pHKjK2Rl4TxNKfVJIh77F2PipoXtUwT4VrrswctJ9mhVpS7tFwAMlw5MZoqh6faLn7FDaAIsThNiEAWqa6kIhQ91fAax1CZmg9Si05+DYeF1wnpZC7V18AWT5UGn3GKljJ1PLkUFK1lEoq50pI/5ri9nDIoaMMrRJluzDAIBKMbBvPouMEWeY0jWZkDEYL/d4H15dryFcPZ9f6Lj1Km1j71NWmfLchpGARUf/u4ey7i9/U+66pl+86n63SzEMm9xrcPk1UVqJRG+hBWC8EUZ191LAqKMARGP/YlabqxWgjHqZPb4WIp/aey+SPVv+9JhjR5yVkwcCuRLWg48U30+Pjdyco=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(376014)(261223233116899003)(1800799024)(366016)(23010399003)(4143699003)(56012099006)(38070700021)(18002099003)(22082099003)(261028144727099003)(261026121527099003)(261022105027099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?kFaz/wwrotOmKnF5/nQs3G+XWGP2PxpVSenbnQUpRbl7Z44VdatTJh60yfOG?=
 =?us-ascii?Q?Lo09ffBZvuI7LbBe8+AxxA1MoB/uH98pvQCR0eiXacv5ZN9mv6/FGOnIjQWE?=
 =?us-ascii?Q?uqNS57eLLrYTivQEPlcimPCCTXsCGZaN1AIA7YAtxZPMWAWlB/TG1/bKf4LK?=
 =?us-ascii?Q?OxUGefKj3LqDreLq7M2Jbeq8O9XgLtvCVSS3Fwu0FtrbZjGOWxub9b7g22lO?=
 =?us-ascii?Q?rX/eO63cwR4GHCqg1nlXATj0TnDoYnFm5P/Z602Nr5EpXW4WVx+xhtrDu2qG?=
 =?us-ascii?Q?EUwBVjwM9ZxX9MdOQGlXae1bLZfGyVEUZMTbOOkcu174BhusP0aiDYIJPUSD?=
 =?us-ascii?Q?ry0rKC/GTbcTBETgIo+RxAlhbjxcAykDvWaV1rz1JTuV48p4DtUUijm0QpnT?=
 =?us-ascii?Q?ySSDhB85MnuhqPVNs1CV3CftlIwfFGLbcmqXzUhJ4c1Odpmp6Q68SqpPcjie?=
 =?us-ascii?Q?6pX2njePQoiJGkXAX3LPtvXIf3+/gCuknoKAJnbbPLfcZT6RPMwK5vQPtfW+?=
 =?us-ascii?Q?46gOzlB0q06s7f0SeQv+gidgDuQnZD8nU/fyPVxfISaRMEeWhKCs7qv6kDjE?=
 =?us-ascii?Q?L/XgVERgK4SdHaUfG6sEzBX2eK1lhukwIe/WHSonpNE8y3UueEdxsyKHQmPL?=
 =?us-ascii?Q?iVrMXEYECkqxSnvnQ97gauG0Rl1UqXCIP1VKagw3OawLMAcVIsI5uI+DTu2V?=
 =?us-ascii?Q?tzeRPZu9B8Ur6s9mY+3SywyxwBTcSNpB6H7RK2imEOrkEXop8DFUyuu1JIDg?=
 =?us-ascii?Q?1uiOTDd5BarSXDKpiQV1K65/9L2RaijzBrRZC4KXOt1SPrpxqIvf8j+9TILs?=
 =?us-ascii?Q?qLGjaLz96Jw4PzUZ7sBhyDaTp1vpcQ+nOAMN/LqsnhjdknINfP1oyxE+Xy6n?=
 =?us-ascii?Q?5CLNwiG+DFtQ2btkbXR1A4CO1EQxYJ2x1vwX/y/gGBchsby6P9KOkDRiGV0y?=
 =?us-ascii?Q?a8SBlcbkvAMbGFVgKXl9P7tJ97f1jxpRQeGFDvPYvJAYVgpuQoIFLmSl2WTD?=
 =?us-ascii?Q?yVt4zgo+lzZe6858T0a9FGZcBgJZpd7oP5h9sqIACNVd6SkXzEvJH1UVHDRS?=
 =?us-ascii?Q?F0VfVZptf8Rf6c8gQliYW/RfJco2iHYp4IOEMfu1AGFGm6gJJHAm8Zp6ZazS?=
 =?us-ascii?Q?6IU8oaPeqcEoV8vjl0MYDhaJVA7VFSlWZj0MAsUgR3ztyHunORJHryRMBCLQ?=
 =?us-ascii?Q?CFPJLABjP1GfcaQhVjW2l/j5sK2qPrOUDHLtftPuvqYs17OumEsviihF6C+/?=
 =?us-ascii?Q?hh/i2WGImOWVP2IDvncAeb+USHAswATtyHs1M7HWOuqX1P5esH2s8BQvQTmc?=
 =?us-ascii?Q?9HMldJ64s7yaIot+LmgWn122t1n1DK8sTyOcd+JAXxmE4HxsDbGELMCWe91+?=
 =?us-ascii?Q?8XkJAjZ3fOvBiKaVAjErYvBHhtZvXnWDxmjCdd17zuDZtY/yMAH4fGU2DHQ0?=
 =?us-ascii?Q?lBsAuBxZ7B/Moo78QGWSI8NnmAJXcavkeQxZhtfTDyYkUVAwB96dYcb53qd0?=
 =?us-ascii?Q?LMzwPbY6cG5bHeezLhfpT7qgJ7N7yTdQeWiBGdfEIkFXZlWbxvpB8G3HBNNm?=
 =?us-ascii?Q?Y1+spw0UrNvVTQeC+JYFihbk5n5LlmfL+1LUPhex70UAIE4Smxo8Zj+4BBQX?=
 =?us-ascii?Q?5cWtBKo3ZIVa9nOuAg8rulXOyan7VH0pOhJJS2IC3MEAQguoeaunqJ+1KJBW?=
 =?us-ascii?Q?XHbXXEP3iLXxU+qB9UhzsMm+7Hc1reMgr6f8l6hJOnlTa/K9?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 44255010-c3df-4dbf-291c-08df6640f4a4
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Dec 2026 06:48:47.8077
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: cSRIVZSNyAwtWhUp0+Q/f7d1ZL6aYDjjDvLcMOJQ6fmT8zifAj48N9NnAp77ZgSu4xfto3ODqk2zuG1MHoU/Kw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY3P286MB2802
X-purgate-ID: tlsNG-16d1c6/1798613332-FFD5F099-391FAF87/0/0
X-purgate-type: clean
X-purgate-size: 1473
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Stefano,

> > +static int make_numa_distance_map(libxl__gc *gc, void *fdt,
> > +                                  const libxl_domain_build_info
> *b_info)
> > +{
> > +    int i, j;
> > +    uint32_t *matrix;
> > +    int nr_nodes =3D b_info->num_vnuma_nodes;
> > +    int idx =3D 0;
> > +    int res;
> > +
> > +    if (nr_nodes =3D=3D 0) return 0;
> > +
> > +    res =3D fdt_begin_node(fdt, "distance-map");
> > +    if (res) return res;
> > +
> > +    res =3D fdt_property_string(fdt, "compatible", "numa-distance-map-=
v1");
> > +    if (res) return res;
> > +
> > +    matrix =3D libxl__malloc(gc, sizeof(*matrix) * nr_nodes * nr_nodes=
 * 3);
> > +
> > +    for (i =3D 0; i < nr_nodes; i++) {
> > +        for (j =3D 0; j < nr_nodes; j++) {
> > +            matrix[idx++] =3D cpu_to_fdt32(i);
> > +            matrix[idx++] =3D cpu_to_fdt32(j);
> > +            matrix[idx++] =3D cpu_to_fdt32(b_info->vnuma_nodes[i].dist=
ances[j]);
>=20
> If the config has no "vdistances=3D", xl leaves every distance at 0 and
> libxl accepts it. The guest then gets a distance-map of zeros, which
> Linux rejects, and it turns NUMA off entirely.
>=20
> Please check the distances first and leave out the distance-map if they
> are invalid, so the guest falls back to its defaults.

Okay, I'll add a check for b_info->vnuma_nodes[i].distances[] first and
skip generating distance-map if they are invalid.

Thank you,
Hirokazu Takahashi.

