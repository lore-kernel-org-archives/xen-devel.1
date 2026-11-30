Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AA8B606A31C
	for <xen-devel@archiver.kernel.org>; Mon, 30 Nov 2026 09:37:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=vAyDNN96
Received: from list by lists.xenproject.org with outflank-mailman.1507495.1700499 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xXxpC-0003a4-WF; Mon, 30 Nov 2026 09:37:31 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1507495.1700499; Mon, 30 Nov 2026 09:37:30 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xXxpC-0003Zx-Th; Mon, 30 Nov 2026 09:37:30 +0000
Received: by outflank-mailman (input) for mailman id 1507495;
 Mon, 30 Nov 2026 09:37:30 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Oleksii_Moisieiev@epam.com>) id 1xXxpB-0003Zn-Qo
 for xen-devel@lists.xenproject.org; Mon, 30 Nov 2026 09:37:29 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xXxpA-003QtE-WD
 for xen-devel@lists.xenproject.org; Mon, 30 Nov 2026 10:37:29 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Oleksii_Moisieiev@epam.com>)
 id 6b0d43ca-8faa-0a2a0a5109dd-0a2a4507cf9e-36
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 10:37:28 +0100
Received: from [40.107.162.85]
 (helo=PA4PR04CU001.outbound.protection.outlook.com)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Oleksii_Moisieiev@epam.com>)
 id 6b0d43d8-b4ea-0a2a45070019-286ba25553ad-3
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 10:37:28 +0100
Received: from GVXPR03MB11113.eurprd03.prod.outlook.com
 (2603:10a6:150:2a9::22) by BESPR03MB911283.eurprd03.prod.outlook.com with
 HTTP via P2P; Mon, 30 Nov 2026 09:37:27 +0000
