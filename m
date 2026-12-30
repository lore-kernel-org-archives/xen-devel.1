Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8A55606A31F
	for <xen-devel@archiver.kernel.org>; Wed, 30 Dec 2026 00:47:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=kLuoN9U9
Received: from list by lists.xenproject.org with outflank-mailman.1552376.1723981 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xihqM-0005Xg-Dk; Wed, 30 Dec 2026 00:47:06 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1552376.1723981; Wed, 30 Dec 2026 00:47:06 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xihqM-0005XN-7a; Wed, 30 Dec 2026 00:47:06 +0000
Received: by outflank-mailman (input) for mailman id 1552376;
 Wed, 30 Dec 2026 00:47:05 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <taka@valinux.co.jp>) id 1xihqJ-0005XH-25
 for xen-devel@lists.xenproject.org; Wed, 30 Dec 2026 00:47:05 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xihqH-00BvTX-Pn
 for xen-devel@lists.xenproject.org; Wed, 30 Dec 2026 01:47:01 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b3453e5-02d0-0a2a0a5309dd-0a2a450ab26e-28
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 01:47:00 +0100
Received: from [52.101.229.129]
 (helo=TY3P286CU002.outbound.protection.outlook.com)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b345482-f2d2-0a2a450a0019-3465e581a1a0-3
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 01:47:00 +0100
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:458::18)
 by TYCP286MB2864.JPNP286.PROD.OUTLOOK.COM (2603:1096:400:307::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.13; Wed, 30 Dec
 2026 00:46:55 +0000
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6]) by OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6%4]) with mapi id 15.21.0779.007; Wed, 30 Dec 2026
 00:46:54 +0000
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
 b=TEvJeU4ddZwynBAoF8q7uiCi/DSFCdbYQxVTTFgtL2PbN9hGSsps3wCEJgqtiTMR4MPFFj4LVe42eJdHx9o6z5pHpc1UGMYcr8TV1N2Plcz4/QnrAZiGrUc0g4rLfMmMslHHl7z3D+dBtWVT8fG8Qxcs8tUhSxty5fHHZdbYT+GEy+uxK9DDElKo0gjYtcioBFWfJqj4xD8zCTlg9i14Y3fQ8djF8JWFvGT+f7IMhX+qbIAWKA+BxiTrNpYnbfX52QRijSWn0N4XoJrEwHYvq4rQsg36HZzaxwYKIg813pLacVR5WMaCQCM+nW12aJkgrtyKY3WaPACoLsSdgQibjw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FKT06n9rfTzRPYTQWGKy0uvPyuoilUl9xizaOuWaJLk=;
 b=D7jMbB/KajqOp8SWimoWXV3ZZvIxqW8p51RXqvasuHzw1W+l6194oilOhf6FLd91enhMRwjz1mAs4oktKvVdzlDG1tClHYTLqnNUQu9D0cV7nOF3sfyxAJEdXCOmWCptAvISrewIJi7wXQGHrocuGN8YzeqDm3apicdVXYFTya3pGbLTUgGFa4pXbszcSvi60t4+uTvsOPDTh6DM8jG6km4aPEoP8NBi4UN/Q11NNhBnoXIAvA9gtNzr1enNC4BpDL4EzxqIrQ70cDQcQMmr8w22qsyHesp3yYdilzly8y6gyjAjvKx5+yOZVx8XxVCwwmQz22CmU37fSu29UKxKPg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FKT06n9rfTzRPYTQWGKy0uvPyuoilUl9xizaOuWaJLk=;
 b=kLuoN9U9d0Du9lg7Lg/3UqxoZYCtQGwwoQKfQOMHYMaoKtw7O9DRn7AyRb73kborCjCcLzgoPo+ogVk6uCa2R/f2YwTtav1YScRvRyfGo5QOsoJtPKcE9i1Gnx5/uQ8OnSgZBPLWq4QXcCzZt2+xqXaZ0HkDx0wRbGj49D258DM=
