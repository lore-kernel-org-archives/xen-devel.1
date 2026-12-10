Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD770606A31A
	for <xen-devel@archiver.kernel.org>; Thu, 10 Dec 2026 02:57:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=k2YfkfVl
Received: from list by lists.xenproject.org with outflank-mailman.1520670.1708333 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbULg-0000Is-PF; Thu, 10 Dec 2026 02:57:36 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1520670.1708333; Thu, 10 Dec 2026 02:57:36 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbULg-0000Il-Ma; Thu, 10 Dec 2026 02:57:36 +0000
Received: by outflank-mailman (input) for mailman id 1520670;
 Thu, 10 Dec 2026 02:57:35 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Volodymyr_Babchuk@epam.com>) id 1xbULf-0000IS-3S
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 02:57:35 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbULe-00BOT0-GX
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 03:57:34 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Volodymyr_Babchuk@epam.com>)
 id 6b1a150f-bab6-0a2a0a5309dd-0a2a4501d73a-12
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 03:57:34 +0100
Received: from [52.101.83.101]
 (helo=GVXPR05CU001.outbound.protection.outlook.com)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Volodymyr_Babchuk@epam.com>)
 id 6b1a151e-5bcc-0a2a45010019-34655365921f-4
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 03:57:34 +0100
Received: from GV1PR03MB788477.eurprd03.prod.outlook.com
 (2603:10a6:150:805::10) by GV2PR03MB574964.eurprd03.prod.outlook.com with
 HTTP via P2P; Thu, 10 Dec 2026 02:57:31 +0000
