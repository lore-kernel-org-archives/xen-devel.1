Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C53E6606A322
	for <xen-devel@archiver.kernel.org>; Thu,  3 Dec 2026 23:25:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=eEW/qhIM
Received: from list by lists.xenproject.org with outflank-mailman.1513336.1705005 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZGBC-00065J-ET; Thu, 03 Dec 2026 23:25:34 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1513336.1705005; Thu, 03 Dec 2026 23:25:34 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZGBC-00065C-BL; Thu, 03 Dec 2026 23:25:34 +0000
Received: by outflank-mailman (input) for mailman id 1513336;
 Thu, 03 Dec 2026 23:25:33 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Mykola_Kvach@epam.com>) id 1xZGBA-000656-Uo
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 23:25:33 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZGBA-0055hE-BP
 for xen-devel@lists.xenproject.org; Fri, 04 Dec 2026 00:25:32 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b11fa2a-e002-0a2a0a5209dd-0a2a4506d3a6-30
 for <xen-devel@lists.xenproject.org>; Fri, 04 Dec 2026 00:25:32 +0100
Received: from [52.101.72.121]
 (helo=AM0PR02CU008.outbound.protection.outlook.com)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b11fa6c-195a-0a2a45060019-34654879bf9a-3
 for <xen-devel@lists.xenproject.org>; Fri, 04 Dec 2026 00:25:32 +0100
