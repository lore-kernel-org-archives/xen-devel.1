Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28D8B606A31A
	for <xen-devel@archiver.kernel.org>; Fri, 25 Dec 2026 07:50:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=e+V1qeW5
Received: from list by lists.xenproject.org with outflank-mailman.1549427.1722889 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xh03y-00062q-OX; Fri, 25 Dec 2026 07:50:06 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1549427.1722889; Fri, 25 Dec 2026 07:50:06 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xh03y-00062f-Ig; Fri, 25 Dec 2026 07:50:06 +0000
Received: by outflank-mailman (input) for mailman id 1549427;
 Fri, 25 Dec 2026 07:50:05 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Mykola_Kvach@epam.com>) id 1xh03x-0005bk-2m
 for xen-devel@lists.xenproject.org; Fri, 25 Dec 2026 07:50:05 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xh03v-00GK4H-Ed
 for xen-devel@lists.xenproject.org; Fri, 25 Dec 2026 08:50:03 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b2e2014-2eae-0a2a0a5409dd-0a2a45048468-22
 for <xen-devel@lists.xenproject.org>; Fri, 25 Dec 2026 08:50:03 +0100
Received: from [52.101.66.119]
 (helo=DUZPR83CU001.outbound.protection.outlook.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b2e202a-b57f-0a2a45040019-34654277fc18-3
 for <xen-devel@lists.xenproject.org>; Fri, 25 Dec 2026 08:50:03 +0100
Received: from DU2PR03MB10163.eurprd03.prod.outlook.com (2603:10a6:10:49d::10)
 by VI0PR03MB157743.eurprd03.prod.outlook.com with HTTP via P2P;
 Fri, 25 Dec 2026 07:49:59 +0000
Received: from DU2PR03MB10163.eurprd03.prod.outlook.com
 ([fe80::a0a:1c5c:7a65:5d5f]) by DU2PR03MB10163.eurprd03.prod.outlook.com
 ([fe80::a0a:1c5c:7a65:5d5f%3]) with mapi id 15.21.0731.011; Fri, 25 Dec 2026
 07:49:59 +0000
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
 b=i/IRSx/i7lCJ4r9cMvrWcRYWD4ERB0M173AFG++wLtWchRznyRoCCtIelgBd6IUFJfpJh6v72rc64Q665rNe/mfnqv1XvHiYoVoQk8YM1xp5mOqV/msb/2Fd9eKiPh49Zaihon60q0HDez+FR9zIRfO4+fzGEsLd/P4p0ybCD/yBtl3JhUT/OblILtFxmiJXtyrp0XeYzJbF4u0gszEXRCG0DMayrtV1Blg2UdnN20ZV8b4ufSBz/GmSLjdG0X5U0y3Wr/PREuwKdtQVJlvkERhDrZODm2ZS8yqsmla67bAKdWpwnfSBO/X5Gu4mfj4XkS5AX8wU5LasxUSswnIRoQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JYtq6OEMm4jmow2BmKq26vhBBjV3WVw5jynZ/tGaP2Y=;
 b=Vjt660mUdy69fb9w0D/A19E7Jagp4L17BUqluGJJHG4+RuN4cq1cP5ASFSjfqCkl0W4vwARpFx09mndx2IsHFKP8R3pMl4jldTdz49EdWMqR4Dpo64wPqSpQH8zBrKjVltvYti7nOHzQ1Phw4Q2g3BopRKpBWDvi4WLLnBQCyhQL/7fxOaS5873ioqOPEH0+N2jkPlmAyJR5A+X7CMJL91BOQfW95m4uzQkdQ2YqRm4X/QVsNMhn7rZEhvRrxD3tEPTq5QO459TGBOBoSSkTuX+gtt6H50W8MlRHgnWa6vRWGym/OSiJ9d2AWntF0jbGmGz0717NdIoEs9ijeiaPaQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JYtq6OEMm4jmow2BmKq26vhBBjV3WVw5jynZ/tGaP2Y=;
 b=e+V1qeW5q1PCvs3gK7eIpayPg6H5yONoJH+3sXhx9o1V8giJkGiWP+kX1OmOyoT+aP6O/Qw0JGWHywFOF3eSfQfPGbeiSv5457/uziMh/+hv2WN/z9nEjh6PkmTPH1DuAxuA3vWkgaw4iUMHVOjTfDmV4xhiZc3K5AeNVySmjAaFUba6y6HMFHFOaH7dcsZSBC5UhNUXyrMrRSp6prLw+s2RYu0xJ+kTCZoexXB0EEAPb+q6PqzKQbNqUsrmuR1NyotsWkYmP1GRuzFCgjQqdPJVxWKgmulKefD/PvJ/RDoPGi8n0NQ192hAbimnu7VTXPXDuOiq9BJSFqRwX7gkBw==
From: Mykola Kvach <Mykola_Kvach@epam.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Andrew Cooper <andrew.cooper3@citrix.com>, Stefano Stabellini
	<sstabellini@kernel.org>, Julien Grall <julien@xen.org>, Bertrand Marquis
	<bertrand.marquis@arm.com>, "michal.orzel | Guest" <michal.orzel@amd.com>,
	Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Subject: [PATCH v2] xen/arm: smccc: Zero unused arguments in arm_smccc_smc()
Thread-Topic: [PATCH v2] xen/arm: smccc: Zero unused arguments in
 arm_smccc_smc()
Thread-Index: AQHdlESKmQs1XUH7+0SfQMk6KhlpOQ==
Date: Fri, 25 Dec 2026 07:49:59 +0000
Message-ID: <20261225074916.525511-1-mykola_kvach@epam.com>
Accept-Language: en-US, uk-UA
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-traffictypediagnostic: DU2PR03MB10163:EE_|VI0PR03MB157743:EE_
x-ms-publictraffictype: Email
client-request-id: cb65d52c-347e-4154-a410-015c544fd4cb
request-id: e2eaf584-3db1-4b72-a62a-08df625bacff
x-ms-office365-filtering-correlation-id: e2eaf584-3db1-4b72-a62a-08df625bacff
x-ld-processed: b41b72d0-4e9f-4c26-8a69-f949f367c91d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|261223233116899003|366016|376014|1800799024|261009223027099003|10067099003|261021123027099003|261021135927099003|261021121427099003|261026121527099003|261026140227099003|261028144727099003|11063799006|261102123227099003|261022105027099003|56012099006|38070700021|18002099003;
x-microsoft-antispam-message-info:
 M3A4JsomwIW6JLrAxwiX44PSMwpGlzY88HIEKDMSHhUIx9MvGJRQoANr1sbbwWLRUaKA2+ZHBO6yFqb02EuezqupIiR0qT+1rykUc4PwgF86xKgSHNld2x9RS8dguXZCOidljvayQl0wxI5HMcwcYzjL+piEPgB/Bl/tNBkMi3JplykaKXAy3qwFGZ8b/70FVleSAHnif8Rqb7exqYhdqW1DHye1uZpz33aNb2NRZw9ioKlwX0Gn39jDkyMeA0mvZNm+y1HUhksMkFI/v8nGMGV08qrrNZDHZPYUKyy1Or3M8x5aGHRNtkXglYJFjNTFJXG+a8jIY0s/N9Hq+xTf8Fx+pmbfvNc3nh3VbZSL8P0zTsjDG4RP534fHFMLCEQyyao0bP9d/o9PFeTqVXE9jlWEhhQ6logJPH6Ie6heNGG8cOgZqMo06a8OX74OZvrktc9fvXXPe7xZWlpgY1Zso/cgIhIsMkEtddjWp8WO6Cd9P69nrn+pslZFg2jSiRkkcHRe68RKZ4cs9Fp5xDXJIvlmSRJrxbHewL6izjiCSDgBY6n5R5I1Wzmk4xGMIKdehV7/ydEkcL+C8M93hLk3id8K8S918VutTefT/vq9+euEy/A3bQ6EJkn1AxBVpKX3rNu9COvscIYFRGBiaV7quKE++YF1JaLMd9W2E1P3DwM=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(261223233116899003)(366016)(376014)(1800799024)(261009223027099003)(10067099003)(261021123027099003)(261021135927099003)(261021121427099003)(261026121527099003)(261026140227099003)(261028144727099003)(11063799006)(261102123227099003)(261022105027099003)(56012099006)(38070700021)(18002099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?ZmRoYlJJRldnM3c5NEVRaTZDK1k3YjQ3TVdyWmpIRGxOamZmdUhGYW5HTlhH?=
 =?utf-8?B?MVVaU2hIZXFmYVRBdUNZMGUrcGdPaXhzS0pFOTlLZUE5eGgxZFM1UkJmMTJu?=
 =?utf-8?B?KzNWVCtSekxwNXpzRWhrbzlMNkZ5eWl4SVc5bWdXYUxkVlJpZTVsU0k5T2lC?=
 =?utf-8?B?cnE1dEFQc2JjcnQ0eXBuS0Y0OGVyanlOeEpBU0QycDQzaVJqaUhMMHl3SEVj?=
 =?utf-8?B?dEpiVXV0NW81L0hsSVh0R3dVeDRCeDl6SkFNeHREbDB1SW1IczlhOTIrYUQ5?=
 =?utf-8?B?c1M4R3hWaHBpaStNSFppdEJJUUJjRnMrNzg2V0wzbWxKTU41dmwyR2FoZEtI?=
 =?utf-8?B?YkFmdlVJelZ4UldIcDY2NE1YQVFtMVQzRUo4Rm5VaERDN1k3M2tlNjlkczls?=
 =?utf-8?B?QXJ3elloQXRIeUVnUHFIendOVXVQMHRJOWZjRUgvQ1dBM0pmSTg4ajZxakky?=
 =?utf-8?B?bmxGZ21SWXljQmNROVFtdFJqK1FmOFFLZ0ZUOU11b3dWY25FNHRDYW00RnpV?=
 =?utf-8?B?VEV4b0FyaEhFNzBaZ0Q4d3FpQkh2VmhVSmlxeGVPWmQrNlgydDU2UnFvbHRS?=
 =?utf-8?B?ZDBxOW8xOTl3K2FPaCtwWDhxcmhaNDEzMk95d0ZqYnhPSVA5WHdkanA5WWkr?=
 =?utf-8?B?NFQwbkljSGF4ZWQxS2lGYnpPV1k2U211SEZIVU91cDdaNUUxd3JrZEh0dUll?=
 =?utf-8?B?eVA2bVFoUkl4WEM5OS9IN1lWREpQMXJOT2xuU2tnTm1BbU10Y0pyOXBWUmY3?=
 =?utf-8?B?L1h4SHk0TjdvYnN6QW84eERPWXZ3ZlV6R2lxcDBXWHhqUW9BeTVNYldtMmJR?=
 =?utf-8?B?V1BSRU5LRXAwZGt4M0FCRVJOcGh4NGpqRTNLTDFCRENIUnp4NDdVa2hKTmRj?=
 =?utf-8?B?dTB2N0ZITnFBRHdrVmI1V3lnaEF6dkNlM0pJMEZNVHZTRjYzVVdqT2s2WC9w?=
 =?utf-8?B?dWFMWTlzczVUM3NyVDhZM3dGMWxoV3F1UXpBRU16L2ZpSlhMbUlENEw0c3hl?=
 =?utf-8?B?eWplbGNqUVNLUVQzSFduMkRLcTNCYm1lclNkZnExcFg5NzFNTjJRckJIUG5J?=
 =?utf-8?B?d2lmRjJhZ0d1WmJpdm5kdkNienZmV05ycERpblhYUE11SVlzVFNkY1NBcEhF?=
 =?utf-8?B?R0V2TTA4K1k1TWNQM2U0TXA3TEloUEYvT0cxMlNIN3ErMEVMZGxBKzF1WWtL?=
 =?utf-8?B?SUZIc3FBM3VDZUdhUWo4RUxLOFpFUU1SNmRucjRMNisrZGVlbDVzelVydWpn?=
 =?utf-8?B?YlNJbExKUEpvM2UxeXFadlhNemhjS3VXWFlRSTNBdGpGUld1UEJTRU5JbHZk?=
 =?utf-8?B?Z2w0MklFZFJENTk5YVJKZVA2bTRZQTlOVjVnaHJIUFVxbGVqRUxKeVQ0Qk9W?=
 =?utf-8?B?Z2hERHl6YTRyNm42Z3FlMEFydmhRUDNpVkxyTldXRXVLU3BWS3pIWEZnQnV4?=
 =?utf-8?B?R0QxbG4rNXdPMmtFemxTcTdkRGljWlBER2kyWXlLV0pKbGVzS1ZCWGZKa3lP?=
 =?utf-8?B?MmE4MXBaZk5WQmRCM25sMTJVTDZ2OVhRSVk2WnVITGYxSXBMNnVsQVdRanVO?=
 =?utf-8?B?V1M4TlRFQmVJQ01ZMTBRSE5qcGNnUmR6akQrRzRySkxoL1pJdGc2MG9ubWFS?=
 =?utf-8?B?dldNMU5yNk1Xd3lSMnQ5bjJlM083ODRFaFNmZmJmUmZpaTFhTDVMVlBZWnI3?=
 =?utf-8?B?Tlo3dEEyQUM2M0ZIeHhiM3ZMMEhQQi9pM1BTaFlzQWhPTVlMTVJnUXR4UHNp?=
 =?utf-8?B?U0RrR094TmNackFSS0dPMjRpSjJMRFpaRCszWk45VG1ZeTZKYUVZNmFteFNJ?=
 =?utf-8?B?RG5YdlFTVlM0N2x5YUxlYzFHNTQwRDU0Q1REZ0EzWXluOExKWEJ5Mk5PTUVi?=
 =?utf-8?B?Mnl6a3pTUysvSno1UFE2aml3Nm8rK3YyT0twZ2xnODFLbHFhVnliYnhiUFph?=
 =?utf-8?B?YTRZMFBLbjA0OHE4ZDBQVkJZVmMxMlR6eUVXQkEyME5IZzF6MGFtN1BVZ3Rq?=
 =?utf-8?B?V1ZWcUpvUE5ENDN0bWg1RCtRMzJSb0FEaENJRDFaclFFT2RHaDZhNEZpeENy?=
 =?utf-8?B?VTFSc2gwQS9kY2c1KzNWcnViakF3dnB6bXZTdXZGVzQrVWFUcUhaeDFaVlc1?=
 =?utf-8?B?dTAzSTdzMVZwa0dXbExPZU5QUVl3dUw5Y2lXbUtzSnZoMlNRTUNMNTVtZFVX?=
 =?utf-8?B?a1NseFJvZ3JEdVIzN1dSK1ArdTdvbVNsSzdDNzRGSnNQN1V4blJqWlFISmJS?=
 =?utf-8?B?d09nQnFyT2F4dHF2Z0xUV0RndFA5VStzS3RzSHVtME5ScE5MVlIxTnE4SFBH?=
 =?utf-8?B?L3JYVEFlZEN6eTV2TmdmdHU5dkpsRHpmanRNL3dkajNIV2xlTjZ2dz09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DU2PR03MB10163.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e2eaf584-3db1-4b72-a62a-08df625bacff
X-MS-Exchange-CrossTenant-originalarrivaltime: 25 Dec 2026 07:49:59.3731
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: P4op2k7NQq2G1mr5BY1c+8peVx9A7EGSfm0K9RhQguQ6G38JR3PaxOElgowaQ4oVEW8ph3kEEmt6qIoC+1rs/A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR03MB157743
X-purgate-ID: tlsNG-ebf023/1798185003-C1CD7B50-7580FABD/0/0
X-purgate-type: clean
X-purgate-size: 6800
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

V2l0aCB2aXJ0dWFsaXphdGlvbiBlbmFibGVkLCBPUC1URUUgZXhwZWN0cyBYZW4ncyBjbGllbnQg
SUQgKDApDQppbiBhNy4gVGhlIFVJRCBhbmQgdGhyZWFkIGNvdW50IGNhbGxzIGluIG9wdGVlX3By
b2JlKCkgcGFzcyBvbmx5DQp0aGUgZnVuY3Rpb24gSUQuIElmIGE3IGlzIG5vbi16ZXJvLCB0aGUg
cHJvYmUgZmFpbHMgYW5kIFhlbiBwYW5pY3MNCndpdGggdGVlPW9wdGVlLg0KDQpBcm0zMiBsZWF2
ZXMgbWlzc2luZyBhcmd1bWVudHMgdW5zZXQuIE9uIEFybTY0LCB0aGUgcHJvYmUgcnVucw0KYmVm
b3JlIGFsdGVybmF0aXZlcyBhcmUgYXBwbGllZC4gSXQgdXNlZCB0aGUgU01DQ0MgMS4wIGhlbHBl
ciwNCndoaWNoIGZpbGxlZCBpbiB6ZXJvcyB1bnRpbCBjb21taXQgMWI1ZmY4OWNjMzNkIHJlbW92
ZWQgaXQuDQoNClplcm8gbWlzc2luZyBhcmd1bWVudHMgaW4gYXJtX3NtY2NjX3NtYygpLiBVc2Ug
MFVMIHRvIGNsZWFyIHRoZQ0KZnVsbCByZWdpc3RlciBvbiBBcm02NC4NCg0KRml4ZXM6IDFiNWZm
ODljYzMzZCAoInhlbi9hcm06IFJld3JpdGUgYXJtX3NtY2NjX3NtYygpIGZvciBhcm02NCIpDQpT
dWdnZXN0ZWQtYnk6IEFuZHJldyBDb29wZXIgPGFuZHJldy5jb29wZXIzQGNpdHJpeC5jb20+DQpT
aWduZWQtb2ZmLWJ5OiBNeWtvbGEgS3ZhY2ggPG15a29sYV9rdmFjaEBlcGFtLmNvbT4NCi0tLQ0K
Q2hhbmdlcyBpbiB2MjoNCi0gWmVybyBtaXNzaW5nIGFyZ3VtZW50cyBpbiBhcm1fc21jY2Nfc21j
KCkgYXMgQW5kcmV3IHN1Z2dlc3RlZC4NCg0KdjE6IGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL3hl
bi1kZXZlbC8yMDI2MTIyMzIyMjQxMi4xMDU1Njc1LTEtbXlrb2xhX2t2YWNoQGVwYW0uY29tLw0K
DQpPbiBBcm0gRlZQIHdpdGggdGVlPW9wdGVlLCBYZW4gZmFpbGVkIHRoZSBVSUQgY2hlY2sgYmVm
b3JlIHRoZSBmaXguDQpXaXRoIHYyLCBMaW51eCBEb20wIG9wZW5lZCBhbmQgY2xvc2VkIGEgc2Vz
c2lvbiB3aXRoIGRldmljZS5wdGEuDQotLS0NCiB4ZW4vYXJjaC9hcm0vaW5jbHVkZS9hc20vc21j
Y2MuaCB8IDQ3ICsrKysrKysrKysrKysrKysrKysrKystLS0tLS0tLS0tDQogMSBmaWxlIGNoYW5n
ZWQsIDMzIGluc2VydGlvbnMoKyksIDE0IGRlbGV0aW9ucygtKQ0KDQpkaWZmIC0tZ2l0IGEveGVu
L2FyY2gvYXJtL2luY2x1ZGUvYXNtL3NtY2NjLmggYi94ZW4vYXJjaC9hcm0vaW5jbHVkZS9hc20v
c21jY2MuaA0KaW5kZXggOTFjOWJjMTE4Ni4uZjczOWM0MzY4YSAxMDA2NDQNCi0tLSBhL3hlbi9h
cmNoL2FybS9pbmNsdWRlL2FzbS9zbWNjYy5oDQorKysgYi94ZW4vYXJjaC9hcm0vaW5jbHVkZS9h
c20vc21jY2MuaA0KQEAgLTk1LDE1ICs5NSw2IEBAIHN0cnVjdCBhcm1fc21jY2NfcmVzIHsNCiAg
ICAgdW5zaWduZWQgbG9uZyBhMzsNCiB9Ow0KIA0KLSNkZWZpbmUgX19jb25zdHJhaW50X3JlYWRf
MSAiciIgKGFyZzApDQotI2RlZmluZSBfX2NvbnN0cmFpbnRfcmVhZF8yIF9fY29uc3RyYWludF9y
ZWFkXzEsICJyIiAoYXJnMSkNCi0jZGVmaW5lIF9fY29uc3RyYWludF9yZWFkXzMgX19jb25zdHJh
aW50X3JlYWRfMiwgInIiIChhcmcyKQ0KLSNkZWZpbmUgX19jb25zdHJhaW50X3JlYWRfNCBfX2Nv
bnN0cmFpbnRfcmVhZF8zLCAiciIgKGFyZzMpDQotI2RlZmluZSBfX2NvbnN0cmFpbnRfcmVhZF81
IF9fY29uc3RyYWludF9yZWFkXzQsICJyIiAoYXJnNCkNCi0jZGVmaW5lIF9fY29uc3RyYWludF9y
ZWFkXzYgX19jb25zdHJhaW50X3JlYWRfNSwgInIiIChhcmc1KQ0KLSNkZWZpbmUgX19jb25zdHJh
aW50X3JlYWRfNyBfX2NvbnN0cmFpbnRfcmVhZF82LCAiciIgKGFyZzYpDQotI2RlZmluZSBfX2Nv
bnN0cmFpbnRfcmVhZF84IF9fY29uc3RyYWludF9yZWFkXzcsICJyIiAoYXJnNykNCi0NCiAvKg0K
ICAqIE1hY3JvIGFyZ3VtZW50cyBNVVNUIGJlIGV2YWx1YXRlZCBiZWZvcmUgYmVpbmcgYXNzaWdu
ZWQgdG8gYSByZWdpc3Rlcg0KICAqIHZhcmlhYmxlLg0KQEAgLTE1MCw3ICsxNDEsMzUgQEAgc3Ry
dWN0IGFybV9zbWNjY19yZXMgew0KICAgICBfX2RlY2xhcmVfYXJnXzcoYTAsIGExLCBhMiwgYTMs
IGE0LCBhNSwgYTYpOyAgICAgICAgXA0KICAgICByZWdpc3RlciBhdXRvICAgICAgICAgICBhcmc3
IEFTTV9SRUcoNykgPSBfX2E3DQogDQotI2RlZmluZSBfX19kZWNsYXJlX2FyZ3MoY291bnQsIC4u
LikgX19kZWNsYXJlX2FyZ18gIyMgY291bnQoX19WQV9BUkdTX18pDQorLyoNCisgKiBUaGUgbnVt
YmVyIGlzIHRoZSBjb3VudCBvZiByZWFsIGFyZ3VtZW50cyBwcm92aWRlZC4gIFplcm8gYWxsIHJl
bWFpbmluZw0KKyAqIGFyZ3VtZW50cy4NCisgKi8NCisjZGVmaW5lIF9fZGVjbGFyZV96ZXJvXzgo
KQ0KKyNkZWZpbmUgX19kZWNsYXJlX3plcm9fNygpICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgXA0KKyAgICByZWdpc3RlciBhdXRvICAgICAgICAgICBhcmc3IEFTTV9SRUcoNykgPSAwVUw7
DQorI2RlZmluZSBfX2RlY2xhcmVfemVyb182KCkgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICBcDQorICAgIHJlZ2lzdGVyIGF1dG8gICAgICAgICAgIGFyZzYgQVNNX1JFRyg2KSA9IDBVTDsg
ICAgICBcDQorICAgIF9fZGVjbGFyZV96ZXJvXzcoKQ0KKyNkZWZpbmUgX19kZWNsYXJlX3plcm9f
NSgpICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgXA0KKyAgICByZWdpc3RlciBhdXRvICAg
ICAgICAgICBhcmc1IEFTTV9SRUcoNSkgPSAwVUw7ICAgICAgXA0KKyAgICBfX2RlY2xhcmVfemVy
b182KCkNCisjZGVmaW5lIF9fZGVjbGFyZV96ZXJvXzQoKSAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgIFwNCisgICAgcmVnaXN0ZXIgYXV0byAgICAgICAgICAgYXJnNCBBU01fUkVHKDQpID0g
MFVMOyAgICAgIFwNCisgICAgX19kZWNsYXJlX3plcm9fNSgpDQorI2RlZmluZSBfX2RlY2xhcmVf
emVyb18zKCkgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBcDQorICAgIHJlZ2lzdGVyIGF1
dG8gICAgICAgICAgIGFyZzMgQVNNX1JFRygzKSA9IDBVTDsgICAgICBcDQorICAgIF9fZGVjbGFy
ZV96ZXJvXzQoKQ0KKyNkZWZpbmUgX19kZWNsYXJlX3plcm9fMigpICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgXA0KKyAgICByZWdpc3RlciBhdXRvICAgICAgICAgICBhcmcyIEFTTV9SRUco
MikgPSAwVUw7ICAgICAgXA0KKyAgICBfX2RlY2xhcmVfemVyb18zKCkNCisjZGVmaW5lIF9fZGVj
bGFyZV96ZXJvXzEoKSAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIFwNCisgICAgcmVnaXN0
ZXIgYXV0byAgICAgICAgICAgYXJnMSBBU01fUkVHKDEpID0gMFVMOyAgICAgIFwNCisgICAgX19k
ZWNsYXJlX3plcm9fMigpDQorDQorI2RlZmluZSBfX19kZWNsYXJlX2FyZ3MoY291bnQsIC4uLikg
ICAgICAgICAgICAgICAgICAgICBcDQorICAgIF9fZGVjbGFyZV9hcmdfICMjIGNvdW50KF9fVkFf
QVJHU19fKTsgICAgICAgICAgICAgICBcDQorICAgIF9fZGVjbGFyZV96ZXJvXyAjIyBjb3VudCgp
DQogI2RlZmluZSBfX2RlY2xhcmVfYXJncyhjb3VudCwgLi4uKSAgX19fZGVjbGFyZV9hcmdzKGNv
dW50LCBfX1ZBX0FSR1NfXykNCiANCiAjaWZkZWYgQ09ORklHX0FSTV8zMg0KQEAgLTE4Miw4ICsy
MDEsOCBAQCBzdHJ1Y3QgYXJtX3NtY2NjX3JlcyB7DQogICAgICAgICBhc20gdm9sYXRpbGUgKCAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIFwNCiAgICAgICAgICAgICAi
c21jICMwIiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgXA0KICAg
ICAgICAgICAgIDogIj1yIiAocjApLCAiPXIiIChyMSksICI9ciIgKHIyKSwgIj1yIiAocjMpICAg
ICAgICBcDQotICAgICAgICAgICAgOiBQQVNURShfX2NvbnN0cmFpbnRfcmVhZF8sICAgICAgICAg
ICAgICAgICAgICAgICAgIFwNCi0gICAgICAgICAgICAgICAgICAgIGNvdW50X2FyZ3MoX19WQV9B
UkdTX18pKSAgICAgICAgICAgICAgICAgICAgXA0KKyAgICAgICAgICAgIDogInIiIChhcmcwKSwg
InIiIChhcmcxKSwgInIiIChhcmcyKSwgInIiIChhcmczKSwgICBcDQorICAgICAgICAgICAgICAi
ciIgKGFyZzQpLCAiciIgKGFyZzUpLCAiciIgKGFyZzYpLCAiciIgKGFyZzcpICAgIFwNCiAgICAg
ICAgICAgICA6ICJtZW1vcnkiICk7ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgXA0KICAgICAgICAgKHN0cnVjdCBhcm1fc21jY2NfcmVzKXsgcjAsIHIxLCByMiwgcjMgfTsg
ICAgICAgICAgICAgICBcDQogICAgIH0pDQpAQCAtMjQ1LDggKzI2NCw4IEBAIHN0YXRpYyBpbmxp
bmUgdm9pZCBhcm1fc21jY2NfZ3Vlc3Rfc21jKHN0cnVjdCBjcHVfdXNlcl9yZWdzICpyZWdzKQ0K
ICAgICAgICAgICAgICAgIj1yIiAoYzgpLCAgIj1yIiAoYzkpLCAgIj1yIiAoYzEwKSwgIj1yIiAo
YzExKSwgICBcDQogICAgICAgICAgICAgICAiPXIiIChjMTIpLCAiPXIiIChjMTMpLCAiPXIiIChj
MTQpLCAiPXIiIChjMTUpLCAgIFwNCiAgICAgICAgICAgICAgICI9ciIgKGMxNiksICI9ciIgKGMx
NykgICAgICAgICAgICAgICAgICAgICAgICAgICAgXA0KLSAgICAgICAgICAgIDogUEFTVEUoX19j
b25zdHJhaW50X3JlYWRfLCAgICAgICAgICAgICAgICAgICAgICAgICBcDQotICAgICAgICAgICAg
ICAgICAgICBjb3VudF9hcmdzKF9fVkFfQVJHU19fKSkgICAgICAgICAgICAgICAgICAgIFwNCisg
ICAgICAgICAgICA6ICJyIiAoYXJnMCksICJyIiAoYXJnMSksICJyIiAoYXJnMiksICJyIiAoYXJn
MyksICAgXA0KKyAgICAgICAgICAgICAgInIiIChhcmc0KSwgInIiIChhcmc1KSwgInIiIChhcmc2
KSwgInIiIChhcmc3KSAgICBcDQogICAgICAgICAgICAgOiAibWVtb3J5IiApOyAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgIFwNCiAgICAgICAgIChzdHJ1Y3QgYXJtX3NtY2Nj
X3Jlcyl7IHIwLCByMSwgcjIsIHIzIH07ICAgICAgICAgICAgICAgXA0KICAgICB9KQ0KLS0gDQoy
LjUzLjANCg==

