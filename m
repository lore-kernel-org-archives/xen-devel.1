Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12314606A336
	for <xen-devel@archiver.kernel.org>; Tue, 22 Dec 2026 12:22:57 +0000 (UTC)
Received: from list by lists.xenproject.org with outflank-mailman.1545066.1720196 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfyt8-0003Bf-HS; Tue, 22 Dec 2026 12:22:42 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1545066.1720196; Tue, 22 Dec 2026 12:22:42 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfyt8-0003BX-EL; Tue, 22 Dec 2026 12:22:42 +0000
Received: by outflank-mailman (input) for mailman id 1545066;
 Tue, 22 Dec 2026 12:22:40 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Saajid.Basheer@electrifex.com>) id 1xfyt6-0003BR-NJ
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 12:22:40 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfyt5-00GHE9-B4
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 13:22:39 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Saajid.Basheer@electrifex.com>)
 id 6b2a6b7c-8faa-0a2a0a5109dd-0a2a4505e034-26
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 13:22:39 +0100
Received: from [3.110.59.161] (helo=repost.tmes-in.trendmicro.com)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Saajid.Basheer@electrifex.com>)
 id 6b2a6b8d-4cb1-0a2a45050019-036e3ba1952b-3
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 13:22:38 +0100
Received: from 40.107.51.129_.trendmicro.com (unknown [172.26.33.163])
 by repost.tmes-in.trendmicro.com (Postfix) with SMTP id 90C35C000A7C;
 Tue, 22 Dec 2026 12:22:36 +0000 (UTC)
Received: from PNZPR01CU001.outbound.protection.outlook.com (unknown
 [40.107.51.129])
 by repre.tmes-in.trendmicro.com (Trend Micro Email Security) with ESMTPS id
 1ADC4C00043A; Tue, 22 Dec 2026 12:22:26 +0000 (UTC)
