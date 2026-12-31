Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 645B7606A31F
	for <xen-devel@archiver.kernel.org>; Thu, 31 Dec 2026 02:11:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=uGLK0p+c
Received: from list by lists.xenproject.org with outflank-mailman.1553147.1724659 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xj5d5-00063a-Fp; Thu, 31 Dec 2026 02:10:59 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1553147.1724659; Thu, 31 Dec 2026 02:10:59 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xj5d5-00063S-CB; Thu, 31 Dec 2026 02:10:59 +0000
Received: by outflank-mailman (input) for mailman id 1553147;
 Thu, 31 Dec 2026 02:10:58 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <taka@valinux.co.jp>) id 1xj5d4-00062q-39
 for xen-devel@lists.xenproject.org; Thu, 31 Dec 2026 02:10:58 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xj5d3-008Vfo-53
 for xen-devel@lists.xenproject.org; Thu, 31 Dec 2026 03:10:57 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b35b940-8faa-0a2a0a5109dd-0a2a4506b498-26
 for <xen-devel@lists.xenproject.org>; Thu, 31 Dec 2026 03:10:57 +0100
Received: from [52.101.229.111]
 (helo=TY3P286CU002.outbound.protection.outlook.com)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b35b9ae-3eaf-0a2a45060019-3465e56ffb13-3
 for <xen-devel@lists.xenproject.org>; Thu, 31 Dec 2026 03:10:56 +0100
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:458::18)
 by OS7P286MB6652.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:42c::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Thu, 31 Dec
 2026 02:10:52 +0000
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6]) by OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6%4]) with mapi id 15.21.0779.008; Thu, 31 Dec 2026
 02:10:52 +0000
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
 b=ZjDgOE2++iWObQRV+GUPk6FHHfFf+IxXJ+tvmmm9AJJuLJ1TQ4YdguAi7w1QRH9+Ko28um2yyGZD8fVEoPkCYLB2EQr/iCdRIy/atSadxnmoGigG9w8DsSACq9b9/tahE8/qOmdLtb49s/kVvEnhNss4vfr8V960hP5yKfNpitca38rowtmOoC6zgAHKUDe1w+qg/RGiJeR5Df+PJX+kJF9IXdsxWqpyLEpTR3kL+qj4Qm7tXZm2Ap/AOsmqyk4zmv3n06rTcXCHXsHNVwn0RikZJaIAjCLKDwy2aq23kBMVUVusVBCulxztvXIvtGyl3NgM5cm8ORN7fwNaqn2aSw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VD6j+j9Gs9XqApbJXGXFL3fJAPP7jFKA/MRau++7PC8=;
 b=ygzbajXVhk0nIEiB9rmmPo5ZKlxXP9RwOQgitRjCUhw2lyvE5Ts9Bghc9K8xDc0qE1p99W0bDDycpuflk61Yd5RRWSgNVhoaPtQnk4Sywx8yNI4fDoYivQAQog248SdEW8+joQDChTGu8A0tXG2A8m3PPTl/9xH69TlcdQUUSSafwOCyT6lTFmId70OQnmovWrcyRxjp/8CtDMR5q/l9HAEpmmTzMW181e2yHohvWcGIGoR9bTmEgwzCncsEgZJT9T/cmaIfnaZPc4vxexOwG92dZ8i0FeFOktXCDTsSJ3wYi25p0QOagI4+3ei8nRt57ccb6uTzCbLLDvoxfsGSwg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VD6j+j9Gs9XqApbJXGXFL3fJAPP7jFKA/MRau++7PC8=;
 b=uGLK0p+ch0q95xVXxJ93l2hUTBV4Jd9R2jaX7hW2JtLpFmJwymSvrQnxk/A1Kk7IvU40vSZ60vaIboR3yhFSkSTbcjr/CcF8NoAbo+zbdEV/SPXosFg7QFN8F5lAjXxB9TCU7Rz5Owl1OM5A6V+Rqd1F27d/gk6RJyc+iN1We00=
