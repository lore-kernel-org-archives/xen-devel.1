Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4349B606A682
	for <xen-devel@archiver.kernel.org>; Thu, 24 Dec 2026 10:09:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=Dcrhv+Da
Received: from list by lists.xenproject.org with outflank-mailman.1547818.1722271 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgfl0-0004BM-VA; Thu, 24 Dec 2026 10:09:10 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1547818.1722271; Thu, 24 Dec 2026 10:09:10 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgfl0-0004BF-RY; Thu, 24 Dec 2026 10:09:10 +0000
Received: by outflank-mailman (input) for mailman id 1547818;
 Thu, 24 Dec 2026 10:09:10 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <taka@valinux.co.jp>) id 1xgfkz-0004B8-8K
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 10:09:10 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgfky-009fEs-LQ
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 11:09:08 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b2cef16-2eae-0a2a0a5409dd-0a2a4502840e-26
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 11:09:07 +0100
Received: from [52.101.229.104]
 (helo=TY3P286CU002.outbound.protection.outlook.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b2cef40-4900-0a2a45020019-3465e5685390-3
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 11:09:06 +0100
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:458::18)
 by OS9P286MB4288.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:2c4::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Thu, 24 Dec
 2026 10:09:02 +0000
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6]) by OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6%4]) with mapi id 15.21.0731.009; Thu, 24 Dec 2026
 10:09:02 +0000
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
 b=k/wMRijN/ctI+1dmnAFzqqnTpZptqZKeNFg93LXsScVRBaPUnPt2+xxq6Xf9l6/ZnVYQPX0B5fI/udOHiKAfvwEEHGMNPX/srfzQi44X1YoqfwN8kBhgxlQr10Ymrk5ZmHdCMLFKA89X/eTIrSvPq2qILnO/S3B3IGRDqDtMuPoQVeUxJHSnIIvFgxDQte66YbuQpJD7q+TDrCsQkFygmvhrDZW4h3LqKrCkfggqjPTVe4TbZgGwbWtn3dsoZLbE8Bhw62siAIcwAFfg+GSs1rTHifQfzfz2Rf76ytGOwTxbl4Ao1S/p+uegOH0tQlHK/xxlwQxm6PKjXtURnaoQxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sFSTUzcNweTA9JjHzCIvAzModvYXAUdJZ1g890xrYWg=;
 b=lxTSjPnPkY95jA/X4S+/HR0hEdxxrGHWdBHrEJDoWTVNw25XnLMy4W2GEbLDPu4L76cHkd16Po1A2721bJgMn/uN7cUT7jL/8FsbnkbOu/Aaht+Z4GEcY4JTIXjZ6ebtNx7/RQA5KoYgWU9ya13mVyrJKQ+jcSXSVRla7d800MQ2fD3dhz1pXHuwVJFwkOhI0mzAMYTX0RrHQTofyhSDPMiEButcRPztSXIwpa6iooL1XG1FB5oJvWxu1KxI4zpMYOiCV0wOV81CcswFICJkyFrz6rseAlXGKEo9xVgvp6xUkU3ozfrVb41/Tv7umzWSEmaVMiqbLILV0wzzsvoEdg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sFSTUzcNweTA9JjHzCIvAzModvYXAUdJZ1g890xrYWg=;
 b=Dcrhv+Daz84Cbaqbnwx71II2wABj+h3ba2lij2ZAr1FWni+KXcbElMAJ1hCAqxJa7j+GKdg/uEQoX2HMrKadPHsgXMx252nnPRW+GwumT5pl/kZnjrJ7P8TXtHV8SJmhFjXSUaKr9ZkODB8dWGQN4DTJjBsd2PB2JwQICou6p2g=
From: Hirokazu Takahashi <taka@valinux.co.jp>
To: Stefano Stabellini <sstabellini@kernel.org>
CC: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>,
	"michal.orzel@amd.com" <michal.orzel@amd.com>, "jbeulich@suse.com"
	<jbeulich@suse.com>, Julien Grall <julien@xen.org>, Bertrand Marquis
	<bertrand.marquis@arm.com>, Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>, Anthony PERARD
	<anthony.perard@vates.tech>, Jan Beulich <jan@xenproject.org>,
	=?iso-8859-1?Q?Roger_Pau_Monn=E9?= <roger.pau@amd.com>, Teddy Astie
	<teddy.astie@vates.tech>
