Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A8BB606A322
	for <xen-devel@archiver.kernel.org>; Thu,  3 Dec 2026 08:08:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=VGUTQ2pe
Received: from list by lists.xenproject.org with outflank-mailman.1511754.1704146 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZ1r6-0003ot-Rt; Thu, 03 Dec 2026 08:07:52 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1511754.1704146; Thu, 03 Dec 2026 08:07:52 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZ1r6-0003om-P3; Thu, 03 Dec 2026 08:07:52 +0000
Received: by outflank-mailman (input) for mailman id 1511754;
 Thu, 03 Dec 2026 08:07:50 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Mykyta_Poturai@epam.com>)
 id 1xZ1r4-0003kd-KE; Thu, 03 Dec 2026 08:07:50 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZ1r4-00DpqZ-0J; Thu, 03 Dec 2026 09:07:50 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Mykyta_Poturai@epam.com>)
 id 6b112354-2eae-0a2a0a5409dd-0a2a45029834-22
 for <multiple-recipients>; Thu, 03 Dec 2026 09:07:49 +0100
Received: from [40.107.159.103]
 (helo=OSPPR02CU001.outbound.protection.outlook.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Mykyta_Poturai@epam.com>)
 id 6b112355-4900-0a2a45020019-286b9f67654b-4
 for <multiple-recipients>; Thu, 03 Dec 2026 09:07:49 +0100
