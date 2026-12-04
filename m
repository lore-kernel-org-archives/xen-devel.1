Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76791606A322
	for <xen-devel@archiver.kernel.org>; Fri,  4 Dec 2026 00:52:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=qTsc7WmN
Received: from list by lists.xenproject.org with outflank-mailman.1513425.1705048 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZHWa-0004sd-RB; Fri, 04 Dec 2026 00:51:44 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1513425.1705048; Fri, 04 Dec 2026 00:51:44 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZHWa-0004sW-Nu; Fri, 04 Dec 2026 00:51:44 +0000
Received: by outflank-mailman (input) for mailman id 1513425;
 Fri, 04 Dec 2026 00:51:43 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Mykola_Kvach@epam.com>) id 1xZHWZ-0004sQ-Op
 for xen-devel@lists.xenproject.org; Fri, 04 Dec 2026 00:51:43 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZHWY-00FgCW-Mr
 for xen-devel@lists.xenproject.org; Fri, 04 Dec 2026 01:51:42 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b120e49-2eae-0a2a0a5409dd-0a2a4509c0f2-38
 for <xen-devel@lists.xenproject.org>; Fri, 04 Dec 2026 01:51:42 +0100
Received: from [52.101.70.120]
 (helo=AS8PR04CU009.outbound.protection.outlook.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b120e9e-be1a-0a2a45090019-34654678b09c-3
 for <xen-devel@lists.xenproject.org>; Fri, 04 Dec 2026 01:51:42 +0100
Received: from DB3PR0302MB9208.eurprd03.prod.outlook.com
 (2603:10a6:10:430::13) by VI0PR03MB10473.eurprd03.prod.outlook.com
 (2603:10a6:800:201::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Fri, 4 Dec
 2026 00:51:40 +0000
Received: from DB3PR0302MB9208.eurprd03.prod.outlook.com
 ([fe80::f257:38e:c0af:df28]) by DB3PR0302MB9208.eurprd03.prod.outlook.com
 ([fe80::f257:38e:c0af:df28%5]) with mapi id 15.21.0688.010; Fri, 4 Dec 2026
 00:51:40 +0000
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
 b=TCP9vaabEq6V3YG3231o/+oxNjj5HwHDeRSNNEuFQgx17NqHcQHcO9dRRPt9nPOmsscI453i4om3LLf0zvIyrAEdpdvJoiBTH6iLU3ZyHMfXsxkpoQlDR5xj43S7PyW+HJe7ZX4sYCpgMZxbPhkXbhb2DnNgECVZWUO7FqfHij5/CMQ+5+iZcKlIAmFf+a+DdPJQUUS4PJzpf01z4D7tq7La0rMh8c87IxvI9eEtoSooy2zb6Fu06ckKPifiYQF6YVElDlr6kqgi2wGgj3O/tP8do/hVAvTk+k9NFAZSVjcmMtJLmckAUToxdv3Y/EgpReIq3Exc2SadJqm8nhVg8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hD3XjKtb6ezP6yim2Z/2g7s7gZmeyJ/tgj0GVov47PE=;
 b=MhDy25GeV0DK3Z8kEvAWhAsFlWqFBF7z11Hj99Arp0vt/40PYfdz2HPQbuLyh0Ir/SiZyYTzZrlu32UoYBgzsmdgog223GYlO48KmVfE3IMRB3V+9FM/vokw+ROqAJ4vi46yO1v0D+xS+8RIwKChuXdlWVy7ct2NRm4X9kLI74uHljIoe0QQV+WE/3c0lZTax96IFGRFXqfoIYQ+N8pY1d6dkwg7uHM7DRVRhCHJuL353CKsJyAUzYEWfDZyxsur8BwOhJ9wB87XjmC46E2FZzrkQNxFkdswuh4sEx7aigQq2K1UwcfN0QTmVGbmW1AupiX3UYTb1pqhTCk6nxU3lQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hD3XjKtb6ezP6yim2Z/2g7s7gZmeyJ/tgj0GVov47PE=;
 b=qTsc7WmN3w7uHSTW4sjFw5tKRyP3yb6+7vTw4jfe1LrHLIfxobIKmKOV26RBq5IXSYiqb2t8T2u6Rpka0LIcifJlG8RFNejB/BqpItT4mS80Q51ICC5sgB7ZdmbPHKMWJCobH/oxyRZAGHf+vMAkRs5cVzocRvHMAorSq2c/z0K4Tyb17q0//p0OXWBLPHmjaZqL4wQ/SJDqy0BqbT6KTuB9Z99QPXz26qC4zHz+wEYBIhqZHs4Geqi2f9UTIPmaeZpnqaEOzVKJhrFxy1TbKk831IeHFUQOnSAgTwwNNLmNhsyZK5ScHJ0kUO7r447dGfaRlcFk/XlWEhEyGnA82w==
From: Mykola Kvach <Mykola_Kvach@epam.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Stefano Stabellini <sstabellini@kernel.org>, Julien Grall
	<julien@xen.org>, Bertrand Marquis <bertrand.marquis@arm.com>, Michal Orzel
	<michal.orzel@amd.com>, Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Subject: [PATCH] xen/arm: vgic: fix INTID calculation in GICv2 SGIPENDR
 handlers
Thread-Topic: [PATCH] xen/arm: vgic: fix INTID calculation in GICv2 SGIPENDR
 handlers
Thread-Index: AQHdg4mfgmwaDe+oo0SQQrw/t5F8cw==
Date: Fri, 4 Dec 2026 00:51:40 +0000
Message-ID: <20261204005128.236457-1-mykola_kvach@epam.com>
Accept-Language: en-US, uk-UA
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DB3PR0302MB9208:EE_|VI0PR03MB10473:EE_
x-ms-office365-filtering-correlation-id: 3bf68d66-ae35-4b94-54a6-08df51a0c22a
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|376014|1800799024|23010399003|38070700021|10067099003|11063799006|261021123027099003|56012099006|261102123227099003|261009223027099003|261021121427099003|18002099003;
x-microsoft-antispam-message-info:
 BrLxcOWRCdnKKfD9vQfs67P5mBqN1Aa/97sDYVgG6gAd6xwcXnOOFdzibHNVQ52DYzqbhcf4aPPW/sC8H4sJF0WFDPZ6zpscEUDoTkEFbcxF3DSLDAqddbJTXnevammfPxLL9ZhicDzjj3hyGDlC2aZdC5s0GvwHAl/pW3y7AT/iGSONgMWGOq06Gz4RMzIwXlUmIEzfgvHSjGKF4nhFKXF8CaaWYPvzEP0k14ewJh4vyktIV0MwtXzs0FNuzQs8CSR/dVQWA7Bh2sYH2w9VvAi0pEsltXPzFH8D0972sq8eLiNyWCFnIOsi1CWOFWanJ9ffrNZka/uSqRguINIk+0yTETDmA+/qD3TKEKQpjhT1V4cgFg/YA5o2HF86jbtEVmhoRFb6QNP2dlLLnzeWjgNa9fml2OOKP7ZvvkcB5nvN8st2FSgfN+lmnKF5Sv07jNIYO74KXQZ97Q0KylB/FbcdNsrGC2Ka+7a525dtDX4ySDKFWuaijPAWpZFsVkQvgVgfmUdoqIypXVQuywu5w2Gq3ymWNAiHh5VseawgR7d/QhN4j9tc7/s/8NaM78Zke/0J2O0niObQKCbukCa/NheuzETclkUFUV/75cAeVc8uH1qvNisTb2pZT8US0iTkEcM+mfVj2jk48iTtpCOHaFOqwKoqBwmQUiRg7hfsB8aESoqeqUgNcJ8KgLj1vFfq+lNDSJfuS6DcloqwQFl7J2l2OCnffK+HZGRmqHLOX2E=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DB3PR0302MB9208.eurprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(1800799024)(23010399003)(38070700021)(10067099003)(11063799006)(261021123027099003)(56012099006)(261102123227099003)(261009223027099003)(261021121427099003)(18002099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?UlhFQTlXUEY5N0FWNUJrQnA4ckxMUWxWSUR3Q0NicnJuY2Q3eXlzbDhLUjRB?=
 =?utf-8?B?T0RqTU5QQlBMMzBoZEo4b3QzOG9tdWRGa0JFU2I1OEUrTEx4NDd2U2p5N2hV?=
 =?utf-8?B?SlRSS2EwbDZZOENjcFJoaUNRTEVMSWwvRXlEYlYvdklBZ3ozeW1ZZlg4RnU1?=
 =?utf-8?B?NHFTMVZjQUR4YjgwbFljKzk1YUE2UXZ2YzczdE9XYmZHM1MrT2h4NVgyaE1F?=
 =?utf-8?B?VkVJV3R5WDhYS01ieFh1b2JTR09UZlhoU3M2SjIzeHhPQ3ZGUzNWYjZYVktu?=
 =?utf-8?B?SzI1WVRpSHN3VE8rdzFyVUM4elNkSW5EaThxVExRYTB4SGE4SW42YTJOeXRt?=
 =?utf-8?B?S3RtQit4R1pCV2MvbDUvUXJMK1BaTDN3ZHhMTDFkaTFuSSt0WDJUaGw0N2Fo?=
 =?utf-8?B?Z0hiMXdJcTJVd0hwNTZnT0o5U0FVOG9ZZWp4R05GS2lvNXNzeGxBbmxBQ3Vk?=
 =?utf-8?B?WnRaRjJLV2FNWUlUeUtiaVpWV1pkeHM4MzZRVmE2RHpKbldWWFlFTlllcjhq?=
 =?utf-8?B?S0xZTmFiRXpua0lnbWcyTEFyc1hDbDE5R1huMzhDTFVjSEJtODdjdjROeTV5?=
 =?utf-8?B?ckkzc3R4Ylp5N3IrSnBPOHg3akpMU1g0WDFMZW5VZlFldEliM1BIVXI2K3h1?=
 =?utf-8?B?UzdMVDZKR2kxTEFEV25TYXQ2RlhmbnJ4c1dGUFB6REhLS2NqdnpGS2dlRjl3?=
 =?utf-8?B?c1lObkRQS3JkR002VHdKdEtyTGVGcEg1L3g4UHVieXBYeHNWZGR6dXVwVy9V?=
 =?utf-8?B?N1VDbjN5Z3M2V09EU0Y5R1VibW9lUWNGNWRKMTFZeC9rRGxiS0gxTS96K05K?=
 =?utf-8?B?SU5qTEZpNjhsQ0dBY2JFQmNWMEN0N05xU2RxazF1NFpJZ0psRjFweXN6dWRL?=
 =?utf-8?B?VjArL1NWQnowVUxQbmw5eW5aS09HdlgyTmtEekd2MitXcEl3QjdhZ29ZS3pI?=
 =?utf-8?B?NE8xWVRjN2ZJaGxQUjIyeE9IUGMzQmNoUEFYZjVKTW8zbmtMa2cySm1hU2hi?=
 =?utf-8?B?b283aTBmZkpSSHJyWDlTL1RKWFFMbG5sSHFNRjlROVZFdnNKSGdTaXJ0M21q?=
 =?utf-8?B?MDgxRFNQMXBUT3JlZFpKRUhWM2xGaHFMMjBxdkYrcFljTFF2RTNmVERla2tQ?=
 =?utf-8?B?ZDNPYjlCUC9rOElqaG1YRlBDcUVVM2M4WWNkdXVjQk5IWHA2Q1c1dTFDd1ZH?=
 =?utf-8?B?THBGZGdNYlNJT3NpTGZ2ckhsc0Z3RlhMcFZ2cHA4SCtpTUZqc2lRcmZRaGRI?=
 =?utf-8?B?WmV0Sml3QnBxV0R2Zm1lWGUwRDhwRWpkVkZxTXpZOE1LeDRrU2xDaU9aUDRZ?=
 =?utf-8?B?bWwwY2NFUm1YdEl4LytHRUZ1M1hBN0FvVVlKdW1mV2FRNXBxS1p1dkpzUEpI?=
 =?utf-8?B?YldnTWMyVnpTbEk1bmh0a1hodnhCbHBrc0RsdzNPVXhFaytHWUhIbHQ5dm1R?=
 =?utf-8?B?SFlleUlKb0JXT0xvNTRQRUVJQXhmc0lLMjBkRUFoSkVqZVZob3ZiYnQyWUMv?=
 =?utf-8?B?dVAxSFEyTWlMNjZsMWY3SEo0S1FrdkZUZTBGZndVbFBkUFY5alVQOUljbEVl?=
 =?utf-8?B?cmNOekJOMnlBOExZUldqZmxTMDhheHR2WnYxMElabXZlWHZ5THMydkJ5Q3FN?=
 =?utf-8?B?SWw5Q2xqMGVkQVgxY3dEUVpDZlFDWnpvN3AwVzRJRWhKbXh4WG8xdHdhMk9B?=
 =?utf-8?B?SHpGMUVNN3JsL0d6RVRMYXlPYTV4ZitRSy9pQXNDSWZMWkNneE9IOW1lUVZ0?=
 =?utf-8?B?RjVnNllvdS90MnBhV1hwVm9xVHJPRVZnV0ZyL3RPK2VSSFhVY0ZSU05YRE9j?=
 =?utf-8?B?RVlBZEpzbUhSdkk0V0NUeXpWWHdKMytoRUhLVXQrdTNJSThFb2FRME8yNHpq?=
 =?utf-8?B?aVJXNlAxUTRCZUVDN0l6bE1TS0k5UDVzcnhpa1JrYzZwc3F0Yk5hb3Ixa2JJ?=
 =?utf-8?B?bDFESlBscXdaRUx1Vk93WHN1YnpFZ2JESmhneXZ6a0FoenNuMElqVlhuS0ww?=
 =?utf-8?B?aHZwZ3phbUJBQWx5bG43YzVuSDhlU1FSK2JRKzN5aVk1UnNVSm9ubldISm5J?=
 =?utf-8?B?OHgxY0lSUk9iZU55MUpkVW9mc2pybEl5a0V4UlpPM2YxaWp1Z2YrRWo4bng3?=
 =?utf-8?B?TnJkUnNFMW1TQzdRMkVyTThDcWQ5dk45VEZRYU9mV2h4SjNQcW1IaUhQcTJv?=
 =?utf-8?B?bXcyUklTV00vRmF2VExrTFJSa1FCMGF5YXFtWldVaURoOTNscjhubXQwaDQ4?=
 =?utf-8?B?Z3gyNFRqeGFqRjBoclkzWDI1M2UxOStzbUx3ZGduaDdsc3lCbXhWdHBSdEVz?=
 =?utf-8?B?OTRZekN4TWx5NUY2ZXJmZkN3ZXRUemdiQ1FPZXBkM2xvZHdhdW0zZz09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DB3PR0302MB9208.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3bf68d66-ae35-4b94-54a6-08df51a0c22a
X-MS-Exchange-CrossTenant-originalarrivaltime: 04 Dec 2026 00:51:40.3908
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: HW0dK4S3srwx9L5audxOyI54WEWgNF2t259yY2XgVySGAuELKgMUmqUXgHXTVuD28KpziY9sa8GIXMG8sr5eDg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR03MB10473
X-purgate-ID: tlsNG-bad1c0/1796345502-BD4C3034-F0F4B3FA/0/0
X-purgate-type: clean
X-purgate-size: 3498
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

R0lDRF9DUEVORFNHSVIgKDB4ZjEwKSBhbmQgR0lDRF9TUEVORFNHSVIgKDB4ZjIwKSBhcmUgMTYt
Ynl0ZSBhbGlnbmVkDQpyZWdpb25zIGZvciBTR0lzIDAuLjE1LiBIb3dldmVyLCB2Z2ljX21taW9f
cmVhZF9zZ2lwZW5kKCksDQp2Z2ljX21taW9fd3JpdGVfc2dpcGVuZGMoKSwgYW5kIHZnaWNfbW1p
b193cml0ZV9zZ2lwZW5kcygpIHVzZQ0KVkdJQ19BRERSX1RPX0lOVElEKGFkZHIsIDgpLCB3aGlj
aCBtYXNrcyBhZGRyIHdpdGggMHgzZmYuIEJlY2F1c2UgYWRkcg0KaXMgYSBmdWxsIGd1ZXN0IHBo
eXNpY2FsIGFkZHJlc3MsIHRoaXMgZ2l2ZXMgSU5USURzIDc4NC4uODE1IGluc3RlYWQNCm9mIDAu
LjE1Lg0KDQpBcyBhIHJlc3VsdCwgYW55IGd1ZXN0IGFjY2VzcyBoaXRzIEFTU0VSVChpbnRpZCA8
IFZHSUNfTlJfU0dJUykgaW4NCmRlYnVnIGJ1aWxkcywgb3IgYWNjZXNzZXMgd3Jvbmcgb3Igb3V0
LW9mLWJvdW5kcyBlbnRyaWVzIGluDQpkLT5hcmNoLnZnaWMuc3Bpc1tdIGluIHJlbGVhc2UgYnVp
bGRzLg0KDQpNYXNrIGFkZHIgd2l0aCAweDBmVSBpbnN0ZWFkIChhcyBpbiBMaW51eCBLVk0pIGFu
ZCBjaGVjaw0KaW50aWQgKyBsZW4gPD0gVkdJQ19OUl9TR0lTIGluIHRoZSBhc3NlcnRpb25zLg0K
DQpGaXhlczogYTExNDUyZjJkMzMwICgiQVJNOiBuZXcgVkdJQzogQWRkIFNHSVBFTkRSIHJlZ2lz
dGVyIGhhbmRsZXJzIikNCkFzc2lzdGVkLWJ5OiBBbnRpZ3Jhdml0eTpnZW1pbmktNC1uZW9uDQpT
aWduZWQtb2ZmLWJ5OiBNeWtvbGEgS3ZhY2ggPG15a29sYV9rdmFjaEBlcGFtLmNvbT4NCi0tLQ0K
IHhlbi9hcmNoL2FybS92Z2ljL3ZnaWMtbW1pby12Mi5jIHwgMTIgKysrKysrLS0tLS0tDQogMSBm
aWxlIGNoYW5nZWQsIDYgaW5zZXJ0aW9ucygrKSwgNiBkZWxldGlvbnMoLSkNCg0KZGlmZiAtLWdp
dCBhL3hlbi9hcmNoL2FybS92Z2ljL3ZnaWMtbW1pby12Mi5jIGIveGVuL2FyY2gvYXJtL3ZnaWMv
dmdpYy1tbWlvLXYyLmMNCmluZGV4IGZjMDQ3NDFjYTEuLmMxYmY3ZGEwNGQgMTAwNjQ0DQotLS0g
YS94ZW4vYXJjaC9hcm0vdmdpYy92Z2ljLW1taW8tdjIuYw0KKysrIGIveGVuL2FyY2gvYXJtL3Zn
aWMvdmdpYy1tbWlvLXYyLmMNCkBAIC0xODMsMTEgKzE4MywxMSBAQCBzdGF0aWMgdm9pZCB2Z2lj
X21taW9fd3JpdGVfdGFyZ2V0KHN0cnVjdCB2Y3B1ICp2Y3B1LA0KIHN0YXRpYyB1bnNpZ25lZCBs
b25nIHZnaWNfbW1pb19yZWFkX3NnaXBlbmQoc3RydWN0IHZjcHUgKnZjcHUsDQogICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBwYWRkcl90IGFkZHIsIHVuc2lnbmVk
IGludCBsZW4pDQogew0KLSAgICB1aW50MzJfdCBpbnRpZCA9IFZHSUNfQUREUl9UT19JTlRJRChh
ZGRyLCA4KTsNCisgICAgdWludDMyX3QgaW50aWQgPSBhZGRyICYgMHgwZlU7DQogICAgIHVpbnQz
Ml90IHZhbCA9IDA7DQogICAgIHVuc2lnbmVkIGludCBpOw0KIA0KLSAgICBBU1NFUlQoaW50aWQg
PCBWR0lDX05SX1NHSVMpOw0KKyAgICBBU1NFUlQoaW50aWQgKyBsZW4gPD0gVkdJQ19OUl9TR0lT
KTsNCiANCiAgICAgZm9yICggaSA9IDA7IGkgPCBsZW47IGkrKyApDQogICAgIHsNCkBAIC0yMDUs
MTEgKzIwNSwxMSBAQCBzdGF0aWMgdm9pZCB2Z2ljX21taW9fd3JpdGVfc2dpcGVuZGMoc3RydWN0
IHZjcHUgKnZjcHUsDQogICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIHBhZGRy
X3QgYWRkciwgdW5zaWduZWQgaW50IGxlbiwNCiAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgdW5zaWduZWQgbG9uZyB2YWwpDQogew0KLSAgICB1aW50MzJfdCBpbnRpZCA9IFZH
SUNfQUREUl9UT19JTlRJRChhZGRyLCA4KTsNCisgICAgdWludDMyX3QgaW50aWQgPSBhZGRyICYg
MHgwZlU7DQogICAgIHVuc2lnbmVkIGludCBpOw0KICAgICB1bnNpZ25lZCBsb25nIGZsYWdzOw0K
IA0KLSAgICBBU1NFUlQoaW50aWQgPCBWR0lDX05SX1NHSVMpOw0KKyAgICBBU1NFUlQoaW50aWQg
KyBsZW4gPD0gVkdJQ19OUl9TR0lTKTsNCiANCiAgICAgZm9yICggaSA9IDA7IGkgPCBsZW47IGkr
KyApDQogICAgIHsNCkBAIC0yMzAsMTEgKzIzMCwxMSBAQCBzdGF0aWMgdm9pZCB2Z2ljX21taW9f
d3JpdGVfc2dpcGVuZHMoc3RydWN0IHZjcHUgKnZjcHUsDQogICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgIHBhZGRyX3QgYWRkciwgdW5zaWduZWQgaW50IGxlbiwNCiAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgdW5zaWduZWQgbG9uZyB2YWwpDQogew0KLSAg
ICB1aW50MzJfdCBpbnRpZCA9IFZHSUNfQUREUl9UT19JTlRJRChhZGRyLCA4KTsNCisgICAgdWlu
dDMyX3QgaW50aWQgPSBhZGRyICYgMHgwZlU7DQogICAgIHVuc2lnbmVkIGludCBpOw0KICAgICB1
bnNpZ25lZCBsb25nIGZsYWdzOw0KIA0KLSAgICBBU1NFUlQoaW50aWQgPCBWR0lDX05SX1NHSVMp
Ow0KKyAgICBBU1NFUlQoaW50aWQgKyBsZW4gPD0gVkdJQ19OUl9TR0lTKTsNCiANCiAgICAgZm9y
ICggaSA9IDA7IGkgPCBsZW47IGkrKyApDQogICAgIHsNCi0tIA0KMi41My4wDQo=

