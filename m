Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BB00606A31A
	for <xen-devel@archiver.kernel.org>; Wed,  2 Dec 2026 08:30:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=E29CvyHh
Received: from list by lists.xenproject.org with outflank-mailman.1509606.1702225 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYfjK-0001I1-OS; Wed, 02 Dec 2026 08:30:22 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1509606.1702225; Wed, 02 Dec 2026 08:30:22 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYfjK-0001Hu-Lf; Wed, 02 Dec 2026 08:30:22 +0000
Received: by outflank-mailman (input) for mailman id 1509606;
 Wed, 02 Dec 2026 08:30:21 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Mykyta_Poturai@epam.com>)
 id 1xYfjJ-0001Hk-7T; Wed, 02 Dec 2026 08:30:21 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYfjI-00FAL1-Jd; Wed, 02 Dec 2026 09:30:20 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Mykyta_Poturai@epam.com>)
 id 6b0fd712-2eae-0a2a0a5409dd-0a2a4505a1b2-42
 for <multiple-recipients>; Wed, 02 Dec 2026 09:30:20 +0100
Received: from [52.101.84.96]
 (helo=DB3PR0202CU003.outbound.protection.outlook.com)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Mykyta_Poturai@epam.com>)
 id 6b0fd71a-4cb1-0a2a45050019-34655460a1af-4
 for <multiple-recipients>; Wed, 02 Dec 2026 09:30:19 +0100
