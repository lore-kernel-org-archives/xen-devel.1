Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBFC3606A31A
	for <xen-devel@archiver.kernel.org>; Tue,  1 Dec 2026 02:34:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=al6AsBml
Received: from list by lists.xenproject.org with outflank-mailman.1508192.1701148 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYDgd-00051b-VK; Tue, 01 Dec 2026 02:33:43 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1508192.1701148; Tue, 01 Dec 2026 02:33:43 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYDgd-00051L-PU; Tue, 01 Dec 2026 02:33:43 +0000
Received: by outflank-mailman (input) for mailman id 1508192;
 Tue, 01 Dec 2026 02:33:42 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Volodymyr_Babchuk@epam.com>) id 1xYDgc-00051F-KK
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 02:33:42 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYDgb-00CMOv-AT
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 03:33:41 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Volodymyr_Babchuk@epam.com>)
 id 6b0e31c6-e002-0a2a0a5209dd-0a2a4503aaa0-6
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 03:33:41 +0100
Received: from [40.107.130.78]
 (helo=MRWPR03CU001.outbound.protection.outlook.com)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Volodymyr_Babchuk@epam.com>)
 id 6b0e3204-fae8-0a2a45030019-286b824e5dec-3
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 03:33:40 +0100
Received: from GV1PR03MB788477.eurprd03.prod.outlook.com
 (2603:10a6:150:805::10) by BR0PR03MB766988.eurprd03.prod.outlook.com
 (2603:10a6:2c8:52::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 02:33:38 +0000
Received: from GV1PR03MB788477.eurprd03.prod.outlook.com
 ([fe80::c759:686b:939a:1544]) by GV1PR03MB788477.eurprd03.prod.outlook.com
 ([fe80::c759:686b:939a:1544%4]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 02:33:37 +0000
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
 b=YY8DKmyLciHywTXUpow6bR6ve37XW6QQXMeLZE/Ut0Pcn1tkoMg3+q7X13vtKfS25gzYKOo2qU+NM7eqqfANxc4uMSJb9V5SFdsevzA+anMQVbN1aBsq5wMtbWQSziPI5aw9PSzo21nA0gsbLmbuv9/+JgdHoRc0E5o6z+cFqMufsW/yDUf+kSA/XISbvPFP2vxZYGDiQ51++EOlbNdMYNqOs6htaTK/HuWK3sWAAzTOJnquElxLhNWRuDnuc+1/Hv6bo96gTM/D8p5AdC6kOpQ5nkRmBbK6+kEcA3qKAEx4XglQeE0KTe9e0KeaPQEcpRnz6mIth4HPnCFqgVwlYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=AhHMcVO26NiQbvSqYw2KnZxDnVgwcnP5m7QXJ38C2AE=;
 b=wyEBlwNOsb4Vxor5T3rya3TCPhhWlnPCaWlfyKnY8S71QkjCN+HAazriUSCh68vgiaPUEGFbCPAUTcIjoiq1y/Mfu631S9KBnFScapB3OhvcedlRu/+PlYnhmNRI1ZC8GtFqrlChppttnXS/fTJv/uYEczqlmt48Xdij8SVbLGQq4neCZi2EVkT4M/RoIDAPlEO+C3I8y1LwI3Pv+cJbhUiSpV9jqJlUP39mnLqWoixGfyuu7GWXi7U2FH95k9awlm55J79FeWImJsOStOIs3ctesIT/ZwwD5bB1Zb2iJPyRdTfF0JH8xcsp49RDZIp+d8VjTqT5t39iHNjo1V/N3A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=AhHMcVO26NiQbvSqYw2KnZxDnVgwcnP5m7QXJ38C2AE=;
 b=al6AsBml/6MaeWMYF2eEy2oCGya649EqrmteEaiUlAA+9kPs0Y0tXMvJczmUxLD9Ogtjqx1Owf3nr2ggl7xEWE9gNypCQr/IOZuE1eSA6B/jZ2LzT8ExrWydvuV8aHl570i5pav3lVc1bXCvxaaK1sE1kXarZ7l5wsP2efIaGRm2WQOt1FnQuEQQwSFdTNpT2bp4iJwXOUu7AXop3cUyFi2jqb8QkSWfM38gKHzgmgNKLE1eOUGI4a7gUKOoIm0Seu6x76vSZVO65pAKYlL6OhC28cH847fpBEcgPtcn9EiBBaDHE8PYmmXWSUzaEtHf8QdpxADNZjMIwPDoJNzdjQ==
From: Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
To: Mykola Kvach <xakep.amatop@gmail.com>
CC: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, Mykola
 Kvach <Mykola_Kvach@epam.com>, Stefano Stabellini <sstabellini@kernel.org>,
	Julien Grall <julien@xen.org>, Bertrand Marquis <bertrand.marquis@arm.com>,
	Michal Orzel <michal.orzel@amd.com>
Subject: Re: [PATCH] xen/arm: ignore spurious interrupts from virtual timer
Thread-Topic: [PATCH] xen/arm: ignore spurious interrupts from virtual timer
Thread-Index: AQHcg8L61r6IVaPM4E6wvO4vDF9m+LdJcTGA
Date: Tue, 1 Dec 2026 02:33:36 +0000
Message-ID: <87cxrlivb6.fsf@epam.com>
References:
 <436a0405a9482dadce7f7cdb1e9721ee461f26a7.1768219676.git.mykola_kvach@epam.com>
In-Reply-To:
 <436a0405a9482dadce7f7cdb1e9721ee461f26a7.1768219676.git.mykola_kvach@epam.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
user-agent: mu4e 1.14.4; emacs 31.1
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: GV1PR03MB788477:EE_|BR0PR03MB766988:EE_
x-ms-office365-filtering-correlation-id: 3afbc3fb-8014-4a17-f3fc-08df4f5380ba
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|42112799006|366016|1800799024|23010399003|11063799006|6133799003|261009223027099003|22082099003|18002099003|3023799007|56012099006|10067099003|261028144727099003|261026121527099003|261026140227099003|261022105027099003|261022075727099003|261102123227099003|261021123027099003|261021121427099003|38070700021;
x-microsoft-antispam-message-info:
 FvGCOwyaG1LySLtVmijSBUSfauSbHwP6m65vUhsGKIctW4ZZMIrgjbyixNbnKoJzks/naIDTzKWpH40FHz0pYsG1lP44G2qRV2R07q9DucJ7QmtgktQpDsTqHK8DEw2wrwC3KE5P55sV4+RLj8AQ5P9ZWN3YCEgA+GAWa/VgQk2zyQCLqN8Pd+9vQFlBvUNJeIFh4riHB3H7T+62qnz+mNYkCDDdva7E09kDRpLGHUSu8TY94FZWhvyPdaTzkbsLlYe0G344ZzB/Dfi0yFQ35/t9ByFoW1BFoAF2HUNy4VsvwkmwOqQpBo36RfPJqFmgHIxJU9smR6lk2dBL89SpAgXcCYDG0qPJZNc4iA1Aw4huxSmBdpR5+VRAwqCb+GchbGabvJ0aBb01kxqRsrAUn5Y/0DCvVYUCM8OYa9owTmJ8e57bkC3uP8pS/nXHoPGB/llx6zwsg6X3dVd6GHn2DUZB6sXnKoDbLL/vIOQbL1dHrvZFyKk4q0KUWHnwazd0tjw6zOVtVi5ccVFIICuRA/5TcYZ801n5I0i+JdQMGvOg6GjbuwakMn4gpbrs3HVay0ziLDOrCU6YlTEkANWJ74zDvVOUnUSN/rn4jB8v2Td//F0ePn4OIIo9WXwtb5xGm57yRfB2FYFsJbRVNO/yt5Fr2rcAslG7UxUADgPYRb360laTsFR56aQ4Ik1rUieRLAgkGwbNd4wFP3S1WbwqR4MpKySvXxZhUTnaBeiyV90=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:GV1PR03MB788477.eurprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(42112799006)(366016)(1800799024)(23010399003)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(3023799007)(56012099006)(10067099003)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003)(261022075727099003)(261102123227099003)(261021123027099003)(261021121427099003)(38070700021);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?ZVc3bGFtOFpMZU9HOHBNdm13MExENTFwdy9pNlNlWm5SM0U0djBJVGZXeWRJ?=
 =?utf-8?B?V2Y3elJJcWY2N2lPSklmbUVDUXdtbFhVQ2psT1lqeS9XVHlhMGxLbUYzMVFq?=
 =?utf-8?B?blZaT0crWjZ5VnZ1Q0dzcGhCUXIyUWJkTDIweDlYM3czRnNhOVdYbHhnbzBV?=
 =?utf-8?B?WCs2bUpaOGl5UVZadURZMFRRMjJ2Uk1kMUNuS3BuU2tzYjBMMTZoUFdweEhV?=
 =?utf-8?B?UlF6MHF1S2JQUzVSOXR6NHYxOXdtdW5GVGlzK3pnTHp6SGp4T0VUR1dpeHZn?=
 =?utf-8?B?ZkxybnQxeFBSaERTZUtNNm85eDZBKysycExaVnpnUDN3QjN3WEZ0M01MdXF3?=
 =?utf-8?B?dnhybkFEU0x2MXNPOU9qWGtnT1hRdWRpZkxROENtL2Q2M2xCUm9nYzZoaFor?=
 =?utf-8?B?c3NZQ25SWHFVRGdhcU1NNHg2T0pSY2NlSmlyQzNYalIyanRkcm5LdDhjUmlK?=
 =?utf-8?B?dFFib2V1Zkx0NHlkaktEb28yUFc3amNSUExzZ0Z4dmkrOThhTlFpSUthUk1r?=
 =?utf-8?B?TDVNOHZYMWVZNGp0cnMxWTRaWW5zSzBoM09scVJYWm03RTFGY2VMY0tBSHpJ?=
 =?utf-8?B?YzlTbWV4Q3pSREpZQUJpUHozRzRDWUg1aUY3OXlEcldjY0hTYWVqSzNQclZp?=
 =?utf-8?B?eFFlbHpPeWpXNmxCQlduZ3FnR1ZMZThMVk13b0RreTlHWmlkOEFEWStXZlBr?=
 =?utf-8?B?K1FsOHZzd2h4cWdKK0p0cXlIZTQyWC9SblJjeHlhM2ZTenJRTnBkK01wZTlj?=
 =?utf-8?B?alNBM01NTHQrTCt1TVhMdUxhMHkrTjFXQUdBUzAyWU9McjFKVDBEbWRNQ29Y?=
 =?utf-8?B?OWh4SDltWVMrTmNJUkduVTdkMDk4RlFqM1U1Z1g3dGQ2TE1kdXl4YmdGQW1v?=
 =?utf-8?B?MGdLMWYwUUFNRXFyc3ZxQXpsK1RnSnZQejJFNk1zbGpOS1lMamVXK3JRK3l4?=
 =?utf-8?B?YzJIaE9NM251QkF4cFlrcTdnUHBqS3ZVSmVqbTFkZGVBM3RxcldmVUF1elg4?=
 =?utf-8?B?S0hpbFk4STdMQVh3c2E1TmZnUVh2K3lGSGxpVzJvdzRWTEd2WTVrQldZaDZr?=
 =?utf-8?B?dGZ4N05uVVBBWUJVOFV0Q2YzSVp3S1RadG5STXFVcDZGY25EWHJWS0Viby9h?=
 =?utf-8?B?aEt4cGtIWDlJK0RWbkxrTjJFN1d2UmY3VHYyYUhyay9Pa2VKR3pVU1NyVENE?=
 =?utf-8?B?MlpRYzFWeXRiaGlnT0FRdFJRMWt3cUlHS3FPMzIrd2lOaldLd3BUQzZLR0o5?=
 =?utf-8?B?RUdtNW41YW91UFVqcjc5dzE0cmg1UndvOEZrMlVuZFB1V3JWOUFSMFpVaXdQ?=
 =?utf-8?B?N2FhYllLRXNpcUdKZjVISW1hYVJZSEhBYWlFdWpVYTVhZk9qTXVidml3Y24z?=
 =?utf-8?B?UldyTDZ4UEl3MHpxcXkyNnVBMmdyK3lDcFp2UUhRYk9ha2RrbmZhcXhxcFUv?=
 =?utf-8?B?ZTA0eEt2UUJIYi9ZV3pLK1ZWcjJKMlA0ZVA4MEtWbkJTRzhkOW1sOStnc0Nr?=
 =?utf-8?B?azhNSVo5dmhvR2tlM0Fobm5LUHhLSjhsTitob3BOenlZRWVOWEkyMkYyemth?=
 =?utf-8?B?MzIrZVliOFl6NWNwN1d6Wm5kcWo0bTRaRWpTc2NVTzAwdldzUGorNndQVXNQ?=
 =?utf-8?B?MnR0M2wveTlxSEloaUd4UmFXNi9OOE5qVE1jM254czVxUnVZQW1maC9hU2k4?=
 =?utf-8?B?SHp5MVR5RW05TEI1bVBXUnUrM2xudTVPeUs1LzF0NkJvdjhmZWZBd3BWVXdV?=
 =?utf-8?B?b3EwcDJkVnZsL2xEQ2puL1dYSHdzZndEMTQ2NVg3bFR2R1BiWVVDb3g3Qlcx?=
 =?utf-8?B?bk1aYjliZWxVV004M1RkZk1UOVJYMWNoWG13RXB4dWxqNU9UeENxNkphSTFV?=
 =?utf-8?B?VTBIVVMvbzNENmtTVHM4YTB5cDRMMHJqQ0lVZFNZSkNYVWZhMzZrSlFtM0Jw?=
 =?utf-8?B?YTVmdFJZKzRkNmt4c0FtVndISFNqNGExMmd6UU9jWHVXVDlENm5GNFdlNFJr?=
 =?utf-8?B?U2p4YkYwcVdVc0VCZVRGeTR3cXZYa3JoTmR2clRNUDI5OHpCcERadDBiOGY4?=
 =?utf-8?B?ZlpNcVVFV2MzOHdLQlpKZEZHUkRCQXRrRkpPemQ3RFJ5VVRWeko1dEJ5cmIz?=
 =?utf-8?B?RzJlRE9rSW5wQzZ2ZC9rUWo1TzFTSk1RcUl0QUNUbjQ4REFoY2RId3ltMVBm?=
 =?utf-8?B?YXFNWFFpT1NVQm9CRGJaYVZxS2MvWTYwR3plbk1SaGY3ZWwwVEc0UWlpSGhG?=
 =?utf-8?B?UWRkdUZ3WlBZVXh4bjNGYXJJdkFFaHVQSm13UjlhMVkvOTU4QzF3ajdieG5U?=
 =?utf-8?B?bDN4bnRuVDlKblMxVVBRV1UyNStHQytYNG5KMWtwemNJemJIY1lYTU1tM0o0?=
 =?utf-8?Q?QFQt+erVNNGZDMqc=3D?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: GV1PR03MB788477.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3afbc3fb-8014-4a17-f3fc-08df4f5380ba
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 02:33:37.0121
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 9WwuNU+zt3QyJi8IwvOS7qw9WYWhIh2c0Cm/X95/KwfH7SQXjIFA5hKmpANEYRpdTY+zkHBV9L2zTLWgP+dpkNyN/Em38YrRpTO8dl3Wz3w=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BR0PR03MB766988
X-purgate-ID: tlsNG-33051d/1796092420-7448C4E9-CE6E996C/0/0
X-purgate-type: clean
X-purgate-size: 4562
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgTXlrb2xhLA0KDQpNeWtvbGEgS3ZhY2ggPHhha2VwLmFtYXRvcEBnbWFpbC5jb20+IHdyaXRl
czoNCg0KPiBGcm9tOiBNeWtvbGEgS3ZhY2ggPG15a29sYV9rdmFjaEBlcGFtLmNvbT4NCj4NCj4g
SWYgYSBzcHVyaW91cyB2aXJ0dWFsIHRpbWVyIGludGVycnVwdCBvY2N1cnMgKGkuZS4gdGhlIGlu
dGVycnVwdCBmaXJlcw0KPiBidXQgQ05UVl9DVExfRUwwIGRvZXMgbm90IHJlcG9ydCBpdCBhcyBw
ZW5kaW5nKSwgWGVuIG1hc2tzIHRoZSB2aXJ0dWFsDQo+IHRpbWVyIGFuZCBpbmplY3RzIHRoZSB2
dGltZXIgSVJRIGludG8gdGhlIGd1ZXN0LiBGb3IgTGludXggZ3Vlc3RzLCB0aGUNCj4gdGltZXIg
aW50ZXJydXB0IGlzIHVubWFza2VkIG9ubHkgYWZ0ZXIgcHJvZ3JhbW1pbmcgYSBuZXcgQ1ZBTCB2
YWx1ZSBmcm9tDQo+IHRoZSB0aW1lciBpbnRlcnJ1cHQgaGFuZGxlci4gV2hlbiB0aGUgaW50ZXJy
dXB0IGlzIG5vdCByZXBvcnRlZCBhcw0KPiBwZW5kaW5nLCB0aGUgaGFuZGxlciBjYW4gc2tpcCB0
aGF0IHByb2dyYW1taW5nIHN0ZXAsIGxlYXZpbmcgdGhlIHRpbWVyDQo+IG1hc2tlZCBhbmQgc3Rh
bGxpbmcgdGhlIGFmZmVjdGVkIENQVS4NCj4NCj4gVGhpcyBwYXRjaCBtaXJyb3JzIHRoZSBMaW51
eCBhcm0gZ2VuZXJpYyB0aW1lciBoYW5kbGVyOiBpZiB0aGUgaW50ZXJydXB0DQo+IGZpcmVzIGJ1
dCB0aGUgcGVuZGluZyBiaXQgaXMgbm90IHNldCwgdHJlYXQgaXQgYXMgc3B1cmlvdXMgYW5kIGln
bm9yZSBpdC4NCj4NCj4gVGhpcyBpc3N1ZSBpcyByZXByb2R1Y2libGUgdW5kZXIgaGVhdnkgbG9h
ZCBvbiB0aGUgUi1DYXIgWDVIIGJvYXJkDQo+IChDb3J0ZXgtQTcyMEFFIHIwcDApLg0KPg0KPiBT
aWduZWQtb2ZmLWJ5OiBNeWtvbGEgS3ZhY2ggPG15a29sYV9rdmFjaEBlcGFtLmNvbT4NCg0KUmV2
aWV3ZWQtYnk6IFZvbG9keW15ciBCYWJjaHVrIDx2b2xvZHlteXJfYmFiY2h1a0BlcGFtLmNvbT4N
Cg0KPiAtLS0NCj4gIHhlbi9hcmNoL2FybS9pbmNsdWRlL2FzbS9wZXJmY19kZWZuLmggfCAgNyAr
KysrLS0tDQo+ICB4ZW4vYXJjaC9hcm0vdGltZS5jICAgICAgICAgICAgICAgICAgIHwgMTEgKysr
KysrKysrKy0NCj4gIDIgZmlsZXMgY2hhbmdlZCwgMTQgaW5zZXJ0aW9ucygrKSwgNCBkZWxldGlv
bnMoLSkNCj4NCj4gZGlmZiAtLWdpdCBhL3hlbi9hcmNoL2FybS9pbmNsdWRlL2FzbS9wZXJmY19k
ZWZuLmggYi94ZW4vYXJjaC9hcm0vaW5jbHVkZS9hc20vcGVyZmNfZGVmbi5oDQo+IGluZGV4IGVm
ZmQyNWI2OWUuLmY4Mzk4OWQ5NWEgMTAwNjQ0DQo+IC0tLSBhL3hlbi9hcmNoL2FybS9pbmNsdWRl
L2FzbS9wZXJmY19kZWZuLmgNCj4gKysrIGIveGVuL2FyY2gvYXJtL2luY2x1ZGUvYXNtL3BlcmZj
X2RlZm4uaA0KPiBAQCAtNjksOSArNjksMTAgQEAgUEVSRkNPVU5URVIocHBpcywgICAgICAgICAg
ICAgICAgICIjUFBJcyIpDQo+ICBQRVJGQ09VTlRFUihzcGlzLCAgICAgICAgICAgICAgICAgIiNT
UElzIikNCj4gIFBFUkZDT1VOVEVSKGd1ZXN0X2lycXMsICAgICAgICAgICAiI0dVRVNULUlSUVMi
KQ0KPiAgDQo+IC1QRVJGQ09VTlRFUihoeXBfdGltZXJfaXJxcywgICAiSHlwZXJ2aXNvciB0aW1l
ciBpbnRlcnJ1cHRzIikNCj4gLVBFUkZDT1VOVEVSKHZpcnRfdGltZXJfaXJxcywgICJWaXJ0dWFs
IHRpbWVyIGludGVycnVwdHMiKQ0KPiAtUEVSRkNPVU5URVIobWFpbnRlbmFuY2VfaXJxcywgIk1h
aW50ZW5hbmNlIGludGVycnVwdHMiKQ0KPiArUEVSRkNPVU5URVIoaHlwX3RpbWVyX2lycXMsICAg
ICAgICAgICAgICJIeXBlcnZpc29yIHRpbWVyIGludGVycnVwdHMiKQ0KPiArUEVSRkNPVU5URVIo
dmlydF90aW1lcl9pcnFzLCAgICAgICAgICAgICJWaXJ0dWFsIHRpbWVyIGludGVycnVwdHMiKQ0K
PiArUEVSRkNPVU5URVIodmlydF90aW1lcl9zcHVyaW91c19pcnFzLCAgICJWaXJ0dWFsIHRpbWVy
IHNwdXJpb3VzIGludGVycnVwdHMiKQ0KPiArUEVSRkNPVU5URVIobWFpbnRlbmFuY2VfaXJxcywg
ICAgICAgICAgICJNYWludGVuYW5jZSBpbnRlcnJ1cHRzIikNCj4gIA0KPiAgUEVSRkNPVU5URVIo
YXRvbWljc19ndWVzdCwgICAgImF0b21pY3M6IGd1ZXN0IGFjY2VzcyIpDQo+ICBQRVJGQ09VTlRF
UihhdG9taWNzX2d1ZXN0X3BhdXNlZCwgICAiYXRvbWljczogZ3Vlc3QgcGF1c2VkIikNCj4gZGlm
ZiAtLWdpdCBhL3hlbi9hcmNoL2FybS90aW1lLmMgYi94ZW4vYXJjaC9hcm0vdGltZS5jDQo+IGlu
ZGV4IGNjM2ZjZjQ3YjYuLmQxOGQ2NTY4YmIgMTAwNjQ0DQo+IC0tLSBhL3hlbi9hcmNoL2FybS90
aW1lLmMNCj4gKysrIGIveGVuL2FyY2gvYXJtL3RpbWUuYw0KPiBAQCAtMjU4LDYgKzI1OCw4IEBA
IHN0YXRpYyB2b2lkIGh0aW1lcl9pbnRlcnJ1cHQoaW50IGlycSwgdm9pZCAqZGV2X2lkKQ0KPiAg
DQo+ICBzdGF0aWMgdm9pZCB2dGltZXJfaW50ZXJydXB0KGludCBpcnEsIHZvaWQgKmRldl9pZCkN
Cj4gIHsNCj4gKyAgICByZWdpc3Rlcl90IGN0bDsNCj4gKw0KPiAgICAgIC8qDQo+ICAgICAgICog
RWRnZS10cmlnZ2VyZWQgaW50ZXJydXB0cyBjYW4gYmUgdXNlZCBmb3IgdGhlIHZpcnR1YWwgdGlt
ZXIuIEV2ZW4NCj4gICAgICAgKiBpZiB0aGUgdGltZXIgb3V0cHV0IHNpZ25hbCBpcyBtYXNrZWQg
aW4gdGhlIGNvbnRleHQgc3dpdGNoLCB0aGUNCj4gQEAgLTI3MSw5ICsyNzMsMTYgQEAgc3RhdGlj
IHZvaWQgdnRpbWVyX2ludGVycnVwdChpbnQgaXJxLCB2b2lkICpkZXZfaWQpDQo+ICAgICAgaWYg
KCB1bmxpa2VseShpc19pZGxlX3ZjcHUoY3VycmVudCkpICkNCj4gICAgICAgICAgcmV0dXJuOw0K
PiAgDQo+ICsgICAgY3RsID0gUkVBRF9TWVNSRUcoQ05UVl9DVExfRUwwKTsNCj4gKyAgICBpZiAo
IHVubGlrZWx5KCEoY3RsICYgQ05UeF9DVExfUEVORElORykpICkNCj4gKyAgICB7DQo+ICsgICAg
ICAgIHBlcmZjX2luY3IodmlydF90aW1lcl9zcHVyaW91c19pcnFzKTsNCj4gKyAgICAgICAgcmV0
dXJuOw0KPiArICAgIH0NCj4gKw0KPiAgICAgIHBlcmZjX2luY3IodmlydF90aW1lcl9pcnFzKTsN
Cj4gIA0KPiAtICAgIGN1cnJlbnQtPmFyY2gudmlydF90aW1lci5jdGwgPSBSRUFEX1NZU1JFRyhD
TlRWX0NUTF9FTDApOw0KPiArICAgIGN1cnJlbnQtPmFyY2gudmlydF90aW1lci5jdGwgPSBjdGw7
DQo+ICAgICAgV1JJVEVfU1lTUkVHKGN1cnJlbnQtPmFyY2gudmlydF90aW1lci5jdGwgfCBDTlR4
X0NUTF9NQVNLLCBDTlRWX0NUTF9FTDApOw0KPiAgICAgIHZnaWNfaW5qZWN0X2lycShjdXJyZW50
LT5kb21haW4sIGN1cnJlbnQsIGN1cnJlbnQtPmFyY2gudmlydF90aW1lci5pcnEsIHRydWUpOw0K
PiAgfQ0KDQotLSANCldCUiwgVm9sb2R5bXly

