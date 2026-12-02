Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2503606A31A
	for <xen-devel@archiver.kernel.org>; Wed,  2 Dec 2026 09:53:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=sI6pQSiC
Received: from list by lists.xenproject.org with outflank-mailman.1509763.1702378 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYh1z-0004FL-A1; Wed, 02 Dec 2026 09:53:43 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1509763.1702378; Wed, 02 Dec 2026 09:53:43 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYh1z-0004FE-5D; Wed, 02 Dec 2026 09:53:43 +0000
Received: by outflank-mailman (input) for mailman id 1509763;
 Wed, 02 Dec 2026 09:53:42 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Mykyta_Poturai@epam.com>) id 1xYh1y-0004F7-Iw
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 09:53:42 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYh1x-00FUYQ-6B
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 10:53:41 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Mykyta_Poturai@epam.com>)
 id 6b0fea9f-8faa-0a2a0a5109dd-0a2a4508d5bc-22
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 10:53:41 +0100
Received: from [52.101.65.110]
 (helo=DU2PR03CU002.outbound.protection.outlook.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Mykyta_Poturai@epam.com>)
 id 6b0feaa4-f659-0a2a45080019-3465416e34a2-3
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 10:53:40 +0100
Received: from AS2PR03MB9076.eurprd03.prod.outlook.com (2603:10a6:20b:5fb::5)
 by GV4PR03MB442974.eurprd03.prod.outlook.com (2603:10a6:150:402::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 09:53:35 +0000
Received: from AS2PR03MB9076.eurprd03.prod.outlook.com
 ([fe80::bfe6:8f84:2f09:349c]) by AS2PR03MB9076.eurprd03.prod.outlook.com
 ([fe80::bfe6:8f84:2f09:349c%3]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 09:53:34 +0000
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
 b=waCm3Qk5e8ceok3AtHafcelSveCx6/vLviRb499suueOVYpBo3ztrrUwjCJDiUdJaWAhMAwvq+G7rpCrt/ysQaaQjoeLq1IQYgRscXrBz8ibLkKDzEVvEZB4XvScdsv6cOx5cXINSmqO9ejakptOLt8KyEt2n8hy/vFuXk4eYeYJS/aN26V50LY2ER+IjosC19JCQVioQN9fOSK0zeoG+uJO0Adc7o6wctf3e1H0Si2xayVj7O++hvdXMEalCLAuaYrP8S+Rz6I2gvk2drjWYLVCPH7A/oo8OnvNqLlnzHcmYyokScXyXa9xC/GIF2KBT7x3Bt+FBE34RiJCRATHGQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mclshlnKCVfZLhTpvFBbRtMKnLP101THPCVbuPHv6i4=;
 b=QMJ04xlQwgBaIW3Wpr3uaRWoFwbpHK8kawi6U22L9QQ8/uDSbZlRRACQdOTbj+vd3juy6Am1gLX29/0oij+G2ffAmIYGcp2NqcFzSs1cwsnUIws8icHYQCxeQhohQg/CDJilizhGEgWeKP8lzDwnn0uqib5FuW9J/o0ktJMuy6m64AxLbNRNsaLsiUEDADdmg3WlyJhYFJJ0+PPj3FjZWM+JlAS7aGOZgZFmpW1E8pbJefF7P/pnWotNjm4J1GF4AQCogAaYbfQ14621vNlNmSKNtdwuAN2zChuT0+6zXlSX84V7T1zKqzk9DfVtLrpJ/ClNNQg6g9egj7M9NZ8UxQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mclshlnKCVfZLhTpvFBbRtMKnLP101THPCVbuPHv6i4=;
 b=sI6pQSiCGWvoxHmmBbVXLs14dl9BPNtDn0jLBOlq9Iphbheghn1bnyaMoVhVTB+aR5dJySiFGaEVJkIQtDNg5MLbY7u46RKS80Z5PIz4oWauRL0O8BuutVhWS2F5VDoBtajIkhQt7kepd/F/xSp8wt24Kf4Z1rteubHxYFlRSPAR4r8p+INxoCwjSabGWl6vo5LQTZcO7CKG7qelYwR7JbxmhaPdto/oXzL+TcBDIlfeLn5qAPvZm5A4FuGQ3f48rkocyAxhuiSnyuZnCZNztBOp8hMqHGKqDSpd2XGWankh3gZm5S8Wwul/Bqivd/S6RA5NUhmWqVPWZCbFDAiw1Q==
From: Mykyta Poturai <Mykyta_Poturai@epam.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Mykyta Poturai <Mykyta_Poturai@epam.com>, Andrew Cooper
	<andrew.cooper3@citrix.com>, Anthony PERARD <anthony.perard@vates.tech>,
	Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jbeulich@suse.com>, Julien
 Grall <julien@xen.org>, =?utf-8?B?Um9nZXIgUGF1IE1vbm7DqQ==?=
	<roger@xenproject.org>, Stefano Stabellini <sstabellini@kernel.org>, Bertrand
 Marquis <bertrand.marquis@arm.com>, Volodymyr Babchuk
	<Volodymyr_Babchuk@epam.com>, "Hildebrand, Stewart"
	<Stewart.Hildebrand@amd.com>
Subject: [PATCH] arm/pci-designware: Make config space iATU index configurable
Thread-Topic: [PATCH] arm/pci-designware: Make config space iATU index
 configurable
Thread-Index: AQHdgkL+mXAthoWhPUu85iW1eqm+hQ==
Date: Wed, 2 Dec 2026 09:53:34 +0000
Message-ID: <20261202-pci-dw-cfg-atu-v1-1-401a6ecb2f90@epam.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: AS2PR03MB9076:EE_|GV4PR03MB442974:EE_
x-ms-office365-filtering-correlation-id: 1494dbca-ed52-487e-d211-08df505a215e
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|376014|7416014|23010399003|1800799024|11063799006|261009223027099003|18002099003|56012099006|10067099003|261102123227099003|261022105027099003|261021121427099003|261021123027099003|261028144727099003|261026140227099003|261026121527099003|38070700021;
x-microsoft-antispam-message-info:
 1C68ghKKIKPyUuB3zZwGwglApfRaeTHh+wF34PzrfDkIgZv0JqKDVUTDX1r+5iM2v6WZ8urspsrKfPxS9GJp/c/ToJhskRv5ueb/hhqwhvJmwJMuDUjNij4AHcAm6JljO1OY+6fq73E1YZAzFOQ37F4qdHSLJZUfspzZizTRCzf83S+LCQgCCB9dDx0od6MxV8e3M4zPb/MyWY25o7LxlPuccjSJqY5xY40nBGUmxRMU41Jh/G90bsfxROBCqh3/6AuM+0ErKP4Dw3S9yX1jvCkBudRbTi/y40WPNg1CNzgEMp4xfWboI2cJ0ItjAG8g7KIjnAJAxpOqUEe/AKOMVSWc0ERasyc7lgdoR0IfWNTC53VHPEV2D0kJvppaYaGCNidgWvBOz9FXBUzPJUcmiE4/bFkvCSSz6qZ0m4+ji7LyRfwmD3sWLtK4urEeXvr0zvh++nSnNqS7L4HsFjRgaWgPVipMUAoO+PM91ybjz88oBB8Utl09iQQ0G2mUTOzhZkMEobL1lX+qRue0DlqnNrdeCM324pZ5NEiqNqgftjm8y9BM8FD9qHHet0paqjwcMippkWYsAyJZqAxrOZsQK4RMvaYilCXquWLJpwOzt450nNPti2KE93GXEQCiE4YzrYEN8a0dkv3HUQ4lkbNjw5IPQXpfl8rdfcexQozUiZMr4i8IxV6AAB8D/YaP3GS2sb+VuiP+vuQic0heaoIt/yrhNdVvSD4LajP06w6FFS8=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AS2PR03MB9076.eurprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(7416014)(23010399003)(1800799024)(11063799006)(261009223027099003)(18002099003)(56012099006)(10067099003)(261102123227099003)(261022105027099003)(261021121427099003)(261021123027099003)(261028144727099003)(261026140227099003)(261026121527099003)(38070700021);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?TmVFS29aL05FTkRqNkw1dC9qSTUrMGY1aFNpZC9jcTNzd0RwT09hWVN0a09z?=
 =?utf-8?B?cU1xeWRVQTkyZlZRUXJhV3h6cjcrOWJKUzZCRy9oWHhlaGFIZVNTUjBFNGpt?=
 =?utf-8?B?bXdCZ3dUU3VRRm1xMFVsZ1VlWWFqejFhWHFNNVBZaDJqSDJseElNRXJLUXRi?=
 =?utf-8?B?VmVyeDUrM1hnM3hiQ2dZZTBXT2xMME9CQXNZQThQVHhac0tUT014b2lZRFFw?=
 =?utf-8?B?SGp5ZGtrdklIOXl4cXVZZDFVVlplOHZOdFh6bHI1QUNwb2dKNTdSRFh2RkdK?=
 =?utf-8?B?ZTlDbURKLzlkaUxUaFlHSmVUbHA3djNqQ05vdmV2d2FjbHZQdXQ3cm5GUU42?=
 =?utf-8?B?YkF1OXFMVTFtSzlEUjBLS2taSW80b1VvS2xDS3dtY0lIUWxRU2RXZUMvM0V3?=
 =?utf-8?B?d0tDbmRaNm1ZUU14NHhxcTBMWnF5TXg4MW1icGo0VUllUW9JZ2ErcXNUR0gz?=
 =?utf-8?B?a2dKc2twRmlzYUllSEJIMWtlOUxVV2JMR011T2VIdk5lNEg0dWVBOHJmeklW?=
 =?utf-8?B?TGtXSVhIdHV5NXd4NDVrNU5BUnkrZFJHZ3lzMEFQTDQwdGwyc2dFbVU3blFh?=
 =?utf-8?B?UzhQUHB3WkgxbHZrUHQ4QXQ2SjZzV0pCKzJPazYybFRDUnorMFNZMFJBU1hY?=
 =?utf-8?B?K09TUXJvR3BJUTRxNEhpZVhiZE9neVhBUWpES3pzc3pqMVZGS1BoT01CRWRn?=
 =?utf-8?B?OUttWnpVdHI3dEFxK09tbDNrRUYrWCtrdXRQSlpMRktQaXNVenZrRE9mam4r?=
 =?utf-8?B?VjNlekE1U0VNYk5Oc0pHVERaYmNOSjdCZmJBT3MxV1pDQVIrMG5FK1Mwb05J?=
 =?utf-8?B?aVUzMnViTUdEWmtSb2ZLNjZrNW1ib2ZoWXJkejllTHFLc3Z1SUwra0lFdGc5?=
 =?utf-8?B?YUtxcUVCc1lWbkljM3piblRFbE1PUkxOckl1VFV4V3l6RzZTNlFmbG5Yakgr?=
 =?utf-8?B?b2c5U2Npekg3eDlTendDc1ZOQmJyejFMT2dySlgvWHoxaWFWMWIrcGtWUUk1?=
 =?utf-8?B?dEM0d1U3QTFaN1ZkQVE0M1l5dGIyUUEwRG9LMmYxVlBIUnNGVU5wOFUwZmxK?=
 =?utf-8?B?UjVIcUtNUFg1aXhFaVNBSTgvSyt0SFJabkM3SThpOFBPR0xsMlloNVhsSDRs?=
 =?utf-8?B?S252dDQ0cnV2cnJwYTBiK2tBSnd2WktqRVNJOGV2L3F5SGswT3dNNUNHTmpR?=
 =?utf-8?B?aEtSWlNaYzBCVFR0b0gyMncvZ29nUHJvN21XS0RQcStZUW4yaVpVVjNXVjYx?=
 =?utf-8?B?RzRKZHY4YjJGcXJ0dDJUWjYvTkkvbUJJU0N1Y01YQzRXU1FkSEFXZU5hM0NJ?=
 =?utf-8?B?bzVaaithbjBaZ2hhTHQvQkhjLzU4U2tpRFl4MTd0aGpnTEk1MzRLRHdJZy91?=
 =?utf-8?B?RTdPaEg3K1VLc2Q2cFNENFRjdEtTYisyTitnVUI5UzFZdGttZzV0L0JwdDAr?=
 =?utf-8?B?NmlrWjNyK3RMNjgzNGx2L2UvL1owOUZIYlJoSk5MeVVrb2x2U3lXci9jYUdw?=
 =?utf-8?B?R05jdUoxNVJoNWhOaWI2WkRMUkZ0T3VSMEVBME5vcGZaWDFIYUxRdUtOclRB?=
 =?utf-8?B?cXF3MHFTVE9qSC9CWFVSV1h6RGVuRWlpdlpYMWdwYkdXaWEzeDJUeHEyejZ3?=
 =?utf-8?B?dGdMUHZGallMY2l3TGFnSU9MdDNyeUd4QWk3d1pMaFNRUUd2R3pZcFF5SVlz?=
 =?utf-8?B?bEhMSHZkamlVcE9NdG9FZG1TTC83aTVERVFUS1MvUXZOSVNMYnNHZnRxNVFs?=
 =?utf-8?B?bGkzQlV6Z3NVdEoyL0FLU05pUVJCK3RENDIyQWpMYmhNQ1JGaVNjTHZpU2tE?=
 =?utf-8?B?QzhSQ0dXeWh1OStDVUtNVXpQSDhQd2NuRExNSS9HR0p6b2FoZTJLcDVrM1BZ?=
 =?utf-8?B?Y2w3bXpJcy9CK3JoYlZNL21lRnRnYVA1MEtqSFVGVllqWDFIQkpxdElreXlL?=
 =?utf-8?B?ZW11RWZZOXJuYlU3RWhlM1NrenkzSFEzTFBXMUI2UWs2M1lMSDhCTXpORVZM?=
 =?utf-8?B?L2FoWDJ3ditSRjA3N040azk2d1M5UUFrTnB0M3ZweW81ZlpxdjJtWTNzRHR5?=
 =?utf-8?B?aW94T043Y1FXRVJXZ2src2xyTGdXaFJpTUZuemRGUjhlMTZFRkNjV0ZEZ0pH?=
 =?utf-8?B?NHVFbEJsZUtLVlcyY05qZ24rSUJpV28rNHMzNlVXc2lkV0RydFVsdmFPQXR3?=
 =?utf-8?B?d08xd2pncEdQd3AyeTd1dmhtelhaZUNIVEhHaFZ6RWFsbFpvamsvUHZ0d1A5?=
 =?utf-8?B?STBid2I2bEZtSVZydWZEV0dHcXA3d3pEeWFpMTNLZXNjZGNQdDNaMEs2RGg5?=
 =?utf-8?B?ekFEak52V1ZlOHYrYUh0eHk3aVh6ZHRpeHVQeUVDdnl3T3ZTdmtVKzNISEhS?=
 =?utf-8?Q?uaP+BkmIwY6hHHnw=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <3CAAEFA7881A7646838D3518EA312369@eurprd03.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AS2PR03MB9076.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1494dbca-ed52-487e-d211-08df505a215e
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Dec 2026 09:53:34.6490
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: sS0K4Zwj0WVG4VKFrF9ED5zzmgiwqTuC2ZXpTMwVUk1zvI76ttwX15bgraa9nlPv8lTFdx7djOn402E1JuU9gQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV4PR03MB442974
X-purgate-ID: tlsNG-c1860d/1796205220-CFCD387B-170EAACB/0/0
X-purgate-type: clean
X-purgate-size: 6146
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

WGVuIHByb2dyYW1zIG91dGJvdW5kIGlBVFUgd2luZG93IDEgZm9yIGNoaWxkIGJ1cyBjb25maWcg
c3BhY2UNCmFjY2Vzc2VzLCBmb2xsb3dpbmcgdGhlIHByZS01LjExIExpbnV4IGxheW91dC4gU2lu
Y2UgTGludXggY29tbWl0DQo5ZjllNTlhNDgwOTUgKCJQQ0k6IGR3YzogU3VwcG9ydCBtdWx0aXBs
ZSBBVFUgbWVtb3J5IHJlZ2lvbnMiKSB0aGUNCmhhcmR3YXJlIGRvbWFpbiB1c2VzIHdpbmRvdyAw
IGZvciBjb25maWcgc3BhY2UgYW5kIHdpbmRvd3MgMSBhbmQgdXANCmZvciBNRU0gcmFuZ2VzLCBz
byBldmVyeSBjb25maWcgYWNjZXNzIGZyb20gWGVuIG92ZXJ3cml0ZXMgdGhlIGZpcnN0DQpNRU0g
d2luZG93Lg0KDQpBZGQgdGhlICJwY2ktZHctY2ZnLWF0dSIgY29tbWFuZCBsaW5lIG9wdGlvbiB0
byBzZWxlY3QgdGhlIHdpbmRvdyBhbmQNCmRlZmF1bHQgaXQgdG8gMCB0byBtYXRjaCBjdXJyZW50
IExpbnV4LiBPbGRlciBrZXJuZWxzIG5lZWQNCnBjaS1kdy1jZmctYXR1PTEuDQoNClNpZ25lZC1v
ZmYtYnk6IE15a3l0YSBQb3R1cmFpIDxteWt5dGFfcG90dXJhaUBlcGFtLmNvbT4NCi0tLQ0KIGRv
Y3MvbWlzYy94ZW4tY29tbWFuZC1saW5lLnBhbmRvYyB8IDEwICsrKysrKysrKysNCiB4ZW4vYXJj
aC9hcm0vcGNpL3BjaS1kZXNpZ253YXJlLmMgfCAxMiArKysrKysrKy0tLS0NCiB4ZW4vYXJjaC9h
cm0vcGNpL3BjaS1kZXNpZ253YXJlLmggfCAgMSAtDQogMyBmaWxlcyBjaGFuZ2VkLCAxOCBpbnNl
cnRpb25zKCspLCA1IGRlbGV0aW9ucygtKQ0KDQpkaWZmIC0tZ2l0IGEvZG9jcy9taXNjL3hlbi1j
b21tYW5kLWxpbmUucGFuZG9jIGIvZG9jcy9taXNjL3hlbi1jb21tYW5kLWxpbmUucGFuZG9jDQpp
bmRleCBhNmYwODQ2M2QxLi5jY2M4Zjg0OWRkIDEwMDY0NA0KLS0tIGEvZG9jcy9taXNjL3hlbi1j
b21tYW5kLWxpbmUucGFuZG9jDQorKysgYi9kb2NzL21pc2MveGVuLWNvbW1hbmQtbGluZS5wYW5k
b2MNCkBAIC0yMDc3LDYgKzIwNzcsMTYgQEAgYmVoYXZpb3IuKioNCiAgIEluIGl0cyBuZWdhdGl2
ZSBmb3JtLCBhbGxvd3MgdG8gc3VwcHJlc3MgY2VydGFpbiBxdWlyayB3b3JrYXJvdW5kcywgaW4g
Y2FzZQ0KICAgdGhleSBjYXVzZSBpc3N1ZXMuDQogDQorIyMjIHBjaS1kdy1jZmctYXR1IChhcm0p
DQorPiBgPSA8aW50ZWdlcj5gDQorDQorPiBEZWZhdWx0OiBgMGANCisNCitPdXRib3VuZCBpQVRV
IHdpbmRvdyB1c2VkIGJ5IFhlbiBmb3IgY29uZmlnIHNwYWNlIGFjY2Vzc2VzIG9uIERlc2lnbldh
cmUgUENJZQ0KK2hvc3QgYnJpZGdlcy4gIEl0IG11c3Qgbm90IGNsYXNoIHdpdGggdGhlIHdpbmRv
d3MgcHJvZ3JhbW1lZCBieSB0aGUgaGFyZHdhcmUNCitkb21haW4uICBMaW51eCA1LjExIGFuZCBs
YXRlciB1c2Ugd2luZG93IDAgZm9yIGNvbmZpZyBzcGFjZSwgb2xkZXIgdmVyc2lvbnMNCit1c2Ug
d2luZG93IDEuDQorDQogIyMjIHBjaS1waGFudG9tDQogPiBgPVs8c2VnPjpdPGJ1cz46PGRldmlj
ZT4sPHN0cmlkZT5gDQogDQpkaWZmIC0tZ2l0IGEveGVuL2FyY2gvYXJtL3BjaS9wY2ktZGVzaWdu
d2FyZS5jIGIveGVuL2FyY2gvYXJtL3BjaS9wY2ktZGVzaWdud2FyZS5jDQppbmRleCA5MDJkYTE5
ZThjLi4xM2NiNTg1MDk2IDEwMDY0NA0KLS0tIGEveGVuL2FyY2gvYXJtL3BjaS9wY2ktZGVzaWdu
d2FyZS5jDQorKysgYi94ZW4vYXJjaC9hcm0vcGNpL3BjaS1kZXNpZ253YXJlLmMNCkBAIC04LDYg
KzgsNyBAQA0KICAqLw0KIA0KICNpbmNsdWRlIDx4ZW4vZGVsYXkuaD4NCisjaW5jbHVkZSA8eGVu
L3BhcmFtLmg+DQogI2luY2x1ZGUgPGFzbS9pby5oPg0KIA0KICNpbmNsdWRlICJwY2ktZGVzaWdu
d2FyZS5oIg0KQEAgLTI3LDYgKzI4LDEwIEBADQogICovDQogI2RlZmluZSBsb3dlcl8zMl9iaXRz
KG4pICgodWludDMyX3QpKChuKSAmIDB4ZmZmZmZmZmZVKSkNCiANCisvKiBMaW51eCA+PSA1LjEx
IHVzZXMgb3V0Ym91bmQgd2luZG93IDAgZm9yIGNvbmZpZyBzcGFjZSwgb2xkZXIgb25lcyB1c2Ug
MS4gKi8NCitzdGF0aWMgdW5zaWduZWQgaW50IF9fcm9fYWZ0ZXJfaW5pdCBjZmdfYXR1X2luZGV4
Ow0KK2ludGVnZXJfcGFyYW0oInBjaS1kdy1jZmctYXR1IiwgY2ZnX2F0dV9pbmRleCk7DQorDQog
c3RhdGljIGludCBkd19wY2llX3JlYWQodm9pZCBfX2lvbWVtICphZGRyLCB1bnNpZ25lZCBpbnQg
bGVuLCB1aW50MzJfdCAqdmFsKQ0KIHsNCiAgICAgaWYgKCAhSVNfQUxJR05FRCgodWludHB0cl90
KWFkZHIsIGxlbikgKQ0KQEAgLTI4Miw4ICsyODcsNyBAQCB2b2lkIF9faW9tZW0gKmR3X3BjaWVf
Y2hpbGRfbWFwX2J1cyhzdHJ1Y3QgcGNpX2hvc3RfYnJpZGdlICpicmlkZ2UsDQogICAgICAgICAg
ICAgIFBDSUVfQVRVX0ZVTkMoUENJX0ZVTkMoc2JkZi5kZXZmbikpOw0KIA0KICAgICAvKiBGSVhN
RTogUGFyZW50IGlzIHRoZSByb290IGJ1cywgc28gdXNlIFBDSUVfQVRVX1RZUEVfQ0ZHMC4gKi8N
Ci0gICAgcmV0ID0gZHdfcGNpZV9wcm9nX291dGJvdW5kX2F0dShicmlkZ2UsIFBDSUVfQVRVX1JF
R0lPTl9JTkRFWDEsDQotICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgUENJRV9B
VFVfVFlQRV9DRkcwLA0KKyAgICByZXQgPSBkd19wY2llX3Byb2dfb3V0Ym91bmRfYXR1KGJyaWRn
ZSwgY2ZnX2F0dV9pbmRleCwgUENJRV9BVFVfVFlQRV9DRkcwLA0KICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgIGJyaWRnZS0+Y2hpbGRfY2ZnLT5waHlzX2FkZHIsIGJ1c2RldiwN
CiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBicmlkZ2UtPmNoaWxkX2NmZy0+
c2l6ZSk7DQogICAgIGlmICggcmV0ICkNCkBAIC0zMTMsNyArMzE3LDcgQEAgaW50IGR3X3BjaWVf
Y2hpbGRfY29uZmlnX3JlYWQoc3RydWN0IHBjaV9ob3N0X2JyaWRnZSAqYnJpZGdlLCBwY2lfc2Jk
Zl90IHNiZGYsDQogDQogICAgIHJldCA9IHBjaV9nZW5lcmljX2NvbmZpZ19yZWFkKGJyaWRnZSwg
c2JkZiwgcmVnLCBsZW4sIHZhbHVlKTsNCiAgICAgaWYgKCAhcmV0ICYmIChwcml2LT5udW1fdmll
d3BvcnQgPD0gMikgKQ0KLSAgICAgICAgcmV0ID0gZHdfcGNpZV9wcm9nX291dGJvdW5kX2F0dShi
cmlkZ2UsIFBDSUVfQVRVX1JFR0lPTl9JTkRFWDEsDQorICAgICAgICByZXQgPSBkd19wY2llX3By
b2dfb3V0Ym91bmRfYXR1KGJyaWRnZSwgY2ZnX2F0dV9pbmRleCwNCiAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgUENJRV9BVFVfVFlQRV9JTywNCiAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgYnJpZGdlLT5jaGlsZF9jZmctPnBoeXNfYWRkciwg
MCwNCiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgYnJpZGdlLT5jaGls
ZF9jZmctPnNpemUpOw0KQEAgLTMyOSw3ICszMzMsNyBAQCBpbnQgZHdfcGNpZV9jaGlsZF9jb25m
aWdfd3JpdGUoc3RydWN0IHBjaV9ob3N0X2JyaWRnZSAqYnJpZGdlLCBwY2lfc2JkZl90IHNiZGYs
DQogDQogICAgIHJldCA9IHBjaV9nZW5lcmljX2NvbmZpZ193cml0ZShicmlkZ2UsIHNiZGYsIHJl
ZywgbGVuLCB2YWx1ZSk7DQogICAgIGlmICggIXJldCAmJiAocHJpdi0+bnVtX3ZpZXdwb3J0IDw9
IDIpICkNCi0gICAgICAgIHJldCA9IGR3X3BjaWVfcHJvZ19vdXRib3VuZF9hdHUoYnJpZGdlLCBQ
Q0lFX0FUVV9SRUdJT05fSU5ERVgxLA0KKyAgICAgICAgcmV0ID0gZHdfcGNpZV9wcm9nX291dGJv
dW5kX2F0dShicmlkZ2UsIGNmZ19hdHVfaW5kZXgsDQogICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgIFBDSUVfQVRVX1RZUEVfSU8sDQogICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgIGJyaWRnZS0+Y2hpbGRfY2ZnLT5waHlzX2FkZHIsIDAsDQogICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIGJyaWRnZS0+Y2hpbGRfY2ZnLT5z
aXplKTsNCmRpZmYgLS1naXQgYS94ZW4vYXJjaC9hcm0vcGNpL3BjaS1kZXNpZ253YXJlLmggYi94
ZW4vYXJjaC9hcm0vcGNpL3BjaS1kZXNpZ253YXJlLmgNCmluZGV4IGJkOTNkYWI2ZjIuLjZkZmUy
N2Q3ZTQgMTAwNjQ0DQotLS0gYS94ZW4vYXJjaC9hcm0vcGNpL3BjaS1kZXNpZ253YXJlLmgNCisr
KyBiL3hlbi9hcmNoL2FybS9wY2kvcGNpLWRlc2lnbndhcmUuaA0KQEAgLTI1LDcgKzI1LDYgQEAN
CiAjZGVmaW5lIFBDSUVfQVRVX1VQUEVSX1RBUkdFVCAgICAgICAgICAgMHg5MUMNCiAjZGVmaW5l
IFBDSUVfQVRVX1VQUEVSX0xJTUlUICAgICAgICAgICAgMHg5MjQNCiANCi0jZGVmaW5lIFBDSUVf
QVRVX1JFR0lPTl9JTkRFWDEgIDB4MQ0KICNkZWZpbmUgUENJRV9BVFVfVFlQRV9JTyAgICAgICAg
MHgyDQogI2RlZmluZSBQQ0lFX0FUVV9UWVBFX0NGRzAgICAgICAweDQNCiANCg0KLS0tDQpiYXNl
LWNvbW1pdDogYWJjNDdhY2E5OGZhODdlOWZkZWJkMGU5ZjdmYmJiYWE0ODIwNTZmYg0KY2hhbmdl
LWlkOiAyMDI2MTIwMi1wY2ktZHctY2ZnLWF0dS0wMTE3ZDE4YjQ2MzANCg==

