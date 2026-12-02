Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F685606A688
	for <xen-devel@archiver.kernel.org>; Wed,  2 Dec 2026 08:50:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=stoSm088
Received: from list by lists.xenproject.org with outflank-mailman.1509643.1702261 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYg2Y-0006NT-20; Wed, 02 Dec 2026 08:50:14 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1509643.1702261; Wed, 02 Dec 2026 08:50:14 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYg2X-0006NM-VU; Wed, 02 Dec 2026 08:50:13 +0000
Received: by outflank-mailman (input) for mailman id 1509643;
 Wed, 02 Dec 2026 08:50:12 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <taka@valinux.co.jp>) id 1xYg2V-0006NF-Va
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 08:50:12 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYg2V-00BqMD-BT
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 09:50:11 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b0fdbbd-2eae-0a2a0a5409dd-0a2a4509e438-26
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 09:50:11 +0100
Received: from [52.101.125.90]
 (helo=TYVP286CU001.outbound.protection.outlook.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b0fdbbe-be1a-0a2a45090019-34657d5a8a32-3
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 09:50:08 +0100
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:458::18)
 by TY4P286MB6151.JPNP286.PROD.OUTLOOK.COM (2603:1096:405:1db::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 08:49:59 +0000
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6]) by OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 08:49:59 +0000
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
 b=pB+q/0yuPBLYIvken2KylSzNq+j64e+Qw7VDMxGdyZ2DQMdqW0/oy96/GE3bdhrazwRbuhnpbhULEUD0GcOxB3wc30+0Yp0/N94qOoN0MzW2UJalzFKFrDpPF65tObZCKGpGsxAJJ/PZZpLE8/tYrNzJD38McwqQ6ZVOs5b7C+E4ug8ehu5Zh1oRwKNJWMJQB+bkGON83o2CoiwghfyuabQfzzSa3ZF+dahx0EvSBeufRSA1kMvgyF1rLT3dVlkwTnzg2zUTPzLK0aFdX4WpbS8NFN9CXLz2KnucZamFV6YrQjnj4g0avooKH3avNJV6DbMGJBNLfn/vHG7/Wj+XPg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5Lrm3uNrfOz/jCj3q6hJxgHQC9tTM7kFIbE0O7zG9TI=;
 b=rfg6ANEliRhFneMj0GkXVoux533/SGdpgh5cWaZYVJS0Y4rg6u2QGgwN4MWhdkSxhkW6Qx4ZsoeRN8Nejdv06inycL0y+/jgSCvJZoAQkZtsteis0qjOWtfwuIdfZr9PMHaFjkBdmiotJNmIfkwi3n2IS93rBaLOaM5hCwkuXpuFaNx8hQV0rgVLRVvyD9Dh+hR7br7UPsYc9XJKsbn+W05Gi6gkx0bwreatA0CWntc0xnZI7vQpMZgmE1jtQpVXlo22Hfo4R167EMztW/Wq7c1q29aDZavGtXU1rgeKsnEMxP1W9U0qDgjmiqbbNVCxkfZI1dvG3+jknqFjOE7nkw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5Lrm3uNrfOz/jCj3q6hJxgHQC9tTM7kFIbE0O7zG9TI=;
 b=stoSm088/iUbExL9O3KHJ5z07k0yNa+SsfiAZqbMFOXI6ZqZhdpEO80UQAY6zABuE8Kf6Y6oCrR29XKbDoAmS8oZN6KnDFDn1sFhab6eMOm3Ri08minbFNo6H6crv/hzMaM0B+MNCxz0sAltjsRHs/9jezHgQdesn5ZVbkHXXjM=
From: Hirokazu Takahashi <taka@valinux.co.jp>
To: "Orzel, Michal" <michal.orzel@amd.com>, "xen-devel@lists.xenproject.org"
	<xen-devel@lists.xenproject.org>
