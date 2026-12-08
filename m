Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 253CE606A31D
	for <xen-devel@archiver.kernel.org>; Tue,  8 Dec 2026 01:18:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=tMAu+GGB
Received: from list by lists.xenproject.org with outflank-mailman.1517790.1706508 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xajqw-00044t-7J; Tue, 08 Dec 2026 01:18:46 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1517790.1706508; Tue, 08 Dec 2026 01:18:46 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xajqw-00044m-4U; Tue, 08 Dec 2026 01:18:46 +0000
Received: by outflank-mailman (input) for mailman id 1517790;
 Tue, 08 Dec 2026 01:18:45 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Volodymyr_Babchuk@epam.com>) id 1xajqu-00044g-RC
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 01:18:45 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xajqu-00AjUE-0r
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 02:18:44 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Volodymyr_Babchuk@epam.com>)
 id 6b175a7f-8faa-0a2a0a5109dd-0a2a450cec1e-48
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 02:18:43 +0100
Received: from [52.101.66.85]
 (helo=DUZPR83CU001.outbound.protection.outlook.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Volodymyr_Babchuk@epam.com>)
 id 6b175af3-f479-0a2a450c0019-34654255a30e-3
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 02:18:43 +0100
Received: from GV1PR03MB788477.eurprd03.prod.outlook.com
 (2603:10a6:150:805::10) by DB9PR03MB9781.eurprd03.prod.outlook.com with HTTP
 via P2P; Tue, 8 Dec 2026 01:18:35 +0000
Received: from GV1PR03MB788477.eurprd03.prod.outlook.com
 ([fe80::c759:686b:939a:1544]) by GV1PR03MB788477.eurprd03.prod.outlook.com
 ([fe80::c759:686b:939a:1544%4]) with mapi id 15.21.0709.005; Tue, 8 Dec 2026
 01:18:35 +0000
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
 b=SflAsPIb/Eo4U3JlfuFnGGMRxQeu8Q20vXrRcBGgTZg5xQzWH4lEjTgCI2Ez9H7f8//K9mlNBx2hojvAo80A3FJ3QuPCeXnbScEhdSyLNOisqMMYM86XV30MxbalooyQ9ejVAd4KoWwhLNie79WUPMJeqtCkjqKp2+jxhdYFjrkO4sa9ul8FxbxKSAovhzYx/RKnEi6XCWqLDiLrntScDkKTVFz/5RHwhIW8FwLYkl12yw/omjuolPYoHf2DiZT0kVZ27j5SsGOASDfFlep7547owHUIRK/Y9I1d7QycpOSnNhQTlZoeSfpSkYKkQKL3SNqk3vo8CmKOQplblosS9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FxMIJ3LAKzMb6xwM6aNIyc9Q00vnY5fzM6pAb0Eei40=;
 b=Q3pUXyST0BICquH//u0QMYNvNHAr2C/eG4+6g7nN99yY2ujuiG1Ih55R5kldgf2yhXiXf2zkI9ewt4Y6MzGPihXQLm32vHWdUPNMstNZbT78t/PmjvUPK2lXB5UXXtp+CEP+xTxFHXxMG4RzEUqglFDJl0pEgiLkXR23vgDrLQbUop8U1yhxBz49D1ef5ZeV/eRz9AgVQ/WWAIf1eLGxhrB0qGoTKC0j5U+QF+VKGp2n+of7yWUrll2XMe0gXB4z/ndSUXsi0l4gm6H/fL2K05IG3RKZXEA0h9YkHFQypegv60QtruCNMe+hicZWtnHpYziIVwpIUuMDaEqsgAatpQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FxMIJ3LAKzMb6xwM6aNIyc9Q00vnY5fzM6pAb0Eei40=;
 b=tMAu+GGB+RCYu7NfZLgxNru3uynsJul0F6NaZhrBxPrUai2geEq0CwReVhFFVOdO6EOPzeIpAS2XVefUImudJzDicAZRdoyoZ/ik1xU1hrSpNhKCXg7a6yWcGb2bj+nApvg5+/ZAo6R/jGSo9CQ7vS+yrKUMA4Z7QgXBjx0Fn5WECb4UEJc/tlAd93Fggic4q7b4Gx4BgrFpzxgFOEADG8Qg5q/Hsj3o62Q4r+en8H84UjSwzNwDiI7Fu41jnkTgRAn7T9/EoNbkEuvuwdMJUANYPpEbRpHRAsDyrKTFXFRB8fG+zW9bKpclJYn3QS4ZijTgiL3M3InqbjxHwQBAGQ==
