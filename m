Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EED2D606A31A
	for <xen-devel@archiver.kernel.org>; Wed, 23 Dec 2026 18:11:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=EBHFCLTx
Received: from list by lists.xenproject.org with outflank-mailman.1546923.1721995 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgQnR-00035c-IY; Wed, 23 Dec 2026 18:10:41 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1546923.1721995; Wed, 23 Dec 2026 18:10:41 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgQnR-00035V-FT; Wed, 23 Dec 2026 18:10:41 +0000
Received: by outflank-mailman (input) for mailman id 1546923;
 Wed, 23 Dec 2026 18:10:40 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Mykola_Kvach@epam.com>) id 1xgQnP-00035P-QC
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 18:10:40 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgQnP-00BmwU-3B
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 19:10:39 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b2c0e8f-2eae-0a2a0a5409dd-0a2a450cc304-16
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 19:10:39 +0100
Received: from [40.107.130.72]
 (helo=MRWPR03CU001.outbound.protection.outlook.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b2c0e9e-f479-0a2a450c0019-286b8248bbe8-3
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 19:10:38 +0100
Received: from DU2PR03MB10163.eurprd03.prod.outlook.com (2603:10a6:10:49d::10)
 by MI3PR03MB11673.eurprd03.prod.outlook.com with HTTP via P2P;
 Wed, 23 Dec 2026 18:10:36 +0000
Received: from DU2PR03MB10163.eurprd03.prod.outlook.com
 ([fe80::a0a:1c5c:7a65:5d5f]) by DU2PR03MB10163.eurprd03.prod.outlook.com
 ([fe80::a0a:1c5c:7a65:5d5f%3]) with mapi id 15.21.0731.011; Wed, 23 Dec 2026
 18:10:36 +0000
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
 b=Crh3k4F1Q2qLuttuXc8eJCX2VzHlmySfKBal2qg0LgExIDqHh0FO7F4gagMgENBryyeLRQmdw/Ff3TDx0o84viKMfklakOcB0snw+JWKltx6VrhKCLzuIp/EmbrZUZY5eBmW1O9XCzsVxHPmdcN80PsM6MhuNtGLQvD4nMwqn4Wma/kD1MoC98fl8eH15sCHQUvp9UcBaW49DFFES4yDU2UHhmTjtFppebwEZUYf9RssRLzmmtg8EvOWIgPb0l610o1V6ceSEnGVYGL+pJsgloXFbqRZKO4zDdDHWRbLiWuz0y2VZRv5tLXgZrvZfat0JwgSp+GCkBrd8CS1jiwkGg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cJep/IpqVY2ph8HJFrTmHItpy89Ailf89ImxnvVfunQ=;
 b=Oznv2yR6qLer0u/JwgrUBUeWKujvUlH706rLgOGf7tFtuvec614F6BwPidV4eryBL2jDwAeGqcoxSshtEbDuEXzsvdI4PyUBwWMhI+0eIm/G6PHgjRfsfEQgm9DyZRYi/CQ93bmIBD3haKiOKURFAWAqkao+ifwVt6ErsdldcwrMbqIkVNqlsdV6yHhuOZN3kkErE6CogR73pPV7DdgVGFF6kBe9NzygBGAkhR4YQNfXxm+vuFWBgI5UugG7ZlM80pOnyKmLzQidJ/DGrjSoyOJx6xzrSaBdWROidcK6grzvsVJSJMD4QR8UZ6u1dGlJ9PtY/Ehn/gg5SKWHSrx3wQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cJep/IpqVY2ph8HJFrTmHItpy89Ailf89ImxnvVfunQ=;
 b=EBHFCLTxN5CQ6J8X09U4UKHvJKGuZu47hpCPDpydLzwzDJeH7eWx/SrWDLKNFtkFAajgbFdkLcUSUM1fZ2GXmmPMAubKaUVHYU/bEQxXg51BPOSouI+NbiBoohLsvL/kvn5IJDsB56Ba9N7ogW2lQ+SNlH0kAJjlaYZUTHPBtZs/MESp6Pfk/TOyK09WRqqtfP0hoDgVgJI8WRYH+kvt86RORf9dCG7z/eNEtHHhun/teTHBKP6Y8FPIVrjfyZPADH0wx58kHniFwyVtK4ySaxz3ZKPKyZOuVOc0yEIvhIocRjO6085YHarbE4ugZvUnfyeQRl7aL3W9yJv8nzWMEA==
From: Mykola Kvach <Mykola_Kvach@epam.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Mykyta Poturai <Mykyta_Poturai@epam.com>, Andrew Cooper
	<andrew.cooper3@citrix.com>, Anthony PERARD <anthony.perard@vates.tech>,
	"michal.orzel | Guest" <michal.orzel@amd.com>, Jan Beulich
	<jan@xenproject.org>, Julien Grall <julien@xen.org>,
	=?utf-8?B?Um9nZXIgUGF1IE1vbm7DqQ==?= <roger.pau@amd.com>, Stefano Stabellini
	<sstabellini@kernel.org>, Bertrand Marquis <bertrand.marquis@arm.com>,
	Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Subject: [PATCH] xen/arm64: Require PSCI 0.2 or later for CPU hotplug
Thread-Topic: [PATCH] xen/arm64: Require PSCI 0.2 or later for CPU hotplug
Thread-Index: AQHdkwjoSxldH7sBhUydIq82K0W6Pg==
Date: Wed, 23 Dec 2026 18:10:36 +0000
Message-ID: <20261223180948.699480-1-mykola_kvach@epam.com>
Accept-Language: en-US, uk-UA
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-traffictypediagnostic: DU2PR03MB10163:EE_|MI3PR03MB11673:EE_
x-ms-publictraffictype: Email
client-request-id: 767a7d8a-349e-46c2-83d1-97c6fac4a2d8
request-id: 832ba7b1-e025-416c-fae7-08df61200b2a
x-ms-office365-filtering-correlation-id: 832ba7b1-e025-416c-fae7-08df61200b2a
x-ld-processed: b41b72d0-4e9f-4c26-8a69-f949f367c91d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|376014|366016|1800799024|261021121427099003|10067099003|261009223027099003|261028144727099003|261022105027099003|261026140227099003|261022075727099003|261102123227099003|261026121527099003|11063799006|56012099006|6133799003|38070700021|18002099003;
x-microsoft-antispam-message-info:
 15BCxMgNrF7UtetErARxN8eogcK4bwSkpyQn0DXbwD9g7azSbPPeGgyd9pZ5bnw4+UnL6+L/TOnHI223nkprpzwWaT0/wvKIXHjUS90M1cay6i44IGzxF1y4bY5TNv0B//7rla6DlUq1kn0e3wM3hB6p0DKdGuUtmnA3s3KNR5yJ0pderpl9q1v8hxBsEGnnMNtRvULADHclEnqylqsv8eez9Qzlk2OLg0dzSBuziUQTfk9qIdlm8xlTE9CwmSoeCS5eCY5Kr1Nmk5ftLhsEEWREeen9Ji8n12QW8MC0HCUXCoFUz+Fz2sAxpAYPqeiv9Vj5OgfvZVUyFbJHEMh5UqbvUSkxmwbxkfaNz1aapIwHae77+ZmKb9vp8MJ3aBsilAsEKE2wqli8kmru3ODbupYiTxZ+WfaxHBZ0CTjC7zODdBAm4iK5VSGYqSyHgo6tWcf/nf2W+249wEm+7CjgrxknXUpufS1TnMwHUMzzpTLXb/hVotFQtg26sKhq6imhnhefa80/bd+GrPjyzE5BMBPsZVSoKzVORaDAbZ6Cy3sWbOlpl9Nkvkgfhyf5CE9OA2pe/kYDzxSWlzppPQacQDQXbFVziPYwJfN+TOccRlS9N9O3mtz908MxYqAhk+q0Rh39MDLwVJcjY4J/Kax3owbjHvBlBrE7bfuEeMbI+EHBDkF+A8+7Y2tZbFzCpfrV8KNLdGhb52YPRz99jQtijKegvLH45JkHPSSh+gHhWnI=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(366016)(1800799024)(261021121427099003)(10067099003)(261009223027099003)(261028144727099003)(261022105027099003)(261026140227099003)(261022075727099003)(261102123227099003)(261026121527099003)(11063799006)(56012099006)(6133799003)(38070700021)(18002099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?dTRKM0JBMGtCTGNJQjdYZlViWEpzYURRN1h6RXYyNmp3Z3YxVFdEdGEySGor?=
 =?utf-8?B?cjFQWG1xcWVnREMwL1pXUkxhakFSSzRPTC94cm15R2FWUFhMRmlmbTJBQWNr?=
 =?utf-8?B?dG9LUFhxOGVVbGdoeFJ6K2s4eW1WNGZjM1k0Umd6MHA5RHNaL0JjN2NEQ0I4?=
 =?utf-8?B?TW5sL3NKamRBYllRTDJvOEg0UTY3S0ZRcFlEWTZjbGFVSDY2dmx0THhJbGRV?=
 =?utf-8?B?WG5Ub0VwUWVHWFk3MkxJSlZDK3k2NmpVUWhwbDEyRjFCZEd2L3VTNkFtTzQ3?=
 =?utf-8?B?QzVzU1FDMHNaS1IrWTd1dm4xWTVJMCtoR2sxTGtRTUgvMDhTeWl0UHJkTFEw?=
 =?utf-8?B?VnJvTjc3dnAxbTBHak9EUWZhV242OVdlQUhjT0Y1SHZZYU5PS0Y4Wjd2WDBr?=
 =?utf-8?B?VTBrYlVHWTlKOXFaSEJtYklQbTI3MkVESzU0WGVTaVJxSXNmWWozajdOa1E5?=
 =?utf-8?B?RmxPeFVPY0M3L1NZUFdLWmwyV3dwVlJxVTUxWi9VaFdTOC93bjdNcEc5cmNI?=
 =?utf-8?B?UGJlTkQwSEdzTmJPY1BoSGVOL05ZNDZYN1Mxell2N1J2L0VzeGpEeDJWdEhY?=
 =?utf-8?B?eUI1eXlJSlIyVXVxdWRQRkxrTGdCQjlnWFlKRXQxdFI0cTJPM3YxcFFkNXQw?=
 =?utf-8?B?STQwZlIwTGtiNkRWeE5sMUN5dUp3SjlrZzk1Q0o0dlNaRDlTMDg0b25GcDUx?=
 =?utf-8?B?WkNsVTRWOUpORXlvaEczRW15RmFibEQ1ek1ySmw4NXdCL1BYb0w2bUs0NlRV?=
 =?utf-8?B?UHdvZms5c2NtT3drb2JpMUE1aHZtL3pVTytZbWw4Z2EvWElnNVk0Z1RHdkJj?=
 =?utf-8?B?cUw0dFlPYmU4T2dmYnJyQUtpb2VlZkdJZDRxUFdLSjdESENQV0lycnkwcUxJ?=
 =?utf-8?B?ZzRsL2lwTXJuc3AyZzRlQjZmOGw5NFhmV3h2b1RpejlXdlZ0M3RHSUt1SWFI?=
 =?utf-8?B?ZCtkZjlNRjJPMEdYbjhFblpaRHkrOWg3dmNnbENRVG8zc2NkdDlRamhvVEJD?=
 =?utf-8?B?cllOcDBLNlVzQlZiRmxaekd6Zm5qaytROUVWVEJFY29FUVlUelpsUHBmV29S?=
 =?utf-8?B?OW9qN0hUQ0lVampOVkhVOXhQOGo0M2NscTV5N2JJWVRaN3g1d3BCbk9iRWFW?=
 =?utf-8?B?WEszQUlpMEl2UXlwZ0VvS2kvZ0tUOUR0cElnRFZNaG1QWFJCTGtld0pmSDF5?=
 =?utf-8?B?TEpEdHNpQkJ0bXNSbWJSdTl0Q0w0d2ZNUGZhWFNKNG9EL3RGRHNQRWJLKzhH?=
 =?utf-8?B?OTNzaTh1Yis4REhwRlpVQmhjOWVqOE82WExCOWYwU2JhRjVvQzhIemhMamZi?=
 =?utf-8?B?VEhIY1ZnanRyVW1Bb2dhaGdBTjhESVBiS2tlUTlSbnU4eDJTSmxYMHhaUWRQ?=
 =?utf-8?B?N1NKbFloTXVOZVpJOXJCeVIyN0N5R0ZkSVpBTW5XUUtCaGRsZ0VYemVEeVVu?=
 =?utf-8?B?SE4ycmRQaEZKcVczdDVvSStLY0VkdnRUVG9aVGpHVFZoMU1UUG1MTHhCOEJy?=
 =?utf-8?B?UmtHMERtNXJRam1TbHJXd01kWEFFQm43WDVpK0RrcTJmQzRjc3VXUFZpSnVi?=
 =?utf-8?B?M2ZwaUFCY2JyYktzdmRVTjVtL3l1ckRaSDBSZ3plSUx5c3JLT0h3eWd2ZmZ4?=
 =?utf-8?B?ems2MGRQWjJnc2xNMFFXdE4xZHRlRzNkNFIzWTB2TDZzTXRoQXRmY293RTZI?=
 =?utf-8?B?dEhOeXBCVmNZMmhibWd0S0lUaE42a1UrWnJIRHlPR3hpeisrNmZpS2NlSHov?=
 =?utf-8?B?ZzBrM096NnU2emhUcXd0eVdYd3NIekFlem15OUc2N2JaQkdwV3QzcVRMaTVt?=
 =?utf-8?B?ZnpzWGFOVWhBalpOVkdzS0lLcWNVWEh5RlZDOVdKWmRDdnJmOUtyaXhZbzFN?=
 =?utf-8?B?V3N2Z2c0WC96dEhGK2tIQTA2T1J4LzI2SzExbDRxZG1yUTRQUi9vM0JRaktN?=
 =?utf-8?B?N1o0OEl1REtDQTZxNWs3OFpadlhQclJWazZmVGRSdlMwMjJldkpBWDVQWGlC?=
 =?utf-8?B?OW8wWHY5VnhWeTdvQXk1SWdZK0VpQ1Yra1ZYdmdZNUlhdVlRM1c1Ylc3M0ho?=
 =?utf-8?B?a2dFK05aK1ErWlpjSG5qTjN3ZXdueUFTU1I5ZVhGb2M4QkdwVEY3T0ZwVGNr?=
 =?utf-8?B?blJTekdOZXdBaDJyeE1GNDNmblljQTFlaW5rc2lXV0xPTEc0U0M4bFRPUTZk?=
 =?utf-8?B?UnkybElJa0RxaHBpN1VESzZuTmFHZmdUQXgyQmZ4NElBbXhVT1g5RzJsa1d6?=
 =?utf-8?B?YkI5SzR0dVUzeC9paERKVW9zcnJEdUtQaHl6ekFQT20rZ0R1aHZzTk43OVNn?=
 =?utf-8?B?aUpwVktrNGRzYUlIWWg5aExHUnhocEdVeVY2SmZjYTFTTktDN2w5QT09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DU2PR03MB10163.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 832ba7b1-e025-416c-fae7-08df61200b2a
X-MS-Exchange-CrossTenant-originalarrivaltime: 23 Dec 2026 18:10:36.3894
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: OCuNy0OMh1EdV2ThCGELEBvjKYC1DK79HRxuUh/tHRTQwBlfo25j2hlTQ591Q5sZ2z/dNg084tTW2psGMHsJ1w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MI3PR03MB11673
X-purgate-ID: tlsNG-d25034/1798049439-00ACCA5B-E03F9D75/0/0
X-purgate-type: clean
X-purgate-size: 6442
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

V2l0aCBQU0NJIDAuMSwgWGVuIGNhbiBzdGFydCBhIENQVSBhdCBib290IGJ1dCBuZXZlciBjYWxs
cyBDUFVfT0ZGLg0KVGFraW5nIHRoZSBDUFUgb2ZmbGluZSBzdWNjZWVkcywgYnV0IHRoZSBDUFUg
c3RheXMgaW4gdGhlIFdGSSBsb29wIGluDQpzdG9wX2NwdSgpLiBUaGUgQ1BVIGlzIHN0aWxsIHJ1
bm5pbmcsIHNvIGEgc3Vic2VxdWVudCBDUFVfT04gY2FsbCBtYXkNCmZhaWwuDQoNClhlbiBhbHNv
IHN1cHBvcnRzIHNwaW4tdGFibGUgYXQgYm9vdCwgd2hpY2ggaGFzIG5vIG1lY2hhbmlzbSB0byBw
b3dlcg0Kb2ZmIG9yIHN0b3AgYW4gb25saW5lIENQVSwgYW5kIHdob3NlIHN0YXJ0dXAgY29kZSBp
cyBmcmVlZCBhZnRlciBib290Lg0KDQpDaGVjayB0aGUgdGFyZ2V0IENQVSdzIHN0YXJ0dXAgbWV0
aG9kIGFuZCB0aGUgUFNDSSB2ZXJzaW9uIGJlZm9yZQ0KcnVubmluZyB0aGUgQ1BVIGhvdHBsdWcg
bm90aWZpZXJzLiBSZXR1cm4gLUVPUE5PVFNVUFAgaWYgWGVuIGNhbm5vdA0Kc3RvcCBhbmQgcmVz
dGFydCB0aGUgQ1BVLiBSZXR1cm4gZmFsc2Ugb24gQXJtMzIsIHdoZXJlIENQVSBob3RwbHVnIGlz
DQpub3Qgc3VwcG9ydGVkLg0KDQpDaGVjayB0aGUgb25saW5lIHBhdGggdG9vLCBhcyBhIHVzZXIg
b3IgdG9vbHN0YWNrIG1heSBsYXRlciB0cnkgdG8NCm9ubGluZSBhIENQVSB0aGF0IGZhaWxlZCB0
byBzdGFydCBhdCBib290LiBTa2lwIHRoaXMgY2hlY2sgZHVyaW5nIHRoZQ0KaW5pdGlhbCBib290
Lg0KDQpGaXhlczogODRiZWEzZDk4YWRkICgiYXJtL3N5c2N0bDogSW1wbGVtZW50IGNwdSBob3Rw
bHVnIG9wcyIpDQpTaWduZWQtb2ZmLWJ5OiBNeWtvbGEgS3ZhY2ggPG15a29sYV9rdmFjaEBlcGFt
LmNvbT4NCi0tLQ0KIGRvY3MvbWlzYy9jcHUtaG90cGx1Zy50eHQgICAgICB8ICAzICsrKw0KIHhl
bi9hcmNoL2FybS9hcm02NC9zbXBib290LmMgICB8IDEwICsrKysrKysrKysNCiB4ZW4vYXJjaC9h
cm0vaW5jbHVkZS9hc20vc21wLmggfCAxMCArKysrKysrKysrDQogeGVuL2NvbW1vbi9jcHUuYyAg
ICAgICAgICAgICAgIHwgIDkgKysrKysrKysrDQogeGVuL2luY2x1ZGUveGVuL3NtcC5oICAgICAg
ICAgIHwgIDcgKysrKysrKw0KIDUgZmlsZXMgY2hhbmdlZCwgMzkgaW5zZXJ0aW9ucygrKQ0KDQpk
aWZmIC0tZ2l0IGEvZG9jcy9taXNjL2NwdS1ob3RwbHVnLnR4dCBiL2RvY3MvbWlzYy9jcHUtaG90
cGx1Zy50eHQNCmluZGV4IGUxYjQ3NGNhNjkuLjc5NTM2YjgwZmMgMTAwNjQ0DQotLS0gYS9kb2Nz
L21pc2MvY3B1LWhvdHBsdWcudHh0DQorKysgYi9kb2NzL21pc2MvY3B1LWhvdHBsdWcudHh0DQpA
QCAtMzIsNiArMzIsOSBAQCB1bnBpbm5lZCBhbmQgbWlncmF0ZWQgdG8gb3RoZXIgb25saW5lIHBD
UFVzLg0KIExpbWl0YXRpb25zDQogLS0tLS0tLS0tLS0NCiANCitPbiBBcm02NCwgQ1BVIGhvdHBs
dWcgcmVxdWlyZXMgdGhlIHRhcmdldCBDUFUgdG8gdXNlIFBTQ0kgMC4yIG9yIGxhdGVyLg0KK1hl
biBjYW4gc3RpbGwgc3RhcnQgQ1BVcyB0aGF0IHVzZSBQU0NJIDAuMSBvciBzcGluLXRhYmxlIGF0
IGJvb3QuDQorDQogT24gQXJtNjQgY3B1IGhvdHBsdWcgaXMgY3VycmVudGx5IG5vdCBjb21wYXRp
YmxlIHdpdGggdGhlIElUUzogdGhlIHBlci1DUFUgTFBJDQogcGVuZGluZyB0YWJsZSBhbmQgR0lD
Ul9DVExSLkVuYWJsZUxQSXMgYXJlIHNldCB1cCBvbmNlIGF0IGJvb3QgYW5kIGFyZSBub3QNCiBy
ZS11c2FibGUsIHNvIG9ubGluaW5nIGEgcENQVSBhIHNlY29uZCB0aW1lIGZhaWxzLg0KZGlmZiAt
LWdpdCBhL3hlbi9hcmNoL2FybS9hcm02NC9zbXBib290LmMgYi94ZW4vYXJjaC9hcm0vYXJtNjQv
c21wYm9vdC5jDQppbmRleCA3ODlmMzUyYWI2Li4wMWY0Y2YwYmQ1IDEwMDY0NA0KLS0tIGEveGVu
L2FyY2gvYXJtL2FybTY0L3NtcGJvb3QuYw0KKysrIGIveGVuL2FyY2gvYXJtL2FybTY0L3NtcGJv
b3QuYw0KQEAgLTEwNSw2ICsxMDUsMTYgQEAgaW50IF9faW5pdCBhcmNoX2NwdV9pbml0KGludCBj
cHUsIHN0cnVjdCBkdF9kZXZpY2Vfbm9kZSAqZG4pDQogICAgICAgICByZXR1cm4gc21wX3BzY2lf
aW5pdChjcHUpOw0KIH0NCiANCitib29sIGFyY2hfY3B1X2hvdHBsdWdfc3VwcG9ydGVkKHVuc2ln
bmVkIGludCBjcHUpDQorew0KKyAgICAvKg0KKyAgICAgKiBYZW4gb25seSBjYWxscyBDUFVfT0ZG
IHdpdGggUFNDSSAwLjIgb3IgbGF0ZXIuIFNwaW4tdGFibGUgaGFzIG5vDQorICAgICAqIG1lY2hh
bmlzbSB0byBzdG9wIGEgQ1BVLCBhbmQgaXRzIHN0YXJ0dXAgY29kZSBpcyBmcmVlZCBhZnRlciBi
b290Lg0KKyAgICAgKi8NCisgICAgcmV0dXJuIHBzY2lfdmVyID49IFBTQ0lfVkVSU0lPTigwLCAy
KSAmJg0KKyAgICAgICAgICAgc21wX2VuYWJsZV9vcHNbY3B1XS5wcmVwYXJlX2NwdSA9PSBjYWxs
X3BzY2lfY3B1X29uOw0KK30NCisNCiBpbnQgYXJjaF9jcHVfdXAoaW50IGNwdSkNCiB7DQogICAg
IGludCByYzsNCmRpZmYgLS1naXQgYS94ZW4vYXJjaC9hcm0vaW5jbHVkZS9hc20vc21wLmggYi94
ZW4vYXJjaC9hcm0vaW5jbHVkZS9hc20vc21wLmgNCmluZGV4IDE2YWUwODQ0ZTcuLmI4NjE4OTc3
YWUgMTAwNjQ0DQotLS0gYS94ZW4vYXJjaC9hcm0vaW5jbHVkZS9hc20vc21wLmgNCisrKyBiL3hl
bi9hcmNoL2FybS9pbmNsdWRlL2FzbS9zbXAuaA0KQEAgLTIzLDYgKzIzLDE2IEBAIGV4dGVybiBp
bnQgYXJjaF9jcHVfaW5pdChpbnQgY3B1LCBzdHJ1Y3QgZHRfZGV2aWNlX25vZGUgKmRuKTsNCiBl
eHRlcm4gaW50IGFyY2hfY3B1X3VwKGludCBjcHUpOw0KIGV4dGVybiB2b2lkIGFyY2hfY3B1X3Vw
X2ZpbmlzaCh2b2lkKTsNCiANCisjZGVmaW5lIGFyY2hfY3B1X2hvdHBsdWdfc3VwcG9ydGVkIGFy
Y2hfY3B1X2hvdHBsdWdfc3VwcG9ydGVkDQorI2lmZGVmIENPTkZJR19BUk1fNjQNCitib29sIGFy
Y2hfY3B1X2hvdHBsdWdfc3VwcG9ydGVkKHVuc2lnbmVkIGludCBjcHUpOw0KKyNlbHNlDQorc3Rh
dGljIGlubGluZSBib29sIGFyY2hfY3B1X2hvdHBsdWdfc3VwcG9ydGVkKHVuc2lnbmVkIGludCBj
cHUpDQorew0KKyAgICByZXR1cm4gZmFsc2U7DQorfQ0KKyNlbmRpZg0KKw0KIGludCBjcHVfdXBf
c2VuZF9zZ2koaW50IGNwdSk7DQogDQogLyogU2Vjb25kYXJ5IENQVSBlbnRyeSBwb2ludCAqLw0K
ZGlmZiAtLWdpdCBhL3hlbi9jb21tb24vY3B1LmMgYi94ZW4vY29tbW9uL2NwdS5jDQppbmRleCA5
NTkxYWRhNjBhLi4zYzNjMWIwYmQ2IDEwMDY0NA0KLS0tIGEveGVuL2NvbW1vbi9jcHUuYw0KKysr
IGIveGVuL2NvbW1vbi9jcHUuYw0KQEAgLTUsNiArNSw3IEBADQogI2luY2x1ZGUgPHhlbi9pbml0
Lmg+DQogI2luY2x1ZGUgPHhlbi9zY2hlZC5oPg0KICNpbmNsdWRlIDx4ZW4vc2VjdGlvbnMuaD4N
CisjaW5jbHVkZSA8eGVuL3NtcC5oPg0KICNpbmNsdWRlIDx4ZW4vc3RvcF9tYWNoaW5lLmg+DQog
I2luY2x1ZGUgPHhlbi9yY3VwZGF0ZS5oPg0KIA0KQEAgLTEyNyw2ICsxMjgsMTAgQEAgaW50IGNw
dV9kb3duKHVuc2lnbmVkIGludCBjcHUpDQogICAgIGlmICggIWNwdV9vbmxpbmUoY3B1KSApDQog
ICAgICAgICBnb3RvIG91dDsNCiANCisgICAgZXJyID0gLUVPUE5PVFNVUFA7DQorICAgIGlmICgg
IWFyY2hfY3B1X2hvdHBsdWdfc3VwcG9ydGVkKGNwdSkgKQ0KKyAgICAgICAgZ290byBvdXQ7DQor
DQogICAgIGVyciA9IGNwdV9ub3RpZmllcl9jYWxsX2NoYWluKGNwdSwgQ1BVX0RPV05fUFJFUEFS
RSwgJm5iLCBmYWxzZSk7DQogICAgIGlmICggZXJyICkNCiAgICAgICAgIGdvdG8gZmFpbDsNCkBA
IC0xNjgsNiArMTczLDEwIEBAIGludCBjcHVfdXAodW5zaWduZWQgaW50IGNwdSkNCiAgICAgaWYg
KCBjcHVfb25saW5lKGNwdSkgKQ0KICAgICAgICAgZ290byBvdXQ7DQogDQorICAgIGVyciA9IC1F
T1BOT1RTVVBQOw0KKyAgICBpZiAoIHN5c3RlbV9zdGF0ZSA+PSBTWVNfU1RBVEVfYWN0aXZlICYm
ICFhcmNoX2NwdV9ob3RwbHVnX3N1cHBvcnRlZChjcHUpICkNCisgICAgICAgIGdvdG8gb3V0Ow0K
Kw0KICAgICBlcnIgPSBjcHVfbm90aWZpZXJfY2FsbF9jaGFpbihjcHUsIENQVV9VUF9QUkVQQVJF
LCAmbmIsIGZhbHNlKTsNCiAgICAgaWYgKCBlcnIgKQ0KICAgICAgICAgZ290byBmYWlsOw0KZGlm
ZiAtLWdpdCBhL3hlbi9pbmNsdWRlL3hlbi9zbXAuaCBiL3hlbi9pbmNsdWRlL3hlbi9zbXAuaA0K
aW5kZXggNmMwMTFkNzNlZi4uNzZhMGMxMWExMSAxMDA2NDQNCi0tLSBhL3hlbi9pbmNsdWRlL3hl
bi9zbXAuaA0KKysrIGIveGVuL2luY2x1ZGUveGVuL3NtcC5oDQpAQCAtNzYsNiArNzYsMTMgQEAg
ZXh0ZXJuIHZvaWQgKnN0YWNrX2Jhc2VbTlJfQ1BVU107DQogdm9pZCBpbml0aWFsaXplX2NwdV9k
YXRhKHVuc2lnbmVkIGludCBjcHUpOw0KIGludCBzZXR1cF9jcHVfcm9vdF9wZ3QodW5zaWduZWQg
aW50IGNwdSk7DQogDQorI2lmbmRlZiBhcmNoX2NwdV9ob3RwbHVnX3N1cHBvcnRlZA0KK3N0YXRp
YyBpbmxpbmUgYm9vbCBhcmNoX2NwdV9ob3RwbHVnX3N1cHBvcnRlZCh1bnNpZ25lZCBpbnQgY3B1
KQ0KK3sNCisgICAgcmV0dXJuIHRydWU7DQorfQ0KKyNlbmRpZg0KKw0KICNpZmRlZiBDT05GSUdf
Q1BVX09OTElORV9PRkZMSU5FDQogYm9vbCBhcmNoX2NwdV9rZWVwX29ubGluZSh1bnNpZ25lZCBp
bnQgY3B1KTsNCiAjZW5kaWYNCg0KYmFzZS1jb21taXQ6IDZkYmUwZjY3ZjFjYjFkZjQxYzIzM2U1
Mjg4MTg5OGQyN2M4N2ViMzkNCi0tIA0KMi41My4wDQo=

