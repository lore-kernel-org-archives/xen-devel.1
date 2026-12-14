Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52A4E606A31D
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 23:02:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=o/PVuEjt
Received: from list by lists.xenproject.org with outflank-mailman.1530944.1713514 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdF43-00052w-7z; Mon, 14 Dec 2026 23:02:39 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1530944.1713514; Mon, 14 Dec 2026 23:02:39 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdF43-00052m-3j; Mon, 14 Dec 2026 23:02:39 +0000
Received: by outflank-mailman (input) for mailman id 1530944;
 Mon, 14 Dec 2026 23:02:38 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Mykola_Kvach@epam.com>) id 1xdF41-00050F-Tg
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 23:02:38 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdF3z-0047f9-Kl
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 00:02:35 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b207580-2eae-0a2a0a5409dd-0a2a4502e9ae-10
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 00:02:35 +0100
Received: from [52.101.72.132]
 (helo=AM0PR02CU008.outbound.protection.outlook.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b20758b-4900-0a2a45020019-34654884abba-3
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 00:02:35 +0100
Received: from DU2PR03MB10163.eurprd03.prod.outlook.com (2603:10a6:10:49d::10)
 by GV1PR03MB710737.eurprd03.prod.outlook.com with HTTP via P2P;
 Mon, 14 Dec 2026 23:02:33 +0000
Received: from DU2PR03MB10163.eurprd03.prod.outlook.com
 ([fe80::a0a:1c5c:7a65:5d5f]) by DU2PR03MB10163.eurprd03.prod.outlook.com
 ([fe80::a0a:1c5c:7a65:5d5f%3]) with mapi id 15.21.0709.015; Mon, 14 Dec 2026
 23:02:33 +0000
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
 b=dFz9954EjnTopkRXySfov6JGBuAz+8q8G4fWHWF793wB3FcDhk02UVIqePKiwmukiX1VjBD0FBdhes8aXAwG+2/xIyFUiP8YUusNyY4IR5gRDLl4Qxf+/SnlrKtX8DbATAkmIBNitHVG7UuQNQHVW67HkuNuEprVuIShViquGJEaD3/JGmILHUdcbRfZkpcwj8EnGtWDgqwV7ZvhtF8iyMMHLOG9JZhqDDGNG6AmlSyMYEz+6ruTO2/eyy3epdNETungAHBKb+SlsBF87v4yv+QkoTvdWwvp98cJsRiccoCiiluIqyK7ww89D+u7Iy7lZQc8KwRX6FlkmRKmIcwF8w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BtfWXkgAfRx9Xo+DzrdJwi5IMV+GQMW4Mp/gSkBesqo=;
 b=khLtT8gOUNzOhrWQ9zk53p7M3Py09qMnZnBv3clPQZqxUMYN6Ew8G7vjbk3aXNFwn9REJsogVZeZ8+3IIoPYZGIJIuLol0M2YooTnz1YAdeIbz/TjwurXLtY7XDpnLjN7/YNQEUhfHOjV0+LYOtURORre9KDAsqVNegvIFpXYLaRksjsy0lVAjTo7tg6s1lIWy1zJ1LwTDykyv5Mg9OV5WidE5s7SYKNI+xaKPE36Q+zHcnxh81UmOM8pmw82piPa7zxy4XkeVp/UTP0ld7ZuadwE+VxrDDyFsB7k/Yh3YuDFMPClzUwkPu/GpRKSyrp+rr6y7XTyNGmbI8zFr/Q9Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BtfWXkgAfRx9Xo+DzrdJwi5IMV+GQMW4Mp/gSkBesqo=;
 b=o/PVuEjtM1WGxOyUwSCBoe091Hw9mwLWnhFFCCAr5ROvfWVKV3AK9ohkGIXqvx7kFIPqSeqkdqlxaHH57xLwmQnXvJdgOFa24wKKtHUyCWkJGyGQgHtktLlBKNEqakirUoe4PihIKyi5lT2R+YA64ptEnu6BXVmIEfb5ap0nyuIRe12j0KRaJYuc6Rx1wklpBnLSt+4Cc/4gROndtdRIYzEgseM9z/kO2LurWLmVeCAyOxAFOrKTKXTsikMI5t1rHHCy1PbpEK4DVKiGMHqUSBpmqk0qK/+e9mxW0XlI7FacbxbKhDO5KdzsNb5ynybknabPX2d+WlyxoJn+jlWMnw==
From: Mykola Kvach <Mykola_Kvach@epam.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Andrew Cooper <andrew.cooper3@citrix.com>, Anthony PERARD
	<anthony.perard@vates.tech>, "michal.orzel | Guest" <michal.orzel@amd.com>,
	Jan Beulich <jan@xenproject.org>, Julien Grall <julien@xen.org>,
	=?utf-8?B?Um9nZXIgUGF1IE1vbm7DqQ==?= <roger.pau@amd.com>, Stefano Stabellini
	<sstabellini@kernel.org>
Subject: [PATCH v2 2/3] SUPPORT.md: document Arm64 host Suspend-to-RAM support
Thread-Topic: [PATCH v2 2/3] SUPPORT.md: document Arm64 host Suspend-to-RAM
 support
Thread-Index: AQHdjB8xp9XjG97SrU+o87QIXbxUyw==
Date: Mon, 14 Dec 2026 23:02:30 +0000
Message-ID: <20261214230142.177925-3-mykola_kvach@epam.com>
References: <20261214230142.177925-1-mykola_kvach@epam.com>
In-Reply-To: <20261214230142.177925-1-mykola_kvach@epam.com>
Accept-Language: en-US, uk-UA
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-traffictypediagnostic: DU2PR03MB10163:EE_|GV1PR03MB710737:EE_
x-ms-publictraffictype: Email
client-request-id: cc32955e-8a9b-48f5-8f5a-bb4bf72a51ba
request-id: c0a223f4-22d1-40e0-72ef-08df5a365647
x-ms-office365-filtering-correlation-id: c0a223f4-22d1-40e0-72ef-08df5a365647
x-ld-processed: b41b72d0-4e9f-4c26-8a69-f949f367c91d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|18002099003|22082099003|38070700021|10067099003|261021121427099003|261026140227099003|261026121527099003|261022105027099003|261028144727099003|261102123227099003|11063799006|56012099006;
x-microsoft-antispam-message-info:
 23JQvzCOV/CkowRgGYPR0AqcDOqPLdZs3O93wCPgsYR9zMelkobfM30Q7QlzGahKeA7ogPGpZZoazOUW4L9EC5ozoDsLSUzHbxsWQ8PrUxCQhq3Sxxv4OYPE4/WsB7JEZchmEI7F8BmsIpc+5GxMmGpg14Z5Sq7i02eY5TU7mX6kUowGe8mXCSA1H1sVzdJPTz4FohiMBOQGZrARIhfe1wW2LyOy2GWL8tcj4bxcgsbFfr9xFkKyPBRe3ooX1gHSyzx6PsPZPrJ4mYdN1VscEL7TcXIaNmKjzrAikfW81WMxFp6zGHAh80AtSoBycmStY8wANvXCpw/JneEiBPoNWsE/0DdB5HOqnqRUfpk3HIPXlOAZeU4459zIzafLVERl0bcyWWSu/HBvd1crZ0docJcODaq9JzwHkz2YAauqdvTasOcr9cOyHkuw1zA91bzUonv6kUu3sm3NuQ6cAiqovTKnEuG5BL69NCfA2mbUl6ahyyocDmjPND+h4qHyJZ2X+py/3NtrUFsibAGoOEXkqQJFdE4YbiItMu2uIC6HWX/JEI1LR/gNLLInjlIjoYFBF9G9NIy1up+xF1OG4TQ/D4hYVU7c7G55ZyKQaN7ip0hUNjV2xDusPUzxex0qLM7TVAIfcK5t2Q2hz67Pud0yLvhimSfLmMEPBJ2T44rpp2gYTOG+YnGPRWr6Bj2Lia4tk5yBWqqTOd21MmpibFomJab/hyK5u0JkXxKL55hfThk=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(18002099003)(22082099003)(38070700021)(10067099003)(261021121427099003)(261026140227099003)(261026121527099003)(261022105027099003)(261028144727099003)(261102123227099003)(11063799006)(56012099006);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?eHZNOXV3clNKOGVqbE9qMGxFNldjMTFQczJCNkNTU3NDbTZ5VmEzZVJNTjh3?=
 =?utf-8?B?eDNqQ05KYkpCbkE2Q0JITlVNeFBJazBSaVRKajE2MjluekZyL0I1bSt6SkhN?=
 =?utf-8?B?Mlp6UU9YcEdhRHNyRFFDV0tnOEs0RDFQclpHR05ucG1Obmt6M2dzMjkyZmtI?=
 =?utf-8?B?T05oS0tZVC9neS9kS0ZGSVdES2x6ZnVkUEFXdzR3Q3dBc0lmU0hJMFM4bkZo?=
 =?utf-8?B?VHBaWWhFbHkwaC8vUDNDbm5QMDlJN0k1Ykx4UFRubzVYZ0xzbXlWdVZBTjd6?=
 =?utf-8?B?Ty9UYW54UzZ2Y1ExOGxwa1lFdzdFNnJVbFM5T1Y2a0N4a3pYYXV3MFNmNGts?=
 =?utf-8?B?NVVpc0ZQdGdScnhWQXZJVlYzdzhMaSs4OHY3c01ZRjZMa3ZmSXRDc0NmYytT?=
 =?utf-8?B?Z0p2SGY3UGVVM09ReWhnbnFUSnMyL0lQZTFVMTQ4SmJKVlNKYkxzZzdhOEhF?=
 =?utf-8?B?U3lPUmlKckMzamZkdzNlditDOGswVG5LUlppVUpFRG9hb0tOUWNMSm1FaEZC?=
 =?utf-8?B?dktJVnY2SGNJekR4dmpyQTc0V0lXYXRSZllCdkxKdHdFRks5RmkwMnN6OGxT?=
 =?utf-8?B?QkZkbk05SmpxMFlEVFJLU0FvZTh2UFdpbmdUUVZlN0V3NEpoSWtDWXlVbngw?=
 =?utf-8?B?OHJyRFpsckg1N1dRQnovYXBVVTRxY2VuWFJBYWQvbjZWcUJIR2Fmd1dZZlJH?=
 =?utf-8?B?T01VWkZjL0xMdGxibEQrc2grT2M4NndIQy9Yc3VtYk9HU0ZYdVBYWFpad0FY?=
 =?utf-8?B?bm1kVXlVdkkvMlA3Um02cDNjLzZmRWFVK08zeVpSMDBQRTRzdUFtb1RxRjE1?=
 =?utf-8?B?RExGcTYrb01sRG5hMGh2OFFoYndPTExjT1pHOW1CZlZ6TWhaNGNscC90OWFq?=
 =?utf-8?B?NUtWbDVUQ1hRS1BwV3NzOEorRzNMdHZxQXJpRG1PcUJIWldmY3k0QmpzemhN?=
 =?utf-8?B?UXNmSEtVRExYSmFQYjlwMHJWZkxKY1ZGVUFqWXVNR2IzOGxBMzJGdVNLWVQx?=
 =?utf-8?B?R1U2SVRHbStBYTlCUnV2RzR0WE1PdkdIbnJ0Q004NDErNDVXTW4yM0YwSDlS?=
 =?utf-8?B?aXFvTVhCSFMra3Y5Ty9oVUtMckNxTTYyYjlvVnJsaG9XczBwRUhrVFdrTnF1?=
 =?utf-8?B?dzUrUVgyVVgxaFJVMFRDRW5Pd3ZDK2F3LzJLbGNRTlB1UHNJQ3hraC8wbHdw?=
 =?utf-8?B?cDZlN3ZSNXA2WG9pMjRrZ2VpNUtFbHp2K05IM3BHSEVEdEVGRERJU2hHVzV4?=
 =?utf-8?B?NVFoOVkvVU45aUlTbEhPZThybitVb2xTOGFjRGRvOHUrNWRKRTFZRlBzc3pT?=
 =?utf-8?B?Qk4vVU1VQWY5eVBrU3F2ZGxMRTg4aDA2YnZDcUNqa3RkUEhITVV2R1JaVjU2?=
 =?utf-8?B?N2dIekFScjkyNnB4dzRrYTEwVHNnRHpkZ1VqTEFLTTlsS0hsZmhicE9sYlVR?=
 =?utf-8?B?cmYyaExJTUJlUlZnUHY2SHdiOUJEZ1hYamVpUWhzTnpxSVEwNjJtZ1htR3pp?=
 =?utf-8?B?TGtKYU9kSEJXcklhVy85L3pXeDJ2V1I1UkdpWFhHSDhjYVQ3ZHdRR1FlU2N4?=
 =?utf-8?B?cVRkTkxWNGFlZ280NHBjS0JRbHVuV1k1YWd6N292M0JZQWdVNEJ4dDJ5cHN4?=
 =?utf-8?B?cGNXdnE0NFEyQXNtNnZZenRxYWJzbGY2MDlROUVUcWtYVjNHSjZVTllqTHg0?=
 =?utf-8?B?SHRicUE0MHl2YjVSei9KVE1IWVZQRW1iRmlQWERqelJ5YnNhNWNuRWVFUXAw?=
 =?utf-8?B?cG02QVRVN0pjYTZPcittSDZ5enNTQ1pkSjc0VFJNbEJQekg2TW9lZjlTR3gx?=
 =?utf-8?B?VHlzRkZjTExVYkoyZEl1bHdWRmV0allYaFJSN0RQRmIyK0gveGZDWGxqc1I2?=
 =?utf-8?B?OEZqNllOMFRkNWRkSzBpM2dmZmk0QWxXem9DcllMbEYydnhVUWd2NkViUiti?=
 =?utf-8?B?YTVaejM2UFJseFAwaElRN3RPNG1qWFAxVjZEY0JTQWdLY2F4b3BjdjlFeU1R?=
 =?utf-8?B?ZGxlS1NFMlQvUlY3MlhCVGZESXdoS1FwMURkT1pQWk93ZFkwWnduZ3hUaEsv?=
 =?utf-8?B?QWwrcm11R2RzOHBDdUxPQUtJbVNJQXJ6dDc1UFVvY2xYRUJxUXhWdGFQM2JH?=
 =?utf-8?B?aUFYenAwMndvMVdtVFgyU1EzOU1hbmRYWWtLeFZ1a2cwRG9lS1JIMzExU1V0?=
 =?utf-8?B?OFVjMVk0VHBqenpaWFdRSmFmMzN1MWUvQSs2eDNIK04xMFlsWUlkWklqYXJv?=
 =?utf-8?B?Um1sTjhSam90ZzdHb3ZXMlVtY0VPTjlXdmtGck1qOHE4a0t2VGdacG5ESUxR?=
 =?utf-8?B?alpoc0laanlNalRNSDlxQThMbkp4RVkyckc2RHhHMTM2ODk0em5oUT09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DU2PR03MB10163.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c0a223f4-22d1-40e0-72ef-08df5a365647
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 23:02:30.0914
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 1LjWRmzd/ZrCMiUC8UISEjKB0MKDU9cjxzh8mY6QVODZ+NxcG6zO8WTAaS+Z4SWyi4fWdqREYt/TWXs54aUYiw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1PR03MB710737
X-purgate-ID: tlsNG-720697/1797289355-F91236C6-6516977A/0/0
X-purgate-type: clean
X-purgate-size: 1180
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

QWRkIGFuIEV4cGVyaW1lbnRhbCBlbnRyeSBmb3IgQXJtNjQgaG9zdCBTdXNwZW5kLXRvLVJBTSB1
bmRlcg0KIkhvc3QgaGFyZHdhcmUgc3VwcG9ydCIuIFRoZSBmZWF0dXJlIHVzZXMgUFNDSSBTWVNU
RU1fU1VTUEVORCBhbmQgaXMNCmN1cnJlbnRseSBndWFyZGVkIGJ5IENPTkZJR19TWVNURU1fU1VT
UEVORCB1bmRlciBVTlNVUFBPUlRFRC4NCg0KU2lnbmVkLW9mZi1ieTogTXlrb2xhIEt2YWNoIDxt
eWtvbGFfa3ZhY2hAZXBhbS5jb20+DQpBY2tlZC1ieTogU3RlZmFubyBTdGFiZWxsaW5pIDxzc3Rh
YmVsbGluaUBrZXJuZWwub3JnPg0KLS0tDQpDaGFuZ2VzIGluIHYyOg0KLSBObyBjaGFuZ2U7IGFk
ZCBBY2tlZC1ieSBmcm9tIFN0ZWZhbm8gU3RhYmVsbGluaS4NCi0tLQ0KIFNVUFBPUlQubWQgfCA2
ICsrKysrKw0KIDEgZmlsZSBjaGFuZ2VkLCA2IGluc2VydGlvbnMoKykNCg0KZGlmZiAtLWdpdCBh
L1NVUFBPUlQubWQgYi9TVVBQT1JULm1kDQppbmRleCBiMDkwNTMzOTEyLi43MzUyODI5NTFlIDEw
MDY0NA0KLS0tIGEvU1VQUE9SVC5tZA0KKysrIGIvU1VQUE9SVC5tZA0KQEAgLTEzMiw2ICsxMzIs
MTIgQEAgQXJtNjQgZG9tYWlucyBjYW4gdXNlIFNjYWxhYmxlIFZlY3RvciBFeHRlbnNpb24gKFNW
RS9TVkUyKS4NCiANCiAgICAgU3RhdHVzOiBUZWNoIFByZXZpZXcNCiANCisjIyMgQVJNOiBIb3N0
IFN1c3BlbmQtdG8tUkFNDQorDQorSG9zdCBzdXNwZW5kIGFuZCByZXN1bWUgdG8vZnJvbSBSQU0g
b24gQXJtNjQgdmlhIFBTQ0kgU1lTVEVNX1NVU1BFTkQuDQorDQorICAgIFN0YXR1cywgQXJtNjQ6
IEV4cGVyaW1lbnRhbA0KKw0KICMjIEd1ZXN0IFR5cGUNCiANCiAjIyMgeDg2L1BWDQotLSANCjIu
NTMuMA0K

