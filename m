Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21602606A31F
	for <xen-devel@archiver.kernel.org>; Thu, 31 Dec 2026 02:53:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=Z5pZFaiq
Received: from list by lists.xenproject.org with outflank-mailman.1553160.1724669 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xj6HJ-0005xr-A3; Thu, 31 Dec 2026 02:52:33 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1553160.1724669; Thu, 31 Dec 2026 02:52:33 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xj6HJ-0005xk-6d; Thu, 31 Dec 2026 02:52:33 +0000
Received: by outflank-mailman (input) for mailman id 1553160;
 Thu, 31 Dec 2026 02:52:32 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <taka@valinux.co.jp>) id 1xj6HG-0005xa-Uy
 for xen-devel@lists.xenproject.org; Thu, 31 Dec 2026 02:52:32 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xj6HG-004bsX-7I
 for xen-devel@lists.xenproject.org; Thu, 31 Dec 2026 03:52:30 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b35c311-8faa-0a2a0a5109dd-0a2a4504cfc4-18
 for <xen-devel@lists.xenproject.org>; Thu, 31 Dec 2026 03:52:29 +0100
Received: from [52.101.125.76]
 (helo=TYVP286CU001.outbound.protection.outlook.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b35c36a-b57f-0a2a45040019-34657d4cfd56-3
 for <xen-devel@lists.xenproject.org>; Thu, 31 Dec 2026 03:52:28 +0100
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:458::18)
 by OS9P286MB6869.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:412::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Thu, 31 Dec
 2026 02:52:23 +0000
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6]) by OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6%4]) with mapi id 15.21.0779.008; Thu, 31 Dec 2026
 02:52:23 +0000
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
 b=EtORYXOQ4xDiO/o3qR/S0PP98ofkgoLDJMsGZZ9a8aNm+mgDpCPJ6oDCVK0Y8I1syvV4lilGHVXw2bm4AyqfHRsha7AvwaeHUhXVL6jCNQCSujfjnn8pSjCIt9EMQRDjb5fsFXBUL4tWUtGKWDbGpqOPxlsYXcegHGjS1qtNRyl82T3UOMgeQ0cRFCon4C4XPe+MP6lMhirbGrWIsxC6961G5DHxz+UblbhK8oDpt0Q8V8JBu4BECBz4O1garA6Zk2ocFdRIRoZnzJ7Ipf8Au9hYP4HQ9yNy04bxQXe/2GC424r8vT+WMUsRMjbh8dBOWBBgE3rBrkLwx7J1KFhbhg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cIP37Wts4caRLsPn2I3YUinJnuCwMPMzn1n+mb76nZ8=;
 b=Lg+ZjohuNGm3hsyOQtI6BbnfE6Ru80goRyUhtkCl2ZnW0yIuzkULV9pk4c1UPy1+aIEYqeFK+D2PhD2RysJX9HracO/L3EKCjj5kNK9pL4oOp5rCicQL78L/coc7ofvw3x/M6gX6V3aTYMk6IZtiK4/ZbtRwh7S3TnjQZ615uuKF/9IiA0cihvWqr4PN1U4XWKcqb0z6aVRhCD666ozLC/wrx6Komck/aOfBYwa13UIQGcc0NT8CdsM+3umM2MvT7wki/st7UQmnPdsmrcEYTU1gITrPkNeNZ7HfJyD4dP5E33s9oepJ6Z11OoKQPAtDzX0ExrQOjic0+kY/5mL91g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cIP37Wts4caRLsPn2I3YUinJnuCwMPMzn1n+mb76nZ8=;
 b=Z5pZFaiqexQsk7B+Ndt68kuesbxKbKtC5tMSNVRRrT6OsT/ydmJ6p0XQK/QqyA6sNhrxBAjmT5nAXIxGpG6mZpkakR7M/UVUeClizTRgUZNs1+QzXX6XOTI6qDZ4k5hFWyHAw8Js3qPB3/86yfXjPnbmJYSxgtM2a9mLeYPjKII=
