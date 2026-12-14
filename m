Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79916606A31F
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 20:05:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=ieWr7qiD
Received: from list by lists.xenproject.org with outflank-mailman.1530707.1713368 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdCIY-0006Yv-Tx; Mon, 14 Dec 2026 20:05:26 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1530707.1713368; Mon, 14 Dec 2026 20:05:26 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdCIY-0006Vz-4O; Mon, 14 Dec 2026 20:05:26 +0000
Received: by outflank-mailman (input) for mailman id 1530707;
 Mon, 14 Dec 2026 20:05:23 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <dmytro_prokopchuk1@epam.com>) id 1xdCIU-0005no-LA
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 20:05:22 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdCIU-003mAz-17
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 21:05:22 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <dmytro_prokopchuk1@epam.com>)
 id 6b204be3-2eae-0a2a0a5409dd-0a2a450b8ae4-40
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 21:05:22 +0100
Received: from [52.101.83.143]
 (helo=GVXPR05CU001.outbound.protection.outlook.com)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <dmytro_prokopchuk1@epam.com>)
 id 6b204c01-b7e8-0a2a450b0019-3465538fba4d-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 21:05:21 +0100
Received: from AM9PR03MB7526.eurprd03.prod.outlook.com (2603:10a6:20b:3de::17)
 by GV2PR03MB11232.eurprd03.prod.outlook.com with HTTP via P2P;
 Mon, 14 Dec 2026 20:05:20 +0000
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
 b=PqLNVtXQikOqjZRDzjyIAgcxURj7bnxxd2ku4n6rnnOJfA8j4r8cQ4bStEkl4fimFyKTXkYtyx02QJ14OUZh7DCznHHGxOeGhzmtb52Cgw21XjPP2vpsNhMTy3LsJjFskXotfmy3VsVJBCIcXgR1KhMrhjhwVruD9pzEYE8edZGXe19438PdyV/uUqcy5SJMHacqeTTQDNQMbSM6Wgds0ByhA7WQOxCGCE3JOCc5lWPIzoYClfAFkwav5pfxJZJTmvhFQu6lfR6ZNmdG5t7Lf50UeUUTG95ZhM9MXdKyF7C3zHMk1mDeKp4ctV9wjkMXNZrGe9YnBI0mvEOEW0m1tw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DdFk2wxagjnkWhnpo/aVLEjTjGmX0PNuw92mplPwwBc=;
 b=GvrjA3AuJx2xe4+5A3jQuZiQXh2OofJOQxQPdI/Y8tMmg7P8T5qdCgBUcW6KRk4ZT+DxggFZdgoqxKqTpNRqZ1y8BSaO+1pRm6jW9GzWrDXeWiBdlssh0cQemuphUatziMhHBE5b3K7KRuanSg6FmFPi9EM2FQiNLg5qZ7TEpUcLr+RIU1aFy2qZsh+eE2T5/outjaBRh8w1WlfW8M9sQdmWiRobNkVJhHWyjPIuPXYISEdcYukg82twGZy6KXmMrqf3d80EPywexTIs72pQWbfXAvUkxZX0xwo7+QPfTYRETgWdZqqMgxjugSus7PL7R5+r8vBW4xy+zIQQ95qaig==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DdFk2wxagjnkWhnpo/aVLEjTjGmX0PNuw92mplPwwBc=;
 b=ieWr7qiDNCcd72iG4zuZwETmi3+hYP4gYRXsUgIXJ6rMwYySOCeVcSIQoL3qHbgIj+MGHN52f73t8k2wkwlYg/rz+SErX0HkeMYghCkIY8bgsAyXr4pe0X73m9Btr3pFRGsU6LpX3zxnREc+AIl0O2m8DxKvPaeR9y9tjj0P4gVBYOqv7ShuP5cBPFdD8sZmjk409JQQQY0grTGXJgjV4grfsj6R3CB4Mk0kTtG9ZucxlWLemPC9ImI+MMlKA1y+XN7Dmo4xk4bd1YoOIMiWEkRkTywFibpvt5Sd8Zjudra53/MqqcgfxshI7ulUSusJ095cKM7zMvamyUyaVGB+eA==
