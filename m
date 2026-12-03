Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD072606A322
	for <xen-devel@archiver.kernel.org>; Thu,  3 Dec 2026 06:19:18 +0000 (UTC)
Received: from list by lists.xenproject.org with outflank-mailman.1511580.1703972 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZ09q-0004p6-1q; Thu, 03 Dec 2026 06:19:06 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1511580.1703972; Thu, 03 Dec 2026 06:19:06 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZ09p-0004oz-Uh; Thu, 03 Dec 2026 06:19:05 +0000
Received: by outflank-mailman (input) for mailman id 1511580;
 Thu, 03 Dec 2026 06:19:05 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Anandu.Padinhare@electrifex.com>) id 1xZ09p-0004ot-Bc
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 06:19:05 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZ09o-00AyUl-OE
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 07:19:04 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Anandu.Padinhare@electrifex.com>)
 id 6b1109bc-2eae-0a2a0a5409dd-0a2a45088d00-48
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 07:19:04 +0100
Received: from [3.110.59.180] (helo=repost.tmes-in.trendmicro.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Anandu.Padinhare@electrifex.com>)
 id 6b1109d6-f659-0a2a45080019-036e3bb48e69-3
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 07:19:04 +0100
Received: from 52.101.225.116_.trendmicro.com (unknown [172.26.33.163])
 by repost.tmes-in.trendmicro.com (Postfix) with SMTP id 0490CC00B082;
 Thu, 03 Dec 2026 06:19:02 +0000 (UTC)
Received: from PNYPR01CU001.outbound.protection.outlook.com (unknown
 [52.101.225.116])
 by repre.tmes-in.trendmicro.com (Trend Micro Email Security) with ESMTPS id
 EBBE0C00042C; Thu, 03 Dec 2026 06:18:57 +0000 (UTC)
