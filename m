Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC246606A31F
	for <xen-devel@archiver.kernel.org>; Wed, 30 Dec 2026 03:50:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=lZtB0RPo
Received: from list by lists.xenproject.org with outflank-mailman.1552425.1723998 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xikhl-0005Km-06; Wed, 30 Dec 2026 03:50:25 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1552425.1723998; Wed, 30 Dec 2026 03:50:24 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xikhk-0005Kf-Sw; Wed, 30 Dec 2026 03:50:24 +0000
Received: by outflank-mailman (input) for mailman id 1552425;
 Wed, 30 Dec 2026 03:50:23 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <taka@valinux.co.jp>) id 1xikhi-0005KZ-Ex
 for xen-devel@lists.xenproject.org; Wed, 30 Dec 2026 03:50:23 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xikhh-00G7Fn-SC
 for xen-devel@lists.xenproject.org; Wed, 30 Dec 2026 04:50:21 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b347eee-02d0-0a2a0a5309dd-0a2a4506b56c-42
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 04:50:21 +0100
Received: from [52.101.229.93]
 (helo=TY3P286CU002.outbound.protection.outlook.com)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b347f7a-3eaf-0a2a45060019-3465e55d5534-4
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 04:50:21 +0100
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:458::18)
 by OS9P286MB4222.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:2c7::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Wed, 30 Dec
 2026 03:50:16 +0000
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6]) by OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6%4]) with mapi id 15.21.0779.007; Wed, 30 Dec 2026
 03:50:16 +0000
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
 b=XYshIdu6N2C9qC5lBJd1cZsO1yuh1fDR41EbvKkUfndKn90rZgdnRnC/30my+JEhf9sTMfohfNgO29MLV+uyRbp0bX7YJt6ZbRCEg1OaeFl2MN6ReHzxx64Izf/1NGPZ2s8Do/wbY1Q/WloAq7Ax5qTUu0gqGj/TqNorXHkA40TC2YfgXwNuuSM8LbsjwN+7F/SpPizViDqkK3KsdCVy1Nw65+J3ZNMCyAsS5UnwNR4oWHgvANtr9w/GP0nNjHDUySbGneQbrzgSInb2qJc2+JVTR2f3FOz16i1PQo0NeE9ttVmaz+bZBYHWGU4zv0vdLLw+Py5nDe/H+AwoWvq6fw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5EH8nikoCq6dGu2zZpLV+trB/sLxg8s7yCsB3hoPWfM=;
 b=rG+c0qEPJ8T0TBCSa/7+4rxA35lMTGVP5XufWHVfvgQYgZqLpAm7m2ZNY4ku73gg8jgCQrqMX/M3aOLTI6RpQrTlP5X5WdoDq3cI5HGtL1gj8Q88r0MZtyy+ggcpOS6d2WzoEpQVs2dwWb2X2IWEy/HWQC/fSDmnZ5uxDzpncPU6F0Qqa6irOaxEnzJpENohgqDHvxcuxQF8J3TQO6CIZy9n6kLtXEl/P+LsFtjCqKcuh9sF/ZnihmEvhbIJfEXpCq/D3UP3TtBIvOF9+yDxcRhPqhkVwCjPFy24ZJC/T7OnfzvyDbrsBxRLxbjquc7cWKenJZgdO7zy9YdWoDzdCg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5EH8nikoCq6dGu2zZpLV+trB/sLxg8s7yCsB3hoPWfM=;
 b=lZtB0RPoHcfUFCiHGe41Gs2Pm1XAb4nLbVdSDFwcGG6pyOdk+lFmMcHJ7wafxVhiX5jRiOCDkb+tpTZHgm3sfd4LM99MfWaPnBeENtmqlkmnHgiiwZlNPBa/H/0GFskLYngDHaq8TILuBlFuo3ahUX2XafZ/6IoXp4j5UPsY9yg=
From: Hirokazu Takahashi <taka@valinux.co.jp>
To: Stefano Stabellini <sstabellini@kernel.org>
CC: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>,
	"michal.orzel@amd.com" <michal.orzel@amd.com>, "jbeulich@suse.com"
	<jbeulich@suse.com>, Julien Grall <julien@xen.org>, Bertrand Marquis
	<bertrand.marquis@arm.com>, Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>, Anthony PERARD
	<anthony.perard@vates.tech>, Jan Beulich <jan@xenproject.org>,
	=?iso-8859-1?Q?Roger_Pau_Monn=E9?= <roger.pau@amd.com>
Subject: RE: [PATCH v4 23/30] xen/arm: Use dedicated function for Static SHM
 Device Tree creation
Thread-Topic: [PATCH v4 23/30] xen/arm: Use dedicated function for Static SHM
 Device Tree creation
Thread-Index: AQHdkT2MB8WPWHmsTUCY+tPc+mCpy7dpzbyAgAsxEwA=
Date: Wed, 30 Dec 2026 03:50:16 +0000
Message-ID:
 <OS9P286MB7222DCA01B8F87B905925FD68220A@OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM>
