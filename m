Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC31F606A31D
	for <xen-devel@archiver.kernel.org>; Tue,  8 Dec 2026 08:21:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=N4Xs7NeP
Received: from list by lists.xenproject.org with outflank-mailman.1518035.1706865 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaqRU-0005Qf-FE; Tue, 08 Dec 2026 08:20:56 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1518035.1706865; Tue, 08 Dec 2026 08:20:56 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaqRU-0005QY-Bl; Tue, 08 Dec 2026 08:20:56 +0000
Received: by outflank-mailman (input) for mailman id 1518035;
 Tue, 08 Dec 2026 08:20:55 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Mykyta_Poturai@epam.com>) id 1xaqRT-0005QQ-7n
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 08:20:55 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xaqRS-00CjH1-8X
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 09:20:54 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Mykyta_Poturai@epam.com>)
 id 6b17bde5-e002-0a2a0a5209dd-0a2a450aebba-4
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 09:20:54 +0100
Received: from [40.107.159.121]
 (helo=OSPPR02CU001.outbound.protection.outlook.com)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Mykyta_Poturai@epam.com>)
 id 6b17bde5-f2d2-0a2a450a0019-286b9f79624e-3
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 09:20:53 +0100
Received: from AS2PR03MB9076.eurprd03.prod.outlook.com (2603:10a6:20b:5fb::5)
 by PAVPR03MB9089.eurprd03.prod.outlook.com with HTTP via P2P;
 Tue, 8 Dec 2026 08:20:50 +0000
