Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85AE7606A31C
	for <xen-devel@archiver.kernel.org>; Mon, 30 Nov 2026 11:50:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=JloeF2LI
Received: from list by lists.xenproject.org with outflank-mailman.1507549.1700611 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xXztw-0006JF-5K; Mon, 30 Nov 2026 11:50:32 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1507549.1700611; Mon, 30 Nov 2026 11:50:32 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xXztw-0006J5-1J; Mon, 30 Nov 2026 11:50:32 +0000
Received: by outflank-mailman (input) for mailman id 1507549;
 Mon, 30 Nov 2026 11:50:31 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Mykyta_Poturai@epam.com>) id 1xXztv-0006H0-Bv
 for xen-devel@lists.xenproject.org; Mon, 30 Nov 2026 11:50:31 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xXztu-000g0D-1J
 for xen-devel@lists.xenproject.org; Mon, 30 Nov 2026 12:50:30 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Mykyta_Poturai@epam.com>)
 id 6b0d6304-2eae-0a2a0a5409dd-0a2a4501a038-14
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 12:50:30 +0100
Received: from [52.101.69.108]
 (helo=AM0PR83CU005.outbound.protection.outlook.com)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Mykyta_Poturai@epam.com>)
 id 6b0d62fc-5bcc-0a2a45010019-3465456cc918-3
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 12:50:20 +0100
Received: from AS2PR03MB9076.eurprd03.prod.outlook.com (2603:10a6:20b:5fb::5)
 by DU2PR03MB8121.eurprd03.prod.outlook.com with HTTP via P2P;
 Mon, 30 Nov 2026 11:50:18 +0000
