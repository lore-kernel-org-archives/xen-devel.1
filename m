Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AC7E606A31A
	for <xen-devel@archiver.kernel.org>; Wed,  2 Dec 2026 03:55:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=rPkp0V7e
Received: from list by lists.xenproject.org with outflank-mailman.1509266.1701920 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYbRT-0002pW-K6; Wed, 02 Dec 2026 03:55:39 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1509266.1701920; Wed, 02 Dec 2026 03:55:39 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYbRT-0002pP-H3; Wed, 02 Dec 2026 03:55:39 +0000
Received: by outflank-mailman (input) for mailman id 1509266;
 Wed, 02 Dec 2026 03:55:38 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <taka@valinux.co.jp>) id 1xYbRR-0002pH-VE
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 03:55:38 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYbRR-006sWg-9P
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 04:55:37 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b0f966e-8faa-0a2a0a5109dd-0a2a45089438-10
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 04:55:36 +0100
Received: from [52.101.125.138]
 (helo=TYVP286CU001.outbound.protection.outlook.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b0f96b5-f659-0a2a45080019-34657d8a3158-3
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 04:55:35 +0100
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:458::18)
 by OSCP286MB5700.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:3c5::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 03:55:28 +0000
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6]) by OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 03:55:27 +0000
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
 b=nSD7rBv9CLnof2P32FyG8K14DrgQPtilcKzN7D0YnWnARqg7llP+JXLpOwkii10SgnQamp3YFEOTcg9sKKYRlHYYY468+BrDrdF/7noJ0dNdlxOt7hr5hbFSDUhrpRlAIU1slJPYSJtyNHNahZ4U370TRJjpoqfWTIlSmssU0hGpOl5RGGjRnfTqWEY/YO/sktSAC4fx0z8rtDYnOOfSwVf+G9nFPlbYlsMo+CgNcBAELThmSgLAqbvPBUlGezCBxopCpFj5NIhv9cMjyLtEHhgxyKraRVoeR6pepWd8Gg3PjFpzUQqKiqZOqp3/fWV7xhZv+vJp4oUTgQ+KRjwCpQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MXF2C7foRWy4uKZxGPDMdzLU10F1BjtwkoRiE2MZJuI=;
 b=GcVwKoNjJoWZA4QmuuC4/iM3lSm+1UnaDwXAFHE+I+1nrVcYvHPg50RYXM+onV+zQZfhAIVT1dhOIRszgv+3useUrlRtTviYVhSVS2NTt64ZAQyOyvscVQ+V7WMQSxUxc8r+Efumlpfmu5zkxd0SK08EotqtHaCyA9S3WwZTHIB3pfaZTwpf75BZ2FQEaTty1uVIaVdNBD2x2HPG1cK2y/L0aT2zksr6T/KO1/BTrp1jTALNxW0ou9OqCQ5zSMKbZoL1VKQp56W8D1niMkuQiODromhNffCRlZiOdlqSRA1w6yNUU3/BOoP3ZBCghUwB4r4Kt14MZhyU/bEfLKvDKw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MXF2C7foRWy4uKZxGPDMdzLU10F1BjtwkoRiE2MZJuI=;
 b=rPkp0V7emtm6TJFaSk5cNdlxY1gr8DTXzZHWFZvs3gVN9atSwhvuh29fqgkCN6GjFxUf0Scfde7ZSowikW6RqAT8ARPzIWsPVV58epLhTJio+89W/GHaYfGc0Zkh0j/as/cFLroN0PKOoRBCR9FBWHH3BnkbRRbvxV7AJ70TYoc=
From: Hirokazu Takahashi <taka@valinux.co.jp>
To: "Orzel, Michal" <michal.orzel@amd.com>, "xen-devel@lists.xenproject.org"
	<xen-devel@lists.xenproject.org>
CC: "jbeulich@suse.com" <jbeulich@suse.com>, Stefano Stabellini
	<sstabellini@kernel.org>, Julien Grall <julien@xen.org>, Bertrand Marquis
	<bertrand.marquis@arm.com>, Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>, Anthony PERARD
	<anthony.perard@vates.tech>, =?utf-8?B?Um9nZXIgUGF1IE1vbm7DqQ==?=
	<roger@xenproject.org>