From: Dmytro Prokopchuk1 <dmytro_prokopchuk1@epam.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Dmytro Prokopchuk1 <dmytro_prokopchuk1@epam.com>, Jan Beulich
	<jan@xenproject.org>, Andrew Cooper <andrew.cooper3@citrix.com>,
	=?utf-8?B?Um9nZXIgUGF1IE1vbm7DqQ==?= <roger.pau@amd.com>, Teddy Astie
	<teddy.astie@vates.tech>
Subject: [PATCH 19/21] x86: address Misra C:2012 rule 13.1 in create_dom0
Thread-Topic: [PATCH 19/21] x86: address Misra C:2012 rule 13.1 in create_dom0
Thread-Index: AQHdjAZstdaDkJuqYEO9XSv/Lz8kYQ==
Date: Mon, 14 Dec 2026 20:05:11 +0000
Message-ID:
 <68ce40cee91b369577509500f9856c3f509cb804.1797276215.git.dmytro_prokopchuk1@epam.com>
References: <cover.1797276215.git.dmytro_prokopchuk1@epam.com>
In-Reply-To: <cover.1797276215.git.dmytro_prokopchuk1@epam.com>
Accept-Language: en-US, uk-UA, ru-RU
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-traffictypediagnostic: AM9PR03MB7526:EE_|GV2PR03MB11232:EE_
x-ms-publictraffictype: Email
client-request-id: 5a6291be-30cf-46c2-b567-ffb0c4780730
request-id: dc72cdef-ccb2-4281-5b6b-08df5a1d945c
x-ms-office365-filtering-correlation-id: dc72cdef-ccb2-4281-5b6b-08df5a1d945c
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|42112799006|23010399003|366016|1800799024|376014|22082099003|18002099003|38070700021|10067099003|261026121527099003|261028144727099003|261026140227099003|261022105027099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|56012099006|11063799006;
x-microsoft-antispam-message-info:
 CQpM9cqIUshkYFg3mr8ScEFP9/qQzSldGiuQR99s/IEBecGiT2XfkpMHxvctjOeGpsvxa/gAgM0J2VKjvfFjM827FktyM5ZDtg+4AiRBRCYpaiL5hMkjMLSb/QMe7h6BA+8Mrz2l542Noyka+wuH97VllAclFItrYRV86PoSMTlZ4ZZGSLjB4gyFcpeXA/XHLzl0REw+TYqAYqJGXyx+3cDWKVxMYf/BMQjjU4HtFbQPTC63I5IcTiwPtaCLr9IaOyHvN7t1yfN/AxqPPhwz2RfeqeduCVEQn6QA3RzD1CA++Eg6Te0u57uPtpW9ZH4qVMivV5kfRleAPTdYJ94kWDEojASELzwb1ZmBqXDngguvtWbxjcFBbtKAFqc7iUlrezKJrQa6oMZx1Z6eGRET8H1Ag/CvUo1FIkNRj1OWodojAb+ITjChjPZaroc+eQ4Gqdk5bz3zM/0bGtcBmhKxuU18gz0TKO+TAp5gxXT0Y7y5YRgkuiZpw0UqhAlNPVSMX/9O7UdIIKhBqTD3UndL8vOwvGBYT+UYyRnPAn+9A773cFQ1Vpc2kkyQAGhPS++oNhPwnRo1cPpqk8uqWgrOpngqrBUhqKcsXXQPQw1bHxXUpGB+C8F6Ox2kNBYSYinmr+YW18s68sdR3eNwcoCb0Gk0cHHi5/hVSZ+MhafB25tn8pXiwkPb7fxVuQQEbThVQDqftk+Lf7LPp5eje/so+orYlmG1tOS5fwJQKlmPZ5g=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(42112799006)(23010399003)(366016)(1800799024)(376014)(22082099003)(18002099003)(38070700021)(10067099003)(261026121527099003)(261028144727099003)(261026140227099003)(261022105027099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(56012099006)(11063799006);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?aUpHanFNRENsalJjN24rY2xzTzNFbXdDQjljZktkMXZ1MHlvb3VWMEFwZlpH?=
 =?utf-8?B?WmdtQk05ZlJ2cHpuNzB5SkRXZEVRemVoR1VsL3BocHNNQ1ZNdGFVT1dEazQw?=
 =?utf-8?B?RW1FaHdpWHB1UzVaS1hZVVF6QjR3ZlRRSGo4NnE1VFdYYTg2a2hmVkZReGF5?=
 =?utf-8?B?WVRscGFzcGFsU2xZYnRiVGMvV2poSU5kLyt1cjVETXRLOVc2NFpaOUg4WkR4?=
 =?utf-8?B?cUNJS2hlcytNdXo4SFUvZm9CUk1SUkozQmdzV21UOXBPQWhxY2xTQ0krY0xR?=
 =?utf-8?B?ZkJGcDlzdVZKc1I4S1VWc0FjallIcERKa2xuM2tZYlFnbXIwSCtpTTRkb2k5?=
 =?utf-8?B?Nm5BWXJnaE55L25pR0R0UWdwbWNzRkszSy9QdFF2NjNPRzJMRjNCTTVYeFVS?=
 =?utf-8?B?SXdwVmdQU2UwUHBkeWgxUEJUN1FwOTNib285bWRmUDgxME5RYnYyTEQzbGMw?=
 =?utf-8?B?WUlibUM1d3R1TXowTFNHWER5SlB3T1VwNVdETnZGcWRjYjU4N2RzRVlzS2xJ?=
 =?utf-8?B?RDdCRUpDdVhveWEyZTVaN0xpS25iRENKTUUybTBuL1NvTDFPRlM1UDRwVHlB?=
 =?utf-8?B?ejdKaHlsVlNJOHRZa201bVJxNVkrVWp1cEpZcUdrRTBoRndtc1ZQM1Bwd0N2?=
 =?utf-8?B?MkMwVkk0TWRuTG9zY0pYNEcxclZYdDkvT0ppNjgvYkh0dzNqZlhBMlZhTEUr?=
 =?utf-8?B?cFRuTnRKSWVJRGZvNXFtUGZhb3lxMGpwdnF4UlhsQWZtN3d0dmlRdFV3K1Z3?=
 =?utf-8?B?aVRUUjlhTi8vMjViTXZQK3F0SWozL0s3WFlZNXc5R1RFajlLT0ZUM0VTWFQ1?=
 =?utf-8?B?eHdqR3puam5zRUhkZENOKysvMW9EdGhmTUZieS81M05qekFVcUUraG9aTjh4?=
 =?utf-8?B?V3Q5d0k3M1FoUEZsT2pwbVVtMFlGWmlwcHFob21ZM3cvckJLT044bHhyUWlr?=
 =?utf-8?B?SkdFRnFoWm95ZTlnM3F6VGpXUGl0bUUrTndPNkhWcWdWSGpsRnlRTkpPQ0Fr?=
 =?utf-8?B?M3pURjY0S2tLTUpETWM5WWVWWUtvaUZ4UkZvQWtaVVZFQ1lsQTJ4Z2pWa1Fl?=
 =?utf-8?B?eWdGM29YNi8vcHdjeW9tb2hVcEx6UjRDeWJNZFE5VzFMQ0RVZDFmMkRUWnJV?=
 =?utf-8?B?SWJoWFd4WVFHVGcwZEdLV05Yd0hQTlFINTNyRjF5ZFhDU21wakJ4SThiRGJj?=
 =?utf-8?B?ZlpIMms3eFhhQkRTblZEaVNRUHlVSXNBY0pTQUQ3MFVRbmdob0p6VGdMMXEw?=
 =?utf-8?B?N2FvdERIUzBieWM4QlkrY2dvcjZUeHNzNDBmSktiYUJCNC9HMUQxMmhoeHU2?=
 =?utf-8?B?R21zelBrTzVldlBFWEVwNjJOOWZKT1QxQnhHeUJlK3dISktTQVZ2Zk9wcTNs?=
 =?utf-8?B?aWZhbzRMaTFtZXoxOE1XOXRsbmJrWWIyTXVsa25XdUdjMWlHdmZpSEpncXZI?=
 =?utf-8?B?RXdVYlA2d3lySFFHdC9HTG5TMCtVOFFlZFZyWFdKS1p0UERsOElRMi9qME5x?=
 =?utf-8?B?R1o2RUVYdWhLMVVSUGVzMTNYV1lmZnh4U1RtN3pSSGMvUTJMdnpXY2g5OFhI?=
 =?utf-8?B?aUlqd2lOT1FvTFBGT1h2cXhJWmsyWlMwNUtQaFpZTmZlcjR0S2VNT2pIb3ds?=
 =?utf-8?B?ZWtpMTZrOXpKU2NvUFdJTFZOSnMzYmtjZmZNL05sUmhhcHZUc005Z3MrdEJ0?=
 =?utf-8?B?eXBoYXRoZDNwK2ZHSFpnMWdNSFNDQ2ZuaEMrUEJCcGU1aHA4M2ExUGtROG9q?=
 =?utf-8?B?aDRubjRKQ25LNFBzcTIrZVlyTTMxN2pNWkI0dzN6OWNPWWw3WDU4eEltdmEw?=
 =?utf-8?B?VTFRVkFaeFdpT213TEpFTXNKVFVaN1VBdnl1L2NhY1dzbUNwWUdpRTdXT1lS?=
 =?utf-8?B?Mk1GejRiUjQ3aGZYRldBanVNYjVaQU16UjZxM3F6NkJSYnd2SmFqS0kxWUM5?=
 =?utf-8?B?MVlYMTVzamFMR3Z0bEpodHNQbXBMcy9Tams5dVBlZ0VmcGhWZlFxMnJnRm41?=
 =?utf-8?B?cjR2SzdWM3oxUldwZlJyWkhUS2dQSGk0bjdQT0ErdlEybjNTNnVBcDJBcEdG?=
 =?utf-8?B?ckI0MkJDYzd1VFhsY1N4QisrK3JrTVFzWVEvRWlzUTR2QTMyZUZHMXJ5MmFj?=
 =?utf-8?B?Zk1NRHNiVW9wYkllUTNCbTFLNnFIdG5OcUtodU13ZkdyR0RYUjdwamx0OUZF?=
 =?utf-8?B?R1dyeG93OGhWbGRZb3RSa2FXOEkwdWIvQmNhZCtPVVhmbHBYWmNTRjFoZzRW?=
 =?utf-8?B?YWpMQnpwd3BGdXVoemhzWmRLcStDamk5MGIxcFg0QS85TWlKZmNWeHU4TlFF?=
 =?utf-8?B?eHFVSDNwUWJCUVR6djU0elN2Wm16MFRzSnF2VHRpREl0YjhYZGJOczNzdlFH?=
 =?utf-8?Q?CPYlE5n+OM+FhkEU=3D?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AM9PR03MB7526.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: dc72cdef-ccb2-4281-5b6b-08df5a1d945c
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 20:05:11.4535
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: iusRCBIT2F8BPHxuRRU5V+4lXluXh+MXN4ny4OQuUG7nxWH0vcN8haDHjbgI4cMsii+kBtL9yyBgOlnhwBhRVRE6ZFyy6Lkorrsy3DDrYBU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR03MB11232
X-purgate-ID: tlsNG-42698a/1797278721-194C39EA-04E9F230/0/0
X-purgate-type: clean
X-purgate-size: 1808
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Y3JlYXRlX2RvbTAoKSBjYWxscyBkb20wX21heF92Y3B1cygpIGZyb20gdGhlIGluaXRpYWxpemVy
IG9mDQpkb20wX2NmZy4gVGhhdCBmdW5jdGlvbiB1cGRhdGVzIGRvbTBfY3B1cyBhbmQgZG9tMF9u
b2Rlcywgc28NCnRoZSBjYWxsIGlzIGEgcGVyc2lzdGVudCBzaWRlIGVmZmVjdC4gTWlzcmEgQzoy
MDEyIHJ1bGUgMTMuMQ0KZm9yYmlkcyB0aGF0IGluc2lkZSBhbiBpbml0aWFsaXplciBsaXN0LiBD
b21wdXRlIHRoZSB2Q1BVDQpsaW1pdCBmaXJzdCBhbmQgc3RvcmUgaXQgaW4gdGhlIHN0cnVjdHVy
ZS4NCg0KTm8gZnVuY3Rpb25hbCBjaGFuZ2UuDQoNClNpZ25lZC1vZmYtYnk6IERteXRybyBQcm9r
b3BjaHVrIDxkbXl0cm9fcHJva29wY2h1azFAZXBhbS5jb20+DQotLS0NCiB4ZW4vYXJjaC94ODYv
c2V0dXAuYyB8IDMgKystDQogMSBmaWxlIGNoYW5nZWQsIDIgaW5zZXJ0aW9ucygrKSwgMSBkZWxl
dGlvbigtKQ0KDQpkaWZmIC0tZ2l0IGEveGVuL2FyY2gveDg2L3NldHVwLmMgYi94ZW4vYXJjaC94
ODYvc2V0dXAuYw0KaW5kZXggMTdmNGY5ZGU0Zi4uMWI0OWRjMWIwMCAxMDA2NDQNCi0tLSBhL3hl
bi9hcmNoL3g4Ni9zZXR1cC5jDQorKysgYi94ZW4vYXJjaC94ODYvc2V0dXAuYw0KQEAgLTEwNTUs
MTMgKzEwNTUsMTQgQEAgc3RhdGljIHN0cnVjdCBkb21haW4gKl9faW5pdCBjcmVhdGVfZG9tMChz
dHJ1Y3QgYm9vdF9pbmZvICpiaSkNCiB7DQogICAgIGNoYXIgKmNtZGxpbmUgPSBOVUxMOw0KICAg
ICBzaXplX3QgY21kbGluZV9zaXplOw0KKyAgICB1bnNpZ25lZCBpbnQgbWF4X3ZjcHVzID0gZG9t
MF9tYXhfdmNwdXMoKTsNCiAgICAgc3RydWN0IHhlbl9kb21jdGxfY3JlYXRlZG9tYWluIGRvbTBf
Y2ZnID0gew0KICAgICAgICAgLmZsYWdzID0gSVNfRU5BQkxFRChDT05GSUdfVEJPT1QpID8gWEVO
X0RPTUNUTF9DREZfczNfaW50ZWdyaXR5IDogMCwNCiAgICAgICAgIC5tYXhfZXZ0Y2huX3BvcnQg
PSAtMSwNCiAgICAgICAgIC5tYXhfZ3JhbnRfZnJhbWVzID0gLTEsDQogICAgICAgICAubWF4X21h
cHRyYWNrX2ZyYW1lcyA9IC0xLA0KICAgICAgICAgLmdyYW50X29wdHMgPSBYRU5fRE9NQ1RMX0dS
QU5UX3ZlcnNpb24ob3B0X2dudHRhYl9tYXhfdmVyc2lvbiksDQotICAgICAgICAubWF4X3ZjcHVz
ID0gZG9tMF9tYXhfdmNwdXMoKSwNCisgICAgICAgIC5tYXhfdmNwdXMgPSBtYXhfdmNwdXMsDQog
ICAgICAgICAuYXJjaCA9IHsNCiAgICAgICAgICAgICAubWlzY19mbGFncyA9IG9wdF9kb20wX21z
cl9yZWxheGVkID8gWEVOX1g4Nl9NU1JfUkVMQVhFRCA6IDAsDQogICAgICAgICB9LA0KLS0gDQoy
LjQzLjANCg==

