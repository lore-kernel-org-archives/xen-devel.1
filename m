Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E149C606A31F
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 20:05:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=XQfDJv/s
Received: from list by lists.xenproject.org with outflank-mailman.1530711.1713391 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdCIb-00079e-TX; Mon, 14 Dec 2026 20:05:29 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1530711.1713391; Mon, 14 Dec 2026 20:05:29 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdCIa-00076c-W9; Mon, 14 Dec 2026 20:05:29 +0000
Received: by outflank-mailman (input) for mailman id 1530711;
 Mon, 14 Dec 2026 20:05:24 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <dmytro_prokopchuk1@epam.com>) id 1xdCIV-0005xn-Jz
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 20:05:23 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdCIU-003mAz-W4
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 21:05:23 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <dmytro_prokopchuk1@epam.com>)
 id 6b204bfc-2eae-0a2a0a5409dd-0a2a4502d7c2-14
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 21:05:22 +0100
Received: from [40.107.130.79]
 (helo=MRWPR03CU001.outbound.protection.outlook.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <dmytro_prokopchuk1@epam.com>)
 id 6b204c02-4900-0a2a45020019-286b824f7d59-4
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 21:05:22 +0100
Received: from AM9PR03MB7526.eurprd03.prod.outlook.com (2603:10a6:20b:3de::17)
 by DBBPR03MB6827.eurprd03.prod.outlook.com with HTTP via P2P;
 Mon, 14 Dec 2026 20:05:20 +0000
Received: from AM9PR03MB7526.eurprd03.prod.outlook.com
 ([fe80::904d:5820:80e1:41ba]) by AM9PR03MB7526.eurprd03.prod.outlook.com
 ([fe80::904d:5820:80e1:41ba%3]) with mapi id 15.21.0709.015; Mon, 14 Dec 2026
 20:05:20 +0000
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
 b=iZZi+ydG6dLsKecxISA+cklSMVUAHeBi1nVy5u0GfH/2kTsG2wJUNvF5EyoqsU9XodQvn9Q88XvxbMXSzow0Xo0FqfpSfTWKRSSmdUb4+KbNAEpZNhhSFEgnJyQvoPYVuIu9OYKJwqP9T8pL11ij8YFvYEFuzgHfJ7SinyU6zHmGf5K60uA7Q27SpK0Qg2YFiZZVWr2GYYNcRxyTxxlsZ9CKTs0tyxGd3Jc7xcEs6xZ769x4ko3wQF5AvPzfznzFkjS7PxraSnfCq06P6z0gMFPGKPaLkJS09k3DU0aDvleDDxnTuH5YnXFDdJeaNPWF68T97TMpQLLtH6yfiZtPQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=IljILtIPiZaQ2lKOl3JQL+Fi+2gCQ4pKiykO6q5A0Hc=;
 b=tcxc004izwtUZDnLDjpq7DZPei8EUpg9Ts6+9zQwLuTDzt1D0AQENdC9FrKbZppgmGlP+7Np9v7j97WADpdwmB2Y58t5XIm2MfjOwgYoF5igQbTnb0VVARz1KBlGba2Uy4MYwaOyDFbVR6MXxmfCtF0+MxQ2+E49Uce8HYOotVhoEivzJRvW3/fnLthBQPtF3cpPFPPpbvsIOfSFD727lpwDlDil7QrX3aBRFEjqy4E1M2AvM03VgkOyLYabHkYi4T8KKjA6fzx4wrrXwxB/N348pcA6hkKEytL/z3Jp4/129EurVOOjbaToqPEN5uA8g56Wch7sIXpQRUhPJRT3yg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=IljILtIPiZaQ2lKOl3JQL+Fi+2gCQ4pKiykO6q5A0Hc=;
 b=XQfDJv/sw1rcCmxAMph4VpA/zsBoTNYPYRBIkuBCm9Yf71D3zcqIxaH0YgW2ZUMWZiPMkQNysix9tVKLaGRDaLRRt73qOyl1QXQ+XMK6GlN9mTfTge5Y93CMBE4hdQ0BBs+fbxfVRgkND3+w6KZsl45mNBuj71GXNv1yxzwHq7X/AZd9/I/51NW1ymFrRSKDXP1UyUwBYQN87k2oyMpr6xB5urteufyxFzrPnCabcF/EICU0X2a2K3CivAP5re5hlqKebZQkH5Mc4INPjdxfJ/9RBtvTV5wx1ZxYT8ihS1pQbgm1bPqsgzzDaTFVPY+tKXX0MinrIY/YECjy0cLsvA==
