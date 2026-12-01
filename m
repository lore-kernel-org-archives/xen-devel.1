Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D935606A31A
	for <xen-devel@archiver.kernel.org>; Tue,  1 Dec 2026 20:24:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=Mj3ptCy/
Received: from list by lists.xenproject.org with outflank-mailman.1509094.1701857 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYUOe-0006l1-Bo; Tue, 01 Dec 2026 20:24:16 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1509094.1701857; Tue, 01 Dec 2026 20:24:16 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYUOe-0006kt-8L; Tue, 01 Dec 2026 20:24:16 +0000
Received: by outflank-mailman (input) for mailman id 1509094;
 Tue, 01 Dec 2026 20:24:15 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <dmytro_prokopchuk1@epam.com>) id 1xYUOd-0006kl-6c
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 20:24:15 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYUOc-006NWs-J3
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 21:24:14 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <dmytro_prokopchuk1@epam.com>)
 id 6b0f2cec-2eae-0a2a0a5409dd-0a2a4501b674-4
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 21:24:14 +0100
Received: from [52.101.66.139]
 (helo=DUZPR83CU001.outbound.protection.outlook.com)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <dmytro_prokopchuk1@epam.com>)
 id 6b0f2cee-5bcc-0a2a45010019-3465428bbf04-3
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 21:24:14 +0100
Received: from AM9PR03MB7526.eurprd03.prod.outlook.com (2603:10a6:20b:3de::17)
 by PA4PR03MB6893.eurprd03.prod.outlook.com with HTTP via P2P;
 Tue, 1 Dec 2026 20:24:10 +0000
