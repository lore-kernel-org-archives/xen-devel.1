Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78D19606A31F
	for <xen-devel@archiver.kernel.org>; Thu, 31 Dec 2026 14:56:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=oD7nwPbj
Received: from list by lists.xenproject.org with outflank-mailman.1553668.1724921 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xjHZC-0004UR-FO; Thu, 31 Dec 2026 14:55:46 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1553668.1724921; Thu, 31 Dec 2026 14:55:46 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xjHZC-0004UK-9R; Thu, 31 Dec 2026 14:55:46 +0000
Received: by outflank-mailman (input) for mailman id 1553668;
 Thu, 31 Dec 2026 14:55:45 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <taka@valinux.co.jp>) id 1xjHZA-0004UD-M5
 for xen-devel@lists.xenproject.org; Thu, 31 Dec 2026 14:55:45 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xjHZA-00C7Rs-2p
 for xen-devel@lists.xenproject.org; Thu, 31 Dec 2026 15:55:44 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b366cda-e002-0a2a0a5209dd-0a2a450c911a-24
 for <xen-devel@lists.xenproject.org>; Thu, 31 Dec 2026 15:55:43 +0100
Received: from [52.101.228.104]
 (helo=OS0P286CU011.outbound.protection.outlook.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b366cea-f479-0a2a450c0019-3465e4685f7b-3
 for <xen-devel@lists.xenproject.org>; Thu, 31 Dec 2026 15:55:40 +0100
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:458::18)
 by TYCP286MB2958.JPNP286.PROD.OUTLOOK.COM (2603:1096:400:309::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.10; Thu, 31 Dec
 2026 14:55:35 +0000
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6]) by OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6%4]) with mapi id 15.21.0779.008; Thu, 31 Dec 2026
 14:55:35 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=valinux.co.jp header.i="@valinux.co.jp" header.h="From:Date:Subject:Message-ID:Content-Type:MIME-Version:x-ms-exchange-senderadcheck"
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MBvwVFmaRBp6NAk31ZwWFj960M8G+dwDVN/bm4S6Q4s8XFamG0L7dtmodDhnuxx5GCczNpRuACsW5/rjHVRGpRnOgRx2bBtI/2HsOPbhLFUQdrm/JCW6YYdNpVGvvlAOrkLIJjUfP/aKs3SD/AoGHjLezXDSpduK9EDE0JXdQzhGK81txmEZVO18hHciv4dCpXO43tSpr7sqczU/XNz0thH+xOTu8/Pe6nkdA0mU7ZbqPGzp5v9tC5+IjljtdZgBgRr5LcyBzlz0mwZsMVAjoHGPl9YzSrJQ4X+V+GW5S/ZQwavoQFRZBVOgYxplxYXwjakA6quO8qeLSy1oTWOF9w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/7QiVdFa2YpaPmUaWIkAxHPwgxv40yL9lbSYv1ITYPw=;
 b=V4nJXXp/zpg0ntbpjOALmo5qtSAnq2pfWZSz76HOiji+eTIsy1/jORKJu9AOUW8aFz9Ye95gvsDYW47rQKsIcfCHiYb9YGJwax7kMAqjlJb1KR1FBHWDQRvSjntABaQEreUhC+GBG6bvj61jRZd/U6MJudhVsuSxXv2Euu+r3sK0rn3Wb49VealRUMMV+5oxBwCjLHc29nQPreDKEl17I0bvdxxRg7q8p3gUbe/Rdxaog06Shav3+mI2U+7fWEcafzcEQUiByff4SUoLgWWtgvEVjGZJ18Zqz5sWsdOLv4zkgD4hF6swatgSlq5xkrENiBiUqCY5mc/mENp2eSJs4w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/7QiVdFa2YpaPmUaWIkAxHPwgxv40yL9lbSYv1ITYPw=;
 b=oD7nwPbjOZ8Vv3xW/ke2ifXARnI8nwp2eb9I7gPilz8A+qkRTcTvkNfhXTQdXOwUoDJAAA+7S0Ho+f9dNgX+YhMMtCDCU/flyWLvQ9DeT4iTRX0GN8iuuc+MthqX3+tL7xv7uuxCvmGBrZ0MGub3LpcN0wyLTyhwqP5TT1KqeD8=