From: Hirokazu Takahashi <taka@valinux.co.jp>
To: Stefano Stabellini <sstabellini@kernel.org>
CC: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>,
	"michal.orzel@amd.com" <michal.orzel@amd.com>, "jbeulich@suse.com"
	<jbeulich@suse.com>, Julien Grall <julien@xen.org>, Bertrand Marquis
	<bertrand.marquis@arm.com>, Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>, Anthony PERARD
	<anthony.perard@vates.tech>, Jan Beulich <jan@xenproject.org>,
	=?iso-8859-1?Q?Roger_Pau_Monn=E9?= <roger.pau@amd.com>
Subject: RE: [PATCH v4 21/30] xen/arm: Generate distance-map node for Dom0
 Device Tree
Thread-Topic: [PATCH v4 21/30] xen/arm: Generate distance-map node for Dom0
 Device Tree
Thread-Index: AQHdkT2KdT0Ov9ixe0G1uykRG8rVfbdpy0EAgApgw6CAAJwpUA==
Date: Wed, 30 Dec 2026 00:46:54 +0000
Message-ID:
 <OS9P286MB7222A4D83CFEC1CB72FD7FA58220A@OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM>
References: <20261221112107.338468-1-taka@valinux.co.jp>
 <20261221112107.338468-22-taka@valinux.co.jp>
 <667c9fe8-d427-a7a6-dd65-cf015cdeaccb@kernel.org>
 <TY7P286MB7234183F504460ABF75FE0DF8221A@TY7P286MB7234.JPNP286.PROD.OUTLOOK.COM>
In-Reply-To:
 <TY7P286MB7234183F504460ABF75FE0DF8221A@TY7P286MB7234.JPNP286.PROD.OUTLOOK.COM>
