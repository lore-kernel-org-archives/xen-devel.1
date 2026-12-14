Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C15B1606A31F
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 20:05:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=aZJti3dJ
Received: from list by lists.xenproject.org with outflank-mailman.1530708.1713380 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdCIa-0006sV-EB; Mon, 14 Dec 2026 20:05:28 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1530708.1713380; Mon, 14 Dec 2026 20:05:28 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdCIZ-0006ok-KS; Mon, 14 Dec 2026 20:05:27 +0000
Received: by outflank-mailman (input) for mailman id 1530708;
 Mon, 14 Dec 2026 20:05:23 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <dmytro_prokopchuk1@epam.com>) id 1xdCIV-0005vc-9C
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 20:05:23 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdCIU-003mAz-Lu
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 21:05:22 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <dmytro_prokopchuk1@epam.com>)
 id 6b204bfc-2eae-0a2a0a5409dd-0a2a4502d7c2-12
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 21:05:22 +0100
Received: from [40.107.130.79]
 (helo=MRWPR03CU001.outbound.protection.outlook.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <dmytro_prokopchuk1@epam.com>)
 id 6b204c02-4900-0a2a45020019-286b824f7d59-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 21:05:22 +0100
Received: from AM9PR03MB7526.eurprd03.prod.outlook.com (2603:10a6:20b:3de::17)
 by DBBPR03MB6827.eurprd03.prod.outlook.com with HTTP via P2P;
 Mon, 14 Dec 2026 20:05:19 +0000
Received: from AM9PR03MB7526.eurprd03.prod.outlook.com
 ([fe80::904d:5820:80e1:41ba]) by AM9PR03MB7526.eurprd03.prod.outlook.com
 ([fe80::904d:5820:80e1:41ba%3]) with mapi id 15.21.0709.015; Mon, 14 Dec 2026
 20:05:19 +0000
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
 b=iTQI4vvAhiIQVn6SDLk2eno1NBUH+ZEpVYhMwuxVlJCbhXSLaH1mUpm9HuVyNup50BTQIt+PY52rnWb39CGJ/O9jkkl+KLEYE5GlB3X4EVV3wt2dGuzy5dncWeQIILgGOo7oySYTWNtt3IyCYJuS46DJTnB4B2RUee8BNLP8m6a1jCt9wZlBgUhXNrpCTl5S20N1IsMrvrEoHDQpwSieiSAnYj0i943ePo1XoV62Ah+5vmR3XOr8EUoStf//q9JQmEj5Cp67m3+pDIPnGcMo0bf4iaeP4/Ad4n9TNnumjq3BvS80nnmOI9rsyeZukkkvltXtbRrWUqRVLG671Sjl1A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=slEgF/hdbJ2TvKvvwyO0YZgoF0nMLjZ6in9GbyfwNpc=;
 b=H4tnGmb8VhabCIRYY1x9TMs/vyLV8MRweF6SvIbVAblz3o/MAuViQqGsCPBMjZEYUQ8m4YcOpfkyrpCe48zUmWPhY5MCsd/gMGWOpfsi41+OyiyFufN+qafbjbi7ekGjFCOmGZAbY7bNtvSRUjMPIRiLotLeN+VhLZzqB64TWQ3o7iWGlMspIqOxdiDzhjv/RUPE0R8EdBPX+dHHHHfPBhbRHK6es6fG5qJLNxwDR7L0p12WTlMQGPAV8T65fH/7BHf7wOHoHcIP96o875TMmyUtDFpbCi3gXq2jIY+oSCevYLTt70FPbRgZQnlbbnwA9skBPP86w0J8KmEiGYc9Nw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=slEgF/hdbJ2TvKvvwyO0YZgoF0nMLjZ6in9GbyfwNpc=;
 b=aZJti3dJJd5Xui244/NwZRYYmBmuJhVHtrSLiEwKvxUncoUAOAns46j86wVxy+rZeaA7yYYppwG+W6u/JH7qPzwrYXJLUBVYXzajkWio3R7G35b1qDdHrb8Jr8fA4zQzieKkMJwGRe614ZSNuv2qvHx7wmEEsgKAkRb1cSUy5Ke8iKgEODD4X6wnAXz+RASR+W7qhhWdVVJcmnXLjByRCcYwKYhJq5nsTmLKkMdsnAtSQEp8gUDJ/CU5ZjxvKxv9+4nY0HTMxcgTH1solKIohQQjNR36XoAP5fgV7dy0nvzO/gSSdoiD2sqJIPY3fhtxoyo6C+sUK6czyicwNZf1zA==