Received: from AS2PR03MB9076.eurprd03.prod.outlook.com (2603:10a6:20b:5fb::5)
 by PAWPR03MB9215.eurprd03.prod.outlook.com (2603:10a6:102:343::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 08:07:46 +0000
Received: from AS2PR03MB9076.eurprd03.prod.outlook.com
 ([fe80::bfe6:8f84:2f09:349c]) by AS2PR03MB9076.eurprd03.prod.outlook.com
 ([fe80::bfe6:8f84:2f09:349c%3]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 08:07:46 +0000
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
 b=gUCVjMlFYOJZqK88OC6RErgASNuYMDuH0RhpXk8iBxys0icV283w50o6VDMRC4a4XLi2S9V/sJbF8SO8c5eNyhK182d8OndAfKf4Hx69ljmWl/0+cLW8GC68uF9qYNI+RC/DWT50cfddE3Ye1kFGpyEzfnDpkB8KbYdqX8I6arGODbolV7YAjn0iUlhN10q12Kc1mgUxEQNCiQ12MxCYoI6QBzJ+uA9pLWPSQwRomJftYbIGh1uJqyMOgVJatNHSGgoYQcOestpRHtbX/xPobXUOrvv/d45OW5EbceIiKZ2gdf6SfDpEZ+spcGM/2HrnV/QjQBGmekEWs2+YVdq68g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NvKhPcUo7UcmfBGaXqbP7jPdbJwPDYrsdmj28Yi6XlE=;
 b=qzMvm7qizp9CW9beYUxjsVGpo5+9gz5fXZ4BE3mh4WPeUkKNga7NzOZ6M6zAuLke46tJCRAvUkeu04LuStkQsI5i2uVkQgV1Sx2EefIWXVVIKOUiUuJmO6w4UrzHo329gW5qT1YfVxhuRq/HsjnvUdWmi0XgEo7V6MBk+JaoyfBn70KVNVbcxPW9cqrYA/Tg6wHk+iD9TTPGuPALKcCwcW22RrMFjEqV1EjRCFe+9RK5eUqbKxsMN8cTZGbyR48BrNfc1nLz8bn3fYL0JP4NXUFfVbehRMiaUiNJ8m1bf+kabZZ2msbYUZkA03k2Kwfan/0ya2t2y3FABgI+BJKarQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NvKhPcUo7UcmfBGaXqbP7jPdbJwPDYrsdmj28Yi6XlE=;
 b=VGUTQ2pe2d3Vn1tTc2+i6PX+m0RlPJ/8+V4kNIKg283ZybTBoSzPGuI5yuSXYRoEAKpfOLw/oB/C0jr2dTveZ1JFl6Plp6pWgklyDzo5LObLvQWjTHnyiWCzLk0B6uhtEanfbbwTwZoDihkJNz0Ww0aXhuFysR9cpueGseJTWArWTE/KM6Tk2gOQHtG0bWUHDcRbHBPeaBAycANrijobBeq5ohTbcS+Y37iUALMuw1o5/qCDiGZDSxq5RY3krx5RC+cJkDY7w4SFjDqlMQk4ArEmyIE5z/Df5rJFlEa8ys6acWROfBU7//V/Jm52s8UlANlqGI3ixFjhwUInnck6Vg==
From: Mykyta Poturai <Mykyta_Poturai@epam.com>
To: Michal Orzel <michal.orzel@amd.com>, "xen-devel@lists.xenproject.org"
	<xen-devel@lists.xenproject.org>
CC: Jan Beulich <jbeulich@suse.com>, Andrew Cooper
	<andrew.cooper3@citrix.com>, =?utf-8?B?Um9nZXIgUGF1IE1vbm7DqQ==?=
	<roger@xenproject.org>, Teddy Astie <teddy.astie@vates.tech>, Xen-devel
	<xen-devel-bounces@lists.xenproject.org>
Subject: Re: [PATCH] x86/shim: Make PV_SHIM depend on CPU_ONLINE_OFFLINE
Thread-Topic: [PATCH] x86/shim: Make PV_SHIM depend on CPU_ONLINE_OFFLINE
Thread-Index: AQHdgvkU0pSVlDsu0UaxUxfo0JbcxbdK9M+A
Date: Thu, 3 Dec 2026 08:07:46 +0000
Message-ID: <DNAXZEYUFRIN.2QQNTUAB6XP9V@epam.com>
References: <20261203073632.84097-1-michal.orzel@amd.com>
In-Reply-To: <20261203073632.84097-1-michal.orzel@amd.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: AS2PR03MB9076:EE_|PAWPR03MB9215:EE_
x-ms-office365-filtering-correlation-id: 478c89f0-9085-4efa-de4d-08df51148410
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|366016|23010399003|1800799024|11063799006|261009223027099003|22082099003|18002099003|260925021911599003|260925022911599003|260925021311599003|10067099003|56012099006|261102123227099003|261028144727099003|261026140227099003|261026121527099003|261022105027099003|261021121427099003|261021123027099003|38070700021;
x-microsoft-antispam-message-info:
 CZxYaR89wcfLQ6hZxbmQ5NMEASX4QtCUMFHGqRsPkG1WMDtjufuzhc3iBMTmibEJwMi1CJFpG6bjnYy/y0Y4lsVvch5WNUFxTylc4e1AFePakKdM2JN33cXAIEp2PKuJ2nMIF8YF1KLML5JkxmMxvY0mNopK3tL3PmL6xa+zOUaVLj3+WC9H0JixwMFRpp8lYciX4mzHb56ElVTHsEF+huAqkrVDbKLep0so6G2XUSbZEpl8DvUDc2+E7gQx0YtqBEPKxO0EUrwNIJppLcgcaus6DyoaBxS+liZwgVqfdTmXvoBmPsWXKn5oD/4YS1fleJ0lv1c7nVGr06YP8//dtVFeZcAsRonXYA9/EbkCYDuro5asLrs493X968OfKKtd0LdqKizdtAOUEPJQbyz7AjEBfBI60iB8nGAXytiB2O3furJCtEhjSMkWjxPXPHUlMezDVsdICbNE9KjdncpjCcHZEWlhf4SORqa9onG/6YH+7SlDKLTcvBYyJNjfQN+Io5F4yhwwuzK/474N84yqzfg2agJH0PV4x1NNAWmsD/inVhvag3a/AMn0a6mzHR9gXnpbLgQPVk3VGWVIVDJ0ywqW02nLlUJzdz9V2CC6yaWyPBBx0vjdfzSkoMKkXvEqnmpui1yWCw+aKJA4a03dgnhBVxgv2nEgWms9VgrCiRge/seMDvdIIn5YnNBVJwn5YKAiIjWqL5PIrneWd4xjGdC07W/JvquweTVmJtzDFTI=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AS2PR03MB9076.eurprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(11063799006)(261009223027099003)(22082099003)(18002099003)(260925021911599003)(260925022911599003)(260925021311599003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261026140227099003)(261026121527099003)(261022105027099003)(261021121427099003)(261021123027099003)(38070700021);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?ekhDT1hiTCtlaWtBSnZMbHZBZzgwZk5IVGVUNVU0WEkyVmphWnBmbjVzUzJz?=
 =?utf-8?B?RVFaM3lqRXpYSHhxUk9SSmZ3YkZWKzU5RDc3NVVjZ0g2YlJqemFGYXNjOEhn?=
 =?utf-8?B?YVdzL3ppKy9yNUVkczg3b25EUG81YStYVG9NRkllSUJHNGUvYm5rZWNlcmVs?=
 =?utf-8?B?NzZsUUVsNEVMQkF2THl2ZWI4WTdIV2tLczlHamcyQWFhWDlyTU1VbTFlSnAx?=
 =?utf-8?B?amVGV09YWlBqSkFIR3ZkcnBPU3VrT0hidzlmS2hBbElncWhyQ0hrb2ljUlhv?=
 =?utf-8?B?c0N2a0JYblVKaWxvdWxOeWQ5aUpzem1HSisrbmZ3cnA4bjBsZFE2Zyt4RXZU?=
 =?utf-8?B?OThuUTNXU0lSb0hVUFN3NzlDS1FHeS9MVm91UU0zenh6MWk2TGwwRlNmcXZC?=
 =?utf-8?B?ZDZjSXFZd1pPSmI2S3BLNXlKZWVITWJQQzlySDlXU0RudEpEZ2pHaWNMcnJB?=
 =?utf-8?B?WEJtcTc3WGVZQzZQREJLWjRERXhjWDV1MzFrNFlYdEI4blNWZFloRzBQTFBD?=
 =?utf-8?B?T2I1TGF5VHJXTnJVY3krbndhNjdmR3dyZ25jSE9KRUs2a3U0ZmQybTNPWDZN?=
 =?utf-8?B?bExLeWMxSk9RZTRUYnpoa2VqK0hUbFhpZzUzbldncFFpU0xNQ0Y0N1ZFaVJU?=
 =?utf-8?B?NFRYdVVsWnBSTTVjR1VNOFJwWHdVYVVpN2JUeHl4VHZrOEpiQWxGN3B6Z1RM?=
 =?utf-8?B?UmU2TzVHcTJHOHY2UVdubDRRZ1RVL0ZHM29yaDdQU2diRkNOY2VuV0RWYVlL?=
 =?utf-8?B?bURLcjdrZks0RFJoc1NGM2RtQTZPM2VBemgvdWhvU0pUWjVGdjVJamI1UXEw?=
 =?utf-8?B?NFZTSlUrcHNUSnVlTWZaQ1ZrS1FJbnJ3cGRNdEF5SGhOMHJoR2tySkorM3ZE?=
 =?utf-8?B?cDFreG9nUkIySlpYdk5vZHJCZXhtcmJTWk5MeWJ3OU03d2M5VnRwYTk1VWZI?=
 =?utf-8?B?eTB1TmVKWTJ5aEFncjMrMU0ycmJ5SW5OSHk2ZmFXbnFmM3JYcVIxdHQ2ci95?=
 =?utf-8?B?Z1IyYXh3MGk3QzJCUXBJM1RTTmcvVXcwUElaeUJVYmZUbGgxbnVLRmxYeEUy?=
 =?utf-8?B?Mk5YLzZud0tWZTN0allYRTduY1VvNUwxYWdzVWxMWmcwZ0szc0k5SHlsY3Bl?=
 =?utf-8?B?K2JPejVjWVBmbGlTcWlKaVpaU0lHMjdROCtHQkNQTDVBSFZqUTA4MFhENWVI?=
 =?utf-8?B?UncwbWNlRkNHY0IydXNJWDhaYzhBRGVMWE9RZ0I5anU2Wk5DcXBuM1NPWCtR?=
 =?utf-8?B?VTVZVmxoNHdUeFQzVVRjME1iMUxORkh5WFNMNTlIQjdiVUZQdlc3aEdoa1pT?=
 =?utf-8?B?Um05YkdVam53M1BZbEl1NXFvUlVFbkpSUUI5dEdnM1B5WXRSdThMTGNoRkZP?=
 =?utf-8?B?YVZoOHZJUzZsK21Ja1pBc0ZkV3BCK2JlNis2ZEdCa0FzenFuZG8zZFoxeXBs?=
 =?utf-8?B?dWdHMEIrODVTMUJKSnpRWUcreDNMWFlqU2xrT3VRRnRrakNza0p4RVNMT09F?=
 =?utf-8?B?dDVZRnE0cjdGNEVxUzBYY2xiV2RVK3VLMnQ4QWVXYk10OGhTUzhHUVRpWGJh?=
 =?utf-8?B?TkVXS05yRFZyWUhuNnpVcTdZTDQvdUFINDNFcTdIK0pFWFMrTFlGLzBOSEwx?=
 =?utf-8?B?Yk9tTTZVSmgxaUJPQ2VDYzA5Wll6OUJ1ZzRMV2RCYUg0b1UwNzZMSTNmOHpv?=
 =?utf-8?B?UytTVWkxSGkxNURTMW53K0hoemNWbmZJSytjZ0o0QVF3TVg4RmlPc2p0SE11?=
 =?utf-8?B?M3VQNHdiMDRtLzI5UEJDSzRHUnZIQ3I2U3dXKzBVSGVNMjFTTlZRemtUZnBw?=
 =?utf-8?B?QXBmbjd2WDByQlpEWmF1WUhjQ2VzUmtFQ2o3ZStNY24wVGxFbnl4c0RyTmV0?=
 =?utf-8?B?b2s0Um40dzdYbEdrODZpQTJQNmhHS0w3dFg1WmpxOVNudUE5VVZRcThsMFhG?=
 =?utf-8?B?SnBBZ3RvMUt6VHVBMHR4MGd1TWQ5NVBpc2lTbndnZlFVZXVQVmkvQm1FVFNQ?=
 =?utf-8?B?L2tFdmIrejQxV0drN3ZCeVRLZzJMUkpLaWhnV1dzOGNIdDJsMUltU0VwMXMv?=
 =?utf-8?B?aENKNFVoaGdqZFRKZUlrYXBLaXlMUmtnOVFOUGxnRUZFL0NSSGJBR3pvbk12?=
 =?utf-8?B?QU9leEtGZ1piN0tnRUsxV29Dd2U1dG10ZnJSVTVGWEh3V2diQlJoeEVmVlk1?=
 =?utf-8?B?Q1pLZWNMWitLY0NRYnA1UVM0M2VXUlluMWNFNzVMdU4rRi9UKzRzTkJiZDZt?=
 =?utf-8?B?YmlZdkJqdmltaEU5OTVyVm00VlJaclY1Y3l2Qkk2dWt0K2pPNXMxelN3Zm9F?=
 =?utf-8?B?SWt0VVQ4Y2RTRVQ2TThGUElhY2UwQy85Y0tudU5wb3pNa0dXZVJ0Zz09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <DEE0D128E886564CBAC45E5E9A512E32@eurprd03.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AS2PR03MB9076.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 478c89f0-9085-4efa-de4d-08df51148410
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 08:07:46.6527
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: xTTvmSbGeAeHXaS3vKZ1pWhvAAWi6Stu/xblCs4qbLOh9Fzg3LBbtfPqlk/rwaN46NJe0kZVhdOwQfqn0Q3fNg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAWPR03MB9215
X-purgate-ID: tlsNG-720697/1796285269-331926C6-6FA86022/0/0
X-purgate-type: clean
X-purgate-size: 2086
X-Spam-Status: No, score=-20.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVGh1IERlYyAzLCAyMDI2IGF0IDk6MzYgQU0gRUVULCBNaWNoYWwgT3J6ZWwgd3JvdGU6DQo+
IFBWIHNoaW0gY2FsbHMgY3B1X3VwX2hlbHBlcigpIGFuZCBjcHVfZG93bl9oZWxwZXIoKSBmcm9t
DQo+IHB2X3NoaW1fY3B1X3t1cCxkb3dufSgpLiBTaW5jZSBjb21taXQgZThiMzRkYTZhMDk4ICgi
S2NvbmZpZzogTWFrZSBjcHUNCj4gaG90cGx1ZyBjb25maWd1cmFibGUiKSwgdGhlc2UgaGVscGVy
cyBhcmUgb25seSBidWlsdCB3aXRoDQo+IENPTkZJR19DUFVfT05MSU5FX09GRkxJTkUuIFdpdGgg
dGhpcyBvcHRpb24gZGlzYWJsZWQgYW5kIFBWX1NISU0gZW5hYmxlZA0KPiB0aGUgYnVpbGQgZmFp
bHMgYXQgbGluayB0aW1lOg0KPg0KPiAgIHNoaW0uYzo4NjY6IHVuZGVmaW5lZCByZWZlcmVuY2Ug
dG8gYGNwdV91cF9oZWxwZXInDQo+ICAgc2hpbS5jOjg5OTogdW5kZWZpbmVkIHJlZmVyZW5jZSB0
byBgY3B1X2Rvd25faGVscGVyJw0KPg0KPiBNYWtlIFBWX1NISU0gZGVwZW5kIG9uIENQVV9PTkxJ
TkVfT0ZGTElORS4NCj4NCj4gRml4ZXM6IGU4YjM0ZGE2YTA5OCAoIktjb25maWc6IE1ha2UgY3B1
IGhvdHBsdWcgY29uZmlndXJhYmxlIikNCj4gU2lnbmVkLW9mZi1ieTogTWljaGFsIE9yemVsIDxt
aWNoYWwub3J6ZWxAYW1kLmNvbT4NCj4gLS0tDQo+IEkgZm91bmQgdGhpcyBpc3N1ZSB3aGVuIHJl
LXJ1bm5pbmcgdGhlIGZhaWxlZCBqb2JzIG9uIGEgcmVjZW50IFN0ZWZhbm8gcHVzaDoNCj4gSGVy
ZSwgdGhlIHJhbmRjb25maWcgam9iIGZhaWxlZDoNCj4gaHR0cHM6Ly9naXRsYWIuY29tL3hlbi1w
cm9qZWN0L2hhcmR3YXJlL3hlbi8tL2pvYnMvMTg1OTEzODkzNTMNCj4gLS0tDQo+ICB4ZW4vYXJj
aC94ODYvS2NvbmZpZyB8IDIgKy0NCj4gIDEgZmlsZSBjaGFuZ2VkLCAxIGluc2VydGlvbigrKSwg
MSBkZWxldGlvbigtKQ0KPg0KPiBkaWZmIC0tZ2l0IGEveGVuL2FyY2gveDg2L0tjb25maWcgYi94
ZW4vYXJjaC94ODYvS2NvbmZpZw0KPiBpbmRleCA2YjU1NjIxNzNiZWQuLjg2OGZhYjE2YzJjZSAx
MDA2NDQNCj4gLS0tIGEveGVuL2FyY2gveDg2L0tjb25maWcNCj4gKysrIGIveGVuL2FyY2gveDg2
L0tjb25maWcNCj4gQEAgLTI5MSw3ICsyOTEsNyBAQCBjb25maWcgUFZIX0dVRVNUDQo+ICBjb25m
aWcgUFZfU0hJTQ0KPiAgCWRlZl9ib29sIHkNCj4gIAlwcm9tcHQgIlBWIFNoaW0iDQo+IC0JZGVw
ZW5kcyBvbiBQViAmJiBYRU5fR1VFU1QNCj4gKwlkZXBlbmRzIG9uIFBWICYmIFhFTl9HVUVTVCAm
JiBDUFVfT05MSU5FX09GRkxJTkUNCj4gIAloZWxwDQo+ICAJICBCdWlsZCBYZW4gd2l0aCBhIG1v
ZGUgd2hpY2ggYWN0cyBhcyBhIHNoaW0gdG8gYWxsb3cgUFYgZ3Vlc3QgdG8gcnVuDQo+ICAJICBp
biBhbiBIVk0vUFZIIGNvbnRhaW5lci4gVGhpcyBtb2RlIGNhbiBvbmx5IGJlIGVuYWJsZWQgd2l0
aCBjb21tYW5kDQoNCg0KVGhhbmtzIGZvciBjYXRjaGluZyB0aGlzLg0KUmV2aWV3ZWQtYnk6IE15
a3l0YSBQb3R1cmFpIDxteWt5dGFfcG90dXJhaUBlcGFtLmNvbT4NCg==

