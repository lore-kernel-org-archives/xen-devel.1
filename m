Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63D65606A334
	for <xen-devel@archiver.kernel.org>; Mon, 21 Dec 2026 23:53:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=Gtac75gV
Received: from list by lists.xenproject.org with outflank-mailman.1544620.1719801 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfnBo-0007eR-Ee; Mon, 21 Dec 2026 23:53:12 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1544620.1719801; Mon, 21 Dec 2026 23:53:12 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfnBo-0007eK-Bs; Mon, 21 Dec 2026 23:53:12 +0000
Received: by outflank-mailman (input) for mailman id 1544620;
 Mon, 21 Dec 2026 23:53:11 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Mykola_Kvach@epam.com>) id 1xfnBn-0007e2-1e
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 23:53:11 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfnBm-00597e-Ba
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 00:53:10 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b29bba9-2eae-0a2a0a5409dd-0a2a45048cee-6
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 00:53:10 +0100
Received: from [52.101.72.140]
 (helo=AM0PR02CU008.outbound.protection.outlook.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b29bbe5-b57f-0a2a45040019-3465488c4b4a-3
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 00:53:10 +0100
Received: from DU2PR03MB10163.eurprd03.prod.outlook.com (2603:10a6:10:49d::10)
 by VI0PR03MB11578.eurprd03.prod.outlook.com with HTTP via P2P;
 Mon, 21 Dec 2026 23:53:07 +0000
Received: from DU2PR03MB10163.eurprd03.prod.outlook.com
 ([fe80::a0a:1c5c:7a65:5d5f]) by DU2PR03MB10163.eurprd03.prod.outlook.com
 ([fe80::a0a:1c5c:7a65:5d5f%3]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 23:53:06 +0000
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
 b=qQd51ZIJRQ98QMTxZGIdx4QiWPKCLUnwyoGVFlIbyMAviwYCK03bEc2Mdz7XtLBV+O9bLCDxkNL1tntERwThc6zGwCdXGKEg3jHrT5huqUI3Bb0DiX9atApYHG27554un4KN/R6vYWz/GsUMDo7jhjtnq759RgwqEiI83WwESs3jt/LuF46vZUnEnF8DVQ4fvoH8PfJ/cVm0mKZPRwlEp/joAu1nidnZoSFVZtUWXoHCi8/2PcLDOPaxb+3rU5J133LvIUL65YYLmCK1n2uaXwsVPAPFQZuzT735/p/CysJZzBzP58hh+o3Dj477F5k0J5KDhrbsKsD4hDRl2yXxKQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hFfTjQaomMUvTXsthPUJVTuYtJeydE/KcBZbHcrW1uY=;
 b=LnGEmrL3+XMOBCs0feFBuFsAuf1uciac/HCNZKvw5qnvPOfsKvXUR2ouZZ36dlc/Y3h2jmpqmPu6SxYsru05Tuil4Ls+upYfjT9XOCPM2J+QUvl29Gp12D/bhdx7zJQPCwqfQUd0B4JdLXQR7K9J9PmjVz5d6bclMHSmPB6VAPwlSsvSHkMycmRFp+5YLMLifwlQ/PBqfVAvjPHahGThwI2bCy3tOvbuzzYk/1F/AqyEbFfXkKGIt1dtyuvn7lAk5spCHuZXRLYhDyswdV8rlDxPKBSVBxNc28p7q2cVcoQerXBNQtSKRrFcCXPsp+S8y105RRPLpNhNBdbgVqZM/w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hFfTjQaomMUvTXsthPUJVTuYtJeydE/KcBZbHcrW1uY=;
 b=Gtac75gVfMicHNjimpDGeWRCL6qsjxcr/uhr7qexSIv4aXffwkseE5LJKotC/xyzLuzKY+9gG4ed7RYHQJ+KzT5uTbs8vG+Llp6lb+ilO1VMqJ3xXYWTy8Ru6RZQjG0twM7H8i82Q/li+ddTuegrBQy2TgOgQaGMauN+gTxiknOOUD5M9yS/wQEngcxTClfwgLRlXQQYCFqRjoqcugRREYMtyL6+2VkZnVkVwhHmK8G/997gbcqSlFagtrF2XhEqPH/WRfxG+ajkgb3hZ8kK0JZGpnOG72ddwzyb3P10N8l7Fc0rZKtVq1sKOT65NTTmpvUPHqoQDA0BZCGDvEpCzg==
From: Mykola Kvach <Mykola_Kvach@epam.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Stefano Stabellini <sstabellini@kernel.org>, Julien Grall
	<julien@xen.org>, Bertrand Marquis <bertrand.marquis@arm.com>, "michal.orzel
 | Guest" <michal.orzel@amd.com>, Volodymyr Babchuk
	<Volodymyr_Babchuk@epam.com>
Subject: [PATCH 1/2] xen/arm: vgic: check pending_irqs before releasing SPIs
Thread-Topic: [PATCH 1/2] xen/arm: vgic: check pending_irqs before releasing
 SPIs
Thread-Index: AQHdkaZsS5uO6hrc2EyzFr1h2id6Qw==
Date: Mon, 21 Dec 2026 23:53:06 +0000
Message-ID: <20261221235247.136638-2-mykola_kvach@epam.com>
References: <20261221235247.136638-1-mykola_kvach@epam.com>
In-Reply-To: <20261221235247.136638-1-mykola_kvach@epam.com>
Accept-Language: en-US, uk-UA
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-traffictypediagnostic: DU2PR03MB10163:EE_|VI0PR03MB11578:EE_
x-ms-publictraffictype: Email
client-request-id: 0e6e3e9e-4129-4d1c-b88a-b1c3f306cc15
request-id: 2a340895-7c32-410b-2f32-08df5fbd8f68
x-ms-office365-filtering-correlation-id: 2a340895-7c32-410b-2f32-08df5fbd8f68
x-ld-processed: b41b72d0-4e9f-4c26-8a69-f949f367c91d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|18002099003|38070700021|22082099003|10067099003|261021121427099003|261028144727099003|261022105027099003|261026121527099003|261026140227099003|261102123227099003|56012099006|11063799006;
x-microsoft-antispam-message-info:
 ATJ6gSxT0IighAoD8zyxYNET5Vpbglndq1yCRi6yYUuzoI02MG1JdznKwuGBgjvZAnrkD0VkKYrjGUW1jt9E7p4IP3uAwNzw4ne3IObDXRk0AlCo2c6Jq7obcvQ79bt5eLAkaoJ8t/7Hd7d45r5vDHJ9WU/i/yUoF0pVPaOAENDKgCkMkC2jXRFOa2biGhbEDF8bv7IFO1Y5lr/KL70rd4snAunToAC8/gwV8XfW5hAHdOPIE6cfAoLiArBDovmzUi+IxW3rEZKSE6MLBsHLocbSke6SeqaGb5XdEuURsuaC6mmwjLay8oGP/OWjVcnrDCc4xtC7OKayKvKk36GyvBFvcieoBLC3/qyLN1WJ8/v06qXEX+N1fZ4kl2ahFMiO8oFcKVOTJzkaINsp+yi1ZeE6dpsxZPlG8wMZKOFkgzCG8XQ7Wk2wAm9uHLHcpiOTzgidHhSAlEydTwZIFXVIBwBVdfEkw4xWk8BSYwhaqns25Ub6yxi7zJOSrE9hZL3cuwXISHi7YshcZP9qOh1RKokLikMvT2j3TMYu8AmHVJ7EgPnuLJd74rwyqe31+IaRG2tZabZDAkpR1NA/p0j+iA01MsDr4dPAnyYEm4qB2th9NlYEOZxt9OWnzchQgnac8UsGNHrCyL6KH5l7s6xgZzqLhaSsEUvmiCebTgjyQqsTs0K3FaiT2L5G6cmwqsliFgWCvCEnTUYmg+RZDYIqMuuJzHWjkg9ko2DaBXewVI8=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(18002099003)(38070700021)(22082099003)(10067099003)(261021121427099003)(261028144727099003)(261022105027099003)(261026121527099003)(261026140227099003)(261102123227099003)(56012099006)(11063799006);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?RkxJT2w0YkppSWFFK0RmOCs2U0V1bmVmK3RNUFRrWWZlaVJrSHJjMnNteEY0?=
 =?utf-8?B?bHR4QXA2WDVkVksyVFgxZDVzWmdzQ3JPci9UdjFpd1FqVytQNUdLRmpUYWdN?=
 =?utf-8?B?WW5mTzFZa1pSQlJ0eGRjdUs0MGJxN01lMHNTMEh4R09EbVYwZVdVWWpDNmIy?=
 =?utf-8?B?R0hDQXNnNldXWElUYnRvOFpQNWJvRW5BYlFIdUJnUExKUjM4eHhScjlVMnAr?=
 =?utf-8?B?R1E1UFFFTmh4L3lSNit2eEFCZ3FRKytCVXBTVFZkWXNjZldCOXkxQ1ZIWWVW?=
 =?utf-8?B?NGdwS3F2VUltSUtkRFdaeTlnK3NXTHQ1d0JmQ2VxVDNYd1RpckVuL1d4eE1N?=
 =?utf-8?B?YjJQcHVicWtVWGJNazcyYU5DanpFNjFGYXRNcGtoR0gzVEhQSTZVTzlZU0xo?=
 =?utf-8?B?Z3Z1RmNxcm8yRW1ON01BaHlEQlBsTTNrdGpTN0V0MVNxRWVveHhXREd3VEtz?=
 =?utf-8?B?NnVVaFRTcStUamFCcWx0YlJ1UklvN2pzakdJWnFzSGVzMlUyUlJwYllnb1Jw?=
 =?utf-8?B?OVhCakZLUXlBeG9mZTVvOWxXL1duTlVLclQ4cTZTUjU0S1VJaDJFN0Ira3Qy?=
 =?utf-8?B?RzFDc1VhUkdVME5oRUx6WVN3bmw1SUViWkttcmVpSTZyd3VJZmFLcDJseWVG?=
 =?utf-8?B?VWUzN2hpcmt2bUlHMEhpYnUrWGJtV0U5TVE1WnZRUk1iL3lHLzQ4NDdlbEk5?=
 =?utf-8?B?VFZIT3B3a0lsakF5ZkU2V0hwUEZTL2V1ZHpxRWY5M3ZRUWxTOWlaSXNyVEJk?=
 =?utf-8?B?L2l1Z1RzYk9xTjZUVmNzZXJnUjJ5RU42Y1FUMWNRYVlDd1V0Q1JtYzdFRXBx?=
 =?utf-8?B?d1cvTWtSUDFrVVcyVGVjOFN0K3NrRHlzU3FIQUtjcnhNcGwxT0ZnY0FFYm82?=
 =?utf-8?B?UWFPYVc0Mk1pajhFcXNoTXozVGRuVjlKZjJmbEtkWms4YUs4RkJkbkJBUEhz?=
 =?utf-8?B?ZldjZ0NwaE9LZ0E1SlRleCswMUtwOWc0TVdPQ0MrMXppRW9GUTg2WjUwbTBL?=
 =?utf-8?B?UUhRZjRRQkxUQzBpemdtYWtTaFduSTdqNzlwZHpKc2p1V0VGOWw1TG5zcmhP?=
 =?utf-8?B?c3ZHR1BkaDZ4UVFoK0laTG8ra2JLRXdlTFA0RlJHZ0trRWNjSTl1MC8vcCti?=
 =?utf-8?B?WFNVUnNwL1B5aEc5Nkt0NVpZVmNsUUpQMlpSalA4R2tRZ2xFOEJQbFU0SVVC?=
 =?utf-8?B?YkhhQ2FlYnNZZjdKTkdxRFBGdko1R3hsVHRPaXlBNlZvbGtoVkdXemEzODE5?=
 =?utf-8?B?eVJ6U01QeWVQUDJlS1h6Q1pqNzVJRVBPcStlV1h0VlZXblZ3c2lvejI1K0Z3?=
 =?utf-8?B?MHNXV1dZTk5KRUQ2K3dzVW1xUUpmZWpqeWp5MkplZ2xhaXozdGpzbk5SeVdD?=
 =?utf-8?B?MzBKOEMwdlA3RlUxZ255b25QQXROWGZuS1ZkdDg2ZnAydFZ2N05SUVNHbWoy?=
 =?utf-8?B?dlYwc2ZHM2N3eEZ6bUZWdnFxaXJReTQzTkdYTTZsbzdldzk5aHNMYkd0T3pP?=
 =?utf-8?B?TzZMaGg5clFUbmxZbVJmRFh5UDVyQVJYQXB2UWhqTHY0a25hZHN0NFNUUmZ2?=
 =?utf-8?B?TCtQWkEvdDFFL0tieGVCZ3p4V2ZCRFBQcnRnRnlLY2ROMGxpSmRzVzBsRjh1?=
 =?utf-8?B?UGNpdG5sRncrOWVTeXBSNzF1WXVpMzRObFdqTERNYkVXbWo3S09MTFFyRWgy?=
 =?utf-8?B?bS8zWWZpb1VPdzBub3pWajJVOTUxNVZJVi9JVkFzSnE3b2VZYTRnTHBZdlZB?=
 =?utf-8?B?R3VFTXJ2THBsMkxtRTBCNlphL0g4SnRIMG5HbDBBNkwvV01qdVpjTWFzZGp1?=
 =?utf-8?B?ekNIaHRvMEh2RG9nUW1ZblFBS0Zrelp6eWh5QXE1VWNXYWY3SWdTZ0h6VG9x?=
 =?utf-8?B?ZlJpZ3pDd2FSZnRqdFVkYjVla29BeDBPWUV4T1BFRFNqdnZtSk9UVCtWOWFs?=
 =?utf-8?B?WHNSWkFsWHlCL21qOHJMSEo4em5qOG5pSFBTak5VL05MbnIwSVJoUVlkbm9I?=
 =?utf-8?B?bTdlcmJKSXVnYjduMTBUY1R5UHFqYzlZVjlGbVlRMi9LNDdqOGxaaG1vdW9x?=
 =?utf-8?B?RGFhQ1h4Mit1OXBVaFJNa050LzZBaHM0QWphUEg5d2JvVGFrU0NXNWVXQm11?=
 =?utf-8?B?T2xNQ2J5ZGxZa29hM3B5SlBCZWFOTldYTEQ4cXloNEFvd2plZVk4OTluRFRn?=
 =?utf-8?B?bXdaY3d6TmgwdkR2bW1RY2ZSRjB3SkhRTUlBY2s1emxhOTgrR3VMdlh5L29w?=
 =?utf-8?B?bVZ4bW5KVk5FenFwNUZ4NXJXRW1JTkxXUGFvc3VZemR1VmMzS1hJNjIwTmZS?=
 =?utf-8?Q?Mwi3ZohavswBHi8R1B?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DU2PR03MB10163.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2a340895-7c32-410b-2f32-08df5fbd8f68
X-MS-Exchange-CrossTenant-originalarrivaltime: 21 Dec 2026 23:53:06.6607
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: CAeTwO51jamSgZvpHWoVi3qiPWksv0Ppcz7tlnZiNi+KeK1C+Kg7gaJLltHBKmMfc9MKX3kn/sIxLdLyugCIfA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR03MB11578
X-purgate-ID: tlsNG-ebf023/1797897190-C0AD8B50-54BF9869/0/0
X-purgate-type: clean
X-purgate-size: 1778
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

V2hlbiBkb21haW5fdmdpY19pbml0KCkgZmFpbHMsIGFyY2hfZG9tYWluX2Rlc3Ryb3koKSBzdGls
bCBjYWxscw0KZG9tYWluX3ZnaWNfZnJlZSgpLg0KDQpJbiB0aGUgY2xhc3NpYyB2R0lDLCBucl9z
cGlzIChhbmQgbnJfZXNwaXMpIGFyZSBzZXQgYmVmb3JlDQpzaGFyZWRfaXJxcyBhbmQgcGVuZGlu
Z19pcnFzIGFyZSBhbGxvY2F0ZWQuIElmIGVpdGhlciBhbGxvY2F0aW9uDQpmYWlscywgcGVuZGlu
Z19pcnFzIGlzIE5VTEwsIGFuZCBkb21haW5fdmdpY19mcmVlKCkgZGVyZWZlcmVuY2VzDQphIE5V
TEwgcG9pbnRlciB3aGVuIHJlYWRpbmcgcC0+ZGVzYy4NCg0KQ2hlY2sgdGhhdCBwZW5kaW5nX2ly
cXMgaXMgbm90IE5VTEwgYmVmb3JlIHJ1bm5pbmcgdGhlIFNQSSBsb29wLg0KU3RpbGwgcnVuIHRo
ZSByZXN0IG9mIGRvbWFpbl92Z2ljX2ZyZWUoKSB0byBmcmVlIG90aGVyIG1lbW9yeS4NCg0KRml4
ZXM6IDI4ZThhZDI1YmIzZCAoInhlbi9hcm06IFJlbGVhc2UgSVJRIHJvdXRlZCB0byBhIGRvbWFp
biB3aGVuIGl0J3MgZGVzdHJveWluZyIpDQpTaWduZWQtb2ZmLWJ5OiBNeWtvbGEgS3ZhY2ggPG15
a29sYV9rdmFjaEBlcGFtLmNvbT4NCi0tLQ0KIHhlbi9hcmNoL2FybS92Z2ljLmMgfCA0ICsrKysN
CiAxIGZpbGUgY2hhbmdlZCwgNCBpbnNlcnRpb25zKCspDQoNCmRpZmYgLS1naXQgYS94ZW4vYXJj
aC9hcm0vdmdpYy5jIGIveGVuL2FyY2gvYXJtL3ZnaWMuYw0KaW5kZXggYjE1Y2UzMmFiZC4uM2Ni
NmU5MGQ0ZiAxMDA2NDQNCi0tLSBhL3hlbi9hcmNoL2FybS92Z2ljLmMNCisrKyBiL3hlbi9hcmNo
L2FybS92Z2ljLmMNCkBAIC0zODAsNiArMzgwLDkgQEAgdm9pZCBkb21haW5fdmdpY19mcmVlKHN0
cnVjdCBkb21haW4gKmQpDQogICAgIGludCBpOw0KICAgICBpbnQgcmV0Ow0KIA0KKyAgICBpZiAo
ICFkLT5hcmNoLnZnaWMucGVuZGluZ19pcnFzICkNCisgICAgICAgIGdvdG8gb3V0Ow0KKw0KICAg
ICBmb3IgKCBpID0gTlJfTE9DQUxfSVJRUzsgaSA8IHZnaWNfbnVtX2FsbG9jX2lycXMoZCk7IGkr
KyApDQogICAgIHsNCiAgICAgICAgIHN0cnVjdCBwZW5kaW5nX2lycSAqcDsNCkBAIC0zOTYsNiAr
Mzk5LDcgQEAgdm9pZCBkb21haW5fdmdpY19mcmVlKHN0cnVjdCBkb21haW4gKmQpDQogICAgICAg
ICB9DQogICAgIH0NCiANCisgb3V0Og0KICAgICBpZiAoIGQtPmFyY2gudmdpYy5oYW5kbGVyICkN
CiAgICAgICAgIGQtPmFyY2gudmdpYy5oYW5kbGVyLT5kb21haW5fZnJlZShkKTsNCiAgICAgeGZy
ZWUoZC0+YXJjaC52Z2ljLnNoYXJlZF9pcnFzKTsNCi0tIA0KMi41My4wDQo=