Subject: RE: [PATCH v13 1/5] xen/device-tree: Parse 'cpu-map' node for CPU
 topology exploration
Thread-Topic: [PATCH v13 1/5] xen/device-tree: Parse 'cpu-map' node for CPU
 topology exploration
Thread-Index: AQHdgJg0YTIar9aLNUG9v8T1q1bCQrdICzsAgAERRjA=
Date: Wed, 2 Dec 2026 03:55:27 +0000
Message-ID:
 <OS9P286MB722250FFC522DC1C4C18CAC4824C2@OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM>
References: <20261130065721.95202-1-taka@valinux.co.jp>
 <20261130065721.95202-2-taka@valinux.co.jp>
 <e513d114-1a15-4e2e-a341-e1eeaa8f530d@amd.com>
In-Reply-To: <e513d114-1a15-4e2e-a341-e1eeaa8f530d@amd.com>
Accept-Language: ja-JP, en-US
Content-Language: ja-JP
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: OS9P286MB7222:EE_|OSCP286MB5700:EE_
x-ms-office365-filtering-correlation-id: 326cec3a-d628-41d9-498a-08df50281a31
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|7416014|4143699003|261009223027099003|22082099003|18002099003|10067099003|56012099006|261028144727099003|261022105027099003|261026121527099003|261026140227099003|38070700021;
x-microsoft-antispam-message-info:
 i2dkMO55xq4WnlMTAyFbX67tLD7vRYrHbJqcBE5VoAZr8RcOtUGgFC6JvFOyHt3vvpe/AFI2AyyCUMYBKixQQy38X8kpYx8n1eBpS8pptUX3VgILmmG7v4N7I+v+LV2ti9RXzfpnm/iovWhYsIT+eq+wwF5u709gr22nTWIf2/aQu+Gv8DJCCoDrNnktLeqxX5lenC6Yk823ITATB3ylJmV8FDhplCgSz5sdEwbLyfA3F6iNtZyY/DQSio+fOWS9UFZBOvSW0J52EjfgsjmZ8m9HTdeBWDuE3InFpqNNI3+mLWAW9DDGDfoEwAyeusxhUqJmG74/YXA15P59Oc7uMdG1Iji7tVAMcLljn1rN9P1zcPxpDu5PeoEAx5XOLk0ffnbKWmZp+N0JhVaUIs+FkfdZXSxkQpFexzV9BvWe2CRQyKbQvh5n3L0x/PM5EnsZ2WSEBZpbe1w5CbtjsE11usSGs1Jfo6e0xPqSPPaWTZw5rsnHZKQrRBzRnvePzefGxIt+/XHthctKXLBaaIqIOGBYzEbWqPu+MywERPqZmfjrbWB3N3KmR4XsEkanHvXLgu297zjOVO55ixXXbhFZSateGksVVeharTtyXEc8/6ELIfMk7af/ym3QIdJkW+52BWeeFLhpJK59D0yW8S2IIGDrphH2dy+K/5ZP7lj+tNcOVvAXOpsfWfL1rcoJp7HJnPhvPepWNqFe+RdjYDwnVg==
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:ja;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(7416014)(4143699003)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261022105027099003)(261026121527099003)(261026140227099003)(38070700021);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?NHNjZXJEd0dOZndsdWplRUY4SkZnZ1pNWG83cFJMWnlvOHhQQ3o1dWNQQzBT?=
 =?utf-8?B?VzVIdlk1ZU9ITTR1YzBia2hqMzNqaWR3akFFV1g5U1FSZklSMitiL2ZxSENH?=
 =?utf-8?B?VExIVnBsbHRNT3ZGdWFDZnZ5NTY4ZlJVanVhZzF3YStXbTVnOGtFS2VqYTlt?=
 =?utf-8?B?Z3dNYVIyb2pWYU5LaHZiNkRFcm5DZUd5ZmhsdHB4b2ZTcWRLZHRnbzRVdzlM?=
 =?utf-8?B?QWdjZE80c3cyK1lzMUV0WXk5UVdONy9zaGtGbE5mK1pQTmJGbnRqMUk2TFl6?=
 =?utf-8?B?WFJRRUM1VTA2T3RyWHd2Y2I1S3NUeDIzRUVqRzUyWmFPZzNuRW9Kck1rbGEy?=
 =?utf-8?B?aEhQMjlxczAxL2Y1TnpkbXhpZ2p1a2JOdEN5dmtVOHBnZEVnaXJheVdlb0VJ?=
 =?utf-8?B?Sy9yOW8vYnplKzBSVjVpQ0E0L3hlOFNzUEU5Rk5kZDdia2dXalZ4MnBzcTRP?=
 =?utf-8?B?K3R6RS80N1Y1ekhrQ1h2V3dPUDhhckdUUzVadWRLeFNEOTUyOUpYeEkxV1V3?=
 =?utf-8?B?d0t3K015ZVUyZEFTcG1UMHpMcVhmNWlGUzhGRkZldTJmd083SW1SNyt3SXd1?=
 =?utf-8?B?by9FWGFNNG0rcG10aFVCRHBhYStDYnpUV0hkMHFZYTUxb084YVR3SVUyZ1l2?=
 =?utf-8?B?Vm9kcnMzWU41aFRMV3Y0VENNRnFXVkU3MVNqTk5UdkZmT2dTT3AvRnN6WTkv?=
 =?utf-8?B?aUg5d082VnRtaFFiWXArbUNSNmtLZTRINEpzZ01aMk5tNUk3a3ZhTlU5REl5?=
 =?utf-8?B?NklhWG1LVXRpZElsYjlUZW1JS015Vmk3dklFY09oL2JoWFpDWnZ0aC9NQzI3?=
 =?utf-8?B?cG12SDR5N1NuRzd5WGhtOXJhalJRTDJBN1d1Y3NSNzZzc1J1TUdXYVM2YzdY?=
 =?utf-8?B?WWdkejNqdVNkVVVPMjRVWTR4UGVxMWR6NzJhYWlkdGpsRFVRYmVkU0swSnZV?=
 =?utf-8?B?cG16UHdHM1NpNytWNTRnYVZxeHQzQW9JVDVFWENtdVY0M21PV1o1QlF3WDR2?=
 =?utf-8?B?a0llT0tFYWNXT01WM2lkV3ppVDRTNFE0TlRGbkV5ZFZtN1B0K3k5QjQ2TVVx?=
 =?utf-8?B?TUdnRFJObDRMNE11UEczbjY0RVQrY1dzZ0tkUTlNR2pRdXM2eDFqY2h0QzhG?=
 =?utf-8?B?bVlqZFYzZm5nS1BvZDZ1ZGtONHd5b2dBOWtYLzlWbFdzSHpRT25aSkNvZDl6?=
 =?utf-8?B?aENRbVFGVlpVT3lTZGxDdXp3b0JzUExoakRITnREVExpaklGekFZOFU0emV0?=
 =?utf-8?B?WWtQbGwwanNZcm1WWkx3VGpOSkQvL3FYRnEvelNTeVNDM00xUDRJdjNCV1Nq?=
 =?utf-8?B?ZndaZWdrU3FGUFo4UStLK0pRcVBUcWdhOFJOUGhHMUFBNXJXZU1IbWVSaXl6?=
 =?utf-8?B?ZURqWG9KdGUxNU80WU5IVWJXdG9UMXM5OE9helNvWEhrdU9RaTIrYjFqN1V1?=
 =?utf-8?B?WVZVWjVNSGZqcStoM2grbDhNMldMMHhzaGNVYWZlYnhza2xoWjlxOWhXWWpO?=
 =?utf-8?B?emkzUE5wL2t4b1FFa0l3OHJrdkxid2RvS3c4TS9ERkxxRFY5WExCMzM5aUtk?=
 =?utf-8?B?OFFXdFgvTmhjZ0VYQ0tOcUZDU1hkSjROdURuaGQ1TFZNRjNiZXhhOVYwUW1X?=
 =?utf-8?B?REVseUs2bUdwYWNWUzRyUTd4dFNUSmtDVm5HeGFjVVRpS0hlQnJ2dkZ2RU8z?=
 =?utf-8?B?Qk1zb3Y5R0dob0h2K1MyS05Bb3Yrb0lZMUZpdndZVjhMNElES1VCeklBM2Zl?=
 =?utf-8?B?WGdNa2VpRHFhSktiU0dTVXFoNVhicWpDaU5pQlBDYjkxbS9lZVZzMWE4T3do?=
 =?utf-8?B?QmVVWVZWTUQ3cGk2c2NlK1dWb1FzdVhKMU9aU2YrNkNMa1FuaXpsUHMzZUpW?=
 =?utf-8?B?ZkFRc2w0U1hKSUhNVnpoSk5xYzJ1YkNoWnhUM1RzcjNWa0J4TkcvMTRaL3JD?=
 =?utf-8?B?bTRWa2l2MFBFV0tHRE5qNVFwckEvNjNSYk5xaHgyNHJhT1JQM2c1TkRZWWly?=
 =?utf-8?B?aGF0VjRNcmJJR2RQQzhUVEhTNW5VZmxhaWhaVXRQU0FBaHRBeks0RDQ5RURL?=
 =?utf-8?B?QllubWU5Mlp4RTY5ME9IeUR1TTdOMURnYUYvUVNhM1dTL20wNjlZU3lpQkMx?=
 =?utf-8?B?cGw2Y3BnRkwrdVFVdjBQVmpOMHppRHBHUUQ2RE5Qbnl0M0RMc1F3MktpVGQw?=
 =?utf-8?B?VURISzJaVGZqNjNBaWVrcnVKOTZhRkRkbjEzWTZGL05NTTEyZmlQcFkvYTdN?=
 =?utf-8?B?OHFaRW1MWEdwTlJqK2pmekdmdlhiM2s1cW5sQ2xFTUY2TnBBaEgwMUYybXZV?=
 =?utf-8?Q?twp9PYnrPCwH4XZvkC?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 326cec3a-d628-41d9-498a-08df50281a31
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Dec 2026 03:55:27.8094
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: M+DtJuP8459OuSCIW9LRPC5GxRRU2wJgw0NTVlfvJInsDQOdFKrfbAGeHX6YPlEZiK5+NrQgpjtkraBg309QeA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSCP286MB5700
X-purgate-ID: tlsNG-c1860d/1796183736-CFED287B-EACF875C/0/0
X-purgate-type: clean
X-purgate-size: 4316
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgTWljaGFsLA0KDQo+ID4gUGFyc2UgdGhlICdjcHUtbWFwJyBub2RlIGluIHRoZSBEZXZpY2Ug
VHJlZSB0byBleHRyYWN0IENQVSB0b3BvbG9neQ0KPiA+IGluZm9ybWF0aW9uLiBJZiB0aGUgJ2Nw
dS1tYXAnIG5vZGUgaXMgYWJzZW50LCBzaW1wbHkgaWdub3JlIGl0Lg0KPiBGb3IgdGhlIHYxNCwg
dGhhdCBob3BlZnVsbHkgd2lsbCBiZSB0aGUgbGFzdCByZXZpc2lvbiBvZiB0aGlzIHBhdGNoLCBj
YW4geW91DQo+IHBsZWFzZSBleHRlbmQgdGhlIGNvbW1pdCBtc2cuIEZvciBzdWNoIGEgYmlnIGNo
YW5nZSBpdCBkZXNlcnZlcyBhIHByb3Blcg0KPiBjb21taXQNCj4gbXNnIGV4cGxhaW5pbmcgd2hh
dCwgd2h5IGFuZCBob3cuDQoNCk9rYXksIEkgd2lsbA0KDQo+ID4gK3N0YXRpYyB2b2lkIF9faW5p
dCBmcmVlX3RvcG9sb2d5X3RhYmxlKHZvaWQpDQo+ID4gK3sNCj4gPiArICAgIHVuc2lnbmVkIGlu
dCBjcHU7DQo+ID4gKw0KPiA+ICsgICAgaWYgKCAhY3B1X3RvcG9sb2d5ICkNCj4gPiArICAgICAg
ICByZXR1cm47DQo+IFlvdSBkaWQgbm90IHVzZSBnb3RvIGFzIEkgc3VnZ2VzdGVkIGFuZCBpbnN0
ZWFkIHVzZWQgaWZzLiBJdCdzIG9rIGJ1dCB3aXRoIHRoYXQNCj4gdGhpcyBjaGVjayBpcyBub3cg
ZGVhZC4NCg0KT2theSwgSSB3aWlsIHJlbW92ZSB0aGUgY29kZS4NCg0KPiA+IC0tLSAvZGV2L251
bGwNCj4gPiArKysgYi94ZW4vY29tbW9uL2RldmljZS10cmVlL2NwdS10b3BvbG9neS5jDQo+ID4g
QEAgLTAsMCArMSwzNzQgQEANCj4gPiArLyogU1BEWC1MaWNlbnNlLUlkZW50aWZpZXI6IEdQTC0y
LjAtb25seSAqLw0KPiA+ICsvKg0KPiA+ICsgKiBEZXJpdmVkIGZyb20gTGludXgga2VybmVsIDcu
MCdzICRkcml2ZXJzL2Jhc2UvYXJjaF90b3BvbG9neS5jDQo+ID4gKyAqIFBhcnNlIGNwdSB0b3Bv
bG9neSBpbmZvcm1hdGlvbi4NCj4gPiArICovDQo+ID4gKw0KPiA+ICsjaW5jbHVkZSA8eGVuL2Fj
cGkuaD4NCj4geGVuL2FjcGkuaCBpcyBub3QgdXNlZCBoZXJlIGFuZCBwbGVhc2UgaW5jbHVkZSB4
ZW4vZHQtY3B1LXRvcG9sb2d5LmgNCg0KT2theS4NCg0KPiA+ICsjaW5jbHVkZSA8eGVuL2NwdS10
b3BvbG9neS5oPg0KPiA+ICsjaW5jbHVkZSA8eGVuL2NwdW1hc2suaD4NCj4gPiArI2luY2x1ZGUg
PHhlbi9kZXZpY2VfdHJlZS5oPg0KPiA+ICsjaW5jbHVkZSA8eGVuL2Vycm5vLmg+DQo+ID4gKyNp
bmNsdWRlIDx4ZW4vaW5pdC5oPg0KDQoNCj4gPiArc3RhdGljIGludCBfX2luaXQgcGFyc2VfY2x1
c3Rlcihjb25zdCBzdHJ1Y3QgZHRfZGV2aWNlX25vZGUgKmNsdXN0ZXIsDQo+ID4gKyAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgdW5zaWduZWQgaW50IHNvY2tldF9pZCwNCj4gPiArICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICB1bnNpZ25lZCBpbnQgY2x1c3Rlcl9pZCkNCj4g
PiArew0KPiA+ICsgICAgYm9vbCBoYXNfY29yZXMgPSBmYWxzZTsNCj4gPiArICAgIGludCByZXQg
PSAwOw0KPiA+ICsNCj4gPiArICAgIGlmICggZHRfZmluZF9jaGlsZF9ub2RlX2J5X25hbWUoY2x1
c3RlciwgImNsdXN0ZXIwIikgKQ0KPiA+ICsgICAgew0KPiA+ICsgICAgICAgIHByaW50ayhYRU5M
T0dfRVJSDQo+ID4gKyAgICAgICAgICAgICAgICJUb3BvbG9neSBmb3IgY2x1c3RlcnMgb2YgY2x1
c3RlcnMgbm90IHlldCBzdXBwb3J0ZWRcbiIpOw0KPiA+ICsgICAgICAgIHJldHVybiAtRUlOVkFM
Ow0KPiA+ICsgICAgfQ0KPiA+ICsNCj4gPiArICAgIGZvciAoIHVuc2lnbmVkIGludCBjb3JlX2lk
ID0gMDsgOyBjb3JlX2lkKysgKQ0KPiA+ICsgICAgew0KPiA+ICsgICAgICAgIGNvbnN0IHN0cnVj
dCBkdF9kZXZpY2Vfbm9kZSAqY29yZTsNCj4gPiArICAgICAgICBjaGFyIG5hbWVbMjBdOw0KPiA+
ICsNCj4gPiArICAgICAgICBzbnByaW50ZihuYW1lLCBzaXplb2YobmFtZSksICJjb3JlJXUiLCBj
b3JlX2lkKTsNCj4gPiArICAgICAgICBjb3JlID0gZHRfZmluZF9jaGlsZF9ub2RlX2J5X25hbWUo
Y2x1c3RlciwgbmFtZSk7DQo+ID4gKw0KPiA+ICsgICAgICAgIGlmICggIWNvcmUgKQ0KPiA+ICsg
ICAgICAgICAgICBicmVhazsNCj4gPiArDQo+ID4gKyAgICAgICAgaGFzX2NvcmVzID0gdHJ1ZTsN
Cj4gPiArDQo+ID4gKyAgICAgICAgcmV0ID0gcGFyc2VfY29yZShjb3JlLCBzb2NrZXRfaWQsIGNs
dXN0ZXJfaWQsIGNvcmVfaWQpOw0KPiA+ICsgICAgICAgIGlmICggcmV0ICE9IDAgKQ0KPiA+ICsg
ICAgICAgICAgICByZXR1cm4gcmV0Ow0KPiA+ICsgICAgfQ0KPiA+ICsNCj4gPiArICAgIGlmICgg
IWhhc19jb3JlcyApDQo+ID4gKyAgICAgICAgcHJpbnRrKFhFTkxPR19XQVJOSU5HICIlczogZW1w
dHkgY2x1c3RlclxuIiwNCj4gPiArICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgZHRfbm9k
ZV9mdWxsX25hbWUoY2x1c3RlcikpOw0KPiBJbmNvcnJlY3QgaW5kZW50YXRpb24uDQoNCkkgd2ls
bCBmaXggaXQuDQoNCj4gPiAraW50IF9faW5pdCBkdF9pbml0X2NwdV90b3BvbG9neSh2b2lkKQ0K
PiA+ICt7DQo+ID4gKyAgICB1bnNpZ25lZCBpbnQgY3B1Ow0KPiA+ICsgICAgaW50IHJldDsNCj4g
PiArDQo+ID4gKyAgICBBU1NFUlQoY3B1X3RvcG9sb2d5KTsNCj4gPiArDQo+ID4gKyAgICByZXQg
PSBwYXJzZV9kdF90b3BvbG9neSgpOw0KPiA+ICsgICAgaWYgKCByZXQgPT0gMCApDQo+ID4gKyAg
ICAgICAgZm9yX2VhY2hfcG9zc2libGVfY3B1KGNwdSkNCj4gPiArICAgICAgICAgICAgc2V0dXBf
c2libGluZ3NfbWFza3MoY3B1KTsNCj4gSSB0aG91Z2h0IGFib3V0IHdoYXQgSSB0b2xkIHlvdSBh
IGZldyByZXZpc2lvbnMgYWdvIGFib3V0IGEgbWlzc2luZyBjaGVjayBpZiB3ZQ0KPiBjb21wYXJl
IHRoaXMgY29kZSB0byBMaW51eC4gSSB0aGluayB3ZSBuZWVkIHRvIGhhdmUgb25lIGkuZS4gdG8g
Y2hlY2sgdGhhdCBldmVyeQ0KPiBDUFUgaXMgaW5kZWVkIGRlc2NyaWJlZCBpbiBvdXIgY3B1IHRv
cG9sb2d5LiBPdGhlcndpc2UsIGlmIGBjcHUtbWFwYCBkb2VzIG5vdA0KPiBkZXNjcmliZSBhIENQ
VSwgc3VjaCBDUFUga2VlcHMgdGhlIGludmFsaWQgdmFsdWVzIGFuZCBlbmRzIHVwIGJlaW5nIHBs
YWNlZCBpbg0KPiBpdHMgb3duIHNvY2tldC9jbHVzdGVyL2NvcmUuDQoNCk9rYXksIEkgd2lpbCBh
ZGQgc29tZSBjaGVja3MuDQo=

