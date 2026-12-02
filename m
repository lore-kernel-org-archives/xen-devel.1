Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D031C606A31A
	for <xen-devel@archiver.kernel.org>; Wed,  2 Dec 2026 08:05:44 +0000 (UTC)
Received: from list by lists.xenproject.org with outflank-mailman.1509530.1702144 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYfLG-0000Ns-US; Wed, 02 Dec 2026 08:05:30 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1509530.1702144; Wed, 02 Dec 2026 08:05:30 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYfLG-0000Nl-Rl; Wed, 02 Dec 2026 08:05:30 +0000
Received: by outflank-mailman (input) for mailman id 1509530;
 Wed, 02 Dec 2026 08:05:29 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Anandu.Padinhare@electrifex.com>) id 1xYfLF-0000Nf-8I
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 08:05:29 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYfLE-00AONA-E9
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 09:05:28 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Anandu.Padinhare@electrifex.com>)
 id 6b0fd141-bab6-0a2a0a5309dd-0a2a4504a67c-24
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 09:05:28 +0100
Received: from [3.110.59.166] (helo=repost.tmes-in.trendmicro.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Anandu.Padinhare@electrifex.com>)
 id 6b0fd146-b57f-0a2a45040019-036e3ba6daa3-3
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 09:05:28 +0100
Received: from 40.107.57.86_.trendmicro.com (unknown [172.26.63.112])
 by repost.tmes-in.trendmicro.com (Postfix) with SMTP id F2E84C00018A;
 Wed, 02 Dec 2026 08:05:25 +0000 (UTC)
Received: from MA0PR01CU012.outbound.protection.outlook.com (unknown
 [40.107.57.86])
 by repre.tmes-in.trendmicro.com (Trend Micro Email Security) with ESMTPS id
 83351C011004; Wed, 02 Dec 2026 08:05:21 +0000 (UTC)
