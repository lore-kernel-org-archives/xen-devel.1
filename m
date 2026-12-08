Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5C72606A32F
	for <xen-devel@archiver.kernel.org>; Tue,  8 Dec 2026 01:33:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=boeing.com header.i=@boeing.com header.a=rsa-sha256 header.s=selector1 header.b=uaPm9Qsy
Received: from list by lists.xenproject.org with outflank-mailman.1517798.1706516 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xak51-0006q5-D6; Tue, 08 Dec 2026 01:33:19 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1517798.1706516; Tue, 08 Dec 2026 01:33:19 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xak51-0006py-AP; Tue, 08 Dec 2026 01:33:19 +0000
Received: by outflank-mailman (input) for mailman id 1517798;
 Tue, 08 Dec 2026 01:33:18 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <matthew.l.weber3@boeing.com>) id 1xak50-0006ps-1T
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 01:33:18 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xak4z-00F2dH-Ct
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 02:33:17 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <matthew.l.weber3@boeing.com>)
 id 6b175e23-bab6-0a2a0a5309dd-0a2a450cbcce-44
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 02:33:15 +0100
Received: from [23.103.208.75]
 (helo=USG02-BN3-obe.outbound.protection.office365.us)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <matthew.l.weber3@boeing.com>)
 id 6b175e59-f479-0a2a450c0019-1767d04b2943-3
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 02:33:14 +0100
Received: from BNYP110MB2724.NAMP110.PROD.OUTLOOK.COM (2001:489a:200:64c::6)
 by BN8P110MB2515.NAMP110.PROD.OUTLOOK.COM (2001:489a:200:4c2::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.18; Tue, 8 Dec
 2026 01:33:11 +0000
Received: from BNYP110MB2724.NAMP110.PROD.OUTLOOK.COM
 ([fe80::71c1:b7b8:a784:d39f]) by BNYP110MB2724.NAMP110.PROD.OUTLOOK.COM
 ([fe80::71c1:b7b8:a784:d39f%4]) with mapi id 15.21.0639.018; Tue, 8 Dec 2026
 01:33:11 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=boeing.com header.i="@boeing.com" header.h="From:Date:Subject:Message-ID:Content-Type:MIME-Version:x-ms-exchange-senderadcheck"
ARC-Seal: i=1; a=rsa-sha256; s=arcselector5401; d=microsoft.com; cv=none;
 b=fedhhS8pttwwguPmkQmMcGyXGODKYFIBZiuzRSYY4eQofvgyfJeMXyBP/gfmpCSfa6tKwJ9DvEBFO5rNADbc+W44ZUqxSpm2F4k3GZAp5g4YrN8/rgulExLvK4HzVr35fQqzpU0+TyKgiGNPHtq2Tvm/+rMlqMsisW42gT4v+UGGA1La6XT0LXz372uLflPqfLeOjoNy6nBeUpXdQIBAjmSz33qeLX7pWKeVYLPc5991bMxBgbdHGtNP9obqvgB/CLngqk6bKgi0hP8Z0caizhQ6Uk7PGkAtZ51K5Sy6Egj4Rm+t6MXhfgs/cx6KMYAiZLguVK/vvaNzE086/6TR6g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector5401;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=p1Zc+cD5MoYEFSt5AeFUu9yRdv46TKn8Fnf97uW+MFo=;
 b=mlkPgdHGPg+X+YR/pN0ZVn/OGDrPLhb3Vxm9ByytTSC3yP7X7o1H/wsKmRhPj/vsT1WG5zdotxJspSdMAA66suZPJvwttPYRGS0SIkSC81zBvMNR6/0PpsB2kZdwWxIOX0ddZrMJrLq52PX0Coaoyx93VtoXpIs1f5vubl1OE33+0mvBpHeqxtIwhSDZF5TZZx8rYPLhM9zuU0zSivKapEXKGc0HSMzKfG+VvhThYPrMoWUvzGlWvskW3FsKuXHVDx1y1Wj1ZCujyu82E2BV4bMJxiRlsUVmsUHJuwdbm7NOLJVmAwFImeln5vZL7JJ7RiNy+vaC/K/CX7fPOLS+2Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=boeing.com; dmarc=pass action=none header.from=boeing.com;
 dkim=pass header.d=boeing.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=boeing.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=p1Zc+cD5MoYEFSt5AeFUu9yRdv46TKn8Fnf97uW+MFo=;
 b=uaPm9QsyOik+mGmURDguqcos1cvNjIyM5b8Q/hWx9LwlMdnSEqcmtZojf1SuzHctIRyfxK2WOdj4+VEbjijUzukzBmaI0BeuiAVu/wD9tcW191u8IK+9gWoR/ip8h5mYATNmIJdOOY0k+isMbLcREhw3hDjRCk0OPcq+wRf7YCg=
From: "Weber (US), Matthew L" <matthew.l.weber3@boeing.com>
To: "Halder, Ayan Kumar" <ayankuma@amd.com>, Vitalii Komisarenko
	<vitalii.komisarenko@mind.be>, "xen-devel@lists.xenproject.org"
	<xen-devel@lists.xenproject.org>, "Whitehead (US), Matthew A"
	<matthew.a.whitehead@boeing.com>
Subject: RE: [EXTERNAL] Re: [PATCH] Add design note for using ceedling for
 tests
Thread-Topic: [EXTERNAL] Re: [PATCH] Add design note for using ceedling for
 tests
Thread-Index: AQHdhXBvI2CGgjPWS0mI175Z838/n7dSWp4w
Date: Tue, 8 Dec 2026 01:33:10 +0000
Message-ID:
 <BNYP110MB27244678585EDFF6CA6EC497F356A@BNYP110MB2724.NAMP110.PROD.OUTLOOK.COM>
References: <20261124152947.1403644-1-vitalii.komisarenko@mind.be>
 <efe25d3f-7a4c-4de4-932b-3c7ea4aea952@amd.com>
In-Reply-To: <efe25d3f-7a4c-4de4-932b-3c7ea4aea952@amd.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=boeing.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BNYP110MB2724:EE_|BN8P110MB2515:EE_
x-ms-office365-filtering-correlation-id: 9217bd7e-1421-4008-ff24-08df54cb3855
x-ms-exchange-senderadcheck: 1
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|18002099003|22082099003|38070700021|10067099003|260925022911599003|260925021911599003|260925021311599003|261026121527099003|261026140227099003|261021121427099003|261022105027099003|261022075727099003|261028144727099003|261102123227099003|261009223027099003|56012099006|4143699003|6133799003;
x-microsoft-antispam-message-info:
 g84lkGoDTf4eMtZbnbt+PhKW0oalhZWl37cIr5MaYSFIGH/BtbmQ9j3ATJpoWUusYO25J7kRv28hZqfbSMizaPjaMvhfqqGRzLqWGoPamCI5mtV8posq5vrt8SjrbSCB9xXLQ667VxJMSoKQ/LxIZi5pc8K2XpbuZ8rORoFCdb3lrBu76AS3HcJzCZMT9hzmj+W4qt49/QWvhL3/6VhV+TaU5jVR32Zp+nHBiwuotOEzlZADH3TX76YUCn9Rf5sc2mm4hwq6yNkYEWm7K2W1vYTPSZ80VMSJcX+dF2j5lIDRMvxObLDn3TR1wSlloHVmq/jzg+71wnRD7hevO3L0ZXoL6PKXyJS4Z9TBE2Yn2EfWYVRA5hph7iow8IyG6CGnWypx9QSY1zZAEXHfmixdala56lMe5VeSIcA6fsGLOBRqil0lOUNoMZ/qgWPkIiIcta4oKmZ2TyjagnVXanKnFNI0hNgrveTbV/Nwre0wCyaVzVqeAX6p4PrAHGtCe8sSRzaOMwQ4F09c6DZvMHHU/tTNTt6Vo9hT4CPLpktdibcjq6yDvwNcVtVBQEM6VVkmY9WQ7IgXdtaXUiGY6TVNBwze41jfLHZOzGIl8MnA1e/VFa53zwRkxqrtk1xWc2YoPD+6Jsibdx3gj7mF00Q8BQXBsfrE76Fq+j29T3jJha0lxeb7Azl1Z+eg61Sort0rlcTl4qmy7lnjsWIIMAVc57fhVLyOlblO+I6+5bxmMmg=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BNYP110MB2724.NAMP110.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(18002099003)(22082099003)(38070700021)(10067099003)(260925022911599003)(260925021911599003)(260925021311599003)(261026121527099003)(261026140227099003)(261021121427099003)(261022105027099003)(261022075727099003)(261028144727099003)(261102123227099003)(261009223027099003)(56012099006)(4143699003)(6133799003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?N2ZjR3M1UThkRWo5RFJkdzV3dFAwOXpWaXpGQ1BDV21lNEw0N1lLNkZZWVUx?=
 =?utf-8?B?blNDMDEwbFF2VEJ3T1hISlJETWNmK3FLS0dSTHpSOWJKNE0wWWdkRldYOFp5?=
 =?utf-8?B?dlNNdFNkejVCSHFtNUc2OXZhMFNHcmNyV3JJUmFPbjc0cDVnajdiTElEdFNN?=
 =?utf-8?B?dkExSWJZM3dweDJaL2NRRXF4VUlqalY3elNpd055VEoycWo2bzRqOXo5b0Fj?=
 =?utf-8?B?ZFZmL3BBbjVUYzhycjVKZXlUL3pFQlRBaU1lbDcyeFNHU0FoNGZmNklYa1dH?=
 =?utf-8?B?S3hLUnVJWlo0cElvWG1JRVM2ZXdoWTJwSGRvVXI3RnJBSlIvUDc4SnBXYVVM?=
 =?utf-8?B?aUpDZlg0a01uOWZXczdEM2NFWDF5SFJxTjh0eWYvcEkzNllnQ1YrVFdvYnhJ?=
 =?utf-8?B?ME5sQmhqb3JLN1NiZnRURHNNU0RXMjFBcUR3c1VDekZLNGlhZktiMHdxRUNL?=
 =?utf-8?B?dUR3N09yV3JCSnd1SGNndEpGZ05ra3R2WnZjVFRKTnR6MUgzMEtad3pqdzNl?=
 =?utf-8?B?WjZ4d1d6V0lIWHQwcWZmN0phdnBQOS9RcjVDWHh2K1IvOERMLzh4UXR5bDdO?=
 =?utf-8?B?U2RnQ1BkVmEyOHJxVEhkamdYR2NEazZJQVcvSzkwSkxMbWxIRlYyNWxreitw?=
 =?utf-8?B?UnpjRm9uOUVtem1kRkFlT3JMT3F5cnBQdFg4UmErYlZQOFRUc2NYSE9EVGd1?=
 =?utf-8?B?N0c1WGtibCtVbThaS3hSWG9GM1ZkdGJwTXc4V2JoTjNxamlsaVNJM0YzbVhN?=
 =?utf-8?B?YTBneUNwVlI4Y0NTN3ArWFFkUUhoOE9sSWlrTngvMlBqMnEvekVEeWE2YnZK?=
 =?utf-8?B?ZDh5QThhL0g0SEtreS9FU2thcytwb2lZSmVsMlpIRGwrMElYZjk4dW9nSDh0?=
 =?utf-8?B?b1IydmNwTUhJbC9ERlo5cVNNbmpJQ3F2M3pWWEJHU0dtREsyblhoa1FBUnlW?=
 =?utf-8?B?bFpLRHI0Nklic1d0TENvTFBEY0doMjBnNnYvODZ2NlJqb2RyU0RVWmlnWVNl?=
 =?utf-8?B?QXpwZ0ZqbnZ1UW9JcGVMZE9MYWNkbHZwNUxrQVBaNGZMaGdpemxlWU8zZ3ds?=
 =?utf-8?B?d2xWTkFjRysrMmFicjdBbVljK2RxUEVyMTVaYkFxdFlJNGNlNkNGbGVyQnZP?=
 =?utf-8?B?YVMrVVFvN2FsQjZWMHgzU3JHRk5XRE5OOHg0S3dIV096c0xRQVhVUWNycTlI?=
 =?utf-8?B?ZWV5Skx6eXdIcm9SV1ZGZlB4WUpEMnJydkFGcm8yNm5rSWx1dm16anBHVkVE?=
 =?utf-8?B?dHoyT1dodTZSR2RmNnYvRnF6QkRNZ2xlaTZ4K1NSUnlMTTh5Q2lDcjRvWGNR?=
 =?utf-8?B?V05TNDVKOHorZEx3bGdCWVFkNEJZaWx3NVc1SmwrSTc5cURWUGdvVS9KZzJS?=
 =?utf-8?B?cUh2c2hBRjJ0QzdDWmNvLzEwVVRNeHI3Z2RzamZYQVhsRnBESENOOHFDdVlM?=
 =?utf-8?B?SFE3TDd6dTB2aHR3MHhMYzV2bUl0SzJiUkRzeWd3dlZOQVNkY1licVZ4N2Rp?=
 =?utf-8?B?bnlHeEVqSnQxdmdsVzFDOEIyaExjZXhhQ3ppc0t5NTdhUkpqR0wvQytoM1Q2?=
 =?utf-8?B?cERwTnNtc2xwdWk4NE84SkZ2RHBpdTNWRmRyTUpaa3lTYk03K3IxVlVQMTEw?=
 =?utf-8?B?N0ZjbkFmQ2U5S2trRiswL0lDcTc2SVBhUUM5OUNJaDh6SVNabU9qbXczalFm?=
 =?utf-8?B?eVhsQTdHL1dNK0pqUHBGbkR6MzZ1eUNaUzVRSWYvVnNoUGRZNHFkUE90VnZh?=
 =?utf-8?B?dlk3WGd2Rzl6Nm5NdDZKK1JnYmhCSk5rR1QyUTJhSzczMzY4ZC8rZmxOd3hl?=
 =?utf-8?B?a3pxaFV4S3RUaEZoMkZiL1UzWjRVd3RGbmgzQlBxOUZVVmgxY2RDNm1rNWF1?=
 =?utf-8?B?Qklveng1S3hBNVBkZ2tDOVpEdTFOQ3dncmJ3Z0xjSTRvZjNuTWF1VzBVNGhV?=
 =?utf-8?B?TEhPZUtpekZEY2NnMVNKaHZOR2htcWJRVGJQRzN2aW1uWndtUlJhUFpjcTd6?=
 =?utf-8?B?RmZKZS93NmFxamwzS0F5ZUpnRkNTb1hGSlpmbWM3dzRRd0RaMmVXaHVWOC9G?=
 =?utf-8?B?OXNhZEZCcnlzLzhxeXNxS2c0TFlqbjlmck56KzNHY21sQ0loN1RtT2oxU2VP?=
 =?utf-8?B?VmpZd2s4TVY3SzdNTHlHdC91VUw0bVYzTTU0bHRlTkRpNnp6Y1ZLUWtpMVVi?=
 =?utf-8?B?TzlUNk9VRmhXMFpRaDB1ZmY5S1V4Tnh5cjdZVW5ETzdsVXY3VlZjbjRNMUFr?=
 =?utf-8?B?YXFDWVdnSHJMcmxsRG12M3RyWTZBPT0=?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: boeing.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BNYP110MB2724.NAMP110.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 9217bd7e-1421-4008-ff24-08df54cb3855
X-MS-Exchange-CrossTenant-originalarrivaltime: 08 Dec 2026 01:33:10.9993
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: bcf48bba-4d6f-4dee-a0d2-7df59cc36629
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN8P110MB2515
X-purgate-ID: tlsNG-d25034/1796693595-020C1A5B-E503C464/0/0
X-purgate-type: clean
X-purgate-size: 3720
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

QXlhbiwgYWxsLA0KDQo+IC0tLS0tT3JpZ2luYWwgTWVzc2FnZS0tLS0tDQo+IEZyb206IEhhbGRl
ciwgQXlhbiBLdW1hciA8YXlhbmt1bWFAYW1kLmNvbT4gDQo+IFNlbnQ6IFN1bmRheSwgRGVjZW1i
ZXIgNiwgMjAyNiA0OjU2IEFNDQo+IFRvOiBWaXRhbGlpIEtvbWlzYXJlbmtvIDx2aXRhbGlpLmtv
bWlzYXJlbmtvQG1pbmQuYmU+OyB4ZW4tZGV2ZWxAbGlzdHMueGVucHJvamVjdC5vcmc7IFdlYmVy
IChVUyksIE1hdHRoZXcgTCA8bWF0dGhldy5sLndlYmVyM0Bib2VpbmcuY29tPjsgV2hpdGVoZWFk
IChVUyksIE1hdHRoZXcgQSA8bWF0dGhldy5hLj4gd2hpdGVoZWFkQGJvZWluZy5jb20+DQo+IFN1
YmplY3Q6IFtFWFRFUk5BTF0gUmU6IFtQQVRDSF0gQWRkIGRlc2lnbiBub3RlIGZvciB1c2luZyBj
ZWVkbGluZyBmb3IgdGVzdD4gDQo+IEVYVCBlbWFpbDogYmUgbWluZGZ1bCBvZiBsaW5rcy9hdHRh
Y2htZW50cz4gDQo+IEhpIFZpdGFsaWk+IA0KPiBPbiAyNC8xMS8yMDI2IDE1OjI5LCBWaXRhbGlp
IEtvbWlzYXJlbmtvIHdyb3RlOg0KPiBQbGVhc2Ugd3JpdGUgYSBjb21taXQgbWVzc2FnZSBleHBs
YWluaW5nIGluIGJyaWVmIHdoYXQgaXMgdGhlIGRlc2lnbiBub3RlIGlzLg0KPiA+IFNpZ25lZC1v
ZmYtYnk6IFZpdGFsaWkgS29taXNhcmVua28gPHZpdGFsaWkua29taXNhcmVua29AbWluZC5iZT4N
Cj4gPiBTaWduZWQtb2ZmLWJ5OiBIdWdvIENvcm5lbGlzIDxodWdvLmNvcm5lbGlzQGVzc2Vuc2l1
bS5jb20+DQo+ID4gLS0tDQo+ID4gICAuLi4vZnVzYS1jZWVkbGluZy1kZXNpZ24tbm90ZS5yc3Qg
ICAgICAgICAgICAgfCA1NzUgKysrKysrKysrKysrKysrKysrDQo+ID4gICAxIGZpbGUgY2hhbmdl
ZCwgNTc1IGluc2VydGlvbnMoKykNCj4gPiAgIGNyZWF0ZSBtb2RlIDEwMDY0NCANCj4gPiBkb2Nz
L2Z1c2EvdGVzdF9mcmFtZXdvcmsvZnVzYS1jZWVkbGluZy1kZXNpZ24tbm90ZS5yc3Q+ID4NCj4g
PiBkaWZmIC0tZ2l0IGEvZG9jcy9mdXNhL3Rlc3RfZnJhbWV3b3JrL2Z1c2EtY2VlZGxpbmctZGVz
aWduLW5vdGUucnN0IA0KPiA+IGIvZG9jcy9mdXNhL3Rlc3RfZnJhbWV3b3JrL2Z1c2EtY2VlZGxp
bmctZGVzaWduLW5vdGUucnN0DQo+ID4gbmV3IGZpbGUgbW9kZSAxMDA2NDQNCj4gPiBpbmRleCAw
MDAwMDAwMDAwLi40YmVlMGI5Yjc0DQo+ID4gLS0tIC9kZXYvbnVsbA0KPiA+ICsrKyBiL2RvY3Mv
ZnVzYS90ZXN0X2ZyYW1ld29yay9mdXNhLWNlZWRsaW5nLWRlc2lnbi1ub3RlLnJzdA0KPiA+IEBA
IC0wLDAgKzEsNTc1IEBADQo+ID4gKzpvcnBoYW46DQo+ID4gKw0KPiA+ICs9PT09PT09PT09PT09
PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09DQo+ID4gK1VuaXQgVGVzdGlu
ZyBYZW4gZm9yIEZ1bmN0aW9uYWwgU2FmZXR5IHdpdGggQ2VlZGxpbmcgDQo+ID4gKz09PT09PT09
PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT0NCj4gPiArDQo+ID4g
KzpEYXRlOiAyMDI2LTEwLTI3DQo+ID4gKzpBdXRob3I6IFZpdGFsaWkgS29taXNhcmVua28sIEh1
Z28gQ29ybmVsaXMNCj4gPiArOkF1ZGllbmNlOiBYZW4gRnVTYSB0ZWFtDQo+ID4gKzpQdXJwb3Nl
OiBEZXNpZ24gbm90ZSAtLSB0aGUgYXBwcm9hY2gsIHJhdGlvbmFsZSBhbmQgZGV2ZWxvcGVyIGd1
aWRlIGZvciB3cml0aW5nDQo+ID4gKyAgICAgICAgICBYZW4gZnVuY3Rpb25hbC1zYWZldHkgdGVz
dCBwcm9jZWR1cmVzIHdpdGggQ2VlZGxpbmcuDQo+ID4gKzpTdGF0dXM6IERyYWY+IA0KPiBXZSBz
aG91bGQgaGF2PiANCj4gTWFpbnRhaW5lcnM6IE1hdHQgV2ViZXIgKG1hdHRoZXcubC53ZWJlcjNA
Ym9laW5nLmNvbSksIE1hdHRoZXcgV2hpdGVoZWFkDQo+IChtYXR0aGV3LmEud2hpdGVoZWFkQGJv
ZWluZy5jb20+PiANCj4gSSB3YW50IHRvIGNvbmZpcm0gd2l0aCBNYXR0IGFuZCBNYXR0aGV3IGlm
IHRoZXkgYXJlIG9rPiANCg0KQ29uZmlybSwgdGhpcyB3b3JrcyBmb3IgbWUgYXMgd2VsbCBhbmQg
aGVyZSdzIGEgc2xpZ2h0bHkgdXBkYXRlZCB0ZXh0Lg0KTWF0dGhldyBMIFdlYmVyIDxtYXR0aGV3
Lmwud2ViZXIzQGJvZWluZy5jb20+DQoNCj4gPiArDQo+ID4gKy4uIGNvbnRlbnRzOjoNCj4gPiAr
ICAgOmxvY2FsOg0KPiA+ICsgICA6ZGVwdGg6IDINCj4gPiArDQo+ID4gK1N1bW1hcnkNCj4gPiAr
PT09PT09PQ0KPiA+ICsNCj4gPiArVGhlIFhlbiBGdW5jdGlvbmFsIFNhZmV0eSAoRnVTYSkgZWZm
b3J0IHZlcmlmaWVzIGVhY2ggbG93LWxldmVsIA0KPiA+ICtyZXF1aXJlbWVudCB3aXRoIGV4ZWN1
dGFibGUgdGVzdCBjb2RlIC0tIGEgKnRlc3QgcHJvY2VkdXJlKiAoVFApIC0tIA0KPiA+ICt0aGF0
IHRyYWNlcyBiYWNrIHRvIHRoZSByZXF1aXJlbWVudCBpdCBjaGVja3MuICBXZSB3cml0ZSB0aG9z
ZSBUUHMgDQo+ID4gK3dpdGggKipDZWVkbGluZyoqICh0aGUgVW5pdHkgYXNzZXJ0aW9uIGxpYnJh
cnkgYW5kIHRoZSBDTW9jayBtb2NraW5nIA0KPiA+ICtnZW5lcmF0b3IsIG9yY2hlc3RyYXRlZCBi
eSBDZWVkbGluZykuDQo+ID4gKw0KDQpbc25pcF0NCg0KVGhhbmtzIGZvciBwdWxsaW5nIHRoZXNl
IGRldGFpbHMgdG9nZXRoZXIgYXMgdGhleSBzZXQgYSBwYXR0ZXJuIGZvciB0aGUgd29yayBhaGVh
ZCBhbmQgZGVmaW5lcyBhIHN0YXJ0aW5nIHBvaW50Lg0KDQpSZXZpZXdlZC1ieTogTWF0dGhldyBM
IFdlYmVyIDxtYXR0aGV3Lmwud2ViZXIzQGJvZWluZy5jb20+DQo=