Accept-Language: ja-JP, en-US
Content-Language: ja-JP
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: OS9P286MB7222:EE_|TYCP286MB2864:EE_
x-ms-office365-filtering-correlation-id: fc76fdd9-1eb6-4c46-608f-08df660e66be
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|23010399003|376014|7416014|261223233116899003|1800799024|4143699003|56012099006|38070700021|22082099003|18002099003|261026121527099003|261021121427099003|261026140227099003|261022105027099003|261028144727099003|261102123227099003|10067099003;
x-microsoft-antispam-message-info:
 hFc69u1HCrJr5oMH4JTdH6KbC1y2alOoP/uLnnyG2wKVNDFmcfv3nhouRMtRoxk15A/ZKDrP7vhkmKrKVHDBZrEiJ4CO6X6DjiueyFKGrCv85a0OVhL55oQzamUGtX15mHZM03fPtL05VK4+4rAiM6utgilE63x662xjVE9XU233SOMIdUQw2xpHVzuT345hzqje+uZGpDdBZJPj1K0cSdty7oH64Rsd7xFwSAXqO3S0AHa/8dcJXUYtMM7xTNUcMMVxfhxOJ0OcsTcEwa/pWQIczEVfYc01tUZJUvhWMp3Q4W6OiVpINCYPN1n/+AaKefPFekKpjVhhsFOCC/RbV6FPuCxrgZnM1m0jWSrjm9N4AhPZv5e3sPpaHQ4jknx+HbNZAXJTJbqPY42S8xA1szW1uI3yDPHd/dBNfGlujeujvQl/Ej+LFd4jA8L3dq9YWv+zuA4xal1/4VMw3vSF5EW34M6q72T64IDBNA4PnHXl89Dh793IsDoD3b3be9tojQNd1vT84S6BFVa3qXxQSpdQAvxoJJY8LH0K8oykuC/yBFuaJkxc0cFly5rce8XVihoE15tymwuq4rSxscBmOII+MG3wQxnnTl9X5cD/lV9dWJ8V7yeheyS4CKr2HmbIUDi/l5LHhyIrkByLtrGVBbDH9sOcvlaYETWIeqojCGR/rMX7f253tj9Wj389NzYul9pSa2ShhjX6uUBs5i6A3ylTxsYMQNe86ThPzfzuNlA=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:ja;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(7416014)(261223233116899003)(1800799024)(4143699003)(56012099006)(38070700021)(22082099003)(18002099003)(261026121527099003)(261021121427099003)(261026140227099003)(261022105027099003)(261028144727099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?62JKlsTQZ0PoE41QsTlQtg1yWSa/kQFBRLHgBcHjAeBj6CfeR2pDCjlBUM?=
 =?iso-8859-1?Q?to2chTIJxJQfEKYnKDEri1HOtKOzjnCU5h/urWyC0i8FAX9nVzuMZj2tzC?=
 =?iso-8859-1?Q?T4bKQ7e3aI+mnfVb4sfqIWtX5zc1VCwkrd2apvYAO1E1vJLwVW5HlpZ1fR?=
 =?iso-8859-1?Q?Jt4kyOiuN6E8V5m4F+XKrid6NPtnLVOJC1PUGUtVBMGdS1KnyStEUPQw9h?=
 =?iso-8859-1?Q?QRMTqITjtbBdHMhoVGplczlVONVr8dRsWP98ntDtzNT2RbhUwG7LLHlFR4?=
 =?iso-8859-1?Q?EbymtYkoFKDbKmAt5sNh581FwNEcPv4uH8VnnVGDYxGGQCbWZrvWXjWECZ?=
 =?iso-8859-1?Q?GFzmoICQbo8kWfwIYdJkSSoTsOt7NkFDyEGbg62Bk3e0bd0NB1oEri/stq?=
 =?iso-8859-1?Q?iY2sCT/zMEUYCrrsvRbDZTc64UJ6Vpg7gPp/QBXqBdCPSxFo7h3b1/xj4f?=
 =?iso-8859-1?Q?arloG+LPZZscSgivNF4IFVM3GjbudOhNgnO1xXzxAII3ueCvb6ai4cpQ1i?=
 =?iso-8859-1?Q?eh86WY1YaYZPrwDXw1dwmTvs2beJp8/KGSJOHPDuAmUgwDKCRdopwzhQAg?=
 =?iso-8859-1?Q?owaW4wFpQ2BMj+bp7JX1kzZLE1FZKbTey4TOw0VGk+7ULxgIiRjH7dT5WH?=
 =?iso-8859-1?Q?pSlcMUxlFuucKCjym9yBwP5G5FBpWlIiVaO0sfOLRzUACzi4BCovIXRsAl?=
 =?iso-8859-1?Q?9OJdS4XbwTLlFfNamGFDYCW5mAeCy33Hp7M5CFWIwt2PBVZgKlfvqj3Sfu?=
 =?iso-8859-1?Q?95FReClvovfyxEQHT0gyr2eVpNLpDDg0VN3Ap2haAR6Xp+CHPaG3evdPYd?=
 =?iso-8859-1?Q?N9k53oCDK6XC3FfIgSa5fEBlRR9OMBoCa6mS+fudCP7TeYKqj8xrBTrFZy?=
 =?iso-8859-1?Q?BilqjBDgmYokmeYLOIL9CL2+wgJiMaK63BuA4YsfA8+TClUBpOkcl1y41D?=
 =?iso-8859-1?Q?IUtS1Rwxor5/DDkQi3m5hP6qezMjuNruZz4UxTkWeGYNde8NAxlhBhpQkR?=
 =?iso-8859-1?Q?xS96AK7aQYV/sQtu9uRP0Qib68vr/PkVDcTtDX10elr6lSgH6Dq7vuXe0o?=
 =?iso-8859-1?Q?4DVZr5raaGO22oSZ2ARr77lUDNopOqFKzzCOaCM3zrPI2yBGJ7+v/u46h4?=
 =?iso-8859-1?Q?+O/CUjQZLzSjIDrK+j4B6HL0MetpgXCCdAWwZUjC2EIg4ci1C4ZKN7tg7C?=
 =?iso-8859-1?Q?ptCkAJA1T3C+hFDnSsh2YUr/rpyaHMxGjst2Pf7ow0866KouL7HPtEzccM?=
 =?iso-8859-1?Q?wSMhGXcbgKRj7EGnnTZyrQVDg3tastMUV7VOdA9CtGC+UuvQb5rxYUmZHr?=
 =?iso-8859-1?Q?0jptPuzDdRJ/w+x4OhmK7K/kyUuSBG/mK6ib5Ydia6lmYaxZL/8btttgRE?=
 =?iso-8859-1?Q?NhygmjLSZkOAsyMA6swmgD31d4kbIgdpQG5UK4RVtaa8lTNEVgbWrBSJD9?=
 =?iso-8859-1?Q?+K6KF50Tnr0oJzILT4PdvqmtDOwrBQi/tgfBz0U51Rk7VWSflgVF2mlM8H?=
 =?iso-8859-1?Q?MPduYhy95Vh4TPyB9YIHTB9XCJUjOB1277I2Y7ldDBzbNthS70wG+RMRd9?=
 =?iso-8859-1?Q?SLqDTydUl04CCGcukj3lJeL3a3HEr4RGg7CrrhLF1eGqP0KUI4xm5DHSH8?=
 =?iso-8859-1?Q?cdOSaQw/ISSUhfoxZn6jLz7uc4hJ1O/KHVlsrAx/jBamO/CuDPnwjDt34J?=
 =?iso-8859-1?Q?/pirCf0GeNzfn47UlIDhrmg9uMld1wAMH8VSmWF6WnB7ybze6ts/kTQzIQ?=
 =?iso-8859-1?Q?taBUlmCZLnAeOJiOG98nH99d9VlU5JunfnVNUDMj7nXxH/?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: fc76fdd9-1eb6-4c46-608f-08df660e66be
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Dec 2026 00:46:54.9069
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: yTp6v5P6A4DSVzp8OSWFFZLbuY9I2gSDVT1IhfqPf941INL+z6Z/OLQp2GPDmImaQxX+qEuq7UukEC7zhTHybw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCP286MB2864
X-purgate-ID: tlsNG-4011c0/1798591620-59DDFCFC-CCA5331F/0/0
X-purgate-type: clean
X-purgate-size: 2120
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Stefano,

> > Dom0's memory nodes can be on nodes outside d->node_affinity: Xen falls
> > back to other nodes when the chosen ones are full, and reserved memory
> > sits wherever the hardware has it. Please build the map from
> > d->node_affinity plus the node of every memory bank written to dom0's
> > DT, so that every node dom0 sees has distances.
>=20
> Okay.
>=20
> > Also, a hardware domain built via dom0less never goes through
> > create_dom0(), so its node_affinity is still "all nodes".
>=20
> For now, I would like to target dom0 only.

Turns out it's not hard after all, so I'll address it.
I will use the AND of d->node_affinity and node_online_map
so it still works when d->node_affinity is NODE_MASK_ALL.

> >
> > > +    uint32_t *matrix;
> > > +    int res;
> > > +
> > > +    if ( nr_nodes <=3D 1 )
> > > +        return 0;
> > > +
> > > +    matrix =3D xvmalloc_array(uint32_t, nr_nodes, nr_nodes, 3);
> > > +    if ( !matrix )
> > > +        return -ENOMEM;
> > > +
> > > +    for_each_node_mask(from, d->node_affinity)
> > > +    {
> > > +        for_each_node_mask(to, d->node_affinity)
> > > +        {
> > > +            matrix[count * 3 + 0] =3D cpu_to_fdt32(from);
> > > +            matrix[count * 3 + 1] =3D cpu_to_fdt32(to);
> > > +            matrix[count * 3 + 2] =3D cpu_to_fdt32(__node_distance(f=
rom,
> > to));
> > > +            count++;
> > > +        }
> > > +    }
> > > +
> > > +    res =3D fdt_begin_node(fdt, "distance-map");
> > > +    if ( res )
> > > +        goto out;
> > > +
> > > +    res =3D fdt_property_string(fdt, "compatible",
> "numa-distance-map-v1");
> > > +    if ( res )
> > > +        goto out;
> > > +
> > > +    res =3D fdt_property(fdt, "distance-matrix", matrix,
> > > +                       count * 3 * sizeof(*matrix));
> > > +    if ( res )
> > > +        goto out;
> > > +
> > > +    res =3D fdt_end_node(fdt);
> > > +
> > > + out:
> > > +    xvfree(matrix);
> > > +
> > > +    return res;
> > > +}
> > > +#endif /* CONFIG_NUMA */
> > > +
>=20
> Thank you,
> Hirokazu Takahashi.

