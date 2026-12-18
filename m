Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23704606A32D
	for <xen-devel@archiver.kernel.org>; Fri, 18 Dec 2026 22:20:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=om7m1ZO+
Received: from list by lists.xenproject.org with outflank-mailman.1541001.1718361 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xegIy-0000jj-HM; Fri, 18 Dec 2026 22:20:00 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1541001.1718361; Fri, 18 Dec 2026 22:20:00 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xegIy-0000jK-Cl; Fri, 18 Dec 2026 22:20:00 +0000
Received: by outflank-mailman (input) for mailman id 1541001;
 Fri, 18 Dec 2026 22:19:59 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Mykola_Kvach@epam.com>) id 1xegIx-0000Ue-2q
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 22:19:59 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xegIw-00DXyh-FK
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 23:19:58 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b25b18c-bab6-0a2a0a5309dd-0a2a45068faa-4
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 23:19:58 +0100
Received: from [52.101.84.83]
 (helo=DB3PR0202CU003.outbound.protection.outlook.com)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b25b18e-195a-0a2a45060019-34655453ceea-3
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 23:19:58 +0100
Received: from DU2PR03MB10163.eurprd03.prod.outlook.com (2603:10a6:10:49d::10)
 by AS8PR03MB7222.eurprd03.prod.outlook.com with HTTP via P2P;
 Fri, 18 Dec 2026 22:19:55 +0000
Received: from DU2PR03MB10163.eurprd03.prod.outlook.com
 ([fe80::a0a:1c5c:7a65:5d5f]) by DU2PR03MB10163.eurprd03.prod.outlook.com
 ([fe80::a0a:1c5c:7a65:5d5f%3]) with mapi id 15.21.0731.010; Fri, 18 Dec 2026
 22:19:55 +0000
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
 b=p6+Lv2niecdpAItO2meQlXZN+NcjWBY+o87RWpeo2CExz1ExWgBpI/VW0DYURTEafrjQG1JUQqPZR/s05baMRmgluDz+d1QEMf8mCdw3+CdUXv/bkgMdOz6/NWzOwgHwHz9DOITZxHETY/v+peqxkR8msIsrymRtxl8jiQQF8VFJPIkUbk+QYu18gpRcwdqTLDipwe+qh0yXOTPvIDMYAPw6BYF4SkrDGLHNwhnnGjGCOd8YDAc3w0yZ4j3whE77qiCezwFhLdAexy96JgD6AqS/CVW4WVwwvZLZTIr4Y8DIbI/eLyHkbQZy6CtUWrr7RHLNUSz5jOb1RbgN8z3CpA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mASnAso1TadOOcbqpHTkENVXOmGpMdoXxDo5MgKPybM=;
 b=wmJOx4COBXRgy917zhPDFnT7ceL8dW82HxMOK4IKchu5vyeNMPyo2Ib1Nsr4sup+1/JgjdrccE4YWLBsDCbAlP90CcaYrn/XECVhTUOMuZ94TryaXaHKSLWJ1Nat/mLcQfz0UrVUmNdNR4ui7VyQl05MEtusJYm1ud0t5tCYdknBXyZT7IiNq7emS35MeXI9zlPtSH2sAv2Y6TvqdQXVPbHROz99GuPraNMRc/Gr/+wT3opxSBnmn/caDDsBdj2sFFj9AiOw9I1oIRTSmD2tS35ZL4Uyh0i293RNDiLmkjQfiqJRcCIeYXoMHoa1r4EvReaRZTKsEfJZF8WThmrc4w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mASnAso1TadOOcbqpHTkENVXOmGpMdoXxDo5MgKPybM=;
 b=om7m1ZO++a9pQF+VwmWNZcn2AxzNjDBTCOEqkVyncasBwXH8v4wQjdvlNnaWCTODg9iTQJqVT5DW2Eb7lMersqiZr0E8yOw+4Jn9+pQDDt9fTUdJMa1TOEvI6StJ7QoIc44Vj3HphVkDdh2p9lGQCE5UNkF9rjIXSEhRxp7wvcL6EMZh4GrCpyVOVDAI0DUu4Vm/btWIusVEadJG7rHqmshnwXK5+tN2jQPBb+ArTmF37jBadY4TPv47mkTsxPMTHbpPyEpXgsw4wl2KibwosWwW3LKeqHy6OX64Y29pdxEVLHK468WOH2CQt989J8psz7pByv7Wkp/98QLURJ11EQ==