From: Dmytro Prokopchuk1 <dmytro_prokopchuk1@epam.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Dmytro Prokopchuk1 <dmytro_prokopchuk1@epam.com>, Jan Beulich
	<jan@xenproject.org>, Andrew Cooper <andrew.cooper3@citrix.com>,
	=?utf-8?B?Um9nZXIgUGF1IE1vbm7DqQ==?= <roger.pau@amd.com>, Teddy Astie
	<teddy.astie@vates.tech>
Subject: [PATCH 17/21] x86/mm: address Misra C:2012 rule 13.1 in mem-paging
Thread-Topic: [PATCH 17/21] x86/mm: address Misra C:2012 rule 13.1 in
 mem-paging
Thread-Index: AQHdjAZr7w3h00k0GkaI0ZhYmeI86A==
Date: Mon, 14 Dec 2026 20:05:09 +0000
Message-ID:
 <aec77f3d603418f6d0f071f793e34e4b1d6a31f8.1797276215.git.dmytro_prokopchuk1@epam.com>
References: <cover.1797276215.git.dmytro_prokopchuk1@epam.com>
In-Reply-To: <cover.1797276215.git.dmytro_prokopchuk1@epam.com>
Accept-Language: en-US, uk-UA, ru-RU
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-traffictypediagnostic: AM9PR03MB7526:EE_|DBBPR03MB6827:EE_
x-ms-publictraffictype: Email
client-request-id: eae30cd1-e6d9-4b33-a778-0ca91addb9b7
request-id: 3284f846-97d6-4ce1-100b-08df5a1d93e1
x-ms-office365-filtering-correlation-id: 3284f846-97d6-4ce1-100b-08df5a1d93e1
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|376014|23010399003|42112799006|366016|22082099003|18002099003|38070700021|10067099003|261022105027099003|261021123027099003|261026140227099003|261021121427099003|261102123227099003|261028144727099003|261026121527099003|261009223027099003|56012099006|11063799006;
x-microsoft-antispam-message-info:
 /mPVLSo69Z/MgC7X8koreDNrociTq5cKvfVUY/0Q3X9YVI5dwoTwJbNb/BO+kNrWMt58YcxIbBSrmfzo2iu4EH44nCJwTXRZABSeBBChr4Blphu1tWsvgiG34t+3yQGjnYMCbOP+A/WSLw00X6NSumgpjw0aFnPwxLQfbd7qja4MGfDHRm5dODm8hyMCaADOChF50KQcvtEet6wEEho4l5LZ93rqzwUH3ZAaytwSXYd9Jmz7KJ2CUuBSncrR/hsqVIa/OYY+mK7K+1gGLx1MY1GDo7ZJS9un5ltWTB37Ys4pPsZgdEbqfCHqiiwhsf5zANbkyXfgOIyD9q04GNvffbNUVjJdl0XMA8cQODQ7+/7GzY62k2HkDlhf5/nHVFsfoR2Gl67+Ux9ZmKxseXYwSRiUlvdC2v536UnBbBgvX1AMk+DoaCCKiunqP5ZoUgfOI6STl40Tau+HkzH1hXoksyY2sM/MxJAXnWmY9Vny3h3ZPhiG2WwMX75+yyxbeqq7owDP3xuEDNLaLvW2rO6e4+xcVBAhWCUDw2ydCYsUOjxiGVO0AfUBMFTHRWidihcvhNie3VgvmI3dbfv6ebXhY/iu/J43MDm6VsyL8p6c3ru5JmYu7jmrSPsT572rKWaHfAu5gUlj7jDbPHTKZ/cLdKtALaA26TDstKLuE3UdNyLjkmWk5dsadZEQzWDS96/1ZgHMdyGLC3+IYvDcsqh2ANbGgRgATq6VsceZ8TemVp0=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(23010399003)(42112799006)(366016)(22082099003)(18002099003)(38070700021)(10067099003)(261022105027099003)(261021123027099003)(261026140227099003)(261021121427099003)(261102123227099003)(261028144727099003)(261026121527099003)(261009223027099003)(56012099006)(11063799006);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?M3JpZysraE16SExkTmR3eFp0YittSDBKdTF6Mmc3STJKc1NUVDVCa0pURkpy?=
 =?utf-8?B?dXpTWjYveVI5T3VHdnJWSktSSDJVNFN0UUplTDZoSUdJYW1TTkZLWmVHL3lI?=
 =?utf-8?B?WWd1S2xlc2t2aUFuQUF4S1ZlczBsKzV4OFpHTmxYQUxmL0xTVmJQS1NwWmhk?=
 =?utf-8?B?RFBQRjI0cnJqNW5CYmpwMld3T1dKeitZOERLYVF1Y0dCZWdNYno5M2JJYWhG?=
 =?utf-8?B?UlJ2eTBGVDJwcnNmZzFzd0hXUjIySkJ4V1hMYTV6UkVjWXFyUE5HZU1MNzMw?=
 =?utf-8?B?QzFaK0R2RWxXM08wR1M4VmJEMXdjakdISXkwMzNnSHd1SmQyRkIrTnNmLzVq?=
 =?utf-8?B?eWIyZGFFOGcrb0xEd0JPZVpyYnFMczFDeStqdGZ1R1ppUXJ3bmQzRGZ1a0gy?=
 =?utf-8?B?cHBTd1cwaEo2R0lyWkIxcDV4Z3YrYVRMRkhYRjkrZitmR01lZ25XOUpRN0Y3?=
 =?utf-8?B?SnVGNEU2UUduWk5kZittdG5taFU2TERNYXlvdm5UM3p0TTd4b1hkdEQ5T2hm?=
 =?utf-8?B?dHpWSjM3cHZUa2NSVStHTVBmREZkbW5RUXhOQ1pZa0I1RlJ2ODF0dE5sN3Vz?=
 =?utf-8?B?M29YL2tCQmk2bW44NFJrSkMzVFRZaFdOdkdxSXc1aHd4dmxvWjBhdjBGY21i?=
 =?utf-8?B?YlN5YlhOR0lQeEY4YXZKSFNIcFZjTFBhZ3VIS2tJWjR6T2RPK0NJL09XS1Ra?=
 =?utf-8?B?d3JNc1dobDZTUjhKeUhtK1RvL0J6V0RzVjFvRGdHR2lLRGk5UkxEOTdHWnFF?=
 =?utf-8?B?OENhWE5PWDZZNmJ1RFltSXM2TUEvVjN5VFZXVGVKVHVvODlSSnZ0eWJrNEFB?=
 =?utf-8?B?MHQwMG5JRldMNkIyWnBsVW1HVnJySW1SalZZdVFCdStvQmdSNTJFQ25mWjhT?=
 =?utf-8?B?SWZkdXV6ZzJ0S0pQcmc5RUVYa1lXTldudTJaWWQ5UjU3ZVgzQlVOMU5SeE1r?=
 =?utf-8?B?d05hRTFNejVFek1Ea21LSGZXYWdnb1k1SU14dUluWnNIME4zaTNyQ0NmejBJ?=
 =?utf-8?B?UFNNNy9mMzFvVTdSeFVzUjRGSDNhelNGdk0zWFJUNkluS1lFdGZxUVJ2VnVX?=
 =?utf-8?B?Vm1OTEV6YTBhNjRSbDhHbVhnN2tubEFUY0lxSmw3c1dnS0I1aklJMmJTRTRP?=
 =?utf-8?B?dk9DYVRiZVhmL05GZlFKaHoxUThhOTFJNCtZZjB1TkZJQnN1K2IvdXVwVEZ4?=
 =?utf-8?B?Szl6WlZNL01kQkdQYjM3WWM2aGEwMlFWeTMxZktyamh5Y1d6NmlQS1dwQ2ZC?=
 =?utf-8?B?anI4dEp6OU9ZaTd5SWk0QVA3WUhPM3Zwekl0U2R0OG5MM3FJSnZnUGpoVGZ3?=
 =?utf-8?B?aWxQWnZJTThuQTA1KzBFQTNPUTBZRU16VE5DcElPWFROeldvSm5WbEtiZlNR?=
 =?utf-8?B?ZWFyT0tYMjVUN1EwaFViakl4dXpRSjE4Z2VMVG01dVpZMEtTZjNBTDduMHlO?=
 =?utf-8?B?L0NMVk80Q082cmVBYjhJanl3UVUzeTlCV0w1QTFpRVB0Qk4vQ0hKLzlzMlo3?=
 =?utf-8?B?ZUJOTUFZZUtNai9xSCsrOFB4K2lMdm0rQnRPY0JuMG5WT2xrMnhOb1Jwc09H?=
 =?utf-8?B?Uy9mSGJoUFVrRnZLb3R1WVlleElFYWhCTTFVMzJqVXVINkZHTmtpRDdaWFVz?=
 =?utf-8?B?SjdDaUFpdVUwM2ZjN3BSTFFJMlZwZGw0RDV3aktpbHB6L3JEZjdkcUlXNUFo?=
 =?utf-8?B?enZDLzJzYlFJTjl4dzltRUl4d29vSWhLK2tzdmdQYVhncU9MVFpxd2xFeDgy?=
 =?utf-8?B?SHdPV2x0ckpXTXlVcDNJdEZPSGh3UVpRQlVsamVDRXVvZThac24wcGhqQlpX?=
 =?utf-8?B?Z05oUkdQbHJnWUZKYTl4bUJObFo4WkpOdC9pSmMwZXZwRndxSjZqM2JxVU5o?=
 =?utf-8?B?a1gxcjdqbDNSMDBxRFZVL1BkdXhHMnpTdWJ1amZiRkZJTnhCMXN1cEF5VnlE?=
 =?utf-8?B?dzBKR29YeGxUcExKV0RDUzB2a1dUZHdURVMxTWord1luOThEZDV1ZjZPQUpC?=
 =?utf-8?B?TWFScHFFMVI4cjdBckIwM0VSL0ZBUnhTdFUvTjl4aEFDalp4R2swT0VTRUxV?=
 =?utf-8?B?ZzdYMzlQSEJRQ0p4ZFhSaEZtTUlPTTFKa1RlN2V3QjFwN0laZXRHNmJEM1NJ?=
 =?utf-8?B?QkFJOWJnaEdDa0FIWnB5NGVkdUQzQVZQUGVKYXNoNnhiVnlYYm5leURCM29U?=
 =?utf-8?B?QlRsS3E4NDhwRFE1YVU4ZzlNRzBRWmxIdjR0bGJ5ZnFwam1jL3lYTkM2TWFl?=
 =?utf-8?B?M3MvSXZucHFYMzdleUJNc280N2hKTWdWM1VmaXdVTHpoMmNHbC8wRWkzN3Jr?=
 =?utf-8?B?RVZmRVEwMEN2SzkzSkpVaEpZZ3NrQnFQS0tNYzd1Y28vbmpmLzdnWVMvZ0Rk?=
 =?utf-8?Q?uKWXm+IyCIieA5L8=3D?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AM9PR03MB7526.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3284f846-97d6-4ce1-100b-08df5a1d93e1
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 20:05:09.4265
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 6cw2WT+rDqDgvlNAwXPwcLUMVzHL/EPU4k+fFLtuj7ZDz+v32l3mDLOjLNNLfMbo3clulVdBMuZrS73fv5ZVdRY6UOoVjcvgracp6JodR04=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DBBPR03MB6827
X-purgate-ID: tlsNG-720697/1797278722-F0B876C6-EEE6A031/0/0
X-purgate-type: clean
X-purgate-size: 1886
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