Received: from AS2PR03MB9076.eurprd03.prod.outlook.com
 ([fe80::bfe6:8f84:2f09:349c]) by AS2PR03MB9076.eurprd03.prod.outlook.com
 ([fe80::bfe6:8f84:2f09:349c%3]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 11:50:18 +0000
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
 b=eEnSWKkhJ8IVcwnV0H/cQW9vtzbgVsVdh5CRhgOs6hEzINb7BydQZAB3kzK7wWBiDm+tXLun0kouKqvdWKz7douYdpzpGL3D3djmlTLBTvAVeFW71yvZq0eAIjTENDEfGURhvFwJvFOXOOVvsfa6k5bS+xnIW3tADQDXlE4QhM7ry/hSfWS5XBt2E09oIJ55692LGQrrnEOyovFZtx3NhKThyNbTkurLXXM1uTnCyQUB05MmtJ18Q57NSgmJc79Goa/cTMcJ4WZI/rghJ2dMfmuTb6kEyrv4gyJtXzMsGFAbkvjj7OMSYnFygpRKSBCTd0C8L3a+SF2PI6h9cPgp8g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qq55rwZ/u8BQxIFPfyY8IPCgJmO/ewYXXkKULR3pI3o=;
 b=n7d1Salt60F0GOD7FlOKnKVUoUXlqtc/m/T4LBxzS7w46oOOO3Jtfk415CvUJBbp0cTfP0Gm3Ig9GJbScIIAJX7/7dZzRzFPXAf/FeMR3m3GGIIqJ8D95t0BHEezYRFkEMKOP0WylUHO3IiNlfVXCwo1khbIbxNbUBaNCFibhubbqJQN5j55TwgUg4mbe5mgbjP24b7lPLb+/kJfvt6qX0/DVHZUh3pTX2T/LgG9hTYtw3zwP6oWeaZ35ZRMoZK0AsfotUb0Xq2tlfoFBnMve6o3iin/OXEAmKSx8dtBJDO9gd9WQGv7l9Uv17akQhdUPZ2CSEudtYtWLWLc9K6NZw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qq55rwZ/u8BQxIFPfyY8IPCgJmO/ewYXXkKULR3pI3o=;
 b=JloeF2LIPmMpjRXqFTfwztOtFZ22AIROu0Kr/U9qb0kGB1Iyd8dnxLdThDu3Y+f0C9Kt0/+vi/EppWAKvARY4DqVHrDjLxJBAN1ZEGMa82H0p04dKcUSBAw72APm0orosEa6qpW1szrbJwntXOM5qO4chuySO/L4XGluj6uF0Dnj49w9FN4VG3bOrbIb+hsWBAUCq79e6gfvNYM/nGpanTJkrv2bVWvTDsjOpMIL6jp7vmqx6AJms4tMhRO+K+weqkINM9wYTawtivZ+IXpShvLIJIgdzv/epVDuoy6oTkLCqsa0MwTg1OtsCu3AEPY5jXF3tn1Ru+wAiCkPKBo7iQ==
From: Mykyta Poturai <Mykyta_Poturai@epam.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Mykyta Poturai <Mykyta_Poturai@epam.com>, Oleksandr Tyshchenko
	<Oleksandr_Tyshchenko@epam.com>, Stefano Stabellini <sstabellini@kernel.org>,
	Julien Grall <julien@xen.org>, Bertrand Marquis <bertrand.marquis@arm.com>,
	Michal Orzel <michal.orzel@amd.com>, Volodymyr Babchuk
	<Volodymyr_Babchuk@epam.com>, Andrew Cooper <andrew.cooper3@citrix.com>,
	Anthony PERARD <anthony.perard@vates.tech>, Jan Beulich <jbeulich@suse.com>,
	=?utf-8?B?Um9nZXIgUGF1IE1vbm7DqQ==?= <roger@xenproject.org>, Oleksii Kurochko
	<oleksii.kurochko@gmail.com>, Community Manager
	<community.manager@xenproject.org>
Subject: [PATCH v2 3/3] pci/rcar: Add support for Gen5 PCI host
Thread-Topic: [PATCH v2 3/3] pci/rcar: Add support for Gen5 PCI host
Thread-Index: AQHdgMD2GPOwAmQT3Ui9jC2fFJfFwA==
Date: Mon, 30 Nov 2026 11:50:15 +0000
Message-ID: <20261130-rcar-gen5-pci-host-v2-3-f012dfbee7ec@epam.com>
References: <20261130-rcar-gen5-pci-host-v2-0-f012dfbee7ec@epam.com>
In-Reply-To: <20261130-rcar-gen5-pci-host-v2-0-f012dfbee7ec@epam.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-traffictypediagnostic: AS2PR03MB9076:EE_|DU2PR03MB8121:EE_
x-ms-publictraffictype: Email
client-request-id: 377f262e-17ff-49dc-86f6-cc494dde2ad3
request-id: be7ef11d-e790-4ac7-2e65-08df4ed81af1
x-ms-office365-filtering-correlation-id: be7ef11d-e790-4ac7-2e65-08df4ed81af1
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|7416014|1800799024|366016|23010399003|11063799006|6133799003|261009223027099003|22082099003|18002099003|10067099003|56012099006|261102123227099003|261028144727099003|261026121527099003|261026140227099003|261021123027099003|261021121427099003|261022105027099003|38070700021;
x-microsoft-antispam-message-info:
 LctWfZQGPGjH+dz5EpsfBqkUrohbyIDyLGSPxUHBjK+YQckffKEdVBgzgfzfB4PypftEaKiI4IlB7fFsWXOEwkt/1q9wFtOtPh/Ykm2J3aMF9D9+xci/T5mdNyOrckAvueM7mnNG1YGaGiLwMv5kHdaVs9Ap1wskVqU7qwNDS1J3FP1PWGTL6a50oXTG8zwexWK0jwLyeilNXxpU7/qbGOKdC2PetUvxoUi97+cWgqLFs/XY/V9afcYohYPAUy2XPqm69rNJ9Y9bdjWGb9MGNQM5mBnnXggOs2elTGxiBg0iQk7rJ9BQGhUggu3FoJK2TQ0BHE26AUqeXHZjuKMzHMFRnBNdqkM3tQMIxFW6Fv9L52jetQllVWQ5KUotmF8S0ZmNqTGEmzHnkkEt9391CSaUYwUMiBgLQY7+GKEUCHLzFb0kzkFDXw/angFaRHZzKppugSJzR5Am+XYt3FEgGj0KF8nX4O3WDJjnjQunOhX2TGoPUK8avbm9iBYIb8qBAZDc0sVAZS7Jd8KddoV74D9SUnRvmzeLcrawH7DsSzeN9IfctuGuawfq5ewKNgOU3Gf90VcvKYfJ82qkcXo4wP+RNNb4VIa8ZWeVQ9q8QOmDsH5jk4SKxdvSzSUK9zDo5v9W6tTfYQ9lQaanR+Sg52DzYQSINWctoHgxAfa/noU=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(366016)(23010399003)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021123027099003)(261021121427099003)(261022105027099003)(38070700021);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?cXV0Mkp1TE9aRFFKanFXMzJQS09wNk9ubEFsdGZBYWJyQW03UE92cFJmSlV4?=
 =?utf-8?B?enZDR2xheTM1TmlXcy9nQ2JvcFFhbUNtNkREdXdhUVFvYko5VG51Sk1xMC9i?=
 =?utf-8?B?YXNUSzNQY3IzOERBOGRCTG1QZ2ZMalpRQkw2Zlc3TXIreXFNalFFM2h0ZlhW?=
 =?utf-8?B?Zm1obmgrQ1BwNW45eVJKUVc4cS95K1lIcWxvNzR5TUpqTEEwTTJzQXo4Ly91?=
 =?utf-8?B?S0hySGtTeXg5ZTFITlloY0QwbVRtTFE2dVFuMHhVSUNqRVlBMlU0L25LK2Yw?=
 =?utf-8?B?YlNpRldFQXFwMW9EQ1owNXhHdVRuelRBTU50UC9CWXFGSThJRzJiY1hHbzQ5?=
 =?utf-8?B?MUNJeW9xQ3JHT0NyRmZnaDR4NUc1WjQrZWdyY2tRcE9WTElOZmNtNzZDTTBZ?=
 =?utf-8?B?d1pHSEdxV0Y1eTNvQU1taDRpUVhYMkI0WDdYWU53aktSTlJ1Y1hBWTlIemxt?=
 =?utf-8?B?MkpNOFgvNFA2VFpzRGtjRGs1dEtPOFl5bG9ReEkxQ2ZyVlgwNFJVQ01KZXN0?=
 =?utf-8?B?aHRISVVaNHUvSkxHZUxURnl3ZzlqUHdFYlpSdHpOb3FETXZLOFRodjBLSWJO?=
 =?utf-8?B?Sk1pcnhhdVB6dW81ZXV1aWJ1ZG1DZ1hjYUxkUVBocjRxcHFXamNFTmFHWFY3?=
 =?utf-8?B?ZWVBbzlaeUl4M1B1ZWkraFExR1BIOGhCMWp3Mml1S1hXd29VQVhRWVdnbFVK?=
 =?utf-8?B?eGZzMUJVaWdCeVBvNXFPMXRVeEJFTEwzQno4VllOMkMyb1NCeTAxdDZTWEk4?=
 =?utf-8?B?V1BlL0srQitXbVkwNjhaNDUydHNvWXBZZmtVeGZhUW55aW9IdlRMbDlBd2FD?=
 =?utf-8?B?bm13Nk1tTEZTb0w1WUZsOVM0TnhoNS84NkVCdFFMNldyL2pqUTFYM1dHTW9Z?=
 =?utf-8?B?dG14SUl1WkIxUkN3eHZoOXdud3U2N1Y3M0RUUkEwZ0t0Ry9RUjl2SFdBTDFH?=
 =?utf-8?B?L054UUdHK2N2N2pFU1picmZHbk5JSldxRWtnbFJnNEV4Yk1rSXFMNXMrVzR5?=
 =?utf-8?B?YjdaQ3ZsVy9iZkhEdHVhTGpPdHlUb3pTMDhXK2FuNlJibzl3UEtNSDl4cDZr?=
 =?utf-8?B?cVlnVkdLTVExTEp2cVhJUExYSmJEMXltTG51ZGtUbldicUpQOFhCcEdrei9o?=
 =?utf-8?B?K2haN05KQ2wwQ1VIMlFiNWg1RFg0UDM0OUxVOWNxb2dKb2taUTdRMVZramRs?=
 =?utf-8?B?MW1lbGkzZHVMSU1Jd2VTZDBVMHpTcW5FUHN2RGZBdjZucHFMZjlEZ2dPRXpk?=
 =?utf-8?B?dS8xRi95dDJOVkw0bW52VTJmZU9GV3N6T2d6bmdXNXRqeEZQcllTRjBSMDI0?=
 =?utf-8?B?UWlKbmE0YTdNSGdxQUFPelRDaFNVL0hLeGxHSlRpM2NJRnhmZGlqOFRWZ0ZI?=
 =?utf-8?B?T2plMVpEQWdIWDVVV01KV0Vtdkplb2xhS0ZMU1A2ZUpUMFI2QlNtMm1IQmJz?=
 =?utf-8?B?SDRaY2dEWjRPQ2E3aHozUHRaS0lBdm1hMWxobStEU0hPSzh3VXlzdHQzU2RL?=
 =?utf-8?B?R1RWR3ZDcWtpRGY1YWxvMW1zWGZoVnlWc3NRMkk2UDFqR3BCZndzTGprVDkw?=
 =?utf-8?B?ME02VSs4emgydHRLQnBLeHZXY3hwVCthR1h1cjdrRUMzazFQNS9IN0tEc1Nm?=
 =?utf-8?B?Tm5CV1BORitCbUhzY0tVbEdodXl0cGcyL1pIL3dhU1FPTEpnS1YycnRHZTVi?=
 =?utf-8?B?QTZZa2VlOTlMV2NhOVNQbWlvbUtRaUN6UXdFamNvai8yVDcza1JHYkkvSW5H?=
 =?utf-8?B?VUJTL2E2MFVZZDBrVm9LOGI5bDZSejZiV3V2L2MvVGdJQ2c3K0V6RDllYVN6?=
 =?utf-8?B?bWNBWnJMQnczbWdlZlNPMkNLaE1YQXpxWmtEanBzYS9CWVE3czZVOGQ1ZUts?=
 =?utf-8?B?dGRwdmxyc0p0bWtXNzlKOU5od1dSbCt4bUExNFMzSGp2ei9RRXNuMjU4VkpD?=
 =?utf-8?B?TFBKWERZYVgyVGdwZVkxNitTTWk4cTZCTnZteUNrU1NNRWJmNk1JZ2Z0Y3lw?=
 =?utf-8?B?SllXYVhab2JqUW44Ti9SYWVHN0hBVWVxMVZGR2QzVmxwMmJuSE5VeDRnY0NW?=
 =?utf-8?B?M3FaUDRWdnUzK3YzOW9LWWxUOHZGa0tFK2JRR3JwSFJNeTVhRUFEa0Q5MTBE?=
 =?utf-8?B?aHpKTkxqeGpuKzZMeWpYMnJEYTUxU2ZKRDdoZEVDMlBHQ2pSaVRyMGRkN0FT?=
 =?utf-8?B?dzM2OHhjRUxveDV5RlZaM0oyOVhvL1J3SjNEOHpoSTlIQnFrcE5YTmJvYU4x?=
 =?utf-8?B?aTEzMmVjTkg0WHlmRy9waHZyU2hkVXhGaG9KWGhYZnZMVkRMZXRqanJzK0Rj?=
 =?utf-8?B?cUk3VHB2azhFUGxadXpsZUtYdFVDUmtMOGpQOHZRZUVFdGRMYkRLZz09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <49D8031D7B563C49B5B369057D17A78D@eurprd03.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AS2PR03MB9076.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: be7ef11d-e790-4ac7-2e65-08df4ed81af1
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Nov 2026 11:50:15.6611
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 44Rj3o1uYq0N2CJ8A+mPMM6ACxLGTEZDzHj074GxlAIB8AwzJKAbGPHmUS4VoyPy3uYF2/cRmLPxEnZV0GonDg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU2PR03MB8121
X-purgate-ID: tlsNG-d62444/1796039420-4F3425FD-F20E4746/0/0
X-purgate-type: clean
X-purgate-size: 4624
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