Received: from DB3PR0302MB9208.eurprd03.prod.outlook.com
 (2603:10a6:10:430::13) by AS2PR03MB10057.eurprd03.prod.outlook.com
 (2603:10a6:20b:64b::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 23:25:29 +0000
Received: from DB3PR0302MB9208.eurprd03.prod.outlook.com
 ([fe80::f257:38e:c0af:df28]) by DB3PR0302MB9208.eurprd03.prod.outlook.com
 ([fe80::f257:38e:c0af:df28%5]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 23:25:29 +0000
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
 b=HchaqH5KFGPByuNzqhE2XqsBLxCHrmZcZWixx44lSMRmjMkRCujowMkJo1cO2VQCBRYdLj1GNzZ/bhGisiaaR3YOxVTUpWh68scaeBsRpVCDWBwpbJGl7caBLT9RfzodDtpEIX8LnVDzdi6sgG9C5qgjVfSNlCLsOukOBjfw+SGf6EBl1Qi5QRrUikswJUUAcaxLnM7kEhaFH/Lg7jPqK3j/N5F99+XpC5zW2jwQVX+Vymdig93okf2SDuSFoIM7O/0iYrBep9gxDnO9cRZMn6VJxJa2AVnlGpN3q7L1JcvZv/WXXa9xR/xHUUbzvIYHaRnsEoq8fDa24/9HVY9v5A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cPpmYS1hZvO/e+jOwDR72hXbZKxWKNMxtmhVuB+F45U=;
 b=bYY1yR8X/SawRqSQ2VghTD26O0feSvSq5kNBkgQj34Y+sOUInBZa1Z6ioNmWDxVpqumqZwUcZ0CtY0er+8funkHJXJliJOKD5PxLK5pKrwKt3w21/cixe5r9wrQfwz0OYVfrXisKmCu1qEq9fXjOA7z3c56rmmAIr/KF8cX4SUHXxwb6xVHXH/rRfU0n4pMmuvwFpvLE5JFvFxMIsT/3OmDshc+9RuDmscjNUmbmCPrN1oYomTr9KzK2HHwcdRtlKfeektBUitSvwCikYweegFweD1wx/1NSoRu4K244VPNRPzQoioAUt4FevaNvDz24xAbFVuVn7aXUPZOsGXaqCw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cPpmYS1hZvO/e+jOwDR72hXbZKxWKNMxtmhVuB+F45U=;
 b=eEW/qhIMvzbjTFyjWWbf1FOaSRGoMMn04fT0r/9OMBg8s3evfkc/piYfbauJYJFIco9tkv1kfx+ZZxdLralq+BaWr4ZKWRUqw9ZEi7duni7fmDZAr4Tcnm60lzQG45R5sROrDeW/N+hqU6O/YvD7Hm3i3LuH3/b4qDgfW5hAwoc0rbHKLIW4Apcxqmcztf38DVs3VER6CWR8ijy1pVFZX5aMXA7y7Sx2fnQvmxWiwFAk2Z4sciqfS/Xxk/JBdG/QZ4/84PYinnYAgxgBGW7NNu60aAlvXnuIGFVa5DptTY4DpuDf8zWEEkhJkjKzqdaldaDYfUbw6kVSDz+zVfGCMA==
From: Mykola Kvach <Mykola_Kvach@epam.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Stefano Stabellini <sstabellini@kernel.org>, Julien Grall
	<julien@xen.org>, Bertrand Marquis <bertrand.marquis@arm.com>, Michal Orzel
	<michal.orzel@amd.com>, Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>,
	Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Subject: [PATCH v2] xen/arm: ignore spurious interrupts from virtual timer
Thread-Topic: [PATCH v2] xen/arm: ignore spurious interrupts from virtual
 timer
Thread-Index: AQHdg32VNG8X8a0O80ublMNQ92xg0Q==
Date: Thu, 3 Dec 2026 23:25:29 +0000
Message-ID: <20261203232413.168135-1-mykola_kvach@epam.com>
Accept-Language: en-US, uk-UA
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DB3PR0302MB9208:EE_|AS2PR03MB10057:EE_
x-ms-office365-filtering-correlation-id: dae3fad7-559a-497e-bba5-08df5194b80f
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|261026121527099003|261102123227099003|261026140227099003|261028144727099003|261022105027099003|261022075727099003|261021123027099003|38070700021|11063799006|261021121427099003|56012099006|10067099003|261009223027099003|18002099003|6133799003|3023799007;
x-microsoft-antispam-message-info:
 rdE0inZtBjXpiPKK0c5fh5TL6zkpUhq9Peg/zAc17D9rQnx43c+8+h2duYKrele0R02TgBG7nYeaEk1o60c6tblvD3Mk0EqBmChIsy/hFTwvLO/hr0JAQMeCKmrP69nsBJvzMYZwLOIa7Y7v9/TE8hxP0H6I9hJ8MebAh/BtpDIqG206C0wp+uf6WCOqIPVjk/rVSN4FucaO6wkxQqdWcVF+2AmZf9idAJThUOxlilz1wLLMG1BjyqyHlrbN3ZLtIEEKFcyh5Cm/nomNgYk80vOmLGA156fZ+Mtyt+DtcbMBN6R5ucDhPwBaje3Ygc177eghzp2kzb3C0rt7hPHJNulSOzNzX9mGYlk4brRHknqyJvCuiNXRFaL3t7ziV3pj+VHE2P+aNGP9iBobnpYIQKpNABj1ZZjT2srKv0QcbnKuXh84ahNDRnfmcplh9H/c98IzVB5/fkdnqhtNFlhA1pNo05TucX5XQluXGpSM7q3lrZYIobYm82a+6oO9r5dQiFCd7BXj1aebfNDBc/LDfHpbFb7mNZ/kuDuJ+tbp87QTEX4nj6ShHQzOYcUVhy84pvnnqSB6dMZNNx96NC3m9LV1+d8uvvG0SuVCc7OCA8TM0wtmQc/ONo+bH6+U+tja1pe95XSjk/vKLi5H5SNp7i53YEo7LSDZnfmTKLIaXW9fs8YPxA93FaKLdlc125iIlRObrfbaxIeKvUhRJvf6rQBqj9OsN8dFUddcauE0x00=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DB3PR0302MB9208.eurprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(261026121527099003)(261102123227099003)(261026140227099003)(261028144727099003)(261022105027099003)(261022075727099003)(261021123027099003)(38070700021)(11063799006)(261021121427099003)(56012099006)(10067099003)(261009223027099003)(18002099003)(6133799003)(3023799007);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?THAzV1duZHV2QjRxKzZkZzlHNUJ3M3hCZEdYaE1JUjdJUmFOcU1jcHRNQkY3?=
 =?utf-8?B?SkxzM1BWcHJkTElqLzh1NkRVNndCSWplNTBLdEVpSVFQZW1oOGViOU5sT2tY?=
 =?utf-8?B?S1BWdjVpbTVISG1ROW0zeEhsUUtPb3cxS1B2WEp6MVNYem5ZMllEVkNDS0dZ?=
 =?utf-8?B?bmw3emdlK210R1VDK2pWVGZ6bnY5VHE4RW5OVW1Ka1lOY2Z1RHVOUjdYTVpM?=
 =?utf-8?B?YXg0NUg2OVN2bm5HQVpDa1AxVXQrTWN1VVVkTjh0MlFVdC9JZWQvUFZjVHRP?=
 =?utf-8?B?dUF2aTYxdW8xY2YrS3FXU1VJVDdHUE9VMUZvdXEzSW1iSytuZWFzR0lkTm1q?=
 =?utf-8?B?OEF0VGZUdVVWbDJobmxvQkVweE5vMmtFWjNBZWVWdjBMMXdXSFdGMW5IRzJY?=
 =?utf-8?B?UzhvUkJDQ09Gd2pRMGlXdjU1cnpsL21kUmpWUlBxT0N2S0VEK3g4cnRBcWpD?=
 =?utf-8?B?bm4vbysxV3owSjZpSE1UQW5NVFdkT0xCT3JwZXlHbVpZc2d0OUJZdmMzTi8v?=
 =?utf-8?B?cXMvcXNoS1RwY3dsT0VBNThMTzArZTcveHBTYVVEaXhuN280TXZvNkh4SmJo?=
 =?utf-8?B?MzNoNkloOGh3dEN1SUhuSTFLQVJIQ0xyMUlsc2tzRGxQU0FiVVNVR2JLZmdp?=
 =?utf-8?B?WmhqTFJzd1dOOWdENitjNU9meUQzWXcwZ21oN2dpYktmWUpxdCtBak1mcGE3?=
 =?utf-8?B?eGcxVDQxTm9hMlFIcW1MamJGWGdvb1A4T0xWWngzRVJzSXVtQy9DVXJoQ3pn?=
 =?utf-8?B?ZEt1Sk9HOWp6dVlnZ0NKeTBiZ0RBNjNVVVRkSy9DU001MUE3c05QQnJFaVBI?=
 =?utf-8?B?OEZlQUhhOTlsTjJ0VjhHZVpiMlVta0VGTjBwNmFVUW50anRKNEkzTE9ZdFFt?=
 =?utf-8?B?TUk0WTNYVTdTWFErZTIxczQ4YXI3Sm43eGpRS1VpVlpKSDR6aGY1em4zRjNO?=
 =?utf-8?B?bktyd3I4WlE5Tk1PaDE3S2cvK01WNHRCK1RqSzAwcld4Z2ZXbVRZeGo5WkhY?=
 =?utf-8?B?L25lVUx2Wk1DdHJ0N2NzbS96YVRmNTljdEVjRjFIazk3MW8xTDEranBocE9z?=
 =?utf-8?B?RkZFa2NDQmhFaUZCQXFEM1VOa014cGMxbWxSYjRDY3JkWHZ1VlA1OWVkdDJm?=
 =?utf-8?B?Qm5NZkUrOHVBeitrelVOWHprSzh1MkhUbytsdEtIWVhwM25DUm1xQUgzSU9V?=
 =?utf-8?B?RDZJOFBnd211S3FoVWhNcGtKbk04UnB1NjNILzVCWWFMdzJybmFGRUhmVmVX?=
 =?utf-8?B?SmZvbUlGaFBLVVB4dlJJVngrbm1ueVNtMXNtcVhNc2FsQy9hVG1RSkpTa0dq?=
 =?utf-8?B?eVRLU2d3elZieE4rRjc1bHlldytMNFpyTys5dEFIRG1zTG9HdTBCRVp1Umc1?=
 =?utf-8?B?UURkK0JPendONVdqam50QkpiSjJQaFpwTWl3ZVIrUEw5U0t2M1dkK3VYRW1t?=
 =?utf-8?B?ODZWT1J5WHBBYWlsbmgwaUJVQ1JlOE9EMDZLUm4ybkh3ZitTLzd0ZThnTlMx?=
 =?utf-8?B?WnpRa3Y4eXY5TmZSK0p5amNsUTVQWVBIeEI4Q1labXVMODhlV2dMZ0E5MDli?=
 =?utf-8?B?RkY4YlAwR2lhZkVTRW93ZXprVHM4UnhIYU00aDNXclZHeC91cWVxQ2tHYmFI?=
 =?utf-8?B?aGRneWI2Q3d5MndUOEZwSXVmTFV2QjI1N3JXNjZSaHV0bWo5ZVlQenlXK1RF?=
 =?utf-8?B?VW02blFEZGRhd0pJUDBOb2VQN1lPSDIzOW9Hc2FjVk15dzlDQ2dvV0ZRbWQ5?=
 =?utf-8?B?dms3OUh4a0dUNVplaFRqa20zKzk0S240aSt6NGplb2d2cVgxWEVnYklSN3pF?=
 =?utf-8?B?R1BFTHZwcjZDdTNGMWpucjVDMW82QjR6ZXBXZ2pLU3kwRWxkS1lkUXRXRVZY?=
 =?utf-8?B?Q3k1L1BLQUVETG8vUUVySm9WMXNmUm1TOSt2Y0NKcTVLS29oVzdHVGdFMzVO?=
 =?utf-8?B?MitZN3NId0VEVzlqVllvN3dFSmZPNm9EdU9LN1IzQTNpZVI0VTU4R1FrZ21B?=
 =?utf-8?B?VFJJekN5WHBKWFd3QmplSHliNlJtK0puL0Q1UTVYZUQvcWVYN0g1Q1QzY2tF?=
 =?utf-8?B?SnBPZUZhRjQ3dmhCdjNsZFFQbDRETkhyVVRFNGEySGtxaFl6RnJxTFZYekJv?=
 =?utf-8?B?bzJQMmpucjUza1hlSTRWQkR2L0k3cHZVWFkzNlU1M2c4NGJ6aEJGUXJwOWNv?=
 =?utf-8?B?OHFiSyt3bGEzcklFUkJKM0g1bUw4NHhRVjU4akhFYy9PRE9halE3QkRSYTlD?=
 =?utf-8?B?ZG5kdGJvMUZmdmZ4WUUybUpDTTUxMDlWVWkyTGJhSjVxNWdiUkhNMmU5QXZO?=
 =?utf-8?Q?5XyMcte1AoH7bREF21?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DB3PR0302MB9208.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: dae3fad7-559a-497e-bba5-08df5194b80f
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 23:25:29.4370
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: QM0ybk/5u3L7xE/W1puYiEhRDsvtMa5l6ML0TYuM3ZgvbW0MXnaIGrz5bc94iNwnwT9Grg5QgNfvQlbL0ZygAw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS2PR03MB10057
X-purgate-ID: tlsNG-16d1c6/1796340332-1FCCD77B-93C7AB84/0/0
X-purgate-type: clean
X-purgate-size: 4780
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SWYgdGhlIHZpcnR1YWwgdGltZXIgSVJRIGZpcmVzIGJ1dCB0aGUgdGltZXIgaXMgbm90IHBlbmRp
bmcgKHRoZSBJU1RBVFVTDQpiaXQgaW4gQ05UVl9DVExfRUwwIGlzIGNsZWFyKSwgWGVuIG1hc2tz
IHRoZSB0aW1lciBhbmQgaW5qZWN0cyB0aGUgSVJRDQppbnRvIHRoZSBndWVzdC4gTGludXggdW5t
YXNrcyB0aGUgdGltZXIgd2hlbiBpdCBwcm9ncmFtcyBhIG5ldyBDVkFMLg0KSWYgSVNUQVRVUyBp
cyBjbGVhciwgaXRzIHRpbWVyIElSUSBoYW5kbGVyIHNraXBzIHRoZSBjbG9jayBldmVudCBoYW5k
bGVyLg0KVGhlIHRpbWVyIGNhbiBzdGF5IG1hc2tlZCBhbmQgdGhlIGd1ZXN0IGNhbiBtaXNzIHRo
ZSBuZXh0IHRpbWVyIElSUS4NCg0KVGhpcyBwYXRjaCBtaXJyb3JzIHRoZSBMaW51eCBhcm0gZ2Vu
ZXJpYyB0aW1lciBoYW5kbGVyOiBpZiB0aGUgaW50ZXJydXB0DQpmaXJlcyBidXQgdGhlIHBlbmRp
bmcgYml0IGlzIG5vdCBzZXQsIHRyZWF0IGl0IGFzIHNwdXJpb3VzIGFuZCBpZ25vcmUgaXQuDQoN
ClRoaXMgaXNzdWUgaXMgcmVwcm9kdWNpYmxlIHVuZGVyIGhlYXZ5IGxvYWQgb24gdGhlIFItQ2Fy
IFg1SCBib2FyZA0KKENvcnRleC1BNzIwQUUgcjBwMCkuDQoNCkFkZCBhIHBlcmZvcm1hbmNlIGNv
dW50ZXIgZm9yIHZpcnR1YWwgdGltZXIgSVJRcyBpZ25vcmVkIGJ5IHRoaXMgY2hlY2suDQoNCkZp
eGVzOiBiNzY1Y2FmNTEwMWEgKCJ4ZW4vYXJtOiBzdXBwb3J0IHRoZSBBUk0gZ2VuZXJpYyB2aXJ0
dWFsIHRpbWVyIikNClNpZ25lZC1vZmYtYnk6IE15a29sYSBLdmFjaCA8bXlrb2xhX2t2YWNoQGVw
YW0uY29tPg0KUmV2aWV3ZWQtYnk6IFZvbG9keW15ciBCYWJjaHVrIDx2b2xvZHlteXJfYmFiY2h1
a0BlcGFtLmNvbT4NCi0tLQ0KQ2hhbmdlcyBpbiB2MjoNCi0gU2F5ICJJU1RBVFVTIGJpdCBjbGVh
ciIgaW4gdGhlIGNvbW1pdCBtZXNzYWdlIChKdWxpZW4sIE1pY2hhbCkuDQotIEFkZCB0aGUgRml4
ZXMgdGFnIGFuZCBhIGNvbW1lbnQgaW4gdnRpbWVyX2ludGVycnVwdCgpIChNaWNoYWwpLg0KLSBO
byBmdW5jdGlvbmFsIGNoYW5nZSwgc28ga2VlcCBWb2xvZHlteXIncyBSZXZpZXdlZC1ieS4NCi0t
LQ0KIHhlbi9hcmNoL2FybS9pbmNsdWRlL2FzbS9wZXJmY19kZWZuLmggfCAgNyArKysrLS0tDQog
eGVuL2FyY2gvYXJtL3RpbWUuYyAgICAgICAgICAgICAgICAgICB8IDE2ICsrKysrKysrKysrKysr
Ky0NCiAyIGZpbGVzIGNoYW5nZWQsIDE5IGluc2VydGlvbnMoKyksIDQgZGVsZXRpb25zKC0pDQoN
CmRpZmYgLS1naXQgYS94ZW4vYXJjaC9hcm0vaW5jbHVkZS9hc20vcGVyZmNfZGVmbi5oIGIveGVu
L2FyY2gvYXJtL2luY2x1ZGUvYXNtL3BlcmZjX2RlZm4uaA0KaW5kZXggOGRmY2FjN2UzYi4uNTBk
ZWYyNzlmYSAxMDA2NDQNCi0tLSBhL3hlbi9hcmNoL2FybS9pbmNsdWRlL2FzbS9wZXJmY19kZWZu
LmgNCisrKyBiL3hlbi9hcmNoL2FybS9pbmNsdWRlL2FzbS9wZXJmY19kZWZuLmgNCkBAIC03MCw5
ICs3MCwxMCBAQCBQRVJGQ09VTlRFUihwcGlzLCAgICAgICAgICAgICAgICAgIiNQUElzIikNCiBQ
RVJGQ09VTlRFUihzcGlzLCAgICAgICAgICAgICAgICAgIiNTUElzIikNCiBQRVJGQ09VTlRFUihn
dWVzdF9pcnFzLCAgICAgICAgICAgIiNHVUVTVC1JUlFTIikNCiANCi1QRVJGQ09VTlRFUihoeXBf
dGltZXJfaXJxcywgICAiSHlwZXJ2aXNvciB0aW1lciBpbnRlcnJ1cHRzIikNCi1QRVJGQ09VTlRF
Uih2aXJ0X3RpbWVyX2lycXMsICAiVmlydHVhbCB0aW1lciBpbnRlcnJ1cHRzIikNCi1QRVJGQ09V
TlRFUihtYWludGVuYW5jZV9pcnFzLCAiTWFpbnRlbmFuY2UgaW50ZXJydXB0cyIpDQorUEVSRkNP
VU5URVIoaHlwX3RpbWVyX2lycXMsICAgICAgICAgICAgICJIeXBlcnZpc29yIHRpbWVyIGludGVy
cnVwdHMiKQ0KK1BFUkZDT1VOVEVSKHZpcnRfdGltZXJfaXJxcywgICAgICAgICAgICAiVmlydHVh
bCB0aW1lciBpbnRlcnJ1cHRzIikNCitQRVJGQ09VTlRFUih2aXJ0X3RpbWVyX3NwdXJpb3VzX2ly
cXMsICAgIlZpcnR1YWwgdGltZXIgc3B1cmlvdXMgaW50ZXJydXB0cyIpDQorUEVSRkNPVU5URVIo
bWFpbnRlbmFuY2VfaXJxcywgICAgICAgICAgICJNYWludGVuYW5jZSBpbnRlcnJ1cHRzIikNCiAN
CiBQRVJGQ09VTlRFUihhdG9taWNzX2d1ZXN0LCAgICAiYXRvbWljczogZ3Vlc3QgYWNjZXNzIikN
CiBQRVJGQ09VTlRFUihhdG9taWNzX2d1ZXN0X3BhdXNlZCwgICAiYXRvbWljczogZ3Vlc3QgcGF1
c2VkIikNCmRpZmYgLS1naXQgYS94ZW4vYXJjaC9hcm0vdGltZS5jIGIveGVuL2FyY2gvYXJtL3Rp
bWUuYw0KaW5kZXggMjk1YWZhNjg1YS4uYmU1MmIyNGM2NyAxMDA2NDQNCi0tLSBhL3hlbi9hcmNo
L2FybS90aW1lLmMNCisrKyBiL3hlbi9hcmNoL2FybS90aW1lLmMNCkBAIC0yNjIsNiArMjYyLDgg
QEAgc3RhdGljIHZvaWQgaHRpbWVyX2ludGVycnVwdChpbnQgaXJxLCB2b2lkICpkZXZfaWQpDQog
DQogc3RhdGljIHZvaWQgdnRpbWVyX2ludGVycnVwdChpbnQgaXJxLCB2b2lkICpkZXZfaWQpDQog
ew0KKyAgICByZWdpc3Rlcl90IGN0bDsNCisNCiAgICAgLyoNCiAgICAgICogRWRnZS10cmlnZ2Vy
ZWQgaW50ZXJydXB0cyBjYW4gYmUgdXNlZCBmb3IgdGhlIHZpcnR1YWwgdGltZXIuIEV2ZW4NCiAg
ICAgICogaWYgdGhlIHRpbWVyIG91dHB1dCBzaWduYWwgaXMgbWFza2VkIGluIHRoZSBjb250ZXh0
IHN3aXRjaCwgdGhlDQpAQCAtMjc1LDkgKzI3NywyMSBAQCBzdGF0aWMgdm9pZCB2dGltZXJfaW50
ZXJydXB0KGludCBpcnEsIHZvaWQgKmRldl9pZCkNCiAgICAgaWYgKCB1bmxpa2VseShpc19pZGxl
X3ZjcHUoY3VycmVudCkpICkNCiAgICAgICAgIHJldHVybjsNCiANCisgICAgY3RsID0gUkVBRF9T
WVNSRUcoQ05UVl9DVExfRUwwKTsNCisNCisgICAgLyoNCisgICAgICogSWYgSVNUQVRVUyBpcyBj
bGVhciwgZG8gbm90IG1hc2sgdGhlIHRpbWVyIG9yIGluamVjdCB0aGUgdklSUS4NCisgICAgICog
QSBndWVzdCB0aGF0IGlnbm9yZXMgdGhlIElSUSBtYXkgbGVhdmUgdGhlIHRpbWVyIG1hc2tlZC4N
CisgICAgICovDQorICAgIGlmICggdW5saWtlbHkoIShjdGwgJiBDTlR4X0NUTF9QRU5ESU5HKSkg
KQ0KKyAgICB7DQorICAgICAgICBwZXJmY19pbmNyKHZpcnRfdGltZXJfc3B1cmlvdXNfaXJxcyk7
DQorICAgICAgICByZXR1cm47DQorICAgIH0NCisNCiAgICAgcGVyZmNfaW5jcih2aXJ0X3RpbWVy
X2lycXMpOw0KIA0KLSAgICBjdXJyZW50LT5hcmNoLnZpcnRfdGltZXIuY3RsID0gUkVBRF9TWVNS
RUcoQ05UVl9DVExfRUwwKTsNCisgICAgY3VycmVudC0+YXJjaC52aXJ0X3RpbWVyLmN0bCA9IGN0
bDsNCiAgICAgV1JJVEVfU1lTUkVHKGN1cnJlbnQtPmFyY2gudmlydF90aW1lci5jdGwgfCBDTlR4
X0NUTF9NQVNLLCBDTlRWX0NUTF9FTDApOw0KICAgICB2Z2ljX2luamVjdF9pcnEoY3VycmVudC0+
ZG9tYWluLCBjdXJyZW50LCBjdXJyZW50LT5hcmNoLnZpcnRfdGltZXIuaXJxLCB0cnVlKTsNCiB9
DQotLSANCjIuNTMuMA0K