Subject: RE: [PATCH v4 11/30] xen/arm: acpi: Apply SRAT memory affinity
 information to membanks
Thread-Topic: [PATCH v4 11/30] xen/arm: acpi: Apply SRAT memory affinity
 information to membanks
Thread-Index: AQHdkT16Bn98JvJ/C0OVKP4Qcj8/o7dpwLgAgAI4VXA=
Date: Thu, 24 Dec 2026 10:09:02 +0000
Message-ID:
 <OS9P286MB72229F21792781BE99D80CEF8226A@OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM>
References: <20261221112107.338468-1-taka@valinux.co.jp>
 <20261221112107.338468-12-taka@valinux.co.jp>
 <d40018b3-c87a-8a0b-f876-2a3fd544c5f2@kernel.org>
In-Reply-To: <d40018b3-c87a-8a0b-f876-2a3fd544c5f2@kernel.org>
Accept-Language: ja-JP, en-US
Content-Language: ja-JP
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: OS9P286MB7222:EE_|OS9P286MB4288:EE_
x-ms-office365-filtering-correlation-id: 953a60b5-bf36-4d79-f5db-08df61a5ef43
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|261223233116899003|23010399003|1800799024|366016|7416014|376014|18002099003|22082099003|10067099003|38070700021|261022105027099003|261028144727099003|261021121427099003|261026140227099003|261102123227099003|261009223027099003|4143699003|56012099006;
x-microsoft-antispam-message-info:
 VjXBI05rbj2ni2XkMNMRXcjrvQ4JDk5+mFbk40YHGqD3tzOu+OrNIQUGY0RUG4Z9BvhM/qypIURYPMY5/8lTateRoj/Kriw8xEfxwscKA74wAcDqQP1Qod/pHJnOytV6PaP2Tl5UoTGgV29Tgl4tcvaYVA12ZH/jpXCBfdK5MBA1IOiSEw4uVxbVym1Rms39irxBiUHuZ0XaM3tdaR8e79Nk6rW/r04gxdnFvS1SzCE/qGPkyqctr8fQNPNeM8PMn2e5rDanzMWBULNn1saQwNKzOFLjF21pnTK7kj8dCSnxf7toDJbhqC02gPXHLdTEZKbBSnIoQnv/e7Ir8BOqVzoh2ajSmKreBYhI6Cxw0lBOOy0VjEjS+lEQRe1GayY82G/DcygcSbjlnqQH/wiZf3/j1IS1ppwEMH7RN8Jm4U20lO8wVQ+n3Eccu7QRVIoLnXQJCMrZh/IySRaGgNrMdi5dYuBZ3hz4dr+5iHi3VnLrZejI+cJTRWRcwOgRYQsSZ6elsr+u34qhRF5p7uMpgFlpSAyB7/LtYFMOqOHf/8iJqDQIAJU3KH2eDVABxKADZq8ZHPLRlAqqG4mHZFxC1zLqZjXzVBqRBHOEcJXVad8B2OMDFM1nH0bwJi8FP1NgNZ3pCe4y9T9gKT3Eb4QZXMNHnNCJ8o5AJtypG+T54PyQJo6OJlpYKw0lgWSgn6/PeM96CI0fF41Sbugt/k0bik5mvDz0Q9bs/PaqQAlabXs=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:ja;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(23010399003)(1800799024)(366016)(7416014)(376014)(18002099003)(22082099003)(10067099003)(38070700021)(261022105027099003)(261028144727099003)(261021121427099003)(261026140227099003)(261102123227099003)(261009223027099003)(4143699003)(56012099006);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?WsbQ5AeVhBid2Zk7JKxwfrM8VpRVmosLPSo4CbbwkmkoJEBDQAT+0dgqMK?=
 =?iso-8859-1?Q?euQ4o8UtYx+n6vwFSlzikJcsZ7NU/oIAq8rMRBI9F7IkJS7LSEEMcEyPn7?=
 =?iso-8859-1?Q?tYhozngb3DGXQnJc2gTlt2fKzuA8cBRFQI2DWTp6KZG/4V7TYj0WG+NrVv?=
 =?iso-8859-1?Q?FGsl1vGuAshYAgXmVxkGAsHq7NHfXaueDIYeERSNVxT/eqPs5t1lDIZmKl?=
 =?iso-8859-1?Q?tnA8LLHfJdEnNMiR1zeR/b2CFnJxBNYb8V+c43H0E8ys+lx+JaTPDcgncx?=
 =?iso-8859-1?Q?NCA1C4r5ngWiOu76myADvTLIoHP8HEnRIz4iydx54LRUC8krfPu9Fn5q90?=
 =?iso-8859-1?Q?8FejM66G6WsL2+vodSrFUNdac9vavgg7cbTc/JWXnoiKY6hcK5bwp+qgPv?=
 =?iso-8859-1?Q?lhZGOA1Mw/EumDk6LwwJ6EJ6CgS2noXTjfh1cPTDReko6E+9yacRJ6jgDQ?=
 =?iso-8859-1?Q?dWklJa3Bp2WAQNv0XFKsK34DrKaOzgxL/JpGyBmOrnmM+BKRjSJcg5npGg?=
 =?iso-8859-1?Q?ab2c/HdQI3sncRvZLXgJlPCh/oMAByL65BRFY6/5NCaDAUNtjUQLgKjaXe?=
 =?iso-8859-1?Q?yii0nuGxOXUHdYoo8J4uccm9M0xP/R/i1f3gNO4OPugO2hI1Zd3yUYR19+?=
 =?iso-8859-1?Q?xBpUBTN+pvCed4ICmRfxCnbQVdXrvW0QFEvjpVEbrwN1f4TNrNDjhszVuK?=
 =?iso-8859-1?Q?NTvfM5E8rLCcdsULrTafL4cbUkaX0iS7fK7qdxz24wIJITd1aCSgtTxdib?=
 =?iso-8859-1?Q?W3U7omndXGMNBmeDaivp9krajw4onOvxMKQVub9VwKvGLqh3dnl+lK96xd?=
 =?iso-8859-1?Q?JMDVDLVk3salGCwpgoYQ4aaddmvBvSl62zGR0iehu4KgazMH5jO/aQBGbl?=
 =?iso-8859-1?Q?WqyFnO38b09Iql14OKNlitUX6ZVdqrWuL2of3Sr/Hd+vtecVfEnN3fTWG6?=
 =?iso-8859-1?Q?wHC+YTYrC+kqyUgu9oQoHD3eZ+3km8yQXGXEpQob5L/iX6jlypnhcaNmvi?=
 =?iso-8859-1?Q?CXOF1MIj5YktS430eFgmWlsyuEROHTD9QFC0GSCVe6HLRs0q4kzU9NPIHQ?=
 =?iso-8859-1?Q?ZYkMOugYyR7SgmgGmblJrbCehRDBQHEt0Poze6IugfqJsH5N38WRIX7vkN?=
 =?iso-8859-1?Q?lccm75eeOozXS+Trsz9DrlBRIh0zWTzWxXDzoXSLXmD/W4vOarojE3/I/5?=
 =?iso-8859-1?Q?b4BX1Noo/KJ6vffYO0GT+hSWHrtlkwHDRP+SjJh/DS3xOWVQsRhhLWjmPE?=
 =?iso-8859-1?Q?YK2oYpq+ndXgtEX0Vq2nm863RLtlOBj9d/xx8tEaFSgqNP6gO0wNLgvL0H?=
 =?iso-8859-1?Q?IHgj/pLrcpLid8RChTlEa82NbehFnMHpiiIy4NM4Z6DXrVKGMktNlerovJ?=
 =?iso-8859-1?Q?isMVD2jiF6lH++akLNLuFfghjb3lEkCFeaZ7z6qPgPnktACaMxpj4BU6Ii?=
 =?iso-8859-1?Q?urzYNzUn1iWcxSToFcqCUXdoOcpbmQG0C9mUWKPyE1mD0sUQsqvx0lC2q4?=
 =?iso-8859-1?Q?5xdzWa7Gzm72sZ3CDWs1acFamPepmYDATZHA9GdOpoSyzC5FYF6IllJ8ee?=
 =?iso-8859-1?Q?WLQqhIfApMkhQEUXi+IgBSw8j64VMLmWxYqahRX+ri3TvoiyqoThwqOJ7o?=
 =?iso-8859-1?Q?1m/rYCct/+p4hYJCYoIYpNCSn0I5NOsSEWcG8GmpiwMySGf1dq2yCz4nz3?=
 =?iso-8859-1?Q?rolD/Nzf5tELD4p+goX4YMvZWvwzvTgshWmtXl3cXWU2cOAcVAxSVgafXM?=
 =?iso-8859-1?Q?gNrMLYBslXnKJyYqAnEDgUpPMVIU4ND6GvJnVZmyQoZjwu?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 953a60b5-bf36-4d79-f5db-08df61a5ef43
