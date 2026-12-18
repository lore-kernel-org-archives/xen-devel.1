Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 987E7606A31D
	for <xen-devel@archiver.kernel.org>; Fri, 18 Dec 2026 06:27:52 +0000 (UTC)
Received: from list by lists.xenproject.org with outflank-mailman.1539412.1717780 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeRRL-0003ol-I1; Fri, 18 Dec 2026 06:27:39 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1539412.1717780; Fri, 18 Dec 2026 06:27:39 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeRRL-0003oa-B3; Fri, 18 Dec 2026 06:27:39 +0000
Received: by outflank-mailman (input) for mailman id 1539412;
 Fri, 18 Dec 2026 06:27:37 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Anandu.Padinhare@electrifex.com>) id 1xeRRJ-0003oO-Ky
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 06:27:37 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeRRJ-008fSm-1n
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 07:27:37 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Anandu.Padinhare@electrifex.com>)
 id 6b24d22c-bab6-0a2a0a5309dd-0a2a45088b68-32
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 07:27:36 +0100
Received: from [3.110.59.179] (helo=repost.tmes-in.trendmicro.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Anandu.Padinhare@electrifex.com>)
 id 6b24d257-f659-0a2a45080019-036e3bb3830d-3
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 07:27:36 +0100
Received: from 40.107.57.94_.trendmicro.com (unknown [172.26.33.163])
 by repost.tmes-in.trendmicro.com (Postfix) with SMTP id 61A5CC0010ED;
 Fri, 18 Dec 2026 06:27:34 +0000 (UTC)
Received: from MA0PR01CU012.outbound.protection.outlook.com (unknown
 [40.107.57.94])
 by repre.tmes-in.trendmicro.com (Trend Micro Email Security) with ESMTPS id
 ED2EAC00098D; Fri, 18 Dec 2026 06:27:29 +0000 (UTC)