Received: from MA0PR01MB8420.INDPRD01.PROD.OUTLOOK.COM (2603:1096:a01:93::14)
 by MA0PR01MB9418.INDPRD01.PROD.OUTLOOK.COM (2603:1096:a01:c6::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 12:22:24 +0000
Received: from MA0PR01MB8420.INDPRD01.PROD.OUTLOOK.COM
 ([fe80::51e1:72d1:6d4:953e]) by MA0PR01MB8420.INDPRD01.PROD.OUTLOOK.COM
 ([fe80::51e1:72d1:6d4:953e%5]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 12:22:24 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; none
X-TM-MAIL-RECEIVED-TIME: 1797942146.109000
X-TM-MAIL-UUID: ab89c136-8c82-49a3-9569-9f92e7dac425
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=S95qoGFS1CzBfF55ZWuO5vZg7tzBeZnu0cjzJSL69Wlyz0E9+H8lSVzePr39GkOXurDqR5IqCJDYLUwzMsc1L+2E8oPZMdwhxVcFn+Dk7b8FQ0ZiKOmi9iXWC3qud9I85qCPBZaNHXI5rTbnkTRcIjCd73zPRWDb9QCM3JLTFW+oyBlgQR76KVEViCJ8eUe/csHUaICUgCO1X+T6UsEOYO5xYtoRNa4+rW1PGTiDt73xLWI1R3WFfoS4B5jPvvwpOSFLvlbTbuRgZk8r5GRZU8HyWcGQu+wCtrTZ4MoLWx89+KDOMARSt6YkYJ46UksgJrfTYKXXAuu4ED2UhYf74g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hGnWjD4XjS67K1iBCQKCLv8OlTW3EEUlLWPAETRkKV8=;
 b=P2vMrzqhtCN40gBNhXc4wbu/RS+CGBJREu1nS2xp8IN228q0sPN0f935TS1gQ6KlLF5ndRrbK8e7rwpEIb81OKOPKw9aRcFEljja59W0mfTSC3jpoL/W54Eu4AJYwwO/l38louncPsd+KfaXwrldWK5KuHByhCHvZDiUMEwyrUSgYmn42cGqfPi709PwUiX5F+UEzIUk+CPFosRAcMJ4uCHwIy7UGeJ1sGs53UOdW9iEKaCeY6uJEOW7zh06e3nWu03lViATEpfFn4LuadA7KS3HmlHv/Z1YdA6r9xY+2LRQnvW7Th0FM3oo8m2rUvKe4sz9soqMQUaP7UlwoyUqOQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=electrifex.com; dmarc=pass action=none
 header.from=electrifex.com; dkim=pass header.d=electrifex.com; arc=none
From: Saajid Basheer <Saajid.Basheer@electrifex.com>
To: =?iso-8859-1?Q?Gabriel_Quint=E1ns_Souto?= <gabi.qs.mail@gmail.com>,
	"xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Stefano Stabellini <sstabellini@kernel.org>, Julien Grall
	<julien@xen.org>, Bertrand Marquis <bertrand.marquis@arm.com>, Michal Orzel
	<michal.orzel@amd.com>, Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>, Anas
 Nadukandiyil <Anas.Nadukandiyil@electrifex.com>
Subject: Re: [PATCH] xen/arm: resume relinquish_memory() where it stopped
Thread-Topic: [PATCH] xen/arm: resume relinquish_memory() where it stopped
Thread-Index: AQHdkfUkJoIi0q2iP0i2XK8eEV94urdo9eUAgAAEK08=
Date: Tue, 22 Dec 2026 12:22:23 +0000
Message-ID:
 <MA0PR01MB842049D30EF1081B1C74B1D6FE58A@MA0PR01MB8420.INDPRD01.PROD.OUTLOOK.COM>
References:
 <MA0PR01MB842091ED0ED2A719D2503F47FE58A@MA0PR01MB8420.INDPRD01.PROD.OUTLOOK.COM>
 <DNR8YPYBHRKJ.2HBC9X78UWZX9@gmail.com>
In-Reply-To: <DNR8YPYBHRKJ.2HBC9X78UWZX9@gmail.com>
Accept-Language: en-IN, en-US
Content-Language: en-IN
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=electrifex.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MA0PR01MB8420:EE_|MA0PR01MB9418:EE_
x-ms-office365-filtering-correlation-id: ee650df1-01f5-4539-4260-08df60263be9
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|56012099006|4143699003|9063799003|8096899003|3023799007|13003099007|22082099003|18002099003|261028144727099003|261026121527099003|261022075727099003|261022105027099003|261026140227099003|261102123227099003|261009223027099003|261021121427099003|10067099003|261021123027099003|38070700021;
x-microsoft-antispam-message-info:
 kEdKJMHz7rn24koEORunK7+6ZDBQZuyc3TVzp5ytnh/6n7l7LfitI2p4kJnmnsFDsT1tR98Nfp8Mnv8qo/Jx+32LPjql6IEjQ4/9Wslun/r42Oxh2MZXmFFTL+FLQ2aTxRamuDV0s88Vbk2x9S7eIX6w2Lk/IzBKE1GcrD5bxg0lvaEXNQW6amCWJG9znphJPuuHstnPpKHckLP8z+22hlcrMhCahP1o887DxpCsxW6+bkU+7/VFEcW0U3TUanUuAdoPNf3h8zhqg5OCQVb2ZmKd7Eik4p9oZDOuLhA/aP2GiQLZ2W/7ZJFJQGF3S4QOY+k5yNN9TvHqa2PlSZORxXP1AUJ5s/vQy+vpioQxyktaSVD7pv/YDqn9Z80VRk5uVY8xNzRMdLmpA/6TPoh4EB2camk3GaG0aPrqeskT1a5/7rG5CTRxNiw1qhl9ScihJx+sZTlgRL4sLVCguQppgswb0tQcVTap49YEaqD8tslAYN67aW8pyzfoFDffg0uyIKcGVG/FpKRvTkqVYkjNXZ1Mq5nbdHAcKioaORGMzKkfRc4J3SZ0aQ1eKh+oleIr7Amv1Cl2WAMe5dHypqAV4rC8Qwm+lt6B7wTpRvVv/wZ17OXocdvl2TQBSqiYC30Iuf1FR93HC0KJJvJVUW9l9AUX4idu2aOvC/eIDsNxQWZ74b64rFLe2++uOqcUO6dZm8OKoMDFsQenRGKuU/4V2yuiaRzK/Y2Rh3VIG0X2KYs=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MA0PR01MB8420.INDPRD01.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(56012099006)(4143699003)(9063799003)(8096899003)(3023799007)(13003099007)(22082099003)(18002099003)(261028144727099003)(261026121527099003)(261022075727099003)(261022105027099003)(261026140227099003)(261102123227099003)(261009223027099003)(261021121427099003)(10067099003)(261021123027099003)(38070700021);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?GkHPMISelKuBaxwz0oiwjArJC6XClc8asyYTfJ6RuURGLiPfZCvjO7TkOB?=
 =?iso-8859-1?Q?OD4UEybjCocnXlAK1kD5aAItDcRztiU+Xibc4odZfpVk9C3d630txRI5lA?=
 =?iso-8859-1?Q?pKc6i1axe1V8LrpCFvZVjZbFJUG6dxrefRtTJUFQlyQR20Fw22s6DGiozG?=
 =?iso-8859-1?Q?QbPP4Sia3yFW6Qs3KwybEGLeDIy52ri3hfBptGp0YmBygL5cjpy4WAqEsr?=
 =?iso-8859-1?Q?IcSdIIsicIIVi5xM8yFnwNmhQU3v55nufSAW1uX0gUt2viZzfkv6b59psY?=
 =?iso-8859-1?Q?j+qCaGMv9wyxzvGDBuFQQvjwGX7AbNbtAAXqKGz0UHL1ROfDPiJBcXk5BY?=
 =?iso-8859-1?Q?KoEqGIb/Vgvs27+oxsvw3dFwYafAKYq29b6/4x3X1kYU4RcO5NUyfPY6yJ?=
 =?iso-8859-1?Q?nG5qQZA6Qzj+ARq0uawk+hxiDqixu//wYi2z1qm8JWFyMNiCZ4qEODq8rH?=
 =?iso-8859-1?Q?pU6on/XlTNmRXEYeS5cUKKU1a99Dxahu98DU3SfwCtaiNvQMzAMr31w7Lw?=
 =?iso-8859-1?Q?b2HgTRFRw1zifBQw4FCIFKd8r+QepfR3ReI7jRSYsGPDPdnhwZap5Cliqi?=
 =?iso-8859-1?Q?Rx7bzbSPQT2kjmTQxO5f75af3EJHEpiaWXC3o6Gc9ylOwbk9gPheFvkUvC?=
 =?iso-8859-1?Q?bdFXxMdHk4zspAsaY45Ef5nv2wAa+raXeLVxza1zV8gDAcYDi/fuocw+/9?=
 =?iso-8859-1?Q?WSNdXa0j/Xr66dqMIuR2PLvF2GiIFbR7IBzJW7b4xOHtWgU/iEcBTTWzgh?=
 =?iso-8859-1?Q?QH61pXS1Vf/4v9ao8RePRCQy9qNi/cLBNMz7utIEFHKNA5GZeT6sxWYWaw?=
 =?iso-8859-1?Q?8mQ1aDFPfBstSph/V3ve+1VDp9uNV+fxynxzuvwoooc9sP1gVpUcn3prnO?=
 =?iso-8859-1?Q?6HEFQYjeAqUtYA+8ejjTSkofqjYFoFESBZ3Wkr9JAEV1iETssT2HdKuyEb?=
 =?iso-8859-1?Q?gBnJeE/KEIwcGVbolDWsTl8+0hm+gVqesozDvVdBiZ8C80OmNifKPBw6dE?=
 =?iso-8859-1?Q?lmJkzPyu5B2M++rwOt3rLW5ICRlJh+fChBHKBT1kgA3hMFMD0NlMBMq7JS?=
 =?iso-8859-1?Q?JnANEtPtGNpfikftvnhJBjrg1ZdMXjqZKxWsmTAfkNyk9cJKjXm1fuY8fk?=
 =?iso-8859-1?Q?n9it3yguS+YItE25SbeAx/IGcqgrsKOjWTDvZl82sjFqQp7I0aURF+Hu/O?=
 =?iso-8859-1?Q?EyE2sxZx+MAIL/nPcFb5i0hap3dekKB2lHEEsqj3xfI8Vl+PO60hIJFsOW?=
 =?iso-8859-1?Q?dQsryntjV0Kukg2E8ZRhBIkF5RB1WlstTZnh/LLUP24bM0mZdnWL7xjrni?=
 =?iso-8859-1?Q?oSRDEuI2lStffngv9FqUEN71Q2NqzNwzWqEWcvVrgGRlPYCNT7kKiXWIat?=
 =?iso-8859-1?Q?vXTtt3ERRwCXgMF9LhzAweS1s+sSVD6KNhgDqEWrk2AI3/zssHB9ywsk7/?=
 =?iso-8859-1?Q?x4VVKxVlP6Q0L2nGn4mpyw3HH1yv02BvWPqxHIqGrdkbpb2A7j5bBKJXrx?=
 =?iso-8859-1?Q?aBTBueZkSPJ1efJpeg3gILW5KvOxvBqMJ6m4NsR/9VIe0HTsPa2PxdqKHl?=
 =?iso-8859-1?Q?G88z4gvhXZRZUjzz/SPUUERbCnFLyVcYtAF6O8ZSchxpUiC4IY1xo70hxV?=
 =?iso-8859-1?Q?SAmVoTeFtF9b57rnBhzZxE+yk0+grwFTdeoa2WOBVbf+/m+d4pRWOI3eVD?=
 =?iso-8859-1?Q?XtdvqkH5rTdfmPGPxo+eTOH6X4t8C+B3T68p0l50DBVDDvjXsgrexUTm2W?=
 =?iso-8859-1?Q?NbdaXRuE3mquI/uT/wvUBbUsT3I6Aa9lDUK6R+FmuAXEqnyVbl5AX8cJh7?=
 =?iso-8859-1?Q?t9Gpcc4LqE6CaL5EsboYl8YtIyAUJMA=3D?=
Content-Type: multipart/alternative;
	boundary="_000_MA0PR01MB842049D30EF1081B1C74B1D6FE58AMA0PR01MB8420INDP_"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked:
	StlzkH2TN2cNstputB2uGriSO0ySsSjYMC7QhBP6UsWakVDK7xw1JRLZqZHYVtMycsnw78FWiXQ58fBL6ZoT8MyRkOPAvGLtyNmOgYddQpE3gdBR8uY+FYq+mfa3P2CgHMBI0xxMn/B2SKXHMLzy1xkeOodR/AZa3+uUB44R50U+yTtpIrwT5u93+Apq6tCFVdwLpgbd+0tEtUjt9rWwCR1lNOF+mlDe5ArVu9pLG090KkppHuqejbmJlPH10bepybGtkvk3cK7S0OopD8J8dxYP2v7dNd3gOBgmXqFQTr/iYVcQyKC3trCALyEAXKI2pLO5338RdtDtXM2SsxYrCQ==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	Hu3370RHDjWkekmownAOYDQuo6X97pWPgl43g4KPt7NgtSDgo8GUUlkFuMCpMlB4NC9KYreAHwnReYfXscQcQHLEu18JylDCWo6gTJfkZU2sbHcYZunuWLuFU/iv1TDBWIU+EnHUxdl8eRGzGEgQOGcwwp5sf8V1U98TFHOyC0HZM2nkOvlCbhFRQCxzgV9wMM5OhIZIcbrgpom7zQ1Pu3PRCIZU9TyOWNx1V5tUXW9CUSt0ITr1kpUyVdSK/zac50KUBe6MckGu0fu4IL1VKOY9oj1OrRcZbSS549RPAciRXe8arUaGyZxQiY7cWLZQZNXupkb6JRbarofWMPDTrkfGVrZQBAsrkCfRKbhPHqPqMf/RSNy0NH8wJQMml6NXzP3ZYfw6vx/Sr2nxUxdVFsOxKwFnSOC/s3FNaZ7oOhVquXjM1+SpzQXSjcC4MzHO1cCg9tu0lbg+sSBwIXg3a7IX6KC2GVX9jI4aI02i8506KsiMlI3IkaXq89NANYb1nIZbc+k7UxoV9Rlpza5cTDCJippt4arFa9JMecwLDPlvds+0dcC14UbOEQ412KPvJEU5BGUNvdjwl/xAr9EzEFXbqTTCf5srXcIw2IHr738=
X-OriginatorOrg: electrifex.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MA0PR01MB8420.INDPRD01.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: ee650df1-01f5-4539-4260-08df60263be9
X-MS-Exchange-CrossTenant-originalarrivaltime: 22 Dec 2026 12:22:23.9724
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: f2626450-e675-4872-bae6-db17376f7643
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 1n3l8gN1T+z1ztl9jrqzjP8SqTS32W8F6E+q9hvfYLuh4V9vgOWJKTuDIHP5Cpk/MJZDgBZQopHuWcC2ZNNmQHV2ONF9pCouKEU7ZGcIY1A=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MA0PR01MB9418
X-TM-AS-ERS: 40.107.51.129-0.0.0.0
X-TMASE-Version: StarCloud-1.3-9.2.1014-30396.007
X-TMASE-Result: 10--40.658400-7.000000
X-TMASE-MatchedRID: oCj5caaCQylCD2A4wqgJuznP3JZqsdOaMKBMviil9LI+UnNfs4iehNto
	OouDyaxnLAjN57y/HW24FGGR0oDv62vrYPwkWEMKiu6u4shZ+fFwmiXfobatoOJuyIv820NCZo1
	NtJkQCWLw3LWt2EINrlgdFZAFLMV0vEQ3AnZS8IQYb3YvdgQQLmgHItrnhZs1KFPKeAGdAcsXBg
	HOcM+ShRwM/XCxzv9o9skjC2OiNpJqVtAPnmDbnTjLNk0TtlIi64sq6ekYKa0cbfCdExcd5l3gH
	hnpAqISoAywdoz+s9KN58ln47PCVQSDmcEQ84RgsZIjJc0QK/bVLrJfyVWkTYuVG0d8rk2TzG+O
	8xqQArnvad8f3Fr9mIPNUrPG2lvGuKkDSYU208My0A0RNhwQa1pMWq1GqY9jKvrv8W62YmRQ46x
	z+yUyo0QpmWpZBqDetH+fqDqGgYr2dqN1baggvPMcSueAbPVJlNA/bMkIkUyNg6Z8oyQPtu7AmV
	tWDTd4Xcpy51iVLT1Uyhd/eKLA5CoNMDjP03k+xGHXQmLU7BnWfN4Q+Eg7Qm9dF9aLjMz7/WQoQ
	ydnDl1KnGzQo4OsMfDodQW2JNeo6LWWRS861V9rAlSpuYY8HaODSWu0oxbKA3+iPIxcfrabQrEU
	PLWlDt84qtWWLowVtjh45ZLWh06jaypQmvohcCDilljGyWFts2R4RgZsli4D/dHyT/Xh7Q==
X-TMASE-XGENCLOUD: f68077b5-866d-4d8c-acf6-715544500ac8-0-0-200-0
X-TM-Addin-Auth: t/eWhHYyHzJPnCQcVI9z+0mg/bx/tP4ttFeYBBl7K0XLRBMsyrfzQL1Zzf8
	QDSY/cnbqSlEFffyAOyuDRET5BVi9a3YGTo/VHT7eZ9qIB2bZTmjGGTWXxwusT92Scf1zD2RlO5
	k5c4UnsofpkRw6hZpKwehTySvo5lQwnu2CEeYegq9QcSsnMEt9QMkrzNwRcZtkTu2t6h2czuruW
	oLji3TC0OZakSIgj5eIY1/w69KUGMjxe8yf/USsLHWwmuk1hCHhk2fCNI13zwVq1//owrjhIk+5
	uUU6ON48afX7DQSN8NXe3a8BbmSV9wkFrKPwllz9R7F8sq6DMN1z3ormfw==.f5CsJ1Th0PL2Pa
	zwnln5O2CXpWjw/cx6C7AmxrwhYQN0pp9oQEaLVk3Je388eNuJbGMPUpeSOqeFv9ki5lO4bEaGe
	aqEgoKCKopWTpmlA1uLNS/TfLser6rbPHqqAE7cJtyqAV3xFmrVac/sbCGcnY9mmIYfc8FnUzH+
	LZfmZ4Gk0/DfvfmyoegqfGIPlho8akxBA5KiyObwjeSTb0mc6Xl/4SdPo6uB2U9IIclfuCyC+E2
	YdRJ1buugflosNdlvn8Qx1h5uNkszn3J7cRTxWxdZZc7PUpf2qUAEn5la2jMhVIr3LPRzZwDg8N
	FSuVxlczs9uAeZfIbPIDf8rrU7hg==
X-TM-Addin-ProductCode: EMS
X-TM-Deliver-Signature: 625A804C945595F138A8C1B0FDA24EC0
X-purgate-ID: tlsNG-c201ff/1797942159-72AB72A1-831CF446/0/0
X-purgate-type: clean
X-purgate-size: 6644
X-Spam-Status: No, score=-1.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--_000_MA0PR01MB842049D30EF1081B1C74B1D6FE58AMA0PR01MB8420INDP_
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable

Hello Gabriel,

Should I send it as another email and change the subject to [PATCH V2]?

Best Regards,
Saajid Basheer

________________________________
From: Gabriel Quint=E1ns Souto <gabi.qs.mail@gmail.com>
Sent: 22 December 2026 17:36
To: Saajid Basheer <Saajid.Basheer@electrifex.com>; xen-devel@lists.xenproj=
ect.org <xen-devel@lists.xenproject.org>
Cc: Stefano Stabellini <sstabellini@kernel.org>; Julien Grall <julien@xen.o=
rg>; Bertrand Marquis <bertrand.marquis@arm.com>; Michal Orzel <michal.orze=
l@amd.com>; Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>; Anas Nadukandiy=
il <Anas.Nadukandiyil@electrifex.com>
Subject: Re: [PATCH] xen/arm: resume relinquish_memory() where it stopped

[You don't often get email from gabi.qs.mail@gmail.com. Learn why this is i=
mportant at https://aka.ms/LearnAboutSenderIdentification ]

Hi Saajid,

On Tue Dec 22, 2026 at 10:17 AM CET, Saajid Basheer wrote:
[...]
> x86 avoids this by moving each processed page to d->arch.relmem_list,
> so a continuation resumes where the previous run stopped, and by
> letting arch_free_heap_page() remove a page from either list with
> page_list_del2(). Do the same on Arm. This also makes it safe to take
[...]

Thanks for the patch, the change looks good to me.

The patch arrived as HTML and the plain text part is mangled, with
missing +/-, asterisks and blank lines, so it can't be applied. Please
resend it as plain text.

That said, from what I could read, on Arm page_list_del() and
page_list_del2() both end up in list_del(), as Arm uses the generic
page lists. The default arch_free_heap_page() is therefore enough, so
I'd drop the override in asm/mm.h, together with its mention in the
commit message.

Nit: I'd also drop "Same as x86." from the comment above
relinquish_memory(). The first sentence already explains why the
pages are moved.

Best regards,
Gabriel

--_000_MA0PR01MB842049D30EF1081B1C74B1D6FE58AMA0PR01MB8420INDP_
Content-Type: text/html; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable

<html>
<head>
<meta http-equiv=3D"Content-Type" content=3D"text/html; charset=3Diso-8859-=
1">
<style type=3D"text/css" style=3D"display:none;"> P {margin-top:0;margin-bo=
ttom:0;} </style>
</head>
<body dir=3D"ltr">
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 12pt; c=
olor: rgb(0, 0, 0);">
Hello Gabriel,</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 12pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 12pt; c=
olor: rgb(0, 0, 0);">
Should I send it as another email and change the subject to [PATCH V2]?</di=
v>
<div id=3D"Signature" class=3D"elementToProof" data-signature-name=3D"short=
">
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 12pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"text-align: left; text-indent: 0px; =
margin: 0px; font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, C=
alibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
Best Regards,</div>
<div class=3D"elementToProof" style=3D"text-align: left; text-indent: 0px; =
margin: 0px; font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, C=
alibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
Saajid Basheer</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 12pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
</div>
<div id=3D"appendonsend"></div>
<hr style=3D"display:inline-block;width:98%" tabindex=3D"-1">
<div id=3D"divRplyFwdMsg" dir=3D"ltr"><font face=3D"Calibri, sans-serif" st=
yle=3D"font-size:11pt" color=3D"#000000"><b>From:</b> Gabriel Quint=E1ns So=
uto &lt;gabi.qs.mail@gmail.com&gt;<br>
<b>Sent:</b> 22 December 2026 17:36<br>
<b>To:</b> Saajid Basheer &lt;Saajid.Basheer@electrifex.com&gt;; xen-devel@=
lists.xenproject.org &lt;xen-devel@lists.xenproject.org&gt;<br>
<b>Cc:</b> Stefano Stabellini &lt;sstabellini@kernel.org&gt;; Julien Grall =
&lt;julien@xen.org&gt;; Bertrand Marquis &lt;bertrand.marquis@arm.com&gt;; =
Michal Orzel &lt;michal.orzel@amd.com&gt;; Volodymyr Babchuk &lt;Volodymyr_=
Babchuk@epam.com&gt;; Anas Nadukandiyil &lt;Anas.Nadukandiyil@electrifex.co=
m&gt;<br>
<b>Subject:</b> Re: [PATCH] xen/arm: resume relinquish_memory() where it st=
opped</font>
<div>&nbsp;</div>
</div>
<div class=3D"BodyFragment"><font size=3D"2"><span style=3D"font-size:11pt;=
">
<div class=3D"PlainText">[You don't often get email from gabi.qs.mail@gmail=
.com. Learn why this is important at
<a href=3D"https://aka.ms/LearnAboutSenderIdentification">https://aka.ms/Le=
arnAboutSenderIdentification</a> ]<br>
<br>
Hi Saajid,<br>
<br>
On Tue Dec 22, 2026 at 10:17 AM CET, Saajid Basheer wrote:<br>
[...]<br>
&gt; x86 avoids this by moving each processed page to d-&gt;arch.relmem_lis=
t,<br>
&gt; so a continuation resumes where the previous run stopped, and by<br>
&gt; letting arch_free_heap_page() remove a page from either list with<br>
&gt; page_list_del2(). Do the same on Arm. This also makes it safe to take<=
br>
[...]<br>
<br>
Thanks for the patch, the change looks good to me.<br>
<br>
The patch arrived as HTML and the plain text part is mangled, with<br>
missing +/-, asterisks and blank lines, so it can't be applied. Please<br>
resend it as plain text.<br>
<br>
That said, from what I could read, on Arm page_list_del() and<br>
page_list_del2() both end up in list_del(), as Arm uses the generic<br>
page lists. The default arch_free_heap_page() is therefore enough, so<br>
I'd drop the override in asm/mm.h, together with its mention in the<br>
commit message.<br>
<br>
Nit: I'd also drop &quot;Same as x86.&quot; from the comment above<br>
relinquish_memory(). The first sentence already explains why the<br>
pages are moved.<br>
<br>
Best regards,<br>
Gabriel<br>
</div>
</span></font></div>
</body>
</html>

--_000_MA0PR01MB842049D30EF1081B1C74B1D6FE58AMA0PR01MB8420INDP_--