From: Hirokazu Takahashi <taka@valinux.co.jp>
To: Jan Beulich <jbeulich@aol.com>
CC: "michal.orzel@amd.com" <michal.orzel@amd.com>, Andrew Cooper
	<andrew.cooper3@citrix.com>, Anthony PERARD <anthony.perard@vates.tech>,
	Julien Grall <julien@xen.org>, =?utf-8?B?Um9nZXIgUGF1IE1vbm7DqQ==?=
	<roger.pau@amd.com>, Stefano Stabellini <sstabellini@kernel.org>,
	"xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
Subject: RE: [PATCH v4 07/30] xen/common: Allow building ARM32 Xen with
 CONFIG_NUMA
Thread-Topic: [PATCH v4 07/30] xen/common: Allow building ARM32 Xen with
 CONFIG_NUMA
Thread-Index: AQHdkT12USsUwBnrHkucGEmiFjNxBbdqdYQAgAv/ACA=
Date: Thu, 31 Dec 2026 02:10:52 +0000
Message-ID:
 <OS9P286MB72225E6323F54D4EC32F595E822FA@OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM>
References: <20261221112107.338468-1-taka@valinux.co.jp>
 <20261221112107.338468-8-taka@valinux.co.jp>
 <4f84da38-a8bf-4d46-a421-db562c5465d3@aol.com>
