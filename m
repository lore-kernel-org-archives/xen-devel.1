Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64928606A31F
	for <xen-devel@archiver.kernel.org>; Mon,  7 Dec 2026 11:12:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=GIZaTFhy
Received: from list by lists.xenproject.org with outflank-mailman.1517225.1706063 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaWe2-000731-3u; Mon, 07 Dec 2026 11:12:34 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1517225.1706063; Mon, 07 Dec 2026 11:12:34 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaWe1-000709-QC; Mon, 07 Dec 2026 11:12:33 +0000
Received: by outflank-mailman (input) for mailman id 1517225;
 Mon, 07 Dec 2026 11:12:32 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Mykola_Kvach@epam.com>) id 1xaWe0-0006bZ-3Y
 for xen-devel@lists.xenproject.org; Mon, 07 Dec 2026 11:12:32 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xaWdz-00A34Q-Fi
 for xen-devel@lists.xenproject.org; Mon, 07 Dec 2026 12:12:31 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b169497-2eae-0a2a0a5409dd-0a2a4509c7d4-18
 for <xen-devel@lists.xenproject.org>; Mon, 07 Dec 2026 12:12:31 +0100
Received: from [52.101.66.135]
 (helo=DUZPR83CU001.outbound.protection.outlook.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b16949f-be1a-0a2a45090019-34654287820d-3
 for <xen-devel@lists.xenproject.org>; Mon, 07 Dec 2026 12:12:31 +0100
Received: from DB3PR0302MB9208.eurprd03.prod.outlook.com
 (2603:10a6:10:430::13) by AS8PR03MB7571.eurprd03.prod.outlook.com with HTTP
 via P2P; Mon, 7 Dec 2026 11:12:26 +0000
Received: from DB3PR0302MB9208.eurprd03.prod.outlook.com
 ([fe80::f257:38e:c0af:df28]) by DB3PR0302MB9208.eurprd03.prod.outlook.com
 ([fe80::f257:38e:c0af:df28%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 11:12:25 +0000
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
 b=FHJt/Mrk7EBZwAun/MtGDRY+AbNY3xfTnq1wPxxP1t/8m64yroxeLoKZvX7CU8pSQ7QQ5kHpPNYVp8aW4k9UDrUScF3BD6npq/A8M5B8K7TvJpghlZ3h32+BaBFiYrOrCnM2cIQY6Ws1CH+3tkWAJLY2r9/vUZotWcRqAWtDudLESq9ZF3RfmxBI9zuSyqGTQb6rJ5UKBN0vLSqirMlFrRvLHnEc5POcc9+0G3G+zrVm+H/yM81V+c/fRUuJ8P6jM4+QXTkkxpwx2VY4j2MxLQgShrfS6cZxYGPGwYM62ia3zWdswiyMewLxPBCfO08eqLDEazJOhJZc6bKEcprxdw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OxbftVabo0Iq95qONmVxYcaUvcbm+FXNrSmc1pXVw5k=;
 b=kDrbM+x+SawUEtXS1vPsuW2R+xLH+S5y39lVOQ80F+aZfPWMj3kmszIdo3p6EP2RGPVW1RPPeykRti+efModDPFMacDG8mfbuX/BOAXOVqTVYDUR3RmX2aIgVqyGzUgqtZp4TgaMqByfl1w92eRVpyVGK+5G65Lbr3FuJrP7fuIWUEjoxESXxnr987r3arWtJS1g1ww1J+Ivl8cinMFFo6awo2fWLeNXdeQTONZghkFtSa0zwzNedbW0PbHLkm6eUJfsfBcXBGyoKOyinf4WPm5sG1XqZhaXAOaWPxWVzGfe9edKBIqHwRc1Cu3xJ2juRwNEdgQvoXHH7feF6vhUsA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=OxbftVabo0Iq95qONmVxYcaUvcbm+FXNrSmc1pXVw5k=;
 b=GIZaTFhyGSXjP9+ln75kUpumcOlF8HjTwMxjxqhJFWxCtFYQmbHDEYbr3MI0FYiLWBDR3bgE/2McERxsxXnzqQaG9BVfyQ1o7yvuazLH+qTofb6O513p4ia84Et/mZDB6N8dZWh3DSqR28nat/C5B+zw7BBqdaNaiNxXd1fIrZLHzGRZ6vZV7VwnSZlrnITN7/2mu30FqCKN0MiuVCQBJ0vVmqUQGrOGLHo3WFvdg93xtoAteYQhO8UGQaCwoBZ1s5YPKN/5p28zffjABi1y3DL9L0otNZ04MrAnx/Gfev6KDaY/x86ufTj3fJ5AfXwJrlcm5McjMA5skLXbiw69HQ==
From: Mykola Kvach <Mykola_Kvach@epam.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Mykola Kvach <Mykola_Kvach@epam.com>, Volodymyr Babchuk
	<Volodymyr_Babchuk@epam.com>, Bertrand Marquis <bertrand.marquis@arm.com>,
	Jens Wiklander <jenswi@kernel.org>, Stefano Stabellini
	<sstabellini@kernel.org>, Julien Grall <julien@xen.org>, "michal.orzel |
 Guest" <michal.orzel@amd.com>, Luca Fancellu <luca.fancellu@arm.com>
Subject: [PATCH v15 08/15] xen/arm: ffa: fix notification SRI across CPU
 hotplug/suspend
Thread-Topic: [PATCH v15 08/15] xen/arm: ffa: fix notification SRI across CPU
 hotplug/suspend
Thread-Index: AQHdhjvVW1ezrgSPsUOL52M98IRI4A==
Date: Mon, 7 Dec 2026 11:12:23 +0000
Message-ID: <20261207111141.115311-9-mykola_kvach@epam.com>
References: <20261207111141.115311-1-mykola_kvach@epam.com>
In-Reply-To: <20261207111141.115311-1-mykola_kvach@epam.com>
Accept-Language: en-US, uk-UA
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-traffictypediagnostic: DB3PR0302MB9208:EE_|AS8PR03MB7571:EE_
x-ms-publictraffictype: Email
client-request-id: f7ab5bbe-635b-4c8e-965a-7070001e9e55
request-id: 77f22a18-7edd-4a97-066d-08df5452f96e
x-ms-office365-filtering-correlation-id: 77f22a18-7edd-4a97-066d-08df5452f96e
x-ld-processed: b41b72d0-4e9f-4c26-8a69-f949f367c91d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|376014|23010399003|1800799024|11063799006|261009223027099003|261021123027099003|261021121427099003|22082099003|18002099003|261102123227099003|56012099006|261022105027099003|261026140227099003|261026121527099003|261028144727099003|10067099003|38070700021;
x-microsoft-antispam-message-info:
 hygepfa9JZaCq4sls3Rfu/iVQQf4TOuuGaLJMals63iZWtNgtG/j0Xc00mRtVwx6zkfNXas6g+MXMGHeAtn3g33miu8L+4t6yJ1GTHylz+3eHgAcs83RW97dekAYCfWtS7rzxaKnPMrlaiC08b5aPPAOsL/QRDoDDORI5rR1Z9XnMAPJWWKKsM3ZtVT8i1OlcvSgXhKu5OE0gV/c+s1oTQkJGq4GrZB0Pdn/qJ1ZScN2llozlXpuVEuMCnaL21dEAAMkiWgj+TsUrKvrEMkVZxrGzX3UW9Ibs5yrob3PHCyhKSgDH5N0GNZEJqz4J7Qtm2SyddlasrIGSK3WjHaHMdjV1QsicKS5XfY9VJ/mI2bYM39kqccfpuJ/L3A3THeKgNDcZET0/ABljrq7uTrP7G2JeBq6bhM+Uzz74bDaM0q32qXZHSQl7o0ynMckwvQajrQ0ZAgKKj06vX0ISyclI4ww/Cps+zPOJ/05qRyWQPjoAjkVx3sn2HmQU5hGQouBPRueoLlIe0v/QrTKMpCPYWT0EufkdO7ea5TK0egvRl+uA7HTJfe2KqMnw8hI/P4gIk42gHCeYWU+Wq5sAYwQdKT1tEmJDa++eRjW9bGSJbMM7HboWQkF6fIqY66oQ5aeqlSvw1x9V9OctnHQLl9rHpwpdvGsAsZ4vRV8bMrMQEyELELD4LmCDpO3r07e45Uo80jgn0gKy9da33nZOfIwST9fNoZ2+ok46fAy9VJ38MQ=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(23010399003)(1800799024)(11063799006)(261009223027099003)(261021123027099003)(261021121427099003)(22082099003)(18002099003)(261102123227099003)(56012099006)(261022105027099003)(261026140227099003)(261026121527099003)(261028144727099003)(10067099003)(38070700021);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?RHRKTWkxMmZQbXVrck1vdkxiY1RJOVVUQjJobTIwRHplaFFFWVNuT0FrcXpz?=
 =?utf-8?B?anFyd0s5WG5ONnU1Szc4amhtdmIydkNTQklVc2NBamNNTkNuQzdoL2tHQmhL?=
 =?utf-8?B?a0ROd3pTdlRsVUY5eHBWd2drQmQwYXM3NlZJOFVPOERiT1ZwenQ0MEMyRTNk?=
 =?utf-8?B?ekxrSnk3NUszVjR4VjZVY3JGdkFpeW5zRDk3ZVJuTElybHFTM3dlYW9hVlhW?=
 =?utf-8?B?S202b1FNT2JXU0I3N01XbVlndGxhbXhuY3hHSmw4aFNjUHUreWJWakJRdmVt?=
 =?utf-8?B?R08zaDV2bnNzblJoUzQvVlRJRGhodHltNjY3d3dxM05ZYzVIZEtML3ZkK0po?=
 =?utf-8?B?UXorT2hiWEVtYldZZjd3QnFieTF6UzVkNGdyNnR3S1U0ZVNVMVZLY1ljTm8r?=
 =?utf-8?B?RzdoL0E0M0ZSRlFKNlVsc3dDWWJSWWNrRXVqdHdsUHltdS95T2NqNGtGbXA0?=
 =?utf-8?B?TkdQell1NU1rZzVBV2hUVWdUaUNGUFBGQVVsN0lOL29TYjk0bUQxMHJzM1gv?=
 =?utf-8?B?eVFsb2ptUDY2NjA0YTRyUUdtelRiUmJhV3IvazZQekRhYXV1WUhpd094d05v?=
 =?utf-8?B?UTg1Q3hZM1NNa2Y5WWQwV2tPb3ZWeFVZQTE2WFNQYzlrTlIwS1BVQm03VXk4?=
 =?utf-8?B?bm0rdUhuZ0hsTHZyU3JXZ0tFbVJiMVYxOUxCUytVZGlUekJvaU1MWVdMZSs3?=
 =?utf-8?B?ZU1wdmJCcUtlWHlFcjdZMThkR1FWS1ZsV0JjaEpUejVKY3R6VVVPNm92MlE0?=
 =?utf-8?B?RlRtdDBoY0tIQ2lkRWUwNFNEc2hJUG9vY1JtenAzVEd6Zmh5QmNPWG5Zci8z?=
 =?utf-8?B?OURTeXFRd2dWT0lKME04ZmROUTJPZFVpSXdXQkFMNkR6VW5PQzIvdEtyL2RX?=
 =?utf-8?B?RHlWUXRCMy9EbTZ5N0liZThZMkNHRUplN0dQVmR3bWJyYnAxTUltT1A1THAz?=
 =?utf-8?B?a2YzVU9IOUphWmUwTE84eDhPcVVuZmg3TGtIRGpCam1yLzVBZlBGNDBrU2Rz?=
 =?utf-8?B?ejZrcVZnbnlXT2FvN0xCUjY3Z09jUHZsekVONkZ6MkZKa2FLdHBKYlJRNk45?=
 =?utf-8?B?cnpSdkNzRVQ4V2xXWnNGV3dwekZTWVlRQWFtK0tERmZUUlBCVDErbXNyZm5Y?=
 =?utf-8?B?bGExTG1qK2NHcFU3K2tRdGtuVkx4R1NCbm0vRk8zdTd1WjdvSEhNc1BBOW9h?=
 =?utf-8?B?N00rQVZKbFhQUzJjQW1BU3owTHNVZTdJdUUrZ3FteXlFbnUwWVNpNFVXQlBq?=
 =?utf-8?B?WkloOC9zQlZHTGlBT2ViVVdPS3lRY0w5YmNrWHlTbnh0cWN4MlZRVi9wU2VY?=
 =?utf-8?B?UHVQVHN6VFFObjJxRnpOeWo5UGdjK0dzaFFFYS9GS0JuYm1HRGNXZWdPNHU2?=
 =?utf-8?B?Y0pGeVhPYi94WmNuai9idDZXckszSGFvRmpEU3VnZ3V1RWx6ZThqSmR1d2hm?=
 =?utf-8?B?VXBZMTEveUVKZnZTL2lvUHkyM2M1R1dzdUFlUktpbzJ3WklDeVJqVyt5VnVH?=
 =?utf-8?B?ajRSdFhHeUh0SVpxUVBuYnpJQ3FlQTJFVXg3dnBSN3pjL3VkWUdTd1M0b3Br?=
 =?utf-8?B?a2hzdDdLeE9XRC9nMmI0OEV1Qjk2VHdSM3NycVBJWVhtTUdXTkpEMXltenhL?=
 =?utf-8?B?a2pvS3A3czZaRDNrOUxLdGRVTXFjeGhITnFibmo1NGVNWmYxWWlNdldRMGk5?=
 =?utf-8?B?L2JpZnpwV1FnRWlhL2FtQldRbHFBU3NOY3Z5bHFPdXl4cVZtdWFyT2RuRi92?=
 =?utf-8?B?ckxZbDU4aFFJaUk0cm42NDNNbXVIQ3ZxeDhFOWx2RndETTJDQ1dqRktrQWRm?=
 =?utf-8?B?YTFFYjhINVVnNkdUNERVRURqTWo4c1RnVzE2aDhOYUZySU8rMGFyTWVLZDFt?=
 =?utf-8?B?K0F5Q1MzMEgwb1ZnakQ1MTBGNkFzSHZyVGxaK2RLRWFkY3BTTC9pSHdPemZt?=
 =?utf-8?B?ak1rUmFBQklyK0E1bUFaRWxjNWZ1SGs4dWJYVjJMeW41SjdkQTd6R3V5R1hP?=
 =?utf-8?B?b3oxMFZSdTZGNVlncThLMThwL1ZKRGttdHJxckN2R0I3MmFiUmxpSHhvTFpk?=
 =?utf-8?B?bHdhRnoyNFdiQloydUgwVUVZbUR0bXFIVWJzRjJmM1M1UDhmZGVveVRwbDZn?=
 =?utf-8?B?a0h3Z0MwdGZQUjNrTE1WRnlVeWNYT0dLcUZUVmxZMk9SVDlxTXVORFBrU2M2?=
 =?utf-8?B?NGZHdUJYTi9Ja2UyZTcxekVUK1JDVVdMbW9WQiszRHB1R2RzbEY0NEc1Wm5E?=
 =?utf-8?B?cXhNUXByVWtmZjF6Mm5LcElGVlE5L0pmQmZLbUw5NXArR0hrTEdTTWIrWnU1?=
 =?utf-8?B?aUN2ZUNvSzBERzJlYkxVYlI1ejlraDc2Z1EzR2NtdzBNaXVMSm1Hdz09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DB3PR0302MB9208.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 77f22a18-7edd-4a97-066d-08df5452f96e
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Dec 2026 11:12:23.9390
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: CCawaDUx+tb2C3DZTCOAYaw5jgR+RRx/gnXw26zO7m3dwDhF9pjYsfYGM0jKpyJVZHYUoAuuj6N0RIXDU8OhBw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR03MB7571
X-purgate-ID: tlsNG-bad1c0/1796641951-BE8D9034-A8B0BB46/0/0
X-purgate-type: clean
X-purgate-size: 5100
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhlIEZGLUEgbm90aWZpY2F0aW9uIFNSSSBpbnRlcnJ1cHQgaGFuZGxlciB3YXMgbm90IGNvcnJl
Y3RseSB0aWVkIHRvDQpDUFUgaG90cGx1ZyBhbmQgc3VzcGVuZC9yZXN1bWUuIEFzIGEgcmVzdWx0
LCBDUFVzIGdvaW5nIG9mZmxpbmUgYW5kDQpiYWNrIG9ubGluZSBjb3VsZCBlbmQgdXAgd2l0aCBz
dGFsZSBvciBtaXNzaW5nIGhhbmRsZXJzLCBicmVha2luZw0KZGVsaXZlcnkgb2YgRkYtQSBub3Rp
ZmljYXRpb25zLg0KDQpTaWduZWQtb2ZmLWJ5OiBNeWtvbGEgS3ZhY2ggPG15a29sYV9rdmFjaEBl
cGFtLmNvbT4NClJldmlld2VkLWJ5OiBMdWNhIEZhbmNlbGx1IDxsdWNhLmZhbmNlbGx1QGFybS5j
b20+DQpSZXZpZXdlZC1ieTogQmVydHJhbmQgTWFycXVpcyA8YmVydHJhbmQubWFycXVpc0Bhcm0u
Y29tPg0KLS0tDQpDaGFuZ2VzIGluIFYxMzoNCi0gVXNlIGZhbHNlIGZvciBmcmVlX29uX3JlbGVh
c2UgKE1JU1JBIFJ1bGUgMTAuMykuIE5vIGZ1bmN0aW9uYWwgY2hhbmdlLg0KLSBFeHBsaWNpdGx5
IGRpc2NhcmQgcmVxdWVzdF9zcmlfaXJxKCkncyByZXN1bHQgb24gc2Vjb25kYXJ5IENQVXMuIFRo
ZQ0KICBoZWxwZXIgbG9ncyBlcnJvcnMsIHByZXNlcnZpbmcgdGhlIGV4aXN0aW5nIGJlaGF2aW9y
IChNSVNSQSBSdWxlIDE3LjcpLg0KICBObyBmdW5jdGlvbmFsIGNoYW5nZS4NCi0gRXhwbGFpbiB3
aHkgdGhlIG5vdGlmaWVyIGlnbm9yZXMgb3RoZXIgQ1BVIGV2ZW50cyAoTUlTUkEgUnVsZSAxNi40
KS4gTm8NCiAgZnVuY3Rpb25hbCBjaGFuZ2UuDQotLS0NCiB4ZW4vYXJjaC9hcm0vdGVlL2ZmYV9u
b3RpZi5jIHwgNjMgKysrKysrKysrKysrKysrKysrKysrKysrKysrKystLS0tLS0tDQogMSBmaWxl
IGNoYW5nZWQsIDUxIGluc2VydGlvbnMoKyksIDEyIGRlbGV0aW9ucygtKQ0KDQpkaWZmIC0tZ2l0
IGEveGVuL2FyY2gvYXJtL3RlZS9mZmFfbm90aWYuYyBiL3hlbi9hcmNoL2FybS90ZWUvZmZhX25v
dGlmLmMNCmluZGV4IGM2NGJjMzlmMDMuLjFlYzQ1NWQyYWQgMTAwNjQ0DQotLS0gYS94ZW4vYXJj
aC9hcm0vdGVlL2ZmYV9ub3RpZi5jDQorKysgYi94ZW4vYXJjaC9hcm0vdGVlL2ZmYV9ub3RpZi5j
DQpAQCAtMzYwLDEwICszNjAsMjggQEAgc3RhdGljIGludDMyX3QgZmZhX25vdGlmaWNhdGlvbl9i
aXRtYXBfZGVzdHJveSh1aW50MTZfdCB2bV9pZCkNCiAgICAgcmV0dXJuIGZmYV9zaW1wbGVfY2Fs
bChGRkFfTk9USUZJQ0FUSU9OX0JJVE1BUF9ERVNUUk9ZLCB2bV9pZCwgMCwgMCwgMCk7DQogfQ0K
IA0KLXZvaWQgZmZhX25vdGlmX2luaXRfaW50ZXJydXB0KHZvaWQpDQorc3RhdGljIERFRklORV9Q
RVJfQ1BVX1JFQURfTU9TVExZKHN0cnVjdCBpcnFhY3Rpb24sIHNyaV9pcnEpOw0KKw0KK3N0YXRp
YyBpbnQgcmVxdWVzdF9zcmlfaXJxKHZvaWQpDQogew0KICAgICBpbnQgcmV0Ow0KKyAgICBzdHJ1
Y3QgaXJxYWN0aW9uICpzcmlfYWN0aW9uID0gJnRoaXNfY3B1KHNyaV9pcnEpOw0KKw0KKyAgICBz
cmlfYWN0aW9uLT5uYW1lID0gIkZGLUEgbm90aWYiOw0KKyAgICBzcmlfYWN0aW9uLT5oYW5kbGVy
ID0gbm90aWZfaXJxX2hhbmRsZXI7DQorICAgIHNyaV9hY3Rpb24tPmRldl9pZCA9IE5VTEw7DQor
ICAgIHNyaV9hY3Rpb24tPmZyZWVfb25fcmVsZWFzZSA9IGZhbHNlOw0KKw0KKyAgICByZXQgPSBz
ZXR1cF9pcnEobm90aWZfc3JpX2lycSwgMCwgc3JpX2FjdGlvbik7DQorICAgIGlmICggcmV0ICkN
CisgICAgICAgIHByaW50ayhYRU5MT0dfRVJSICJmZmE6IHNldHVwX2lycSBpcnEgJXUgZmFpbGVk
OiBlcnJvciAlZFxuIiwNCisgICAgICAgICAgICAgICBub3RpZl9zcmlfaXJxLCByZXQpOw0KKw0K
KyAgICByZXR1cm4gcmV0Ow0KK30NCiANCit2b2lkIGZmYV9ub3RpZl9pbml0X2ludGVycnVwdCh2
b2lkKQ0KK3sNCiAgICAgaWYgKCBmd19ub3RpZl9lbmFibGVkICYmIG5vdGlmX3NyaV9pcnEgPCBO
Ul9HSUNfU0dJICkNCiAgICAgew0KICAgICAgICAgLyoNCkBAIC0zNzYsMTQgKzM5NCwzNyBAQCB2
b2lkIGZmYV9ub3RpZl9pbml0X2ludGVycnVwdCh2b2lkKQ0KICAgICAgICAgICogcGVuZGluZywg
d2hpbGUgdGhlIFNQTUMgaW4gdGhlIHNlY3VyZSB3b3JsZCB3aWxsIG5vdCBub3RpY2UgdGhhdA0K
ICAgICAgICAgICogdGhlIGludGVycnVwdCB3YXMgbG9zdC4NCiAgICAgICAgICAqLw0KLSAgICAg
ICAgcmV0ID0gcmVxdWVzdF9pcnEobm90aWZfc3JpX2lycSwgMCwgbm90aWZfaXJxX2hhbmRsZXIs
ICJGRi1BIG5vdGlmIiwNCi0gICAgICAgICAgICAgICAgICAgICAgICAgIE5VTEwpOw0KLSAgICAg
ICAgaWYgKCByZXQgKQ0KLSAgICAgICAgICAgIHByaW50ayhYRU5MT0dfRVJSICJmZmE6IHJlcXVl
c3RfaXJxIGlycSAldSBmYWlsZWQ6IGVycm9yICVkXG4iLA0KLSAgICAgICAgICAgICAgICAgICBu
b3RpZl9zcmlfaXJxLCByZXQpOw0KKyAgICAgICAgKHZvaWQpcmVxdWVzdF9zcmlfaXJxKCk7DQor
ICAgIH0NCit9DQorDQorc3RhdGljIHZvaWQgZGVpbml0X2ZmYV9ub3RpZl9pbnRlcnJ1cHQodm9p
ZCkNCit7DQorICAgIGlmICggZndfbm90aWZfZW5hYmxlZCAmJiBub3RpZl9zcmlfaXJxIDwgTlJf
R0lDX1NHSSApDQorICAgICAgICByZWxlYXNlX2lycShub3RpZl9zcmlfaXJxLCBOVUxMKTsNCit9
DQorDQorc3RhdGljIGludCBjcHVfZmZhX25vdGlmX2NhbGxiYWNrKHN0cnVjdCBub3RpZmllcl9i
bG9jayAqbmZiLA0KKyAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICB1bnNpZ25lZCBs
b25nIGFjdGlvbiwNCisgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgdm9pZCAqaGNw
dSkNCit7DQorICAgIHN3aXRjaCAoIGFjdGlvbiApDQorICAgIHsNCisgICAgY2FzZSBDUFVfRFlJ
Tkc6DQorICAgICAgICBkZWluaXRfZmZhX25vdGlmX2ludGVycnVwdCgpOw0KKyAgICAgICAgYnJl
YWs7DQorICAgIGRlZmF1bHQ6DQorICAgICAgICAvKiBJZ25vcmUgb3RoZXIgQ1BVIGV2ZW50cy4g
Ki8NCisgICAgICAgIGJyZWFrOw0KICAgICB9DQorDQorICAgIHJldHVybiBOT1RJRllfRE9ORTsN
CiB9DQogDQorc3RhdGljIHN0cnVjdCBub3RpZmllcl9ibG9jayBjcHVfZmZhX25vdGlmX25mYiA9
IHsNCisgICAgLm5vdGlmaWVyX2NhbGwgPSBjcHVfZmZhX25vdGlmX2NhbGxiYWNrLA0KK307DQor
DQogdm9pZCBmZmFfbm90aWZfaW5pdCh2b2lkKQ0KIHsNCiAgICAgY29uc3Qgc3RydWN0IGFybV9z
bWNjY18xXzJfcmVncyBhcmcgPSB7DQpAQCAtNDE2LDEzICs0NTcsMTEgQEAgdm9pZCBmZmFfbm90
aWZfaW5pdCh2b2lkKQ0KICAgICAgICAgICAgICAgICByZXR1cm47DQogICAgICAgICAgICAgfQ0K
ICAgICAgICAgfQ0KLSAgICAgICAgcmV0ID0gcmVxdWVzdF9pcnEoaXJxLCAwLCBub3RpZl9pcnFf
aGFuZGxlciwgIkZGLUEgbm90aWYiLCBOVUxMKTsNCi0gICAgICAgIGlmICggcmV0ICkNCi0gICAg
ICAgIHsNCi0gICAgICAgICAgICBwcmludGsoWEVOTE9HX0VSUiAiZmZhOiByZXF1ZXN0X2lycSBp
cnEgJXUgZmFpbGVkOiBlcnJvciAlZFxuIiwNCi0gICAgICAgICAgICAgICAgICAgaXJxLCByZXQp
Ow0KKw0KKyAgICAgICAgaWYgKCByZXF1ZXN0X3NyaV9pcnEoKSApDQogICAgICAgICAgICAgcmV0
dXJuOw0KLSAgICAgICAgfQ0KKw0KKyAgICAgICAgcmVnaXN0ZXJfY3B1X25vdGlmaWVyKCZjcHVf
ZmZhX25vdGlmX25mYik7DQogICAgICAgICBmd19ub3RpZl9lbmFibGVkID0gdHJ1ZTsNCiAgICAg
fQ0KIH0NCi0tIA0KMi41My4wDQo=