QWRkIHN1cHBvcnQgZm9yIFJlbmVzYXMgUi1DYXIgR2VuNSBQQ0kgaG9zdCBjb250cm9sbGVyLiBU
aGlzIGluY2x1ZGVzDQp1cGRhdGluZyB0aGUgZGV2aWNlIHRyZWUgbWF0Y2ggdGFibGUgdG8gcmVj
b2duaXplIHRoZSBuZXcgY29tcGF0aWJsZQ0Kc3RyaW5nICJyZW5lc2FzLHJjYXItZ2VuNS1wY2ll
NiIgYW5kIHNraXBwaW5nIHRoZSAiYXBwIiByZWdpc3RlciByYW5nZQ0Kc2V0dXAgd2hlbiB0aGUg
aGFyZHdhcmUgZG9lcyBub3QgaGF2ZSBpdC4NCg0KR2VuNSBob3N0cyBkbyBub3QgZXhwb3NlIHRo
ZSAiYXBwIiByZWdpc3RlciByYW5nZSwgc28gb25seSBsb29rIGl0IHVwDQpvbiBHZW40Lg0KDQpT
aWduZWQtb2ZmLWJ5OiBNeWt5dGEgUG90dXJhaSA8bXlreXRhX3BvdHVyYWlAZXBhbS5jb20+DQpS
ZXZpZXdlZC1ieTogT2xla3NhbmRyIFR5c2hjaGVua28gPG9sZWtzYW5kcl90eXNoY2hlbmtvQGVw
YW0uY29tPg0KLS0tDQp2MS0+djI6DQoqIGNsYXJpZnkgdGhlIGNvbW1pdCBtZXNzYWdlIHJlZ2Fy
ZGluZyBhcHAgcmVnaXN0ZXJzDQoqIGRyb3AgQVNTRVJUKCkgYWZ0ZXIgZHRfbWF0Y2hfbm9kZSgp
DQoqIGFkZCBDSEFOR0VMT0cubWQgZW50cnkNCi0tLQ0KIENIQU5HRUxPRy5tZCAgICAgICAgICAg
ICAgICAgICAgIHwgIDIgKysNCiB4ZW4vYXJjaC9hcm0vcGNpL3BjaS1ob3N0LXJjYXIuYyB8IDE2
ICsrKysrKysrKysrKystLS0NCiAyIGZpbGVzIGNoYW5nZWQsIDE1IGluc2VydGlvbnMoKyksIDMg
ZGVsZXRpb25zKC0pDQoNCmRpZmYgLS1naXQgYS9DSEFOR0VMT0cubWQgYi9DSEFOR0VMT0cubWQN
CmluZGV4IGY5Njc0MzdlZGEuLmUwOWM0ZDBiMzQgMTAwNjQ0DQotLS0gYS9DSEFOR0VMT0cubWQN
CisrKyBiL0NIQU5HRUxPRy5tZA0KQEAgLTE3LDYgKzE3LDggQEAgVGhlIGZvcm1hdCBpcyBiYXNl
ZCBvbiBbS2VlcCBhIENoYW5nZWxvZ10oaHR0cHM6Ly9rZWVwYWNoYW5nZWxvZy5jb20vZW4vMS4w
LjAvKQ0KICAgICAgYWZ0ZXJ3YXJkcy4NCiANCiAjIyMgQWRkZWQNCisgLSBPbiBBcm06DQorICAg
LSBSLUNhciBHZW41IFBDSSBob3N0IGNvbnRyb2xsZXIgc3VwcG9ydC4NCiANCiAjIyMgUmVtb3Zl
ZA0KICAtIE9uIEFybToNCmRpZmYgLS1naXQgYS94ZW4vYXJjaC9hcm0vcGNpL3BjaS1ob3N0LXJj
YXIuYyBiL3hlbi9hcmNoL2FybS9wY2kvcGNpLWhvc3QtcmNhci5jDQppbmRleCA4ODNjY2ZhZWNh
Li5iNGY2NzhkNmYwIDEwMDY0NA0KLS0tIGEveGVuL2FyY2gvYXJtL3BjaS9wY2ktaG9zdC1yY2Fy
LmMNCisrKyBiL3hlbi9hcmNoL2FybS9wY2kvcGNpLWhvc3QtcmNhci5jDQpAQCAtMTcsNiArMTcs
OSBAQA0KIA0KICNkZWZpbmUgUkNBUl9EV0NfVkVSU0lPTiAgICAgMHg1MjBBDQogDQorI2RlZmlu
ZSBSQ0FSX0dFTjQgICAgNA0KKyNkZWZpbmUgUkNBUl9HRU41ICAgIDUNCisNCiAvKiBQQ0lFIEJE
Ri1PU0lEIGFzc2lnbm1lbnQgKi8NCiAjZGVmaW5lIENOVklEKG4pICAgICAgICAgICAgICgweDcw
MCArICgobikgKiA0KSkNCiAjZGVmaW5lIENOVklEX0NOVl9FTiAgICAgICAgICgxVSA8PCAzMSkN
CkBAIC04Nyw4ICs5MCw5IEBAIHN0YXRpYyBjb25zdCBzdHJ1Y3QgcGNpX2VjYW1fb3BzIHJjYXJf
cGNpZV9jaGlsZF9vcHMgPSB7DQogfTsNCiANCiBzdGF0aWMgY29uc3Qgc3RydWN0IGR0X2Rldmlj
ZV9tYXRjaCBfX2luaXRjb25zdHJlbCByY2FyX3BjaWVfZHRfbWF0Y2hbXSA9IHsNCi0gICAgeyAu
Y29tcGF0aWJsZSA9ICJyZW5lc2FzLHI4YTc3OWYwLXBjaWUiIH0sDQotICAgIHsgLmNvbXBhdGli
bGUgPSAicmVuZXNhcyxyOGE3NzlnMC1wY2llIiB9LA0KKyAgICB7IC5jb21wYXRpYmxlID0gInJl
bmVzYXMscjhhNzc5ZjAtcGNpZSIsIC5kYXRhID0gKHZvaWQgKilSQ0FSX0dFTjQgfSwNCisgICAg
eyAuY29tcGF0aWJsZSA9ICJyZW5lc2FzLHI4YTc3OWcwLXBjaWUiLCAuZGF0YSA9ICh2b2lkICop
UkNBUl9HRU40IH0sDQorICAgIHsgLmNvbXBhdGlibGUgPSAicmVuZXNhcyxyY2FyLWdlbjUtcGNp
ZTYiLCAuZGF0YSA9ICh2b2lkICopUkNBUl9HRU41IH0sDQogICAgIHt9LA0KIH07DQogDQpAQCAt
MTgyLDYgKzE4Niw3IEBAIHZvaWQgcmNhcjRfcGNpZV9iZGZfbXNrX3NldChzdHJ1Y3QgcGNpX2hv
c3RfYnJpZGdlICpicmlkZ2UsIHVuc2lnbmVkIGludCByZWdfaWQsDQogc3RhdGljIGludCBfX2lu
aXQgcGNpX2hvc3RfcmNhcl9wcm9iZShzdHJ1Y3QgZHRfZGV2aWNlX25vZGUgKmRldiwNCiAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIGNvbnN0IHZvaWQgKmRhdGEpDQogew0K
KyAgICBjb25zdCBzdHJ1Y3QgZHRfZGV2aWNlX21hdGNoICptYXRjaDsNCiAgICAgc3RydWN0IHBj
aV9ob3N0X2JyaWRnZSAqYnJpZGdlOw0KICAgICBwYWRkcl90IGFwcF9waHlzX2FkZHI7DQogICAg
IHBhZGRyX3QgYXBwX3NpemU7DQpAQCAtMTk5LDYgKzIwNCwxMCBAQCBzdGF0aWMgaW50IF9faW5p
dCBwY2lfaG9zdF9yY2FyX3Byb2JlKHN0cnVjdCBkdF9kZXZpY2Vfbm9kZSAqZGV2LA0KICAgICAg
ICAgZ290byBlcnI7DQogICAgIH0NCiANCisgICAgbWF0Y2ggPSBkdF9tYXRjaF9ub2RlKHJjYXJf
cGNpZV9kdF9tYXRjaCwgZGV2KTsNCisgICAgaWYgKCBtYXRjaC0+ZGF0YSAhPSAodm9pZCAqKVJD
QVJfR0VONCApDQorICAgICAgICBnb3RvIHNraXBfYXBwOw0KKw0KICAgICBhcHBfaWR4ID0gZHRf
cHJvcGVydHlfbWF0Y2hfc3RyaW5nKGRldiwgInJlZy1uYW1lcyIsICJhcHAiKTsNCiAgICAgaWYg
KCBhcHBfaWR4IDwgMCApDQogICAgIHsNCkBAIC0yMjMsNiArMjMyLDcgQEAgc3RhdGljIGludCBf
X2luaXQgcGNpX2hvc3RfcmNhcl9wcm9iZShzdHJ1Y3QgZHRfZGV2aWNlX25vZGUgKmRldiwNCiAg
ICAgcHJpbnRrKCJBUFAgYXQgW21lbSAweCUiIFBSSXBhZGRyICItMHglIiBQUklwYWRkciAiXVxu
IiwgYXBwX3BoeXNfYWRkciwNCiAgICAgICAgICAgIGFwcF9waHlzX2FkZHIgKyBhcHBfc2l6ZSAt
IDEpOw0KIA0KK3NraXBfYXBwOg0KICAgICBkd19wY2llX3NldF9wcml2KGJyaWRnZSwgcHJpdik7
DQogICAgIGR3X3BjaWVfc2V0X3ZlcnNpb24oYnJpZGdlLCBSQ0FSX0RXQ19WRVJTSU9OKTsNCiAN
CkBAIC0yMzIsNyArMjQyLDcgQEAgZXJyOg0KICAgICByZXR1cm4gcmV0Ow0KIH0NCiANCi1EVF9E
RVZJQ0VfU1RBUlQocGNpX2dlbiwgIlBDSSBIT1NUIFItQ0FSIEdFTjQiLCBERVZJQ0VfUENJX0hP
U1RCUklER0UpDQorRFRfREVWSUNFX1NUQVJUKHBjaV9nZW4sICJQQ0kgSE9TVCBSLUNBUiBHRU40
L0dFTjUiLCBERVZJQ0VfUENJX0hPU1RCUklER0UpDQogLmR0X21hdGNoID0gcmNhcl9wY2llX2R0
X21hdGNoLA0KIC5pbml0ID0gcGNpX2hvc3RfcmNhcl9wcm9iZSwNCiBEVF9ERVZJQ0VfRU5EDQoN
Ci0tIA0KMi41Ni4xDQo=