CC: "jbeulich@suse.com" <jbeulich@suse.com>, Stefano Stabellini
	<sstabellini@kernel.org>, Julien Grall <julien@xen.org>, Bertrand Marquis
	<bertrand.marquis@arm.com>, Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Subject: RE: [PATCH] xen/acpi: Do not pass ACPI PPTT to Dom0
Thread-Topic: [PATCH] xen/acpi: Do not pass ACPI PPTT to Dom0
Thread-Index: AQHdgiyz0PMP53Tz90ac/gyxNi0iIrdJZhWAgAAIEvA=
Date: Wed, 2 Dec 2026 08:49:58 +0000
Message-ID:
 <OS9P286MB7222D357C6A63E3A856EB7FF824C2@OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM>
References: <20261202071334.160204-1-taka@valinux.co.jp>
 <8510510b-dc73-410d-aa8b-7ba21a29c19b@amd.com>
In-Reply-To: <8510510b-dc73-410d-aa8b-7ba21a29c19b@amd.com>
Accept-Language: ja-JP, en-US
Content-Language: ja-JP
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: OS9P286MB7222:EE_|TY4P286MB6151:EE_
x-ms-office365-filtering-correlation-id: cb6008a0-deeb-44cd-2e34-08df50513f02
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|4143699003|18002099003|261009223027099003|22082099003|10067099003|56012099006|261021121427099003|261026121527099003|261028144727099003|261102123227099003|261026140227099003|261022075727099003|261022105027099003|38070700021;
x-microsoft-antispam-message-info:
 u8jIczxxydTn0V8ghxBbHzLSk/awq84c5/r25mrEj+FrRxJOIivDit9H1pwSSZFap2VyzSJosscmu23TN2HIY6Zp7sXIVoY9NuFZE58dbnfznmL9QkOlHISwzyZ5PuEbyNdfIHZ4jD5rjl0VT54K+YN5jyyXZFkGK1Qh/vPxha7VIABdyQV0q/CAAOXqR8m5WuAGRrOpHTcs3zPByRhwxPRUjav3BdQJoZb3AS3ec9t9w2SWLL6nbi1FhFwakNc7uHTo6sY3ZazJbUluLE76F0rfT8IrSBsWUkM3iApZ3AnxKRfkiR+MQlvEf/7NXvcpHnCmY7E3pC7jFCV1ypOkn7dnEA5pkHytKmAIVh/1VEFLG4z90rrajBdhCd20svMQk/rIghLP7FFI8u1mQ1OgfG818vmPk7cOS6CtKuDsRVnriQoF/ovw12MqRnXxsJ+LNfe5msYP8h2gz9UQwU7qxN3e2AgTM11/M/do05dgqocepJk50+etsbuzaFt1kOW2vghK3+wVVskT2u4mKahpduHwXz8bl4cq9r4CUu1RmFjHJsYwbMiTsuZwtO7CIGaLK6vf4Ib+UiInPcJHKvEDVsFIrDVbYiDSMf9iZ00tUB1IVZW49AJZ2cK0gIi02VItUhPihPE/whak4NLvZE3uC5v06icbUHxV932voV1odYfPC8O1DlfJPo7WKJWPfNsJmvZOojD9qZAYZ8Oum0VBch+p6JXg10Bb26T9fVVbeTo=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:ja;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(4143699003)(18002099003)(261009223027099003)(22082099003)(10067099003)(56012099006)(261021121427099003)(261026121527099003)(261028144727099003)(261102123227099003)(261026140227099003)(261022075727099003)(261022105027099003)(38070700021);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?WFRjbzRieURPUFYvTmY3RzdBOGhUMWJFMjZNWlYrYzlVbzNCVTloYTRlTVVS?=
 =?utf-8?B?ckg3M3pEV0xHK1U0Q2JhVlAwSW13bGtTaDJHMGJxZEFyREc0TU8zRUc0Y25W?=
 =?utf-8?B?NFNRd21abFduRE4vK3dkeDRVdVpuUDNMRjJ2MzZOYm9iSGtCeEczMUxVQWJY?=
 =?utf-8?B?Y1RKOVRzSzRkL0M2V1VEeFNydVV6ekI4Tko5eTcvcDNGbHA0MTFtcURseVpF?=
 =?utf-8?B?NldkSXZML0JaSGp3eFNiQW1hYWNUWTkvT1pDWFQ0elh4QWVhRVhRaFEyVWI0?=
 =?utf-8?B?U0NLaEZZejdJemNnNmsvZldzZDRRdHg3eXRaOXlIQVRlMUQ0dCsxUkNwVUVE?=
 =?utf-8?B?S0p2bzlTSVJyb2RXamZ4K0d0M04wWjlMcE9EUnFiMnZocW9zRlBnZkJzNWpD?=
 =?utf-8?B?VVZDQTR4LzR3ZDlZNWJkSkl2Z2J2ZDNHdURBN3JOM2t0NWtKc1NRazZxdko5?=
 =?utf-8?B?RTJVSnBhNkhYSmdHbVJocHNEMUFYNkIra3NWQkJGVkdQNUpnU3VlSWJnYUx5?=
 =?utf-8?B?ZDRHbFM0bjF0SVZuTkJzRlVodDFtQTFBbzdYckxESFhBY1htYjJkbWRQMlFE?=
 =?utf-8?B?TUlsU04xNnFhS1Jxd25YK1d0eGRGV1hwd05LYmZxM3d4K05NMlVXSFQyS0x4?=
 =?utf-8?B?cE4xdlBQbElnRVdjdzc0cWd4eXdrakhXZ1lDcE9WRTRkT1gzc2pVd3lxaXdC?=
 =?utf-8?B?WFUyL1BmenBoZUlrbGxFMUpoaUs0SG5ySWNxMlUraUhhcFhtZkpOVFNBeGtN?=
 =?utf-8?B?aDBuQzlQOWZ3YXpDZXArcVFYQUFxWFJJN3MrQ2hGZ3dyUW9PMWVsNzNuM2s0?=
 =?utf-8?B?K3c1b2VqQVZHa3dKSzQwNG8yOWp2cHN2SVpHYjNqalRvNVgvN3JFK0IxRzhw?=
 =?utf-8?B?TVBBUmJLbHZZY2krNkdSeWs4cm5laU1XcWNXS243cWt3NTdIbkpzdFdib000?=
 =?utf-8?B?UW5WdWl3Z2Izd1N3b3ljT2pJM3pWRjVkbXFrbnpjbFRHZmNaampoOGFoeURt?=
 =?utf-8?B?ZzVCREFWU0hpR0crTC9Fc01sbHpFaThBdFQxeDJvNGI4Yk15bnUwYnJsQk9P?=
 =?utf-8?B?RVVlL3IybEo0RFFtWG1Ga2RuRDBhaDJVeW1mei96R0diNlJYZnFSMW9Gb01S?=
 =?utf-8?B?bm9jTUZtL2lWOUQ1ckhrVUZhRU42ajJ0RWMyUS9tSXVWaUQzV3A2aTR1RXND?=
 =?utf-8?B?djB3V0x1NHdFdzBRZnN0THhqZ0hwQW43TisrWDI0bm9PTkM3SjJ3UW5ZaEpE?=
 =?utf-8?B?dlljRlE4cVdDVUxHOCtFT2lRdFo0N2x6aWgxenBEajhHM2J4Ulk0VnNaWmNV?=
 =?utf-8?B?L1JFK3k1YXdhbS9UY2JHUHNWekZkK2owTjlSRXA5d2xHWWtGeXRYdVZCakgx?=
 =?utf-8?B?SFpjYk03TXVka3BNdmJqc3k3cmt4Y2UxZG9KQVhpM2dFUDJjTThvZldXZ1Zn?=
 =?utf-8?B?UVlsOXBnL0tSQVpOMmQ0MWVoR2FNcGVGRnVpZFpHdmNHdHhyNFNaZGRzZXZm?=
 =?utf-8?B?TXZEYXdqeUlaaDJ3VDA1WE1jK3RSL3E5bmlKWmZLcTJ5S29hSm45dnVoQUJn?=
 =?utf-8?B?ZmpQRkNPVHo5Vkd2TTdUNGhMOXhoczRqZ3dkNEduVE1vdkV3QVFsUkRXYktQ?=
 =?utf-8?B?WUlaKzVUcmQzc0Z0UnFIM2g0d1kzMmNNbVB0R2FMVkFDZWY3aEQ3OHlibGRW?=
 =?utf-8?B?aGVsMkpLTWxMWkltQ3FKRmVUTm8xb2VPaW1oY0QzQk1FU2NUaUlaSUxTY3VR?=
 =?utf-8?B?dHRlZytHSDJ3b2RuZnlFUUFGWlR3emkzMWZMZlBseHl3cnRkRHYwTndpTVEz?=
 =?utf-8?B?emdreGw3aHFtSjdJSk16UHMyZ2o5ejhnUllhZE1qSjZmbmFZaWR4bkZiVkVx?=
 =?utf-8?B?KzdOWjZkaG5RWTJXN2FDMjlpR2dySW9VS01ZWjF1dFNEamlxOHpMYUs2RmNG?=
 =?utf-8?B?YklrVGxxQ1pueURUMXowVmRiMDNMMzdzLzlUeFNTdFREcTErVkwzVi8vLzFs?=
 =?utf-8?B?SU5LY1ZTcGxpUGZUekFXZENFMjgvakpWZzRndHRQUUJIRXBzNDVDS1Q1a21R?=
 =?utf-8?B?Nk5YTFlvYUR5YmtFVnRlVkplZ1pIc0JONXlXNFgvRTJtb3pRb3hPdXQxblFv?=
 =?utf-8?B?WmRCYUNNS1pRRmxJVXJROUcvVmhMdTFEN0NuRW9HdWRNR1IrNndMR05OWkd0?=
 =?utf-8?B?ZUJWY21FdzlBaVdBWTVJdFRlbDlGWS9CVHlSY1NwWlZUOG9jd2lQQ1NINDZ6?=
 =?utf-8?B?UVp5aG1yYVEvVTNXdC9zdDh1ek53aFBhaDI5TXZ4ZU1IYmdpbmhHY1pweVpw?=
 =?utf-8?Q?XUTrTd9n2ZAWO03SUs?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: cb6008a0-deeb-44cd-2e34-08df50513f02
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Dec 2026 08:49:58.8558
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: lYFuvyNZ2svTAxt4VdJskVWpKO6qg3ohXXfLYZutf3SYraxNZssOYwnSTi0AwKdj30RLCpLFIyPVbaeYerlvpw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY4P286MB6151
X-purgate-ID: tlsNG-bad1c0/1796201409-FDA6E034-30CEF68F/0/0
X-purgate-type: clean
X-purgate-size: 2222
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgTWljaGFsLA0KDQpUaGFua3MgZm9yIHBvaW50aW5nIHRoYXQgb3V0IGFuZCBmaXhpbmcgaXQg
b24gY29tbWl0IQ0KSSB1c2VkIHU2NCB0byBtYXRjaCB0aGUgZXhpc3RpbmcgQUNQSSBkYXRhIHR5
cGVzIGJ1dCBJIHdpbGwgY2hvb3NlIHVuaXQ2NF90IG5leHQgdGltZS4NCg0KVGhhbmsgeW91LA0K
SGlyb2thenUgVGFrYWhzaGkuDQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJv
bTogT3J6ZWwsIE1pY2hhbCA8bWljaGFsLm9yemVsQGFtZC5jb20+DQo+IFNlbnQ6IFdlZG5lc2Rh
eSwgRGVjZW1iZXIgMiwgMjAyNiA1OjE1IFBNDQo+IFRvOiBIaXJva2F6dSBUYWthaGFzaGkgPHRh
a2FAdmFsaW51eC5jby5qcD47IHhlbi1kZXZlbEBsaXN0cy54ZW5wcm9qZWN0Lm9yZw0KPiBDYzog
amJldWxpY2hAc3VzZS5jb207IFN0ZWZhbm8gU3RhYmVsbGluaSA8c3N0YWJlbGxpbmlAa2VybmVs
Lm9yZz47IEp1bGllbg0KPiBHcmFsbCA8anVsaWVuQHhlbi5vcmc+OyBCZXJ0cmFuZCBNYXJxdWlz
IDxiZXJ0cmFuZC5tYXJxdWlzQGFybS5jb20+Ow0KPiBWb2xvZHlteXIgQmFiY2h1ayA8Vm9sb2R5
bXlyX0JhYmNodWtAZXBhbS5jb20+DQo+IFN1YmplY3Q6IFJlOiBbUEFUQ0hdIHhlbi9hY3BpOiBE
byBub3QgcGFzcyBBQ1BJIFBQVFQgdG8gRG9tMA0KPiANCj4gDQo+IA0KPiBPbiAwMi1EZWMtMjYg
MDg6MTMsIEhpcm9rYXp1IFRha2FoYXNoaSB3cm90ZToNCj4gPiBUaGUgUFBUVCByZWNlaXZlZCBi
eSBYZW4gc2hvd3MgdGhlIHRvcG9sb2d5IG9mIHRoZSBwaHlzaWNhbCBDUFVzLA0KPiA+IHJhdGhl
ciB0aGFuIHRoZSB2Q1BVcyB1c2VkIGJ5IERvbTAuIExlYXZlIHRvcG9sb2d5LWF3YXJlDQo+ID4g
c2NoZWR1bGluZyB0byBYZW4uDQo+ID4NCj4gPiBTaWduZWQtb2ZmLWJ5OiBIaXJva2F6dSBUYWth
aGFzaGkgPHRha2FAdmFsaW51eC5jby5qcD4NCj4gPiBSZXZpZXdlZC1ieTogTWljaGFsIE9yemVs
IDxtaWNoYWwub3J6ZWxAYW1kLmNvbT4NCj4gPiAtLS0NCj4gPiAgeGVuL2FyY2gvYXJtL2FjcGkv
ZG9tYWluX2J1aWxkLmMgfCAzMQ0KPiArKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrDQo+
ID4gIDEgZmlsZSBjaGFuZ2VkLCAzMSBpbnNlcnRpb25zKCspDQo+ID4NCj4gPiBkaWZmIC0tZ2l0
IGEveGVuL2FyY2gvYXJtL2FjcGkvZG9tYWluX2J1aWxkLmMNCj4gYi94ZW4vYXJjaC9hcm0vYWNw
aS9kb21haW5fYnVpbGQuYw0KPiA+IGluZGV4IGRiMTZmN2ZhOTQuLjVhYTE3MzNlN2YgMTAwNjQ0
DQo+ID4gLS0tIGEveGVuL2FyY2gvYXJtL2FjcGkvZG9tYWluX2J1aWxkLmMNCj4gPiArKysgYi94
ZW4vYXJjaC9hcm0vYWNwaS9kb21haW5fYnVpbGQuYw0KPiA+IEBAIC0yNjMsNiArMjYzLDM0IEBA
IHN0YXRpYyB2b2lkIF9faW5pdCBhY3BpX3hzZHRfbW9kaWZ5X2VudHJ5KHU2NA0KPiBlbnRyeVtd
LA0KPiA+ICAgICAgfQ0KPiA+ICB9DQo+ID4NCj4gPiArc3RhdGljIGJvb2wgX19pbml0IGFjcGlf
eHNkdF9yZW1vdmVfZW50cnkodTY0IGVudHJ5W10sDQo+IE5ldyBjb2RlIHNob3VsZCBhdm9pZCB1
NjQvdTMyIGFuZCBzdWNoIGFzIHBlciB0aGUgQ09ESU5HX1NUWUxFLiBJJ2xsIGZpeCBvbg0KPiBj
b21taXQuDQo+IA0KPiB+TWljaGFsDQoNCg==