In-Reply-To: <4f84da38-a8bf-4d46-a421-db562c5465d3@aol.com>
Accept-Language: ja-JP, en-US
Content-Language: ja-JP
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: OS9P286MB7222:EE_|OS7P286MB6652:EE_
x-ms-office365-filtering-correlation-id: 389c358f-1b8a-4306-f607-08df66e34b91
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|23010399003|261223233116899003|376014|366016|22082099003|18002099003|38070700021|10067099003|261021121427099003|261021135927099003|261022075727099003|261102123227099003|261009223027099003|6133799003|4143699003|56012099006;
x-microsoft-antispam-message-info:
 DloQINEM5fbbdzmfXD1L7kD5UEkwYZEr9sBqFw3g66VyqvvfcKi5ZBMI+xASJ7Dbqjqe+3P/FZSO2jUSyMpZdN6t60iTzKglqDPDb60eMv150/Ikaa0DfhgnmA6w7f0/GJ1N6gzdWLdt1U2FCQ6rwHX6T0E6Ym1vOAp3YYjf387JSR1Xu50G72VUzzL9XVz69+dnswdgMIhYbCf7Z1JeOSwHx5J+zOwEj3uoltHZRI8cEMNaxhS+c20hIlQjGqy/O2DWGLzNSgpliG9Y3VTEoupfKSvENci2wnQ5fgEgLCBunFnzBrC3mYQxUmFrEQsgqV4Xaeo6bt4fNOX6zR3qQ0ZtgXSnFvjUWZkGjTkHOy6baohmxNbLZ2GcvY/TpO2CjabKMDciFSrPZTJanPFEdckGTefbHMtBMz6PryQx4lFKrkR6iVdFwd71yvYBXIpyWq29iN7zgalRfoaI8ZRBDXN30N66oOjZ5RZeWsGFIYaz+myp4OrN+KMwkJNnX0kjAbQIDevRlrqg/UkLLT2FJnXfH8fBJ5XFoO+f+n2nOwu6QFAogHILNz/e2Xnjyhs6KOrWDRC+g7DKePA+DBa8CghyNp00Qd36oZ3FufO8M5i9aitKYyikS38fE8moaDCus0NfuLx4WYx9bV67J42QSv8Lp+/unYlcScXYhDJP/I/n+jsZFvtoBQOsJEYYQCpnQiL5RlffJjH0JXssMTZeTvjcRgvFUBeDXGN35nnmQAI=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:ja;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(261223233116899003)(376014)(366016)(22082099003)(18002099003)(38070700021)(10067099003)(261021121427099003)(261021135927099003)(261022075727099003)(261102123227099003)(261009223027099003)(6133799003)(4143699003)(56012099006);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?dUY1S1Z0dmlxNmtGcWw0b2JyNFVnaDdiei9hRHhTcldERW9scnZpUlFuL2JC?=
 =?utf-8?B?Z1o1QXRpMEJkMmpDck9taXM0RVpiMlVTYmY0clFzaXdwWjJWNTg0NmJVeG9O?=
 =?utf-8?B?QnZrUEVqUWY5a0FzNE5iTmg3dUs1azh4ZG1RbGxsYlQwK3RGWUErTFdTUktP?=
 =?utf-8?B?TUl1b3J4ZDBaa2xZYVNldFR6aTNHZ0dYUGh1bGluTmw2UFpUV1haczhVTXJh?=
 =?utf-8?B?U0d4dERQRGFUNkgzZGRBQmFJaUhVQlNEV2ZZaEtpMDRrcVBwd3J1TXNqVk5t?=
 =?utf-8?B?OGRqeFBMcDA2K0hBWW5qK1RDUHdkSFM4UVdYbU8wem1WbnRwZU1QbXpKb1dz?=
 =?utf-8?B?Rkdka3ZpUFYwM3dCem9FT2JHZThuY1BYMDBoOVVHbjI1K0pvMG52SFFqSG5r?=
 =?utf-8?B?UnhNRXJ1WWFxWG1SQk1mbkthOHBra2dpV2FQd0h2UktUK05XQVVaeUI4U0JH?=
 =?utf-8?B?Ukl5ZXZnRlpYcllFWUQwaUdKTTc3UVRjUFBhb0R2TkNQcVIydnFqMlhJZU43?=
 =?utf-8?B?NmFNWXNxMHJqcXU3STR6Q2dMeFFTREFvYTJWWm43d2VSSFNzcllmZUFCUVpD?=
 =?utf-8?B?Ukl0Q3hjbzRST25ET1RGblIzZ0toc2U4dXg0QldDbUxVZjJ3d1A1U2hueHhE?=
 =?utf-8?B?L255SGtLMWNVeVZpSzFpL2FieGgvdThndUg4R0V5czNuU2VoSDMzL2ZSYnQr?=
 =?utf-8?B?dmo0ME03R1IwZzUrNkdPNks5bTFRNERQeTFHbm1RWnEvaDAxeE1sQzM4U3hO?=
 =?utf-8?B?dEVWUktUaGNKNnlkcGEvS1pSWEQxRmhtVW1jOEQ1YWR0RmpDMzBZcWZWdXVC?=
 =?utf-8?B?c0R2OGhlUmx5K3BtLytXcWEzMkR6Nk8zR1dLc3NKVzVSZnFXUlpYUzhEb3Q1?=
 =?utf-8?B?aDg1YVhOSEVKZE1LVEVFem80SzZCb0YvQk9lbDg4MjJQR1c2YlRsM3k2QSt1?=
 =?utf-8?B?YXk2NDFicFlFbHp3aWdzNjByczJGWWdQZjg3T2lvdW52TW01WTZyNCtSdS80?=
 =?utf-8?B?Y3gxQjlxcVRLTS9udS9zaFBuRWJCYmhzbFdTbElqU0l6di9DYm1MdWs3MnVB?=
 =?utf-8?B?MkZuK1hjTG9kYTZwb1MySUFIU25BTUdzaWx3cGRvRlBHK25DL0R5M1l0ajVn?=
 =?utf-8?B?bFBhbmF1MHpud1F5d3doM2ZJUEJqSENJUUt4b3hxOWFsbU85c1Y1WDNKYk5o?=
 =?utf-8?B?VU1GT1o4dHE0NmR3amt6ejRBUm4zVzZPblBGSmNtNTZGSG9sSjd6OER1UkJh?=
 =?utf-8?B?bHRoWFRzUDRSVVFIb3hmelBrMTlUMXEzYU1jNFFVQjdIRGt6UWdIQVBaSy9p?=
 =?utf-8?B?bW9RQmtwZC82cUI0OVk1amU5N29tdG9jTzIyNUFWejk5RW5HQWZDbHlDVDlD?=
 =?utf-8?B?anA0TVF1OG5GNSs5RzR1aVd0UFk0MXVsTzZDNGkxT0ZacE1LeE1NYUdZaHZR?=
 =?utf-8?B?anUzSW5hTyt4SlpvTWxIeDllVUlSQVNlQVNkNzJhWkxRSkUxdWYydmdNL0Vj?=
 =?utf-8?B?OW0wMGhsbFhLZWhEbWpkaG5SYkQ2NU1KRzlxZDZleDNTeUdITFZmSVBZL2pY?=
 =?utf-8?B?MmJuZmV2UkFjRGY3WVEzMW9rWGhpMnpjMXlmU1VLNmtmNmpVYVRvMUozcGlu?=
 =?utf-8?B?R1RDaUdqSGFkN2F6eTZYZGRRb09mMnk5azVmZ2ZqVWNLZDMzUUF4cytjbFNI?=
 =?utf-8?B?SVV3NEV5MVAzTkEvMnNSR1pDOEpOR0JTemp3dTl5TGlMeUp1UURrRXJaSkRY?=
 =?utf-8?B?SUE4N0NGNFE5RENyN1pld29BdXYrdGtFaEJYa0RpWi9LZ2Z2aDBaME5seXdL?=
 =?utf-8?B?S1ZTU3J6ZDlENW1UbVVUU1FQQlhITVlFUFZEaFJsS09rTmZ6VWE1YXZDNmRL?=
 =?utf-8?B?c21BZFJ6SXpqWUR0cm9MUjdWU3VXTEFndW1xWDlGU3VScHVURS9xc1JibXcr?=
 =?utf-8?B?K281b0t0WFdTblhEZ1NueVp4UFAwN3pCSFYvUmpBS0pNQUxDaHlMY2FaQncr?=
 =?utf-8?B?VWNDUlVXc1ZRQ20xVjRTaUNuQVg0eG5qbnRCTWREOGRsb3dJc05iVjJFVlZJ?=
 =?utf-8?B?TGNSaU9kVDNTWXlHS3hrc1VTczFWam01bjNMTWJRUmVjSWVOWWh3SDc4S3pQ?=
 =?utf-8?B?ckF5Q0VWN1gxWVdiUDJ4aVNPK2M1Wi9wZGJFVVkxdUVKTE1KazVvOXd5WW92?=
 =?utf-8?B?SURhOUpHMDZHSkVUT253TXB5MHFmbDMwN3cwS2ZrNUxkL3RSOWorRWdRN2F4?=
 =?utf-8?B?aVBxNkZSYzJmdTNUUGRkR2tjZFJLdXZOaXAvUUhjaC9XUEJRVUVpeEJ2Nm9D?=
 =?utf-8?Q?G4leU5fkL19VnZ3bEk?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 389c358f-1b8a-4306-f607-08df66e34b91