Received: from AM9PR03MB7526.eurprd03.prod.outlook.com
 ([fe80::904d:5820:80e1:41ba]) by AM9PR03MB7526.eurprd03.prod.outlook.com
 ([fe80::904d:5820:80e1:41ba%3]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 20:24:10 +0000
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
 b=MeL6kTbVl2x1KoADnPJ6a9kPytBIHpFibWPeOu0HaDn0kSuVRxEFh2f7yCEaBvOSNR5cc5t4/tBVZDIRKRzkW84HtavmnwC/Lz6ybMPcPPcBi1B7rPJA3YxjFQzJYh29hri2xdHG6e/+FrUZcdTzq49lg29EqtvnpXo7cDz/M07nRpEEjhMHd5yzXghQQ8Y+yR0byK54lJSqNxTl5l90vLLPGjYtTgtnlo8RG+1U4pZL5mSr96/ItYkNnkQoBHGJaOf/yT/hic693eE8cAis9wCFMcsmilkX61DE9Y46NQdx6m8YheZSbjU8O5vO50rPq9SKuJLmTiu/J/2J1kws4g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rpFpdU5rpDa62zOcn7MCMok7wgv+v5M38jrU3xhHrjw=;
 b=MTSjxYWD+pMSmOXBrQnVA0exacerjoUKHG5f/PvylqPKnhu+3P2SEE0MGHKevoPrltOetc7camxvAHki4lPD44mKtdmtwesM279IDwwSQ01Fc0XhTy52SXOoAjK1un9fb37j1K+bDKG3bj2CPALMY+obKt4flhpojG27hgbH1lRXGgtr9Pg5m8mmU7AQEH43uUuzKx46qCuDoaqx5B15sLajrQq3LZptkvIY4ve9Z3CYyVAg4XAr/BJ5y+hoY5erRRj+DBKFIwkuD5WxwfqhfSOy2adoxlOYGRR82mqOusp/26tsLLq0XO14yrkSQpyJziFQt11B4OPNIqAMeFk6Lw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rpFpdU5rpDa62zOcn7MCMok7wgv+v5M38jrU3xhHrjw=;
 b=Mj3ptCy/9EwT41IzkWj+MosB6sRGVfSDm6qm1Pjb9dnUgiqacMPGSG6LL4Hg4De0IctvstElcQJYIlxXmA+71bf57l4vZQDm6p4Hwk8zDGXpm/kBOmzGW1Bi0VigihYFXfLexq1mHA2NFhlt/8J4NEZdDx4LcuJ2JDLNWato4v4WQ83fiHICxxzscd+sg+GzxEvo7mjjRrNHkpxjL0OPxekQxBMH24Y558Kbp3nyxK69/GL/RqdkTos9FcjGbIL1jJLflTskSkjfp/Wkiil8kHyrhMjmCNIr6ogUGyHm2lu/9/jCpQQQzgTSYH/JG7NNlyf6HeVNtmxn8Ooo+Rl0qw==
From: Dmytro Prokopchuk1 <dmytro_prokopchuk1@epam.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Dmytro Prokopchuk1 <dmytro_prokopchuk1@epam.com>, Nicola Vetrini
	<nicola.vetrini@bugseng.com>, Doug Goldstein <cardoe@cardoe.com>, Stefano
 Stabellini <sstabellini@kernel.org>, Andrew Cooper
	<andrew.cooper3@citrix.com>, Anthony PERARD <anthony.perard@vates.tech>,
	Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jbeulich@suse.com>, Julien
 Grall <julien@xen.org>, =?utf-8?B?Um9nZXIgUGF1IE1vbm7DqQ==?=
	<roger@xenproject.org>
Subject: [PATCH] misra: deviate MISRA C Rule 18.3 for linker symbols
Thread-Topic: [PATCH] misra: deviate MISRA C Rule 18.3 for linker symbols
Thread-Index: AQHdgdHsVlYzt60DaUmsACRLd4JJVA==
Date: Tue, 1 Dec 2026 20:24:10 +0000
Message-ID:
 <828b7d1a3e7f8095a3a9c22687bc430452cbfeb7.1796156489.git.dmytro_prokopchuk1@epam.com>
Accept-Language: en-US, uk-UA, ru-RU
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-traffictypediagnostic: AM9PR03MB7526:EE_|PA4PR03MB6893:EE_
x-ms-publictraffictype: Email
client-request-id: 484c2700-8b56-4b80-875b-e9319f2a7aa9
request-id: d7e7e901-e566-4c7e-7d7f-08df4fe90ecf
x-ms-office365-filtering-correlation-id: d7e7e901-e566-4c7e-7d7f-08df4fe90ecf
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|42112799006|366016|1800799024|376014|7416014|18002099003|3023799007|38070700021|260925021911599003|10067099003|260925022911599003|260925021311599003|56012099006|261028144727099003|11063799006|261009223027099003|261102123227099003|261022105027099003|261026140227099003|261026121527099003|261021121427099003;
x-microsoft-antispam-message-info:
 vp/Jl+QN2d5nXmdeQd+U+q7/0+XWxPnqOpfHCoYM+aQay0UKf4xMNJmFy6T+ADU7wEFO7+u03XDMEQ26LU1IerX4j3D/O7aEEVnQG/iuT8avnUCT2dS/r16RLYzwUixhKmpRylYtXOzuiPsDZpgM2GPce2yrZd867ePx3eSHJ55HyVWOUA4ljY619fANrOkkcDVsFbZy0FwJXVEdPjvNQdPJqnzTNR7FKPp0hNDrEV5YxyEgwXM3aq2j4qaygUeXC6KZY34y5hfZ5nAha2vo0o8t/k5eJaMyo68/gJd14FPlSiWhkA4+bZ7eYwsVAQkfMAXpEAAxoQXGt6OtXiO0mqGLzEt/204EL0XaTtrxf3o0M6QU6dgDinkm/gFJLHEUs3H1P9H+PybO43zxj5Vu6sIs7uN25odu7XVrZXSGiOZYqA3jdPsMp7u0FOtuaOtwJv86qOCEMBSzJqLgBjne8jZaauqu+XDQ/bQ6tkZ5SBxngjH03vQ7ML8MReExxF86FdASp3AT2P3JBrkvzw0Vbe+cnepBC8IzYHwMaeodcnc0AsBiPo+S5FXiA4kFkkIntjmXvv+tgdwLAqfWlAw1/FTaNZnPLNzIPY+2Y4WhHNlHqdxHp+bR9mtFLdhwStNpUEDRrB4usUYS3hAVAc8YsV3vMkG4gbo93kajAOcOp6mRD5lDgwaV/6NXqS0PKD9vfSdO2Vq+7U2o6MxZ4LgkcNRB6DM37NlELF827Kwk35g=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(42112799006)(366016)(1800799024)(376014)(7416014)(18002099003)(3023799007)(38070700021)(260925021911599003)(10067099003)(260925022911599003)(260925021311599003)(56012099006)(261028144727099003)(11063799006)(261009223027099003)(261102123227099003)(261022105027099003)(261026140227099003)(261026121527099003)(261021121427099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?Qm9la1ZyakduWkhVVWxubk1aM3BTbjVFcjJHZkJaRythSVV0R1ZheFE1dWtW?=
 =?utf-8?B?VXZlNDgwNWxtamJFcTJLNGZUU1V2M1I0TEFCL0pkMGlOUis5clVwSjRRK25n?=
 =?utf-8?B?WVc4T3gzaWhINVA2Y0lnRmNmbm9XdWdYbGoxRUhzWEdYNm90aittSFJ3MmR6?=
 =?utf-8?B?Vk1WMTI1VmtKZlc1YkRkVmg1SUQ3OW5rb3N5VHZoT3dRL3F6c29SOE10a2ln?=
 =?utf-8?B?a05kS0JpQ3dSVSthQUVwODR5WEh4bHFpSnNwd2U5K1YvMUIwOVl4TmJ6cmVi?=
 =?utf-8?B?WXVRRXhzRE02a05LY3RoblJwY3lDOFhLS0Z3SmtnblY1YStpUzcvd1ozaFFX?=
 =?utf-8?B?T3g2ZXd3RGxOUzYwM1Z0WjkwVWgvVStNSGtyMXFpWHNvbVgydGVXd29KeStr?=
 =?utf-8?B?clQwUGs2cTNpdUE5SVFKcGVHeHFYVmtqdWY4cURzL3k5U20rSkxWN1VMRjdX?=
 =?utf-8?B?Wmh6aFJlWkk2Q0t4RElYZkZ2STRGU1JmWitCVzVZSlBvaGtkOE1ZZjZQZjdu?=
 =?utf-8?B?T0VidWdCNmRJRjk3cVh3LzRKbk5RVXNlY3k2aHlwQmpSaTkwb2dZNnFITXht?=
 =?utf-8?B?Y0cvdUo4Nlpzb09DOW1NMnlsekpwRytKcHJCdnpib2hFQlBYekZGb0pNTEl0?=
 =?utf-8?B?M1NhRUFvOFE0MTJmNWpGLzY0cU9pWW5uc1ZYTFZieXNxRkg4M0ZKcGZBUFQr?=
 =?utf-8?B?Z2ZhMjZqNDVaejlzSlM0anZYZWg4NnFhMlN2S3luOTBYMmQ1dkpEQVdyTEZv?=
 =?utf-8?B?L25GcVFubENvbFZydWluaXcyQ2c3bWVEWXZ0NitEK09SNTdoSVdOblVVeTBi?=
 =?utf-8?B?b0dVQkoyaG5vcEtETkdIVmVxYWhvVG1HT1crZ1FiRHE3bjB0aldid1FrWVlI?=
 =?utf-8?B?ZFVqbUVERDY3bURHNHJ1UnRRRVFHSm1saHFNTERkUWNmbXUxbGh0UGlaSkov?=
 =?utf-8?B?R3NFalMrWkFlTFhwdDlhWU5EMCtmdEJKY0dtKzBCRmRYbHdRaTd3ZHdmdlVh?=
 =?utf-8?B?SHVtSHNlR0NLdC95NkZHeGx5bi8zM25FRENZSDZDSUpFT3BxV0xBK2FodXJL?=
 =?utf-8?B?TDVuZ1FqbDRvRStaRG0xTGJGc280NW5DZW5xd3o3WU5qbFNsMlVGVzBWRjg2?=
 =?utf-8?B?QnJ3OGdWMm5CbUlTTVJFYkJ4ZVFGVGpJZkxObWwrVkRuVG5ZcWZDTFRreFlC?=
 =?utf-8?B?bmZka0xrdEM4UlQ0NXdpMmtrUHVFTTFoNTdxTFFpa1lIWFgzdlMzWmg4MHp4?=
 =?utf-8?B?ZmxDZmd6Zk5FUXY0NTVDQU0wSG1qamhWOEpCOWRhSXZSYXNOZ0Z6aVhudVNX?=
 =?utf-8?B?eVFPT2o2RVBkODFESzl6SzRGMHVFUXFMRnRWU1RjeWR4TTdNQ3RXZVN3d252?=
 =?utf-8?B?SE9TSXEvemdqQ0RrWmRLTzhvM3hsaWR1c2ExZE0rMVlSMEw0aFpvYWlRRitu?=
 =?utf-8?B?MmtjbW5lOFRCZFpjS04zRjZTc3RvbVVxYWhaSll6Nm1JS0JuSUY2WDE5S1Jz?=
 =?utf-8?B?NUJ5UHpvZXVrL3J6NHVnM3d0dnFHTDBxUlFiaVdFdGZtcEtpUVZQeVBoeTFE?=
 =?utf-8?B?R2FHTjd2VnZsWWVkbWN5RTJkNHlwb3llMEFWS1AxTDZGbkp1NXZ4dHBaRjZ3?=
 =?utf-8?B?dXgwTUllNlFZL3JpNzVCOUpGUWVMekpESEc3VHcvNElTTUFWbjU5OHlqZ3BN?=
 =?utf-8?B?SHBNOGlXU1ZtaHpRWHNXZ0FWUFhwT3hHWTljajBTWkVZSWxaTDY4eit3eTVL?=
 =?utf-8?B?anE2UXp1T2FORlVEMUdVTEs5Snc2SmNIS3hBNTZUTGJYcDVIOW5Xd0xwYzRB?=
 =?utf-8?B?MmhmR2pPRzNQdWlHck42SElXTDkyM0REbnMvZUFuekc4UVpscmNpQ1YySytp?=
 =?utf-8?B?Y0FERUYyVmxJZVoxQ2M4WkEzWFZiejZ6Qmd5WjF5QUNnTTZZVFlyK00xRFBW?=
 =?utf-8?B?YjRKcmJlY3BvVnlINUhNVXcrVUw3dW4vNE1sa0t4Wi90UFJoTjJ1UXRSMlVC?=
 =?utf-8?B?elpBdkpnbHd0RHNzZGxpNzNWTWE0YXpaeFdXekxSSHludHJLdWhhMTQ1TDhN?=
 =?utf-8?B?OHA0WUIwd0QzQ2FDYlltZ3h5UWJGaGlDVDQwMlRTVENLcktRb2NIMHNQbUJF?=
 =?utf-8?B?QjZGUGNNcGdwa2llOHViSkpoY1hIQ2dISHNzUjY3T0lmTmY5WGJqUENvZXJv?=
 =?utf-8?B?ejNYdUpkVC8xSGc2a2ZROUU2bEw0WUw3QmtCdXkrckc3aG5xLzZZaHlmdGJr?=
 =?utf-8?B?QjNhZ3hvemFVakNsWHdpNkVkSCswQlhDSUxTRUxEVzMvZzRqeDFqS1Zwekcv?=
 =?utf-8?B?bXM5UURDL04wOVdoZzJLN3p2NTdMeUcyVW5lY09xWTgvMFJHbzBlTEpQUU93?=
 =?utf-8?Q?GzHvOBLT2d7h1x9M=3D?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AM9PR03MB7526.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d7e7e901-e566-4c7e-7d7f-08df4fe90ecf
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 20:24:10.3941
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 3xZpHtT8P0hK1dV8eCFo5Xd+BnxfpwUvSUgTV7S4TENvaO/P8N49nLe8OoIxUMpLVYN/sq3m8ViqsVEBDcJewhYo9HaR5RuXS1avLt++7ng=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA4PR03MB6893
X-purgate-ID: tlsNG-d62444/1796156654-4C36A5FD-B681C323/0/0
X-purgate-type: clean
X-purgate-size: 3720
X-Spam-Status: No, score=-20.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

TUlTUkEgQyBSdWxlIDE4LjMgc3RhdGVzOiAiVGhlIHJlbGF0aW9uYWwgb3BlcmF0b3JzID4sID49
LCA8IGFuZCA8PSBzaGFsbA0Kbm90IGJlIGFwcGxpZWQgdG8gb2JqZWN0cyBvZiBwb2ludGVyIHR5
cGUgZXhjZXB0IHdoZXJlIHRoZXkgcG9pbnQgaW50bw0KdGhlIHNhbWUgb2JqZWN0Ii4NCg0KQ29t
cGFyaXNvbnMgYWdhaW5zdCBzeW1ib2xzIGRlZmluZWQgYnkgdGhlIGxpbmtlciAoZS5nLiBfc3Rl
eHQvX2V0ZXh0DQppbiBpc19rZXJuZWxfdGV4dCgpKSBhcmUgdXNlZCB0byBjaGVjayB3aGV0aGVy
IGFuIGFkZHJlc3MgbGllcyB3aXRoaW4NCmEgZ2l2ZW4gc2VjdGlvbi4gU3VjaCBjb21wYXJpc29u
cyBhcmUgc2FmZSwgYXMgc2VjdGlvbiBib3VuZGFyaWVzIGFyZQ0KbGFpZCBvdXQgYnkgdGhlIGxp
bmtlci4NCg0KRGV2aWF0ZSB0aGUgcnVsZSBmb3IgcmVsYXRpb25hbCBvcGVyYXRvcnMgd2hlcmUg
YXQgbGVhc3Qgb25lIG9wZXJhbmQNCnJlZmVycyB0byBhIGxpbmtlciBzeW1ib2wsIGluIHRoZSBz
YW1lIHdheSBhcyBhbHJlYWR5IGRvbmUgZm9yDQpSdWxlIDE4LjIuDQoNClNpZ25lZC1vZmYtYnk6
IERteXRybyBQcm9rb3BjaHVrIDxkbXl0cm9fcHJva29wY2h1azFAZXBhbS5jb20+DQotLS0NClRl
c3QgQ0kgcGlwZWxpbmU6DQpodHRwczovL2dpdGxhYi5jb20veGVuLXByb2plY3QvcGVvcGxlL2Rp
bWFwcmtwNGsveGVuLy0vcGlwZWxpbmVzLzMxMzkzMDg3MTMNCi0tLQ0KIGF1dG9tYXRpb24vZWNs
YWlyX2FuYWx5c2lzL0VDTEFJUi9kZXZpYXRpb25zLmVjbCB8IDUgKysrKysNCiBkb2NzL21pc3Jh
L2RldmlhdGlvbnMucnN0ICAgICAgICAgICAgICAgICAgICAgICAgfCA1ICsrKysrDQogMiBmaWxl
cyBjaGFuZ2VkLCAxMCBpbnNlcnRpb25zKCspDQoNCmRpZmYgLS1naXQgYS9hdXRvbWF0aW9uL2Vj
bGFpcl9hbmFseXNpcy9FQ0xBSVIvZGV2aWF0aW9ucy5lY2wgYi9hdXRvbWF0aW9uL2VjbGFpcl9h
bmFseXNpcy9FQ0xBSVIvZGV2aWF0aW9ucy5lY2wNCmluZGV4IGNkY2RiNDYyMmMuLmQ0NWFmMmY4
OTUgMTAwNjQ0DQotLS0gYS9hdXRvbWF0aW9uL2VjbGFpcl9hbmFseXNpcy9FQ0xBSVIvZGV2aWF0
aW9ucy5lY2wNCisrKyBiL2F1dG9tYXRpb24vZWNsYWlyX2FuYWx5c2lzL0VDTEFJUi9kZXZpYXRp
b25zLmVjbA0KQEAgLTYyNiw2ICs2MjYsMTEgQEAgQzk5IFVuZGVmaW5lZCBCZWhhdmlvdXIgNDU6
IFBvaW50ZXJzIHRoYXQgZG8gbm90IHBvaW50IGludG8sIG9yIGp1c3QgYmV5b25kLCB0aGUNCiAt
Y29uZmlnPU1DM0EyLlIxOC4yLHJlcG9ydHMrPXtzYWZlLCAiYW55X2FyZWEoc3RtdChvcGVyYXRv
cihzdWIpJiZjaGlsZChsaHN8fHJocywgc2tpcChfX25vbl9zeW50YWN0aWNfcGFyZW5fc3RtdHMs
IHJlZihsaW5rZXJfc3ltYm9scykpKSkpIn0NCiAtZG9jX2VuZA0KIA0KKy1kb2NfYmVnaW49IlJl
bGF0aW9uYWwgY29tcGFyaXNvbnMgYmV0d2VlbiBwb2ludGVycyBpbnZvbHZpbmcgYXQgbGVhc3Qg
b25lIG9mIHRoZSBsaW5rZXIgc3ltYm9scyAoc2VlIHRoZSBsaW5rZXJfc3ltYm9scyBzZWxlY3Rv
ciBhYm92ZSkNCithcmUgc2FmZSwgYXMgc3VjaCBzeW1ib2xzIG1hcmsgc2VjdGlvbiBib3VuZGFy
aWVzIGxhaWQgb3V0IGJ5IHRoZSBsaW5rZXIuIg0KKy1jb25maWc9TUMzQTIuUjE4LjMscmVwb3J0
cys9e3NhZmUsICJhbnlfYXJlYShzdG10KG9wZXJhdG9yKGx0fHxndHx8bGV8fGdlKSYmY2hpbGQo
bGhzfHxyaHMsIHNraXAoX19ub25fc3ludGFjdGljX3BhcmVuX3N0bXRzLCByZWYobGlua2VyX3N5
bWJvbHMpKSkpKSJ9DQorLWRvY19lbmQNCisNCiAtZG9jX2JlZ2luPSJUaGUgZm9sbG93aW5nIG1h
Y3JvIHBlcmZvcm1zIGEgc3VidHJhY3Rpb24gYmV0d2VlbiBwb2ludGVycyB0byBvYnRhaW4gdGhl
IG1mbiwgYnV0IGRvZXMgbm90IGxlYWQgdG8gdW5kZWZpbmVkIGJlaGF2aW91ci4iDQogLWNvbmZp
Zz1NQzNBMi5SMTguMixyZXBvcnRzKz17c2FmZSwgImFueV9hcmVhKGFueV9sb2MoYW55X2V4cCht
YWNybyhecGFnZV90b19tZm4kKSkpKSJ9DQogLWRvY19lbmQNCmRpZmYgLS1naXQgYS9kb2NzL21p
c3JhL2RldmlhdGlvbnMucnN0IGIvZG9jcy9taXNyYS9kZXZpYXRpb25zLnJzdA0KaW5kZXggZWI1
ODE3Zjg4Yi4uNmFkZWM4Y2EyOSAxMDA2NDQNCi0tLSBhL2RvY3MvbWlzcmEvZGV2aWF0aW9ucy5y
c3QNCisrKyBiL2RvY3MvbWlzcmEvZGV2aWF0aW9ucy5yc3QNCkBAIC02NDQsNiArNjQ0LDExIEBA
IERldmlhdGlvbnMgcmVsYXRlZCB0byBNSVNSQSBDOjIwMTIgUnVsZXM6DQogICAgICAgIGFyZSBz
YWZlLg0KICAgICAgLSBUYWdnZWQgYXMgYHNhZmVgIGZvciBFQ0xBSVIuDQogDQorICAgKiAtIFIx
OC4zDQorICAgICAtIFJlbGF0aW9uYWwgY29tcGFyaXNvbnMgYmV0d2VlbiBwb2ludGVycyB3aGVy
ZSBhdCBsZWFzdCBvbmUgb2YgdGhlDQorICAgICAgIG9wZXJhbmRzIGlzIGEgcG9pbnRlciB0byBh
IHN5bWJvbCBkZWZpbmVkIGJ5IHRoZSBsaW5rZXIgYXJlIHNhZmUuDQorICAgICAtIFRhZ2dlZCBh
cyBgc2FmZWAgZm9yIEVDTEFJUi4NCisNCiAgICAqIC0gUjIwLjQNCiAgICAgIC0gVGhlIG92ZXJy
aWRlIG9mIHRoZSBrZXl3b3JkIFwiaW5saW5lXCIgaW4geGVuL2NvbXBpbGVyLmggaXMgcHJlc2Vu
dCBzbw0KICAgICAgICB0aGF0IHNlY3Rpb24gY29udGVudHMgY2hlY2tzIHBhc3Mgd2hlbiB0aGUg
Y29tcGlsZXIgY2hvb3NlcyBub3QgdG8NCi0tIA0KMi40My4wDQo=