Received: from GVXPR03MB11113.eurprd03.prod.outlook.com
 ([fe80::13a1:97f6:9d2b:f8cf]) by GVXPR03MB11113.eurprd03.prod.outlook.com
 ([fe80::13a1:97f6:9d2b:f8cf%6]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 09:37:26 +0000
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
 b=cB1qQvZ7QUySLkIkqN+XBlAF05ufZNtf9yz0lO/czr8sAEKrCXYpU9gJ+PJlKSjtpNXyOX/Xs5pVdfl7Zl6gnoGOLpJK11Ejac1tLsn6VZXbIceHDIO4keTxIGAbcogYNp9gqnwKdujQZcZIiRjC8fT23/JyanVMjPITdhxJAVdE3Dzyb07MJcuJDsYTFyoMDFzVw++I6zm/EunzuS1TSzb0W8U0XlEH+6bjXmXopZkV0nqGKTQkra5z++vykBvs+kFPiGZxHQmUMSPF8geYHQmJIReekUYPmyUubPjQImA+eXEE55osVNCFNWXdKdNmyzQNDyBdjM3QrESGwJZxHQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=C2nVvtxtu3M8aMUj++9X0DPP779rDEizjwRcqnyOK4Q=;
 b=WGhpRivBvGl3KyguHeF8ybuAxOP5x0KEbYJ4wx8pRv5JU5rI5RwBB7mCwf8pR54BnNvKQVf46E77JpPgYV8hTfAOG+sh2x86o3soieo637K7/7E33RLHbITupqwz6cv7NZQVfay+UU8vmmCoeBhF0cPmTl9tmY6Zwd2pqrKaTDARYxJVoeayXll0eQIa4YTSxpvoruXXZdX8hlahWAir3r8wEJkKCLAOFKGMFN2NDDPKQPnCgg+eJwZTCG2BAYpvEJN8HUDjEKX76qNrQrQq9DtE4JP5S34n73Vtz+Fai1YMjgfrvcYHXi9CUab5jzG0eDewWc3FYzlTx2CFSy79Sw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=C2nVvtxtu3M8aMUj++9X0DPP779rDEizjwRcqnyOK4Q=;
 b=vAyDNN96PXkbSyFNGc6wONUD97P0UiYe/td/fNr2+anMnMBf1ZGYd8B4r8/TcXOXeiAkkWHWsEIXn9bfYMVAsJgU/ZdTekHoI8FO5fsA5/6HIl02Pm93h5+EECurFw+4x278n0X/MxesVC4G41VCAMu24zYWGuu6kS577eNRrmU3S5qFfWBFtSSx2ItgDMpvxPIIVe2fp4jWcdUy6lan0IybIzJLKXs2Q+7fhGrijIxL/5MTKUeF4uOQTcu+YykdvopW1EPanapExmjSxThiIc6StzSOi2GS1sphNPMAsgx4MzkMNKJ+x4qLFb4WRWYyhWKlTOxNl3hKyhextJocmQ==
From: Oleksii Moisieiev <Oleksii_Moisieiev@epam.com>
To: Anthony PERARD <anthony.perard@vates.tech>
CC: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, Andrew
 Cooper <andrew.cooper3@citrix.com>, Bertrand Marquis
	<bertrand.marquis@arm.com>, Jan Beulich <jbeulich@suse.com>, Juergen Gross
	<jgross@suse.com>, Julien Grall <julien@xen.org>, Michal Orzel
	<michal.orzel@amd.com>, =?utf-8?B?Um9nZXIgUGF1IE1vbm7DqQ==?=
	<roger.pau@citrix.com>, Stefano Stabellini <sstabellini@kernel.org>,
	Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>, Grygorii Strashko
	<grygorii_strashko@epam.com>
Subject: Re: [PATCH v16 5/6] tools/xl/libxl: wire up SCMI SMC multi-agent
 configuration
Thread-Topic: [PATCH v16 5/6] tools/xl/libxl: wire up SCMI SMC multi-agent
 configuration
Thread-Index: AQHdddiX8LH/GhthO0m5LuxgjklNCrdCJICAgARMjQA=
Date: Mon, 30 Nov 2026 09:37:26 +0000
Message-ID: <3d6855e3-8035-4804-ba50-cdc18c9b017a@epam.com>
References: <cover.1794839953.git.oleksii_moisieiev@epam.com>
 <4fedbb5bffdfe96365e530c985e89cd50b61fb5d.1794839953.git.oleksii_moisieiev@epam.com>
 <1795795096.8631fc262581453bbf619ec5b2062170.1a21dba93590004767@vates.tech>
In-Reply-To:
 <1795795096.8631fc262581453bbf619ec5b2062170.1a21dba93590004767@vates.tech>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-traffictypediagnostic: GVXPR03MB11113:EE_|BESPR03MB911283:EE_
x-ms-publictraffictype: Email
client-request-id: 0deedf53-7b3d-45c1-929f-309821a656ed
request-id: 12fd5f9b-60ba-494b-dcb4-08df4ec58b36
x-ms-office365-filtering-correlation-id: 12fd5f9b-60ba-494b-dcb4-08df4ec58b36
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|1800799024|23010399003|7416014|376014|38070700021|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261102123227099003|261021121427099003|261022105027099003|261022075727099003|18002099003|22082099003|11063799006|4143699003|6133799003;
x-microsoft-antispam-message-info:
 AJ/5kVjgyHdMlYhUHTFwljJ5bkJ13Rvd5qKbPGMa5l9Bu0QpMonwg5tab5si339XFKrWymT5n7VvpXePBC4a7NLw/sD5werzr5rvoTl8zeUex63oyyb3e0iuqOlYaDtNZUzjn+2LJC7ahesqZQN7CCeoTw/iFQ8I+iaM4A+HyzM5LjCF07BP6O16wQWKRca9h3ulI4BMI8o4J+yAiZdocgX2I09gAWYXD5wDONOxI3f/VvKAEAm2CaP/yvoYG9pylw/AalobHBzisnBOcMOaHihwlGB8GEWYC0fhvIZLQ8YU2D4e89RwicsLa3LxyKiZxgefUXaCAuo94GCfpbev8eAYXUYqhnOlGgCc0YWYt1i7emCLHsaFE950dNo3VAfI7ixr5VP5GtSp3iO/gn9ISq9JE9Bl4l7/k1+vD19+lJrE3vBZKiOJKvUM0KOtIxxe7uiLCkwnZRXYtnLec/IgaPxUiiyb7+HicNme65bCc31IoUQD5Dqs/3pWomAcFdShbBgEU8BVZhAVAtgTGkCrNeck8/Mc21AVkP0RKWRH26NAKFhospdZFMjkg34xH1j68cER0mKKJnYXaELnA38X2x0GvsS6n8iJdkPbWfi+zdGkZYdL/UKrssXBc1rrwYnO40bJGta87nRaQ1Bja+9rtzUhGjYBpdFE7D1SexhRPJaVNL4gh129d5C/xDru12tkAO8VmCierDkXL09YQhVJwm0NHr0TXh9tFGo5yAS09uA=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(7416014)(376014)(38070700021)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261102123227099003)(261021121427099003)(261022105027099003)(261022075727099003)(18002099003)(22082099003)(11063799006)(4143699003)(6133799003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?WjMyTE5OWW1OODBpdlVPT0ZpaE0wOXZTYmJIMkJlRkJadGlvN1RYK2NWQVFZ?=
 =?utf-8?B?dFJaLzJPT2FWR1phSDVxcW1LdUJ1bDRKd0tsaW1LNXRpMHhhQ3R6OVNDbVR6?=
 =?utf-8?B?bVNhUFFsSTFiN245d3MxdEJSLytZS0RMbVY0Y1VxZXIzTTYwQmIrbjVvZ2NP?=
 =?utf-8?B?a3ppMXVXSVRCaVBTNnFyUWF6M25UY1greUgyd2M4OXBWbFkwbnRtczJRRTFz?=
 =?utf-8?B?YlV4SmJIRE1jZ2hDeWp4Njc3TkZyeFpJQ3hIT0tUSFdKOWZoUllZUlltK3A0?=
 =?utf-8?B?ZzErbnRueUVERkhETXBqSG9mNWhjMlJ4ekxKZVpUNkNIakV5L3VHbHRMWURR?=
 =?utf-8?B?K3JVUUlpR0NiWk5BN1dhSW9zbEFmTzluN2J3K2llV0s3MnFKRnNNcnRjTC9J?=
 =?utf-8?B?dXVna0M4bDFsK3FBdEFUR2dJVkpPUmJyblB5ZStGZUZLYitid2hTb0ZUQ0Nr?=
 =?utf-8?B?VC9iZzJuZDFtbXdCbWNVQnFSakJYNm42cmVKWEtjdUFUT2dBak1uVVRZbXpT?=
 =?utf-8?B?Q3VnTGJvMER2cmd0N2E1bktUTkZjM0hBUTlLcGRUazY5Ymd5RWNIVXNXampE?=
 =?utf-8?B?UFBGSmRFT0JNYU1yQm52TXY0aGxFK2dIczBmeUl5bDg4OGkyc0d5cHJKUnlT?=
 =?utf-8?B?QzlTNEJaWXVhKzlaOFk5eGNaT3B3ay9RWVpqaGY4NjVRZUc3UExVKzJxbzBS?=
 =?utf-8?B?UFJSak4vbUpYeXJLZmVjTXUyTE40ZWFFZG1jTjJmdWJWKytyUXZQN1FEVFZB?=
 =?utf-8?B?b281amRjVkpDVFc4M3BBY2NGYnp6Wnl4Tzd3WmJ4YkROQ01KRkszR0JmMzN0?=
 =?utf-8?B?eU01dXE0TmdFN216WmlEUFpobXNBYzFtKy9hL0FkOWRQQXVYY2NzbjYycFps?=
 =?utf-8?B?aEZrWVo4THZhTzJwVUVveGZ4R3pzenhqaERXSVRzRzZ0NENBOGw1blp3UXpk?=
 =?utf-8?B?d0hZZmtsaXRHOTkyaVhjVEFFY3p5VVI5VUFUZldXVEZaaXJsajhhQkQ4ZnNT?=
 =?utf-8?B?a3dRZW1xVFJZMWl1U25kN1E4b21BcDloNklOR2V5WTBPczFucnNUQ05zU3A3?=
 =?utf-8?B?TzBNc0NSTW41aU5qZ2NrbDFYSGd4N3pWKzZNdmNnSzJPVmVzdlM0a2dSa1JS?=
 =?utf-8?B?cDJWNlpvWWpERld6UkhUb2I5ZWQxcjhkVll6QmZHVnpTODVPbzJRTHJhVzBx?=
 =?utf-8?B?QVRPbHN1UG9IeVNidzRpUVM0VzhYVU9CSEtZNWw1V2QydnhlMDdsK0N4ZE5k?=
 =?utf-8?B?SHkwOVVzcHVqMExiOEQyUTBUUzRIbXJFZlVIaUJCanMxRDRaNUlpZHExc3JH?=
 =?utf-8?B?dzN6dWdkbFpXQVhmblVkL2xoaVVzTWNzWUYwTXlGcmwyQVROaDJCMDdMb1Mz?=
 =?utf-8?B?V1N4TmxHTzBZQWlIWkpkK3l1WVQrVk1BRlI5QzRCQm5uRkcyNlkrbFdaVU1y?=
 =?utf-8?B?N0c0ZXlKUU91V2tkNlM3SDhxOGhXV05VVC9UWFViRGZ3cTlVckFoaFQzd0xx?=
 =?utf-8?B?K1J2Z1pIUWFDckJxUk1MQ0hwdjdxV05qNUNRTGx6UDgzcVVHVWdVU2RWeU5I?=
 =?utf-8?B?SkdURjFYLys2b3VicWNxV0daa0pqdENOT0lDeXlRR05mTnNLUWdSeEROTExN?=
 =?utf-8?B?bHBYSXV3U0FuL3pkV1RIMTRubWR3V256bmdJNnZWQVJPZVk5Q2lPbG1acnJY?=
 =?utf-8?B?Q0RDU0FXUk1zUmR3ZHRhTkpmemd5WHdtbFB0b203SGdoby9HQzdDMk1FaTVm?=
 =?utf-8?B?aG9WOXU0Tnk2R2dPQ2pEWVhLM3VOaSt3ZVE1RDBWQlEwbFB1TGVXTTJXejFw?=
 =?utf-8?B?UUlvNWxlUnJUNXc5VVc3bzlwd21GeCthMlJkSmdweEV6bHA2b1ZoMCtYbG1y?=
 =?utf-8?B?eDc2emhVRmFPTklCenFQR2tEaUQxOTB4SytmZUpQdmIwRTBaSEtsN25IQzY1?=
 =?utf-8?B?Mkh5dnlwd0xQQ24zMitBbHZUZHdpemhKK2RPR0VrNmFSdUI3WVN1aHR6SGI0?=
 =?utf-8?B?Y3hMc0EzZ1k2NG1mSVNORzloT3NpdlRaY0hRUDk0WnJKRSthTkMrTEE3M01T?=
 =?utf-8?B?L0ZTOXk2a0pITW5VRmIzOVlNWmNjbDdBbXVFQytSTmUzbk82dlR4RFgwQWxX?=
 =?utf-8?B?dU9wRzM2bGR1TU16NHZBaUxBc0dSK1VaYXhVQ3p1QllncHlic29ud0swMXlB?=
 =?utf-8?B?TFF5RjRPWTZiTVlLeUdyYkpGdEpWTDFmWDZ1VzhBWmlsdWJkWElJSk9ESG9i?=
 =?utf-8?B?eDIvWmYvTGVmbnFxVDBEMnRhdTVySDVUVFp4ZVJmSFViUmZRbVc4TnFyMldU?=
 =?utf-8?B?S05XNUgydkhxYzhlQmZuZ0VMdGEvYVpHQjJqemREcFEyWGsrMjlvVGg0bGVZ?=
 =?utf-8?Q?qkFnb+om/+BMO0ps=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <A5F2B7B422757F4283E7D8AFCAB527F3@eurprd03.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: GVXPR03MB11113.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 12fd5f9b-60ba-494b-dcb4-08df4ec58b36
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Nov 2026 09:37:26.0818
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: tvkJD9ABff5kOk92+IxBzOmKWp1rMnJVrIVFetBaWaW6yWaqPOGt9R+iJx26qv4UbxIQb/H9Mrwc9oV9qtCkMFE8uC8u5poLTfmlMW50bMk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BESPR03MB911283
X-purgate-ID: tlsNG-ef75cf/1796031448-36EDEAE4-73EFE950/0/0
X-purgate-type: clean
X-purgate-size: 2172
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgQW50aG9ueSwNCg0KVGhhbmsgeW91IGZvciB0aGUgcmV2aWV3Lg0KDQpPbiAyNy8xMS8yMDI2
IDE3OjU4LCBBbnRob255IFBFUkFSRCB3cm90ZToNCj4gSGkgT2xla3NpaSwNCj4NCj4+IFNlcmll
cy1jaGFuZ2VzIDEyOg0KPj4gLSByZWplY3QgYWdlbnRfaWQgaW4geGwuY2ZnIHdoZW4gdGhlIEFS
TV9TQ0kgdHlwZSBpcyBub3QNCj4+ICAgIHNjbWlfc21jX211bHRpYWdlbnQsIGluc3RlYWQgb2Yg
cGFyc2luZyBpdCBhbmQgZGlzY2FyZGluZyBpdA0KPj4gLSBwZXJmb3JtIHRoZSBjaGVjayBhZnRl
ciB0aGUgb3B0aW9uIGxvb3AsIGFzIHR5cGUgYW5kIGFnZW50X2lkIG1heSBiZQ0KPj4gICAgZ2l2
ZW4gaW4gZWl0aGVyIG9yZGVyDQo+IFRoZSBwYXRjaCBjaGFuZ2Vsb2cgY291bGQgYmUgcmVtb3Zl
ZCBmcm9tIHRoZSBjb21taXQgbWVzc2FnZSAoYW5kIG1vdmVkDQo+IGFmdGVyIHRoZSAtLS0gb24g
cmVwb3N0KS4NCg0KU29ycnkuIE1lc3NlZCB1cCB3aXRoIGZvcm1hdC4gSSB1c2UgdS1ib290IHBh
dGNoIGdlbmVyYXRvciB3aGljaCBwYXJzZXMgDQp0aGVzZSB0YWdzLg0KDQpXaWxsIGZpeCBvbiB0
aGUgcmVzcGluLg0KDQo+PiBkaWZmIC0tZ2l0IGEvdG9vbHMveGwveGxfcGFyc2UuYyBiL3Rvb2xz
L3hsL3hsX3BhcnNlLmMNCj4+IGluZGV4IDBjY2VjZTNlOGExOC4uOTdhMzVlZjE2OTg3IDEwMDY0
NA0KPj4gLS0tIGEvdG9vbHMveGwveGxfcGFyc2UuYw0KPj4gKysrIGIvdG9vbHMveGwveGxfcGFy
c2UuYw0KPj4gQEAgLTEzMDgsOSArMTMwOSwzNSBAQCBzdGF0aWMgaW50IHBhcnNlX2FybV9zY2lf
Y29uZmlnKFhMVV9Db25maWcgKmNmZywgbGlieGxfYXJtX3NjaSAqYXJtX3NjaSwNCj4+ICAgICAg
ICAgICAgICAgfQ0KPj4gICAgICAgICAgIH0NCj4+ICAgDQo+PiArICAgICAgICBpZiAoTUFUQ0hf
T1BUSU9OKCJhZ2VudF9pZCIsIHB0ciwgb3BhcmcpKSB7DQo+PiArICAgICAgICAgICAgdW5zaWdu
ZWQgbG9uZyB2YWwgPSBwYXJzZV91bG9uZyhvcGFyZyk7DQo+PiArDQo+PiArICAgICAgICAgICAg
aWYgKCB2YWwgPj0gVUlOVDhfTUFYICkgew0KPiBOaXQsIGNvZGluZyBzdHlsZTogV2UgZG9uJ3Qg
aGF2ZSBzcGFjZSB3aXRoaW4gdGhlIHBhcmVudGhlc2lzIGluDQo+IGNvbmRpdGlvbnMuDQpHb3Qg
aXQuIFRoZSBtYWluIGRyaXZlciBpcyBzdGlsbCBpbiB0aGUgcmV2aWV3IHNvIEkgdGhpbmsgSSB3
aWxsIGhhdmUgYSANCmNoYW5jZSB0byBmaXggdGhpcyBhcyB3ZWxsLg0KPg0KPiBQYXRjaCBsb29r
cyBmaW5lIHRvIG1lIGFzIGlzOg0KPg0KPiBSZXZpZXdlZC1ieTogQW50aG9ueSBQRVJBUkQgPGFu
dGhvbnkucGVyYXJkQHZhdGVzLnRlY2g+DQo+DQo+IFNvbWV0aGluZyB0byBub3QgZm9yZ2V0IG9u
IGNvbW1pdCAob3IgZXZlbiByZXNwaW4pIGlzIHRvIHJlZ2VuIHRoZSBnbw0KPiBiaW5kaW5nLCBk
dWUgdG8gdGhlIElETCBjaGFuZ2UuIChgbWFrZSAtQyB0b29scy9nb2xhbmcveGVubGlnaHQNCj4g
dHlwZXMuZ2VuLmdvIGhlbHBlcnMuZ2VuLmdvYCBpZiB5b3UgZG9uJ3QgaGF2ZSBnbyBpbnN0YWxs
ZWQgc2hvdWxkIGRvDQo+IHRoZSB0cmljaykNCj4NCj4gVGhhbmtzLA0KPg0KPg==