Received: from MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM (2603:1096:a01:cc::6)
 by PN3PPF4B900EFAD.INDPRD01.PROD.OUTLOOK.COM (2603:1096:c04:1::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 06:18:55 +0000
Received: from MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM
 ([fe80::c284:c893:95b6:d2a3]) by MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM
 ([fe80::c284:c893:95b6:d2a3%5]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 06:18:55 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; none
X-TM-MAIL-RECEIVED-TIME: 1796278737.965000
X-TM-MAIL-UUID: a4405447-f7a2-4740-9433-d54ec837f57d
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FLGx/4O+/doaG+Bny4Q5Y221LVIhkrxM2eoEAEBB6PNWeCg0Y+Dc1FIcYAn1zxiE/hpjRYI3atxC2oRJulZHSY0ofF7zketEJm06dVLPG6OZftOmgK6Q+IweFtnpKQ77P7T1JdhDwlIVWDA3XH/JEmP+2rB0lQjyQNP89Ll7ZuO/cBRfFUjcoq+P/tmuMcTKdvc8UjVgRvasCM1r8ze4NPq/6Z7FZOonGMIbLIhO/HYKI6R/G1UG9W3dzP1MgOj9XVEo12zSyEulh8i1FL3c+2+LgNubn9UluD7Rw09xvEgixNkkWIf3YRLA9HwWujpBZ/HPQxiMuhyURgdVvzGIQg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dZWbtppQz0I5z9JBUF34uHJ7eWpdKLCUeJs8GVV+5FQ=;
 b=ovzTIQQDIjjGnaBp6kXRKXTEA0m58e4JzhKw3oa3hRuhzf34q6XF+B/o4I+85afyGjGoN1lfyaATpLHNeUt7PR8690NHZVvLTo7AsPVRIaatbChd/RuguGsC12ymNDGj9wj9Pvj4cNhWOWzQCI/PsfBuWccLVlbll1BPsE9qoQXeM1jFoUa/gaYd/sJP0c8aCm/OB+latSTXet5cQpfgknBDNxAmebITZ5n8jqWBixW58B4LMKHSL5wKPJZJRN9/7MflnXXwoEUs/y8yTxz3WQDSAf/jTRGouXebM1HFV9JX+oTF8QD8E0aaOQrVBWTs+0cBv8xMD85Tqg9g6TJbgw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=electrifex.com; dmarc=pass action=none
 header.from=electrifex.com; dkim=pass header.d=electrifex.com; arc=none
From: Anandu Padinhare <Anandu.Padinhare@electrifex.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Jan Beulich <jbeulich@suse.com>, "andrew.cooper3@citrix.com"
	<andrew.cooper3@citrix.com>, "roger@xenproject.org" <roger@xenproject.org>,
	"marmarek@invisiblethingslab.com" <marmarek@invisiblethingslab.com>,
	"dpsmith@apertussolutions.com" <dpsmith@apertussolutions.com>,
	"teddy.astie@vates.tech" <teddy.astie@vates.tech>
Subject: [PATCH] x86/EFI: don't let the EDD disk counter wrap 
Thread-Topic: [PATCH] x86/EFI: don't let the EDD disk counter wrap 
Thread-Index: AQHdguoVKpAU+y5HD029Ugiwxz2S2g==
Date: Thu, 3 Dec 2026 06:18:55 +0000
Message-ID:
 <MA0PR01MB9217F525C3DC675F35DBE07FFD4B2@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
Accept-Language: en-IN, en-US
Content-Language: en-IN
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=electrifex.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MA0PR01MB9217:EE_|PN3PPF4B900EFAD:EE_
x-ms-office365-filtering-correlation-id: f33942d6-a823-4d05-02ac-08df51054f56
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|38070700021|10067099003|56012099006|261026140227099003|261022075727099003|261021135927099003|261028144727099003|261022105027099003|261021123027099003|261021121427099003|261026121527099003|261102123227099003|261009223027099003|18002099003|3023799007;
x-microsoft-antispam-message-info:
 Kc+AnC+1FqOYnsjbRq+0gbNj525bwIaT9WfQ4xC5cXdbQ1pOI+qgQmwhRDdc84RYzqLaWFNmqH3pCxXo+xx+QYWADrBqrvQ3g+5GjjznElmqVB0/+gJIaQ65SgkwKwwSyz9KYgGrRRUvz5toSyIB2pYPbmgHqA/ZsoslwVnF5E3GWsxMXakqjbTueeS2qyCAkKODcf/0ae9iJpxkzCivj2ylIpxEn1cZmMrSzRtAVioZjmXZ6x+Ok3WBvqZ5X2TCO/pv5JeDkm+wkZUeUZ9Ox/6QAOHWZN+l/KDvMdUUKmgBrezQl2J4GWqJmkvERMswpud/NoRuoHlI2hKCu0b8wU+jiLHy4cH622889xPVN6yLFFfwC+oEsGNcol5XilXZn0xxrXAES1dtOS3ttWbNej+eAhORGjD4g8HaorlNc5Q1ASuwGhXbCNdfGHJ0WRfApxqpKWbbaqbMp9yLxwQw2vOrxESVu6ZUL8gqsGdPXQmVmRRwxiGaLGJgYPRzm5kdKWggsmAzO3v3aadwCXQhw/GG+jTNLSi5LpjvPnUuviw4yfjdPLPve4Q9tmdQ0hEoiGgqaKXKpFZKWJJQQW6YX7va0sOcIPek9Fe5teHYxOcPM1p37JQE2/D/pcDwHUpgjZx9n8wEXJjxctyiF1BjKsm63is9KxvNByCrU6jWq7so90AttS5X5rhxvXWm/9MOiXwhXlHMS/qJvRbT7DTOvGLo6BgbGiMJsiQn23PqY4U=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(38070700021)(10067099003)(56012099006)(261026140227099003)(261022075727099003)(261021135927099003)(261028144727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261026121527099003)(261102123227099003)(261009223027099003)(18002099003)(3023799007);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?EXk6/Wb25gr75Pvc2uB7K3jtJPZZU6gzyJLlXkqLIymNgOsTLHz8g79zLh?=
 =?iso-8859-1?Q?Fl0q+1EIfZocOIeYmOasDdIEnX4zZbqMEJtMnlBQNYZAlZP1OzGszbFBS5?=
 =?iso-8859-1?Q?CQxvGMjBrtgZvkhI8/b4nLjmFzh3+VpiiFX3gRCasLwZHshgwqxuvjSiFg?=
 =?iso-8859-1?Q?IwuL3MFMo0ECxVGNi6toqIqEfHSM/MlMq4ogMLvvyAwnLuITDukekIKA9+?=
 =?iso-8859-1?Q?iRnEB0KlaSWV/rGdCm8/3Brx8bn3pdPB/B2mlh2Vca949vLnb+RJqz37Ui?=
 =?iso-8859-1?Q?oGS+x05b5QyCzghZWeNNrFSnD485ixNwxyTol2r3pzpVgDtOKDr+YA6i7v?=
 =?iso-8859-1?Q?gWLmCg2iabLXqYB+5CvK/b9O9PfEKAkQGxabA/r5b6Q/mLUJ7DZIA+jK5n?=
 =?iso-8859-1?Q?fwPIURrcBVc60hvO0xjh4cMQMsdt8uDjRwCaXMXUroVP4oK7lHoH8ycQH0?=
 =?iso-8859-1?Q?EaeNER1KQgCdybGZ3sPxdOZaDhxdSLuh1vPp/L3ogCkGLnIAIRRvETPUA1?=
 =?iso-8859-1?Q?ymdqFYPGckqBZRAu2XSM6TJ+EOMknbjPUD/ZxdgA6MoIol2qDHZZ3ZeYMl?=
 =?iso-8859-1?Q?JZhrKQsUPBeBt+wpzM4JeTfUXLplBs4GoR2p1HB8AuIHAA2BpeLi46moQW?=
 =?iso-8859-1?Q?T+T/37Ej+1Jxczvy2hoyV5FpWq3gDm9ZJIsnYL9UAkXWN2quZvcXsR56c5?=
 =?iso-8859-1?Q?8tAehOd1oP7uHn3G2bPpZdFfNMoPvsw5Ky+envI4w5Fk129KfhTOgmzv/p?=
 =?iso-8859-1?Q?eosVbMvpBS5oO21Wjo0yyjh6DoxUGOm6UIuWpHBeWjUbyo+Ba+GY0gXeI0?=
 =?iso-8859-1?Q?5jgj5jMKdtldyUgcUK3TOyInM8KquwgzrIOLFKY6A9WhGsPyacB1uu9M55?=
 =?iso-8859-1?Q?mgn+zo3FARZpLVEu9La/kf/qKFQSm4z3GaICrtJqgk9FvrZDkhThEcbtDS?=
 =?iso-8859-1?Q?KoVs+Z+3vuMIaIcj3KhLpKwiCYzhpPJfFQ96lH2GP2DDG07wjKpvnYTzY9?=
 =?iso-8859-1?Q?fqQ7evRhvCOGg5ieAIoRy5m1RLihTbZu3rys+8gn87QDL6xQQJlEKJ/Ceu?=
 =?iso-8859-1?Q?lVuUTqh//xWHJEovgRmpPsvh3BJGKQD9QBsa5HZDWrsqzM1zCyjIOxpXjd?=
 =?iso-8859-1?Q?IdQULiycrO0yNde5/reOBnTYKJA82I13q7NE1arsYt1UnZhcQI8I3fov9f?=
 =?iso-8859-1?Q?xrQ+P2MWR++n/nXy87Ay7muEMIXhN7mhl3fL/eo043CSfs/9EjwFqxyeb/?=
 =?iso-8859-1?Q?N57sGnVBkhB1YHQnAfvCa0qKZk8lK+87kE7lZIe1vWmqctsKVGXzI+2LH/?=
 =?iso-8859-1?Q?MmU17mvl305OgrXEEciOHhZFziDVTrgWn5UWAwb/FJRjVmnJ4tPk1TecOo?=
 =?iso-8859-1?Q?1GL4aj0J13u2+VukAE1PHsTL6GKcYCF47eH3svg/zn5KpgiTJUtawloe3f?=
 =?iso-8859-1?Q?kB0eWWSuKrsI6/btyNbojoooEHtknOHfRM6K3Re3meicnCRSzjCwW8GRgi?=
 =?iso-8859-1?Q?IaOUsKafBhGT4xj4JuV0EyXT6RbtxIYC27q0CX68dEhL2Xn+wdJ7oc5Iaj?=
 =?iso-8859-1?Q?jbxHQO3cCw1Qe3W0wBVH9/9LqL9eQ+7r7GYLLG67rro6UZSpy/rFauELVv?=
 =?iso-8859-1?Q?l0D7oUHHGJcoV0sBs4YS4vnsPsk9hfqHUA2t+29vBhMb7+QUO09fWKna9d?=
 =?iso-8859-1?Q?GVc8ia9R0ymA37tCgahlBVfIZzeKyqdZqg+IAWQN1S2RhtsJast2Lj+F4t?=
 =?iso-8859-1?Q?Z+uAEinnHXuVypaRXSj3XPQ98Ed4moVQkXJqTeNPBIDX/KN3Us5PohbH9B?=
 =?iso-8859-1?Q?8ZjxL5e3Ol2dBZcLW/JVsn6KHv/b4s8=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked:
	HXRqgtpuJ1B5oy0rIdDMDPJb3TqdEaUNy/3GD4Kd8mboLPCZdB4nXiTpfWD3+wurL0klPeN3W4kp/OHLtC5OqfTzJqSUMwAZIgh/zNe10ktW+7N3NDgE19ceATo/g4JiFiis4AZh6IYgq40zQ/AiPlzylqtlCpq0silxeT/Wvgu7M2wYTFPHTbCNRg4IUU+KwIfh845ie9SMJqsKQlWoUSn5V+0rLVFM782AFJxVTwYKH6YAizwszjYb+8NvPxTYz2ei3G7aBgGRI81O4mWwZvdgoK0GykRc5zNp1KBxuJdggRGymW82Oa9oRfHTBrgsK7vdcIDZx1yPHsGJRD8RzA==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	kOJxh/OR5K+banhl/z+GiZ51mp5JtXQosgsIb9HR+rtAV78e2X353IrbKNTUPgXj1x4aW9egmiXT55Vfvw7bT+jOvNNtxKYmuf8Bd9GjYvSeBZhPsn5gRIUPXKXlZ+DFpFKIDh+RiQu7XwPZn2Sp/aRftm94XM3/TsjcIgWwgGuL/mr2oyq+XuNSfPaqK5WkL3hSu7w3dBAreJVQPOViyd9m5RI6StphKWbwuGpvu3I9ff/YddTycgKsoMsP+RadhinYMuFjjteo7IbOBvYQJmKX9m6/wk9n2Xrm22sOLZGyVF9ipFx040WByVvqm1aHOxmgc6Lgk9NzEsXL5j7c2gq0BkpbBW6URSIRwoNeBPxhH2/kFD2yPc3iac8xzrhxbeQ5AyeiTQ26Dor0erjyBr2lcU4loyp1rREJr+JTLgYYnlGRADzwBOZSoE5rExjfv00Gg+r1+dZJqvQedCCTdyl72h6PgK/0Iq+Vw8BpCc+GViT/ePas484ff0wabIZHaLn2Y2dloHdrvqfuosy2SbGPOWK/FM0NQymrysREhjH8r9omqP3jz4mtj8AkCg3pylf+TQ9DCfNDtTX0iqV09E6bvrdH1NroQl/wT8XVCw4=
X-OriginatorOrg: electrifex.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: f33942d6-a823-4d05-02ac-08df51054f56
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 06:18:55.7323
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: f2626450-e675-4872-bae6-db17376f7643
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: ST/oV6okPVioaL/UTiuDo+iw/EuFVpBDm5gRZntrLm/5VAA/JtrbrpCcfL2ra1sXeDmfxQJGM6oHBSfc16IPCWKQVkeCFFVZxK6fZydexZI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PN3PPF4B900EFAD
X-TM-AS-ERS: 52.101.225.116-0.0.0.0
X-TMASE-Version: StarCloud-1.3-9.2.1014-30358.005
X-TMASE-Result: 10-1.437300-7.000000
X-TMASE-MatchedRID: 3YnC5CuK1rqXSzkeZQk9rPGNYAx7C5BCF2DfkCNM2TFVXS06Yzoy5XsT
	1L/lHBmE2azzZyFeC4hXZkvct74o3zpUmShWL8982QucmhoAP67nU9cwv2JnOZdigZi17dHqjQ/
	rCT4UafZdiBhvlhPjh+Vhwf9nn5e/wui2PufQomtZ8cJol8IyRNzoQlvZdt10O8WOuwzgKPaLz4
	gav4lvdTKT8fDhc32N2Ev6ddCSnueJnYq93+2Hi+T5AnjO7TXtUd1JKREWJmTW6I4Shu1jquihC
	Tu0kel4rOgtKN46VjcLgXaeIFHdZeerSjt0aAEbgngGSNsNcydaOxpgjiWHdYsAMg/4cQi8lQnj
	927IBam51rMDNoG0RwttkmK214sMp1PA7qULrsEOORsvTD2LdA==
X-TMASE-XGENCLOUD: 3db440aa-ddea-4d7e-b74d-1228eed3a18f-0-0-200-0
X-TM-Addin-Auth: fMpTrh0ttKxK0YmZU8znH6ENuX9fzgeMm41ldXMZ0OjhKHUpD1BPfX5MBCq
	rPT52uWW4d+B/fUPL8TXYXPr9+fOHlWe0Ye2HWPiN651Cv4NMYYdJxT9AuhMTBizmD84qhLkcEc
	MaKJl+k8ZRi6sS0ToDHq13Qa8SyiijvV5AE5+Jang5yzHq33xZjr7tNWU2ipTLvf9/2MDCcOmHr
	oQioW1C+FJDvcbO066sFB6RtcFOaYon8VZOAMVL6y1f7sPP9GUvrOtfSVPl4oaKNrVaCSSCjjNc
	01C0nod7GAI0vsJgAibE5dIzo0rIWc+EvjuZxJdfMsaoM2KqHGKs/YXepQ==.dxJb+P1/axB51x
	mmsuPhQ6vVqRSy8KA7/bZd87PeWh1HWxSnhaeFeidIgU53RHNZON7SC5567RDtgZs7VXxxQAeJO
	V4U0ewn4Pw20XRDXQLKrr4RrWpvHoscd2k0z+oq35Y693hwQXIIJUrMqdjjjqMrhcxJX1Glv3ZT
	9QwU8OBm1U5c4JR1sIlsuabtWkgAQrzlJHtxZyCuooQ+DWlLQoNSht7E7vk0HN3jTOFSNInynDf
	sapNZxXgTOZFKvjw3lYpVPPjH83eFz4+AiCeJBAJjRtr3IDUvnrNvxwpDWxdFGMG1Ktg+VsjSqf
	VpgY/21JqE08ApXnfKFVcLJCSHGg==
X-TM-Addin-ProductCode: EMS
X-TM-Deliver-Signature: 517DEB5C18531BB5D755CD619D85BDDD
X-purgate-ID: tlsNG-c1860d/1796278744-D477387B-A4762B54/0/0
X-purgate-type: clean
X-purgate-size: 2521
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

efi_arch_edd() increments the u8 boot_edd_info_nr once per candidate=0A=
disk, without bound.  Disks past EDD_INFO_MAX are meant to be skipped by=0A=
the "boot_edd_info_nr > EDD_INFO_MAX" checks in the device path=0A=
handling, but with 256 or more disks the counter wraps to zero.  For the=0A=
256th disk "info" and "params" then point at boot_edd_info[255], about=0A=
20KiB past the end of the array, while the checks pass, so its details=0A=
are written there.  With xen.efi that is currently the alternatives=0A=
table, and Xen panics with "Unable to apply alternatives".  Later disks=0A=
overwrite the first entries.  "edd=3D" can't avoid this, as it is ignored=
=0A=
when booting via EFI.=0A=
=0A=
Saturate the counter at EDD_INFO_MAX + 1 instead.=0A=
=0A=
Fixes: 51f03ec421fb ("x86-64/EFI: construct EDD data from device path proto=
col information")=0A=
Signed-off-by: Anandu Padinhare <Anandu.Padinhare@electrifex.com>=0A=
---=0A=
Reproduced in QEMU/OVMF with 256 and 260 whole disks (NVMe namespaces):=0A=
xen.efi panics; via GRUB/multiboot2 Xen boots, but Dom0 gets wrong EDD=0A=
entries.  With this patch both boot with the first 6 disks, and with 5,=0A=
15 and 255 disks Dom0's EDD data is unchanged.=0A=
=0A=
The only other use of the counter in the loop is the fake device number=0A=
of MBR signatures, now 0x87 rather than 0x88 and up for the 8th and=0A=
later disks.  Neither matches an EDD entry, and Linux ignores it.  If=0A=
the old values should be kept, a separate disk counter can do that.=0A=
=0A=
 xen/arch/x86/efi/efi-boot.h | 4 +++-=0A=
 1 file changed, 3 insertions(+), 1 deletion(-)=0A=
=0A=
diff --git a/xen/arch/x86/efi/efi-boot.h b/xen/arch/x86/efi/efi-boot.h=0A=
index 8bca03a66b..b255b01fa3 100644=0A=
--- a/xen/arch/x86/efi/efi-boot.h=0A=
+++ b/xen/arch/x86/efi/efi-boot.h=0A=
@@ -398,7 +398,9 @@ static void __init efi_arch_edd(void)=0A=
             params->bytes_per_sector =3D bio->Media->BlockSize;=0A=
             params->dpte_ptr =3D ~0;=0A=
         }=0A=
-        ++boot_edd_info_nr;=0A=
+        /* Don't wrap, or the checks below would stop skipping extra disks=
. */=0A=
+        if ( boot_edd_info_nr <=3D EDD_INFO_MAX )=0A=
+            ++boot_edd_info_nr;=0A=
         status =3D efi_bs->HandleProtocol(handles[i], &devp_guid,=0A=
                                         (void **)&devp);=0A=
         if ( EFI_ERROR(status) )=0A=
=0A=
base-commit: 77ff75d3244faa2bc083c0ba8686830f8de30d9e=0A=
-- =0A=
2.53.0=0A=
=0A=