Received: from GV1PR03MB788477.eurprd03.prod.outlook.com
 ([fe80::c759:686b:939a:1544]) by GV1PR03MB788477.eurprd03.prod.outlook.com
 ([fe80::c759:686b:939a:1544%4]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 02:57:31 +0000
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
 b=pbgYOvsUYFrnHnj2Jz4n8WQprKpw/SDdY9MiqSmwIdbUHbRH9RMaQL5WiKtg0+TWrHV6Hv3WkDTyg894pczzQmdGRSuCZNDUE/z94DdC19OOjwkLmXDCvnNlrnlFU4d0LabM6KdFiruBDpylD+3XJr26IfhZvC6lLtFJWWXvZWo0psun4JGfQLaq7XHYeRU0D93dln2oGejNykNEXgGdPnjjO7RbvN3pIXeMPzbe3hDttT4ABr95TrckTTjOknMFeGWQCpxKAyDHO8Jll9kDLpG1lhR38Rdaiq1+OvptVUxWrDo1J9KIHdetfiqpsMoQU1A4sbFHFlyYcAfy8ry8Dg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=U0qJeqMDXAiOAkj/+w+Ln6QrwkcaR1VgwlJNyuUJLt4=;
 b=TJApdGCsh4VaFSg9P3T4fbcx0OzzdlsHN+lyqejQO2Es46n7UcxahNcNOwUKdFOCOPTXrm2lJ5NI3UWytcOmOfZ7FrreoHGC1JE8T+CBjjp+XBTXfIiRlIjMnacZR3bUy3lN7j+l+BHMXgXrowroKp8luqYqMyjCCqiNnIsZh9oeOf7i+OvuU/t0/d+27t9mM7VE5oxW5XJZ7LbxOGqH95ryVe/A9vHhjDgueU5jwCbUPxvEYL73/M1PNwQCk+8/TlfA2Zu3zgRgJGQmclAUemPyRdlBHc+l1IrXAnoBJuOm4b5rNhluVKwHISZh79V1uP3nTbfxjxwin6H6ZTykIA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=U0qJeqMDXAiOAkj/+w+Ln6QrwkcaR1VgwlJNyuUJLt4=;
 b=k2YfkfVlFPm2jw2M9iXHbRj7B54gq9m71sjoWkZuWLwAIFGH7gQ1elE6w2FJiq4z10/Feuycfb/TY5bNvlIFo+pXK1xa3EyRkWi7JLb7zExV6l4u0B/EpAuV6XXob0Qdxnrt1OWyxs+aaipxBRqcyuoqOqfY2ukIszX6DP1vMzCtxwfBvfjS+9ug1Hv/9AGniiDBE5GG58QuWjnWe8tjPM+nKcaU7yd4rpEcI4A8iGxIQFZkQEdOMPRT6ix2FWZuHXh315x7KD/4xfbzUoyvCgrOIBmSBTkohDXtyDw7s9CvWhsBya+sZ6mYmT2UHx3FKuq94639XoqN3hh4zzEEmQ==
From: Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
To: Andrii Shtompel <andrew2311@gmail.com>
CC: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>,
	Bertrand Marquis <bertrand.marquis@arm.com>, Jens Wiklander
	<jenswi@kernel.org>, Stefano Stabellini <sstabellini@kernel.org>, Julien
 Grall <julien@xen.org>, "michal.orzel | Guest" <michal.orzel@amd.com>, Andrii
 Shtompel <Andrii_Shtompel@epam.com>
Subject: Re: [PATCH] xen/arm: optee: pass the RPMB probe capability to guests
Thread-Topic: [PATCH] xen/arm: optee: pass the RPMB probe capability to guests
Thread-Index: AQHdh///BFzy9lZ1iUukq2euT6R+v7dVlGKA
Date: Thu, 10 Dec 2026 02:57:31 +0000
Message-ID: <87h5gletba.fsf@epam.com>
References: <20261209170814.89205-1-andrew2311@gmail.com>
In-Reply-To: <20261209170814.89205-1-andrew2311@gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
user-agent: mu4e 1.14.4; emacs 31.1
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-traffictypediagnostic: GV1PR03MB788477:EE_|GV2PR03MB574964:EE_
x-ms-publictraffictype: Email
client-request-id: 1f118144-d5bc-4c32-a25f-2297b492a53e
request-id: 9c8d3bd5-6561-47c7-3f04-08df5669556a
x-ms-office365-filtering-correlation-id: 9c8d3bd5-6561-47c7-3f04-08df5669556a
x-ld-processed: b41b72d0-4e9f-4c26-8a69-f949f367c91d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|42112799006|366016|376014|1800799024|23010399003|38070700021|261026140227099003|10067099003|261028144727099003|261022105027099003|261026121527099003|261009223027099003|261102123227099003|261021123027099003|261021121427099003|18002099003|22082099003|11063799006|56012099006|6133799003;
x-microsoft-antispam-message-info:
 ut0GhwSY73kLwu0dtvInKmPbp0dwVC9yWRnytniNr5nBP6t2xs+IFXyC+HYC5yS3vOZPo0iz27qes56+QsqPwYhxS9Gjf/RY+NonCGk6/rmkWmUjTwx7y1d0MgxyBrDgM3c4CkE4UqpkmHU02TPoloLwfbGjLn9T4rmsS+uDw8c/KpwkiwIhzj9aFAns5wegQy490tPF/FQxb/pDonQ9eV+17e3cy8QVheN5emEyMeCqIvo0TIJ+4XFsZBxOog4hd0wnHkdeCoRC9ee/iJCZ56D43RiP2rQaFyietfJJhrpZQjQG7FbM2WrVx2nJ0TIueGVeq4UfoxCZhsnhMDNY4db9Ajl4Gfiuy7oTtuuHyfWBczK1AAPuE06UFbSfJ8IW/wh6K8QLl2mJv05eFcX6Zpo28kvRk5FVNVnyDSeQSADjH0tUQms6Q766MPTLU9BQwRPbEWNFrlMeAqoA6B65ANbtJUHYemwcnTAIigG9EtJgwC3RJSfAKHcb/iaa0AV/YwxVw03IGpNRQnPoBC+7Tvhx0C0BMtQPRlq16Cvy8ayQke5dweHHW+mQXxQHod8jsY7ktl6RQgP1iDXTA/IQ0Gs+wl5mSKRWQU+IwMhh8gH67JsG5wgkFb1LBy1k7Y76a6vtahIU4QVuMI7cvePU2O7VGitw1HY4ODchGWnHGCqOKKBxiiiWub3Psmh6uod7Zq9BBwc1pAcQk9qRyjZkhFWN59l0iXDCOCv5N8SSThI=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(42112799006)(366016)(376014)(1800799024)(23010399003)(38070700021)(261026140227099003)(10067099003)(261028144727099003)(261022105027099003)(261026121527099003)(261009223027099003)(261102123227099003)(261021123027099003)(261021121427099003)(18002099003)(22082099003)(11063799006)(56012099006)(6133799003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?allMVTA1cTNmNng4NDI0K3ZUTFJJR2YyL1ZTR2J2OGFSbmx5elpXelFwVk5q?=
 =?utf-8?B?UnIyVDF4YlF5aXZoYm16TVM2MERLdDVkWGc2MTM0WFhra2NxZnBoWjdrN3kv?=
 =?utf-8?B?elFQMnlWOUE3dDluVU9GY214bEQ2anRpZ0hEbS9UTGdQK0YvQS80bG5ONkNi?=
 =?utf-8?B?aHZvenhkbXpDTmI0N1NYMExDTUo2WWJMUHZPNjJNUSt3VzVuaUNTQ0xQWVF5?=
 =?utf-8?B?SThsMzdwVmVmeEc1Um5acDFKYW9wYWpLTVlVcDZ5QWZlckxSV2RxNlg5K0x6?=
 =?utf-8?B?emdpQmlyK3BUSnlhSWU4ajJ1ay9Rc29mNUV4UjB1NlNIeWZUdU85US9wa2Ev?=
 =?utf-8?B?T1VpbjNiVEFnckFoMzAxQWRzZVZncnRvRGdod1ljRE4vcFdjR1JuOVVkaEtm?=
 =?utf-8?B?STVXRTgrNWJVZ1FDUnVva2VxcTAwSUNiWXNXcEs3c0tGbDA3RmtNZ1JJc0Qv?=
 =?utf-8?B?WXFuYmo3UHBIOWF4U1pNNkJaQS9pM2JodlAyVlA1YVNDeXEvV1psRURzL2R1?=
 =?utf-8?B?aGNxY2o0dXFPaWZVaWs3MG9DMjR1TTdieDE5bzhuN0tjNzJHTUJZbzZNeTJt?=
 =?utf-8?B?WTdLNW13T0hrRXJoY0VrOE5FaERsai9NNVlIN0UrUzJGbS8wMjBQVU5VcmRo?=
 =?utf-8?B?b2pyODBkRzUvZ3BHcjJQUGs2K1RvOUQwMUIxcm1LYm1BQmtPakJQUit2UUg3?=
 =?utf-8?B?bnFTS1JwYkR6cUN0TjV4d3JsLy91MUNlTy9wM3RZL3hjOGNaSWJkR3hjck84?=
 =?utf-8?B?U1cvUElBZ0xja08wTnFXRS9qaVlCZTZRbUlXL28yZER5S1Bka01pdllSbFFO?=
 =?utf-8?B?L2FVUWZXeTVTcUxWWjhFVnp6RmdSVkxPWTcyVGZ4Sy9TQ3NzVXNUNEh2SXVs?=
 =?utf-8?B?RGhjVmtTNEt5aUtFeEZCMUgvTFdkVU5uNzY1SGt4QWJKL3Z6dFR4N0JSQ2RT?=
 =?utf-8?B?NzJsNnFlYmt6TVc2dDBYK0orc0U0WnpCYXF4OUJJQnh1MHUzYzJtZXJaMmhJ?=
 =?utf-8?B?L2M0TEpqTDNNRUNreDgrWUVta1NQQzVpdVhRQm1CMld2Y245SFVPamVlZnZp?=
 =?utf-8?B?QjJoeWJKR3U4cDFaSi93NWxrNDRObkM5MEN4dVd4NzFEVE54YzFNK25Rb1JW?=
 =?utf-8?B?aklmWkFkemM5aDNZWGIvcXJQcWZKcnFrYmc4THBxcTRzejhoQUk0YWdoMmxV?=
 =?utf-8?B?WXRBTGhRM0ZFVTZ5R0lTb0tqSEZnVDlKZmtJTXJBbXU1S0hCTjVUVXFTT1Np?=
 =?utf-8?B?aWUybkttQjhqWTJkOWNvQ3BHaVlrazJwbkZmRnpTdXdWblZiSTBaNFl5dk9s?=
 =?utf-8?B?U2oxVGRQREZHSjVsaEp3OHVibys1cFhmTzQ4d3MvSUlXcys2bUNuelZXZTJ0?=
 =?utf-8?B?bW1Jd3pBQnhITVhicWtOaCtqdmRSbXVITlFnNFFhazNtN3A2M0NsTWp0ZjhC?=
 =?utf-8?B?WFdIdDhHdkFWdVJRd1NkUzhVUEdYZVgrV0w0a2NBUTFoam5WamgxcVdUaDZh?=
 =?utf-8?B?V3ZSZXpydDNsckFUSkViMEorMlkycmFLRWFHUHErNmVha2dKRDM1Wk9selI3?=
 =?utf-8?B?NUphbDllMG1RRURUYm1sS1ZFZmJSWlJwOXViSC9xK2tHTDMzdmN5dGEzWE4v?=
 =?utf-8?B?L0hOb0VWVk1ZZ0crVjFDWjhTZi96WXpldEtmcGpNajNnTkpSMmNUMDV2aGRQ?=
 =?utf-8?B?OUk1dGJaZGFFS2FMRUxFM09idDk1T0NnUTBteFJQZU5zOEwweWlZamI0dVRH?=
 =?utf-8?B?L2I0Zk1KQVRIa0Zxd1V4V09wY2F6ZnJ2b3BlZ2xYOTZhKzdrRXFiQjYxQmRQ?=
 =?utf-8?B?QllPUktnaGNSRzZWQ0g0dG1aVVZNSis0Q2psaFFUYlcxbVUzelhaTDlleURI?=
 =?utf-8?B?UU9GVFlLWmRxTGd1M2Q0MWlKUzdZdmZTU0hVRTFnU2t2cklGaUs3c2VaVXJP?=
 =?utf-8?B?TVkyMUMwQlVKZzI5V0VDSXZDRkFLMmxkQlp3bzloYWEyekJzbDJDb1JTR2Zq?=
 =?utf-8?B?ZUtLbDRUZ3NvZjJ6dUs1bmpZQUpCdkw0cFI0T0hQSk9EajZ5Nnl3RFdSWjN4?=
 =?utf-8?B?ME11MEZBYnZlRnNTL3BEZ0l5a0pIaWIzYzFLcmdzY2l6WklxWFpTVlZRRCtB?=
 =?utf-8?B?SGtBVkxGVUUyRHlmdHdnSU5nUXMwdjFvRlBqY0h0TDkzNEdTenNJcUZrd1F2?=
 =?utf-8?B?TW1mSVdUVlFoZVRtQjNNbi9IZjVRMFBCeFJrNXMwNXR2S3FrblFaRi9HS2pr?=
 =?utf-8?B?OUtoYkZYdHNlZi9HUE9FblRFOEtGbkxNTTd2ckwvU3VyRjF3MHFyS0QzS3ph?=
 =?utf-8?B?VkVrYTJjTyt5N3RmWUV6TWowRE1LdWl1UlNIUFh6ZzZ6TUpFQWdhamtQUU9i?=
 =?utf-8?Q?oWdYASxd03jkhsgc=3D?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: GV1PR03MB788477.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9c8d3bd5-6561-47c7-3f04-08df5669556a
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 02:57:31.3929
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: bD49qVC0r4ZIOgmo4VIPlK4tH3BrLA39EVML16bgJ1e2sZL82eyEkX73dQSqRgUvLqG/LUdvPhkNsyLpT2+a77L9haFW4qLld7xNMUus1wY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR03MB574964
X-purgate-ID: tlsNG-d62444/1796871454-BD6EE5FD-592BDC25/0/0
X-purgate-type: clean
X-purgate-size: 3224
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgQW5kcmlpLA0KDQpBbmRyaWkgU2h0b21wZWwgPGFuZHJldzIzMTFAZ21haWwuY29tPiB3cml0
ZXM6DQoNCj4gW1lvdSBkb24ndCBvZnRlbiBnZXQgZW1haWwgZnJvbSBhbmRyZXcyMzExQGdtYWls
LmNvbS4gTGVhcm4gd2h5IHRoaXMgaXMgaW1wb3J0YW50IGF0IGh0dHBzOi8vYWthLm1zL0xlYXJu
QWJvdXRTZW5kZXJJZGVudGlmaWNhdGlvbiBdDQo+DQo+IEZyb206IEFuZHJpaSBTaHRvbXBlbCA8
YW5kcmlpX3NodG9tcGVsQGVwYW0uY29tPg0KPg0KPiBQYXNzIE9QVEVFX1NNQ19TRUNfQ0FQX1JQ
TUJfUFJPQkUgb24gdG8gZ3Vlc3RzIGluc3RlYWQgb2YgZmlsdGVyaW5nIGl0DQo+IG91dC4gVGhl
IHZhbHVlIGlzIGJpdCA3LCBhcyBpbiBPUC1URUUncyBjdXJyZW50IG9wdGVlX3NtYy5oLg0KPg0K
PiBMaW51eCByb3V0ZXMgT1AtVEVFJ3MgUlBNQiByZXF1ZXN0cyB0byBpdHMgUlBNQiBzdWJzeXN0
ZW0gb25seSB3aGVuIGl0DQo+IHNlZXMgdGhpcyBjYXBhYmlsaXR5LiBXaXRob3V0IGl0IHRoZXkg
Z28gdG8gdGVlLXN1cHBsaWNhbnQsIHdoaWNoIGtub3dzDQo+IG9ubHkgZU1NQywgc28gT1AtVEVF
IGNhbm5vdCB1c2UgYSBndWVzdCdzIHZpcnRpby1ycG1iIGRldmljZS4NCj4NCj4gU2lnbmVkLW9m
Zi1ieTogQW5kcmlpIFNodG9tcGVsIDxhbmRyaWlfc2h0b21wZWxAZXBhbS5jb20+DQoNClJldmll
d2VkLWJ5OiBWb2xvZHlteXIgQmFiY2h1ayA8dm9sb2R5bXlyX2JhYmNodWtAZXBhbS5jb20+DQoN
Cj4gLS0tDQo+ICB4ZW4vYXJjaC9hcm0vaW5jbHVkZS9hc20vdGVlL29wdGVlX3NtYy5oIHwgMyAr
KysNCj4gIHhlbi9hcmNoL2FybS90ZWUvb3B0ZWUuYyAgICAgICAgICAgICAgICAgfCAzICsrLQ0K
PiAgMiBmaWxlcyBjaGFuZ2VkLCA1IGluc2VydGlvbnMoKyksIDEgZGVsZXRpb24oLSkNCj4NCj4g
ZGlmZiAtLWdpdCBhL3hlbi9hcmNoL2FybS9pbmNsdWRlL2FzbS90ZWUvb3B0ZWVfc21jLmggYi94
ZW4vYXJjaC9hcm0vaW5jbHVkZS9hc20vdGVlL29wdGVlX3NtYy5oDQo+IGluZGV4IDM5YzA0ZWI1
YWQuLjIxMDcyY2U0MTcgMTAwNjQ0DQo+IC0tLSBhL3hlbi9hcmNoL2FybS9pbmNsdWRlL2FzbS90
ZWUvb3B0ZWVfc21jLmgNCj4gKysrIGIveGVuL2FyY2gvYXJtL2luY2x1ZGUvYXNtL3RlZS9vcHRl
ZV9zbWMuaA0KPiBAQCAtMjQ3LDYgKzI0Nyw5IEBADQo+ICAvKiBTZWN1cmUgd29ybGQgc3VwcG9y
dHMgU2hhcmVkIE1lbW9yeSB3aXRoIGEgTlVMTCByZWZlcmVuY2UgKi8NCj4gICNkZWZpbmUgT1BU
RUVfU01DX1NFQ19DQVBfTUVNUkVGX05VTEwgICAgICAgICAgKDEgPDwgNCkNCj4NCj4gKy8qIFNl
Y3VyZSB3b3JsZCBzdXBwb3J0cyBwcm9iaW5nIGZvciBSUE1CIGRldmljZSBpZiBuZWVkZWQgKi8N
Cj4gKyNkZWZpbmUgT1BURUVfU01DX1NFQ19DQVBfUlBNQl9QUk9CRSAgICAgICAgICAgKDEgPDwg
NykNCj4gKw0KPiAgI2RlZmluZSBPUFRFRV9TTUNfRlVOQ0lEX0VYQ0hBTkdFX0NBUEFCSUxJVElF
UyA5DQo+ICAjZGVmaW5lIE9QVEVFX1NNQ19FWENIQU5HRV9DQVBBQklMSVRJRVMgXA0KPiAgICAg
ICAgIE9QVEVFX1NNQ19GQVNUX0NBTExfVkFMKE9QVEVFX1NNQ19GVU5DSURfRVhDSEFOR0VfQ0FQ
QUJJTElUSUVTKQ0KPiBkaWZmIC0tZ2l0IGEveGVuL2FyY2gvYXJtL3RlZS9vcHRlZS5jIGIveGVu
L2FyY2gvYXJtL3RlZS9vcHRlZS5jDQo+IGluZGV4IDVlOTRkYWVlMDYuLjZlMjkwNzRlOGIgMTAw
NjQ0DQo+IC0tLSBhL3hlbi9hcmNoL2FybS90ZWUvb3B0ZWUuYw0KPiArKysgYi94ZW4vYXJjaC9h
cm0vdGVlL29wdGVlLmMNCj4gQEAgLTk3LDcgKzk3LDggQEANCj4gICNkZWZpbmUgT1BURUVfS05P
V05fU0VDX0NBUFMgKE9QVEVFX1NNQ19TRUNfQ0FQX0hBVkVfUkVTRVJWRURfU0hNIHwgXA0KPiAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgT1BURUVfU01DX1NFQ19DQVBfVU5SRUdJU1RF
UkVEX1NITSB8IFwNCj4gICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIE9QVEVFX1NNQ19T
RUNfQ0FQX0RZTkFNSUNfU0hNIHwgXA0KPiAtICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
T1BURUVfU01DX1NFQ19DQVBfTUVNUkVGX05VTEwpDQo+ICsgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICBPUFRFRV9TTUNfU0VDX0NBUF9NRU1SRUZfTlVMTCB8IFwNCj4gKyAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgIE9QVEVFX1NNQ19TRUNfQ0FQX1JQTUJfUFJPQkUpDQo+DQo+ICBl
bnVtIG9wdGVlX2NhbGxfc3RhdGUgew0KPiAgICAgIE9QVEVFX0NBTExfTk9STUFMLA0KPg0KPiBi
YXNlLWNvbW1pdDogYjM3ZDgyYWY3NjkwYmMzZTE4YjdmOGQwNTMxNTg2NTMxN2E5YjMyMg0KDQot
LSANCldCUiwgVm9sb2R5bXly