From: Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
To: Mykola Kvach <Mykola_Kvach@epam.com>
CC: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>,
	Bertrand Marquis <bertrand.marquis@arm.com>, Rahul Singh
	<rahul.singh@arm.com>, Stefano Stabellini <sstabellini@kernel.org>, Julien
 Grall <julien@xen.org>, "michal.orzel | Guest" <michal.orzel@amd.com>,
	Oleksandr Tyshchenko <Oleksandr_Tyshchenko@epam.com>
Subject: Re: [PATCH v3] arm/smmuv3: clean stream tables for non-coherent
 hardware
Thread-Topic: [PATCH v3] arm/smmuv3: clean stream tables for non-coherent
 hardware
Thread-Index: AQHdgzQ1vuJGlfBptEy6U9vhdiiBPrdSXa0A
Date: Tue, 8 Dec 2026 01:18:35 +0000
Message-ID: <87fqw8fu39.fsf@epam.com>
References: <20261203144001.15642-1-mykola_kvach@epam.com>
In-Reply-To: <20261203144001.15642-1-mykola_kvach@epam.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
user-agent: mu4e 1.14.4; emacs 31.1
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-traffictypediagnostic: GV1PR03MB788477:EE_|DB9PR03MB9781:EE_
x-ms-publictraffictype: Email
client-request-id: dc2bdfcc-8680-4932-9244-b0388a6c7a49
request-id: 29cb7abd-bf2f-46d6-d652-08df54c92e8a
x-ms-office365-filtering-correlation-id: 29cb7abd-bf2f-46d6-d652-08df54c92e8a
x-ld-processed: b41b72d0-4e9f-4c26-8a69-f949f367c91d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|42112799006|23010399003|376014|1800799024|11063799006|6133799003|261009223027099003|261021121427099003|22082099003|18002099003|261102124527099003|261102123227099003|56012099006|261022105027099003|261022075727099003|261026140227099003|261028144727099003|10067099003|38070700021;
x-microsoft-antispam-message-info:
 kwJem3rs3r+Ii67OUMqSs9xwm7yuIK8awR1Uv9BuiAJjGh9BkoEedvAWwiSeF5boDHVc+R8DhQcOCYCwL5sZywZcYU+/Bb5GsTlwnF2RcRh7N0VEv6KqnOaadRf0be0mtJXOgLKXyhiFJxITcGNSUPD5xsmhiw6NkntDVVWLp3DtkIDJ3wjxEy15WtDD4vzQL0YuIgPu52/c/uNP1Zk+cWCzyFZUEgfaFIo1uEliEflnybdN53xm6LOeQq6aSoMNEDde2l0YBQlky8FEZ1CRDQq+O0l6u5mXBKV9qfvOvF0lmXyyd1OfZfU+zGntK9iouKHgZvuDQC4acOThM6huzWRSRNdyPPMfd9+gn9tW4PfHGFaWpqbtIg020H5BgaoGKBiS9sVBMff39NFEpimjOatLtVBlpXqwxXaJEZHcIHSD3qkNjYIyttRf9422V2Xz43Kh9NQwaw4X4S8Rvv6NIAU2IO1SpfOsSteffg11Iud3+l1bLunwagtOGWiBVmrxSZOAw+7T2AGNHgpiRKnyBKdUJH/bFYjqj9Q7ei2UhlHUKTexv9dQZhjQ3tGAOik2q2/mHMGvrh1yrYNFx89QLzFBANkAJdOEGIM4UmeiK7lkM+pjvOS8PL38HBe3qFJ0urgrZF55H1zPpdv+JWe1Ac7AzmaHkn+4twouo/CMvthKbm+v7ihnlXvlBgt83RZkjoWfzrSw7Rs5oue9JxpSPDXa+gGY95sqhqX09bGt7Nk=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(42112799006)(23010399003)(376014)(1800799024)(11063799006)(6133799003)(261009223027099003)(261021121427099003)(22082099003)(18002099003)(261102124527099003)(261102123227099003)(56012099006)(261022105027099003)(261022075727099003)(261026140227099003)(261028144727099003)(10067099003)(38070700021);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?aEpYZmpZeE1maURQT0NYb25GQUlCQ2FOSGMreEhic3M1MUY5a0dkMzh3ei94?=
 =?utf-8?B?UWY5Y2FJYXZDMy8rU29NWUhlRXJsSTNyUytYQjI3dndVYXNsNExpMGNGMm9R?=
 =?utf-8?B?eGdkWHRuVWNkUXBYM2VhQ2Jsbkp6SC9lbDFWZmNPQXVMa0draUVudXNLc1V4?=
 =?utf-8?B?UDFzakJvU21Jc0ZlSnR3bHFZQncyL1hLbmY2VnpGbmRVZkppYTBYNjEvSlc0?=
 =?utf-8?B?UW1pZjMzRStmVGhuRnpPMlhjckFza0ZneTBuVnZGSXU2ZkNvZzl1K21tSzVE?=
 =?utf-8?B?cUxhVERKeVdJQUhhMkgyaXFJY1dpWWNNTHB2VXNNVjJxSFhPY0drQzdYR245?=
 =?utf-8?B?eC85SHNoaVdPeTdveis4aW40UHdhdHFETmNLV3lIVHpXTVE0cXJUZytQOWVW?=
 =?utf-8?B?T3RCNDVWTGlSZnpPWHh0MG5vL2J0T1RkcjFRM1k2Sm95czZpQ3VMRThWajky?=
 =?utf-8?B?OVpuVGhCZTJBMERRMlFLdWcwVEcrZ0NZbkFRTUs2WlJFejlWWW5TZ0xiTmJr?=
 =?utf-8?B?em1sNnptQ0VoS1dZYTNpb2lTczdwU3BvcXJCcVVFMC8veVJKTEFaSmNZR1VS?=
 =?utf-8?B?Smg1cngvR2s4b1V4L3FZelAvVXRndzlDSFMyaXlIL2g0NWVuRGxYS0NzY2d4?=
 =?utf-8?B?bEZVZDl3TkU2ZmoveTk4Y2xoK1lVSUtWUmtpNjQrRm5SLzNHOHlHMlRSVjJt?=
 =?utf-8?B?UWVFSEJrT3ZTUjMyOVJqbHhEb2pDQkdhMmN1VTgyUy92ZFVacXNKcjNzbFg3?=
 =?utf-8?B?WksxZnpIZGtvejNHU2xFZ0FoNjNqUHlabDhvdHhLYXdkNDBBZG8rTUltdlFz?=
 =?utf-8?B?c2FLSEtuUkxFSklyZFcrdEdYeW5JQWFhdjU4ZEZqSVlva1VHb1grNUF2aWxV?=
 =?utf-8?B?QndNK3VWaW84cWJpUVRwT2I1TG04TmRVUlQ4Q3BYb0lrbUhlYUdzY1V2Sk5Q?=
 =?utf-8?B?WXduREZWaVUvMWlPZFkrQjZiK1Y5aG1HaklQU2xab3ExZHFVV1JHZ2YyRHlU?=
 =?utf-8?B?UnRueUorSjdjUDhwN21vQ3Z0cmVDekpQSnBiVno5RUl2SzdrYWJKR3Q1V1Z1?=
 =?utf-8?B?b08zc080ZXFLanRwN0dGUHRYY2U2M2Y0ekJMQ1hDS2FOWlRjMUFWSjNQZXJa?=
 =?utf-8?B?ZDBxQ09tODhGWVgrb0M1dXNFS1h3cFpSMEgyN1FieUxEdjRLRWlSS2FpNUE0?=
 =?utf-8?B?T1pvR05SZU9nVDNBYTg4N2UxOTNGbEdUM08vcHRhYTlLcGJIVXg3MS82ZDd6?=
 =?utf-8?B?aFZpYU1DU2ErdlhFeVIva3JGWkRsdXhYeXVmZEdGdmtld3kxVk14UWppbFFE?=
 =?utf-8?B?Zm4ycS9WRHpMQWxqWDBicmRTS3VhUTQxMjIvSG9lZm04bzVrQm91V05kVWZ0?=
 =?utf-8?B?cDJaUmVEcjJFdldkUEc1Qjd4UnBEQTlxSWxwYVlUeEZ3QmJ0UW1pcGl0ckxE?=
 =?utf-8?B?SkhFQjJOelAxaWczZWM5aWZ2VEo2OGZkVG9DdERXdHgwVG4xVktnSnk2SWZL?=
 =?utf-8?B?ZXZVcUZaQ1lWY3JhTzFZTVhGMW5jakxOaDN0MENGZTVyYzFicGNBeFdsZVlS?=
 =?utf-8?B?S3Y3TnB1Ym14YndER25UNHRoN0hONWprai9LR05vNG5EWU5oT1VyaTVtM1dv?=
 =?utf-8?B?UDNwUjZ5NlRWZEt2UUpvbXM2SC8yVk1uQ3ZTWXR6L0FDeXpZcUJIS2pNWEo2?=
 =?utf-8?B?YnUwOVUxai9BMDVBTnB6K2hkMzVXSjgyaHVrem9OelNLSnpPOUxXRktVbXJO?=
 =?utf-8?B?RmJYR2tlZ25zQTRVNEV2cGQzTWJwdENsdHVaZ09zVFNJdkQzSU4yY29EZURX?=
 =?utf-8?B?UmxHcldPREtrRXJkNFdpWVdzdDJMaEVwNklSU3pOdFoyL2tpM3pDcWtONmpH?=
 =?utf-8?B?ZVo0TC9pUDBMdEtuaHBScU1ydXVFS3VEUCt3VFJWWmd3YXk5N0p3ZzVUbXBm?=
 =?utf-8?B?bm1BWmUxMjZaajh2aG9NV1lQR1BHc1NEZXBzc3A2amROdEgzanRPWUQ4SWVI?=
 =?utf-8?B?K0xQL1B5QnNKbGIveVVhSGdFdUdzUjFPdFFXQXdndTRlcGpnYnFqUmdqUU1z?=
 =?utf-8?B?dVNubFZmaGd2QkpJL0Fjemp5Y3orelpuNnVyQkYwVVZ0UlUrZHpsZ1h6YkNR?=
 =?utf-8?B?dzZyQzBOTThnMHgvZnBEQlZpd0t4UU5wUG5VVlBZam9VTCtvQTNFS1QrU3pU?=
 =?utf-8?B?bUFFSzBTYjdTYzRxSFF1dEkwYXhhanVFRkVUVFZvNUxuMGxiZi8xUFc5bE5x?=
 =?utf-8?B?NVhNMVRWV3VrbURDQUhjTzI2T2tpbUtadjhUdjk5blYvdkxvU2tFSURzWmVj?=
 =?utf-8?B?NmZBa0Vrc1lNU0JZUjhJMEFObFRReENod003WXh4TEdNQlI3cEhJMXltRlJ2?=
 =?utf-8?Q?rAGhLC/5pDjNwR3s=3D?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: GV1PR03MB788477.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 29cb7abd-bf2f-46d6-d652-08df54c92e8a
