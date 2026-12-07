Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAA12606A31D
	for <xen-devel@archiver.kernel.org>; Mon,  7 Dec 2026 11:12:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=QxhQ1HxS
Received: from list by lists.xenproject.org with outflank-mailman.1517239.1706103 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaWeA-0000FA-RN; Mon, 07 Dec 2026 11:12:42 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1517239.1706103; Mon, 07 Dec 2026 11:12:42 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaWeA-0000EC-Jg; Mon, 07 Dec 2026 11:12:42 +0000
Received: by outflank-mailman (input) for mailman id 1517239;
 Mon, 07 Dec 2026 11:12:41 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Mykola_Kvach@epam.com>) id 1xaWe9-00006k-7x
 for xen-devel@lists.xenproject.org; Mon, 07 Dec 2026 11:12:41 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xaWe8-008dky-Kf
 for xen-devel@lists.xenproject.org; Mon, 07 Dec 2026 12:12:40 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b1694a4-8faa-0a2a0a5109dd-0a2a4502a6da-14
 for <xen-devel@lists.xenproject.org>; Mon, 07 Dec 2026 12:12:40 +0100
Received: from [52.101.83.111]
 (helo=GVXPR05CU001.outbound.protection.outlook.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b1694a8-4900-0a2a45020019-3465536fe2ec-3
 for <xen-devel@lists.xenproject.org>; Mon, 07 Dec 2026 12:12:40 +0100
Received: from DB3PR0302MB9208.eurprd03.prod.outlook.com
 (2603:10a6:10:430::13) by GVXPR03MB8305.eurprd03.prod.outlook.com with HTTP
 via P2P; Mon, 7 Dec 2026 11:12:31 +0000
Received: from DB3PR0302MB9208.eurprd03.prod.outlook.com
 ([fe80::f257:38e:c0af:df28]) by DB3PR0302MB9208.eurprd03.prod.outlook.com
 ([fe80::f257:38e:c0af:df28%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 11:12:31 +0000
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
 b=uV0M2VZhrRv8V01n1wNu8FDFglKfvg+6TJrkIOcWrOfM0mmqT700RcX74vS7P/H+N/WTzaQdnUF/zelorSxYjBLMlXyMFiTsuprJ4wrh7hnc9oj7dtm/fqWBglOpbwoQ+fMbhHLyn6XreUjlC+YPL+XBnfSMzPg53HSeWTq+A67d9+Triheu2A1GnuPTQQCw9obJxUUnmV45b5rilPsV4qt/4icKzkngy9QdkIUHMDkVWTUMXyu+YAv+/wNR1nTMpymfDAWtRF0lCwPG86TyHIQE9vRCwlR9a3SHk2LZuZnKCiI0+f4CsVqXyFYMvKHLG0M3bO0C7ESMs9VWDtumDQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=r2qCsmWLws3+/FT1fr89G/lInSXL937GncbaC7ezx28=;
 b=UP8Yq4tgIf6VWagzpdxtmmr/IyQPe45UYI4KTsXLlpQt+DxEuHlJL/9QiTAzNKy4sze1HTJWKUzAa0TWuNkxPBOTRzkrwaN8OMpDwlzBp2OxEoT5E0Js3zgqd1OSQLH6NIUabKPnYOp33Fv1yZoZ+6LgD15++AM8v1K1ZNFi/7LqEm3fEuNv6SjyU+zjjuGhrmjaQFMCjsTE+D9DPTiwagrOh/wkwQQzTuomYLAvaiFQrczEuKNxF8MESkv6Y/2x+YeC8yqZWK57IcMW2+9GBQPhUUJCckMI+3U5p3H49LezakmePqER4fy1CDI3t7xXuEFBb1IFDAU1v7GXAgT2IQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=r2qCsmWLws3+/FT1fr89G/lInSXL937GncbaC7ezx28=;
 b=QxhQ1HxSkhYxobG6j/qasplq+4FfY2ucoDDLnqRx6QENTiiXyJNDNHFdWX66MQvJmggYI7od6iYqtqqorsdF/pIt8r8O240T9QKdab8wQRPz/Neyh1j/Y76BFqQW2Ugr5bevVZdxghaT9p8MZ30BspuYM+yB3hMSc57silnSZtVv9QugIM5xfHNVyJGO82/96LC9SbUo4h1Y3XZoSam4r8nJHfDyEJNGVl7EtwyFJDzpjHpq2xM6/3sxmBDXOx8nKIbTK2RytfitGMfWGdOvmI8BXA23840jvCeDi42vFUNw77DKY9BzoYkl2GYCY36cZuTStKnhEhRBHg8I3G+k+w==
From: Mykola Kvach <Mykola_Kvach@epam.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Mykola Kvach <Mykola_Kvach@epam.com>, Stefano Stabellini
	<sstabellini@kernel.org>, Julien Grall <julien@xen.org>, Bertrand Marquis
	<bertrand.marquis@arm.com>, "michal.orzel | Guest" <michal.orzel@amd.com>,
	Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>, Luca Fancellu
	<luca.fancellu@arm.com>
Subject: [PATCH v15 13/15] xen/arm: Implement PSCI SYSTEM_SUSPEND call (host
 interface)
Thread-Topic: [PATCH v15 13/15] xen/arm: Implement PSCI SYSTEM_SUSPEND call
 (host interface)
Thread-Index: AQHdhjvX6hMuV+UxuUeyYpTs3tUNvA==
Date: Mon, 7 Dec 2026 11:12:27 +0000
Message-ID: <20261207111141.115311-14-mykola_kvach@epam.com>
References: <20261207111141.115311-1-mykola_kvach@epam.com>
In-Reply-To: <20261207111141.115311-1-mykola_kvach@epam.com>
Accept-Language: en-US, uk-UA
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-traffictypediagnostic: DB3PR0302MB9208:EE_|GVXPR03MB8305:EE_
x-ms-publictraffictype: Email
client-request-id: 8796f9ff-5cf6-4ea1-934a-0efdf668cebf
request-id: 7a2859c1-4972-4b49-45bb-08df5452fce1
x-ms-office365-filtering-correlation-id: 7a2859c1-4972-4b49-45bb-08df5452fce1
x-ld-processed: b41b72d0-4e9f-4c26-8a69-f949f367c91d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|23010399003|376014|1800799024|5023799004|11063799006|6133799003|261009223027099003|261021123027099003|261021121427099003|22082099003|18002099003|261102123227099003|56012099006|261022105027099003|261026140227099003|261028144727099003|10067099003|38070700021;
x-microsoft-antispam-message-info:
 6ATVljsHvR6mR6Wso4jgzE7gNjULF6AtH3Mmck46W4SiI6gb/YeIgQCy5qWnyKEHMLRDPWUHGHhIsq5jVDp9ocEiSVxetiy2mAN4STU4nWX7n4mQc57KJqQU61Zlls+K7G2UZ9o9cHdzRB5eaUQpiNL82KuMWwUlGmNMXSY8XH40knPc39y1zLeakf1aLUjBIpR6hfqYajHlKBucmb5gjfJExuUINtxW0ETz7MZsanJLZpIz3WSQzKNQcedf9z1X6L9ic39d4WCzfASn2zxgmIwDdw9+FBHhZaoPit55I0r+G526ojd/rrQ0lKePQ8Ln0f9dHN4nhuufClEeXovRtil7bXsd9WLdbD00T+xK5id+m8Bns0ugmIGgcDeQsolp7aqDPTFh4Gl26bt9KWgmxZ+AKo9vHKPVuPzEBCURZ3QI7Tj74uER/j/UrD+g5hsf2yRmFk/PNxVqwmrpRCL7VYLMRWUiEq7LsC3WpDYnedeaxhgJhI2AHufooZgTApSUSVVZl1rq6c7XAhOr34UjDhCieY//ugAwlSfGr164nY/gwSpomVmO8tCXdnI3Q92oifqnUNs9u1ECbiRHF0Ppvn9wgWIdVoPxI8IYp7iZ2GmSYGq1lnjD6soBgbxFcLnFMV6TdBAGopZBviI/yiEDWdvbZNa7ChKc+yuVmxGZwxZLKF8nDbSU/+FMYDhLfE2uepbqp3qoD0xaZwFOyo0ojYAPfEew5mUkeWGpdZSlhSM=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(5023799004)(11063799006)(6133799003)(261009223027099003)(261021123027099003)(261021121427099003)(22082099003)(18002099003)(261102123227099003)(56012099006)(261022105027099003)(261026140227099003)(261028144727099003)(10067099003)(38070700021);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?ZmJUUDh2MkxMYTZTQSt5Q0RpNHBrR2NGbllRNjl4cVRxV3Z5V2RlOUdqbHpN?=
 =?utf-8?B?UGw2Y0tnTzF6ZHpLMEord1kxSk9KdTZ1cU1OL2FLRzRZVG5haEUwS0ZSRUxk?=
 =?utf-8?B?NnZXaXRaYVNMT2VxTFZZMFZ1NGwvSktmOTVWVExvK2hNN0Z3aTZmN2FQN2RD?=
 =?utf-8?B?QlZYN3dCdFA5T2xxYThmOGRrOUluUTZ0eDlJSFBUZm5udTU0UkE5VGFSb0Vx?=
 =?utf-8?B?ZU9ZRzQ0TUp3NVptWUxlaGkrRU9vVmIwcmRuWDBQK3FLaGwvd1FObk80RjFO?=
 =?utf-8?B?L051N1U0UldibmRZZHdsU2ZMOHdHZVRlZzBpM1VGWU5iaDJyRythSDFYa1hX?=
 =?utf-8?B?S09mUFVEZCtOUnpZdkt2UjlPYk5OZTdvM1VvZ0pMamtSS09hSzRXWXdZanBR?=
 =?utf-8?B?Si9FUTREcXhKSFZXVmNKc1pCaEVqWk5zVkt5eGYraVZaendSc1VTd0oxUTBG?=
 =?utf-8?B?enlmcFJrb2cwUEJ6K2RDVTB6UnlTVDJNWXpBbC9OL2p5bW50T2pxUzJNc01R?=
 =?utf-8?B?Y0FhMGdwUUZURDVyK29BVWI5QjBPMStVcDN6cFM2SWJTbEFQNTVwVExBMW9F?=
 =?utf-8?B?aVRjUkIzSVZBZmlBbEhIb2hBVmwrYUdYL3l3TnJidTNtQWRSTXhCSHRMTkFG?=
 =?utf-8?B?STBjQkVJbnFvc09OK0lWcmNJUjRneXB6REIwcEQyN1hHMm1GRGEvMlRBZ1c1?=
 =?utf-8?B?MmNkbGdONzdvbTR4VEhNa2ZycXFPQ3R1Sk1XTmhZV2ViN2Q3cFRCbkRhN3gy?=
 =?utf-8?B?UUlpRHZjOE5rYVFUSmZVSzdoK1ZpbDRKZWFBaGRIRnh6NkxQOEdKK3djWm9n?=
 =?utf-8?B?TGJVcDBPWFp6SmFmUEY5SVc3cHRwbWwzcTFqRnhqNTVScGxhalNYV1cxTW9D?=
 =?utf-8?B?ZkxERVVsRVptMUhjalFZYkJ0Qk5iRnV3c3k5eUNacEZDM3Bsd1Y5enFwMDRU?=
 =?utf-8?B?aUFKQWhTOGxzaThubm5NMHRUcFNJVmFzdy9KNUxkR2lXejdxbUVlakZvTVlV?=
 =?utf-8?B?bGllYTErTHF6eXd3Tmdpbm84dEluNk1BQnJvVE5RSnJDUEtyT2JVZDRuMXhn?=
 =?utf-8?B?OHN3emNFSjF3RklNZ0ppNEJZSk9tM0J2MnNxVVhiSEI3bzRBbHZROVFsSE5o?=
 =?utf-8?B?LzFCVjJJYVRjTHVpL2ZyOVZDTDBXUnFqVW5ZV1FJS3ZXUUlKcjdZc2ZJOVJZ?=
 =?utf-8?B?UFFaNmJBZGRoN1NSd05kSW1RcGV5aFBtRGpFaTJPZDA5Tm1KdC9FVFM0UjZ5?=
 =?utf-8?B?KzNxMEZXQzdSbitOcTJYZ1lrdkZWb1NyVER5RVpRRUljNGRaR3B1a1lkN3g2?=
 =?utf-8?B?alIvYXovMWFpaHJGN1NEZEM4TFJ0Z2E1aXViclNRSmlCK2gxYlV3ZjdFQkxV?=
 =?utf-8?B?R1krUERmR3lnNzdhNzhseW5BOE5pSmIyV0VZYVlXSERsN0Z0WlN5R0UxNlAr?=
 =?utf-8?B?S290ZDVLRlV5MXdiWnBXRWp5aWkvOEZzS2lXNUpOUzYzSXZ4YjBLbzZGa3pq?=
 =?utf-8?B?bjdoWWFPdnRXeWl3RytuQUNKZWpqMmJ3cStadnFoU3JDTHFEekIxRzlNcGdG?=
 =?utf-8?B?YU1oUEtIbWFZYnlUOTFXaytGejJVanZ6cEl0QUJMenMzMVJwU25FbkMxdXBr?=
 =?utf-8?B?c2F4UTVoK0pOWFZ6dkY1c0M0WDdFLy9uVTVoWjR0RnhPMW42bE1pNmxIeTVU?=
 =?utf-8?B?dU1VNTF4QWl2YTArY2VZNEFMQWx2N2lBYkhIWjZLRERKUU9adlBwczNMK21p?=
 =?utf-8?B?WmVuT0oyOGlMQTlrU1lSTDZCNWFJVWJkMjFsMTNIQkE0OWh0ZHBiNHpOS3Vn?=
 =?utf-8?B?WHJiZU1zeVNRSjMwNzJ4YmUvQWd1UTY5YTFhbk9ZVlRFdktUYWZBQ2FiVGs0?=
 =?utf-8?B?YkRWSVRIZzBCa1p0T3Z2S0ZHUHU4VDNEVnIrMTlabEF2Y2JEOHF0cm9PSGs3?=
 =?utf-8?B?VHZBQ0hobEwvOGRwSUQxdnFlVFlTVHhjQUp1UmZzaEIxbStkLzN1dnZ6QmhW?=
 =?utf-8?B?b0RIUDYyK2tjaVlaRVh0aUVkQmFBTk5kR0hPbWdwdWh4d3BZNmRzVEdUc2xt?=
 =?utf-8?B?REhlZlBoVWlLaU05RlVGa1NwY3VzWFZvZ2ZVTEtwQnFkaVB4Y1Bsek5wVFBi?=
 =?utf-8?B?QUJHemJjMFJQNWllWWo5V0FUQmVxbE9iVDJsM0IwVEdXbFNrTVpkclV3N2Zq?=
 =?utf-8?B?a2VNQUNsdm5UZWdxMHZTdU1rZ2F0VmcySEsrNGxydGlFS2hISDRYbFFicUFE?=
 =?utf-8?B?MTNJMVAvVnoxMk9WcEZBSjJGa2EyWTFHN3dTT3VhcW1zTWtLdFQ0QnJieWhy?=
 =?utf-8?B?bnRTZ3NSdXdXT0N1OTU2TTZOMkpXK3hUWm5Sd05PblVjYno5TW5lZz09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DB3PR0302MB9208.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7a2859c1-4972-4b49-45bb-08df5452fce1
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Dec 2026 11:12:27.2674
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: ki658eFbpSBbCiZ1C9S2bdtwKVMRQAd1FPCfsWoXP9GO5ouBzvXxBxSC77wigVp3n4CQ0kHruKq3u2BjZeMNZg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR03MB8305
X-purgate-ID: tlsNG-720697/1796641960-FA12B6C6-D622E2EE/0/0
X-purgate-type: clean
X-purgate-size: 5806
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

RnJvbTogTWlyZWxhIFNpbW9ub3ZpYyA8bWlyZWxhLnNpbW9ub3ZpY0BhZ2dpb3MuY29tPg0KDQpJ
bnZva2UgUFNDSSBTWVNURU1fU1VTUEVORCB0byBmaW5hbGl6ZSBYZW4ncyBzdXNwZW5kIHNlcXVl
bmNlIG9uIEFSTTY0DQpwbGF0Zm9ybXMuIFBhc3MgdGhlIFhlbiByZXN1bWUgZW50cnkgcG9pbnQg
KGh5cF9yZXN1bWUpIHRvIEVMMyB0b2dldGhlcg0Kd2l0aCBhIHplcm8gY29udGV4dCBJRCwgbWF0
Y2hpbmcgTGludXguDQoNClRoaXMgcGF0Y2ggd2lyZXMgdXAgb25seSB0aGUgaG9zdC1zaWRlIFBT
Q0kgU1lTVEVNX1NVU1BFTkQgaW52b2NhdGlvbi4NClRoZSByZXN1bWUgdHJhbXBvbGluZSBhbmQg
Y29udGV4dCByZXN0b3JlIGFyZSBwcm92aWRlZCBieSBlYXJsaWVyIHBhdGNoZXMNCmluIHRoZSBz
ZXJpZXMuDQoNCk9ubHkgZW5hYmxlIHRoaXMgcGF0aCB3aGVuIENPTkZJR19TWVNURU1fU1VTUEVO
RCBpcyBzZXQgYW5kIFBTQ0kNCmFkdmVydGlzZXMgU1lTVEVNX1NVU1BFTkQgdmlhIFBTQ0lfRkVB
VFVSRVMuDQoNClNpZ25lZC1vZmYtYnk6IE1pcmVsYSBTaW1vbm92aWMgPG1pcmVsYS5zaW1vbm92
aWNAYWdnaW9zLmNvbT4NClNpZ25lZC1vZmYtYnk6IFNhZWVkIE5vd3NoYWRpIDxzYWVlZC5ub3dz
aGFkaUB4aWxpbnguY29tPg0KU2lnbmVkLW9mZi1ieTogTXlreXRhIFBvdHVyYWkgPG15a3l0YV9w
b3R1cmFpQGVwYW0uY29tPg0KU2lnbmVkLW9mZi1ieTogTXlrb2xhIEt2YWNoIDxteWtvbGFfa3Zh
Y2hAZXBhbS5jb20+DQpSZXZpZXdlZC1ieTogTHVjYSBGYW5jZWxsdSA8bHVjYS5mYW5jZWxsdUBh
cm0uY29tPg0KUmV2aWV3ZWQtYnk6IEJlcnRyYW5kIE1hcnF1aXMgPGJlcnRyYW5kLm1hcnF1aXNA
YXJtLmNvbT4NCi0tLQ0KQ2hhbmdlcyBpbiB2MTM6DQotIFVzZSB0aGUgcmVzdWx0IHJldHVybmVk
IGJ5IGFybV9zbWNjY19zbWMoKSBhbmQgZHJvcCB0aGUgcmVzdWx0IHBvaW50ZXIuDQoNCkNoYW5n
ZXMgaW4gdjk6DQotIGNhY2hlIFNZU1RFTV9TVVNQRU5EIHN1cHBvcnQgdXNpbmcgUFNDSV9GRUFU
VVJFUyBhbmQgZ2F0ZSB0aGUgaG9zdCBjYWxsDQogIG9uIHRoZSBjYWNoZWQgY2FwYWJpbGl0eQ0K
LSBrZWVwIHRoZSBjYWNoZWQgU1lTVEVNX1NVU1BFTkQgY2FwYWJpbGl0eSByZWFkLW9ubHkgYWZ0
ZXIgaW5pdA0KLSBsb2cgd2hldGhlciBmaXJtd2FyZSByZXBvcnRzIFNZU1RFTV9TVVNQRU5EIHN1
cHBvcnQNCi0gcGFzcyBhbiBleHBsaWNpdCB6ZXJvIGNvbnRleHQgSUQgaW4gdGhlIFNZU1RFTV9T
VVNQRU5EIGNhbGwNCi0gZHJvcCB0aGUgc3RhbGUgbm90ZSBjbGFpbWluZyBoeXBfcmVzdW1lIGlz
IHN0aWxsIGEgc3R1Yg0KLS0tDQogeGVuL2FyY2gvYXJtL2luY2x1ZGUvYXNtL3BzY2kuaCB8ICAx
ICsNCiB4ZW4vYXJjaC9hcm0vcHNjaS5jICAgICAgICAgICAgIHwgMzIgKysrKysrKysrKysrKysr
KysrKysrKysrKysrKysrKy0NCiAyIGZpbGVzIGNoYW5nZWQsIDMyIGluc2VydGlvbnMoKyksIDEg
ZGVsZXRpb24oLSkNCg0KZGlmZiAtLWdpdCBhL3hlbi9hcmNoL2FybS9pbmNsdWRlL2FzbS9wc2Np
LmggYi94ZW4vYXJjaC9hcm0vaW5jbHVkZS9hc20vcHNjaS5oDQppbmRleCA0OGE5M2U2Yjc5Li5i
YjNjNzM0OTZlIDEwMDY0NA0KLS0tIGEveGVuL2FyY2gvYXJtL2luY2x1ZGUvYXNtL3BzY2kuaA0K
KysrIGIveGVuL2FyY2gvYXJtL2luY2x1ZGUvYXNtL3BzY2kuaA0KQEAgLTIzLDYgKzIzLDcgQEAg
aW50IGNhbGxfcHNjaV9jcHVfb24oaW50IGNwdSk7DQogdm9pZCBjYWxsX3BzY2lfY3B1X29mZih2
b2lkKTsNCiB2b2lkIGNhbGxfcHNjaV9zeXN0ZW1fb2ZmKHZvaWQpOw0KIHZvaWQgY2FsbF9wc2Np
X3N5c3RlbV9yZXNldCh2b2lkKTsNCitpbnQgY2FsbF9wc2NpX3N5c3RlbV9zdXNwZW5kKHZvaWQp
Ow0KIA0KIC8qIFJhbmdlIG9mIGFsbG9jYXRlZCBQU0NJIGZ1bmN0aW9uIG51bWJlcnMgKi8NCiAj
ZGVmaW5lCVBTQ0lfRk5VTV9NSU5fVkFMVUUgICAgICAgICAgICAgICAgIF9BQygwLFUpDQpkaWZm
IC0tZ2l0IGEveGVuL2FyY2gvYXJtL3BzY2kuYyBiL3hlbi9hcmNoL2FybS9wc2NpLmMNCmluZGV4
IDc5OTQ3YjEyNGIuLjI5NGU1M2EyOWYgMTAwNjQ0DQotLS0gYS94ZW4vYXJjaC9hcm0vcHNjaS5j
DQorKysgYi94ZW4vYXJjaC9hcm0vcHNjaS5jDQpAQCAtMTcsMjMgKzE3LDI3IEBADQogI2luY2x1
ZGUgPGFzbS9jcHVmZWF0dXJlLmg+DQogI2luY2x1ZGUgPGFzbS9wc2NpLmg+DQogI2luY2x1ZGUg
PGFzbS9hY3BpLmg+DQorI2luY2x1ZGUgPGFzbS9zdXNwZW5kLmg+DQogDQogLyoNCiAgKiBXaGls
ZSBhIDY0LWJpdCBPUyBjYW4gbWFrZSBjYWxscyB3aXRoIFNNQzMyIGNhbGxpbmcgY29udmVudGlv
bnMsIGZvcg0KICAqIHNvbWUgY2FsbHMgaXQgaXMgbmVjZXNzYXJ5IHRvIHVzZSBTTUM2NCB0byBw
YXNzIG9yIHJldHVybiA2NC1iaXQgdmFsdWVzLg0KLSAqIEZvciBzdWNoIGNhbGxzIFBTQ0lfMF8y
X0ZOX05BVElWRSh4KSB3aWxsIGNob29zZSB0aGUgYXBwcm9wcmlhdGUNCisgKiBGb3Igc3VjaCBj
YWxscyBQU0NJXypfRk5fTkFUSVZFKHgpIHdpbGwgY2hvb3NlIHRoZSBhcHByb3ByaWF0ZQ0KICAq
IChuYXRpdmUtd2lkdGgpIGZ1bmN0aW9uIElELg0KICAqLw0KICNpZmRlZiBDT05GSUdfQVJNXzY0
DQogI2RlZmluZSBQU0NJXzBfMl9GTl9OQVRJVkUobmFtZSkgICAgUFNDSV8wXzJfRk42NF8jI25h
bWUNCisjZGVmaW5lIFBTQ0lfMV8wX0ZOX05BVElWRShuYW1lKSAgICBQU0NJXzFfMF9GTjY0XyMj
bmFtZQ0KICNlbHNlDQogI2RlZmluZSBQU0NJXzBfMl9GTl9OQVRJVkUobmFtZSkgICAgUFNDSV8w
XzJfRk4zMl8jI25hbWUNCisjZGVmaW5lIFBTQ0lfMV8wX0ZOX05BVElWRShuYW1lKSAgICBQU0NJ
XzFfMF9GTjMyXyMjbmFtZQ0KICNlbmRpZg0KIA0KIHVpbnQzMl90IHBzY2lfdmVyOw0KIHVpbnQz
Ml90IHNtY2NjX3ZlcjsNCiANCiBzdGF0aWMgdWludDMyX3QgcHNjaV9jcHVfb25fbnI7DQorc3Rh
dGljIGJvb2wgX19yb19hZnRlcl9pbml0IGhhc19wc2NpX3N5c3RlbV9zdXNwZW5kOw0KIA0KICNk
ZWZpbmUgUFNDSV9SRVQocmVzKSAgICgoaW50MzJfdCkocmVzKS5hMCkNCiANCkBAIC02MCw2ICs2
NCwyNiBAQCB2b2lkIGNhbGxfcHNjaV9jcHVfb2ZmKHZvaWQpDQogICAgIH0NCiB9DQogDQoraW50
IGNhbGxfcHNjaV9zeXN0ZW1fc3VzcGVuZCh2b2lkKQ0KK3sNCisjaWZkZWYgQ09ORklHX1NZU1RF
TV9TVVNQRU5EDQorICAgIHN0cnVjdCBhcm1fc21jY2NfcmVzIHJlczsNCisNCisgICAgaWYgKCAh
aGFzX3BzY2lfc3lzdGVtX3N1c3BlbmQgKQ0KKyAgICAgICAgcmV0dXJuIFBTQ0lfTk9UX1NVUFBP
UlRFRDsNCisNCisgICAgLyogQ29udGV4dCBJRCBpcyB1bnVzZWQgZm9yIHRoZSBYZW4gcmVzdW1l
IHBhdGguICovDQorICAgIHJlcyA9IGFybV9zbWNjY19zbWMoUFNDSV8xXzBfRk5fTkFUSVZFKFNZ
U1RFTV9TVVNQRU5EKSwNCisgICAgICAgICAgICAgICAgICAgICAgICBfX3BhKGh5cF9yZXN1bWUp
LCAwKTsNCisNCisgICAgcmV0dXJuIFBTQ0lfUkVUKHJlcyk7DQorI2Vsc2UNCisgICAgZHByaW50
ayhYRU5MT0dfV0FSTklORywNCisgICAgICAgICAgICAiU1lTVEVNX1NVU1BFTkQgbm90IHN1cHBv
cnRlZCAoQ09ORklHX1NZU1RFTV9TVVNQRU5EIGRpc2FibGVkKVxuIik7DQorICAgIHJldHVybiBQ
U0NJX05PVF9TVVBQT1JURUQ7DQorI2VuZGlmDQorfQ0KKw0KIHZvaWQgY2FsbF9wc2NpX3N5c3Rl
bV9vZmYodm9pZCkNCiB7DQogICAgIGlmICggcHNjaV92ZXIgPiBQU0NJX1ZFUlNJT04oMCwgMSkg
KQ0KQEAgLTIyMyw5ICsyNDcsMTUgQEAgaW50IF9faW5pdCBwc2NpX2luaXQodm9pZCkNCiANCiAg
ICAgcHNjaV9pbml0X3NtY2NjKCk7DQogDQorICAgIGhhc19wc2NpX3N5c3RlbV9zdXNwZW5kID0N
CisgICAgICAgIHBzY2lfZmVhdHVyZXMoUFNDSV8xXzBfRk5fTkFUSVZFKFNZU1RFTV9TVVNQRU5E
KSkgPT0gMDsNCisNCiAgICAgcHJpbnRrKFhFTkxPR19JTkZPICJVc2luZyBQU0NJIHYldS4ldVxu
IiwNCiAgICAgICAgICAgIFBTQ0lfVkVSU0lPTl9NQUpPUihwc2NpX3ZlciksIFBTQ0lfVkVSU0lP
Tl9NSU5PUihwc2NpX3ZlcikpOw0KIA0KKyAgICBwcmludGsoWEVOTE9HX0RFQlVHICJQU0NJIFNZ
U1RFTV9TVVNQRU5EIGlzICVzc3VwcG9ydGVkIGJ5IGZpcm13YXJlXG4iLA0KKyAgICAgICAgICAg
aGFzX3BzY2lfc3lzdGVtX3N1c3BlbmQgPyAiIiA6ICJub3QgIik7DQorDQogICAgIHJldHVybiAw
Ow0KIH0NCiANCi0tIA0KMi41My4wDQo=

