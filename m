Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABDD6606A333
	for <xen-devel@archiver.kernel.org>; Mon, 21 Dec 2026 12:46:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=ToWP4EVR
Received: from list by lists.xenproject.org with outflank-mailman.1544064.1719444 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfcmO-0002Wv-U0; Mon, 21 Dec 2026 12:46:16 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1544064.1719444; Mon, 21 Dec 2026 12:46:16 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfcmO-0002Wi-PS; Mon, 21 Dec 2026 12:46:16 +0000
Received: by outflank-mailman (input) for mailman id 1544064;
 Mon, 21 Dec 2026 12:46:15 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Mykola_Kvach@epam.com>) id 1xfcmN-0002Oz-30
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 12:46:15 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfcmM-00CidZ-FM
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 13:46:14 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b291f91-bab6-0a2a0a5309dd-0a2a4505e550-18
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 13:46:14 +0100
Received: from [40.107.159.106]
 (helo=OSPPR02CU001.outbound.protection.outlook.com)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b291f95-4cb1-0a2a45050019-286b9f6a344b-3
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 13:46:14 +0100
Received: from DU2PR03MB10163.eurprd03.prod.outlook.com (2603:10a6:10:49d::10)
 by AMCPR03MB911348.eurprd03.prod.outlook.com with HTTP via P2P;
 Mon, 21 Dec 2026 12:46:11 +0000