From: Mykola Kvach <Mykola_Kvach@epam.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Stefano Stabellini <sstabellini@kernel.org>, Julien Grall
	<julien@xen.org>, Bertrand Marquis <bertrand.marquis@arm.com>, "michal.orzel
 | Guest" <michal.orzel@amd.com>, Volodymyr Babchuk
	<Volodymyr_Babchuk@epam.com>, Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Subject: [PATCH v3 1/2] xen/arm: vITS: ignore CLEAR for an unbound event
Thread-Topic: [PATCH v3 1/2] xen/arm: vITS: ignore CLEAR for an unbound event
Thread-Index: AQHdjz3nc8OHfsZNXka8q3j/A46LjQ==
Date: Fri, 18 Dec 2026 22:19:53 +0000
Message-ID: <20261218221922.270169-2-mykola_kvach@epam.com>
References: <20261218221922.270169-1-mykola_kvach@epam.com>
In-Reply-To: <20261218221922.270169-1-mykola_kvach@epam.com>
Accept-Language: en-US, uk-UA
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-traffictypediagnostic: DU2PR03MB10163:EE_|AS8PR03MB7222:EE_
x-ms-publictraffictype: Email
client-request-id: e47595d5-f63a-4366-a829-c1e015a53f45
request-id: b9ff0698-018a-4d4b-3b21-08df5d550b36
x-ms-office365-filtering-correlation-id: b9ff0698-018a-4d4b-3b21-08df5d550b36
x-ld-processed: b41b72d0-4e9f-4c26-8a69-f949f367c91d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|23010399003|376014|366016|56012099006|11063799006|261009223027099003|38070700021|18002099003|22082099003|261102123227099003|261022105027099003|261021121427099003|261021123027099003|261026121527099003|261026140227099003|10067099003|261028144727099003;
x-microsoft-antispam-message-info:
 hxJC2ZvwXaFRgixq6rwobbndmJGWl18iY0tlMcXJaQbHC8rQn8Mr0RjodfX8YNKgoLSMjj40i/4XioNxaEbmOoIdJ0QCkgLhHRvOd0x7tW89c03UnpmjoZ569YQJoIbkBduiu+fQwMB01dqUXTScCkz7W/8QlN8YnJsYnTgYOwr31tZg3PRCJuGCNRnqkV/DdiF/e6UQo3v32YQhZlvX27Z/wa3KyFwk858Sox1PFk45iP1QHNKm64i0znGmFViOUSz1qRiCe5yCuEGcLoELxnG5ezRJAfwu5fl/GOzVD3OAYSAY2KLvEQKfkaPvTsC4bzIOQ9gnejI5ppLchXEgSNR1ezgeEDgF9LPZdsniB3ZRb2KiRNOec+ZVPriUdT9cO4d6RiZujsNhqwJ3htwq6ACuHpwZg+KAb9xANGipIq8Tb6u1tWxfvU4o1FT/MDMWC6KSo16Imezjgom2XmiaN5JxxeZ7vEakTPegwjQiTu8ZPrWeKwWrw7gayifASrs/TRtJhNY4HnJMBuGdcow2t3ddGfURpSIetgVFRDUD3JpujOllS1UFmsZAO1vt2VyFXHIrcMPCulqNnNCqK1jxYyhzrURWDtlLHd5rj4eY/gh/ESKmhhsqRYTRV2pc8jhkSJBZlDCujYo8+JzWO9ncXAG0LyCvoQzhNSoKlDG50he5aZkIo0BPPcn32kq+I8ALe6K1jlYq4/9klDJ7zXHRLyIL4KadjrAHdsMYOZdMYas=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(376014)(366016)(56012099006)(11063799006)(261009223027099003)(38070700021)(18002099003)(22082099003)(261102123227099003)(261022105027099003)(261021121427099003)(261021123027099003)(261026121527099003)(261026140227099003)(10067099003)(261028144727099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?a3NCZ2dEbkRNb1F4NWFQRFU4MHVsWFdjNDFjdS9OanJxT0xiUWlFUStCRVcx?=
 =?utf-8?B?Q1BsVmtvc1JKRzJnRTllWlVLQkh5a243Y2xjK292NW9hRkEwVER0K1pIV1FV?=
 =?utf-8?B?NGcxTzNqL0UvWlFiOWVQbHpNREhhRi84UWVwd3RuditSbzBJeXZqUWk2OUM2?=
 =?utf-8?B?WFVOMmdiOFFZd2YyYWdIaUoxbXZKblVLb2hVRFVGbG5mOCtnbmlRT3lpZzJB?=
 =?utf-8?B?L2NZemtyZWVsOTlvNkZsMnlBemlwajEvRUdWZnl3VFkwVmM5VnV0bG0vUVJK?=
 =?utf-8?B?VVN4RWh1L1VOVEwzWithdDZuN1E3YmFpRHh6aThUT0t3L1lOS0Q3VHlKV3Mw?=
 =?utf-8?B?YW02cDhFaTg0dUd3YlNqSHZ4eE12VWFGUUhGb2dnYlN5eWRUb2ovR085ZCta?=
 =?utf-8?B?L2lVM1BqdnlIa2FDWXpJU3hlNTJ5ODZuTnhnZnY2TE82WUNseDc1T0JabHpm?=
 =?utf-8?B?NUxiOHVNUnc5Z0pqcXZXU3lRVUpDVG9YZlM5TnpaWHlvclduWCtpUHI0aUdq?=
 =?utf-8?B?ck05cSsxeS9qM0ZScENsL1NGVE9vOXVGdTUyeEo3dWcrK3BUWXNUd0R3eStm?=
 =?utf-8?B?eE1nUmNYNm9ZYzRHTWJJWjhkZFRuY1ZpZnJBTUU2YzJZSVY1dUJRQy9QNXph?=
 =?utf-8?B?SXRKSTJmN2Q1T3piNUNEU0k2T2o5MGpSc3RUTHFsa1NSZFRYUXpHSmJvT2do?=
 =?utf-8?B?eWphNFNaTGkzVTg0c09qcnQybVplV3JTWjFGaHkyNkdHYlVtTS9ZWjFmU2Y2?=
 =?utf-8?B?KzhQcGJxdDZFbmx0YnBpbE42Q2F6dm5nN3NYanBFczIvVlhwbVdiNXBxRmlR?=
 =?utf-8?B?eGRqYWNVMkZmQzIramR3Q3BFRVo0YlBPSE9vS2hjbzd4c1ZWSXhRV3hJa2Jx?=
 =?utf-8?B?dFRlVEptTE44YUVhamwyc05OMXJma2ptU3VrK1VFZGV6QVlTTE5iQTRZbHBq?=
 =?utf-8?B?RGFyelNLbjlack9vdE1Fc3I3NnhvQ2dhdzNwaDR1NXExOGorVHo0L3VuS1Fw?=
 =?utf-8?B?V2ZDL0tCUjF4NVd5SVM4SG9MZXVZQkhDbnNGSmdrY1NnaEZ5MmI0eE4vV1JV?=
 =?utf-8?B?dEtkVEx4MXV6WDhmZUcwYVB1Qks5dTZaR2hZSjNmSU5rbldiQW0xS2dhSEtT?=
 =?utf-8?B?MjVTOUcvUUtvZzJHRmxRcmVkTzZoZWsyOWJ6UFhjejFwY0JyZTBWT0lhTENO?=
 =?utf-8?B?bXIvY0tUWXFuY0RxaSt2Uk1EUlBDaFhxRnBsZDlrQlZ3czlHazRlRDJqUzFE?=
 =?utf-8?B?UlpBWVlVbFNwYU1Fb2pIMzkrOWV4S2pna0l6ZzY5MFlXbld0d0pnektnTTBW?=
 =?utf-8?B?aHlyY0pyNFVPWWRHNFlKOFZhRzlUZEFHMTRaUUlITm9TNGFxalFIV3Q0OU9G?=
 =?utf-8?B?NDRTZjUxZnVmMDAwNHdtbTQ0V3h3L3RxN2djMDZiMzBDdzFiaEVpck82K21Q?=
 =?utf-8?B?NXFPelpsVjNJemJxZUpDakZDUmRSSDRFUm1QaStPK3Y2SktINmFKc05mcW5P?=
 =?utf-8?B?ZE10UGs4RFdMcGNILzFDclRLL2l0UnI4Rm0ybEVjMU82eHp1S0pBSm1NT0FW?=
 =?utf-8?B?QzFURmhGekRDL3JWRlp6eG9SUnBldUVuY0x5MVVFN2RzTE5vdjBjdDRwanlo?=
 =?utf-8?B?aTEwVmlqNjJTSEx6UmNQc0IyREtsNURBMWtoTWFta0ovb2lRSW0vTTFXbjc5?=
 =?utf-8?B?ZTlQTFNoWnlwaFBVdWZ6SkVmb0hlOHE5NFhwbWdNcUwzSXZXLytpenNpNGJM?=
 =?utf-8?B?d25kOTAvSlpVL3Z1S2VLNUNObEdhMEVwR0ZjaUN4SlVMSTliM2NRZHNodTFG?=
 =?utf-8?B?WURwTzVyZXQxUTNpWXVIdEF3TTUxWXRnNXB3Y29WZTdCaUpWRVY3RHhmeEN1?=
 =?utf-8?B?ZlpzMmRPSmpISFpSWElBSFl3L2xBMTdNSjBhM2w3M3dqdjJ0TWRXOE1jRWNK?=
 =?utf-8?B?eVFEMTh6bllYYTk4V1JoSVoyNkljazM1eGtTQ1V5OUZyZVFWU3F1bWQ0dzN3?=
 =?utf-8?B?S3h4elEzNlliV3dVVzZ1VmthalRtankzU3IrOUU4bzFSQm1NUVVlSWl0TFhH?=
 =?utf-8?B?SXQ3eEpKVVFmZlE2em1wUzdmUUZXMHYwanlJajZadUVyVlgwaXcySG96M0VO?=
 =?utf-8?B?ZjJXelJQNG5TMVlHd1J1d0xNcExMRzlueHJUYU42NExzcXBMWnlyK3p4WEhB?=
 =?utf-8?B?WDErcW56WTdWSVF3UTJjR0tPWG10QVFyZDZnY3J3VjA1TWgrankrcUN3NUYr?=
 =?utf-8?B?a3B1aFNUWCtaY2pHSGZrVTR1V3ladUh4SWlxNWdQOU1UbS9jd3d0bzlOKzZ4?=
 =?utf-8?B?M3RkcHFVMlBkQ1hBTEU5czZORHY3MlpYWmZPVGw4Z2I4SUY2MG5yUT09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DU2PR03MB10163.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b9ff0698-018a-4d4b-3b21-08df5d550b36
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 22:19:53.7820
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: wzVI12+pC8oeVUzytutg7MVsjdECa3UIZA7Vp4itdeWEiKX2FtTes88cVZ1TLc8Oa/7bUip+qgfI4/kWm1zo+w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR03MB7222
X-purgate-ID: tlsNG-16d1c6/1797632398-F520877B-7B9F0956/0/0
X-purgate-type: clean
X-purgate-size: 2900
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

TUFQRCBhbGxvY2F0ZXMgemVyb2VkIHBlbmRpbmdfaXJxIHN0b3JhZ2UgZm9yIGV2ZXJ5IGV2ZW50
IG9mIGEgZGV2aWNlLA0KbGVhdmluZyB0aGUgaW5mbGlnaHQgYW5kIGxyX3F1ZXVlIGxpc3QgaGVh
ZHMgYXMgTlVMTCBwb2ludGVycyB1bnRpbA0KTUFQVEkgb3IgTUFQSSBpbml0aWFsaXplcyB0aGUg
c2xvdCBhbmQgYXNzaWducyBhbiBMUEkuIElmIGNvbGxlY3Rpb24gMA0KaXMgbWFwcGVkLCBhIENM
RUFSIGZvciBhbiB1bmJvdW5kIGV2ZW50IHBhc3NlcyByZWFkX2l0dGUoKSB3aXRoDQpJTlZBTElE
X0xQSSAoMCkgYW5kIGRlcmVmZXJlbmNlcyBOVUxMIGluIHZnaWNfcmVtb3ZlX2lycV9mcm9tX3F1
ZXVlcygpDQoodmlhIGxpc3RfZGVsX2luaXQoKSksIGNyYXNoaW5nIHRoZSBoeXBlcnZpc29yLg0K
DQpDaGVjayB0aGF0IHRoZSB0YWJsZSBlbnRyeSBjb250YWlucyBhbiBMUEkgYW5kIHRoYXQgdGhl
IHNsb3QgYmVsb25ncyB0bw0KdGhhdCBzYW1lIExQSSBiZWZvcmUgYWNjZXNzaW5nIGl0cyBxdWV1
ZSBzdGF0ZS4gVGhpcyBhbHNvIGNvdmVycyBhIHNsb3QNCnRoYXQgaGFzIGJlZW4gcmVzZXQgYnkg
RElTQ0FSRC4gQXJtIElISSAwMDY5SC5iIHNlY3Rpb24gNS4zLjMgc3BlY2lmaWVzDQphIGNvbW1h
bmQgZXJyb3IgZm9yIGFuIHVubWFwcGVkIGV2ZW50Lg0KDQpGaXhlczogNzBhN2ZlM2E1NWRhICgi
QVJNOiB2SVRTOiBoYW5kbGUgQ0xFQVIgY29tbWFuZCIpDQpTaWduZWQtb2ZmLWJ5OiBNeWtvbGEg
S3ZhY2ggPG15a29sYV9rdmFjaEBlcGFtLmNvbT4NClJldmlld2VkLWJ5OiBWb2xvZHlteXIgQmFi
Y2h1ayA8dm9sb2R5bXlyX2JhYmNodWtAZXBhbS5jb20+DQotLS0NCkNoYW5nZXMgaW4gdjM6DQot
IEtlZXAgdW5saWtlbHkoKSBvbiB0aGUgcGVuZGluZ19pcnEgYmluZGluZyBjaGVjayAoVm9sb2R5
bXlyIEJhYmNodWspLg0KLSBBZGQgUmV2aWV3ZWQtYnkgZnJvbSBWb2xvZHlteXIgQmFiY2h1ay4N
Cg0KQ2hhbmdlcyBpbiB2MjoNCi0gU3BsaXQgdGhlICFpc19scGkodmxwaSkgY2hlY2sgZnJvbSBy
ZWFkX2l0dGUoKSBpbnRvIGEgc2VwYXJhdGUNCiAgc3RhdGVtZW50IHdpdGggZ290byBvdXRfdW5s
b2NrIChWb2xvZHlteXIgQmFiY2h1aykuDQotIFJld29yZCB0aGUgY29tbWVudCBhYm92ZSB0aGUg
cGVuZGluZ19pcnEgYmluZGluZyBjaGVjaw0KICAoVm9sb2R5bXlyIEJhYmNodWspLg0KLSBEcm9w
IHRoZSBBc3Npc3RlZC1ieSB0cmFpbGVyIGFuZCByZWJhc2Ugb250byBzdGFnaW5nLg0KLS0tDQog
eGVuL2FyY2gvYXJtL3ZnaWMtdjMtaXRzLmMgfCA3ICsrKysrLS0NCiAxIGZpbGUgY2hhbmdlZCwg
NSBpbnNlcnRpb25zKCspLCAyIGRlbGV0aW9ucygtKQ0KDQpkaWZmIC0tZ2l0IGEveGVuL2FyY2gv
YXJtL3ZnaWMtdjMtaXRzLmMgYi94ZW4vYXJjaC9hcm0vdmdpYy12My1pdHMuYw0KaW5kZXggYWVj
NjY0ZDI0NC4uNThjMzQ4YzY4NiAxMDA2NDQNCi0tLSBhL3hlbi9hcmNoL2FybS92Z2ljLXYzLWl0
cy5jDQorKysgYi94ZW4vYXJjaC9hcm0vdmdpYy12My1pdHMuYw0KQEAgLTM0OSwxMCArMzQ5LDEz
IEBAIHN0YXRpYyBpbnQgaXRzX2hhbmRsZV9jbGVhcihzdHJ1Y3QgdmlydF9pdHMgKml0cywgdWlu
dDY0X3QgKmNtZHB0cikNCiAgICAgaWYgKCAhcmVhZF9pdHRlKGl0cywgZGV2aWQsIGV2ZW50aWQs
ICZ2Y3B1LCAmdmxwaSkgKQ0KICAgICAgICAgZ290byBvdXRfdW5sb2NrOw0KIA0KKyAgICBpZiAo
ICFpc19scGkodmxwaSkgKQ0KKyAgICAgICAgZ290byBvdXRfdW5sb2NrOw0KKw0KICAgICBwID0g
Z2ljdjNfaXRzX2dldF9ldmVudF9wZW5kaW5nX2lycShpdHMtPmQsIGl0cy0+ZG9vcmJlbGxfYWRk
cmVzcywNCiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgZGV2aWQsIGV2
ZW50aWQpOw0KLSAgICAvKiBQcm90ZWN0IGFnYWluc3QgYW4gaW52YWxpZCBMUEkgbnVtYmVyLiAq
Lw0KLSAgICBpZiAoIHVubGlrZWx5KCFwKSApDQorICAgIC8qIFRoZSBldmVudCBzbG90IG11c3Qg
YmUgYm91bmQgdG8gdGhpcyBMUEkuICovDQorICAgIGlmICggdW5saWtlbHkoIXAgfHwgcC0+aXJx
ICE9IHZscGkpICkNCiAgICAgICAgIGdvdG8gb3V0X3VubG9jazsNCiANCiAgICAgLyoNCi0tIA0K
Mi41My4wDQo=

