Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18E43606A31D
	for <xen-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:18:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=boeing.com header.i=@boeing.com header.a=rsa-sha256 header.s=selector1 header.b=0eTuF/cU
Received: from list by lists.xenproject.org with outflank-mailman.1518541.1707280 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xawxm-0001NR-Uk; Tue, 08 Dec 2026 15:18:42 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1518541.1707280; Tue, 08 Dec 2026 15:18:42 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xawxm-0001NK-S6; Tue, 08 Dec 2026 15:18:42 +0000
Received: by outflank-mailman (input) for mailman id 1518541;
 Tue, 08 Dec 2026 15:18:42 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <matthew.l.weber3@boeing.com>) id 1xawxm-0001NC-4T
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 15:18:42 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xawxl-00H3qS-Gq
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 16:18:41 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <matthew.l.weber3@boeing.com>)
 id 6b181fc8-e002-0a2a0a5209dd-0a2a4501ae82-28
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 16:18:39 +0100
Received: from [23.103.209.57]
 (helo=USG02-CY1-obe.outbound.protection.office365.us)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <matthew.l.weber3@boeing.com>)
 id 6b181fcd-5bcc-0a2a45010019-1767d13989c3-3
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 16:18:38 +0100
Received: from BNYP110MB2724.NAMP110.PROD.OUTLOOK.COM (2001:489a:200:64c::6)
 by PH3P110MB2549.NAMP110.PROD.OUTLOOK.COM (2001:489a:200:1c3::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.639.19; Tue, 8 Dec
 2026 15:18:34 +0000
Received: from BNYP110MB2724.NAMP110.PROD.OUTLOOK.COM
 ([fe80::71c1:b7b8:a784:d39f]) by BNYP110MB2724.NAMP110.PROD.OUTLOOK.COM
 ([fe80::71c1:b7b8:a784:d39f%4]) with mapi id 15.21.0639.018; Tue, 8 Dec 2026
 15:18:34 +0000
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
 b=AWjsJTqQlri2mZYIL7RqdIR1GN1EqMTtwsngeFURoh4qV0RsYu+CrSRVMmv0JQnfR+PC80C6XJ3fi3rn5MVb9T6hMcmcIEi/ndKstLbyC02DLkJkb57jbRT1cEe0qnG0+Cz1wWjfWfoDSHniBU5F30B1kfvERdjYQvjorjgdi2awIAe75vnLij0FKP+SelDiNyHS9bT9QLO+aSlrx4FJ2CBvPST40KbWSZfdRfgP3MowFgTjlKJR97sJX9otX7wMm7txwvWqB0WCMiBbKYcwB8W/M/FUYj8bDtMoUV2h858Upb1R/7mpt4jzF4hA0cwJLRbWhtIR6QQNftzNG2kiMA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector5401;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cEENoHBgB3YgJHaVb+tr3S/Y9sjmkBHwls8wmn6SqC4=;
 b=EL1vVqJ1XHPIiwTB1bI8m6JBnzHCHIb1l3FvZi8EV8y0WaQIquXdiKNzWfQiJa1GtreFUOI0dvwHPPExtLPLSJJxo1GPLB2rodwO8V5e1b1jef9nf5ZemgkgQgsL/DSrDjk27XzBW+m1Tjcyg+ubrrBUdDVpxk+slOFTeI8MAFW+6uibBq4MKbG5lscvGSoKXTbzPZsUYUDmF44U4dcVZHVhIFTSdT2n9kDS0WPXD9+b2zxb7g/2VesYaMKnPWwLEDPN6PfjBwpzb+7XvcfWdF12J508u+J2/uY0rgAH1PgmZPn9HR2/aYElLxbQw/A1lG4aW16p4YoBOBSVmKgCJw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=boeing.com; dmarc=pass action=none header.from=boeing.com;
 dkim=pass header.d=boeing.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=boeing.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cEENoHBgB3YgJHaVb+tr3S/Y9sjmkBHwls8wmn6SqC4=;
 b=0eTuF/cUUaG74Qz5Mq8ZBeWgPbojQGYiELoq3FV+wiLtKbXlNTkQOiZP3Bf+J9SC6PXF7j9C5OYYkdKRsMZg/MC4+VimTW9CP1z43KHiBX/UZUUop2vH2n46YYnup3QC4JkxicuVqbbEveVzygEK68DfITxt4irN5kQ3BoPwNfQ=
From: "Weber (US), Matthew L" <matthew.l.weber3@boeing.com>
To: "Weber (US), Matthew L" <matthew.l.weber3@boeing.com>, "Halder, Ayan
 Kumar" <ayankuma@amd.com>, Vitalii Komisarenko <vitalii.komisarenko@mind.be>,
	"xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: "hugo.cornelis@mind.be" <hugo.cornelis@mind.be>, "Whitehead (US), Matthew
 A" <matthew.a.whitehead@boeing.com>
Subject: RE: [EXTERNAL] Re: [PATCH] Add design note for using ceedling for
 tests
Thread-Topic: [EXTERNAL] Re: [PATCH] Add design note for using ceedling for
 tests
Thread-Index: AQHdhXBvI2CGgjPWS0mI175Z838/n7dSWp4wgADmCuA=
Date: Tue, 8 Dec 2026 15:18:34 +0000
Message-ID:
 <BNYP110MB2724B2753C86608F84372290F356A@BNYP110MB2724.NAMP110.PROD.OUTLOOK.COM>
References: <20261124152947.1403644-1-vitalii.komisarenko@mind.be>
 <efe25d3f-7a4c-4de4-932b-3c7ea4aea952@amd.com>
 <BNYP110MB27244678585EDFF6CA6EC497F356A@BNYP110MB2724.NAMP110.PROD.OUTLOOK.COM>
In-Reply-To:
 <BNYP110MB27244678585EDFF6CA6EC497F356A@BNYP110MB2724.NAMP110.PROD.OUTLOOK.COM>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=boeing.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BNYP110MB2724:EE_|PH3P110MB2549:EE_
x-ms-office365-filtering-correlation-id: 2f7fe151-1ee6-4161-3b04-08df553e8671
x-ms-exchange-senderadcheck: 1
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|1800799024|366016|261028144727099003|261026121527099003|261026140227099003|261021121427099003|261022105027099003|261022075727099003|261102123227099003|38070700021|56012099006|4143699003|10067099003|22082099003|18002099003|6133799003;
x-microsoft-antispam-message-info:
 A9tFNdq+1IX1jIZ3/Lhs7LKYcZGdnel+PQNYgqTUP0Qgo50dRFB+psD0x8t8ZXE3eWULYIfOiE4SuHcdWWdMHHFVTFwWiUypKQrFnYQmvQV/wcTibVJ4vUiF1PY2ha67eKkvjLKdwCGP/70GdWU5OcFEkix8ijD7DdC71UnrpVcrokGqS9Wxq8PX5dQj0R+dnIVF8NvhD/P3XFuLLz4s0G2/D8vsWWc0VLQV0TFaNx5IFYomYsVMuOqmYfX4pG2sa42ZHRtLEeduztxq4x8b7arxpJBQMPfz2+w+u/skLQNm4oMtN0tqoVPW4cGxfLKgoM6hkm/zYSqD61Mt7kDEF8aM9OcZccKyZyNZ8jbagQSi5hxVs9Hb3A+D4OPrmakTD/9i1dajv9jgyf5GT4JGN6q/SUL6xrQUvA5YuQhz+JO5PDSsyTEC3tde2/cExMExUkMOAMyC+jwscC4slQ/DNqMJ5OsD6DWDlhfxsMrJD7KOrx9JK5V5BmOUEHm76D/3KiTLQW/A1l6K1ESKOW20ncHveAJBHekgdwymbGizXCrMmEJQEOUBBEGnpo0lcWAawlV2fIBLyVv9qRCPsmYwdiPEgr9asg7XvYKD+DDEmpt9W7ycDVibFPyLCWCQqma9h4b1RQ2/SqiM4+tRr8PS3G2NeQ2b6vgifyqeTDHUuZohtvmcYKKo7KDbWYgdjndld7EThEpux5vWvtIVIKk453iDheeDPCzJdROLSFi9bkQ=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BNYP110MB2724.NAMP110.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(261028144727099003)(261026121527099003)(261026140227099003)(261021121427099003)(261022105027099003)(261022075727099003)(261102123227099003)(38070700021)(56012099006)(4143699003)(10067099003)(22082099003)(18002099003)(6133799003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?TS9pZDQ1YWRkeUpjcUJlTWFVZm56bXNDVk5QYXY1S2FLM3dyeVQra3dLb2Uw?=
 =?utf-8?B?S2NlRUJvNHhBUzhLR0VDZ1BQcWNkdDcwM2w2UlhjVFIyc2wzN3RMazRUajZa?=
 =?utf-8?B?eHM1NXFtdVZvcUFvWHI3MDlQczd3SFdaR3pEV2FWU0dqOGRYbjB6ZFpSNllZ?=
 =?utf-8?B?cFZnVFNtY3p4NnVheWVOaGN4RnJTYjFJU2VrTTBzdGpzQUR3VFRhK0U5aTRC?=
 =?utf-8?B?My94YnhYcjVxQXlxSXF6akZKbytva1UrdW82MWJLZGt0aWhQNnk3M3NZLzEy?=
 =?utf-8?B?dFpGUkx2dEc5MGhzaHpZakVwUzNYaVVDZkk5UzJIRFYvOTc5T3lyZWZPdFlX?=
 =?utf-8?B?c2h3WmM4QWplQnF0NnlxN0VSWW9helVlZnNOb3ZQQnM4eHMwR3hNbnhzMjMv?=
 =?utf-8?B?N1MyN283anp4Nk0ySUZ0REJHbjQybjlhZFllMDRiaFFWQjNwV1lXNGRBNk9Y?=
 =?utf-8?B?eVB1dTFlTzZXZ2poTlV0U0RGaFM1YVRIS0RFc3Y0SmZZbnA0a05FVjg4bTha?=
 =?utf-8?B?TUR5L2RoY0xPRXpaZUEyeVlhZXdwdlhnbjNTWlJzcUdLN3V0b2V5REN5M3lE?=
 =?utf-8?B?WCs5ZmxtRTY0VkVVbHVVVitLNlQ5V29qTE9ualphR2lLc3hhUTJWcFVwRmdh?=
 =?utf-8?B?QjBSQ0l3MVBUR2t6OGk5bVpoczNlVEVYNUtWNzlHN1JFdU1pTDB3UTYwWEdl?=
 =?utf-8?B?Q2NGT2FlSlJuWkNXNlZpaytOT3VGOGd5SXc0dFpVNVFxSUlmS1Y4NzBGb29N?=
 =?utf-8?B?blYya3JBV09UM1B6R3NLSjQyKzRhVnd1dnpOSnBraUMzYTFrYmFuc1VLTUdw?=
 =?utf-8?B?Vzk1RGUrTGJnOG14WDlqUXB4MjBUa0xtSWc2eGRVaVBCS05kNGh0dlBNSTI1?=
 =?utf-8?B?MmU0T0NFKyt0SVEyaU9KNEVjUWovSlplOXZteVdNQ1IyVHBBSnMzL1pvbGwy?=
 =?utf-8?B?TTFrVFBCb05HSWVTUWdmU09USTBPNHh0WWhEWUtvV0g2V3lNL0tldVBnbmVH?=
 =?utf-8?B?M3dSRi9wYkJXOUVnZjJZSldyTkNTQWlySlRlUDVZbW0zVXBtUnlVRExvVzdu?=
 =?utf-8?B?QXBOcm9iS3YzYktzUUxrWk5CV0I5TzluYXpaMjJPSHVoN1RJc0JBazg4dS9a?=
 =?utf-8?B?UTVPajk3QktkeGgyZU1rKzZFTGJ5U28zR2NMd01XSTdHbTlKSDAvQlJuOUcv?=
 =?utf-8?B?cHRidUMrRGVlS0Q2bFQvVFJGZG1wNVo2NXpPdS9jUjg1bjFmanBjZjlIUnIx?=
 =?utf-8?B?dzFoRjk0M0dPUDZBMldoc3FnaXJPbjRCNkE0Z2J6UkJuK0RKdGhQMk1TRlZL?=
 =?utf-8?B?N0E3S0ZSU0VqNkgvdUhDczNHczZ1OThPck5oazkxTVhxWURGZnlrT3FMMEVu?=
 =?utf-8?B?MldRUER2ZzNGVklrL1RrL0xNOGRXTVk2S1hQL1pQRjdaWTdiY2hNQzYzRThQ?=
 =?utf-8?B?YXVJeURXV1QvZ00rSFRyUlNlbDJ4cERtN3lLbE9zWEEveXVQTGhEai9KR1Vx?=
 =?utf-8?B?M1JIVDRJYlQzNUZzSTVvaE5NdjlSVTVDUzZnMkNwUm9vc3JUa0dYT2U5WVVm?=
 =?utf-8?B?bDRwcFdkZUw0amJuNHpiMlNyaE1EejBVRmg2U0ROa2dOMHdCaU1HNnR1dEl2?=
 =?utf-8?B?MUFKZ0pMSXNzRUR2VkJoNitMcFIvaW9lRWErZ0lOVGdackJzTFFsWVBReG9y?=
 =?utf-8?B?VzlRTW9RU3JDYmRuSGovT1FETzJTZ0o3TGsxUHA2L3FjOXpoQ0h3WW1nRmg5?=
 =?utf-8?B?a1BHeW1YSlFNRDk3U2plZ3dXN3hnTzZXOUVHM0FzVkNORWJBRVNCS1BRdS9J?=
 =?utf-8?B?Y3BFaFhXeTVUYVVaYUN5ekp4V0dUa2xmS0kvZzJPOElJcHNaa3RFMlRnWE9O?=
 =?utf-8?B?Qk1lVUl5K0t3Ykx2UnhudVR3M01PTVJidkR0OEh6RUVMamhmYXJTUERQRlgv?=
 =?utf-8?B?QkR1VUdDRmRyZ2VTTEhwUE5leDhSMFRZY0o0eEN4aDhobjBHK3hDa2FvZ1oy?=
 =?utf-8?B?RTFMeHFxZmI3aDJSanNuTXdxTm1UaHZpZ1Y5TEpaVWt0bkhOYlAwNVNlcWFO?=
 =?utf-8?B?UnVDbE9MMTY2ajZWQVBUeVM2Z1BEM0MwSWNkem1vVGUwV1llRVQ2Z0w0Yzli?=
 =?utf-8?B?UWZUNUNHaDMrTUhYS0VBRDJNT1lSZ1pIVzZRZ3hzaFV6L2w2ZCt5THNxQThL?=
 =?utf-8?B?eURQamRhQW80ZkRXNDJtTWk5Zk1HelBYRWVNY2N6WDFhclFLS3NHc0JVZFkx?=
 =?utf-8?B?d3JTcjhFZ2tSa1RyVldQU1hCRDBnPT0=?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: boeing.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BNYP110MB2724.NAMP110.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 2f7fe151-1ee6-4161-3b04-08df553e8671
X-MS-Exchange-CrossTenant-originalarrivaltime: 08 Dec 2026 15:18:34.1300
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: bcf48bba-4d6f-4dee-a0d2-7df59cc36629
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH3P110MB2549
X-purgate-ID: tlsNG-d62444/1796743119-BD4EF5FD-E13CF1D9/0/0
X-purgate-type: clean
X-purgate-size: 2086
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

QXlhbiwgVml0YWxpaSwNCg0KPiAtLS0tLU9yaWdpbmFsIE1lc3NhZ2UtLS0tLQ0KPiBGcm9tOiBY
ZW4tZGV2ZWwgPHhlbi1kZXZlbC1ib3VuY2VzQGxpc3RzLnhlbnByb2plY3Qub3JnPiBPbiBCZWhh
bGYgT2YgV2ViZXIgKFVTKSwgTWF0dGhldyBMDQo+IFNlbnQ6IE1vbmRheSwgRGVjZW1iZXIgNywg
MjAyNiA3OjMzIFBNDQo+IFRvOiBIYWxkZXIsIEF5YW4gS3VtYXIgPGF5YW5rdW1hQGFtZC5jb20+
OyBWaXRhbGlpIEtvbWlzYXJlbmtvIDx2aXRhbGlpLmtvbWlzYXJlbmtvQG1pbmQuYmU+OyB4ZW4t
ZGV2ZWxAbGlzdHMueGVucHJvamVjdC5vcmc7IFdoaXRlaGVhZCAoVVMpLCBNYXR0aGV3IEEgPG1h
dHRoZXcuYS53aGl0ZWhlYWRAYm9laW5nLmNvbT4NCj4gU3ViamVjdDogUkU6IFtFWFRFUk5BTF0g
UmU6IFtQQVRDSF0gQWRkIGRlc2lnbiBub3RlIGZvciB1c2luZyBjZWVkbGluZyBmb3IgdGVzdHMN
Cj4NCj4gRVhUIGVtYWlsOiBiZSBtaW5kZnVsIG9mIGxpbmtzL2F0dGFjaG1lbnRzLg0KPg0KDQpb
c25pcF0NCg0KPiA+ID4gKz09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09
PT09PT09PT09PT0NCj4gPiA+ICtVbml0IFRlc3RpbmcgWGVuIGZvciBGdW5jdGlvbmFsIFNhZmV0
eSB3aXRoIENlZWRsaW5nIA0KPiA+ID4gKz09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09
PT09PT09PT09PT09PT09PT09PT0NCj4gPiA+ICsNCj4gPiA+ICs6RGF0ZTogMjAyNi0xMC0yNw0K
PiA+ID4gKzpBdXRob3I6IFZpdGFsaWkgS29taXNhcmVua28sIEh1Z28gQ29ybmVsaXMNCj4gPiA+
ICs6QXVkaWVuY2U6IFhlbiBGdVNhIHRlYW0NCj4gPiA+ICs6UHVycG9zZTogRGVzaWduIG5vdGUg
LS0gdGhlIGFwcHJvYWNoLCByYXRpb25hbGUgYW5kIGRldmVsb3BlciBndWlkZSBmb3Igd3JpdGlu
Zw0KPiA+ID4gKyAgICAgICAgICBYZW4gZnVuY3Rpb25hbC1zYWZldHkgdGVzdCBwcm9jZWR1cmVz
IHdpdGggQ2VlZGxpbmcuDQoNCi0gVXBkYXRlIHRoZSBmdXNhIGxhbmRpbmcgcGFnZSAoZG9jcy9m
dXNhL2luZGV4LnJzdCkgdG8gaW5jbHVkZSBpdC4gIFRoaW5rIGFib3V0IGhvdyBpdCB3aWxsIGJl
IGxpc3RlZCBhbmQgYWRqdXN0IHNlY3Rpb24vZmlsZSBuYW1pbmcuDQotIEF5YW4sIGhvdyB3b3Vs
ZCB5b3UgbGlrZSB0aGlzIHZzIHRoZSBvdGhlciB0ZXN0aW5nIHJlcHJlc2VudGVkPyAgRG8geW91
IGFscmVhZHkgaGF2ZSBhIGRvYyB0byB0aWUgWFRGIGludG8gdGhlIGRpc2N1c3Npb24/IE9yIHNo
b3VsZCB0aGUgZnVzYSBsYW5kaW5nIHBhZ2UgdGFsayBhIGJpdCBhYm91dCB0ZXN0aW5nIGFuZCBs
aW5rIHRvIHRoZSBYVEYgdnMgQ2VlZGxpbmcgd29yayAoZnJhbWVkIGFzIGJsYWNrYm94L3doaXRl
Ym94IGV0Yz8pDQotIFVwZGF0ZSB0aGUgZG9jcy9HbG9zc2FyeS5yc3Qgb3IgYWRkIHNpbWlsYXIg
aW4gdGhlIGZ1c2EgZm9sZGVyPyAgQXlhbiBkbyB5b3UgYWxyZWFkeSBoYXZlIHNvbWV0aGluZyBs
aWtlIHRoYXQgc3RhcnRlZD8NCg0KQmVzdCBSZWdhcmRzLA0KTWF0dA0K