X-MS-Exchange-CrossTenant-originalarrivaltime: 24 Dec 2026 10:09:02.1178
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: D0i9qjFuYwKOgxZd4FfiR+dLks6ZKZR5aQuw/Q2Cl0+M0dePmMr7mjL0TLWKFlgT25eGhWHKnotFmP3lqRqooA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS9P286MB4288
X-purgate-ID: tlsNG-720697/1798106947-F31926C6-FE74C4C3/0/0
X-purgate-type: clean
X-purgate-size: 3425
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Stefano,

> > +nodeid_t pxm_to_node(uint32_t pxm)
> > +{
> > +    unsigned int i;
> > +
> > +    if ( (pxm < ARRAY_SIZE(pxm2node)) && node_found(pxm, pxm) )
> > +        return pxm2node[pxm].node;
>=20
> If the SRAT is rejected (numa_fw_bad()) or NUMA is off, pxm2node[]
> keeps its entries and this still hands out a node that was never
> brought online. Please return NUMA_NO_NODE first when numa_disabled().

Okay.
=20
>=20
> > +    for ( i =3D 0; i < ARRAY_SIZE(pxm2node); i++ )
> > +        if ( node_found(i, pxm) )
> > +            return pxm2node[i].node;
> > +
> > +    return NUMA_NO_NODE;
> > +}