From: Hirokazu Takahashi <taka@valinux.co.jp>
To: Jan Beulich <jbeulich@aol.com>
CC: "michal.orzel@amd.com" <michal.orzel@amd.com>, Stefano Stabellini
	<sstabellini@kernel.org>, Julien Grall <julien@xen.org>, Bertrand Marquis
	<bertrand.marquis@arm.com>, Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>, Anthony PERARD
	<anthony.perard@vates.tech>, =?utf-8?B?Um9nZXIgUGF1IE1vbm7DqQ==?=
	<roger.pau@amd.com>, "xen-devel@lists.xenproject.org"
	<xen-devel@lists.xenproject.org>
Subject: RE: [PATCH v4 10/30] xen/arm: acpi: Initial framework for ACPI NUMA
 support
Thread-Topic: [PATCH v4 10/30] xen/arm: acpi: Initial framework for ACPI NUMA
 support
Thread-Index: AQHdkT15CRb7nXQkaEiA5rse1EuNdLdq3SKAgAud11A=
Date: Thu, 31 Dec 2026 02:52:23 +0000
Message-ID:
 <OS9P286MB722250889217E42FE0E4D544822FA@OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM>
References: <20261221112107.338468-1-taka@valinux.co.jp>
 <20261221112107.338468-11-taka@valinux.co.jp>
 <83a433a1-eaa5-4d51-8690-218c92a27fb6@aol.com>