X-MS-Exchange-CrossTenant-originalarrivaltime: 31 Dec 2026 02:10:52.1159
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: C+4/q5GE5MRzI5UlOsfLHi2wFEStnGSlAh0x800PQSLXgvdfxV0+1/2iIH9k4j1bPvJTeNykq6alMgonbcFd6w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS7P286MB6652
X-purgate-ID: tlsNG-16d1c6/1798683057-85D4F099-8D62E839/0/0
X-purgate-type: clean
X-purgate-size: 5588
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgSmFuLA0KDQo+ID4gLS0tIGEveGVuL2NvbW1vbi9udW1hLmMNCj4gPiArKysgYi94ZW4vY29t
bW9uL251bWEuYw0KPiA+IEBAIC00NDAsNyArNDQwLDcgQEAgc3RhdGljIGludCBfX2luaXQNCj4g
YWxsb2NhdGVfY2FjaGVhbGlnbmVkX21lbW5vZGVtYXAodm9pZCkNCj4gPiAgICAgIGlmICggIW1l
bW5vZGVtYXAgKQ0KPiA+ICAgICAgICAgIHBhbmljKCJVbmFibGUgdG8gbWFwIHRoZSBOVU1BIG5v
ZGUgbWFwLiBSZXRyeSB3aXRoIG51bWE9b2ZmIik7DQo+ID4gICAgICBzaXplIDw8PSBQQUdFX1NI
SUZUOw0KPiA+IC0gICAgcHJpbnRrKEtFUk5fREVCVUcgIk5VTUE6IEFsbG9jYXRlZCBtZW1ub2Rl
bWFwIGZyb20gJWx4IC0gJWx4XG4iLA0KPiA+ICsgICAgcHJpbnRrKEtFUk5fREVCVUcgIk5VTUE6
IEFsbG9jYXRlZCBtZW1ub2RlbWFwIGZyb20gJSJQUklwYWRkciIgLSAlIlBSSXBhZGRyIlxuIiwN
Cj4gPiAgICAgICAgICAgICBtZm5fdG9fbWFkZHIobWZuKSwgbWZuX3RvX21hZGRyKG1mbikgKyBz
aXplKTsNCj4gPiAgICAgIG1lbW5vZGVtYXBzaXplID0gc2l6ZSAvIHNpemVvZigqbWVtbm9kZW1h
cCk7DQo+ID4NCj4gDQo+IFRoaXMgaXMgd2hhdCBDSSBzYXlzIChkZWJpYW4tKi14ODZfMzItKi1k
ZWJ1Zyk6DQo+IA0KPiAyMDI2LTEyLTIzVDEwOjM5OjUxLjY0NzE4M1ogMDFPIG1ha2VbNl06IEVu
dGVyaW5nIGRpcmVjdG9yeQ0KPiAnL2J1aWxkcy94ZW4tcHJvamVjdC9oYXJkd2FyZS94ZW4tc3Rh
Z2luZy90b29scy90ZXN0cy9udW1hJw0KPiAyMDI2LTEyLTIzVDEwOjM5OjUxLjc0MjY4M1ogMDFP
IHNlZCAtZSAnL14jW1s6c3BhY2U6XV0qaW5jbHVkZS9kJw0KPiA8L2J1aWxkcy94ZW4tcHJvamVj
dC9oYXJkd2FyZS94ZW4tc3RhZ2luZy90b29scy90ZXN0cy9udW1hLy4uLy4uLy4uL3hlbi9pbg0K
PiBjbHVkZS94ZW4vbnVtYS5oID5udW1hLmgNCj4gMjAyNi0xMi0yM1QxMDozOTo1MS43NjA2NDda
IDAxTyBnY2MgIC1tMzIgLW1hcmNoPWk2ODYgLURCVUlMRF9JRA0KPiAtZm5vLXN0cmljdC1hbGlh
c2luZyAtc3RkPWdudTk5IC1XYWxsIC1Xc3RyaWN0LXByb3RvdHlwZXMNCj4gLVduby11bnVzZWQt
YnV0LXNldC12YXJpYWJsZSAtV25vLXVudXNlZC1sb2NhbC10eXBlZGVmcyAgIC1nMyAtV2Vycm9y
DQo+IC1PZyAtZm5vLW9taXQtZnJhbWUtcG9pbnRlcg0KPiAtRF9fWEVOX0lOVEVSRkFDRV9WRVJT
SU9OX189X19YRU5fTEFURVNUX0lOVEVSRkFDRV9WRVJTSU9OX18NCj4gLU1NRCAtTVAgLU1GIC50
ZXN0LW51bWEuZCAtRF9GSUxFX09GRlNFVF9CSVRTPTY0DQo+IC1EX0xBUkdFRklMRV9TT1VSQ0Ug
LURfTEFSR0VGSUxFNjRfU09VUkNFDQo+IC1tbm8tdGxzLWRpcmVjdC1zZWctcmVmcyAgLURfX1hF
Tl9UT09MU19fDQo+IC1JL2J1aWxkcy94ZW4tcHJvamVjdC9oYXJkd2FyZS94ZW4tc3RhZ2luZy90
b29scy90ZXN0cy9udW1hLy4uLy4uLy4uL3Rvb2xzL2kNCj4gbmNsdWRlIC1vIHRlc3QtbnVtYSB0
ZXN0LW51bWEuYw0KPiAyMDI2LTEyLTIzVDEwOjM5OjUxLjc4ODYzNFogMDFPIEluIGZpbGUgaW5j
bHVkZWQgZnJvbSB0ZXN0LW51bWEuYzo4Og0KPiAyMDI2LTEyLTIzVDEwOjM5OjUxLjc4ODYzN1og
MDFPDQo+IC9idWlsZHMveGVuLXByb2plY3QvaGFyZHdhcmUveGVuLXN0YWdpbmcvdG9vbHMvdGVz
dHMvbnVtYS8uLi8uLi8uLi90b29scy9pbmMNCj4gbHVkZS8uLi8uLi94ZW4vY29tbW9uL251bWEu
YzogSW4gZnVuY3Rpb24NCj4gJ2FsbG9jYXRlX2NhY2hlYWxpZ25lZF9tZW1ub2RlbWFwJzoNCj4g
MjAyNi0xMi0yM1QxMDozOTo1MS43ODg4MTFaIDAxTyB3cmFwcGVkLXhlbi1udW1hLmg6NDI6MjA6
IGVycm9yOiBmb3JtYXQNCj4gJyVsbHgnIGV4cGVjdHMgYXJndW1lbnQgb2YgdHlwZSAnbG9uZyBs
b25nIHVuc2lnbmVkIGludCcsIGJ1dCBhcmd1bWVudCAyIGhhcw0KPiB0eXBlICdtZm5fdCcge2Fr
YSAnbG9uZyB1bnNpZ25lZCBpbnQnfSBbLVdlcnJvcj1mb3JtYXQ9XQ0KPiAyMDI2LTEyLTIzVDEw
OjM5OjUxLjc4ODgyMFogMDFPICAgIDQyIHwgI2RlZmluZSBLRVJOX0RFQlVHICIiDQo+IDIwMjYt
MTItMjNUMTA6Mzk6NTEuNzg4ODIyWiAwMU8gICAgICAgfCAgICAgICAgICAgICAgICAgICAgXn4N
Cj4gMjAyNi0xMi0yM1QxMDozOTo1MS43ODg4MjNaIDAxTw0KPiAvYnVpbGRzL3hlbi1wcm9qZWN0
L2hhcmR3YXJlL3hlbi1zdGFnaW5nL3Rvb2xzL3Rlc3RzL251bWEvLi4vLi4vLi4vdG9vbHMvaW5j
DQo+IGx1ZGUvLi4vLi4veGVuL2NvbW1vbi9udW1hLmM6NDQyOjEyOiBub3RlOiBpbiBleHBhbnNp
b24gb2YgbWFjcm8NCj4gJ0tFUk5fREVCVUcnDQo+IDIwMjYtMTItMjNUMTA6Mzk6NTEuNzg4ODI0
WiAwMU8gICA0NDIgfCAgICAgcHJpbnRrKEtFUk5fREVCVUcgIk5VTUE6DQo+IEFsbG9jYXRlZCBt
ZW1ub2RlbWFwIGZyb20gJSJQUklwYWRkciIgLSAlIlBSSXBhZGRyIlxuIiwNCj4gMjAyNi0xMi0y
M1QxMDozOTo1MS43ODg4MjVaIDAxTyAgICAgICB8ICAgICAgICAgICAgXn5+fn5+fn5+fg0KPiAy
MDI2LTEyLTIzVDEwOjM5OjUxLjc4ODgyNlogMDFPIEluIGZpbGUgaW5jbHVkZWQgZnJvbQ0KPiB3
cmFwcGVkLXhlbi1udW1hLmg6MTM6DQo+IDIwMjYtMTItMjNUMTA6Mzk6NTEuNzg4ODI3WiAwMU8g
L3Vzci9pbmNsdWRlL2ludHR5cGVzLmg6MTIxOjQxOiBub3RlOg0KPiBmb3JtYXQgc3RyaW5nIGlz
IGRlZmluZWQgaGVyZQ0KPiAyMDI2LTEyLTIzVDEwOjM5OjUxLjc4ODgyOFogMDFPICAgMTIxIHwg
IyBkZWZpbmUgUFJJeDY0IF9fUFJJNjRfUFJFRklYICJ4Ig0KPiAyMDI2LTEyLTIzVDEwOjM5OjUx
Ljc4OTA4OVogMDFPIHdyYXBwZWQteGVuLW51bWEuaDo0MjoyMDogZXJyb3I6IGZvcm1hdA0KPiAn
JWxseCcgZXhwZWN0cyBhcmd1bWVudCBvZiB0eXBlICdsb25nIGxvbmcgdW5zaWduZWQgaW50Jywg
YnV0IGFyZ3VtZW50IDMgaGFzDQo+IHR5cGUgJ2xvbmcgdW5zaWduZWQgaW50JyBbLVdlcnJvcj1m
b3JtYXQ9XQ0KPiAyMDI2LTEyLTIzVDEwOjM5OjUxLjc4OTA5NFogMDFPICAgIDQyIHwgI2RlZmlu
ZSBLRVJOX0RFQlVHICIiDQo+IDIwMjYtMTItMjNUMTA6Mzk6NTEuNzg5MDk1WiAwMU8gICAgICAg
fCAgICAgICAgICAgICAgICAgICAgXn4NCj4gMjAyNi0xMi0yM1QxMDozOTo1MS43ODkwOTZaIDAx
Tw0KPiAvYnVpbGRzL3hlbi1wcm9qZWN0L2hhcmR3YXJlL3hlbi1zdGFnaW5nL3Rvb2xzL3Rlc3Rz
L251bWEvLi4vLi4vLi4vdG9vbHMvaW5jDQo+IGx1ZGUvLi4vLi4veGVuL2NvbW1vbi9udW1hLmM6
NDQyOjEyOiBub3RlOiBpbiBleHBhbnNpb24gb2YgbWFjcm8gJ0tFUk5fREVCVUcnDQo+IDIwMjYt
MTItMjNUMTA6Mzk6NTEuNzg5MDk4WiAwMU8gICA0NDIgfCAgICAgcHJpbnRrKEtFUk5fREVCVUcg
Ik5VTUE6DQo+IEFsbG9jYXRlZCBtZW1ub2RlbWFwIGZyb20gJSJQUklwYWRkciIgLSAlIlBSSXBh
ZGRyIlxuIiwNCj4gMjAyNi0xMi0yM1QxMDozOTo1MS43ODkwOTlaIDAxTyAgICAgICB8ICAgICAg
ICAgICAgXn5+fn5+fn5+fg0KPiAyMDI2LTEyLTIzVDEwOjM5OjUxLjc4OTEwMFogMDFPIC91c3Iv
aW5jbHVkZS9pbnR0eXBlcy5oOjEyMTo0MTogbm90ZToNCj4gZm9ybWF0IHN0cmluZyBpcyBkZWZp
bmVkIGhlcmUNCj4gMjAyNi0xMi0yM1QxMDozOTo1MS43ODkxMDFaIDAxTyAgIDEyMSB8ICMgZGVm
aW5lIFBSSXg2NCBfX1BSSTY0X1BSRUZJWCAieCINCj4gMjAyNi0xMi0yM1QxMDozOTo1MS45MDA2
MzFaIDAxTyBjYzE6IGFsbCB3YXJuaW5ncyBiZWluZyB0cmVhdGVkIGFzIGVycm9ycw0KPiAyMDI2
LTEyLTIzVDEwOjM5OjUxLjkwMzY3MVogMDFPIG1ha2VbNl06ICoqKiBbTWFrZWZpbGU6NDQ6IHRl
c3QtbnVtYV0gRXJyb3IgMQ0KDQpJIG9yaWdpbmFsbHkgaW50cm9kdWNlZCBQUklwYWRkciBzbyBp
dCBjb3VsZCBidWlsZCBmb3IgYm90aCBBcm02NCBhbmQgQXJtMzIsIGJ1dA0KRm9sbG93aW5nIFN0
ZWZhbm8ncyBzdWdnZXN0aW9uIHdlJ3JlIGxpbWl0aW5nIE5VTUEgc3VwcG9ydCB0byBBcm02NCwg
c28gdGhpcw0KY2hhbmdlIGlzIG5vIGxvbmdlciBuZWVkZWQuIEkgd2lsbCByZXZlcnQgaXQuDQoN
ClRoYW5rIHlvdSwNCkhpcm9rYXp1IFRha2FoYXNoaS4NCg==

