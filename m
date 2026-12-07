Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BF38606A31D
	for <xen-devel@archiver.kernel.org>; Mon,  7 Dec 2026 11:12:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=byeRZcuF
Received: from list by lists.xenproject.org with outflank-mailman.1517221.1706037 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaWdz-0006Td-Fg; Mon, 07 Dec 2026 11:12:31 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1517221.1706037; Mon, 07 Dec 2026 11:12:31 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaWdz-0006Se-7T; Mon, 07 Dec 2026 11:12:31 +0000
Received: by outflank-mailman (input) for mailman id 1517221;
 Mon, 07 Dec 2026 11:12:29 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Mykola_Kvach@epam.com>) id 1xaWdx-0005om-3V
 for xen-devel@lists.xenproject.org; Mon, 07 Dec 2026 11:12:29 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xaWdw-00FNVc-Ft
 for xen-devel@lists.xenproject.org; Mon, 07 Dec 2026 12:12:28 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b16948a-e002-0a2a0a5209dd-0a2a450cbeea-48
 for <xen-devel@lists.xenproject.org>; Mon, 07 Dec 2026 12:12:28 +0100
Received: from [40.107.162.113]
 (helo=PA4PR04CU001.outbound.protection.outlook.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b16949c-f479-0a2a450c0019-286ba271b5ea-3
 for <xen-devel@lists.xenproject.org>; Mon, 07 Dec 2026 12:12:28 +0100
Received: from DB3PR0302MB9208.eurprd03.prod.outlook.com
 (2603:10a6:10:430::13) by PAXPR03MB7888.eurprd03.prod.outlook.com with HTTP
 via P2P; Mon, 7 Dec 2026 11:12:23 +0000
Received: from DB3PR0302MB9208.eurprd03.prod.outlook.com
 ([fe80::f257:38e:c0af:df28]) by DB3PR0302MB9208.eurprd03.prod.outlook.com
 ([fe80::f257:38e:c0af:df28%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 11:12:23 +0000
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
 b=VZXtsj7XayUfPWCWHQVZv1oNMXj59GnDkDvTem66rgYyvL/OiBYGcNVAwUo0c6dt7fbVFGA+QKuPQPimqjyG4RzG6ixJbnwDOM8GSD46LUV6emQXpc9dNbluxugKZ11fom4bvZoY+i0qHKtJHP4NjsO3asq46TkcCwNS9DWvJyCbopACUpdM4ToY0M8EdNDqJPb8QYbDUDksYLrTZb0c4vgXW1RoyxWLxxcQ7KbPkL+uGW57zlPDyVuBWVnVF4fZxJB6CRsc5DlRZIFJygi0OuqaXeQZhDSwk5P0yrrZyaXBHkS+RmN4IQGqKPRgK3xtQRUKY90leO3RB4qcipuDKQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YQyyk0Tlkiqm5m0wZ1QQz4lMaOT6Oddk7F34dLV82S8=;
 b=GYl1fkaYnwAGgIdMnCdLGTldqx5QRstxeIbTdLrcqVCX0pZ0sYVu8mbo3SXRU2vFniOFtcJriCFlrXmpco2EsOOdbHGRw42qFbkfDTUkn/aj8BTInCEUvFIIaOS285P2hTkvRUJgRfK8htk5nfQOAzsDjrCiTMcqSYb00G2iEdk2bBnJrePCoXw07/ctGZ09WLCyrKjEk4I3VhKhLc0g48w7e/KwI/b9C86mLXuc4Xb8J1sHKJ3ME5aNr6RZjDqTSbmcaK+EEotr+cWidwLo2/Lp7+dlutkFDJhNwCY7TONEiqMsA42BY8cSNfgttsjpBfVpD86TzHVkNNHU0qZl8A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YQyyk0Tlkiqm5m0wZ1QQz4lMaOT6Oddk7F34dLV82S8=;
 b=byeRZcuFe8JUk+/6PnSF5ioM/1oiAY+1kEepnd5NAR8GEhpKHHVpbzlhXACfsXEL4wDs0iAkAq6blxeVUtn0Cwd4LUuYNdiy/8GQDJ3Jy2Eu/J87Z81fG5lxe/NvUwODbyv7mo4fzwkieAtX7b21396cPI09U6NOjjzDBh5I29AzQ1MXwHfXhmA+UL1vOsGLYgUush3TKQicGeKITKhx9RB5kif4PF4S1ZlVnYiqUxJDo2eK3l70E7G+qXs0qHR0zuogVqC9GhJVjBHfk6wpuzQlodwjp2/foH+JngUOfUJM5+iX3Cbe5Yhy8IE19HMbWUDDSPAe/sNV9VgfnU2dVA==
From: Mykola Kvach <Mykola_Kvach@epam.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Mykola Kvach <Mykola_Kvach@epam.com>, Andrew Cooper
	<andrew.cooper3@citrix.com>, Anthony PERARD <anthony.perard@vates.tech>,
	"michal.orzel | Guest" <michal.orzel@amd.com>, Jan Beulich
	<jbeulich@suse.com>, Julien Grall <julien@xen.org>,
	=?utf-8?B?Um9nZXIgUGF1IE1vbm7DqQ==?= <roger@xenproject.org>, Stefano
 Stabellini <sstabellini@kernel.org>, Volodymyr Babchuk
	<Volodymyr_Babchuk@epam.com>
Subject: [PATCH v15 04/15] xen/percpu: defer freeing per-CPU areas after
 resume failures
Thread-Topic: [PATCH v15 04/15] xen/percpu: defer freeing per-CPU areas after
 resume failures
Thread-Index: AQHdhjvUpROkWLIKL0KGpktQ93k6Yw==
Date: Mon, 7 Dec 2026 11:12:22 +0000
Message-ID: <20261207111141.115311-5-mykola_kvach@epam.com>
References: <20261207111141.115311-1-mykola_kvach@epam.com>
In-Reply-To: <20261207111141.115311-1-mykola_kvach@epam.com>
Accept-Language: en-US, uk-UA
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-traffictypediagnostic: DB3PR0302MB9208:EE_|PAXPR03MB7888:EE_
x-ms-publictraffictype: Email
client-request-id: 24e06ec6-d03e-47bf-931e-f28173f1b73e
request-id: 76a54209-d822-4e35-5905-08df5452f824
x-ms-office365-filtering-correlation-id: 76a54209-d822-4e35-5905-08df5452f824
x-ld-processed: b41b72d0-4e9f-4c26-8a69-f949f367c91d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|10067099003|38070700021|56012099006|261028144727099003|261021121427099003|261022075727099003|261026140227099003|261022105027099003|261026121527099003|261102123227099003|22082099003|18002099003|11063799006;
x-microsoft-antispam-message-info:
 1JcBbTLh8C5tFl+7WFNN08AAIrXH8zcEwqTADhkvWn8SK4ZBJW+XJpo/9O8AbDYOpx69bG9ymMDswUKhOgi72pqQGyKYosIQElRatrbH4CajCXhYo4lC1DO9uy2JPeXWA/peCGu+3j4MPvIPB80/SOLOxQywdBNws0NlC0QYhwvl9bYjscJZySgw/YzkHGZHze1vs+KqGWSg4UpbpjCy0VtK/YBAH/wiek+jTxvZpR2nV6n42YK/V6XkV0wfXcBvuR2Bou+PQGh1D402ILxISj36w7evbG+JpFbb46OtjI4+7FzSK2pPE/ca6xwnHkc3dSBgP/iLtIEftkmkRyDDwKPzJeqamzfpz3RDfCnWj/u0olNfdy3myIiosVchGd5G/fIoekbeWPFQ0WADoSbSRFr9en2SHgwYXmkjMUDxjsQ/ebEkrNQf8LRuSFvLuzT+/V6X8PNh0atuWx6Arhm/8XmvAVH/qDQZhGzLXExhTj3XTjqtSdWm3VJSr9+jwQBES2jl9bP4xDG/YJoXUpevKXGMOOzuR8UTpc+EDZXlOvZbdXrlUlg2MP3skyOAOtBxGH/3aRaXcCdgyGay4RhxMXNEt6tvaaHylzrg1xfmVLDASUWOCiPCK0jMtqvoYUblyXMDy/5LKssgBiaSvwXScQs1oiNRxpyTl2+g//OvyLEDhocVaUGLAom8rt3yXPhVJ9ZXUYbcsx4SDfnv0yiZGyeuSy1yYNQ4/Cw8V/37pTw=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(10067099003)(38070700021)(56012099006)(261028144727099003)(261021121427099003)(261022075727099003)(261026140227099003)(261022105027099003)(261026121527099003)(261102123227099003)(22082099003)(18002099003)(11063799006);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?NjFiU1hNY21wY3djM21DZEJhd0FpVEN6elo5YVl4Yk9XWU9JcFovNGltczl3?=
 =?utf-8?B?Mlcrb2VTQzZzc3F1ekQ5UmE3ZS9QWGV3OTVTSGVVSWgxclNLbmEyR09DaVBU?=
 =?utf-8?B?K1dNMHlpRStrZ3k0MUZ6TEh2OW01N3JIVDJLVkMvUWxoRzdydFBYejNjcG45?=
 =?utf-8?B?SnpYWEl4TWU0SHpsUzBTYWNsdktXbktMSmhCckdlRStPeWdWWkNWRU1lWElH?=
 =?utf-8?B?bG8rVU8rMW0zdUlIbHMrYlRabHNtU1A5dUM3RldmOTdZaS9tZ3VxdHAzRUNM?=
 =?utf-8?B?RXF0V3pleENwMENWZUlreGpNbzVFd2VISjBUZFg2TlhDRUg1bWpNaHNIVUF3?=
 =?utf-8?B?czNteG4xUC9GSjZpcEV0ZUE0MTZOQmxRV0cyZGk3SzZzK1dIOGIzUUkxQ0xo?=
 =?utf-8?B?WDRnWk1LZ2dKSGZPcmhOcG1FN1YzaXhtZmFVN2wyV0RHTWU4a0N1TkJkSjVs?=
 =?utf-8?B?WXQ4bUQ0bmZJYk5hTjQ3U3VRWHV0QzYvdDVBbnpnUlVVOHNlTjE3NlBBSGFO?=
 =?utf-8?B?amdSbU00bFI3TXpTa2x4S0JhS3VPSWRlam1OeXdMbGczMWFOV215ZVo2RWVn?=
 =?utf-8?B?amxqc25MMDVkcm4xcmhRRmV3TVdQME4xRUlTNU5OQWR4WW5OcWpwNGNJbHJK?=
 =?utf-8?B?Y3M4ZkhQbFUvdzZOSnN0S1NtUVM4NE5DcUdIWkxYK1dKRVF3YVdEZ1BLOCtN?=
 =?utf-8?B?UVJLNEhPdSszU09xc0c1K0NXN212RUFOaFkxK2lqVXVmRjFDUGE3S21IUFhi?=
 =?utf-8?B?VTFoVzVzY0ZwTXZiRCt4L2Q0TnFkdHAyc0tlWG1KRFFjZ25paytBVWNOZnJM?=
 =?utf-8?B?MjNTLzJSOFlySG9EWlRGZFRoZDJTT2htNm0zOU9vK2V4NEoxcTFNbFUzNjhX?=
 =?utf-8?B?WS8zdE5hZHdYQWdya3pPRCtER29relZ2TUZIU1kzQWx5eWlKVGNvcHEyT2d2?=
 =?utf-8?B?bnNDMitvM1lGZUdKdEo0YmhBT3FMaXVrNGU5ekZCUTBoQk5BbnRKRlhqVC9t?=
 =?utf-8?B?RUZwME5HTHFNRTFacmhvdTl2VFpJVmt1MVhERWw1NGFwRWFMdFNhSk4xUDMw?=
 =?utf-8?B?dGJkYmZ4YTJzM1RWV3BWU3F4dWh0RkJ5dmFVeUdIOXJ6T2lzMzlyT3doUHBW?=
 =?utf-8?B?Z3pRSHMwbzhSdktUdTJoQ1ZlTlRLMmRSL1hBTEZqUm1oSEwzTko1alU0Ykw5?=
 =?utf-8?B?TmVrL3RvNXljQWpVMnpWc2RJS3U5Rm13SjlWeExZd0FZR3RXVzAxZks3QWhB?=
 =?utf-8?B?ejMyT2tzMmRrY3lranhoOTdpUFJQaHRqOG5UckJmemxVUUxVR3BpcmpTYmtP?=
 =?utf-8?B?UVl4aXRRWUk5S3B0VjY4RWpkSmt5bVdDYUd3TERDQkxweWJDVzlkMC9GbHFE?=
 =?utf-8?B?WWMxdHFtZXZXYTFXcngvdE12YzlEZXRhdnhVaTA2TDA1eWlXVG42dkJnbUNI?=
 =?utf-8?B?NkloVW5yb3JnL0xPZVdvajlITW1wdkxGTHU3dkhVRDlKMkFuRDRNeUNWVmpi?=
 =?utf-8?B?MzVHYnFYejlRakVoeG1yTGx3NUZRZlRORzFObGY5OHhMUXpTRExUaDhFSGdS?=
 =?utf-8?B?S216SXpJM0cxcWpWNHV5K1AyQVhjZXdXZ2lJWTE5bjVMMWhEK2hpNlJqZTZr?=
 =?utf-8?B?cE9oUzV3UkxUZ3dnOFU0NWVxZElBMGJhUlliM0kvem5Hc0g0b2JYdXVNOXNm?=
 =?utf-8?B?RFhGcXVnSExqcmRQam9ENWZULzYyNWdSRWhHYzRmSHVOM29RUDZ2Nm1mYW0x?=
 =?utf-8?B?bXNLcWpESjBWelBITGZrNk93czhVUW5JWVNMd2hObDBLUTg3VFFCN1dUK1VJ?=
 =?utf-8?B?NTZFc2VhU1VyUnZ3Wm5IbXVzYlRiT1BVTmYzLzdMQnh2Ny9kcEx2QTdjMFEx?=
 =?utf-8?B?ZzFrWjN6ZkRMM29NMXhXcEhmUldqUllUL1NMQ2ZnQ2pLWDM0aUN0dllpbVdS?=
 =?utf-8?B?bEFnNEpza1RrZ3ZtdHhnMEdzNng2bHp5MGtsOFlHRGs5N1llYzF1akl3Vmlo?=
 =?utf-8?B?Z2FCdEJVaW5rdnFMSnZreTdqYVhWRnRNQy84V1ZpMnFjcy9mQmhYYXZJNkE3?=
 =?utf-8?B?Z3Qva1dtSU9wV0xKak8rdXJ6MG5ZalR3a0RjNUdUVUZQYmtBbHBDODhkODV6?=
 =?utf-8?B?SWQrQjRjNCswL0MrRHV6Ny9WWXdHVFFZNmlWT2ZFcXgzRFdRa0NwOHdSaE13?=
 =?utf-8?B?aDR2UTBhSU9UMEI2VGlXUHFPckhxK0VnVzFJZW9XR0dwSGFrd2lHM09SbHk2?=
 =?utf-8?B?QXhnNENlemxDRktoWlhrUm5lSHc1ZUpidElLbCtFcWEvOTVEd2ovTGZ1QU5w?=
 =?utf-8?Q?9gwAYE3e5MAE6kordK?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DB3PR0302MB9208.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 76a54209-d822-4e35-5905-08df5452f824
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Dec 2026 11:12:22.0686
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: CAUu2iuuVkZXUMRbyw2sj5E2taNJprpFZ9oIWpwHE2gmUYYf7fkg7i8CURJe1PJCRFlv9CTJnWPLyIWG39Letg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR03MB7888
X-purgate-ID: tlsNG-d25034/1796641948-51D34A5B-1D209601/0/0
X-purgate-type: clean
X-purgate-size: 2978
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Q1BVX1VQX0NBTkNFTEVEIG5vcm1hbGx5IGNvbXBsZXRlcyBjbGVhbnVwIGZvciBhIGZhaWxlZCBj
cHVfdXAoKQ0KYXR0ZW1wdC4gRHVyaW5nIHN5c3RlbSByZXN1bWUsIGl0IHVud2luZHMgdGhhdCBh
dHRlbXB0IGFuZCBmaW5hbA0KY2xlYW51cCBpcyBkZWZlcnJlZCB1bnRpbCBhbGwgQ1BVcyBoYXZl
IGJlZW4gdHJpZWQuIEF0IHRoYXQgcG9pbnQsDQplbmFibGVfbm9uYm9vdF9jcHVzKCkgc2VuZHMg
Q1BVX1JFU1VNRV9GQUlMRUQgZm9yIGVhY2ggQ1BVIHRoYXQNCmZhaWxlZCB0byByZXN1bWUsIHdo
aWxlIHN5c3RlbV9zdGF0ZSBpcyBzdGlsbCBTWVNfU1RBVEVfcmVzdW1lLg0KDQpPbiBhcmNoaXRl
Y3R1cmVzIHdoaWNoIGRvIG5vdCBwYXJrIG9mZmxpbmUgQ1BVcywgYm90aCBub3RpZmljYXRpb25z
DQpxdWV1ZSBmcmVlX3BlcmNwdV9hcmVhKCkuIFRoZSByZWxlYXNlIG1ldGFkYXRhLCBpbmNsdWRp
bmcgdGhlIHJjdV9oZWFkLA0KaXMgc3RvcmVkIGluIHRoYXQgQ1BVJ3MgcGVyLUNQVSBhcmVhLiBU
aGUgZmlyc3QgY2FsbGJhY2sgbWF5IGFscmVhZHkNCmhhdmUgZnJlZWQgdGhlIGFyZWEgd2hlbiB0
aGUgc2Vjb25kIG5vdGlmaWNhdGlvbiBhcnJpdmVzLCBvciB0aGUgc2FtZQ0KcmN1X2hlYWQgbWF5
IGJlIHF1ZXVlZCB0d2ljZS4gVGhlIENQVV9SRVNVTUVfRkFJTEVEIGNhbGxiYWNrcyBhbHNvIG5l
ZWQNCnRoZSBhcmVhIHRvIGNsZWFuIHVwIHRpbWVycyBhbmQgQ1BVLXBvb2wgc3RhdGUuDQoNClNr
aXAgdGhlIHBlci1DUFUgcmVsZWFzZSBmb3IgQ1BVX1VQX0NBTkNFTEVEIGR1cmluZyByZXN1bWUu
IExldA0KQ1BVX1JFU1VNRV9GQUlMRUQgcmVsZWFzZSB0aGUgYXJlYSBhZnRlciB0aGUgb3RoZXIg
Y2xlYW51cCBjYWxsYmFja3MuDQoNClRoaXMgcHJlcGFyZXMgdGhlIGNvbW1vbiBjb2RlIGZvciBB
cm0gc3lzdGVtIHN1c3BlbmQuIHg4NiBwYXJrcyBvZmZsaW5lDQpDUFVzLCBzbyB0aGUgcGVyLUNQ
VSBub3RpZmllciBkb2VzIG5vdCBjYWxsIGZyZWVfcGVyY3B1X2FyZWEoKSBmb3IgZWl0aGVyDQpD
UFVfVVBfQ0FOQ0VMRUQgb3IgQ1BVX1JFU1VNRV9GQUlMRUQuDQoNClNpZ25lZC1vZmYtYnk6IE15
a29sYSBLdmFjaCA8bXlrb2xhX2t2YWNoQGVwYW0uY29tPg0KUmV2aWV3ZWQtYnk6IFZvbG9keW15
ciBCYWJjaHVrIDx2b2xvZHlteXJfYmFiY2h1a0BlcGFtLmNvbT4NCi0tLQ0KQ2hhbmdlcyBpbiBW
MTQ6DQotIENsYXJpZnkgdGhhdCB4ODYgc2tpcHMgZnJlZV9wZXJjcHVfYXJlYSgpIGZvciBDUFVf
VVBfQ0FOQ0VMRUQgYW5kDQogIENQVV9SRVNVTUVfRkFJTEVELg0KLSBSZW1vdmUgdGhlIGJsYW5r
IGxpbmUgYWZ0ZXIgZmFsbHRocm91Z2guIE5vIGZ1bmN0aW9uYWwgY2hhbmdlLg0KDQpDaGFuZ2Vz
IGluIHYxMzoNCi0gTmV3IHBhdGNoLg0KLS0tDQogeGVuL2NvbW1vbi9wZXJjcHUuYyB8IDggKysr
KysrKysNCiAxIGZpbGUgY2hhbmdlZCwgOCBpbnNlcnRpb25zKCspDQoNCmRpZmYgLS1naXQgYS94
ZW4vY29tbW9uL3BlcmNwdS5jIGIveGVuL2NvbW1vbi9wZXJjcHUuYw0KaW5kZXggZjE4MGYzNzI1
My4uNzU3ZGUxMTFkYiAxMDA2NDQNCi0tLSBhL3hlbi9jb21tb24vcGVyY3B1LmMNCisrKyBiL3hl
bi9jb21tb24vcGVyY3B1LmMNCkBAIC04Miw2ICs4MiwxNCBAQCBzdGF0aWMgaW50IGNmX2NoZWNr
IGNwdV9wZXJjcHVfY2FsbGJhY2soDQogICAgICAgICBicmVhazsNCiANCiAgICAgY2FzZSBDUFVf
VVBfQ0FOQ0VMRUQ6DQorICAgICAgICAvKg0KKyAgICAgICAgICogT24gcmVzdW1lLCBDUFVfUkVT
VU1FX0ZBSUxFRCBpcyBzZW50IGFmdGVyIGFsbCBDUFVzIGhhdmUgYmVlbg0KKyAgICAgICAgICog
dHJpZWQuIEtlZXAgdGhlIGFyZWEgYWxpdmUgZm9yIGl0cyBjbGVhbnVwIGNhbGxiYWNrcyBhbmQg
bGV0DQorICAgICAgICAgKiB0aGF0IG5vdGlmaWNhdGlvbiByZWxlYXNlIGl0Lg0KKyAgICAgICAg
ICovDQorICAgICAgICBpZiAoIHN5c3RlbV9zdGF0ZSA9PSBTWVNfU1RBVEVfcmVzdW1lICkNCisg
ICAgICAgICAgICBicmVhazsNCisgICAgICAgIGZhbGx0aHJvdWdoOw0KICAgICBjYXNlIENQVV9E
RUFEOg0KICAgICBjYXNlIENQVV9SRVNVTUVfRkFJTEVEOg0KICAgICAgICAgaWYgKCAhcGFya19v
ZmZsaW5lX2NwdXMgJiYgc3lzdGVtX3N0YXRlICE9IFNZU19TVEFURV9zdXNwZW5kICkNCi0tIA0K
Mi41My4wDQo=