Received: from MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM (2603:1096:a01:cc::6)
 by PN3PR01MB5882.INDPRD01.PROD.OUTLOOK.COM (2603:1096:c01:7d::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 08:05:19 +0000
Received: from MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM
 ([fe80::c284:c893:95b6:d2a3]) by MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM
 ([fe80::c284:c893:95b6:d2a3%5]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 08:05:19 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; none
X-TM-MAIL-RECEIVED-TIME: 1796198721.537000
X-TM-MAIL-UUID: 0fb3e8f9-c1db-4538-a0a0-d89524e2513a
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=I025sxMEzVJIAFTsgdBp7ZQ7dxIKun9E1x+hEPxpid43aetBtHxP4Ltju/7lGGI4pXg0OWB2FVTqZ/ZJccByHxwBkqBd8A99t0PU4qqXxbqdXuqWGbJHi9qzyHGC84/y6Kw97htUxrE4jA9LX7n7Vx7oYaVYsGxpBMDG1Ct6hPckCwbuMpVlkAPeldbGRpbAjdDxQiMq9TpCG+4V7f8WKeElgRdtCDNF9WG7rzQZpO2tqqfN+Qf0Y6Qh4y62LdbwdVXKmYlMcI5qP0IzHGQeHLzrOEtNBhezNXKvd4uXOprXLyY4ub5KuvT+0LypFAkBQPIkQ05LRHa8TOK4a+TEOQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pqv1mzchhTa77ibMEhLPLlDPrqNFmXjt152lO3oChGM=;
 b=sCC0nCahyopYo9qHwuu1kKwNv2QXQIMEUVpEd4uUqPqI0wQCDoLe0hb/pa+OpG8vwRcWydsQ5H628dKQoIV7b6JfH7fwYoXt/cOQx+TQICbA1X1AmsEyK0OOmu/2uZ/j4IACUAg6v+6/6j16yNDvy5dmYobuurKHBiv1MtcdzfFMcbXV6Y2GMl1QgeQ8y4b+zxMVvlb2ZDZbR72sfarLMd/bWyDY/XPE4UZXJdyWw6UNrg3vkPSvyiopg8OI8XxDlfO1EupWN+Vg1REdWsxrixZYl+pacBGN+q5yuGplXPGmNXHpZ9EJk9j/nTnmIPXQamSW35qTGyI4HgUSFhl40Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=electrifex.com; dmarc=pass action=none
 header.from=electrifex.com; dkim=pass header.d=electrifex.com; arc=none
From: Anandu Padinhare <Anandu.Padinhare@electrifex.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Alistair Francis <alistair.francis@wdc.com>, Baptiste Le Duc
	<baptiste.le-duc@vates.tech>, Connor Davis <connojdavis@gmail.com>, Oleksii
 Kurochko <oleksii.kurochko@gmail.com>, "andrew.cooper3@citrix.com"
	<andrew.cooper3@citrix.com>, Anthony PERARD <anthony.perard@vates.tech>,
	Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jbeulich@suse.com>, Julien
 Grall <julien@xen.org>, "roger@xenproject.org" <roger@xenproject.org>,
	Stefano Stabellini <sstabellini@kernel.org>, Doug Goldstein
	<cardoe@cardoe.com>
Subject: [PATCH v2 1/3] xen/riscv: implement udelay()
Thread-Topic: [PATCH v2 1/3] xen/riscv: implement udelay()
Thread-Index: AQHdgjPfhR+iYjBthUC39lT4lb4ZsQ==
Date: Wed, 2 Dec 2026 08:05:18 +0000
Message-ID:
 <MA0PR01MB92172A4B42B995BB702BE6BDFD4C2@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
References:
 <MA0PR01MB9217D3268CB5A83F0AB3D6CCFD4C2@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
In-Reply-To:
 <MA0PR01MB9217D3268CB5A83F0AB3D6CCFD4C2@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
Accept-Language: en-IN, en-US
Content-Language: en-IN
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=electrifex.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MA0PR01MB9217:EE_|PN3PR01MB5882:EE_
x-ms-office365-filtering-correlation-id: 064db3d1-0e4c-4ce4-18aa-08df504b019e
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|7416014|261009223027099003|18002099003|22082099003|260925022911599003|261022075727099003|260925021311599003|260925021911599003|56012099006|261028144727099003|10067099003|261021123027099003|261021121427099003|261102123227099003|261026121527099003|261026140227099003|261022105027099003|38070700021;
x-microsoft-antispam-message-info:
 ZLnKCN8BKFyPgHPAxYr5WXr6uEgke3CstjgXyZfDeR7bcjsRAmy9/K5C0Kf3L9s7j3cEhGxy9rdC4aWH1VPy2kcFQfOCraN9dUxwNrIy/A5y7UNtsY+2GIXw3jDnN19FaCWVqdjlaljI6JcJHCS3r+ZMrYll79iYQWAG9kZyZrXeoCtGH3KO86lT30rHXGuhFlScfykmiLfM5i4DCptIAuxcPuxIUk33aOvaH1YlBqDpZnqSbz2VK5Is9KeNzonlHyQ48TLrQ0lySGN3AdA8H0yemE7K2QOdetnTkKUmzLLbgkRKZOeVgPKkg8fNpu0oKVxN22WuUixuEni63uTeXxk5JSPj4GTNEWn+kDBdD5/+FzWEi+L4xKEpP0LhmCoXyxWYPbKaEdH95KDKRu9A5XFCuCPdk7InEV+aBRMKAlf4qV/wArZcDogPHT0KXgurdN3IcyM0nouPliibeKvh43gzxmVDuKrvB4DXWhvsT4FYmazL7H4qC6zIs0S/XVjEDamVrRfjn70BuR5NfEY+M3aUZHSe499HR9XmEVaxUQCxFnDhvqc7Gpf5N0XeEi/g5Ja0lNGJdfReNbtTUjpvzXdBTtKcqV0gU04+IJtm/JZrQzkIVsj5/oVbEkWbWCuEJtQ/H9asUMt31+eKZkD1h+MnW72/vzvQH+6vfDR6DoB6G8iCl57mNwBIu3awU4X1uT7IpKnbSqpuadA4bYvR99o0Gi+rVDHDoQLVqvbV4nI=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(7416014)(261009223027099003)(18002099003)(22082099003)(260925022911599003)(261022075727099003)(260925021311599003)(260925021911599003)(56012099006)(261028144727099003)(10067099003)(261021123027099003)(261021121427099003)(261102123227099003)(261026121527099003)(261026140227099003)(261022105027099003)(38070700021);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?FzFBt3AVLiUrMRp7MmGJyXbdg+SgX3uJOa3/+uhDfqsBj4AaI5eI2VuuYj?=
 =?iso-8859-1?Q?Mkp5jQHHGRd0c1g+pBrDjNkPuozb3mwYp8+pACAd0P3PiISUU5ZaA0+86J?=
 =?iso-8859-1?Q?EOQq8eipdxUanreLWnQEElcKuW/39W6NmSyR2uHmUwMTImkntvOOiXjrx3?=
 =?iso-8859-1?Q?JiM1L09Cez9i94WfUB4SI2eBYS0/LiDle9/20KhBMY4vTQBNd+f/CXpznA?=
 =?iso-8859-1?Q?NoufXPUY94f5vF1yltygltprcyNtAMRSX1ftAuYaZTHRN96kPyNQpsdn7w?=
 =?iso-8859-1?Q?xhmmvB+YIFH8MLABshGHLOeChippgk89Z0RRNnyrUElTpugyIPDGfBr1vs?=
 =?iso-8859-1?Q?RAWQlO16FNMdfnjNX3z7jVxChnerGhXIM6WFgAXn7oRUVz8Evb76I9tORw?=
 =?iso-8859-1?Q?zh0PSxjG3B7YGbKqLPjSLuKsUd3lnKwFZsfANyyW8VpeR2OLhTmgDHaVzE?=
 =?iso-8859-1?Q?Pbln5rbtt/1nhvT/dDg4/au1d0pjLAH61Pr6nBRBzi9IaCib3+jGk2gP4v?=
 =?iso-8859-1?Q?3vBHljtkPYG0aXfCg2ZRl7i0L+VEjafZcbJiQtCjW+pWL1rb6sgVWsXtAU?=
 =?iso-8859-1?Q?pCbzcJi0rmWiIzgpL//d+DWuovWNhl5DqDhtbjjIthQhPYtxXfgttx7t3I?=
 =?iso-8859-1?Q?8yuEFXTqyRL5yLG38plQc2pwN3WIAf37iA+Ef6fFMMiSgAQxJQy1yt16+9?=
 =?iso-8859-1?Q?dRl8VhxBaqt5d50qkbQCDb5eVRshwhfbN6YZB8+nYVYCY/YMPnMv8QiMoG?=
 =?iso-8859-1?Q?f3b2S8mLcWR/NTwZFFI7bos6Nq02XHw4xWAbC7qRmFLYu8OEriCYwC3+K8?=
 =?iso-8859-1?Q?F/iZdKhp1iuzK/guEviNfhDC6/RTv1RLpXzfTk1Swo/S6IFSfQNWb4P5sS?=
 =?iso-8859-1?Q?xxWpm7kr8w39BMO5Dqsnn8zAoMSfMWqf3a+p/IVM4Xa63ffz4eh59I7hhs?=
 =?iso-8859-1?Q?jJazg0/jTS1jcfvhxJiHZ1M/aEJUitDeDPi18fR78qySv/nUZlLpEXQDpS?=
 =?iso-8859-1?Q?sRHd8SvaEj8YQuTr7HUFUQU9vehqNMPZwa4fMvicxmNDLQbrPT1eg8qUjI?=
 =?iso-8859-1?Q?x6MxD9eUGHGtnZEFdK7KYVYWYTM7hDqcSGEZrKszJHzxN3J1A87eoaKmx/?=
 =?iso-8859-1?Q?G5TWqkoQsAnjl5krB/SNPQkbY2DwYfbm7KXDyrFh5RPJ3Y8P44ToZSQa1o?=
 =?iso-8859-1?Q?CgGYWIx/wPZtrFJhApBpg7QSpYqJw/rS9oXCjIXMboI8LRNvduUnVdbHZN?=
 =?iso-8859-1?Q?vlB7knNDAnv/MCXWTh47kW1dgqBHj83boY9nKQPJ+Js9NDkWujpw/60kvq?=
 =?iso-8859-1?Q?fkk+60cBhCiqEGIKKnJHoBfg1BxsVaW1HjTKq74GvwTowH2gVpWtKd6AWn?=
 =?iso-8859-1?Q?RWoNwpduzUSMIDTzlBIxHhCuqSGcRYK2UoB+ViIY1YuVAPgtMv+QsN/TTL?=
 =?iso-8859-1?Q?t4GTFcWPYJZpaQoLx3/eXpN5ZeS8by+YufjlFkTQrr/7B+zhu5G4ylC286?=
 =?iso-8859-1?Q?DolShmKo5eb7n1BJ/SBonIDfsbSX9rYHjseopjoMp8lVQbz5hvAytIV0/R?=
 =?iso-8859-1?Q?FcXo+HghZiDeHcgkTMIIaOnsiNf9YInn4zJEmyFsQE6HMUs6zvCtr5Qcyj?=
 =?iso-8859-1?Q?gi6kMYIE3CO9JOrTDtqr+SEeYavauIzEtACMhD9FPGUHRRmLmLJvAx3q78?=
 =?iso-8859-1?Q?AGLb92eRtKtMUF/MNrRncCL5sv7A5ijvXE341Dx99rkqfiL15JEc2nR6r7?=
 =?iso-8859-1?Q?4X9PDEbotaGiYmrIhoBl1IBpgFOvlTDQ2vxhUbKkloaQM3ZES3GUQVvTA0?=
 =?iso-8859-1?Q?SH0hQvggyUsCXr9HhcFHzKestNYP7xo=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked:
	NgXOBumy5FbmuDUJjajPiLkl5G/5gVwKkxp49MK0ZTtON2IlfG6l9UlxE63cy1nj4P9iGR/A+v2WxCCNJX99a2rtxOUqDF4KgRin3dOyT/8ibFzxrEYwG8YlxblSvuS7hjUDAn5d7i1BgAYJqCxG63sUzwDS9UovdLr9+F1pmbc3KRB4IxhuILrC/g0utahiqj7BNSUFxS+R/eiEf6LHJqNvuapejupg7SVIMzJSF5BFwYWDhUczYRHotN6tsjjqCFD0Erh5bJ5wLZozGPNhps/cZYtrDbXhbIJKExScIA80qG96fk63/jCG+yoqC3VJdkTcxo/fZwp7JVmCM88y0w==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	Ct+bge9AvXuRu3JY6DuRW53CidV/giR2dpxvbLDUccR8EaKp5N6YEGWICHzb2qFJIXNf8sG/XbjCflLMT2P2+ExVw46wqn/uz6MCPQU26joPS8vAlC9+w9cMJ5HLZDF1NzyGuqixEPEyUwi0TjbVLK7lOjCA2w2K8AVVJVPaPls+ehMNk4Cs47FAYoDsMZc9pHh7qtiShB2xzub3i3mctiHCBtkhyqvlucqsiMhX+HLQYqFjinCP316D4BF+ld2tyd40Rx1wh4ZlWK/XFN1umpHV7LFIsuGtT7TK6hF9SY5V/86TLhpwJIVLlZKI55IQBs7IBCOdCCPO3J2UqEYD5ZLU8WP2PLm7X5KzgL5SQRcw7NTuxlLKYjn2xxvjpQF1Hlyjc3YZr5b+0bBrG5o/mhIRqCpyD4kSM0x4i6N+bNHsvYcZdmr0MLNKniWFKf154TK1gZ5NqoFyNHHR+/WT4EOZczIaATg9OaZUz7PxT+Yjpnz+e0LS+w6B9AbbKmTojyu6SyUQ69u/2EKWCkfU4VKr+Puf486uSwSd2SLIX5HaA2tJDvA2kttZpWfJgTlYvfl7v9jbTsWNuwbe3AWYBu6dB0V0uPJJ6xuyPKTNdoI=
X-OriginatorOrg: electrifex.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 064db3d1-0e4c-4ce4-18aa-08df504b019e
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Dec 2026 08:05:18.9681
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: f2626450-e675-4872-bae6-db17376f7643
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: UIVXtGevLMc/rp0wD/GT8h2PAXMqewo2KA2fc8x2CzUgiQbKdZEL0ELMhvBF/9ZG0+oTBOu9EXDaWlMSXPzSfbx09TlT6i4H4wnjuCUVoF4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PN3PR01MB5882
X-TM-AS-ERS: 40.107.57.86-0.0.0.0
X-TMASE-Version: StarCloud-1.3-9.2.1014-30356.005
X-TMASE-Result: 10--8.438400-7.000000
X-TMASE-MatchedRID: vP5VAypCNb2SCdEIB96XGlOLy7rRXaBmlNA/bMkIkUweAsR8O4v6Tlv5
	EFijKdFzAC3Q5vd2pHR8Y2c+gPh1vIyjL6bKUmxdwhBxD5mROWKDPlWYpnzHzuEKbxqb5I/ni8+
	IGr+Jb3Uyk/Hw4XN9jTMkmfWh0T7fdeB/W7ap1IRJF1UGj9ejec7P4JpFsMVw0kDOV2EVXlmCVr
	3urtxMfUhcNFLPMH8Qya0nfbXVWEvpok4xhdlnVaSYFFz3IpxkyfjF8MS6pxUKfRG6d6HFrK+eC
	SMeOiOkQF65QdqOJ5iN4P4XksxlVznxJqun3snz5niL7fqNiFsh4WWPHpPFyq4IKTTiDZq3fYaW
	Y0FTEt6ECmZ3q1MCvsCochFzsr7vftwZ3X11IV0=
X-TMASE-XGENCLOUD: 050d28b3-156e-4fb3-b17d-9f3f40a80ed0-0-0-200-0
X-TM-Addin-Auth: +8vZR669Yw/r7PmgIxQyCw7OO1Pwq1FsD5vpYGRU2xV8/aXkSSaHcq2cfIB
	6DiaFmQlgHQhjs4vnxMXVIfDnMm1aOnm9d6nIpA4/qpiJHC4XFAZXogyq51X0KJQqkbe6EwH4D0
	DjnEQfX5HF0nLNOE+GZh44HXPk2I+6cXodVnBlh73PRY0SZjuMpJlW1gibPxbF/jFztiw/t1+TU
	XERzTYZRUm9BkjwukA8e1qC9P+L5m2afPJeEi7QM2GNmM6RYmw7tYer2INbzrl8f3OxtEuKGGZz
	SYEV32Yzj0Kp51udXWZJO/6R1PxSH3zFSFAshvvgY19MxU7MX+E5BF8Oyw==.z4Rhivvs5yxyOV
	Tz256CHnMCB66+1K7p5dpaeTe8oGeJ3NKAXqbRXMiOiXmLLDsx6AwfSeOQIhIBKs8/ibk6PGe4u
	g2SqJxcCl9pKntq5bupvBD5YxzHa6JPqswG1Yzt06YvqqoTBUTG3SphqnxBKl9fr9G0N9WhQQnZ
	Qlf/OWhEkItLxnrcJUQRyRBIw59gAxAgJqvRa8vHOAxSCiE5NSflHcLy9kzGtRefaYj6T5Vp+ws
	igpkrbpnzmAQs5alDiUOYGsU1oa24hKamBJ5z1R5KP8r2qw+sPRD7Lxb0L2Kx/Fnx+HQc4MOcxF
	mBzz9iSfc5kj0bnYwk9h+T8bmpGg==
X-TM-Addin-ProductCode: EMS
X-TM-Deliver-Signature: 9FE7B3620A4B991AB1028607373BED17
X-purgate-ID: tlsNG-ebf023/1796198728-51CD7B50-BB147A1F/0/0
X-purgate-type: clean
X-purgate-size: 2732
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

udelay() is still a stub that hits BUG_ON(), so mdelay() can't be used=0A=
on RISC-V, for example to honour the delay in machine_restart().=0A=
=0A=
Implement udelay() by busy-waiting on the time CSR, as Linux's RISC-V=0A=
__delay() does. Convert the delay to timer ticks once, multiplying=0A=
before dividing and rounding up so that short delays aren't cut to zero=0A=
ticks, then spin until that many ticks have passed.=0A=
=0A=
cpu_khz is only set by preinit_xen_time(). Before that it is 0, and=0A=
udelay() returns without waiting.=0A=
=0A=
Assisted-by: Claude=0A=
Signed-off-by: Anandu Padinhare <Anandu.Padinhare@electrifex.com>=0A=
---=0A=
Changes in v2:=0A=
- Reword the commit message and return early when cpu_khz is=0A=
  0 (Baptiste).=0A=
=0A=
 xen/arch/riscv/Makefile |  1 +=0A=
 xen/arch/riscv/delay.c  | 21 +++++++++++++++++++++=0A=
 xen/arch/riscv/stubs.c  |  7 -------=0A=
 3 files changed, 22 insertions(+), 7 deletions(-)=0A=
 create mode 100644 xen/arch/riscv/delay.c=0A=
=0A=
diff --git a/xen/arch/riscv/Makefile b/xen/arch/riscv/Makefile=0A=
index 665ec26933..a9aa7d1b2f 100644=0A=
--- a/xen/arch/riscv/Makefile=0A=
+++ b/xen/arch/riscv/Makefile=0A=
@@ -1,6 +1,7 @@=0A=
 obj-y +=3D aia.o=0A=
 obj-y +=3D aplic.o=0A=
 obj-y +=3D cpufeature.o=0A=
+obj-y +=3D delay.o=0A=
 obj-y +=3D device.init.o=0A=
 obj-y +=3D domain.o=0A=
 obj-y +=3D domain-build.init.o=0A=
diff --git a/xen/arch/riscv/delay.c b/xen/arch/riscv/delay.c=0A=
new file mode 100644=0A=
index 0000000000..e6ba9b3a5a=0A=
--- /dev/null=0A=
+++ b/xen/arch/riscv/delay.c=0A=
@@ -0,0 +1,21 @@=0A=
+/* SPDX-License-Identifier: GPL-2.0-only */=0A=
+=0A=
+#include <xen/delay.h>=0A=
+#include <xen/macros.h>=0A=
+#include <xen/time.h>=0A=
+=0A=
+#include <asm/processor.h>=0A=
+=0A=
+void udelay(unsigned long usecs)=0A=
+{=0A=
+    cycles_t ticks, start;=0A=
+=0A=
+    if ( !cpu_khz )=0A=
+        return;=0A=
+=0A=
+    ticks =3D DIV_ROUND_UP((cycles_t)usecs * cpu_khz, 1000);=0A=
+    start =3D get_cycles();=0A=
+=0A=
+    while ( get_cycles() - start < ticks )=0A=
+        cpu_relax();=0A=
+}=0A=
diff --git a/xen/arch/riscv/stubs.c b/xen/arch/riscv/stubs.c=0A=
index 3a7953593d..98231e39cc 100644=0A=
--- a/xen/arch/riscv/stubs.c=0A=
+++ b/xen/arch/riscv/stubs.c=0A=
@@ -240,13 +240,6 @@ int guest_physmap_remove_page(struct domain *d, gfn_t =
gfn, mfn_t mfn,=0A=
     BUG_ON("unimplemented");=0A=
 }=0A=
 =0A=
-/* delay.c */=0A=
-=0A=
-void udelay(unsigned long usecs)=0A=
-{=0A=
-    BUG_ON("unimplemented");=0A=
-}=0A=
-=0A=
 /* guest_access.h */=0A=
 =0A=
 static inline unsigned long raw_clear_guest(void *to, unsigned int len)=0A=
-- =0A=
2.53.0=0A=
=0A=