From: Hirokazu Takahashi <taka@valinux.co.jp>
To: Jan Beulich <jbeulich@aol.com>
CC: "michal.orzel@amd.com" <michal.orzel@amd.com>, Andrew Cooper
	<andrew.cooper3@citrix.com>, Anthony PERARD <anthony.perard@vates.tech>,
	Julien Grall <julien@xen.org>, =?utf-8?B?Um9nZXIgUGF1IE1vbm7DqQ==?=
	<roger.pau@amd.com>, Stefano Stabellini <sstabellini@kernel.org>,
	"xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
Subject: RE: [PATCH v4 04/30] xen/xvmalloc: Extend xvmalloc_array() to support
 3D arrays
Thread-Topic: [PATCH v4 04/30] xen/xvmalloc: Extend xvmalloc_array() to
 support 3D arrays
Thread-Index: AQHdkT1yGpadZHxLr0GlOFe+/BFC0LdqbTmAgAv8saCAAHEDAIAAYNqw
Date: Thu, 31 Dec 2026 14:55:34 +0000
Message-ID:
 <OS9P286MB7222DC0D5A4EC7ADAE2DFB79822FA@OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM>
References: <20261221112107.338468-1-taka@valinux.co.jp>
 <20261221112107.338468-5-taka@valinux.co.jp>
 <b281e603-700f-48ec-927c-2bbb693cf94b@aol.com>
 <OS9P286MB72220BB6EFBBBCCE5B651453822FA@OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM>
 <1c1e20e3-f05e-4c0f-9afc-ba28ad0ebe3f@aol.com>