Received: from AS2PR03MB9076.eurprd03.prod.outlook.com (2603:10a6:20b:5fb::5)
 by DB4PR03MB8633.eurprd03.prod.outlook.com (2603:10a6:10:387::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 08:30:14 +0000
Received: from AS2PR03MB9076.eurprd03.prod.outlook.com
 ([fe80::bfe6:8f84:2f09:349c]) by AS2PR03MB9076.eurprd03.prod.outlook.com
 ([fe80::bfe6:8f84:2f09:349c%3]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 08:30:14 +0000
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
 b=MaBe44/dXzgkpVmMkMh6TlItHps/NDr1dQqRxpZgTN/mTC8DdyFdXd9V2GQuguumAZ71cApYjkW9Q1kAiG+gcWnaji8HmzJSTovqhdC9hkKgxl5MJH6ZUraM/4OCXsGoFsw72iNFy6cJWoa+xuAKQmFpDSkNe3uyA5y2aD/4RgepAM/JW99aEk6frh+nTD1uagq8qg7zWfpzlr5PlCAOVt9J8aoWPlg15vC7PqMHk3aZ1nuq90jiPG2Rtlyg9SX3hcM0q9mmfmJ0x8npcUF20f7uus21QUjCAL/b2n2liUKKmhLJAvUV5t4BCpwITcvC9cXxovUa+TcRNl0KujasTg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=k9C/yz4+bI25pK1w0WkIDKiP/eU9vOgxsBESibfyCho=;
 b=nZ4DM9qwQK5E0syRmQXyW1tI10SSBsr9VxdT5OjhZGa8DE9M61PyZx3JQc8EW+FA624bolBYbfd4J9Gsm7jJz/Cz24sX2BUGPkywy/q+lq36lBspts4axDBy/FfUJ0+2HAfdspr7DqkERT+PmB0Jp1R/zih1YNhC2VlG5eKXQ4nsoSq+yE+qgReye+qMHToDBZRYnScETgE5oCRHnpXio7jWtXxF2c77th/YsT81/fQf1QB/ZPQysNTLksfxr8VybyddxUNsA4LUZzy9Rnnjz5to2uZbTZc3sUYPWdgbMylvBgT3Lx5rq7KgkxciWdOngyzzCOsZsWUitVv88B/dKg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=k9C/yz4+bI25pK1w0WkIDKiP/eU9vOgxsBESibfyCho=;
 b=E29CvyHh6ybHVdNcaulyIW3X9frPoJaSNOPRjwzELVoxJ4EzerXwLSmrQZOwzlrPO5r7bSeyOduP13D4cOSKtjhYmIDT/xRv+umLoTlanWp5OuMxEwQiqd8xKOfnXse28a1f9Pc4UZ5/9PTZb4/FtsxJXtQNcVBd7tuF7choOaEGB+iWzgPkK9PhChs7ks/6ludKGSGAaD6dTqlZ/7sZ71XgkGwS6qzKwocqZy5Tb1udpjcMqBIy20nhpSZQQlBfH9Ncx3rCKTzAC+vAlHzOQpLzIGhwBLsJE7OV3vi1O/GL3hYZDjEHI0Ps+PTHcM9CQSgK5jw01iPVVvNt13zmHQ==
From: Mykyta Poturai <Mykyta_Poturai@epam.com>
To: =?utf-8?B?R2FicmllbCBRdWludMOhbnMgU291dG8=?= <gabi.qs.mail@gmail.com>,
	Mykyta Poturai <Mykyta_Poturai@epam.com>, "xen-devel@lists.xenproject.org"
	<xen-devel@lists.xenproject.org>
CC: Stefano Stabellini <sstabellini@kernel.org>, Julien Grall
	<julien@xen.org>, Bertrand Marquis <bertrand.marquis@arm.com>, "Orzel,
 Michal" <michal.orzel@amd.com>, Volodymyr Babchuk
	<Volodymyr_Babchuk@epam.com>, Xen-devel
	<xen-devel-bounces@lists.xenproject.org>
Subject: Re: xen/arm: picking up the new vGIC GICv3 series
Thread-Topic: xen/arm: picking up the new vGIC GICv3 series
Thread-Index: AQHdge8J2j2mXDNEDEKDMkfg5Y6BIbdJatQA
Date: Wed, 2 Dec 2026 08:30:13 +0000
Message-ID: <DNA3U1XRL5SJ.1PWMVCPC56DUO@epam.com>
References:
 <CAJ9nuZQAohsJ==XNHQFMFUOHxg7Hv-m35M2e-idEiU0asvcMtQ@mail.gmail.com>
In-Reply-To:
 <CAJ9nuZQAohsJ==XNHQFMFUOHxg7Hv-m35M2e-idEiU0asvcMtQ@mail.gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: AS2PR03MB9076:EE_|DB4PR03MB8633:EE_
x-ms-office365-filtering-correlation-id: efe9c197-1951-4e3c-9d4d-08df504e7cbf
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|1800799024|376014|366016|22082099003|18002099003|11063799006|56012099006|10067099003|261009223027099003|261026121527099003|38070700021;
x-microsoft-antispam-message-info:
 ALLv3MKvgxnEmN3gj22izz0EACLgM5jqXScM5beFtav8NP6s396H44Gs1LwsoMMIclBYfx1A5QBCzTyuZxK1v84owUJPM4gRZzQI+G7Ead6rS5jVeI7Cy/THIZTUu8xtdLXSv6qctJgb0g83NCUf57cj5x5srL8qyHmIXOhEfB9GyCYFVxAtjz94C2GdY5jIkIpNva4mdp+FrUJ6NF8aSXipmM2ZChHrLEMZZYc5SNFeGuAaIpYRNb3KPdxxW+WhSPukETzEoUCn6pyLYm8QGTEyq5jNP7IW+KUdKdqPL6FA1GJb3trih+AJqk/X5sDQVXJJBs0P1wHd3aBGIsuWYO8l5x2Nk3lYtFOH92q9kpPEcATwPEdeFegdKHRQ30lZANUCRDCKk6Hex8c6MUNIlR1bNhaAezpK4KiGtREJrXRSnNQhqwTRHHB6BMDBTCHKGZxp/gt8+yPy+7Leq2R34yi65YTNrUvit/0tUrSYm9SplvnLFyl9fVMR/c2M97Lq9Eked1u/9y1g5GYCPEQteZx2MSqEfhmogtH/Rze/hg2jMwddPwPXlQjzwsfrf2quPdo/94QLBcp189ApAqXRATCvAy1kQTAld6Odf5Ry6I4FWBMyvZA1maxtcxmq2YJEfVm3x3emThgZhjS8v+zeUg8T6IrHyjjroOFstYcrQyA=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AS2PR03MB9076.eurprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(376014)(366016)(22082099003)(18002099003)(11063799006)(56012099006)(10067099003)(261009223027099003)(261026121527099003)(38070700021);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?SnZGcUJXMHlUQjREM2FoeWJpaXZUY3dhMXBzZkdlVmtOUEFycHdlQTQyZDR4?=
 =?utf-8?B?Q0w1Y1pXdk5pN1NhUjNzNzVPM3p6Vy9rZXBiUTFTRHNUbW5GUjZ4YUo3WlJ2?=
 =?utf-8?B?Nmk4SUszdnM4c1FIV0l5OURhSldTWjZiTjhPaG9YK2hVTHBWZEJVc2toYWtH?=
 =?utf-8?B?V2o2emdVdTh5R21KK2Yya2NIVWY0VTlRNWxweW80OTkvemRPSnVaK3RaWUtY?=
 =?utf-8?B?UmRJZXpoakxtb3BoMzJUQkhQZVk4d1BZb3JJdmZES3ExMGpUcmJzT2xmL1FB?=
 =?utf-8?B?NzMwR0tyb2hoZmtFUzJHcUtpY0J3NUh4WnE3QlZNNmRxZnFabGc1VHhlREo3?=
 =?utf-8?B?RUkyeC9nRFJBdEFLcmVRbVpyNHpMTVhUN0d6bzJOa3AxMUEwbjRFd1Zqb2V0?=
 =?utf-8?B?V0FMbzROUFpPQkRIcnA3ZndmeS85Q0NLNE9pRGFSMVBudTI2S1dxNjAzVDl3?=
 =?utf-8?B?UXA5TnpuY25rWmRYUjcrMDZXdWNIb29MQlczcUtHeFVnVTFUSlZHdGJxS1Nq?=
 =?utf-8?B?SzgyU3hDODh6aXRyeUNyWXJVS0YyVERhYjVoRzA0cWpJMXNqMGZ6Nnc3SGRW?=
 =?utf-8?B?Qm5HT3piRHVNajVJTG45UHp0MFNRNTFwLzZRcHNmam96UVBVenhqRVRGaUpD?=
 =?utf-8?B?SU1wbkNHVGJpTUFPWkNOVVlWeGJmQm9mam96ZmZ5Q1pOUzVtajd3ek40TzF1?=
 =?utf-8?B?YmYvVWQ3aEd6ejR0YkxxNTRoZVdmeGdpV0VWMlVGL3hYVEgvZkViaU80L1Y5?=
 =?utf-8?B?dDRWemlPUUFoaDU5ZmVJbjJFNmh5NWJQWDlKRW1RejJvaTZodERzUjgvV3Jp?=
 =?utf-8?B?UDA5dFVhWjVac0RNUGtaQ3Q4ejducXBsRVB2VjAxZFNrWTQzZzMzUmV4ektZ?=
 =?utf-8?B?N3RVU3FJVWp0WlpObDNWZG5rRHE2d0xraC8vYWc3Y2t0YVVkeDdLR0hpcXZR?=
 =?utf-8?B?cElXOXpkcnIyS2lubUNZWFk5Z3BpMElDZlgydXlSalJCSlJUSjB0ZHpjU1px?=
 =?utf-8?B?QUdvdU1iWTVuMG1ZSVZaSk5yWlhNNVpJTGk5RFh3YjIwN1U0K3RHU2FZdWIy?=
 =?utf-8?B?UlZPM1lVdXpLemRWZmFqc1ZWRXhzSDVyY1NlU0UxckUra2NtcEcwNVBQcE12?=
 =?utf-8?B?UWV5enowYjNJQlFBVjlnQUxVRXVPWVdKdVNKZm1ieHFSRW50MlBHaVphQk1q?=
 =?utf-8?B?MWVpR1d2TUhJWExDaEdZMWh4Q0JWMEZRWWdIV0VMMUlkdUErVXFvSklSUGJG?=
 =?utf-8?B?YUJSZkhkQzV4VjhhSDR2M01GVTR4c0V0b281TVdWcVVKOFdPeE9Bbnp0OXhS?=
 =?utf-8?B?ZEFZK0ZRL1pzdTRMSzNHOGFYUHVWVEhXL1FQQXZmUkJEdU55TjZRZ3Nac2NN?=
 =?utf-8?B?K00yMXBDdmpCU0kvcVdCaTl2TFpGeUdTWWlmUEtlVEtBQncwUmh1Uk1vbVgy?=
 =?utf-8?B?Sys1Qnh1cGo5c2ZrMExQQ2Y0SHl6MUJ6R2xqSjJLK3dpRldtRDVrbXNuTGVh?=
 =?utf-8?B?NzU1L2ZvTGcyOTkyV2VMTDA4M3FNWHJMQ1RINytBYm5VMWl1MktDK1FoRXpO?=
 =?utf-8?B?d0pWYmNMUllyMFFMS3hDdjQybzZWbWZkVXVrL0NrTnd4bnVTYU5FZk5hU0c3?=
 =?utf-8?B?ZXlFQTJDZGF3SEU2Uy9wc3F3UWxCYzFISG5zNFpaT1NFSW5rbTVuOG9Ia21M?=
 =?utf-8?B?c24yMitqWmZ6V0NiTEc4cVRVRkFPOG9Pby9nUXFHdjB6c3BTeEVWdlpjd1JC?=
 =?utf-8?B?dXlVQzAyemhNTFdUa2lvVWhPdkFzSjRZQTJSUW84VWg1ZEZQaDRoTU9VelJm?=
 =?utf-8?B?TExGQWxqTTY4bW5vU3hUdVl2QVBJWkNFdk56OW9GRE5XalVTZS9UYnloRzRz?=
 =?utf-8?B?b1AveUtBTDdlVXJkUkZJL0pIMlYwZEE2eStmWEFaeDBBNUlGd29MOWlpUXU4?=
 =?utf-8?B?ZGlmTnBDSlJLZlpOSnVKNFphUUVpb2xVaGhGQTVockdzTVBYcTB5MEh0T0hE?=
 =?utf-8?B?MlRSdmNhSmtreWxGMVl0cHlybUJLa3kwRXBIZkd3NnpYMnp1clZPd1BrV0xL?=
 =?utf-8?B?ZmpNcTRpTmcrYmhhSzVCRlBtMko4elVUeHpMTEs0T1loaVA2MkxPR2hZaVU5?=
 =?utf-8?B?QnJQOUx6ck14L1hpaGNNbzdycEpicVcxdGZZczJlK0FqbjFIQTJjVGVxMnNO?=
 =?utf-8?B?N0w5MkJtVUVBM3EvcTBnZFdseWxORGVnVFJoSFAyZ0phZldwcmpsU2JVRmJy?=
 =?utf-8?B?Zml1THc4bnN6YmxlOVpTaFZHTFJuQWd3WGJCSEo2ZDNUU0lxbHo5QWlPVkx2?=
 =?utf-8?B?WWJsai9lK09NamltMjFlSkNkNFRrU2I2MkpjOTJCMzdHVHhISTlZU082VE44?=
 =?utf-8?Q?XWFwaS9YfG4GEe5o=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <5206B3AD4FAE1745A445B0A9A398458F@eurprd03.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AS2PR03MB9076.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: efe9c197-1951-4e3c-9d4d-08df504e7cbf
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Dec 2026 08:30:13.9471
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: F7chk1lQuni6HezaaBxbP5mvPX0D+Z/fFwRQaUcLr9bIKDSN8iLpLPXfNNJMY/7NVB9kh4tySDjYqASch2vfjQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB4PR03MB8633
X-purgate-ID: tlsNG-c201ff/1796200219-F4AA72A1-E7A49F9E/0/0
X-purgate-type: clean
X-purgate-size: 1118
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gV2VkIERlYyAyLCAyMDI2IGF0IDE6NTIgQU0gRUVULCBHYWJyaWVsIFF1aW50w6FucyBTb3V0
byB3cm90ZToNCj4gSGkgYWxsLA0KPg0KPiBUaGUgbmV3IHZHSUMgb25seSBzdXBwb3J0cyBHSUN2
MiBmb3Igbm93LiBNeWt5dGEgc2VudCBhIHNlcmllcyBpbiAyMDIzDQo+IGFkZGluZyBHSUN2MyBz
dXBwb3J0IHRvIGl0IFsxXS4gSSByZWJhc2VkIGl0IG9uIHRoZSBjdXJyZW50IHN0YWdpbmcsDQo+
IGFuZCB3aXRoIE5FV19WR0lDIGFuZCBHSUN2MyBpdCBidWlsZHMgYW5kIGJvb3RzIGRvbTAgb24g
UUVNVS4NCj4NCj4gTXlreXRhLCBhcmUgeW91IHN0aWxsIHdvcmtpbmcgb24gaXQ/IElmIG5vdCwg
d291bGQgeW91IG1pbmQgaWYgSSBwaWNrDQo+IGl0IHVwPw0KDQpIaSBHYWJyaWVsLA0KDQpJJ20g
bm90IHBsYW5uaW5nIHRvIGdldCBiYWNrIHRvIGl0IGFueSB0aW1lIHNvb24sIHNvIGZlZWwgZnJl
ZSB0byBwaWNrIGl0DQp1cC4NCg0KVGhhbmtzLA0KTXlreXRhDQoNCj4gSWYgaXQgbWFrZXMgc2Vu
c2UgdG8gY29udGludWUgaXQgbm93LCBJJ2Qgc3BsaXQgaXQgaW50byBzbWFsbGVyIHNlcmllcw0K
PiBhbmQgYWRkcmVzcyB0aGUgdjEgY29tbWVudHMuIExvbmdlciB0ZXJtLCBJJ2QgbGlrZSB0byBr
ZWVwIHdvcmtpbmcgb24NCj4gdGhlIG5ldyB2R0lDIHVudGlsIGl0IGNhbiByZXBsYWNlIHRoZSBj
dXJyZW50IG9uZS4NCj4NCj4gWzFdIGh0dHBzOi8vbGlzdHMueGVucHJvamVjdC5vcmcvYXJjaGl2
ZXMvaHRtbC94ZW4tZGV2ZWwvMjAyMy0xMS9tc2cwMDY3MC5odG1sDQo+DQo+IEJlc3QgUmVnYXJk
cywNCj4gR2FicmllbA0KDQo=