X-MS-Exchange-CrossTenant-originalarrivaltime: 08 Dec 2026 01:18:35.5645
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 3eBud2xNwadmelR4Gw75LUXka5EFNVIaKVntmPiw863ZCFaExEYQvD3ENkfNB8DPCAuQZM2xl1rQPPLu0T5SWo9sd9dTEuINN+C5u0pVlMc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR03MB9781
X-purgate-ID: tlsNG-d25034/1796692723-77CD3A5B-73603F82/0/0
X-purgate-type: clean
X-purgate-size: 2098
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgTXlrb2xhLA0KDQpNeWtvbGEgS3ZhY2ggPE15a29sYV9LdmFjaEBlcGFtLmNvbT4gd3JpdGVz
Og0KDQo+IFhlbidzIGRtYW1fYWxsb2NfY29oZXJlbnQoKSByZXR1cm5zIGNhY2hlYWJsZSBtZW1v
cnkuIEEgbm9uLWNvaGVyZW50DQo+IFNNTVUgY2Fubm90IHNlZSB3cml0ZXMgdGhhdCByZW1haW4g
aW4gdGhlIENQVSBjYWNoZS4NCj4NCj4gT24gT3JhbmdlIFBpIDUgKFJLMzU4OFMpLCBOVk1lIGlu
aXRpYWxpemF0aW9uIGZhaWxlZCB3aXRoIENfQkFEX1NUUkVBTUlEDQo+IGZvciBTSUQgMHg0MTAw
IHdoaWxlIHRoZSBDUFUgc2F3IGEgcG9wdWxhdGVkIEwxIGRlc2NyaXB0b3IuDQo+DQo+IENsZWFu
IG5ldyBzdHJlYW0gdGFibGVzIGJlZm9yZSB1c2UuIENsZWFuIHVwZGF0ZWQgU1RFIGRhdGEgaW4N
Cj4gYXJtX3NtbXVfc3luY19zdGVfZm9yX3NpZCgpIGJlZm9yZSBpc3N1aW5nIENGR0lfU1RFIGFu
ZCBDTURfU1lOQy4NCj4gS2VlcCBib3RoIHN5bmMgcG9pbnRzIGFyb3VuZCB0aGUgZHN0WzBdIHVw
ZGF0ZS4NCj4NCj4gQ2xlYW4gdGhlIEwyIHRhYmxlIGJlZm9yZSB3cml0aW5nIGl0cyBMMSBwb2lu
dGVyLCB0aGVuIGNsZWFuIHRoZSBwb2ludGVyLg0KPiBTa2lwIHRoZXNlIGNhY2hlIG9wZXJhdGlv
bnMgb24gY29oZXJlbnQgU01NVXMuDQo+DQo+IFNlZSBBcm0gSUhJIDAwNzBHLmIsIHNlY3Rpb25z
IDMuMTUgYW5kIDMuMjEuMy4xLg0KPg0KPiBGaXhlczogNDUyZGRiZTM1OTJiICgieGVuL2FybTog
c21tdXYzOiBBZGQgc3VwcG9ydCBmb3IgU01NVXYzIGRyaXZlciIpDQo+IEFzc2lzdGVkLWJ5OiBD
b2RleDpHUFQtNi4xDQo+IFNpZ25lZC1vZmYtYnk6IE15a29sYSBLdmFjaCA8bXlrb2xhX2t2YWNo
QGVwYW0uY29tPg0KPiBSZXZpZXdlZC1ieTogT2xla3NhbmRyIFR5c2hjaGVua28gPG9sZWtzYW5k
cl90eXNoY2hlbmtvQGVwYW0uY29tPg0KDQpSZXZpZXdlZC1ieTogVm9sb2R5bXlyIEJhYmNodWsg
PHZvbG9keW15cl9iYWJjaHVrQGVwYW0uY29tPg0KDQo+IC0tLQ0KPiBDaGFuZ2VzIGluIHYzOg0K
PiAtIFJldXNlIGwxc2l6ZSBpbiBhcm1fc21tdV9pbml0X3N0cnRhYl8ybHZsKCkgdG8gY2xlYW4g
dGhlIEwxIHRhYmxlDQo+ICAgYWZ0ZXIgYXJtX3NtbXVfaW5pdF9sMV9zdHJ0YWIoKSBzdWNjZWVk
cy4NCj4NCj4gQ2hhbmdlcyBpbiB2MjoNCj4gLSBSZW5hbWUgYXJtX3NtbXVfY2xlYW5fc3RydGFi
KCkgdG8gYXJtX3NtbXVfY2xlYW5fZGNhY2hlKCkuDQo+IC0gUGFzcyB0aGUgU1RFIHBvaW50ZXIg
YW5kIGNsZWFuIHNpemUgdG8gYXJtX3NtbXVfc3luY19zdGVfZm9yX3NpZCgpLg0KPiAgIENsZWFu
IHRoZSBnaXZlbiByYW5nZSB0aGVyZSBiZWZvcmUgQ0ZHSV9TVEUgYW5kIENNRF9TWU5DLiBLZWVw
IHRoZQ0KPiAgIG9yaWdpbmFsIGNsZWFuIHJhbmdlcywgYm90aCBzeW5jIHBvaW50cyBhcm91bmQg
ZHN0WzBdLCBhbmQgdGhlDQo+ICAgZXhwbGljaXQgY2xlYW5pbmcgZHVyaW5nIHRhYmxlIGluaXRp
YWxpc2F0aW9uLg0KPiAtLS0NCg0KWy4uLl0NCg0KLS0gDQpXQlIsIFZvbG9keW15cg==