cDJtX21lbV9wYWdpbmdfZHJvcF9wYWdlKCkgYW5kIHAybV9tZW1fcGFnaW5nX3BvcHVsYXRlKCkg
Y2FsbA0KZ2ZuX3goKSBmcm9tIHRoZSBpbml0aWFsaXplciBvZiBhIHZtX2V2ZW50X3JlcXVlc3Rf
dC4gTWlzcmENCkM6MjAxMiBydWxlIDEzLjEgZm9yYmlkcyB0aGF0IHBlcnNpc3RlbnQgc2lkZSBl
ZmZlY3QuIFJlYWQNCnRoZSBnZm4gZmlyc3QuDQoNCk5vIGZ1bmN0aW9uYWwgY2hhbmdlLg0KDQpT
aWduZWQtb2ZmLWJ5OiBEbXl0cm8gUHJva29wY2h1ayA8ZG15dHJvX3Byb2tvcGNodWsxQGVwYW0u
Y29tPg0KLS0tDQogeGVuL2FyY2gveDg2L21tL21lbV9wYWdpbmcuYyB8IDYgKysrKy0tDQogMSBm
aWxlIGNoYW5nZWQsIDQgaW5zZXJ0aW9ucygrKSwgMiBkZWxldGlvbnMoLSkNCg0KZGlmZiAtLWdp
dCBhL3hlbi9hcmNoL3g4Ni9tbS9tZW1fcGFnaW5nLmMgYi94ZW4vYXJjaC94ODYvbW0vbWVtX3Bh
Z2luZy5jDQppbmRleCAzMzkyOWI1MjZhLi5kZTAwODEyODYwIDEwMDY0NA0KLS0tIGEveGVuL2Fy
Y2gveDg2L21tL21lbV9wYWdpbmcuYw0KKysrIGIveGVuL2FyY2gveDg2L21tL21lbV9wYWdpbmcu
Yw0KQEAgLTI4LDkgKzI4LDEwIEBADQogICovDQogdm9pZCBwMm1fbWVtX3BhZ2luZ19kcm9wX3Bh
Z2Uoc3RydWN0IGRvbWFpbiAqZCwgZ2ZuX3QgZ2ZuLCBwMm1fdHlwZV90IHAybXQpDQogew0KKyAg
ICB1bnNpZ25lZCBsb25nIHBhZ2luZ19nZm4gPSBnZm5feChnZm4pOw0KICAgICB2bV9ldmVudF9y
ZXF1ZXN0X3QgcmVxID0gew0KICAgICAgICAgLnJlYXNvbiA9IFZNX0VWRU5UX1JFQVNPTl9NRU1f
UEFHSU5HLA0KLSAgICAgICAgLnUubWVtX3BhZ2luZy5nZm4gPSBnZm5feChnZm4pDQorICAgICAg
ICAudS5tZW1fcGFnaW5nLmdmbiA9IHBhZ2luZ19nZm4NCiAgICAgfTsNCiANCiAgICAgLyoNCkBA
IC04MSw5ICs4MiwxMCBAQCB2b2lkIHAybV9tZW1fcGFnaW5nX2Ryb3BfcGFnZShzdHJ1Y3QgZG9t
YWluICpkLCBnZm5fdCBnZm4sIHAybV90eXBlX3QgcDJtdCkNCiB2b2lkIHAybV9tZW1fcGFnaW5n
X3BvcHVsYXRlKHN0cnVjdCBkb21haW4gKmQsIGdmbl90IGdmbikNCiB7DQogICAgIHN0cnVjdCB2
Y3B1ICp2ID0gY3VycmVudDsNCisgICAgdW5zaWduZWQgbG9uZyBwYWdpbmdfZ2ZuID0gZ2ZuX3go
Z2ZuKTsNCiAgICAgdm1fZXZlbnRfcmVxdWVzdF90IHJlcSA9IHsNCiAgICAgICAgIC5yZWFzb24g
PSBWTV9FVkVOVF9SRUFTT05fTUVNX1BBR0lORywNCi0gICAgICAgIC51Lm1lbV9wYWdpbmcuZ2Zu
ID0gZ2ZuX3goZ2ZuKQ0KKyAgICAgICAgLnUubWVtX3BhZ2luZy5nZm4gPSBwYWdpbmdfZ2ZuDQog
ICAgIH07DQogICAgIHAybV90eXBlX3QgcDJtdDsNCiAgICAgcDJtX2FjY2Vzc190IGE7DQotLSAN
CjIuNDMuMA0K

