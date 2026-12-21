Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B4DE606A31A
	for <xen-devel@archiver.kernel.org>; Mon, 21 Dec 2026 12:46:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=nMKuN0Hs
Received: from list by lists.xenproject.org with outflank-mailman.1544062.1719434 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfcmO-0002PI-F1; Mon, 21 Dec 2026 12:46:16 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1544062.1719434; Mon, 21 Dec 2026 12:46:16 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfcmO-0002PB-9o; Mon, 21 Dec 2026 12:46:16 +0000
Received: by outflank-mailman (input) for mailman id 1544062;
 Mon, 21 Dec 2026 12:46:14 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Mykola_Kvach@epam.com>) id 1xfcmM-0002Om-5u
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 12:46:14 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfcmL-000ORe-3g
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 13:46:13 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b291f78-e002-0a2a0a5209dd-0a2a4502e6e2-34
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 13:46:13 +0100
Received: from [40.107.159.77]
 (helo=OSPPR02CU001.outbound.protection.outlook.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b291f94-4900-0a2a45020019-286b9f4d9081-3
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 13:46:12 +0100
Received: from DU2PR03MB10163.eurprd03.prod.outlook.com (2603:10a6:10:49d::10)
 by BESPR03MB11817.eurprd03.prod.outlook.com with HTTP via P2P;
 Mon, 21 Dec 2026 12:46:10 +0000
Received: from DU2PR03MB10163.eurprd03.prod.outlook.com
 ([fe80::a0a:1c5c:7a65:5d5f]) by DU2PR03MB10163.eurprd03.prod.outlook.com
 ([fe80::a0a:1c5c:7a65:5d5f%3]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 12:46:10 +0000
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
 b=iI3CibnRsX7Hfa/jDQCcyjNA58GlRZPlc+ONmptqIuJflIXqiIG3QcLknJhIkICB5uG+JAGZBEsEu2ZL0+LK64CUpCbW/Zpd2XdzGhCsP9u2xJ2NqFUUqkVkjHPWfM9i6u8gMncv6pTT9ioPfgD0TMGaWrWk56z7itdKQ+CZ1rdSWSSHS+pq4Z4OyXgdtWR+Ci3UzxNbMwyXnBVLU6RwS7xz+DyUKpl89O8owUSk2kwLkZFV+4Q0REwfCDmkgf9IP2If8CzNHuN7ISEgFmmdclZiGXeRRjxy1ChL1WREghhOq7QhuyDSfLsiJk+Cv8P5MCliFiOxwPX/e0q5/F7voQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nDcSyr15xqroEgLM8M9kXXbfDBuHxLaE12KcZS6yeX8=;
 b=cS5bwOrP0fii81nH4dfJu8pAEcj2pkF6mJklhVIjO0S98Alpewr//GOjOwj7+tIxRlG/e9S4uoQsSLA49Dbg/JEDtXtrnGsv5fwKCO7YK23luOqlQtxUUB3eO3S+8/FOLeIi1LijZN5Gjfmoxdg9/+5CMhS9rOmHOHUG/u6TvptEHqmaXpNlfyznThE2Pvw/oNs5Ydc4AApcrzO41BTGfNSMcedN9mmXWNSC5vXreHRQnNrrOfejGt58XMf7dtSUIMe3xgLF04bW+21VHYV4sE+4rhLofVdVy0TkkvBHltC49GZtyjUaVHFiwC+tak5HtPCLUOfpx3xf5iaY97uZ/g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nDcSyr15xqroEgLM8M9kXXbfDBuHxLaE12KcZS6yeX8=;
 b=nMKuN0HsqBttVfuY4HQxTzJb9G0A4AilF0aLZxZXm1mTEERUZsmZYdvb9c5UdLpQwosfBG1F0T0Ql+OztH1WGBRU0LecupCAcusgqjqzIBJW6mtsLYIFd4JM+O2UtCKxgeu6304DqDDMGlgtKZPteAPVcaTLTTm9I7QUoMfxpt9aFLIySnEhNc9ZsYRAutq5GVJZmWMt8lbggPQRv3KQpz2QXVtR5HwHeBSH/TnkshYbpgwgCN2zTPuB4d6OP6AAZKRXZXkR0d3Mmnn015d76Wcj2xJyBhEk0oUNusnuHMH8r9ubiWLSuR0UNEigTQD903wJ30CS2UaIkrtGnCEbyw==
From: Mykola Kvach <Mykola_Kvach@epam.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Stefano Stabellini <sstabellini@kernel.org>, Julien Grall
	<julien@xen.org>, Bertrand Marquis <bertrand.marquis@arm.com>, "michal.orzel
 | Guest" <michal.orzel@amd.com>, Volodymyr Babchuk
	<Volodymyr_Babchuk@epam.com>
Subject: [PATCH 1/3] xen/arm: gic: set desc->handler before connecting hw IRQ
 to vGIC
Thread-Topic: [PATCH 1/3] xen/arm: gic: set desc->handler before connecting hw
 IRQ to vGIC
Thread-Index: AQHdkUlBfUiKOR/5CkKao5kyHgbdKg==
Date: Mon, 21 Dec 2026 12:46:10 +0000
Message-ID: <20261221124603.131497-2-mykola_kvach@epam.com>
References: <20261221124603.131497-1-mykola_kvach@epam.com>
In-Reply-To: <20261221124603.131497-1-mykola_kvach@epam.com>
Accept-Language: en-US, uk-UA
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-traffictypediagnostic: DU2PR03MB10163:EE_|BESPR03MB11817:EE_
x-ms-publictraffictype: Email
client-request-id: cfeda6f6-e419-42f3-9a5f-a5843dd849dd
request-id: abf17757-f101-4daa-93d8-08df5f6063d8
x-ms-office365-filtering-correlation-id: abf17757-f101-4daa-93d8-08df5f6063d8
x-ld-processed: b41b72d0-4e9f-4c26-8a69-f949f367c91d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|56012099006|11063799006|18002099003|22082099003|261102123227099003|261026121527099003|261028144727099003|261021123027099003|261022105027099003|261022075727099003|261021121427099003|10067099003|261026140227099003|38070700021;
x-microsoft-antispam-message-info:
 amxzRA7lJ/3mx9BokCXpuTpx6PQ2fWdioLj0pBCFnrFMdMH6XdQp4Q6o1QH3vQWSlctZjzKK3jHmTNi0Z0ceJAvm9VPlo/OAvryEklK70BC/s2rFhoxQWVHmFVJ7TTQkui6x4P/EFUViBYk4XIhOR6IUibP0POdfgY4OAp0NeZD7t7TYZoPK4tyZY6D4TtjJxkLNXuMJJCP3RWskfcmahbrJ8NFYUwcvhGP0Tw8+dmJoUsNI4+7J3p3+RqjdXZJCRzfJ+TGMWKqVfV+eAHJe1Xyv9MxKux2JGFXphJIyNHWqQ/iMGDKi+TnWSIFNAwVQSAQ08CX7XuMQATCH4rLKwf3lU4uKGJOY/JJmJq+/wXZY1SAagONM2v+0GkQhuK9jLIkmTr2rC9e7lqPQEHz5tBlsyZRJrnoGV539WeL6vl/DIGg7T/H/fKkVRShxn5ka8pPsZsiQI7j2EocbMwMxSPfeBUIo7630BfC7pbHgMqaRlFnqOhwAlFaKd53Pzpjh583pPWRgXmZ2Ju8r+/7rPUaf+HqZjTcT0PEFoY5My995Rv1IxQ/I3aqgWIq/Txxh27UQZSNSZj7BP9MSziVJnExhdAayvfk+iBnZ2TRXFH1Pmuw6k+XWTfBrjRA8QhlObvQVsCE2ov1grT3GjhfBkfKtgtoZF+x04YyUZAtXOOtYp+YsnDQHoHGAsKmmJNEZMmFb5fqadAuw89z1A1SerxEH5yW3DUVqrkbj5Yt8dFw=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(56012099006)(11063799006)(18002099003)(22082099003)(261102123227099003)(261026121527099003)(261028144727099003)(261021123027099003)(261022105027099003)(261022075727099003)(261021121427099003)(10067099003)(261026140227099003)(38070700021);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?TTU1eXZJdFNveW9wcU9qKzdRY2NvV3FRd2RYb3hlbHZSeDlSRHZlNWJtU3ly?=
 =?utf-8?B?NC9YeTNHT3JBbUpsQjU3YVQ1MWp5Q3VXRllId1JHbTVMNnBuT2lYbjR0ZldS?=
 =?utf-8?B?QzVLR3ppK2JVQWNtaEFXV1BJK2ZrMVJqNUswYTVyM1VucFRraHNoMmdOQkM2?=
 =?utf-8?B?S2E3a2NUSTMwZ0RVMytxWnBnUDlpUktKYVJwZDlMQ1B2K0NGRmdjOE0zYStR?=
 =?utf-8?B?Mm8raFRRci92cUNWcC9YbDZydkhjdGo5b3podFhYMlVqc042OG00OGlrRHFq?=
 =?utf-8?B?SWtweTNtU3hKTDl2ZVVPUGR3aGw1dzg3VTRLVTVHT082YWpzeXNuVEpiUHhM?=
 =?utf-8?B?N1EzeTNaZThsNTlnUmVpdEUvQ1o1b2g3Zk1pTmI3YXhZVkRGYVVXaHdidlRk?=
 =?utf-8?B?L2wvYVp5b2ZLblp5UkJ5OWV1akhxS3V4UG54V05RV0VKekx4M0J5a1VmcEFF?=
 =?utf-8?B?YW1kWm1TZjFVbTJGc0d2dExrdHcvQTk0VmZTc2o3ZmpHZVh0UW5ZeFdVa05i?=
 =?utf-8?B?ek1mVEg0QlhyeHJxRHNXaGFsanZXZy8yMC9mWXcwZkZYcHpaYXJhMUVxMmRt?=
 =?utf-8?B?V2ZubGJPM0FkbkVlcHA2WTNteXIyYjFORnFMQUJrdU5nMWF5ajBnK25GWlJR?=
 =?utf-8?B?dSswVm12NzBSUFhjUXEra2lDWUNqa2doeXdZQmZFajhQeTdtNE90L0lCY0ZU?=
 =?utf-8?B?QXZLOG9TWUlzam1jdTcvSzFkaEZiM0NybUcyNGRlOWlocExPU2c3emVUWGhz?=
 =?utf-8?B?eFJtNzZzV2lTLzVFUnEvQ1E5K092TTRXQUlBMWVFT0JRMzNUTVBmN0tWRkhH?=
 =?utf-8?B?VFc1MVJMcjNJNHkvSWZTcGw2dSsrUGVTOS9ucG9VZ01Db1ZObUxLYVRLR0R1?=
 =?utf-8?B?ZUtJUFp4SUNPYW02ZGdUNnlSYUlJd0pManVHdEEyLzc2NFlxZEYxZlJTOEhp?=
 =?utf-8?B?RGZkUjhUVTc2UjkrUGZYQ2JjREZwWGZpZjVnanp4ZTZ6VzhhU1NiUldIRi9l?=
 =?utf-8?B?YURZejFkTHdtclFqS1g2cnJDWHI4K2FBV1FYZldjVGF4aGNJSkRSWEl3U1Rl?=
 =?utf-8?B?OXIrRlBKUEt0bWpObUVQQk1HekJVWFlVQmR1NDAvOWhLRWtuMXVkNi9IMEZj?=
 =?utf-8?B?ekQrUFpYVFVHRHB1eCtyU0pKa042aXdRTnhwSjBjUmt2a0g1MFp4U010SWdG?=
 =?utf-8?B?SmVnUlZvZ1BrRWpvRzhVNmhBa0RMblBwd0VCQjJsRkI4U05rTWlGelNvSWY3?=
 =?utf-8?B?Z1lieE90R3F5c1cydkNzbDFuc2ZsTDNnY2F3bi85QXRtdlJBSmY3U1Q0eFZk?=
 =?utf-8?B?aEJjZys3ZUFZK3ZOYUk2YUtDOXdIRkQ4WnBpVFUvZFA5MXRRSlA0UEx1Q0hV?=
 =?utf-8?B?aWNjbzJMK0owQU9ydTlOdUl2NFhIWlBoMTZJbm9BKzJjWURLejhSTTdFbGhV?=
 =?utf-8?B?a2FHYTVNdGhkMHY5VlNGWW5GMndRYUJSUER6WVVTYkJYdEJKamIrdWNvWWUr?=
 =?utf-8?B?ZHVBZXUvZkV3TGhPOVppTDBkdkNQdkdEc1V0d3dvSHZZaTN3QklQSHF5eXZQ?=
 =?utf-8?B?d1F4ckloNjZUUjRzTVVpRWowQXVDNmVoNWRKek1UZE40ejdQdXRyOS8yeU5P?=
 =?utf-8?B?Um9qVjJUakRYdVFTNGkvYUNISFNqSWFTREkvZ2cwZVc5REpFR0FjZ3lTRWtt?=
 =?utf-8?B?UVhaeFEwR3R4YWRrTDQ2OUt5MjNoU3ZJQmpjb2hEYkcwUnlTSFoxZzluNHQv?=
 =?utf-8?B?WkpWYjRHRE94SUR5QTdTNDFCYStPVTh3WXVuMjY3MTFaVWFvZHNsakVkbjVw?=
 =?utf-8?B?SmdJYWNsanFrSWpqM1VId1hCUFdjY04rbFMwMm5kdHBJRURMS0s4d3FuOVhR?=
 =?utf-8?B?QldRT1A2dDRad0ZRbzUrd3RkV3kzWDhMZ2g1Z2ZyZVVIZUdRZHRTYUJ4bXg5?=
 =?utf-8?B?cTFqbFNmaVJiOFdtTXFjdE5STjNKYyszZ1IvL2FIbEQyclhpR1hLblZPRWxw?=
 =?utf-8?B?UEc4Y1lPa1p5cHZSYXdsclZ4bjFnc294eld3QUh0bWV5STJYRysyY2I4LzhF?=
 =?utf-8?B?elNvTXBuMjdJTUR0QUVXQjkxMDRUUlFXdEpjTjhiTlh6S2xxUHFYOHJ5V00v?=
 =?utf-8?B?TXdQSDM0cXN0bm9DZ0phNUV1UmFHMG40b0VadHh2dEsyUVQ2YXhqSk9HWW9P?=
 =?utf-8?B?aWdBSVNrR0svMXY3MmltY2xUYWlvNndiaThBUWREMXowL01LQmd4b0VaU1NM?=
 =?utf-8?B?UXgzVWhlU0drdnlSTHlqaWU0QmQ1TUhwZkdRWEEyUU5hUW0yUDF2TXJCc0tK?=
 =?utf-8?Q?V69kT/Ep/nEqM2Ztio?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DU2PR03MB10163.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: abf17757-f101-4daa-93d8-08df5f6063d8
X-MS-Exchange-CrossTenant-originalarrivaltime: 21 Dec 2026 12:46:10.5159
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: JCVVZyiV8g3RNyesjAapGb8UAX1yz77EPwnXVzlQKbcamNwMze1uHJXtSKQanG/aC1ADEL9JJu77DxuIeRz+SA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BESPR03MB11817
X-purgate-ID: tlsNG-720697/1797857173-F3D986C6-C1EE8E8C/0/0
X-purgate-type: clean
X-purgate-size: 3190
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhlIHNjaGVkdWxlciBjYW4gbWlncmF0ZSBhIHZDUFUgd2hpbGUgYSBwaHlzaWNhbCBJUlEgaXMg
YmVpbmcgYXNzaWduZWQNCnRvIGEgcnVubmluZyBkb21haW4uIEluIHRoZSBjbGFzc2ljIHZHSUMs
IFNQSXMgdGFyZ2V0IHZDUFUgMCBieSBkZWZhdWx0Lg0KTW92aW5nIHRoYXQgdkNQVSBjYW4gdGhl
cmVmb3JlIG1ha2UgYXJjaF9tb3ZlX2lycXMoKSB1cGRhdGUgdGhlIGFmZmluaXR5DQpvZiBhIG5l
d2x5IG1hcHBlZCBTUEkgZXZlbiBiZWZvcmUgdGhlIGd1ZXN0IGVuYWJsZXMgaXQuDQoNCmdpY19y
b3V0ZV9pcnFfdG9fZ3Vlc3QoKSBpbnN0YWxscyB0aGUgZ3Vlc3QgSVJRIGhhbmRsZXIgYWZ0ZXIN
CnZnaWNfY29ubmVjdF9od19pcnEoKSByZWxlYXNlcyByYW5rLT5sb2NrIGluIHRoZSBjbGFzc2lj
IHZHSUMgb3INCmlycS0+aXJxX2xvY2sgaW4gbmV3LXZnaWMuIFRha2luZyBkZXNjLT5sb2NrIGFy
b3VuZCBpcnFfc2V0X2FmZmluaXR5KCkNCmN1cnJlbnRseSBzZXJpYWxpemVzIHRoZSBjYWxsIHdp
dGggdGhlIGJpbmQuIERyb3BwaW5nIGRlc2MtPmxvY2sgdG8NCmF2b2lkIGEgbG9jayBpbnZlcnNp
b24gd291bGQgbGV0IGEgY2FsbGVyIHNlZSB0aGUgbmV3IG1hcHBpbmcgd2hpbGUNCmRlc2MtPmhh
bmRsZXIgc3RpbGwgcG9pbnRzIHRvIG5vX2lycV90eXBlLCB3aG9zZSBzZXRfYWZmaW5pdHkgaXMg
TlVMTC4NCg0KSW5zdGFsbCB0aGUgZ3Vlc3QgSVJRIGhhbmRsZXIgYmVmb3JlIGNhbGxpbmcgdmdp
Y19jb25uZWN0X2h3X2lycSgpIGFuZA0KcmVzdG9yZSB0aGUgcHJldmlvdXMgaGFuZGxlciBpZiB0
aGUgYmluZCBmYWlscy4NCg0KS2VlcCBzZXR0aW5nIF9JUlFfR1VFU1Qgb25seSBhZnRlciBhIHN1
Y2Nlc3NmdWwgYmluZC4gVGhlIEdJQyBhZmZpbml0eQ0KY2FsbGJhY2tzIGRvIG5vdCBpbnNwZWN0
IHRoaXMgYml0LCBhbmQgZG9fSVJRKCkgdGFrZXMgZGVzYy0+bG9jayBiZWZvcmUNCnRlc3Rpbmcg
aXQuDQoNClNpZ25lZC1vZmYtYnk6IE15a29sYSBLdmFjaCA8bXlrb2xhX2t2YWNoQGVwYW0uY29t
Pg0KLS0tDQogeGVuL2FyY2gvYXJtL2dpYy5jIHwgMTIgKysrKysrKysrKystDQogMSBmaWxlIGNo
YW5nZWQsIDExIGluc2VydGlvbnMoKyksIDEgZGVsZXRpb24oLSkNCg0KZGlmZiAtLWdpdCBhL3hl
bi9hcmNoL2FybS9naWMuYyBiL3hlbi9hcmNoL2FybS9naWMuYw0KaW5kZXggM2ZiMGE1NmQ5NC4u
M2IxNjdkMGI1OCAxMDA2NDQNCi0tLSBhL3hlbi9hcmNoL2FybS9naWMuYw0KKysrIGIveGVuL2Fy
Y2gvYXJtL2dpYy5jDQpAQCAtMTUxLDYgKzE1MSw3IEBAIHZvaWQgZ2ljX3JvdXRlX2lycV90b194
ZW4oc3RydWN0IGlycV9kZXNjICpkZXNjLCB1bnNpZ25lZCBpbnQgcHJpb3JpdHkpDQogaW50IGdp
Y19yb3V0ZV9pcnFfdG9fZ3Vlc3Qoc3RydWN0IGRvbWFpbiAqZCwgdW5zaWduZWQgaW50IHZpcnEs
DQogICAgICAgICAgICAgICAgICAgICAgICAgICAgc3RydWN0IGlycV9kZXNjICpkZXNjLCB1bnNp
Z25lZCBpbnQgcHJpb3JpdHkpDQogew0KKyAgICBod19pcnFfY29udHJvbGxlciAqb2xkX2hhbmRs
ZXIgPSBkZXNjLT5oYW5kbGVyOw0KICAgICBpbnQgcmV0Ow0KIA0KICAgICBBU1NFUlQoc3Bpbl9p
c19sb2NrZWQoJmRlc2MtPmxvY2spKTsNCkBAIC0xNTgsMTEgKzE1OSwyMCBAQCBpbnQgZ2ljX3Jv
dXRlX2lycV90b19ndWVzdChzdHJ1Y3QgZG9tYWluICpkLCB1bnNpZ25lZCBpbnQgdmlycSwNCiAg
ICAgQVNTRVJUKHZnaWNfaXNfc3BpKGQsIHZpcnEpKTsNCiAgICAgQVNTRVJUKCFpc19scGkodmly
cSkpOw0KIA0KKyAgICAvKg0KKyAgICAgKiBTZXQgZGVzYy0+aGFuZGxlciBiZWZvcmUgY29ubmVj
dGluZyB0aGUgSVJRIHRvIHZHSUMgc28gY29uY3VycmVudA0KKyAgICAgKiB2R0lDIHBhdGhzIChl
LmcuIGlycV9zZXRfYWZmaW5pdHkoKSB1bmRlciB2R0lDIGxvY2tzKSBuZXZlciBzZWUNCisgICAg
ICogbm9faXJxX3R5cGUuDQorICAgICAqLw0KKyAgICBkZXNjLT5oYW5kbGVyID0gZ2ljX2h3X29w
cy0+Z2ljX2d1ZXN0X2lycV90eXBlOw0KKw0KICAgICByZXQgPSB2Z2ljX2Nvbm5lY3RfaHdfaXJx
KGQsIE5VTEwsIHZpcnEsIGRlc2MsIHRydWUpOw0KICAgICBpZiAoIHJldCApDQorICAgIHsNCisg
ICAgICAgIGRlc2MtPmhhbmRsZXIgPSBvbGRfaGFuZGxlcjsNCiAgICAgICAgIHJldHVybiByZXQ7
DQorICAgIH0NCiANCi0gICAgZGVzYy0+aGFuZGxlciA9IGdpY19od19vcHMtPmdpY19ndWVzdF9p
cnFfdHlwZTsNCiAgICAgc2V0X2JpdChfSVJRX0dVRVNULCAmZGVzYy0+c3RhdHVzKTsNCiANCiAg
ICAgaWYgKCAhaXJxX3R5cGVfc2V0X2J5X2RvbWFpbihkKSApDQotLSANCjIuNTMuMA0K