In-Reply-To: <1c1e20e3-f05e-4c0f-9afc-ba28ad0ebe3f@aol.com>
Accept-Language: ja-JP, en-US
Content-Language: ja-JP
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: OS9P286MB7222:EE_|TYCP286MB2958:EE_
x-ms-office365-filtering-correlation-id: 871d6833-0764-442f-05a8-08df674e1fe6
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|261223233116899003|23010399003|366016|376014|1800799024|56012099006|4143699003|261009223027099003|38070700021|22082099003|18002099003|261022105027099003|261028144727099003|261026140227099003|261026121527099003|10067099003;
x-microsoft-antispam-message-info:
 XlGVd7l4AUt6jPWRFicn++z/Y5xUuQMPvcdpaZq2nz68YC6xAnHSvruNm2xw0wLUDakDteOtD0zdC4a0qLURRggux5DKg40SByywAFIVNXJtJPnntXWXIde6OKuxbeh8wvOV5df6Q1sxN5slXjaLh4VEjCaEFQU1IVDEJY8vqk3EORRK8hf6hp757OTcRYWarl1eSfCgBvmsA8K6dJPRpa/7dCKVL7RLODXG5kb4gWBS9MoE8o7qfjx/xkbDYFhEVl46Fqn2SUuHYOycGn8ZTmEIO2d/G8bDwrA79XnGHS5npQQuU4W/Azou4BdtikS8f6MPYuMhzWdX7J0v/e3kefTdJkjsfGs8nS3NO4+qvV75i1N6cDpG2emF1pd8hQ7hs73oMckmJyykSQkt+DrTVYgzCPiCUBjX9vVcPWrTjI3IhBDcuW7hz42R+iO1yacGep1u8g4sTclZ/SvUGIxR+WLGJnIvJiGJelPzQUlFu7HSCpH0jnL42RPlf9wSLYRBWLCsUe7uXv/S6+EmJNmPLrUh6neUFP6iMsZeoWTnV0Jpk0CfqtALgpGsQn69XzSAWsDQTys59ygn1KOUldlb2rhi3N2B7R7X4J7pU5NkLP1LEVbn23deypb4ZzZ+AA5LkHWPWIoE/wXe6Je1dq/epmsMKgj82UekVDZG/IdsN3fiFOBO60pUcz25qnFH5dqiJnh7PECdsoALMj8F7JjE3KLRbIyKOPMWUcy2eMXOBNE=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:ja;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(23010399003)(366016)(376014)(1800799024)(56012099006)(4143699003)(261009223027099003)(38070700021)(22082099003)(18002099003)(261022105027099003)(261028144727099003)(261026140227099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?MmRjQXJKL3BxaHd2VFg3bnZJZW8xZnNidTBOSHNVaWdya1V5WkpENXF2RGdU?=
 =?utf-8?B?NlQzSjFhakhFS2NkM3p5b3FwV3B5VDBMc1hXeXNFVDdYMTBRZW9qeDNuWFY1?=
 =?utf-8?B?OXg4RS8rZ08yYUlOQlhPK0IyaVVzUlNCdDJrdS82b0tvU0orOHZWT2RMYUFu?=
 =?utf-8?B?NlhSS0lUNlB4NGZXSHZFbjJVd1g5MTJuRklXVnNTQmszRWNpa0pBVGFqQ25L?=
 =?utf-8?B?V2FWWlJFcTJVTWRkNmJYQkZ5a3pRVG1CZGJOVEpxM2pJZW10YW9iU1o2WEF3?=
 =?utf-8?B?VitWN2VINkVQVEUxN3o5MThJU3ZIUFIxeGFmOGthRU9yc3IwYmhpS2xKeERx?=
 =?utf-8?B?K25EbCt0NUdTbEpHbzdjeU9QTlZXbG80RUIzWGZzYktWWlF1WGx6aDRIdWl4?=
 =?utf-8?B?NG02OUpLVUJDNk1uZFlkSFlFb082cHdHcGVPV3NTQjlMekxySTdTUklxelEv?=
 =?utf-8?B?djQwTzltY0dkV0ZXUGgwYjN2NkpLcEdSbzB1NnZaU2xBeGpOL1BDWS9MLzBH?=
 =?utf-8?B?NnhhRFU2VVIyNkY5TWFzK2ZZSHVZZVJrWHJSYWVoRWlPaVNXOW9xTWFWUTBo?=
 =?utf-8?B?bUIzeGw3Z3RQaFJHOUdsc2JWQzhJNFY0bUJxeU56cDlGeDlsOHlYd1lEZmhh?=
 =?utf-8?B?QXRmdW9IVzFWNG5BVVNMY01TV3M5MUNmaUEwSzdrY2NaaWY3N25NZkEwV09T?=
 =?utf-8?B?bjRQb250QlZkVlJFZDlDVkZ3VHJTcXZ4eGxteElac3d4aHZTRzlIUjdIdXIr?=
 =?utf-8?B?T2Z0QzQvbCtLWlVNVGNqQVA1K2dEYlVZRjNmb3V3SlFib2lnMHpEMmxNVUFS?=
 =?utf-8?B?UTJ2ei9OQVdUT254K0Roczdta01aMzdMZS9GZThERVBrVjNVWmdZK0VsdURJ?=
 =?utf-8?B?aFNzSlVJQVg1ZFBOK0tQKyt5Nm1URk1BbjA4TjJkaXpUc3lDOC9DWHRZZ1NT?=
 =?utf-8?B?ZEJTUllDMmxLQUlnTFpDOU1aTGc1ZWF2czJxUE52cnJreklQRWwyNyttMXQz?=
 =?utf-8?B?RXVrblF0RThEQTFBRWxYMSthdWNlU1hqaEM1ZVEvQU94S0pVZnFkODd6YmZS?=
 =?utf-8?B?QnZDcTFVTHlEQ3o1a21NWWw1ejVPd1p5UGd2TDcvL1M0djlaL1QzN3lVNldG?=
 =?utf-8?B?L3llUTF3QWlOQ2tmRXJ2RFkrQzFzV2M4cUJwOHpVOGJTeXlDNDBmcmhOaTJC?=
 =?utf-8?B?aWI2Q3lCYTc4RlZnYmNRUDBMaU1UM3pOdFMraHNBUm1jMnNYL3E1M0ZLV0dl?=
 =?utf-8?B?dk43cyt2dXhhMERCYkFYZ0x0cG41TXRqT2NhckwvZGgxWERtZVFDelZCajBU?=
 =?utf-8?B?bEZVczc4K2dMcjFTK0pYOW8vcXllVGhTSUQzVENNTUFuNWQzNWxYWkZDT2tz?=
 =?utf-8?B?b2pISHMwaGJBSHpndXJpNFhaVkl4YVR3T0huazFyb1FBNjJjNElnZGlmdnVK?=
 =?utf-8?B?TEdrdVkvaFd4Q3RtL0hjTTZJSm5DQWltaDRCSUIyOHhpVkluNkMwL0tlcmRh?=
 =?utf-8?B?VWhDeVpVeDdubnZNcS9HK0dXRHVVTVhPTFl4eGE1NGwwRlo5bWtvbFlpQjZ4?=
 =?utf-8?B?cXF0RUxaejBZY2NGUy9ZZnh6Vmd2Y1o0M2UyTkJpZWZQSWg2SzFLdFR6aVM2?=
 =?utf-8?B?WUx5QXpxdlF6V1JGNjduTE15eVpaT1JYNEpmNStQMU5EKzJGa0lWT1BkbFFO?=
 =?utf-8?B?cjFkdldUZGN6S0VURVhMVEFBanJmVk9Za1ZiM1UwaitWY3hZZnZSSHhOZHZz?=
 =?utf-8?B?U1NEbzFXOXRlK1dOVjh1d3JlQzY5SzdyNm5UN0Y1djVVV1hKUWg3RXJ5SzNN?=
 =?utf-8?B?V0ZvR3lBeGpZdHZhUlptRWRqNU1QODFHbVZ5U1JSYytjbStqQ2RsOUN0Qy9E?=
 =?utf-8?B?cFNhVks0Rm4yVE5ycURxWEF2aGVWVGhQNkNUMCt4eUlUcVJSVWFNOE5HRDhz?=
 =?utf-8?B?bk9NUkVvd0ExTUdnQjl3L1U1cmRYL3lNMUlDb1Fvb1BqMm9PcXZoMnF1L3hE?=
 =?utf-8?B?OXYxVUFRSk96SVJNbVlZaHROSmgwckFQbUlSWHhuZ0NCWkVhSTZaTjJVSU5h?=
 =?utf-8?B?a1ErckNUbEhTSENrTHlOdjJub0lsbWNLZHVmZFc5b0Fqak4wd2ZRcFEwaVFM?=
 =?utf-8?B?eE4wWWo2M0FYSk1IbDdmRzZxY3ZOQ2owQ0JybEVzYjFBUzRRZzNuR1ppSGtq?=
 =?utf-8?B?OVR3TDlFeEJRZVJBakFXdW5iNXdpQ21LempVblhlVmlFQnI2YmR0ODlMaTdG?=
 =?utf-8?B?dUR3V1JNUXk2MEV3dFBoS3JLN3gzc0p0ZFBMY0RwT2JsVFdYa3MvQkJTTW9F?=
 =?utf-8?Q?HmXUadPmmrPkeXqpzO?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 871d6833-0764-442f-05a8-08df674e1fe6
X-MS-Exchange-CrossTenant-originalarrivaltime: 31 Dec 2026 14:55:34.9679
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: z9Xv9kOdRViRWJAirmbDLI6zoXD8G0pCFQcGwSQiCdPSYR6nHN4Z+oTjF/us/eQx0vzjyQL83UaiL1kREih1jw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCP286MB2958
X-purgate-ID: tlsNG-d25034/1798728941-5093EA5B-088A015C/0/0
X-purgate-type: clean
X-purgate-size: 3828
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgSmFuLA0KDQo+ID4+PiAtLS0gYS94ZW4vaW5jbHVkZS94ZW4veHZtYWxsb2MuaA0KPiA+Pj4g
KysrIGIveGVuL2luY2x1ZGUveGVuL3h2bWFsbG9jLmgNCj4gPj4+IEBAIC0yNyw2ICsyNywxMSBA
QA0KPiA+Pj4gICAgICB1bnNpZ25lZCBsb25nIHJlc187ICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICBcDQo+ID4+PiAgICAgIF9fYnVpbHRpbl91bXVsbF9vdmVyZmxvdyhu
MSwgbjIsICZyZXNfKSA/IFVMT05HX01BWCA6IHJlc187IFwNCj4gPj4+ICB9KQ0KPiA+Pj4gKyNk
ZWZpbmUgRElNX01VTDMobjEsIG4yLCBuMykNCj4gPj4gKHsgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgIFwNCj4gPj4+ICsgICAgdW5zaWduZWQgbG9uZyByZXMxXywgcmVz
Ml87DQo+ID4+IFwNCj4gPj4+ICsgICAgKF9fYnVpbHRpbl91bXVsbF9vdmVyZmxvdyhuMSwgbjIs
ICZyZXMxXykgfHwgXA0KPiA+Pj4gKyAgICAgX19idWlsdGluX3VtdWxsX292ZXJmbG93KHJlczFf
LCBuMywgJnJlczJfKSkgPyBVTE9OR19NQVggOiByZXMyXzsNCj4gPj4gXA0KPiA+Pj4gK30pDQo+
ID4+PiAgI2RlZmluZSBESU1fTVVMXyhuLCBudW1zLi4uKSBESU1fTVVMIyNuKG51bXMpDQo+ID4+
PiAgI2RlZmluZSBESU1fTVVMKG4sIG51bXMuLi4pIERJTV9NVUxfKG4sICMjIG51bXMpDQo+ID4+
IEJldHRlciAobGVzcyBvcGVuLWNvZGluZyBhbmQgbW9yZSBjb21wYWN0KQ0KPiA+Pg0KPiA+PiAj
ZGVmaW5lIERJTV9NVUwzKG4xLCBuMiwgbjMpICh7ICAgICAgICAgICAgIFwNCj4gPj4gICAgICB1
bnNpZ25lZCBsb25nIHJlc18gPSBESU1fTVVMMihuMSwgbjIpOyBcDQo+ID4+ICAgICAgRElNX01V
TDIocmVzXywgbjMpOyAgICAgICAgICAgICAgICAgICAgXA0KPiA+PiB9KQ0KPiA+Pg0KPiA+PiA/
IFRoZSB8fCB5b3UgdXNlIGF2b2lkcyB0aGUgMm5kIG11bHRpcGxpY2F0aW9uIGluIGNhc2UgdGhl
IGZpcnN0IG9uZQ0KPiA+PiBvdmVyZmxvd2VkLCB5ZXMsIGJ1dCBJIGRvbid0IHRoaW5rIHdlIG5l
ZWQgdG8gb3B0aW1pemUgZm9yIHRoZSBvdmVyZmxvdw0KPiA+PiBjYXNlLg0KPiA+DQo+ID4gSXQg
c2VlbXMgdGhlIG5ldyBvbmUgZG9lc24ndCB3b3JrIHdlbGwuDQo+IA0KPiBZZXMsIGJ1dCBkaWQg
eW91ICh0cnkgdG8pIGZpZ3VyZSBvdXQgd2h5PyBUaGUgY29tcGlsZXIgdG9sZCBtZSByaWdodA0K
PiBhd2F5IHdoZW4gdHJ5aW5nIGl0IG91dC4gUGxlYXNlIHJldHJ5IHdpdGgNCg0KSSBzZWUsIHNv
IHRoZSBzZWNvbmQgRElNX01VTDIgc2hhZG93cyB0aGUgb3V0ZXIgcmVzXyBhbmQgdXNlcyBpdHMg
b3duDQpsb2NhbCByZXNfIGluc3RlYWQuDQoNCj4gI2RlZmluZSBESU1fTVVMMyhuMSwgbjIsIG4z
KSAoeyAgICAgICAgICAgIFwNCj4gICAgICB1bnNpZ25lZCBsb25nIHIzXyA9IERJTV9NVUwyKG4x
LCBuMik7IFwNCj4gICAgICBESU1fTVVMMihyM18sIG4zKTsgICAgICAgICAgICAgICAgICAgIFwN
Cj4gfSkNCg0KVGhpcyB3b3JrcyBwZXJmZWN0Og0KDQoweGMgPSBESU1fTVVMMygweDIsIDB4Miwg
MHgzKQ0KMHhmZmZmZmZmZmZmZmZmZmZmID0gRElNX01VTDMoMHhmZmZmZmZmZmZmZmZmZmZmLCAw
eDIsIDB4MSkNCjB4ZmZmZmZmZmZmZmZmZmZmZiA9IERJTV9NVUwzKDB4ZmZmZmZmZmZmZmZmZmZm
ZSwgMHgyLCAweDEpDQoweGZmZmZmZmZmZmZmZmZmZmYgPSBESU1fTVVMMygweDgwMDAwMDAwMDAw
MDAwMDAsIDB4MiwgMHgxKQ0KMHhmZmZmZmZmZmZmZmZmZmZlID0gRElNX01VTDMoMHg3ZmZmZmZm
ZmZmZmZmZmZmLCAweDIsIDB4MSkNCg0KPiA+IDB4YyA9IERJTV9NVUwzKDB4MiwgMHgyLCAweDMp
DQo+ID4gMHhmZmZmZmZmZmZmZmZmZmZlID0gRElNX01VTDMoMHhmZmZmZmZmZmZmZmZmZmZmLCAw
eDIsIDB4MSkNCj4gPiAweGZmZmZmZmZmZmZmZmZmZmMgPSBESU1fTVVMMygweGZmZmZmZmZmZmZm
ZmZmZmUsIDB4MiwgMHgxKQ0KPiA+IDB4MCA9IERJTV9NVUwzKDB4ODAwMDAwMDAwMDAwMDAwMCwg
MHgyLCAweDEpDQo+ID4gMHhmZmZmZmZmZmZmZmZmZmZlID0gRElNX01VTDMoMHg3ZmZmZmZmZmZm
ZmZmZmZmLCAweDIsIDB4MSkNCj4gPg0KPiA+IFRoZSBvbGQgb25lIGdvZXMgbGlrZToNCj4gPg0K
PiA+IDB4YyA9IERJTV9NVUwzKDB4MiwgMHgyLCAweDMpDQo+ID4gMHhmZmZmZmZmZmZmZmZmZmZm
ID0gRElNX01VTDMoMHhmZmZmZmZmZmZmZmZmZmZmLCAweDIsIDB4MSkNCj4gPiAweGZmZmZmZmZm
ZmZmZmZmZmYgPSBESU1fTVVMMygweGZmZmZmZmZmZmZmZmZmZmUsIDB4MiwgMHgxKQ0KPiA+IDB4
ZmZmZmZmZmZmZmZmZmZmZiA9IERJTV9NVUwzKDB4ODAwMDAwMDAwMDAwMDAwMCwgMHgyLCAweDEp
DQo+ID4gMHhmZmZmZmZmZmZmZmZmZmZlID0gRElNX01VTDMoMHg3ZmZmZmZmZmZmZmZmZmZmLCAw
eDIsIDB4MSkNCj4gQW5kIGFmYWljdCB0aGUgb2xkIG9uZSB3aWxsIGdvIHdyb25nIHdoZW4gdGhl
IGZpcnN0IG11bHRpcGxpY2F0aW9uDQo+IG92ZXJmbG93cywgYnV0IG4zIGlzIHplcm8uDQoNCkNv
bXBhcmluZyB0aGUgb3JpZ2luYWwgRElNX01VTDMgYWdhaW5zdCB5b3VyIG5ldyBESU1fTVVMMzoN
Cg0KICBvcmlnaW5hbCBESU1fTVVMMzogMHhmZmZmZmZmZmZmZmZmZmZmID0gRElNX01VTDMoMHhm
ZmZmZmZmZmZmZmZmZmZmLCAweDIsIDB4MCkNCiAgbmV3IERJTV9NVUwzOiAgICAgIDB4MCAgICAg
ICA9IERJTV9NVUwzKDB4ZmZmZmZmZmZmZmZmZmZmZiwgMHgyLCAweDApDQoNCk9rYXksIEkgd2ls
bCBjaG9vc2UgeW91ciBhcHByb2FjaC4NCg0KVGhhbmsgeW91LA0KSGlyb2thenUgVGFrYWhhc2hp
Lg0K