Received: from AS2PR03MB9076.eurprd03.prod.outlook.com
 ([fe80::bfe6:8f84:2f09:349c]) by AS2PR03MB9076.eurprd03.prod.outlook.com
 ([fe80::bfe6:8f84:2f09:349c%3]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 08:20:50 +0000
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
 b=KZnUMTGxHJhrg/csibnsAW1j+rid32rd+YD41Fp6+ciLepXh8ZhKNplqxSeKHQBuzKlFddtMtJfGUAO1JNWeEEMzUCzXGygtAsfgFJ4LuReHizbGcOzdNwBfO6a4vcuiizovbe2i18YBw3yL2EqwFS4+dIhOTJDbl1GjZEwMRCbjY2w/aBGLopswJy7xbeS2bEW3ANO34sd0XjggMIwClKWjKZ6N0A2e9ms5sMJowxRCeO5guHcT8FCdVB5o7JQRGDmAjZqZuCyWE2jeL0htOJkwmxSuEruMVcUJ7f9iDuMxIOjkP+jMhz3FRineCes7GNZKgcI2r75+0N/IwHAmtw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SzKpEZt/KwenLcfnh8VC+DpnJjv7pQW0Yb6l3eG8n2U=;
 b=LQsk3VhaWXQsQNb9/tTqnfs9Nu34VGKE4WXzgtV7R4E//nQ7E3LUKpA1BYHalo2oF2/wgGebcHJfNEX+xqNOGpOyvNLEE+FBlQEC5vZDv9yPOohYJBlnOH3YlBFCy2bgha9DoCmSW6avjcbcblQ8RKc43zMA0UCu1JFJ3aOn0dXz1m4YtBgZs06Ys1vY3Zwxc4zBLIBksKTcEMzPDWnOLgfsm3PBTIye9mlZZV+0VTSu27KIzk91DDqHZbvgQdVQh933R0TNGAiUOljx26+CKP6B86TjXdULV5j4c/R9JajNBkCezsJHigt6Z8cZ93+u8H6ety4adJMhpRNXtrXKiA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SzKpEZt/KwenLcfnh8VC+DpnJjv7pQW0Yb6l3eG8n2U=;
 b=N4Xs7NePGJulcvjYlMCsWVUB1lNT+d2kbfYhbD4vLUlTwfOUkwVwhnBIwlJk0izJcth9JNt5q1I5/2W14I8NOh7TgIe+KSt2quLxTpb1Y9MAQSrvPaBMoOtGSTVdforxdfXJ8HT4wgeaD3IhKJykhytU3THzguMWTVm7++kAgPL23LxWPKfuvVR62mBlcJZkZsRO2wxTDbaGCeN+y1N7yZwKelsgbxpDrA9J3G2KzM0jExxGByiOVD6FeMgS+WrmZpSkZlhc0sM2DZdUyBpsHmdVLmOmtdYVDs7uEt1JkUwO8JIIwNTePA1NWJlbO0EY609YNmgVH4zW9p/qw3aaNg==
From: Mykyta Poturai <Mykyta_Poturai@epam.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Mykyta Poturai <Mykyta_Poturai@epam.com>, Jan Beulich <jbeulich@suse.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	=?utf-8?B?Um9nZXIgUGF1IE1vbm7DqQ==?= <roger@xenproject.org>, Teddy Astie
	<teddy.astie@vates.tech>, Anthony PERARD <anthony.perard@vates.tech>,
	"michal.orzel | Guest" <michal.orzel@amd.com>, Julien Grall <julien@xen.org>,
	Stefano Stabellini <sstabellini@kernel.org>, Jason Andryuk
	<jason.andryuk@amd.com>, "stewart.hildebrand | Guest"
	<stewart.hildebrand@amd.com>, Rahul Singh <rahul.singh@arm.com>
Subject: [PATCH v2 0/3] vpci/msix: separate out common MSI-X code
Thread-Topic: [PATCH v2 0/3] vpci/msix: separate out common MSI-X code
Thread-Index: AQHdhu0IoWfvykMJ2EaTwXQBWJwJqg==
Date: Tue, 8 Dec 2026 08:20:50 +0000
Message-ID: <20261208-b4-vpci-msix-common-v2-0-1521b1c28756@epam.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-traffictypediagnostic: AS2PR03MB9076:EE_|PAVPR03MB9089:EE_
x-ms-publictraffictype: Email
client-request-id: 17471e86-96b2-405a-a8da-95dbb75d07b8
request-id: 6b60a4e1-3909-439a-d55f-08df55042b70
x-ms-office365-filtering-correlation-id: 6b60a4e1-3909-439a-d55f-08df55042b70
x-ld-processed: b41b72d0-4e9f-4c26-8a69-f949f367c91d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|376014|366016|7416014|1800799024|11063799006|261009223027099003|38070700021|18002099003|10067099003|260925021311599003|260925021911599003|260925022911599003|56012099006|261102123227099003|261026121527099003|261026140227099003|261028144727099003|261021123027099003|261021121427099003|261022105027099003;
x-microsoft-antispam-message-info:
 wdGF0yulxrtsy4tcxiHIrM8c+Wv2pFZzK9OHqAJj58eMQlUS4FaIGN91c1KnNJ31PejbMBk8W41vk7bHh4jeyYpTjVSe61pJiPo6t6NSFmR1CHNxCChD23k7fEtTBqtOUnd/Zdvh9YYLjRJqJMcM9sdUdWjOYkpTbjKmXbdsP+GzvLPKYfhXOVL4McGo9QeC/j4tABmye6aLAGAM8WhDSSQvUk88J0dkbFyfTGX4hy0dHbsnOJw2io8hKWKYgatL9jnM+fI/Bn1kmP00kr8m39YyVVlQOGWW9W6dwZXeWh35SlWLONO7fNCZ8zAp4OEH8g9+ezphpTSBKT8azOHF75YF0oLQSImt0PLW/40d5jjvosfgsKpg9z+G04qUgtY1i8vcNumLoDs/1G2wOCwv3Se2H7YEHdgvAgH++CwJycFKf8jNTvBloowc3d7j4S4nmmu4CKytyZgoooTIonvDEhujOVEec2hXOWwNg8o3SzOp6y6Rhst9r0sWJuq1OJg89zvgKTNYexwV+7KO/9OKYDT3u5fvgLDEQIPqgYJVTtM2K0vjwbVIlqCVFDNQAASWesX0rqM5AS7+J/gvF7aNbxBA1QKkNUC06nyrygQCg90aSAZ27M5JASLIzvyszjRKE15g9IgescAH3stmbvs/0DJeL9hqVpoL8uZxwBeUMFc=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(366016)(7416014)(1800799024)(11063799006)(261009223027099003)(38070700021)(18002099003)(10067099003)(260925021311599003)(260925021911599003)(260925022911599003)(56012099006)(261102123227099003)(261026121527099003)(261026140227099003)(261028144727099003)(261021123027099003)(261021121427099003)(261022105027099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?UXp1NGpMQ2pzTUpZSExhbXBISUNjL0hUcmNUVkl2Rnc4LzR5d3RMTktoTWxD?=
 =?utf-8?B?TWhoTzczeEx3dEVnNFhBeEhxQWZxa2hMUnM4VGFsdkp4YkdrUmppSEkwK2ln?=
 =?utf-8?B?UUhhdGFVOWRIMGI2S0plT0xCOUcrL2o3SW92Y21ZMkttTExENnBlL2pGTmg0?=
 =?utf-8?B?N0YzQWxMWFhId3F6R2MrQU9xNUNEOG5zUVRmaGNieTNqK0xBYUVqeVZZTmM3?=
 =?utf-8?B?Z3pJaVI2dFZpdU1ZbGVDMUF3UzFFWEg2QjFzUElqZUFzd2ZOaWdFdXgzbUM3?=
 =?utf-8?B?OE04NlM2dXpaT3NlU3J5dC9uNUhxdHVBWDBmanQwMEx2WlBRbjgrNWhMR3hH?=
 =?utf-8?B?bS9yMFVFZjlBZFRDZk1zNFlRcnRndGRFTXlmWitrQmkrc3ErTDVXVEtKaFdt?=
 =?utf-8?B?dDlFc2RvZkhNTUlXK2ZaR3ZyMTAxTkphaktzZnN0QWFIaTB5aVFBQTc2LzJs?=
 =?utf-8?B?VGphTk1BbzBxSVZjNjJnYmVJa1ZFL0d3YS9qV1FhWGFva1ZmZlFjOTZkWmJr?=
 =?utf-8?B?THNpaDN2TmJVS1dFVDNWeUkvUWtDVmQ1blRSRmdNeUlXTFUrYWpZZmZhemsx?=
 =?utf-8?B?VmU5dkUxNHJjVWNWbG5WVmROSG5keEF3dEFNMHcyZ3AxYzQ2VU1YOEJGcllE?=
 =?utf-8?B?WjRPbllDVEZjMkRhdkxUa0FVdEg0K2dJZzRkYmtrTEZabENYYmVQM3hDcnBT?=
 =?utf-8?B?YktlV09Qc0JIWEFUYnhJdDd0VStPL1VWVXMrSVN3QlFhYUp4QjdYWWxaYWNz?=
 =?utf-8?B?S1pGQmVZS25FeVlGU0RQREtHV0VjNU11cWZNRit2RTc0TU1qMldhZVVUYjUx?=
 =?utf-8?B?OGMraFdTTE04NFBldXQ5RVZkcWtTeVE3enJUODJkczBIclR1SFA0eithblBs?=
 =?utf-8?B?SFJQZXlwU1NoRk42NFBrd0J6OE9scUVaUDZKSVpyY01wVHpkVWcwMDVhYWU4?=
 =?utf-8?B?SCtqQmJwNS8rNkx3TFBNZzErWnoxKzFqbGh2ZUlBZGxkTEZoN0V5MFpIM2Rn?=
 =?utf-8?B?ck1xaEFsdE5KREFTVWM3MW12Q2MxMHRQY2YzSEY2Z1hyeGZVQXhSbDdJL1d4?=
 =?utf-8?B?TS9rT1U5VHNlNThPYUlRcURoQS9jT2swZU55cUQxVDJUVjJqNERiS05ocElL?=
 =?utf-8?B?RGRmL1dscFM3bDVYNzVhYnRNZlBWQytiVWdkSW5XUTUvaXBBQ2poVHZvcktm?=
 =?utf-8?B?azV4akdPY29CUXVFS1JKTUJaWkFrQ0w4YkpWVzVDU3EzVGcrQnBYY3pFb0hH?=
 =?utf-8?B?c0czU3Bid1hlcjIwdU1zUVAwdkNEUkxTeXBRWHYxc1d1VG1iS3UrWnNBYlpt?=
 =?utf-8?B?M2xISVZwNTRreUdlWVEwZGlxWjZYQllBRkxnbHhyVDR4R2xjejNkOHhSeUJn?=
 =?utf-8?B?SjNXN2JLNUJCZmh1TDhPeEtVN08rRE5VTWtMYStKWFhTWUdUY1dWcVhDMU9Q?=
 =?utf-8?B?Y0FHdk5hbzlkcGhYRkJLMU5YeWxwOGpSaHhQN3QvQVl2MmExZm5qYUNtdUpJ?=
 =?utf-8?B?N2pWWEFoSVhsbHdlS1g0NUFqWThQeTRNSUhqQVFodTJORXFONlpZZFZ5cmlV?=
 =?utf-8?B?TUwzWnZnTndiV1JGVjZueW5wUVUvSmhjZlFuTUoyRVM4T1NLdjlYcExoYTJl?=
 =?utf-8?B?ZDlLUEExWUlVVkVHOTZza3BzTFpDSGtZY0dlOTdSa2FNaFhwdFV1OWp1MDZS?=
 =?utf-8?B?MDNDS0FTWkhibjJjd21iN2x5ZTcySlNmUVoxSzhmdWw3Tzd2ZmdkZGRwZDhs?=
 =?utf-8?B?dGFOMGtrYXlQRE9oeWUrdEF1MVhZN1BZRkEvR0JValFkbnZHNWkyMGJNMG1p?=
 =?utf-8?B?WWhMRG5RbTlZRE1zQ1JSUm5DTktnQXdXUTUwVGdvaGoxMDNlWm53Qll5enAv?=
 =?utf-8?B?MnlZelRNQjlXaHk5MGhsZUtYSENpRk9pREFFYkwwZ1ZEYlBDVDZGMWhpcElu?=
 =?utf-8?B?aDhlYTROQ0NNdEZ0RXBaN084LzFxLzNQbUxtYStDOWtIdit1T3BMRnhvOENE?=
 =?utf-8?B?VWNmejBqTUc0U2N3V21obXpQSTRJelZTcnVBNFVNT0J1dm1NUkJtM3gvbUh5?=
 =?utf-8?B?ZVBySUJLcWxGYXJqOHJ0d0pZOW5sSXd3Y0JmZkR0Zm5vV2FvRzhrb2xTSmVM?=
 =?utf-8?B?MTZHTGFoUS9CN3VpZUxFTFk1UkFER3dvdHdFK1NvQ3MycmE3cll4VW1xY3J4?=
 =?utf-8?B?czhYM0RLcHVaMkY4VVVPdG81ejJvMHVNUGhnU2p0WkdkeFJWNndHS1FWYzhQ?=
 =?utf-8?B?NktDMnI0SFFVM01UTkx5STNBYVQ0MDVUVW9HRnJRNFJHc09Zb01CN1pSVWR5?=
 =?utf-8?B?MjFXR3RSNTRSbmdQNG9oR0twUlVTcmFHdHZ1eElMMk5BOGVhakk1Zz09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <F1B571F66385854180A921D25C24F504@eurprd03.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AS2PR03MB9076.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6b60a4e1-3909-439a-d55f-08df55042b70
X-MS-Exchange-CrossTenant-originalarrivaltime: 08 Dec 2026 08:20:50.6352
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 07Q7v7Pwxbd5vqWWZLXXVxzdo3HV+ae8Fh0MOT4veum+8jf97/LVueFgfaXXtmiBZwRaWSkCA3yD7LVUTv3euA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAVPR03MB9089
X-purgate-ID: tlsNG-4011c0/1796718053-522C0CFC-1606BFED/0/0
X-purgate-type: clean
X-purgate-size: 2374
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhpcyBpcyBwcmVwYXJhdG9yeSB3b3JrIHRvIG1ha2UgdlBDSSBNU0ktWCBmdW5jdGlvbmFsIG9u
IEFybS4gU3BsaXQgdGhlDQp2UENJIE1TSS1YIGNvZGUgc28gdGhhdCBpbnRlcmNlcHRpbmcgdGhl
IE1TSS1YIHRhYmxlIGFuZCBQQkEgc3RheXMgeDg2DQpvbmx5LCB3aGlsZSB0aGUgTVNJLVggY2Fw
YWJpbGl0eSBoYW5kbGluZyBiZWNvbWVzIGNvbW1vbi4gTm8gZnVuY3Rpb25hbA0KY2hhbmdlIGlu
dGVuZGVkLg0KDQpUaGlzIGlzIGEgY29udGludWF0aW9uIG9mIHdvcmsgZG9uZSBieSBSYWh1bCBm
cm9tIEZlYnJ1YXJ5IDIwMjJbMV0uDQoNCkluc3RlYWQgb2YgbW92aW5nIHRoZSBjb21tb24gY29k
ZSB0byBhIHNlcGFyYXRlIGZpbGUsIGd1YXJkIHRoZSB0YWJsZQ0KYW5kIFBCQSBoYW5kbGluZyBp
biBtc2l4LmMgd2l0aCBhIG5ldyBIQVNfVlBDSV9NU0lYX1RSQVAgb3B0aW9uLA0Kc2VsZWN0ZWQg
YnkgeDg2LiBTdWJzZXF1ZW50IEFybSBwYXRjaGVzIGZvciByZWZlcmVuY2UgY2FuIGJlIGZvdW5k
DQpoZXJlWzJdLg0KDQpbMV0gaHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcveGVuLWRldmVsL2NvdmVy
LjE2NDQ5Mzc0MDUuZ2l0LnJhaHVsLnNpbmdoQGFybS5jb20vVC8jdA0KWzJdIGh0dHBzOi8vZ2l0
aHViLmNvbS9zdGV3ZGsveGVuL3RyZWUvcGNpZS1wYXNzdGhyb3VnaC1hcm0tdnBjaS12MjYNCg0K
djEtPnYyOg0KKiB1c2UgYSBLY29uZmlnIG9wdGlvbiBpbnN0ZWFkIG9mIG1vdmluZyBjb2RlIHRv
IHNlcGFyYXRlIGZpbGVzLg0KKiBzdHlsZSBmaXhlcw0KDQotLS0NClJhaHVsIFNpbmdoICgxKToN
CiAgICAgIHZwY2kvbXNpeDogbW92ZSBoZWxwZXJzIHRvIGNvbW1vbg0KDQpTdGV3YXJ0IEhpbGRl
YnJhbmQgKDIpOg0KICAgICAgdnBjaS9tc2l4OiBtb3ZlIG1zaXggcmVnaW9uIHJlbW92YWwgdG8g
bXNpeC5jDQogICAgICB2cGNpL21zaXg6IG1ha2UgTVNJLVggdGFibGUgYW5kIFBCQSBpbnRlcmNl
cHRpb24gY29uZGl0aW9uYWwNCg0KIHhlbi9hcmNoL3g4Ni9LY29uZmlnICAgICAgICAgICAgICAg
IHwgICAxICsNCiB4ZW4vYXJjaC94ODYvaW5jbHVkZS9hc20vbXNpLmggICAgICB8ICAyMSAtLS0t
DQogeGVuL2FyY2gveDg2L21zaS5jICAgICAgICAgICAgICAgICAgfCAgIDIgKy0NCiB4ZW4vZHJp
dmVycy9LY29uZmlnICAgICAgICAgICAgICAgICB8ICAgMyArDQogeGVuL2RyaXZlcnMvcGFzc3Ro
cm91Z2gvYW1kL2lvbW11LmggfCAgIDIgKy0NCiB4ZW4vZHJpdmVycy92cGNpL2hlYWRlci5jICAg
ICAgICAgICB8ICAzMiArKy0tLS0NCiB4ZW4vZHJpdmVycy92cGNpL21zaS5jICAgICAgICAgICAg
ICB8ICAgMyArLQ0KIHhlbi9kcml2ZXJzL3ZwY2kvbXNpeC5jICAgICAgICAgICAgIHwgMTkzICsr
KysrKysrKysrKysrKysrKysrKysrKystLS0tLS0tLS0tLQ0KIHhlbi9kcml2ZXJzL3ZwY2kvcHJp
dmF0ZS5oICAgICAgICAgIHwgICAyICsNCiB4ZW4vaW5jbHVkZS94ZW4vbXNpLmggICAgICAgICAg
ICAgICB8ICAyMSArKysrDQogMTAgZmlsZXMgY2hhbmdlZCwgMTczIGluc2VydGlvbnMoKyksIDEw
NyBkZWxldGlvbnMoLSkNCi0tLQ0KYmFzZS1jb21taXQ6IGZjZTZlNTAwMjczM2M0MTY1MTA5ZTA1
ZGQwMzk3N2M2N2EyZjUxMDkNCmNoYW5nZS1pZDogMjAyNjEyMDctYjQtdnBjaS1tc2l4LWNvbW1v
bi0yOTBkNGY0ODUzY2UNCg0KQmVzdCByZWdhcmRzLA0KLS0gIA0KTXlreXRhIFBvdHVyYWkgPG15
a3l0YV9wb3R1cmFpQGVwYW0uY29tPg0K