Received: from PN0PR01MB9221.INDPRD01.PROD.OUTLOOK.COM (2603:1096:c01:11d::14)
 by MAUPR01MB13534.INDPRD01.PROD.OUTLOOK.COM (2603:1096:a01:211::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 06:27:28 +0000
Received: from PN0PR01MB9221.INDPRD01.PROD.OUTLOOK.COM
 ([fe80::53a8:2a3f:e2f0:15a4]) by PN0PR01MB9221.INDPRD01.PROD.OUTLOOK.COM
 ([fe80::53a8:2a3f:e2f0:15a4%3]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 06:27:28 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; none
X-TM-MAIL-RECEIVED-TIME: 1797575249.971000
X-TM-MAIL-UUID: 2aa45248-1a9f-40ce-a088-4af63a5614b3
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GHUxhgkJOzKlCuOP/HfFmmLx2Dl3bcGPBRHuyoGuMLZf8Dd4r0M7abnApluGDbQwyTyWpQWnfBLNbFBwXqqWbY5L8dWS6hMU5vztP6A8c/8He9WvgId40bhwvunFVOdULZBYypppGgOP4ScPIEb/0oDFfQfwZ1KLaFezeuMEzN5t1EftpDAJfgEDKH1GjFinvTWlzrX+jKljOekqRHP9pJsQ+ALAqmY+3gqLz5Y3jqhUVdiap9X5+XryCO8jmCc9pxzTs6QEbnec6I+prJz7P5rj3ErbnYELOSIcITJDbfaGsTHh2B87Bgaj0fTN42JnEtVOwjrS2vUSf0Q/woYTnw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hTd88Jvf1B7SY9KOW6QCmjAaMw+RyGbCxqBW7qb+6xg=;
 b=R+C595VpD3QWF2QAqi4lRlIbx6GTO+MWrPYX/em/SR423jgFgHjrt1plkSsgltLBMV9Q7u7A9jIqzJj3o7D0yTOB2XJU/qqqFxBS6UeIL/hd4MXyIhXGGvR48hvfy/1sjQO090rcl6Rp5CWvypRp05brgEjoLxxWnRDocdwo37cWBgWY06eVndjyDVSZ7DUkuJoCwF22RUU7Uvy1444HAmLb4XsE0lHbvzVVWLsmo6J8ZaKt92gEixCXEhXaDj/GM1+YHTTItiKqmdQI9PJ3ZogalxtXraAT6AqbVfpS+eFPc1ykFlcw3jFFOhdXwec2j3G/UtNPvI44j9c60jcgAA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=electrifex.com; dmarc=pass action=none
 header.from=electrifex.com; dkim=pass header.d=electrifex.com; arc=none
From: Anandu Padinhare <Anandu.Padinhare@electrifex.com>
To: Jan Beulich <jbeulich@suse.com>
CC: "andrew.cooper3@citrix.com" <andrew.cooper3@citrix.com>,
	"roger@xenproject.org" <roger@xenproject.org>,
	"marmarek@invisiblethingslab.com" <marmarek@invisiblethingslab.com>,
	"dpsmith@apertussolutions.com" <dpsmith@apertussolutions.com>,
	"teddy.astie@vates.tech" <teddy.astie@vates.tech>,
	"xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
Subject: Re: [PATCH v2] x86/EFI: don't let the EDD disk counter wrap
Thread-Topic: [PATCH v2] x86/EFI: don't let the EDD disk counter wrap
Thread-Index: AQHdg8MZ6OMMNicX8kOapE6u5JZ6PrdTSK2AgAFLPFWAAAHagIAN06Ku
Date: Fri, 18 Dec 2026 06:27:28 +0000
Message-ID:
 <PN0PR01MB922159CF8060D1D88EC9FC87FD5C2@PN0PR01MB9221.INDPRD01.PROD.OUTLOOK.COM>
References:
 <MA0PR01MB92174E07C8BDF0A035AB3AF1FD4A2@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
 <83b69959-45c5-4d1e-b234-d1503ecae152@suse.com>
 <MA0PR01MB9217C11A95B6ACBF29F9144AFD552@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
 <4e93d283-2024-4d9a-96a5-833939553e3c@suse.com>
In-Reply-To: <4e93d283-2024-4d9a-96a5-833939553e3c@suse.com>
Accept-Language: en-IN, en-US
Content-Language: en-IN
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=electrifex.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: PN0PR01MB9221:EE_|MAUPR01MB13534:EE_
x-ms-office365-filtering-correlation-id: 32d4d098-f8fa-4653-dff6-08df5ccffcef
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|1800799024|376014|366016|18002099003|22082099003|38070700021|10067099003|261026140227099003|261022075727099003|261028144727099003|261022105027099003|56012099006|4143699003;
x-microsoft-antispam-message-info:
 eUrQbi5NnLT7HWUNpHR2S3Jlba34a9eupxRKGr34UUQ/3HTsMyyGRoQ8BbtAnSGsyH5+uiU7UE4WvXxGf/oCb025WzZPuU0bnvzFSbnTjeneoQ1AjSJlU2g3k34jEvTzCb4ZnSwyYrdkb2jTbKEd/BxE1dCcH1ZmYe258BauL9t86b8VoV7G5LZOJ9qCN142XnaJr9ZwBjKkNbbuxP7A+PT6tFms6QRQvXNRk+rCHewAGzvd3wjXZB7XE/KvcvWk4nS1i8VHURCnAG0ixqeoJaxtJlELbfyaKw3Y1QLNClDUXbaZgFl9qrMaVxY/yP8TyZ/e68aQBxdwq7E5mOMGqGjZCEWB1or7QczZzn0KqunStI3pzIfKzCv8brjzQ5g7aHDxHkMPj7AuXwSjd+/YVwRkuGSvCF3lkheuQbrFvxofYBGpYx1ro0qi9Br66vM1yCzZ+1HtgZ0jyb5SFYlGCtZ7VFMtjwJikO+G8hF9x00fqS9yoPNrvZaAozENWCnWfo399o2+MM1jOi+aooYOjvqRIYc6ohLm4lPV2wlEdu2cqHDGD2MJ2KxYTorNwTqMmjsADnQ79yJiLp3V/ZjmLlJps8u/Jb4+4qPP4J3AM3xOBbw5MHZsiRbAZSZlw2ar2FFY/qlnbmntKr584Vhc+K4iurd/Q7DDYOfLJrvDCyupBEtPfA+e1LqKCfx98Mbzm47sqpAYDjojUv67YuYd8S4YA7jq0eN3p4Yek1z13y4=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PN0PR01MB9221.INDPRD01.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(376014)(366016)(18002099003)(22082099003)(38070700021)(10067099003)(261026140227099003)(261022075727099003)(261028144727099003)(261022105027099003)(56012099006)(4143699003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?pE+sykYSSsM2YpLC0ksw9klANWTRknkM4igXYDNMa1aR8YCu/IUmx2aQwR?=
 =?iso-8859-1?Q?bw8vCEkRS08swrnFtUQMvFIUBqYa/oBQ4Lo5htfQxeTunll4IxwspHdWph?=
 =?iso-8859-1?Q?da/GIg1GgOznLUPE7xA4NxfcYT28KQnQSZ/sQDDHjDYVSFPtSF8WTtbB1N?=
 =?iso-8859-1?Q?JNVKze8g2zzJ4XHgVxVmZgkoDCvAI8c2Py5mw+gqluY8AeOpFD4nUMCKfZ?=
 =?iso-8859-1?Q?x9kwvckUVpHH25j1P7Gk0eU5iA3NTzOQuQ+cMRF3xi3P1iu62Aayr9OM2o?=
 =?iso-8859-1?Q?tDaachEZWt6XR2zgqWfrqYLMWrdo3dIFuj+8qKX8Wc7rP7TwM7hrNDbTyp?=
 =?iso-8859-1?Q?0SH51qv+eiJGXXDDGvNIjIzJqrZna068I6Hpbnm9xggd7pRhANoduVyeyl?=
 =?iso-8859-1?Q?IvZYPvzpt1tN+LPY4/dbo7idYWHeOOA9CxVJ4M8GTMnQk1E6J9cS5fsf4X?=
 =?iso-8859-1?Q?oU5hX4c3T8tJjTelHX0OV8gbEcR8XOZTU7QsvCl3K0OAf5t9+Qxht9cSLS?=
 =?iso-8859-1?Q?5pkf2oCZmlNJwXaOhML1/NliYUp+f0Gd4FdVZyaAC7A/sBubEgbkSP2ond?=
 =?iso-8859-1?Q?rtrOssnFZ+Li7jvQMdLPN+E8HwACqwWYhUtYoU6ox1XoZvLdgoVI0c1/X4?=
 =?iso-8859-1?Q?mG+RIEcz+0AxQn9oCE00EsCQFztWnECJ/3ksVWRLo6O1u3kvvY2XsebWXj?=
 =?iso-8859-1?Q?EM3SjHyKnLKPc1c+BVD58QiOGyBTBsOX2vpq308JxEvBM0Wp5cTlbFVyzZ?=
 =?iso-8859-1?Q?wIyoHka/2qm2A7dfFNqmwRm+L90r1sTJb5iOHRBkt+5FbuuioDTm4BGkq7?=
 =?iso-8859-1?Q?TjNkaKLGO9GiZc3wxGDRV0w5vN8Pz3LqQr+416aKtrAFXc3U56GRib1QTY?=
 =?iso-8859-1?Q?i/BhZAoB3YH2uPuis4Fc/kFZiGLgForutu4vCCVJGF34hC8NAIwDW2QsQp?=
 =?iso-8859-1?Q?TOuB2MUzyia1KTFB5UlwEvN4EWrFcHsJXo1xrvBmUD8sWSolSPXIcxabgt?=
 =?iso-8859-1?Q?vIJAVYfhJVnh2VQDphiSjdh7u20Nrw9Vc9kRhnvkpyRdYnOE5nZdVjCS7v?=
 =?iso-8859-1?Q?EioBdVTJvO7qP3qLBkPpoz8Wux83pQdKSwhGZ8U6F9vj9OPxIH5M33Pg4y?=
 =?iso-8859-1?Q?ETBrE3+jm/L58/w+b3znOJjwOZvTVx3Xr9SiRQBDEm7C86zow/EvauDBeS?=
 =?iso-8859-1?Q?Fsot9rxhOJVx6L6J0Cd6EdaD1kAz+bO1PeS9tTIrA85lHqwapD9qhbo74Q?=
 =?iso-8859-1?Q?esDXe4hN0Rp1A8KRXFYJAHQnFoftQE0NwhIivp8wGjrrl9qIVDo/UaKfVm?=
 =?iso-8859-1?Q?veKFd20y7ta3BltC/4jQu3+aIuykTveg45EBk2uT64s+VMJ8kPmtlML1uR?=
 =?iso-8859-1?Q?Kxgd1YC2nbm22TFoS4RWBxcZChiKva9bAZ9DrFRio+FeivI8SIgTEnSbYZ?=
 =?iso-8859-1?Q?UUWCuwAefFP+mhe3jDC9bWuqNqoZWjA8k8FN58wlpgH4mA4AfhdQCvJqgk?=
 =?iso-8859-1?Q?/fgPvIRtPifc0PH46eS8ksb7sBNCKXJUG03MvWhNaoVjbRjAmHjYGC9mYi?=
 =?iso-8859-1?Q?j4AgraqVQEnHPKqSDIbDvzq7TbJy6pM7BoqzVi+/oIjGeWoh41VCbU//XQ?=
 =?iso-8859-1?Q?T+bSg4d+Pq4hUNjLBmMx0v2hTjBEuhftXFjQhfjR6TyNnIkY108V178h4N?=
 =?iso-8859-1?Q?vhwrMbdLjUmRqHaJovE3NQEUxMe+O+T4GsIeu0bEkoCnBxuuLbgfEXQHli?=
 =?iso-8859-1?Q?Vr/Ob0067cCdbbcxgurBG21vSxpXjqDo3i1jCy2h5ylXM1Kb6rF3lpIpbN?=
 =?iso-8859-1?Q?2BJI8RhnUKGHma1dMKNNolVcALSYeTO6dySl3PkmkWTHX519ubJt?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked:
	V0cuOFuFlzirRLlqN61tvXj2KTC+b9kyVsd2fbnJAPzfOUPEDZh74ZUXUpXErSphHKJY8WGHwH+U9xF1nSOKh08IQyLYQygWhIHmb0cQjW1yFRhWcQ2cxMVb6Qb8b91YXpjNpSp/4prUWZZdcipBjXaXWatg1E+omEWm/OrUMaRKFnIBJ/jkGHjtAzHExuAkQfbCYAv4E5uY9/VaEVDP1DpYzQOxd4Uwu8mM9IknohJK4I30GHT9WmuZ2drPznAjSmEeJOibur+nkm2mqqFjKoSIOouhwLT/Nry8TULB3f+ENm7kZpnsW5zILrN8R8L3wETQxJrW4uZiNS6XTBrCDQ==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	59WNZnmDRwBtIXVpHR44c/nRi/HAPIfwYtxGOCH+BX2hML5zwRyD91EMgm1+tXQKQ4+rj+j65MLjI5i8vdWu4DyX9WLTuRvIk9uil9D2mZ4x2hjhnD7kHjAaj1qfPLDgLCe5qZf3X83f70XMmYrxj5wikHC3dwsl/3dGlJPvJWQPF6ahIiGs41wyKcadQJrD8rxZmtYQGGKMA0pD17pTNIpl8TfaGkq/ORvleK6N4st5khG4x8VoyR64wDOjATpiKOGjoINJZldOqsVW9Fx0jbcAquJ+PM/B2r0kIEgA9ngUq5/oD6vZFVvcRYrZoaWR2sWXlKAZd8nX4VF5u90WJPeaA0o/+CYHF0CzZTmn73D2J0aQnWSrWaspAKGvR35nc7qNwhfCFWeU+VUGK1G7S9GYfNvfbOtN39+LOgSJSNY189eX5XDOQlnVjn5VMPJ6VTdAA47ApWHHGFAEx36EnUGxlduR98R6kml/fjGKJ22qqiPMV0vNt+x8sZ4w7yjqxRElsAyU/9UYF11SJexhEdH+I9O8HAJ0bGKrOtn0dxPBztYw/zS5vwFp6DJdC9jZipp7aRT7GCPX+BtRJ8xdv3bAMAO5w207Dc/dDjTdUBk=
X-OriginatorOrg: electrifex.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PN0PR01MB9221.INDPRD01.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 32d4d098-f8fa-4653-dff6-08df5ccffcef
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 06:27:28.1052
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: f2626450-e675-4872-bae6-db17376f7643
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: JFZpIyz8+Qf9U1AiILo9PNT32G4c5NNOBSaGk/FcYIhqgDBkNKYaIYdITNSxd6WevtS85KYZCfwgwNqMMNbUe8x7xZR1XQ0BfQr8UQfybtE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MAUPR01MB13534
X-TM-AS-ERS: 40.107.57.94-0.0.0.0
X-TMASE-Version: StarCloud-1.3-9.2.1014-30388.005
X-TMASE-Result: 10--2.260500-7.000000
X-TMASE-MatchedRID: VPleTT1nwdTwAGMWCC+TMdPUb12Zh8gTbU+XbFYs1xLGbWksAoqcZYR2
	4TGAX14enTQpHn42+6DyrtfgY2jy612bEMNO8w8ZWZxYhPYYrMnOYb2maDydwlIhOZRrGf3I4SO
	hIjOTIB9N5zGX6+2Q27RchDoUW0Yq8GjCF7GkJjARLjqoJJt/9SwqOb//Hj4HvmG+tRbWSpTfOK
	rVli6MFdhiRHs224+HBobhS2P6xERxg7svMtapLrYURQHAp3zKkNlpor6JF2WaUCadYG0yqTmAc
	lKRwgQVY7bVqGxn7oVhdeEH5W7Hvg==
X-TMASE-XGENCLOUD: 39a4bdd7-3fa2-4b2c-8ae0-32e742f565e5-0-0-200-0
X-TM-Addin-Auth: HOeXznj6+U0Xg7ZKk3t5mFKuuJ9BYnS5xdQTw1bglV+O/H5lgRf6k3XnrX+
	QyI2qJpeXHjt+XOv7nPT2XZ061Uewo2nPPfJ5gKdnXZpsTOFUPC/j0ixdf00yRN0RRsuaHPrOBb
	1yKdPQwyKFeyPqD2iM08gN2YKQYJ7fzHI+cUWJvgsZgDaiv6q9hUpvhTMPOc6dcX4KNomL/iOH7
	akidiYcYT/1R5jInES2KgGeN9LSoa1ZN4UalV6leoAYtMYbW8bFHiUugaq+LwdZQRAinXpjIfJT
	faTMjEm36GAVHJzDoWyLr/0zgaIJe8ZuTumPi39/LPd1L1zoOUgAZsomAw==.FEVVjL5VuP7IuS
	4PMHHld22ieMsicYxpSpXdjRdny95ddnFIM7jy9YU76xHQAI2lUIxMLqyA8ytekZaB1kyeKLjYL
	DbYoZHaiADeRbrWqGzBbe0yZN3J8zwNe38Dk7XRgEe2/45DhiFeOMxUHJeCE+ig0aIY1IGVH2Zi
	npIqEXpSHuenhp8Xaw3TY812pLy8UrP/A3idOP9m04ze2h/mvIOZXDQnFKGuNQ+l/k0SFR1qbiQ
	Y/p/lD0WMwWaaO4IEwF011HObOUonieQYSjzMD3Ldn2Thbix0gFsdpIAYYPuBZXoOCDj1fcLd0T
	hCsnr93eT48ayWtQTn0N1DQ1bNig==
X-TM-Addin-ProductCode: EMS
X-TM-Deliver-Signature: D465EEAD43AFCB87ED81A1873896655F
X-purgate-ID: tlsNG-c1860d/1797575256-DFCD387B-772F085A/0/0
X-purgate-type: clean
X-purgate-size: 485
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Okay, yet you realize that a maintainer ack is going to be needed first?=
=0A=
=0A=
Yes, sorry for the confusion, Jan. I only meant that I am fine with the=0A=
min() change.=0A=
=0A=
Marek, Daniel: gentle ping on this patch. It has a Reviewed-by from Jan=0A=
and still applies to current staging. Could one of you take a look when=0A=
you have time? Jan offered to switch min_t() to=0A=
min(nr, EDD_INFO_MAX + 0U) while committing.=0A=
=0A=
Thanks,=0A=
Anandu=0A=
=0A=

