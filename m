Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E8F2606A31A
	for <xen-devel@archiver.kernel.org>; Tue,  1 Dec 2026 08:22:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=FAVc1th0
Received: from list by lists.xenproject.org with outflank-mailman.1508280.1701191 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYJ7m-00031W-TR; Tue, 01 Dec 2026 08:22:06 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1508280.1701191; Tue, 01 Dec 2026 08:22:06 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYJ7m-00031P-Qa; Tue, 01 Dec 2026 08:22:06 +0000
Received: by outflank-mailman (input) for mailman id 1508280;
 Tue, 01 Dec 2026 08:22:05 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Mykyta_Poturai@epam.com>)
 id 1xYJ7l-00031F-AJ; Tue, 01 Dec 2026 08:22:05 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYJ7k-008DxK-GC; Tue, 01 Dec 2026 09:22:04 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Mykyta_Poturai@epam.com>)
 id 6b0e83a9-8faa-0a2a0a5109dd-0a2a4508ec5e-10
 for <multiple-recipients>; Tue, 01 Dec 2026 09:22:04 +0100
Received: from [52.101.69.100]
 (helo=AM0PR83CU005.outbound.protection.outlook.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Mykyta_Poturai@epam.com>)
 id 6b0e83ac-f659-0a2a45080019-346545649e68-3
 for <multiple-recipients>; Tue, 01 Dec 2026 09:22:04 +0100