References: <20261221112107.338468-1-taka@valinux.co.jp>
 <20261221112107.338468-24-taka@valinux.co.jp>
 <85d9ac9c-39b1-1a16-5680-c6228e1dcb00@kernel.org>
In-Reply-To: <85d9ac9c-39b1-1a16-5680-c6228e1dcb00@kernel.org>
Accept-Language: ja-JP, en-US
Content-Language: ja-JP
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: OS9P286MB7222:EE_|OS9P286MB4222:EE_
x-ms-office365-filtering-correlation-id: c6148ac3-f86e-4e76-544f-08df66280457
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|261223233116899003|366016|23010399003|7416014|1800799024|4143699003|56012099006|261009223027099003|38070700021|22082099003|18002099003|261026121527099003|261102123227099003|261026140227099003|261028144727099003|261022105027099003|261021121427099003|10067099003;
x-microsoft-antispam-message-info:
 bzHEsv2oC7a+gKe3cIGCMp2cRfMpJknFHcDFi5aDXRnqyfjqtEeHKWYzJquyI6wzybQpfjXNxqSrV5kLHPgvellYDeKM2oF0C9AgIH6da9UGjkLNxzxyeQ9WKh+cOQHJasvrqOh2AtepZzqBG/cqONtzF+ip0/Py3KNEcS0r/b6ducavJUTrbTWhP3A+cNsyq2UBJaU1nsZvZcvHnd1tAnL0hDW3FTFp/SlSNDle60mjvbktGn8UGHsK755Hph3HqbZ8fiCdAjSczrYjExCj/snQgMGEUy9E6TMk/aVcO7qZUKItLhibO5jMYGras3k+nlILrQTtZ1YWklsjl+QXZVcccN+tM2+aKMPq54H2YXCjTYWnpFN11eeh0RXSRK8Pscvo5j0cPL2LevWJyAf5ATuX5AV4wwlbPziSnmC1aXuN1db9lCjrIbaewxAQFHVAWuhzPRoaz2w/IPE1TXNSDGw3f5Xdu/HqKAKD64x/0Kx2Ox+Ml9Ati5HZO6Pgm6NmTniXSVylgeID7PhUJpn6wR3cjbzqvz+sMD5b3CC0x+XbOKTlZeJvRRIOcc2kgeexFCbYBhAFo+h6OkYWqJ+8W+aDYOgtEOxgcTl6HKFargJt2YZVe3J4QDLAngyRCXPbqqGM2ZIEa5z3Ot1D8QH6ympWKewGRY29+17OvnLFnfCSa9PURxryuc7rLwiD3662LjdgNVIsKgvYRytiNRvbWZihAypUIBVl3qcBdZmSenQ=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:ja;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(376014)(261223233116899003)(366016)(23010399003)(7416014)(1800799024)(4143699003)(56012099006)(261009223027099003)(38070700021)(22082099003)(18002099003)(261026121527099003)(261102123227099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?i0CP08JLRqBs89nMKiQGiautsq2/U0n9Lt7aOd/DFoT3L0qpz8uUNmv74C?=
 =?iso-8859-1?Q?Lyq7ODu9UvoxKzDvOVbIIMcX/UWRdfPdBPkx481ennIe7KlU4+p4nPRrCp?=
 =?iso-8859-1?Q?iYaU/SzO3LOm0s6ZhcBd8xeRbSzZBYIpsgsaxMx7qT9oK7q1S47BqdsgwQ?=
 =?iso-8859-1?Q?a9voDubr6iCdaqpMnfBJTuBhhMdTHmb+emZfCX/cgBA2dS2mSeyRCs+xVn?=
 =?iso-8859-1?Q?PwbiN7KxTFS1mU+YSdC/ms2fvhdZodSiM18aNkoeHXnaTRl9HxTsovtDph?=
 =?iso-8859-1?Q?GJUB0c8SW56JeG9bSjzFd7lghpNNDN/GtACrEy0KiLRsWvFiXxJbXsKmYI?=
 =?iso-8859-1?Q?d87fEAcWUaRvG/m+dgJPt8buNLVmYD9pAGX3RCL0kH/VJljcLSmyGTGwlB?=
 =?iso-8859-1?Q?n1JAaNG6zhu2SZJbJ2+Ju1blLsiz3FrYUXU/ivdw5B2fUH6hHrHaQBOM8f?=
 =?iso-8859-1?Q?lLoBBNslXlq1g56+eZ12whgTZMQRt4G8Ad4sEhut/OhVKjIE6+3ajvBFdC?=
 =?iso-8859-1?Q?diOqjmJLhrAsPf6cA5lgTwJhtIgi6Rw1Pzv7O4cw6eeh5+ClPaCgUeNSw2?=
 =?iso-8859-1?Q?GydwsGzmV6lc0SiBd67an6zPmjIr6nIrwF/vkmm/WuDvDgvE4JVq9i1CUG?=
 =?iso-8859-1?Q?wlpoBn7o2SoSLDBmrQN76Vy7HaeiQnMOe7qjyq+xzNnnsSs9oJU9wtuNWp?=
 =?iso-8859-1?Q?EBtuXbbB34R2tP/FwochcAdgj+TxUQwaSHOaCTtZBCDIKLVWMTAcIPJlhy?=
 =?iso-8859-1?Q?ln+RkjwoGeBLzjEsUggRgwfPfSR3TQrgDHBZyHbb3GcCjBt3rVUEd7H05m?=
 =?iso-8859-1?Q?kQ/7Tuk9c7rM5hF5aspRl147oI9kLCq5Cj0Oz1hDWU3NmhKwUe6rbJohnf?=
 =?iso-8859-1?Q?Md4nBam72oxmY8IQO3aplvQOzNUfPyijFxwFnNibNwHWA/o3Hw5J2HAPwU?=
 =?iso-8859-1?Q?EhNWyY9AC0fR4g+bcWMseH0DhzfcbAkekfcptMYP/bQPYcs7e8yBORT88u?=
 =?iso-8859-1?Q?n6IcA45Kq8lU35XCDW6mxKsHjYmxHFcJ2WQj6Ii2y8WYAUK0VxnjcNn4qL?=
 =?iso-8859-1?Q?BZv6fB5pdOXXClnrnK3a9u8tofyh33dXT+i2r9lyY+bc76/vDMaq+NSScz?=
 =?iso-8859-1?Q?dnWK56Tm71EEyoRf5Nn/VEM931PsWinjIxtnUkqg/6++7CD5lrXn9Kp9Ep?=
 =?iso-8859-1?Q?AX+tQOPUtUbLRywBWZqjctgyCaWI1z15lnbElJ4ZH9sw2hZexNUwFSsRCO?=
 =?iso-8859-1?Q?euczQT0vujj11Sipxc6NI3m3mgZm8SMmDbsKQnSn5oIcn2ZR95MbVOGEsG?=
 =?iso-8859-1?Q?Fwi08eikrEKWp+r9kcLC2jZSh9Z0wsaSTUVhZQgFtQK4uP1fvfyRaXgFcv?=
 =?iso-8859-1?Q?d3GadQPo+7hYBSUbFh5rhVgaXiqsQaILBqtiCGokHgQn9EhXp06SdXSGwy?=
 =?iso-8859-1?Q?Mo4eoAjL7BZl7y5kTEzy6d1dyTGI2a5QihdQZsDQ1f+2QJcgcch0XPVHdT?=
 =?iso-8859-1?Q?1kh8nBtsHzFeitr2JL+rolYWFYDJyAOpf6NXWY7nYZuptUgjYBhpMLAX2q?=
 =?iso-8859-1?Q?emtGiaRfFTgLu9LuDra7/IU2eZm/p09e81WAst+tghYrdNHAr/I2UnHKYi?=
 =?iso-8859-1?Q?T/SaB1FvFp7d2qW6nxg7CWFVy3tzVl5jP6cwpShEnqKO+PK+e/H8IuPemP?=
 =?iso-8859-1?Q?SkYBvia8MvBKKKU+VJ3TAl4GvW/JYxr41SKOy9tQ13A2Q1Igq4Lvo13voR?=
 =?iso-8859-1?Q?h/h17qjRTDAMM5WoXLWGdbgJZQ5Q5T02A0EPW8wkIFaKzr?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: c6148ac3-f86e-4e76-544f-08df66280457
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Dec 2026 03:50:16.6884
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: LXoxJUrkNdTqwpSSx3BRU2+stfm7wpIS/9WzBR2+7JBir1WKHK4Ss0N5/nAgfGk+Gg2bmcIE6tqdkwqKgSJ90g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS9P286MB4222
X-purgate-ID: tlsNG-16d1c6/1798602621-87959099-40D04867/0/0
X-purgate-type: clean
X-purgate-size: 893
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Stefano,

> > --- a/xen/arch/arm/domain_build.c
> > +++ b/xen/arch/arm/domain_build.c
> > @@ -1909,6 +1909,13 @@ static int __init handle_node(struct domain *d,
> struct kernel_info *kinfo,
> >          if ( res )
> >              return res;
> >
> > +#ifdef CONFIG_STATIC_SHM
> > +        res =3D make_raw_memory_node(kinfo, addrcells, sizecells,
> > +
> kernel_info_get_shm_mem_const(kinfo));
>=20
> This only covers the hwdom. prepare_dtb_domU() still calls only
> make_memory_node(), so dom0less domUs with xen,shared-mem never get
> memory nodes for their SHM regions again. Please add the same call there.

Okay.

> > +        if ( res )
> > +            return res;
> > +#endif /* CONFIG_STATIC_SHM */
> > +
> >          res =3D make_distance_map_node(d, kinfo->fdt);
> >          if ( res )
> >              return res;

Thank you,
Hirokazu Takahashi.