From: Dmytro Prokopchuk1 <dmytro_prokopchuk1@epam.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Dmytro Prokopchuk1 <dmytro_prokopchuk1@epam.com>, Jan Beulich
	<jan@xenproject.org>, Andrew Cooper <andrew.cooper3@citrix.com>,
	=?utf-8?B?Um9nZXIgUGF1IE1vbm7DqQ==?= <roger.pau@amd.com>, Jason Andryuk
	<jason.andryuk@amd.com>, Teddy Astie <teddy.astie@vates.tech>
Subject: [PATCH 21/21] AMD/IOMMU: address Misra C:2012 rule 13.1
Thread-Topic: [PATCH 21/21] AMD/IOMMU: address Misra C:2012 rule 13.1
Thread-Index: AQHdjAZuMDDAYCim6kSOoB1l/Ca3IQ==
Date: Mon, 14 Dec 2026 20:05:13 +0000
Message-ID:
 <ba7fb3c4d9bf12854a3ffbd75ad8c379501333b1.1797276215.git.dmytro_prokopchuk1@epam.com>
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
client-request-id: 26cbae39-8c37-400c-9eaa-f5be43e8509b
request-id: 8ed516bc-d80e-4008-6cc0-08df5a1d94ac
x-ms-office365-filtering-correlation-id: 8ed516bc-d80e-4008-6cc0-08df5a1d94ac
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|376014|23010399003|42112799006|366016|22082099003|18002099003|38070700021|10067099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|56012099006|11063799006;
x-microsoft-antispam-message-info:
 XRlTKC1X58/Q/8Nf7XGZm77/IPySbIxEqO3k+FSR3VoCfn8fHc0ZVvxIT+ePWdOtc/M8z/DEtSibk58S6cC3Zjqv74K08+w4gxTvY7Drh48mwcrcc+LOUTesNkmX3wtPbRBa4/IFTAuNneTdDaBoFX8g+BdXSNi2zLN08dL3G5K2ZPgjgw9Sc1uPHE4gEKaQpIFDeRtvqRf6H7KY+NhXE5cXA52c8M4THk85biArTxLt3nh9zmvM6N18PEn0RocE8TOy++jOjbHKRMDqJFcVUkgKPpNuvKGyMJmj4CNaXwlfIbZtQ3uD8WuDGDPMRG7mL4eXBCq1lEx5FPWp3IGDnI5TxuVDiK+PkNP2gIfIGocix/P4GiwcrMRI6kJHLVo7ZkEXUTGId1HGJ3ck+rs6nYNbLPNHZnluVBN5edL3qMWElw0+cIwXTDX9yYBzNiJO3rTj8CfmX2vfRUKflzuWOQhap+92RuXlU5CwwVGG1mF5V1sWJdBRezi8Zcj6htBxVIMCfi9p2NrfF3ZbRDl45fInchHtLOEQ2AIRz9fkHaOJDh6yWfpnXS0zZRxKr57EIS15TwosXYfeo/u3XwOsmBVMv97xI455Pq9u7uBTi6aUensIsmFip/hwSwurbOcEbQrM/B9qCNywja3wI1WT1UjjgdxKB5Hizd8z3DaHBKqUWahs/AHkVwlKh3JBBgbIPNbqwk2hiw8Qw8ZBWtQJG1HGzdRgD3RI4KJ32twN3Do=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(23010399003)(42112799006)(366016)(22082099003)(18002099003)(38070700021)(10067099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(56012099006)(11063799006);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?Y2Ywc2FkaE43eitwMFB1azZmbS9CWjlScTdqcllqUnllSXByQnVFQzgzS0VZ?=
 =?utf-8?B?MmQvajV4WGVzUC92UHJweHBGdDVmWHZVTW1JYzN2K282YTc4Zm9uOHZ6ZCtt?=
 =?utf-8?B?UXVNdFZ2Njg0ZHVLVHRuNHBUdFZrNDI2Zk9UclNSMXRxVDg4Sy9PQ3k1Z25s?=
 =?utf-8?B?d1A2cFFxbkVIeW1CTkZRQ051MUhpZzVpSjNEa282NzJicllzZVJ3OEs5NGM5?=
 =?utf-8?B?bEF1cW91ZVRHdUwvaU9NR0tPWjVlbmVZNlp0THhWVGZUTkg2Tjk1M3RIUENj?=
 =?utf-8?B?YnE4ZENmckNOWEpWQStvanRmdEpXM3VGWUtpRmpGL2FsNll0OW5uWEh3Yzcw?=
 =?utf-8?B?aHRsU0hEcDVIc1c5SDFmUWd0WmRLSlVDVVlkc0cxWGRnblVkUE5Dbms4clA0?=
 =?utf-8?B?emh4anNMSm1VY1J1UVN3dndNUHp1SktWN1MwWUZWNS85azZmRjJrSzJBdHRj?=
 =?utf-8?B?cEhwa1BMNkdkTGdwYUxjQ3JQTUM3YTVzRmpkYll1R2R5V0psaTZpd0IwK2dh?=
 =?utf-8?B?enNYYWh6SHgwK1Jjczh1QU9NeGcwdVhlMFRkR1RWY2h0UGpwNittYW9JUDZh?=
 =?utf-8?B?bEpLeWQ0dmhQNjA3eC9KTjRqMklJNVhIa0NKNkhsL214UDBGOTJ1c08xRXJH?=
 =?utf-8?B?L3JhWXc5S0NVV2hCZDJpUVV1aTZYVzY0SnFEblNDT3hSaFNyTi9xQXRJbklj?=
 =?utf-8?B?VzZQcVg2dXZFcHg3WkNhd1dXWmhsSllsV1VDZURrWXdnUExaUEdGTXlLT3Vt?=
 =?utf-8?B?L3ZIZnBQZ0ZDVWJMRlpUR1IvZEJCc2E3RDZpY2JHaS9NQXZTTlFYbGZlemRV?=
 =?utf-8?B?aGZpSFBXSFJBQnJ3TWw4WTU2SW9yWjZsQVlwZnRiM1NXbWdUODdETEk3Z2Mz?=
 =?utf-8?B?ZkpzYnJZTVluVTVjd0RPR080K0lDRkVYS0NobWJFWUFRaFVTU0FTYTNkTDdl?=
 =?utf-8?B?KzRnc1Rnbm9qVXZPT1ByekJ2R2hkakY3R3B4UU1UQUk0Rnk5djJRMzlkbTZn?=
 =?utf-8?B?akQrYzNtOSs0WC9VN1pYVE44TGlJWGxZeU1rYmtKcWRRUkJRUCs4bzJEL0xN?=
 =?utf-8?B?cnJOMFpITXdSMkRyUG9lT3MxdU8vem9RYkR3aFFhMTVEeEZUb3hlT0dhckYv?=
 =?utf-8?B?eGdKays4ZjFyeG1mL0ozLy9jeWYzb1RtUk9PbHRnci9FMGRZVW85bjdWKzV5?=
 =?utf-8?B?cHdvdS9MSys0RlNMdTJ3dDNWUEZDUi94Z0I0aXhuSXBEdXBVaHNMaDhKZitz?=
 =?utf-8?B?M1BtajBRbkgrSHhFZWVHcGF4UzhWR3ROMzRiZ3FUaXIrcWFITFVveHZJV3li?=
 =?utf-8?B?NTdxRXM1US8wWndiVU1OZmREUW9aVDNDcnFyUzJrejdKdy9RWmg0ckNoM0xp?=
 =?utf-8?B?YUdSTjZKN1UwdzV5OWx0RXU0VVhXdGlRd29XWCtVdHN0V2dEY1d5OTdOdU1E?=
 =?utf-8?B?bFBiS2xpOVBySDBROGlBOWhQOXdxQ2R0QmNwRmlkdDYwVDN5bEczY0ZtZ0pS?=
 =?utf-8?B?cm9iamErZmVtZDRjY01hKzU4bmVxNDUvY3dRdTNJRWRuL3Z1OHdQYlVsRWhL?=
 =?utf-8?B?Wk9FRVdidGtGeGk0T3RRdTVPZ3RRQnVFa2d3eElPdXNXUDRSY3FBME1rejlw?=
 =?utf-8?B?czh6eHJ0OEtSK3VPTWdpdERramMzeFQ1MzlrS3hJYmlXRHZhdkJJT3phSFFX?=
 =?utf-8?B?OU9NMXJYd2lHNU9uSlFsalRLV2psWktJTnV4SXFGZis1MllDaFdNaTdWQTE0?=
 =?utf-8?B?ZlZCZE1nN3JiZzhBcEJIMGdLUkhDL3ZYRWNwMktYa0k4SUVuMXAzbmR0NE10?=
 =?utf-8?B?bVZnQnphWE1rWWgrVXV4cWY1WGwrUGVScTg4a3BTektIS1Uxa3pXb0Q3NlV2?=
 =?utf-8?B?UjNmNXgxd25ZMUJVcEo3ei83QWNScWRjbE83SjlBdkdnbFVTRTZsR2ZDbVVS?=
 =?utf-8?B?ZGRWdE56RzN3Q0VGN3VaQ0I3cFFpaEUxQVpvbmV4ZVFFNFhUamdVZ0tQQkFW?=
 =?utf-8?B?MUNIcTNmWWo2dWFjU3NxZjFTT2dIUGRPMS9MbXExZVlxODRhZTRyWGtDNEdn?=
 =?utf-8?B?ckNBaUhydWRCSUhJWUVuaGZCbHZHYytjaDhSblhuaVJTWUZ5MHBpd1dqc2dF?=
 =?utf-8?B?M2l4U1FyYVNRdWtkdys0Y25lUUU3Zk9vR3gzdmxvRkVENTFPUGRMREFUM0to?=
 =?utf-8?B?aXFySHJ6MytGZ01rV2xON05wMTdZY2xCR04vYTNnQ0lSWHpHaEtUWHo3d21o?=
 =?utf-8?B?Z0RyeERLSkhXc0c2SDh6dVBtOEw3dG53WXdMVC9raHpFR3kwbjBYOWtqaE9x?=
 =?utf-8?B?ZHZWNDZXZkRsYVVKd3dTQXFNUlRyRTdwTERCMGlFaTZjcHduS0RacEsvMjJU?=
 =?utf-8?Q?SZZQrzoR4Mdy6Irk=3D?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AM9PR03MB7526.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8ed516bc-d80e-4008-6cc0-08df5a1d94ac
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 20:05:13.6572
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: ta+qA7IGRao90bkD2V58fapdC75pa5qQRfKRhfbdfab3K77/M2Yy7Q8ULLLIW4FABfs4HSnmnLhgb1VzEjiIUREhPERD1U0M+EnnaZbO/YU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DBBPR03MB6827
X-purgate-ID: tlsNG-720697/1797278722-32D906C6-8A592608/0/0
X-purgate-type: clean
X-purgate-size: 1668
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Z2V0X2ludHJlbWFwX2VudHJ5KCkgY2FsbHMgZ2V0X2l2cnNfbWFwcGluZ3MoKSBmcm9tIHRoZQ0K
aW5pdGlhbGl6ZXIgb2YgYW4gaXJ0ZV9wdHIuIE1pc3JhIEM6MjAxMiBydWxlIDEzLjEgZm9yYmlk
cw0KdGhhdCBwZXJzaXN0ZW50IHNpZGUgZWZmZWN0LiBMb29rIHVwIHRoZSBpbnRlcnJ1cHQgcmVt
YXBwaW5nDQp0YWJsZSBmaXJzdCwgdGhlbiBzdG9yZSB0aGUgcG9pbnRlci4NCg0KTm8gZnVuY3Rp
b25hbCBjaGFuZ2UuDQoNClNpZ25lZC1vZmYtYnk6IERteXRybyBQcm9rb3BjaHVrIDxkbXl0cm9f
cHJva29wY2h1azFAZXBhbS5jb20+DQotLS0NCiB4ZW4vZHJpdmVycy9wYXNzdGhyb3VnaC9hbWQv
aW9tbXVfaW50ci5jIHwgNiArKystLS0NCiAxIGZpbGUgY2hhbmdlZCwgMyBpbnNlcnRpb25zKCsp
LCAzIGRlbGV0aW9ucygtKQ0KDQpkaWZmIC0tZ2l0IGEveGVuL2RyaXZlcnMvcGFzc3Rocm91Z2gv
YW1kL2lvbW11X2ludHIuYyBiL3hlbi9kcml2ZXJzL3Bhc3N0aHJvdWdoL2FtZC9pb21tdV9pbnRy
LmMNCmluZGV4IDJlMjJlZTFmZmUuLjI4MjdlMTRlYWUgMTAwNjQ0DQotLS0gYS94ZW4vZHJpdmVy
cy9wYXNzdGhyb3VnaC9hbWQvaW9tbXVfaW50ci5jDQorKysgYi94ZW4vZHJpdmVycy9wYXNzdGhy
b3VnaC9hbWQvaW9tbXVfaW50ci5jDQpAQCAtMTY2LDkgKzE2Niw5IEBAIHN0YXRpYyB1bnNpZ25l
ZCBpbnQgYWxsb2NfaW50cmVtYXBfZW50cnkoY29uc3Qgc3RydWN0IGFtZF9pb21tdSAqaW9tbXUs
DQogc3RhdGljIHVuaW9uIGlydGVfcHRyIGdldF9pbnRyZW1hcF9lbnRyeShjb25zdCBzdHJ1Y3Qg
YW1kX2lvbW11ICppb21tdSwNCiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgIHVuc2lnbmVkIGludCBiZGYsIHVuc2lnbmVkIGludCBpbmRleCkNCiB7DQotICAgIHVuaW9u
IGlydGVfcHRyIHRhYmxlID0gew0KLSAgICAgICAgLnB0ciA9IGdldF9pdnJzX21hcHBpbmdzKGlv
bW11LT5zYmRmLnNlZylbYmRmXS5pbnRyZW1hcF90YWJsZQ0KLSAgICB9Ow0KKyAgICB1bmlvbiBp
cnRlX3B0ciB0YWJsZTsNCisNCisgICAgdGFibGUucHRyID0gZ2V0X2l2cnNfbWFwcGluZ3MoaW9t
bXUtPnNiZGYuc2VnKVtiZGZdLmludHJlbWFwX3RhYmxlOw0KIA0KICAgICBBU1NFUlQodGFibGUu
cHRyICYmIChpbmRleCA8IGludHJlbWFwX3RhYmxlX2VudHJpZXModGFibGUucHRyLCBpb21tdSkp
KTsNCiANCi0tIA0KMi40My4wDQo=

