Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56AAD606A321
	for <xen-devel@archiver.kernel.org>; Mon,  7 Dec 2026 11:12:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=K1t3WTUl
Received: from list by lists.xenproject.org with outflank-mailman.1517226.1706072 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaWe2-0007Bu-RW; Mon, 07 Dec 2026 11:12:34 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1517226.1706072; Mon, 07 Dec 2026 11:12:34 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaWe2-0007A0-B8; Mon, 07 Dec 2026 11:12:34 +0000
Received: by outflank-mailman (input) for mailman id 1517226;
 Mon, 07 Dec 2026 11:12:33 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Mykola_Kvach@epam.com>) id 1xaWe0-0006k7-UA
 for xen-devel@lists.xenproject.org; Mon, 07 Dec 2026 11:12:33 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xaWe0-00FNZM-AW
 for xen-devel@lists.xenproject.org; Mon, 07 Dec 2026 12:12:32 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b16949c-e002-0a2a0a5209dd-0a2a450ccb70-8
 for <xen-devel@lists.xenproject.org>; Mon, 07 Dec 2026 12:12:32 +0100
Received: from [52.101.70.105]
 (helo=AS8PR04CU009.outbound.protection.outlook.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b1694a0-f479-0a2a450c0019-346546698168-3
 for <xen-devel@lists.xenproject.org>; Mon, 07 Dec 2026 12:12:32 +0100
Received: from DB3PR0302MB9208.eurprd03.prod.outlook.com
 (2603:10a6:10:430::13) by BESPR03MB911570.eurprd03.prod.outlook.com with HTTP
 via P2P; Mon, 7 Dec 2026 11:12:28 +0000
Received: from DB3PR0302MB9208.eurprd03.prod.outlook.com
 ([fe80::f257:38e:c0af:df28]) by DB3PR0302MB9208.eurprd03.prod.outlook.com
 ([fe80::f257:38e:c0af:df28%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 11:12:28 +0000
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
 b=qZUmHClO2JXE9b0cAzFxqwgAECmKjHkJfVpvsyOQ+eXbQ/I5zSG9bT6fGo7V7lgivUVB85+gOb6mptn8KL3AjGqTKSUk+0cBF4tVPbX9nhEQl+7veg9/zRRADF+SaHiiGT8cVzGmd39S/9IueUAEABZxh0BgvIHGa/2T+C1alxmajsW7x5tIeJc7juC259ztjE5HRSGHPxdVcm0VlkI39871OL+dTZqKM6HnqVHz3ycQBieA8F6RZXXgQq6vfP9IdtjBGM/sZ2rKzAdOBdoSZ+Yul9CjXoq/JjXsf4p5lQcDNxG561W+QhKyKd8EotVN3KF7jev963aTw0zRFSn8vw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=suIyAiIrFv3BfwlN3bSqa6DrnFfTkkCW6oacXfhrZUQ=;
 b=uZ8pWcGigxZyRXucDnI1oZFoPAjUfeQ0lNRTkeQ20LMFb1BAb06rgjoYOBS/8ORGNITBXyyLrIWxUJiZGqIA/Ah3ogXw29/g2ut/d5Nck4OpJ1WzQoH/kEgTQYRmb8VOx5er+Kirj2kkgwXWMLQKTojG5oY2/ch6607bvQ9+OtSItwzd9aNgxhGC4F0TjkmpnJukYonBpA7SeTmJPZmeTM2H+F+CX2gEp5OEkT9kwIR4GX7kPdnbxwgmBFSrXUEepVEn+AGLUJGHr0wJ8fIjnZJ/DHIxk99xnX12dGeXh0zFx2qZbdLCAPs0AxbmNZ4xLZTT4E0o8sYZW6ovTivIJg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=suIyAiIrFv3BfwlN3bSqa6DrnFfTkkCW6oacXfhrZUQ=;
 b=K1t3WTUl+3xZrnbrEw/o4vN4ZkIo7U4QwRu2HFYUe+u74NSw7xiMRc3wAVT2ETg1LsDckDabACmuLh1rzctnIe3+vCvSasagcwDftCz+QizrqRYDAOrf8yS+ksVTUnl27HwyG4tdmB9/X0lHFaH6c9dREMfPNGEo2KzliTISBakyvAAHz/TSRdk+Lu5F0EM/iD5ecMoUSRHBJTqLqUQHgleNkRtP00NVNfoxNSeZcK4teKzUTeVkdwEfarsAo0d895s99vV9EfyZ68KaaryqFC9LNx4lQAzDHa2zcMnO58GkfI75eqM1T61FIsZ8wdfZwOUZbH9lGONX4+xgCkwk+g==
From: Mykola Kvach <Mykola_Kvach@epam.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Mykola Kvach <Mykola_Kvach@epam.com>, Stefano Stabellini
	<sstabellini@kernel.org>, Julien Grall <julien@xen.org>, Bertrand Marquis
	<bertrand.marquis@arm.com>, "michal.orzel | Guest" <michal.orzel@amd.com>,
	Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Subject: [PATCH v15 11/15] xen/arm64: Keep the early UART message in the
 identity mapping
Thread-Topic: [PATCH v15 11/15] xen/arm64: Keep the early UART message in the
 identity mapping
Thread-Index: AQHdhjvXBQt+3ZyNokC4963TXekhFw==
Date: Mon, 7 Dec 2026 11:12:26 +0000
Message-ID: <20261207111141.115311-12-mykola_kvach@epam.com>
References: <20261207111141.115311-1-mykola_kvach@epam.com>
In-Reply-To: <20261207111141.115311-1-mykola_kvach@epam.com>
Accept-Language: en-US, uk-UA
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-traffictypediagnostic: DB3PR0302MB9208:EE_|BESPR03MB911570:EE_
x-ms-publictraffictype: Email
client-request-id: 1e21072d-db7c-4a39-8842-73326f9faf5c
request-id: 0d4316ac-a9d8-4ec7-07e1-08df5452fb09
x-ms-office365-filtering-correlation-id: 0d4316ac-a9d8-4ec7-07e1-08df5452fb09
x-ld-processed: b41b72d0-4e9f-4c26-8a69-f949f367c91d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|376014|23010399003|1800799024|11063799006|261009223027099003|261021123027099003|261021121427099003|18002099003|22082099003|56012099006|261102123227099003|261022075727099003|10067099003|38070700021;
x-microsoft-antispam-message-info:
 wCNIw7c2F0sLx8olQvglafRrKMK36KkaSYyP0cpoC9O4C/j7+T8hz/QoJf7HcbdfWr8steHli3UxS6wS7UyZYS8cWt7xF9SMl4i2tSB4H9CxG8OSD1Wm/OrzHXC9OsvvJ7juI+Hr6jf3z2kI+sEiI3/bvB+C8QDQIywuqlzC9kOrnOM2U2kTvbDZkbtLqx1WNGCBSCv/1SBGlZlz6n1ni68drbfJnyiz/Rb2CNf+RT6SS9BtnG3Hz83n6nf8vyLic6UA7S8nINZgCXVJuM3smfMTj1rUnm2/PXp0+XFPTUFjBobuHUH9hpHiFvBRPxzlZOVBAMuLlorKPweQvbiR4B0OFvh0RWDMI3K2iJsUBuDUm6Ez7trthyB/2V4WEjYk7uR7HeLCWzI7BLnwpkya2Jrlwzzn5h5mSCzVH0vogvN0tfgaXSQ3s/c30CBTn4FU5pr77qujp/v7DsWCDjEdMjk5wFaiAU/7GhP5cU0Pds6HdVQTNWC7b0LR2R9ZPxZQuY711oZnaS8SBFKFgtUUZADoBISlXkm6FebeCZ9TEfFiBx1qe0CPnXBW+qhDbasX+QPYgwP0Ko7hs5SiksNhoL1hqQdoGyMd4nI1MNnRMHhJgGVig0SNCySEpxB4nGXyzLXxmm78Up5VgQem265gQCdcaUpPeweh/IgRe3wJv4zJtlP7HLl/c5O/0vnxspvkEOEgYcZpf57YfBfknSTlFOmN1kqJ2XhUt/cJNRgIpFo=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(23010399003)(1800799024)(11063799006)(261009223027099003)(261021123027099003)(261021121427099003)(18002099003)(22082099003)(56012099006)(261102123227099003)(261022075727099003)(10067099003)(38070700021);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?dTFwdng0OEYwQ3FwclVOeHZyTnczRXh2cXRlUXpLeDlpZUlkQmZjODBsUE1S?=
 =?utf-8?B?NWlKc3h3QmtIRytIRCtqb1VVbkFsbERpNEoxRDhDakJVRVdnQjhOTkZGSUk2?=
 =?utf-8?B?SEk1Y1RQOE83U21qQkl0aHBKcWtPeUhSR3ZqaUlpajI2NmFTWUpPanlINDNO?=
 =?utf-8?B?MUh4ZXc4QmxMVCtwVEV3V3QwZGpLM3lPSi9QWmFDaFhzZmIrUElPNkRoRWN6?=
 =?utf-8?B?cUF0VUFlbFpMR3c3dkxjdStVNVY0OXJOazdvMGZtRjRnTXg1eGkvL2pxM21Z?=
 =?utf-8?B?NUJ6SE5qWmEweG53VzlrbmgrZFdGb0FyTkNJVmdWOGVsditreGRDcjVlU29m?=
 =?utf-8?B?a211eEllY1RZc2JBT2lkeW4wQW9sS25xOE1MOWQ4OGFLNldzVWo3bk4ybER3?=
 =?utf-8?B?WG9UelBRUWhMNCtrVndJdUpDWnFUTkxvcjNvV29OOFdDUDBKQkxFTDRETnZs?=
 =?utf-8?B?VzNRREgybG9XNUloeEY5VEUxTHRGRG9LVG9CWlk5UGtUaVhvQ0gwNmZNTXdF?=
 =?utf-8?B?NmRzcXJidkNZNk0zbCt0L2RHRmg3eGNodlhVRWFsN25wdlZEbHhsMEV2SC9N?=
 =?utf-8?B?R2ptc095R2d4OVdkUWoyckpzY0w0b0FaY1hlazljM21sL0pzQk5INTRQamdr?=
 =?utf-8?B?elYybWR2dSszMFlGQm5Mb0RMaDJQZzl6YkVGT1pVQWYyOTlxK0ZlQi9kc2lU?=
 =?utf-8?B?U1VkbUpyUngzNkpmNWU0MmFVQ2ptVlozNkpoK05zK3U5UUxhaEFwQ2E3ODdv?=
 =?utf-8?B?anRRbmczTkFwNHA5V2NVOS9GeEZsQ1k0OUJJZ1pjNXRiZkM4dmgzc0oxdWZY?=
 =?utf-8?B?aERPUG9ZeXd6ZjJWVzJEeURoWDZ5WElpbEp0Z1RQd1hxK3lsNGVNN3dUS0FZ?=
 =?utf-8?B?RlR4Vi8xZGVndmMzVUZMYkJSZElYQUdhOTV5NkMvemNsYm8vS285em1JbC9T?=
 =?utf-8?B?cFVJTjVDUXdPZGxBcWwwdFY4VkRraFZRU1p6dWpMUk5OQkx0NXppdjMwWExO?=
 =?utf-8?B?RGU5UGNSTzNQUEpCaDJLYUxvKzMrYmsrbmJiYjM3YmthWVFxLzYrMXgyZlhk?=
 =?utf-8?B?N2NyTTk2VTJlTm5uZVpYbktXTW15NG1hbFZZaUZ0UU5kd2EwOHdFZmpDMVM0?=
 =?utf-8?B?YnJtS296Q1IyQjZSVXNQeDJoRHRXbWlyVXNsYnNSOWQ0eXFoMm0zV3VoS1dG?=
 =?utf-8?B?bHREVit1bWxMMVF1Q3c0UE5vazNGTzRZRU1qUWkvUThnTGpFV3FVNStXUXZC?=
 =?utf-8?B?a2luRUx5WGd6RythNmFmQThDdmxOMWswS3liemN0dTdXT1JHUTQwM0VqejNz?=
 =?utf-8?B?NlRFcEoxeTFjL3B2VkNVaWxNR1J1dHY4Rng4eW1GY2l2VFJpc3ZFUG1sNDUr?=
 =?utf-8?B?bEdHZlhUS1lNR2tPWmhuR0dpZENwRXJ0dU5xZjM3ME9MTlZLeHM4ODNMQ0s0?=
 =?utf-8?B?akxKSjVXQ0VBZHZSaDYvUy9TTzRqSDRMSWlrc0VkNEhIdXh4eEFiN1RjbTMz?=
 =?utf-8?B?U1ZGb0dzaHBSWFRDYzVLcUYzVE5RMXpNTnhZellwa0lUZTJscDlvellNSnlR?=
 =?utf-8?B?UWhuSXJPM3Q5ZVRwSDJOcVJyWlJkN2VUeVRBUlNUcUxiS0l5RVBBd0NpZ0Vh?=
 =?utf-8?B?N3RXcnNlSnU5ZFNMNUxZUUcwL3VURktEamthT3NqUWtDVWFtK0pRcy9SUjNF?=
 =?utf-8?B?NnFBek9Ed1dKWkt0Vk41UmxPUFFNaFdMZnQ5bWFwK1FDWGVrVktzOVJOYW1i?=
 =?utf-8?B?WjNVU04yWUhmTXJRQlMvelhtZTZmNWdrYjhZV0FHb1FTL0tqRktkMFVoZmEz?=
 =?utf-8?B?TXAwNzBnUGFEU0EyNGRzdFY4aWk0RURDZytJeWlnRnhaaG5TZWFCQnZDc0tI?=
 =?utf-8?B?RUphSmY3cFIrMUZxWld2Mi9mY1NLOEhDcE5QUFpyZ0xoaFVsK1VCU3cxZXJX?=
 =?utf-8?B?eDhQMVJETDJBdzFNNW45dXFxT2lkQ1dUZnVBdlJoUFhIbHNMMEJRS2dmRE1h?=
 =?utf-8?B?RmkwVmZGdlJFY0pSeDhtemNCTWt1VkkyL3MwMTJBRVBXdmUwNzRxM0xleDNF?=
 =?utf-8?B?VnhJZGNST3RnTVF1UExRUTZISW1oeGxSVlNOYmdhVnBzbEFiUm50Q0p1N2lY?=
 =?utf-8?B?VnlRSnRXNVA2V3I3clJrSTlOLzRacnBveXRKVVh3aWx3MjNIRkh2NjZRYXh6?=
 =?utf-8?B?cldBU0IzSkxlczIyY1IvT3JjdExGVk1EOUpBOGdqSU9JZGNSTnh3OHlZUWVN?=
 =?utf-8?B?L1ZxRTFjR1k4SVE5WnFqbDI1NEp5ckhNdGRtdVloTXBCZ2cxZno4RTN5bkww?=
 =?utf-8?B?ZWNweDNlMk16MDRZbHR4MjBZK1h2b3JHQ0JMT0oyaTVLOGVZcmNadz09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DB3PR0302MB9208.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0d4316ac-a9d8-4ec7-07e1-08df5452fb09
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Dec 2026 11:12:26.2906
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: tjOqUeHJnTVH9SAvLRgjeOdNd9BtETLJJG37YgXzgVbvZ/upbBNQiyl2TyayG1zCX7JWh3uSoFLafpX7TqGnnw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BESPR03MB911570
X-purgate-ID: tlsNG-d25034/1796641952-51339A5B-4261B33A/0/0
X-purgate-type: clean
X-purgate-size: 1586
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

aW5pdF91YXJ0KCkgdXNlcyBQUklOVCgpLCB3aGljaCBwbGFjZXMgdGhlIFVBUlQgbWVzc2FnZSBp
biAucm9kYXRhLnN0ci4NClRoaXMgd29ya3MgZHVyaW5nIGJvb3QsIGJlZm9yZSBjYWNoZSBjb2xv
cmluZyByZWxvY2F0ZXMgWGVuLg0KDQpUaGUgdXBjb21pbmcgU1lTVEVNX1NVU1BFTkQgcmVzdW1l
IHBhdGggd2lsbCBhbHNvIGNhbGwgaW5pdF91YXJ0KCkgd2l0aA0KdGhlIE1NVSBkaXNhYmxlZC4g
V2l0aCBjYWNoZSBjb2xvcmluZywgWGVuIGlzIG5vIGxvbmdlciBwaHlzaWNhbGx5DQpjb250aWd1
b3VzLCBzbyB0aGUgUEMtcmVsYXRpdmUgYWRkcmVzcyB1c2VkIGJ5IFBSSU5UKCkgbWF5IG5vdCBw
b2ludCB0bw0KdGhlIHN0cmluZydzIHBoeXNpY2FsIGxvY2F0aW9uLg0KDQpVc2UgUFJJTlRfSUQo
KSB0byBrZWVwIHRoZSBtZXNzYWdlIGluIC5yb2RhdGEuaWRtYXAsIGFsb25nc2lkZSB0aGUgY29k
ZQ0KdGhhdCBuZWVkcyBpdCBiZWZvcmUgZW5hYmxpbmcgdGhlIE1NVS4NCg0KU2lnbmVkLW9mZi1i
eTogTXlrb2xhIEt2YWNoIDxteWtvbGFfa3ZhY2hAZXBhbS5jb20+DQpSZXZpZXdlZC1ieTogQmVy
dHJhbmQgTWFycXVpcyA8YmVydHJhbmQubWFycXVpc0Bhcm0uY29tPg0KLS0tDQpDaGFuZ2VzIGlu
IHYxNDoNCi0gTmV3IHBhdGNoLg0KLS0tDQogeGVuL2FyY2gvYXJtL2FybTY0L2hlYWQuUyB8IDIg
Ky0NCiAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRpb24oKyksIDEgZGVsZXRpb24oLSkNCg0KZGlm
ZiAtLWdpdCBhL3hlbi9hcmNoL2FybS9hcm02NC9oZWFkLlMgYi94ZW4vYXJjaC9hcm0vYXJtNjQv
aGVhZC5TDQppbmRleCA3ZDFlMjA1MzUzLi5mNTIzNDI3ZDQ4IDEwMDY0NA0KLS0tIGEveGVuL2Fy
Y2gvYXJtL2FybTY0L2hlYWQuUw0KKysrIGIveGVuL2FyY2gvYXJtL2FybTY0L2hlYWQuUw0KQEAg
LTQ0Nyw3ICs0NDcsNyBAQCBGVU5DX0xPQ0FMKGluaXRfdWFydCkNCiAjaWZkZWYgQ09ORklHX0VB
UkxZX1VBUlRfSU5JVA0KICAgICAgICAgZWFybHlfdWFydF9pbml0IHgyMywgMA0KICNlbmRpZg0K
LSAgICAgICAgUFJJTlQoIi0gVUFSVCBlbmFibGVkIC1cclxuIikNCisgICAgICAgIFBSSU5UX0lE
KCItIFVBUlQgZW5hYmxlZCAtXHJcbiIpDQogICAgICAgICByZXQNCiBFTkQoaW5pdF91YXJ0KQ0K
IA0KLS0gDQoyLjUzLjANCg==