Received: from AS2PR03MB9076.eurprd03.prod.outlook.com (2603:10a6:20b:5fb::5)
 by DB5PR03MB11267.eurprd03.prod.outlook.com (2603:10a6:10:64b::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 08:22:02 +0000
Received: from AS2PR03MB9076.eurprd03.prod.outlook.com
 ([fe80::bfe6:8f84:2f09:349c]) by AS2PR03MB9076.eurprd03.prod.outlook.com
 ([fe80::bfe6:8f84:2f09:349c%3]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 08:22:01 +0000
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
 b=O8Ei3ytmKqp2D8lxiOqADbD5jyXG2YLno7rWkKywqigB5EtKRafffEnTzX2Otn+MVEbLezxggTf2hzJm684U2euphEGYGIhjzpemD4Wcvz3wVOwsO6pdXY2hELC4fi8P/Zf1EGVMPdZWMQWm7bqqb0arqLc+XuNgAxwr7pPTVEJRPs7+PxrCl+Sw+KAso54mxYNonZVbUgMhLWuCt8XBhLIPXu6QSLPK3kNAJ25DXBJW6GFz1ogKAuUdmbAYGxLQutmMNIfRXsRZXfQxmhHSZQM3pcfNiDUlgkUFOhV5LgCjLklN3DA9hgVMRX8p5Y0IZXwJxCsLYetP6iDA9S1bKw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7bGnoTTSRSSyhw3gvip/KHh/fXU2tXlItkWTI/oSR80=;
 b=vzOh1/g6Fqp8pgGMnHp8wLPoTEPotlPoOH09RVFj6rBzLWRMwmblhDfnOpbXyZqNAV3wN4Cc1vYUECZTLJxDUnzOcNuXQ2tlPJNMh35QqZLMMQvWidXCje7Jxro+PplmgyMHUK3A6N5I32V7dfmpQuG1ARigcr8+B+3F7FgbHJQ+mOWMkbB9dnvTSUrSa6Le1dbqIqA3bGV3tXerTPDbpAzu9rFWqIOMRQXVTjigul4HhHGinw4LcymL6c8BAwAsaP3s9gextBeHrVB84GVWhsv4RveRjHszV8IfL+HaG8E+7gF9RvbbQVdxceE+AFA66CnY5rIGc82cPzURk+kLEw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7bGnoTTSRSSyhw3gvip/KHh/fXU2tXlItkWTI/oSR80=;
 b=FAVc1th05/8qs0lCuKbccOfhKCfd0SRTBeiHYeYD3mjSgwYBWkpH+1NEcBIzvuDTVejJHvy+oxzRwz3VY/kqw1NQFkz49ztDYmKA4j2aSO4+k0yadEgUmq52vay7rUHUlB9xQ4sZ8wmcoHhhWUcjMl+gnjkBJTZttuFm/aPQ5DjnmqzkJ7HlwxRdULCbsW+e1/A9/nTsqF8buJTElCu168/naw8ZiApOUqsPAYzbN5kg6IvJInKyPNnQPz8lRZEuERjqoT/jPFdKaapuv8G3MHsSXU0z9ZuuyLyjQHKIKJrb3AmrjUkQZQHG9XLYvUMPkbUvzMXv2P30r0990TiZ/Q==
From: Mykyta Poturai <Mykyta_Poturai@epam.com>
To: Dmytro Prokopchuk1 <dmytro_prokopchuk1@epam.com>,
	"xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Jan Beulich <jbeulich@suse.com>, =?utf-8?B?Um9nZXIgUGF1IE1vbm7DqQ==?=
	<roger@xenproject.com>, Andrew Cooper <andrew.cooper3@citrix.com>, Anthony
 PERARD <anthony.perard@vates.tech>, Michal Orzel <michal.orzel@amd.com>,
	Julien Grall <julien@xen.org>, =?utf-8?B?Um9nZXIgUGF1IE1vbm7DqQ==?=
	<roger@xenproject.org>, Stefano Stabellini <sstabellini@kernel.org>,
	Xen-devel <xen-devel-bounces@lists.xenproject.org>
Subject: Re: [PATCH v2] PCI: initialize SBDF without casting away const
Thread-Topic: [PATCH v2] PCI: initialize SBDF without casting away const
Thread-Index: AQHdeqIC3nwGz5PvKUKiqmQO+EeUyrdH5M4A
Date: Tue, 1 Dec 2026 08:22:01 +0000
Message-ID: <DN9918A0WWT6.3O7HAFB95OBAW@epam.com>
References:
 <b5d5894ad6243b23ecf44dd4181ef244a967ee28.1795365039.git.dmytro_prokopchuk1@epam.com>
In-Reply-To:
 <b5d5894ad6243b23ecf44dd4181ef244a967ee28.1795365039.git.dmytro_prokopchuk1@epam.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: AS2PR03MB9076:EE_|DB5PR03MB11267:EE_
x-ms-office365-filtering-correlation-id: 51d82097-863b-4653-21e7-08df4f842d01
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|7416014|1800799024|366016|23010399003|11063799006|22082099003|261009223027099003|18002099003|260925021311599003|260925021911599003|260925022911599003|10067099003|56012099006|261028144727099003|261026140227099003|261021123027099003|261021121427099003|261102123227099003|261026121527099003|261022105027099003|38070700021;
x-microsoft-antispam-message-info:
 qWfda1iul4FhUoCSG2nynGeglpV4dpNdSEVF6ThnQ0R7UVPJGGXM6UXbsQkxQX132g5pm/4i3WhmnPhfR6MD9l+/hGj1MtLMuawQzmG0oL/21SGvx0irI0H/4rnQwi/PMKPOGhgL2/bpwwOibDerdvSo5QTpzJaorda6zh0fp7yfMMxvrdKM9G8wDG+ERwnI0DIn0Ab6psh9qpzWJabKR+VPBntgXxYDsTTkXUL9UymLEkxT+rJSsLhLQiE19h6XlMzrZ7/7kMGfLDBOGOgk/TLvts+9+RbDKke0TpAdv96+bE35caCnlSeDOIRNVWfjB9StLdZf5A4j+RCgaMmRtgetK9MAgTBhpxVKd9VwNKMJ5DTWa+VkJHkdoE8D2qZqeG/dh4ymAHV6mEqEgAh7nsQ/cvtNc+L32cESavuCAabD2ePtAXdMFvN7lF8tsKJswUaIhKU/lbVrTnILvRHpo/8FuvKSex9bOoe2iwomz8ypqeuDDy1RLekjTMAF4Wa2ZUyH6Cw1N8PebbWrVcZ2ixRBP6qCce9A1xRaGhKBJgpMAXq4r2lWdnZRCz9XY3QSrIBkSWymq6btlZ3W7ZbVP7kbHZKa48K4sShAWX5fmLHII6d0NzgP5GGXxFbQtQGB413w8+Q2wKN2u4QuSAQxmxb2CJ/KhykxWAF5+Fu9sVs=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AS2PR03MB9076.eurprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(366016)(23010399003)(11063799006)(22082099003)(261009223027099003)(18002099003)(260925021311599003)(260925021911599003)(260925022911599003)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261021123027099003)(261021121427099003)(261102123227099003)(261026121527099003)(261022105027099003)(38070700021);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?STc4UkFSZXlkS2x2eVFwcGdxWE8rOUVUdCs1bEhPODRaNmdWSGhXVWFYVERU?=
 =?utf-8?B?NFcyamVzTDVwcG1acmJNY293ZGZjOHNmZkxsQTFLSkNuU3FlQ0hXbDBmRzR1?=
 =?utf-8?B?ODlKN0tlNm5LbFlKc2M3RUN0OEl3YXBySWMyZXhXYlc4b1JSaDczb1FVdUdT?=
 =?utf-8?B?NVpnL3dodzAxRmVYYkJtMWlPQ3hTczZkZ2MySjFWWjlldWsyMEpjQnFsWE90?=
 =?utf-8?B?Tm1hNnBkRWxoV1lWY2Zrc2lITnZSb3pXL2N4aXRUQXZJVzhadkJic3YzV3dH?=
 =?utf-8?B?aTRISUhFOUo1N3UyT3N6aGphQzJ4SU9PZElwNnR3blY0MDdRczc0YzMxRElK?=
 =?utf-8?B?Q1dDeDlzaGw3Rkx1WmJKSCtLSzV3NVhlaC9kTkRyUkdjbVRtUkQ4ZFcyYWxN?=
 =?utf-8?B?Wjlzb0hJTlRyaFZYZFFQRWYyeGc4K09DbTlZWHpVRFFsMy9va1BFeFZnak9o?=
 =?utf-8?B?eG9kZitzMXJ2ZXY5Z0F6WXpvWXVZY1JqT0hTbUFOWWF0NjNOQU5QOUZ5bXh2?=
 =?utf-8?B?MUFERlVlbk5UbXNJcFRMcGxEOXUvZXlnNlM5SnkwV2xrZmpRNUdyMTJmM0Zp?=
 =?utf-8?B?R0N3UjNxNTBBM1NzYWFDTGdtdVczQmh6bkRpR0IrMnBCdHo4Ris5bEwveXFx?=
 =?utf-8?B?Y05odXZNY3RQTEozY2JvQjlKSEpSU3kyOW54Z1YxVEFuUndBdVFsU3BPb0Ja?=
 =?utf-8?B?bDFSeTRWRjB1QnFTblFLRWFlZHQ5T0JRYXh1RGlBUFF0RzNDK2JSMitsdVJk?=
 =?utf-8?B?Y3BpUVNCU24rd3hDWEFicjM1aTVJbis2ZU5ER3Q4MTdEV3BuVUNBWWQ4V2NF?=
 =?utf-8?B?aVJFZ3p3clFBcjFnZUk2YVhKa2FVeFNHMDZkQWxyTy9wMXNwczJUSkoyUXZI?=
 =?utf-8?B?VGNsbDdOSzNQU1l5WHR0YVRUTzJqR2xFa01MaWlkS2Q5QmtadmZNazJ0NkxM?=
 =?utf-8?B?UGFub3NTQ1UybGsxYW15Q1ExVXRMV2dMMTNtOG1VR0RUSEx4elRUb1RwU2xY?=
 =?utf-8?B?Rm9SYlhUczZCZGppMWZXK3VqUUJ5QUhoTTJqdWFiTHFIWFdRaEpGYmp6b0kv?=
 =?utf-8?B?U2lmU21hV1FDZytCUEdZTjRYNW5vQm41V01TUjIzemp3aStKUTlRS1dWTVNE?=
 =?utf-8?B?ZFdRaHJhRVFsUU9uOTk1ZHg2eEJhTXVTMkJJTlYxdmxqMzJwc3g0b3dEbTdS?=
 =?utf-8?B?ZXBJdUk3NmIyZmpCT2F1MllBMHZPWm1aWXN0RWt5eDZoYWM5ZE9GUHdVZjI2?=
 =?utf-8?B?dVdoUzBac3NDT2twKzZUOTRGbHgxc2RoT3JxSSs2WjFSOVRrNGZBcDI0cVgx?=
 =?utf-8?B?dDBQMXRUYVZWOWZERDBCR0VpOXNkMU5URThhcHpuY1BKa2ZLRFpJTjRwNC9F?=
 =?utf-8?B?Y0tWOE5XRUxMOXBDNHJMQnh5dUJDYUpPK2dvRjF5M3BobDl0eW9DNDFwMVlR?=
 =?utf-8?B?eGFEN2tjZDZ3WnRMaTdVZGZ1d010MVM0R1ppNDduOXIzMDEwSFpIbzVwSjlj?=
 =?utf-8?B?Z3FZWVJ0ajFOS1ZNdG03Q0pWZEtWMWVkOFRSNS9OWEhrN2xuNk1YWXN1OGxx?=
 =?utf-8?B?czlzMFpOaTFjSzZkVFRKS0Rkeks2OCtJSmlRNmlGZ2xzUCtlODZyTXRmSXZE?=
 =?utf-8?B?ZTJqc2NZVmxIbFBja1lvQ3Jhb253cEJETlVqUFBEUjhEZ1ZMaFVhY1RVZW1n?=
 =?utf-8?B?bHc1K2E5RzFiampKcndqS3VZd25QdUNjTlRoR0NqYXFmMW1aeFdRKzhXSnk1?=
 =?utf-8?B?cm01TFBWTWtvNytWNXFPUmhkSzgxS09EdUw1Vi93dGRpSVhyV3Y5MUhqVUF4?=
 =?utf-8?B?bytlM2dENXN3V0hoV2xJajlYK1I3R0dSMkczenNuZmgrNmxRd096WHBlSmRm?=
 =?utf-8?B?MlB5YU5mbmlYUk5JVFpOcFpvTWJRcXZhNnR2Y0lNM3YybVFNcElIZTRrMGtz?=
 =?utf-8?B?YmE0VGdQVTdFRkNyZXRjdzRRNU9tMktpaWV0MjZSell1bEI3SzhDbnovU2FX?=
 =?utf-8?B?YXpFajRqRHpNMU5aQVNZellzQXF5RjlTeW0vYUNzU3RkVWx3dTFnajJ3aUhr?=
 =?utf-8?B?akFyZnlvZEh6RWVoZGp6aFZIUXVWVE5yazRsQjJtWW5nY2lidk9YSUdMeTA1?=
 =?utf-8?B?ajJ2YnJnWjNSTmp3RHI1SlRSemZZd2trakFMWk1SNnJZbkI2bEZ5WE5Kb0ox?=
 =?utf-8?B?MzJWdm5QYXhuS0d6bk1TZkxxT1daQnZpMnRCMVc2Ylg4NDlJemJFVG5GNmto?=
 =?utf-8?B?UzQ1NzNjaDRLT0VhVG9xSmZncFdNQ3RseW9lVm1raVpzUXd3ZExacDJSdTUx?=
 =?utf-8?B?a3dOWHdwaVZobUFNSHZuVmY3OHRJNXFMbUF1YWpwOW9wREJQYm45QT09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <0E833EAF562EED4E9316FEA54C9E0AF0@eurprd03.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AS2PR03MB9076.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 51d82097-863b-4653-21e7-08df4f842d01
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 08:22:01.3860
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: js3fP/Q0Xt8csaFJbr+Q8oKPLB1UkpiBqwy7R/tOs6VHY1ZTRO/I/1UbqdIf6obtupBhcQ2K1GsNPkDPTeAzhg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB5PR03MB11267
X-purgate-ID: tlsNG-c1860d/1796113324-CC57487B-9136D7F8/0/0
X-purgate-type: clean
X-purgate-size: 2862
X-Spam-Status: No, score=-20.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gU3VuIE5vdiAyMiwgMjAyNiBhdCA2OjUzIFBNIEVFVCwgRG15dHJvIFByb2tvcGNodWsxIHdy
b3RlOg0KPiBNSVNSQSBDIFJ1bGUgMTEuOCBzdGF0ZXM6ICJBIGNhc3Qgc2hhbGwgbm90IHJlbW92
ZSBhbnkgY29uc3Qgb3Igdm9sYXRpbGUNCj4gcXVhbGlmaWNhdGlvbiBmcm9tIHRoZSB0eXBlIHBv
aW50ZWQgdG8gYnkgYSBwb2ludGVyIi4NCj4NCj4gYWxsb2NfcGRldigpIGluaXRpYWxpemVzIHNl
ZywgYnVzIGFuZCBkZXZmbiB0aHJvdWdoIGNhc3RzIHRoYXQgcmVtb3ZlDQo+IGNvbnN0LCBiZWNh
dXNlIHRob3NlIGZpZWxkcyBhcmUgbWVtYmVycyBvZiBhIGNvbnN0IHVuaW9uLg0KPg0KPiBEcm9w
IHRoZSBjb25zdCBxdWFsaWZpZXIgYW5kIGFzc2lnbiB0aGUgd2hvbGUgU0JERiBvbmNlLiBUaGF0
IHJlbW92ZXMNCj4gdGhlIHZpb2xhdGlvbiBhbmQgcmVwbGFjZXMgdGhlIHRocmVlIGNhc3RzIHdp
dGggYSBwbGFpbiBhc3NpZ25tZW50Lg0KPg0KPiBObyBmdW5jdGlvbmFsIGNoYW5nZXMuDQo+DQo+
IFNpZ25lZC1vZmYtYnk6IERteXRybyBQcm9rb3BjaHVrIDxkbXl0cm9fcHJva29wY2h1azFAZXBh
bS5jb20+DQo+IC0tLQ0KPiBUZWN0IENJIHBpcGVsaW5lOg0KPiBodHRwczovL2dpdGxhYi5jb20v
eGVuLXByb2plY3QvcGVvcGxlL2RpbWFwcmtwNGsveGVuLy0vcGlwZWxpbmVzLzMwOTk5NTgyOTEN
Cj4NCj4gQ2hhbmdlcyBpbiB2MjoNCj4gLSBkcm9wIHRoZSBTQUYtMTUtc2FmZSBkZXZpYXRpb24N
Cj4gLSByZW1vdmUgY29uc3QgZnJvbSB0aGUgcGNpX2RldiB1bmlvbiBhbmQgYXNzaWduIHRoZSB3
aG9sZSBTQkRGDQo+DQo+IExpbmsgdG8gdjE6DQo+IGh0dHBzOi8vcGF0Y2hldy5vcmcvWGVuL2Vk
MDYzODZkZjNmNWFlNDg1YTQwOWU4YzBiZWQxMGIwMWQ3ZmQzM2QuMTc5NDk0ODA5MS5naXQuZG15
dHJvLl81RnByb2tvcGNodWsxQGVwYW0uY29tLw0KPiAtLS0NCj4gIHhlbi9kcml2ZXJzL3Bhc3N0
aHJvdWdoL3BjaS5jIHwgNCArLS0tDQo+ICB4ZW4vaW5jbHVkZS94ZW4vcGNpLmggICAgICAgICB8
IDIgKy0NCj4gIDIgZmlsZXMgY2hhbmdlZCwgMiBpbnNlcnRpb25zKCspLCA0IGRlbGV0aW9ucygt
KQ0KPg0KPiBkaWZmIC0tZ2l0IGEveGVuL2RyaXZlcnMvcGFzc3Rocm91Z2gvcGNpLmMgYi94ZW4v
ZHJpdmVycy9wYXNzdGhyb3VnaC9wY2kuYw0KPiBpbmRleCA1Nzg0NzJkMDY4Li5jYTRkNjMxZDhk
IDEwMDY0NA0KPiAtLS0gYS94ZW4vZHJpdmVycy9wYXNzdGhyb3VnaC9wY2kuYw0KPiArKysgYi94
ZW4vZHJpdmVycy9wYXNzdGhyb3VnaC9wY2kuYw0KPiBAQCAtMzI5LDkgKzMyOSw3IEBAIHN0YXRp
YyBzdHJ1Y3QgcGNpX2RldiAqYWxsb2NfcGRldihzdHJ1Y3QgcGNpX3NlZyAqcHNlZywgdTggYnVz
LCB1OCBkZXZmbikNCj4gICAgICBpZiAoICFwZGV2ICkNCj4gICAgICAgICAgcmV0dXJuIE5VTEw7
DQo+ICANCj4gLSAgICAqKHUxNiopICZwZGV2LT5zZWcgPSBwc2VnLT5ucjsNCj4gLSAgICAqKCh1
OCopICZwZGV2LT5idXMpID0gYnVzOw0KPiAtICAgICooKHU4KikgJnBkZXYtPmRldmZuKSA9IGRl
dmZuOw0KPiArICAgIHBkZXYtPnNiZGYgPSBQQ0lfU0JERihwc2VnLT5uciwgYnVzLCBkZXZmbik7
DQo+ICAgICAgcGRldi0+ZG9tYWluID0gTlVMTDsNCj4gIA0KPiAgICAgIElOSVRfTElTVF9IRUFE
KCZwZGV2LT52Zl9saXN0KTsNCj4gZGlmZiAtLWdpdCBhL3hlbi9pbmNsdWRlL3hlbi9wY2kuaCBi
L3hlbi9pbmNsdWRlL3hlbi9wY2kuaA0KPiBpbmRleCBiN2EzNTM3MWE3Li44M2NiYjk2ZGIxIDEw
MDY0NA0KPiAtLS0gYS94ZW4vaW5jbHVkZS94ZW4vcGNpLmgNCj4gKysrIGIveGVuL2luY2x1ZGUv
eGVuL3BjaS5oDQo+IEBAIC0xMDksNyArMTA5LDcgQEAgc3RydWN0IHBjaV9kZXYgew0KPiAgDQo+
ICAgICAgc3RydWN0IGRvbWFpbiAqZG9tYWluOw0KPiAgDQo+IC0gICAgY29uc3QgdW5pb24gew0K
PiArICAgIHVuaW9uIHsNCj4gICAgICAgICAgc3RydWN0IHsNCj4gICAgICAgICAgICAgIHVpbnQ4
X3QgZGV2Zm47DQo+ICAgICAgICAgICAgICB1aW50OF90IGJ1czsNCg0KUmV2aWV3ZWQtYnk6IE15
a3l0YSBQb3R1cmFpIDxteWt5dGFfcG90dXJhaUBlcGFtLmNvbT4=