Received: from DU2PR03MB10163.eurprd03.prod.outlook.com
 ([fe80::a0a:1c5c:7a65:5d5f]) by DU2PR03MB10163.eurprd03.prod.outlook.com
 ([fe80::a0a:1c5c:7a65:5d5f%3]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 12:46:11 +0000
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
 b=OUX15QMV/iTjPAfgXXtIIh2lFkkwmKxajuEjS5qXQvhvXH+MqDZGiC7UCiGBOnREcpwcwk8tbViwytHhvzFa3lmX58lLrPIcQHZkz8LlDYRh2UIxMJNiaSdUGG70JX4e57swBjmCP06dp7cyaLstmYtAZvJe0iS4QGNmXlHdhOy3g0PgpPOIC4KxOaY23evUxMuCN1Tvgu/NhlIqJLrvw+HRURAxc2WeMVC4DPdKpk7OfR+bAIJfvknIugPwtd587kz1T/g2Zl4WJG6HPZJkUKPBmaZj6K+GraM999gwxOSRB9xkZ96K/SqmAePVM7n63VcUk+lcVmdu2SYs8e/JkA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9HnK1+J9D/JiWokI0ch5HOXLGjES+TXW3aNuLSHXolE=;
 b=F6JdelpawIcxCsSqeCv55kDfknC82d1lnVXArn0bPcQmYKpZrha9kVhDK+qI2bH1rgIwGbkHRSCR+moF6Gp+spf3VskOna9hYSH3w+qfr1rAIBdytmoXzLFjbb6pmo3/G1dUU3xDbeDzvBZ+XdPK3IE41vifIB8vyCgj6mnQN23MPD03bqBoz0/pokTcFPy+Gjd4FXOZAClrd5SN+vgVgWbHWvSy9+vgm86DaQ+F6z7P9VdRSz2zxo16oWmIRBF/hreEnUjsyCybFEGfq2isY3ZPZtxDAzEG7K7LiGUBBlWst0eV8VlGkmTYNASXEUZ9kYO3pwGpoZnGHHtgJumH/w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9HnK1+J9D/JiWokI0ch5HOXLGjES+TXW3aNuLSHXolE=;
 b=ToWP4EVRh7lsqJEHozzht+XYMb2Mv+ZK3oW2kxDqfBltHRY11FyzqL5eb72dFskdZ1mWZW2+lVWiY+cHAk3hxNrDPY3vwAuA88riLKqJXe0IAmGztlfxZ14fBJDzcpdH81lC2cafurWCc40ufYPJeK39Fl1jsbz5qcolCUyBF7ulcTAhn0SSsIRFxdy/1e35uVO3D6ullZKVR6HAj8VCZAJkXp8zdIrrkXIuF6DWXfXSsN7HNKtxrfvFdL2sebcGAnEALyJFVALZQclFkvXuE1x0j60ljRsI7r7W79s8Xs8Ec+b6FpkVvZkVNTfantBz9gAj2tXNLonRhdVYf7TQ1w==
From: Mykola Kvach <Mykola_Kvach@epam.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Stefano Stabellini <sstabellini@kernel.org>, Julien Grall
	<julien@xen.org>, Bertrand Marquis <bertrand.marquis@arm.com>, "michal.orzel
 | Guest" <michal.orzel@amd.com>, Volodymyr Babchuk
	<Volodymyr_Babchuk@epam.com>
Subject: [PATCH 3/3] xen/arm: new-vgic: drop desc->lock around
 irq_set_affinity() calls
Thread-Topic: [PATCH 3/3] xen/arm: new-vgic: drop desc->lock around
 irq_set_affinity() calls
Thread-Index: AQHdkUlBOXEgFnRSrUOv+834TV7FTw==
Date: Mon, 21 Dec 2026 12:46:11 +0000
Message-ID: <20261221124603.131497-4-mykola_kvach@epam.com>
References: <20261221124603.131497-1-mykola_kvach@epam.com>
In-Reply-To: <20261221124603.131497-1-mykola_kvach@epam.com>
Accept-Language: en-US, uk-UA
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-traffictypediagnostic: DU2PR03MB10163:EE_|AMCPR03MB911348:EE_
x-ms-publictraffictype: Email
client-request-id: 52e95328-c1dc-47f6-bbbb-72d2d9e70a74
request-id: 3fd3767d-0845-4e9a-b5bc-08df5f606476
x-ms-office365-filtering-correlation-id: 3fd3767d-0845-4e9a-b5bc-08df5f606476
x-ld-processed: b41b72d0-4e9f-4c26-8a69-f949f367c91d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|23010399003|366016|1800799024|10067099003|261026140227099003|261028144727099003|261026121527099003|261022105027099003|261021123027099003|261009223027099003|261021121427099003|261102123227099003|56012099006|38070700021|11063799006|22082099003|18002099003;
x-microsoft-antispam-message-info:
 vHK8dc34tQwNB+0t67HfQgP0qNyzBoqk7+vU1hHa0pkxdQ0YVaKFOoygneM522ORjSWmmoDZh8tlpncPzqOnqQRO6kGlBFYWXgYdN3BhUQNjW/ZQX5yN6QsdAD7vVur7u2Xz8Hvc3XE6klVSeU/1YuEaRtYQ929sVBupRMhXAxEF5HLL31GridNVi421uqOuOFmlqAMhTzwR7fMPlEvNY9QuaduhtkQe84yZ4Qs222tQrEPFInzPT+vLWtPD4gr90/mLvy90RGjmN//lUyajIUwymOJCqdBiEH92/6y+/tYQVrg2Iu6BE2YQXkZCpOR6sH444iOvSCp1gasEUxMluCpjLtW2o3I3SRXV65XeHkSgh0B3Ja+jk1qFjJskl/YsLYn+VCR4jFNllZkeeSerHrXW+rGBVoUa6k3oNpuJMjZJPP5ncbfsXrkOrIqxmwJBIYI9k8/ZG8vbNe2DjvV6BW7paTjz+3K4lPFo62QiOz223HwDSjhnkH9qviddTdHkn57WE6lt79lg7JERZT+ZYQrLS/6I1aAAd/85AuHMfLjT88nC61evbYn0tRmxBVY4jUI+JsVHBPNT9HBs0G9dytJGqrL+B7F2yO1oa5IbJLRxLxRVJ3sjjtItgO1+Vykku+J7wB+s3IGTsCzmKSsGETVJtkw/8h0VqJj4J9cegX/tv3m7HGcMOpA787pLTCIpkA7ZUS7HSRy/Nd+m9XR9vzJ/SQSfYeOxe7dHyM6tV2k=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(10067099003)(261026140227099003)(261028144727099003)(261026121527099003)(261022105027099003)(261021123027099003)(261009223027099003)(261021121427099003)(261102123227099003)(56012099006)(38070700021)(11063799006)(22082099003)(18002099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?eFlOQ1J3MWhuOFQ4NEN0SkJ2VzIzZENNbUdaNVpXV3ZpV254V3JTNmlCUkNR?=
 =?utf-8?B?aWJHWW5KbXNPa2dZdlFRTytnSEdudnRwSjhwb2JUTjV5R3R1UHMyRTlwaGxR?=
 =?utf-8?B?aTh6NzVIZjFESEpuK0NiZXBpY3V5YXlYdVlaYTdzZlRGT0NaWFdBOTZUd3Bv?=
 =?utf-8?B?ODlTZzNiSjVMd2o3eE91SSthSjZrdk9BQTFlcGc1TkNEMXBwOVRNY0VVMHRD?=
 =?utf-8?B?MTEzazdIaUpFOEVLNzZIQ0ZoS2tlQW1CM0hJeXNiM2NmTGltSnY1d055SzY2?=
 =?utf-8?B?ZVV3cFRIWHZTR05zbTFEVmpGSTkybXpZb0p2cXJjeUYybksySzlDT0hwT3h5?=
 =?utf-8?B?Z3JlRWZmQXlMQllxRXFhSzJtZ0lSc3FONGVXQUt0M1pMM2NkajlINktIcDlX?=
 =?utf-8?B?N2YyNDd3bXRsL1RYQmFFMG4xNWNmbXAyUTFHaHJ1VEpPdjFMaUU4MCt0OU5H?=
 =?utf-8?B?dTJCOFJjeXNUUGo4eE80NHFIYWtkV3NGd1dYanI3YUxwbHFBaU5BYUJBck82?=
 =?utf-8?B?Q0Ntck05cjZ4M2s4SVFVK0dQOXBEc3BlQ0h6ZkZQSUZVSkgvMlVrZjRwVjBD?=
 =?utf-8?B?Vm5ZM0pmMzBXcEpKeUVMVGczTUlEYzVqNFhWc2tmdUREWG9nYkR1R1pHUE1V?=
 =?utf-8?B?YmxrSFRaNGRYazNzWTRzN212R09RYy9lQ3U1MndGdS9YTUZ1Y0RFcUxVU09i?=
 =?utf-8?B?dWprUUpxOFFiRWQwNGRrOU9haTJyd1RPSHNSbjNJbThySkFqdHJDYXc2M3Vz?=
 =?utf-8?B?MWd3eXRnVzc5b2RjTHY2UzNhaHRPWFNUS01wL0hSbTFOeEl1cXdTUWhBd2hw?=
 =?utf-8?B?enliTkxodXZuMGJwR21YRkZNZFQ2eG84eDdGdHJXdkhVRWI0dFFUNjlONTMx?=
 =?utf-8?B?UXFMbGZGM3cweC9ESVhlOS9mYXNhZ0o1WnNyMkZXS2JYZisvT2YxSmhjRlVl?=
 =?utf-8?B?d0RIZWlKc0VKRlNuR3BaUlJzUzd2WVJnU3h0dmFQMXBvTGtmTUY4WERGNncv?=
 =?utf-8?B?a2dmeVA5RWdZSVRuYkhDV2lEb1RIZ3Y5MkF3VVdZUUMrTXgwYnY0SUFRZlJO?=
 =?utf-8?B?ZFVUNThWWHhCRnFjbjZTMzhiakR0SVY2RFZyWjdPREQ4emg5aDhkOHY4WXBh?=
 =?utf-8?B?eDUwSEgyTmpqUGI1bXhwOHgxakFHRU95R3VZdkF6VjRvSDhaUFVLOE9JV0pN?=
 =?utf-8?B?eGVuekVFaVJ3NzA3ajJlMUFtaFBBbURLNks3b3RBUm5LR3g4N0RxVWk3aXA4?=
 =?utf-8?B?VVZGVXozRGdjYkdsMmJKK21sZlN0cXBaUXc5NnpMQ1FvVmpMKzN6NDhOL056?=
 =?utf-8?B?UEl2ZWErWFIvVUhaWG1JMjJ0ci9DTFJ3MVVMZEhMalpIVXFOWHdkN0RkSm1K?=
 =?utf-8?B?RWhEQmhBMGttQW01Q0JLdkVRMDZaWjc5SzU3WVA0YlllUi83NGRMZVVNNFNz?=
 =?utf-8?B?Ui9yN0EzeG5CR3JJdysrVkkwcENEMVNyRTNaZW9YbWV0VUZGL3RIT3I3K0pI?=
 =?utf-8?B?YXdlUzJnUmRGYmpHTGhvRm9TdnU0M09EUm5JQkxsWmppUkh1UGF1SDZKOTdm?=
 =?utf-8?B?cGFwM0NldFNEWE84WUlXdmYyMllMSlVkdEw2N1JGcURYQmE4MHVDQWZzN2Jw?=
 =?utf-8?B?cDFQRGVZVW1qZTlpN1hhODA2bFJCaldWN2Q2ZFkzVDZST2Z5dmNpSy9GN2h1?=
 =?utf-8?B?ZjZ0VnkyRWxoM0xVWFNKeDI5SGowQmhuK2dSQThDeXNaTk0xZ3hna0JKNitx?=
 =?utf-8?B?Nkl1TzhHRmM5WnFCUFU5RW9lR0FZMzc2Vk5yWHNhRW5oQmxPRmgrNGdPalB2?=
 =?utf-8?B?enJ3UGt0b3FJbDhDTUV1RzVNQUQ4TVZUbmJDbm5HUFlhSTJmU21yOEZRVU5R?=
 =?utf-8?B?Y0VtaENYaFRqU2lUMUtiNzlMSG9JMWZWQnNEQnVmanBpMENYdzRGV2g3TGNO?=
 =?utf-8?B?aUdGb2ZZbk5YQ1hmSlVHTGh3OWRlMnROL2FZMWlxa2U3a2s2U2JzeTRibXBX?=
 =?utf-8?B?bytjYWljTkp6QnFYR1NjUllUV1E5MEdwd0xGWUk3TnpaSVJjVERhQUEwTFBn?=
 =?utf-8?B?TUdBazR2UHFMTkxjQ3lOYk9qMFZyR2JWeVhpWmkzVWx3N3hZbkNNN1ZHMnk1?=
 =?utf-8?B?eXcvRWpaMTlKM0FyOWtKUWhHbGxGVWszTVJCS3R6NmtYS29WLzYycVMxTk9z?=
 =?utf-8?B?YUErK2o1eFVQdWRhMUhEd2dXSzZuWklOOEZKVFdrRmVPdGVSV2VwQ2lJRE9j?=
 =?utf-8?B?Z2FWVHZYU0xKUjduMEVvTnNyYjZvVVlWczJTOUhVSk55VzJ2T1F0QXF0Z2o2?=
 =?utf-8?Q?VxFfpZ/yFYDWBPdJLA?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DU2PR03MB10163.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3fd3767d-0845-4e9a-b5bc-08df5f606476
X-MS-Exchange-CrossTenant-originalarrivaltime: 21 Dec 2026 12:46:11.4748
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Mhemr5wDm5c1MyfxhmX26QH/71lHX0gneQO0p/yjvtb1kW5GFdO0qWHWbobwQssL+LwOk8srR1WIGpXK5s3Urw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMCPR03MB911348
X-purgate-ID: tlsNG-c201ff/1797857174-726B52A1-8FA7E77F/0/0
X-purgate-type: clean
X-purgate-size: 5366
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

aXJxX3NldF9hZmZpbml0eSgpIG5vdyB1cGRhdGVzIGRlc2MtPmFmZmluaXR5IHVuZGVyIHRoZSBH
SUMgbG9jayBhbmQgbm8NCmxvbmdlciBuZWVkcyBkZXNjLT5sb2NrLiBSZW1vdmUgdGhlIGRlc2Mt
PmxvY2sgbG9ja2luZyB0aGF0IGNvbW1pdA0KOTllMTAyYjA2ZDhjICgiYXJtL2lycTogS2VlcCB0
cmFjayBvZiBpcnEgYWZmaW5pdGllcyIpIGFkZGVkIHRvDQpuZXctdmdpYydzIHZnaWNfbW1pb193
cml0ZV90YXJnZXQoKSBhbmQgYXJjaF9tb3ZlX2lycXMoKS4NCg0KQmVjYXVzZSB2Z2ljX2Nvbm5l
Y3RfaHdfaXJxKCkgdXBkYXRlcyBpcnEtPmh3IGFuZCBpcnEtPmh3aW50aWQgdW5kZXINCmlycS0+
aXJxX2xvY2sgKGFmdGVyIGRlc2MtPmhhbmRsZXIgaXMgc2V0IG9uIGJpbmQsIGFuZCBiZWZvcmUN
CmRlc2MtPmhhbmRsZXIgaXMgcmVzZXQgdG8gJm5vX2lycV90eXBlIG9uIHVuYmluZCksIGhvbGRp
bmcgaXJxLT5pcnFfbG9jaw0KYWNyb3NzIGlycV9zZXRfYWZmaW5pdHkoKSBrZWVwcyB0aGUgSVJR
IG1hcHBpbmcgYW5kIGhhbmRsZXIgdmFsaWQuDQoNClRoaXMgYWxzbyBmaXhlcyB0d28gYnVncyBh
ZGRlZCBieSA5OWUxMDJiMDZkOGMgaW4gbmV3LXZnaWM6DQotIHZnaWNfbW1pb193cml0ZV90YXJn
ZXQoKSByZWFkIGlycS0+aHdpbnRpZCB3aXRob3V0IGlycS0+aXJxX2xvY2sgYW5kDQogIGNhbGxl
ZCBpcnFfdG9fZGVzYyhpcnEtPmh3aW50aWQpIGV2ZW4gZm9yIHZpcnR1YWwgU1BJcyAoaXJxLT5o
dyBpcw0KICBmYWxzZSBhbmQgaHdpbnRpZCBpcyAwLCBzbyBpdCBsb2NrZWQgdGhlIHBlci1DUFUg
U0dJIDAgZGVzY3JpcHRvcikuDQotIGFyY2hfbW92ZV9pcnFzKCkgcmVhZCBpcnEtPmh3IGFuZCBp
cnEtPmh3aW50aWQgd2l0aG91dCBpcnEtPmlycV9sb2NrLg0KDQpBbHNvIHJlc3RvcmUgdGhlIG1h
dGNoaW5nIHZnaWNfcHV0X2lycSgpIG9uIHRoZSBoYXJkd2FyZS1iYWNrZWQgSVJRDQpwYXRoIGlu
IGFyY2hfbW92ZV9pcnFzKCkuIEFsdGhvdWdoIFNQSSByZWZlcmVuY2VzIGFyZSBub3QgY3VycmVu
dGx5DQpjb3VudGVkLCBjYWxsZXJzIG9mIHZnaWNfZ2V0X2lycSgpIGFyZSBleHBlY3RlZCB0byBw
YWlyIGl0IHdpdGgNCnZnaWNfcHV0X2lycSgpLg0KDQpGaXhlczogOTllMTAyYjA2ZDhjICgiYXJt
L2lycTogS2VlcCB0cmFjayBvZiBpcnEgYWZmaW5pdGllcyIpDQpTaWduZWQtb2ZmLWJ5OiBNeWtv
bGEgS3ZhY2ggPG15a29sYV9rdmFjaEBlcGFtLmNvbT4NCi0tLQ0KIHhlbi9hcmNoL2FybS92Z2lj
L3ZnaWMtbW1pby12Mi5jIHwgMTEgKysrKysrLS0tLS0NCiB4ZW4vYXJjaC9hcm0vdmdpYy92Z2lj
LmMgICAgICAgICB8IDIxICsrKysrKysrLS0tLS0tLS0tLS0tLQ0KIDIgZmlsZXMgY2hhbmdlZCwg
MTQgaW5zZXJ0aW9ucygrKSwgMTggZGVsZXRpb25zKC0pDQoNCmRpZmYgLS1naXQgYS94ZW4vYXJj
aC9hcm0vdmdpYy92Z2ljLW1taW8tdjIuYyBiL3hlbi9hcmNoL2FybS92Z2ljL3ZnaWMtbW1pby12
Mi5jDQppbmRleCBjMWJmN2RhMDRkLi4yOTBiMGNkZjIxIDEwMDY0NA0KLS0tIGEveGVuL2FyY2gv
YXJtL3ZnaWMvdmdpYy1tbWlvLXYyLmMNCisrKyBiL3hlbi9hcmNoL2FybS92Z2ljL3ZnaWMtbW1p
by12Mi5jDQpAQCAtMTU5LDIzICsxNTksMjQgQEAgc3RhdGljIHZvaWQgdmdpY19tbWlvX3dyaXRl
X3RhcmdldChzdHJ1Y3QgdmNwdSAqdmNwdSwNCiAgICAgZm9yICggaSA9IDA7IGkgPCBsZW47IGkr
KyApDQogICAgIHsNCiAgICAgICAgIHN0cnVjdCB2Z2ljX2lycSAqaXJxID0gdmdpY19nZXRfaXJx
KHZjcHUtPmRvbWFpbiwgTlVMTCwgaW50aWQgKyBpKTsNCi0gICAgICAgIHN0cnVjdCBpcnFfZGVz
YyAqZGVzYyA9IGlycV90b19kZXNjKGlycS0+aHdpbnRpZCk7DQogDQotICAgICAgICBzcGluX2xv
Y2tfaXJxc2F2ZSgmZGVzYy0+bG9jaywgZmxhZ3MpOw0KLSAgICAgICAgc3Bpbl9sb2NrKCZpcnEt
PmlycV9sb2NrKTsNCisgICAgICAgIHNwaW5fbG9ja19pcnFzYXZlKCZpcnEtPmlycV9sb2NrLCBm
bGFncyk7DQogDQogICAgICAgICBpcnEtPnRhcmdldHMgPSAodmFsID4+IChpICogOCkpICYgY3B1
X21hc2s7DQogICAgICAgICBpZiAoIGlycS0+dGFyZ2V0cyApDQogICAgICAgICB7DQogICAgICAg
ICAgICAgaXJxLT50YXJnZXRfdmNwdSA9IHZjcHUtPmRvbWFpbi0+dmNwdVtmZnMoaXJxLT50YXJn
ZXRzKSAtIDFdOw0KICAgICAgICAgICAgIGlmICggaXJxLT5odyApDQorICAgICAgICAgICAgew0K
KyAgICAgICAgICAgICAgICBzdHJ1Y3QgaXJxX2Rlc2MgKmRlc2MgPSBpcnFfdG9fZGVzYyhpcnEt
Pmh3aW50aWQpOw0KKw0KICAgICAgICAgICAgICAgICBpcnFfc2V0X2FmZmluaXR5KGRlc2MsIGNw
dW1hc2tfb2YoaXJxLT50YXJnZXRfdmNwdS0+cHJvY2Vzc29yKSk7DQorICAgICAgICAgICAgfQ0K
ICAgICAgICAgfQ0KICAgICAgICAgZWxzZQ0KICAgICAgICAgICAgIGlycS0+dGFyZ2V0X3ZjcHUg
PSBOVUxMOw0KIA0KLSAgICAgICAgc3Bpbl91bmxvY2soJmlycS0+aXJxX2xvY2spOw0KLSAgICAg
ICAgc3Bpbl91bmxvY2tfaXJxcmVzdG9yZSgmZGVzYy0+bG9jaywgZmxhZ3MpOw0KKyAgICAgICAg
c3Bpbl91bmxvY2tfaXJxcmVzdG9yZSgmaXJxLT5pcnFfbG9jaywgZmxhZ3MpOw0KICAgICAgICAg
dmdpY19wdXRfaXJxKHZjcHUtPmRvbWFpbiwgaXJxKTsNCiAgICAgfQ0KIH0NCmRpZmYgLS1naXQg
YS94ZW4vYXJjaC9hcm0vdmdpYy92Z2ljLmMgYi94ZW4vYXJjaC9hcm0vdmdpYy92Z2ljLmMNCmlu
ZGV4IDY2M2ZhMTY5OTUuLjRiNjg1ODhiNjggMTAwNjQ0DQotLS0gYS94ZW4vYXJjaC9hcm0vdmdp
Yy92Z2ljLmMNCisrKyBiL3hlbi9hcmNoL2FybS92Z2ljL3ZnaWMuYw0KQEAgLTgxNSwyNyArODE1
LDIyIEBAIHZvaWQgYXJjaF9tb3ZlX2lycXMoc3RydWN0IHZjcHUgKnYpDQogICAgIHsNCiAgICAg
ICAgIHN0cnVjdCB2Z2ljX2lycSAqaXJxID0gdmdpY19nZXRfaXJxKGQsIE5VTEwsIGkgKyBWR0lD
X05SX1BSSVZBVEVfSVJRUyk7DQogICAgICAgICB1bnNpZ25lZCBsb25nIGZsYWdzOw0KLSAgICAg
ICAgaXJxX2Rlc2NfdCAqZGVzYzsNCiANCiAgICAgICAgIGlmICggIWlycSApDQogICAgICAgICAg
ICAgY29udGludWU7DQogDQotICAgICAgICBpZiAoICFpcnEtPmh3ICkNCi0gICAgICAgIHsNCi0g
ICAgICAgICAgICB2Z2ljX3B1dF9pcnEoZCwgaXJxKTsNCi0gICAgICAgICAgICBjb250aW51ZTsN
Ci0gICAgICAgIH0NCi0NCi0gICAgICAgIGRlc2MgPSBpcnFfdG9fZGVzYyhpcnEtPmh3aW50aWQp
Ow0KLSAgICAgICAgc3Bpbl9sb2NrX2lycXNhdmUoJmRlc2MtPmxvY2ssIGZsYWdzKTsNCi0gICAg
ICAgIHNwaW5fbG9jaygmaXJxLT5pcnFfbG9jayk7DQorICAgICAgICBzcGluX2xvY2tfaXJxc2F2
ZSgmaXJxLT5pcnFfbG9jaywgZmxhZ3MpOw0KIA0KICAgICAgICAgLyogT25seSBoYXJkd2FyZSBt
YXBwZWQgdklSUXMgdGhhdCBhcmUgdGFyZ2V0aW5nIHRoaXMgdkNQVS4gKi8NCi0gICAgICAgIGlm
ICggaXJxLT50YXJnZXRfdmNwdSA9PSB2ICkNCisgICAgICAgIGlmICggaXJxLT5odyAmJiBpcnEt
PnRhcmdldF92Y3B1ID09IHYgKQ0KKyAgICAgICAgew0KKyAgICAgICAgICAgIGlycV9kZXNjX3Qg
KmRlc2MgPSBpcnFfdG9fZGVzYyhpcnEtPmh3aW50aWQpOw0KKw0KICAgICAgICAgICAgIGlycV9z
ZXRfYWZmaW5pdHkoZGVzYywgY3B1bWFza19vZih2LT5wcm9jZXNzb3IpKTsNCisgICAgICAgIH0N
CiANCi0gICAgICAgIHNwaW5fdW5sb2NrKCZpcnEtPmlycV9sb2NrKTsNCi0gICAgICAgIHNwaW5f
dW5sb2NrX2lycXJlc3RvcmUoJmRlc2MtPmxvY2ssIGZsYWdzKTsNCisgICAgICAgIHNwaW5fdW5s
b2NrX2lycXJlc3RvcmUoJmlycS0+aXJxX2xvY2ssIGZsYWdzKTsNCisgICAgICAgIHZnaWNfcHV0
X2lycShkLCBpcnEpOw0KICAgICB9DQogfQ0KIA0KLS0gDQoyLjUzLjANCg==