> > +static int __init membank_assign_numa_node(struct membanks *mem,
> > +                                           paddr_t srat_start,
> > +                                           paddr_t srat_size,
> > +                                           nodeid_t node)
> > +{
> > +    paddr_t srat_end =3D srat_start + srat_size;
> > +    unsigned int i;
> > +
> > +    for ( i =3D 0; i < mem->nr_banks; i++ )
> > +    {
> > +        paddr_t bank_start =3D mem->bank[i].start;
> > +        paddr_t bank_end =3D bank_start + mem->bank[i].size;
> > +        paddr_t ov_start =3D max(bank_start, srat_start);
> > +        paddr_t ov_end =3D min(bank_end, srat_end);
> > +        unsigned int extra_banks;
> > +
> > +        if ( ov_start >=3D ov_end )
> > +            continue;
> > +
> > +        extra_banks =3D (bank_start < ov_start ? 1 : 0) +
> > +                      (ov_end < bank_end ? 1 : 0);
> > +
> > +        if ( mem->nr_banks + extra_banks > mem->max_banks )
> > +        {
> > +            printk(XENLOG_ERR
> > +                   "NUMA: Too many memory banks after splitting for SR=
AT\n");
> > +            return -ENOSPC;
> > +        }
> > +
> > +        if ( extra_banks > 0 )
> > +        {
> > +            memmove(&mem->bank[i + 1 + extra_banks], &mem->bank[i + 1]=
,
> > +                    (mem->nr_banks - i - 1) * sizeof(mem->bank[0]));
> > +            mem->nr_banks +=3D extra_banks;
> > +        }
> > +
> > +        if ( bank_start < ov_start )
> > +        {
> > +            mem->bank[i].size =3D ov_start - bank_start;
> > +            i++;
> > +            mem->bank[i] =3D mem->bank[i - 1];
> > +        }
> > +
> > +        mem->bank[i].start =3D ov_start;
> > +        mem->bank[i].size =3D ov_end - ov_start;
> > +        set_numa_nodeid(&mem->bank[i], node);
> > +
> > +        if ( ov_end < bank_end )
> > +        {
> > +            i++;
> > +            mem->bank[i] =3D mem->bank[i - 1];
> > +            mem->bank[i].start =3D ov_end;
> > +            mem->bank[i].size =3D bank_end - ov_end;
> > +            set_numa_nodeid(&mem->bank[i], bank_start < ov_start ?
> > +                            get_numa_nodeid(&mem->bank[i - 2])
> > +                            : NUMA_NO_NODE);
>=20
> The node given to the part of the bank after the SRAT range depends
> on where the range starts:
>=20
> - range starts inside the bank: bank[i - 2] is the head of the same
>   bank, so the tail keeps the bank's original node;
> - range starts at or before the bank: there is no head, and the tail
>   gets NUMA_NO_NODE.
>=20
> Is that intended? If not, save the bank's node before splitting and
> use it for the tail in both cases.

I will fix it.

Thank you,
Hirokazu Takahashi.