In-Reply-To: <83a433a1-eaa5-4d51-8690-218c92a27fb6@aol.com>
Accept-Language: ja-JP, en-US
Content-Language: ja-JP
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: OS9P286MB7222:EE_|OS9P286MB6869:EE_
x-ms-office365-filtering-correlation-id: dfc6aa73-0658-4bfb-59b6-08df66e91892
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|7416014|261223233116899003|22082099003|18002099003|38070700021|10067099003|261022105027099003|261021121427099003|261028144727099003|261026140227099003|261102123227099003|261009223027099003|4143699003|56012099006;
x-microsoft-antispam-message-info:
 Vf454JFIarSBTQhPabuEHfPudeOCEx4gK/NweM0a8DqFBt3S1TEVCrpNPexoPmiu2QvvqurKjldlL4hIq09JXKZB/y7cdBt/iG3hLliNT7yFEDtHXyrWVy6vLcrBAtwq41JBjtiKZ5NC57Skb2GqPLCtakmui8nOs0oO4X1AdIdWbSQe5YocqAPQEKEXSEPRbR1oBbnhr7/e6HQsV88F1ThOpUC4CRg095JnCTjvB4V/W7fvH1NBhKD6QNnZF2XijKqQuViWoZ1KsLC13+nSBgY+BGfFK8AQ7y2Wk/mJRUlwwmRqJiZUODHSS+BOKb096OfW4mGBvfjUCGeV9D32v3Ghiqkmn+4W7s1h8+YwgJ3wVKsAF9pEN3xVeYy5HQ/tQpIlhVt1PgOU/lEdA5ybVsgWPbVVyxnXDoxC05WhvcRGt3IgyZTREUldItdcVz6zlcausF3zffMiUfHoNTuR/Bi1HdXhGab+AJY/PGaKKR1e2Dn302tcj6Kw79G38O2YPO7reHwUcWRIaanvR745xEGwqMixL5ZmeDwsx7P5PeutxCaa/l714PeE3vMnXxDw53yiZEyCymndrb8PDZNjCrFJ6uMypFYJ8IIpWS70sCrFXlJkDO5qJc+px7rnjE3B/m4wv5JOudgNKQ3czO0UCyzxQ793LEvJi9KilwJ+7RObHjbeCAeGBfygQSHeCMvJ2nou083QL5i/hXq8TnQubsfMcDLie2g8FsJgLdUJVKY=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:ja;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(7416014)(261223233116899003)(22082099003)(18002099003)(38070700021)(10067099003)(261022105027099003)(261021121427099003)(261028144727099003)(261026140227099003)(261102123227099003)(261009223027099003)(4143699003)(56012099006);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?dndhdFltdnJjTmMvaVgrRC91aFY3cm81bHFSM1NxNElaeG1PSGJvemhSSXhr?=
 =?utf-8?B?eWdmR0dQYVdvZ2pIVzhHT0Y3cWx6anBVanVNWFVsZitab3A4dzhYbXd6eERi?=
 =?utf-8?B?U3dLeEsvUm5Oc1hwNWl6YzdjMitFcmhJU09VVHlKS2g4OEE4RXI1bzRGa0xh?=
 =?utf-8?B?WFEwdkdPZHFuOTFvUG05Tnlvb2tDVzc4TjUrcElJZ0x1RXJtTWZxQnVQNlpj?=
 =?utf-8?B?TUdGUnNBODAyMWNsWFVSL3F1Sk9MdCtoMDVvQkRwd1ExVXQyQXRoVC8rQlF0?=
 =?utf-8?B?TERzSllPWkxHNHRZekEyaDVDckQwWFRyRCtDcVRpNjYwdkVEQzJ4RCsyOG9k?=
 =?utf-8?B?em1JbzUyQmxjYmlVYmtMejlET0lPcWFIS3pxaTh4cTFwRnVXM0RIYWU1S3hW?=
 =?utf-8?B?aUhUcXRjNlFLUkR3TXY0eldLVUY5eENXNXQvak1OVnNJYkdPMDNsVWhma0ha?=
 =?utf-8?B?clVocVNoVzVCWkxSN00zbm14bDV5MHdiZE9xMnVpUVZtR1d5YUkwUGJuRHUr?=
 =?utf-8?B?UURuSk02eWRsMEttWGNXS3kwaWVHYUNQSzA2UzY0SGd2Z1B3WlVuNUhXS0d3?=
 =?utf-8?B?N1RWTFMvUS9YZ2pvclM4ZjN5aGRzSHAwR0NZZmVvV21DczlIV0d6bFFlVHE1?=
 =?utf-8?B?QkhjaXczSjA3aEFLd3ZhQjNINnJTYTVTZUFxMTJOVWhhWkgvN1JPS1ZYaEF4?=
 =?utf-8?B?UEtCbkpQcnA5NlNweHFaN1RJc0RsZ1h3WTZVM2U5MTdEWHhCZmo4UFZDdElU?=
 =?utf-8?B?WHppbkg1M1VoR2Z2U0luTmthWjl2bmgwb0JVMUZjNXJWZEdNdjllR285bWhD?=
 =?utf-8?B?U3JZQVNJSXMzMFlzc25MNWhLWUJ2UjN6d0lhMHNDUGRhTkNJSCtCbTdtalBr?=
 =?utf-8?B?S0h5WkFkdG9FMlJJc3VEaXQ2c2xoN3RHalJxYTA2NENSaHViWVdaVXVINFJF?=
 =?utf-8?B?WGZIcUxRNUVPRTlMZjc4cWpCUkQ2VnB1anV2Ujl1QlduMEdlSXRWdTRyd2dG?=
 =?utf-8?B?OGNDcXowUkpnYmRnU0xOcU5sSjVXVXhISC9EdEhLUWVyOER0RVZZaXBxeEpv?=
 =?utf-8?B?dVJ0ajdjVGJONjgwRWpUZDFiOC9TYUMrMHY0SjhncytJcnhCQVQycUFOYlN0?=
 =?utf-8?B?Qnd2Vlh1d2xDdTdBUUdQSWlVR2VpU0JTWjBKTTFQa1FWczNBTlJOZ2I1RW9E?=
 =?utf-8?B?TEZpbHhNaXh2RStvYzdWQ2J1Wmd6c0N4bStIOWdWWi9GSktzMkVsNVduUVAx?=
 =?utf-8?B?dGtSMEVvWDhYb25TcVM0QkxxNythVCtIbklRSndwcFRMUkNRYVNqeUVlbW0w?=
 =?utf-8?B?QWU2Y0VQa0tEcGphREpxWUVKeVp3YmtOaWpUU1NzVSs2c292SDlSQldGdFJL?=
 =?utf-8?B?M2RQK29nTXFQNjExOXFkSGJxQUJ5SGxwQ01PazQ0N1U3SW5BckFsVGNVZDB1?=
 =?utf-8?B?cWlMV29VTmEvRzQ0QU00SXh4ZWZRODZpZElWZFI2TnM1WU95ejdKV2QzWS8v?=
 =?utf-8?B?ZnNWd3ZacDltR29IM25lcC9uejBHV0pWOG81bWFpQlFTME1tTzZKdC8wVmtN?=
 =?utf-8?B?SlVTcld2R1ZJRGxjUG0ya3FWblgxRCtpL2czT0t2Y0Nxc2tGamNKdGUrSEw0?=
 =?utf-8?B?ZC9aTk5adXNOdUgzdjhIcFl0blRZbDZ1M21WdWRuMkdYNkViWmk1UEM5a01o?=
 =?utf-8?B?blN3WFJNNmllTTJPUHU3eCszQ21sRmdJeGVQQjZlNXA3RXdzbXlFWk5PZU5v?=
 =?utf-8?B?bjlaY2NQaWRLRGxoWWFpUmRySDNTcG1BN1NnSzg1SU1sMzh3aWdkdkFyd2dN?=
 =?utf-8?B?MmVRL01HT1hQYUVJbHhSc2lSYityTnJ0ZWhQdXlzaWcrRnZDYWNNZzZJbU1I?=
 =?utf-8?B?ZXJTZXV0S0RKVGRlK3VCZ3VMOTdNTHkvZUV5M0Q4NmFtSGdraEozV0xLK3Rp?=
 =?utf-8?B?OFJxMHV3VkdGSVFzTTNpUjZXaXQvYU43M1Bzd1ZHb3g2NVRKTHJFeVRsK3JG?=
 =?utf-8?B?ZEUvVEVkMnBWY0ViVHBBcEVQU08vSWFmOGdlYlpoZVJJSHZPcGxvRm1XNVZa?=
 =?utf-8?B?a3lkMUx5WXo5QkpuUUZTRU9SRW9mdktRcnRqMHR4K0FUZGRsU0pYSDJMSkFs?=
 =?utf-8?B?bk43Q3RYc0pYdDNhQ0xqQXR0SXhUaER2ODNtQjl3SVhvVTdFcUo5Z2RrZFdQ?=
 =?utf-8?B?V1FwSDIxeHBSaG9peFR1dXphS3VPUVNEa1U4Skk2akE4Z1VuWVZLb2NlcHVp?=
 =?utf-8?B?MldWb0JpNk9TOE9Ec3hRWHltQU5TSmp3cW43U2E2TGJ6YmxTQUhRK2NabS9o?=
 =?utf-8?Q?OI1d+qxT6NAyzTKMSo?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: dfc6aa73-0658-4bfb-59b6-08df66e91892
X-MS-Exchange-CrossTenant-originalarrivaltime: 31 Dec 2026 02:52:23.4911
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: kiZvY0VnAaXxliJyYZdPGYI9vly0YVfHkGHR2ertsnvs0Bp6JoMBxXanI5XhLd5tc0Zea1Lqwo37wpyBZayf4A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS9P286MB6869
X-purgate-ID: tlsNG-ebf023/1798685549-C32CCB50-067ADAD3/0/0
X-purgate-type: clean
X-purgate-size: 2272
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgSmFuLA0KDQo+IFN1YmplY3Q6IFJlOiBbUEFUQ0ggdjQgMTAvMzBdIHhlbi9hcm06IGFjcGk6
IEluaXRpYWwgZnJhbWV3b3JrIGZvciBBQ1BJIE5VTUENCj4gc3VwcG9ydA0KPiANCj4gT24gMjEu
MTIuMjAyNiAxMjoyMCwgSGlyb2thenUgVGFrYWhhc2hpIHdyb3RlOg0KPiA+IC0tLSAvZGV2L251
bGwNCj4gPiArKysgYi94ZW4vZHJpdmVycy9hY3BpL3NyYXQuYw0KPiA+IEBAIC0wLDAgKzEsMzgg
QEANCj4gPiArLyogU1BEWC1MaWNlbnNlLUlkZW50aWZpZXI6IEdQTC0yLjAtb25seSAqLw0KPiA+
ICsvKg0KPiA+ICsgKiBBQ1BJIFNSQVQgKFN5c3RlbSBSZXNvdXJjZSBBZmZpbml0eSBUYWJsZSkg
c3VwcG9ydA0KPiA+ICsgKi8NCj4gPiArDQo+ID4gKyNpbmNsdWRlIDx4ZW4vYWNwaS5oPg0KPiA+
ICsjaW5jbHVkZSA8eGVuL2luaXQuaD4NCj4gPiArDQo+ID4gK3ZvaWQgX19pbml0IGFjcGlfbnVt
YV9zbGl0X2luaXQoc3RydWN0IGFjcGlfdGFibGVfc2xpdCAqc2xpdCkNCj4gPiArew0KPiA+ICt9
DQo+ID4gKw0KPiA+ICt2b2lkIF9faW5pdA0KPiA+ICthY3BpX251bWFfbWVtb3J5X2FmZmluaXR5
X2luaXQoY29uc3Qgc3RydWN0IGFjcGlfc3JhdF9tZW1fYWZmaW5pdHkgKm1hKQ0KPiA+ICt7DQo+
ID4gK30NCj4gPiArDQo+ID4gK3ZvaWQgX19pbml0IGFjcGlfbnVtYV9hcmNoX2ZpeHVwKHZvaWQp
IHt9DQo+ID4gKw0KPiA+ICt2b2lkIF9faW5pdA0KPiA+ICthY3BpX251bWFfcHJvY2Vzc29yX2Fm
ZmluaXR5X2luaXQoY29uc3Qgc3RydWN0IGFjcGlfc3JhdF9jcHVfYWZmaW5pdHkgKnBhKQ0KPiA+
ICt7DQo+ID4gK30NCj4gDQo+IFRoZXNlIGFyZSBhbGwgZ2VuZXJpYywgeWVzLCBidXQgLi4uDQo+
IA0KPiA+ICt2b2lkIF9faW5pdA0KPiA+ICthY3BpX251bWFfeDJhcGljX2FmZmluaXR5X2luaXQo
Y29uc3Qgc3RydWN0IGFjcGlfc3JhdF94MmFwaWNfY3B1X2FmZmluaXR5ICpwYSkNCj4gPiArew0K
PiA+ICt9DQo+IA0KPiAuLi4gdGhpcyBvbmUncyBjbGVhcmx5IGFuIHg4Ni1vbmx5IG9uZS4NCg0K
YWNwaV9udW1hX3Byb2Nlc3Nvcl9hZmZpbml0eV9pbml0IGlzIGFsc28geDg2IHNwZWNpZmljLg0K
SSBub3RpY2VkIHRoYXQgdGhlIENPTkZJR19BQ1BJX05VTUEgZnJhbWV3b3JrIGhhcyB4ODYtc3Bl
Y2lmaWMgcGFydHMsDQpidXQgZm9yIHRoaXMgc2VyaWVzIEkgYXZvaWRlZCBtb2RpZnlpbmcgdGhl
IGV4aXN0aW5nIGZyYW1ld29yay4gV291bGQgaXQNCmJlIGJldHRlciB0byByZWZhY3RvciB0aGUg
Q09ORklHX0FDUElfTlVNQSBmcmFtZXdvcmsgYXQgdGhpcyBwb2ludCB0bw0KbW92ZSB0aGUgeDg2
LXNwZWNpZmljIGNvZGUgb3V0IG9mIHRoZSBjb21tb24gY29kZT8NCg0KPiA+ICAjaWZkZWYgQ09O
RklHX0FDUElfTlVNQQ0KPiA+ICBub2RlaWRfdCBweG1fdG9fbm9kZSh1bnNpZ25lZCBpbnQgcHht
KTsNCj4gPiAraW50IGFjcGlfbnVtYV9pbml0KHZvaWQpOw0KPiA+ICsjZWxzZSAvKiBDT05GSUdf
QUNQSV9OVU1BICovDQo+ID4gK3N0YXRpYyBpbmxpbmUgaW50IGFjcGlfbnVtYV9pbml0KHZvaWQp
IHtyZXR1cm4gMDt9DQo+IE5pdDogQmxhbmtzIHBsZWFzZSBpbW1lZGlhdGVseSBpbnNpZGUgdGhl
IGZpZ3VyZSBicmFjZXMuDQoNCk9rYXkuDQoNClRuYW5rIHlvdSwNCkhpcm9rYXp1IFRha2FoYXNo
aS4NCg==

