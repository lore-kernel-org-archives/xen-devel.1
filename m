Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B489F606A31A
	for <xen-devel@archiver.kernel.org>; Fri, 11 Dec 2026 11:21:15 +0000 (UTC)
Received: from list by lists.xenproject.org with outflank-mailman.1523713.1710364 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbygB-0007ac-BY; Fri, 11 Dec 2026 11:20:47 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1523713.1710364; Fri, 11 Dec 2026 11:20:47 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbygB-0007aV-7z; Fri, 11 Dec 2026 11:20:47 +0000
Received: by outflank-mailman (input) for mailman id 1523713;
 Fri, 11 Dec 2026 11:20:46 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Edwin.Thankachan@electrifex.com>) id 1xbygA-0007aN-0N
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 11:20:46 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbyg9-00Bmge-6I
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 12:20:45 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Edwin.Thankachan@electrifex.com>)
 id 6b1bdc89-bab6-0a2a0a5309dd-0a2a4506b470-26
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 12:20:45 +0100
Received: from [3.110.59.161] (helo=repost.tmes-in.trendmicro.com)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Edwin.Thankachan@electrifex.com>)
 id 6b1bdc8a-195a-0a2a45060019-036e3ba1da59-3
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 12:20:44 +0100
Received: from 52.101.225.88_.trendmicro.com (unknown [172.26.73.106])
 by repost.tmes-in.trendmicro.com (Postfix) with SMTP id CC7AFC000DDB;
 Fri, 11 Dec 2026 11:20:41 +0000 (UTC)
Received: from PNYPR01CU001.outbound.protection.outlook.com (unknown
 [52.101.225.88])
 by repre.tmes-in.trendmicro.com (Trend Micro Email Security) with ESMTPS id
 A3BA7C00043A; Fri, 11 Dec 2026 11:20:37 +0000 (UTC)
Received: from PN3PPFE3DC47779.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:c04:1::52c) by MA5PR01MB280969.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:243::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Fri, 11 Dec
 2026 11:20:35 +0000
Received: from PN3PPFE3DC47779.INDPRD01.PROD.OUTLOOK.COM
 ([fe80::445:d315:7be0:66a6]) by PN3PPFE3DC47779.INDPRD01.PROD.OUTLOOK.COM
 ([fe80::445:d315:7be0:66a6%6]) with mapi id 15.21.0709.009; Fri, 11 Dec 2026
 11:20:35 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; none
X-TM-MAIL-RECEIVED-TIME: 1796988037.670000
X-TM-MAIL-UUID: 5b451e93-d831-4a0c-9a64-c0049b1ba3e6
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EUPsLUQ5Wm0EWdiBvwQBUjJhMsn5BHQ3GuBKZzVzylV82UKkF/bZoySaYn+WI3A9Hr6yGbqAb13Lr2EXA/xO4u00MiZVH8ayp2CKTsCRphoxhTYAk6HoBlYo6tj0ZtlXXRTNde/cDiMNMUWc9pq07fpbnDhYPJOhoN0ZpRiUOkAUgZf+GZpFiuGPUQjaa/InRQOGq3ptlcsPOpvvObjsf+3M3xfdFUEK9zNDbK7PFMNRQqsqxluzCMekQ92QGX340cPT+jwRj3+CgfvliSmNHWNfxU+9UVwG44z4tbw68aLLNf1uru8929cWRbcZb4wtyEzP9JZXivhtaK+1Cl9JgA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YAIAsBwCIe6FKdjoy6xVFWy4ILQ10ywNRwGm+IgWVmM=;
 b=SPyGJZgUJbg4CDgS8AJ5hqPo2p+utlQ9fvZh+74srGVDio/mglh4a0I0U23t+2P1JRIMgg3VDlHaIeuQLlwui++UP0OR62i431JL2tDaZJt1gTrQg9yj1c99aDcbYo2X89hUCfIU2Lt3acuBhSUDO0yOV4nKnZrCveTnNyRQRakZ+O0E4lbMURHdjYKvEtgs6ClVLM1oa6DkOujCAEeiwdPr20c5Qc0EkXucH+wPqwI6yQEF0cIzDepbNLlbmcBxECB1mJG69BD/eoVP4YgYP8rrZzcyaSe5RqhgUF5YI7bdvjhyS/x3dwlKZIBR/E5tVqDlUSqM2JYy+esTNkOaKg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=electrifex.com; dmarc=pass action=none
 header.from=electrifex.com; dkim=pass header.d=electrifex.com; arc=none
From: Edwin Thankachan <Edwin.Thankachan@electrifex.com>
To: Juergen Gross <jgross@suse.com>, Stefano Stabellini
	<sstabellini@kernel.org>
CC: Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>,
	"xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: [PATCH] xen/gntdev: split dma-buf segments at bus frame breaks
Thread-Topic: [PATCH] xen/gntdev: split dma-buf segments at bus frame breaks
Thread-Index: AQHdiVYhiWZzrejP30mSxmgo/GX83g==
Date: Fri, 11 Dec 2026 11:20:34 +0000
Message-ID:
 <PN3PPFE3DC477796FCFBED78B4DB3D2A00EEC532@PN3PPFE3DC47779.INDPRD01.PROD.OUTLOOK.COM>
Accept-Language: en-GB, en-US
Content-Language: en-GB
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=electrifex.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: PN3PPFE3DC47779:EE_|MA5PR01MB280969:EE_
x-ms-office365-filtering-correlation-id: b8e869f9-8e1b-4171-148a-08df5778c6a7
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|56012099006|6133799003|18002099003|10067099003|261102123227099003|261026140227099003|261009223027099003|261021121427099003|261102130727099003|261021123027099003|261022105027099003|261028144727099003|261026121527099003|38070700021;
x-microsoft-antispam-message-info:
 Yvaf0ngyb8C2caH0n1GhxFKdMrk9z5YEZg/Xch4e722QUglROXISscaRHwBynqJlQmpZZRnRaMDpCQ6zp4guCWlyXTtTMlL8QNZBuR8jax6+na5QqYjiULdw6ZSQ9ovlVjaUB+Rj8SCljAiqVhCjeBEHm+Hna8Efz2BZUwIWvHUlFMinaTk86hZfOX+kIkLJpdv5/15zAOA4WyxSG6yASlpnWuhBj0g8yn3qzmk8FFvCAScMe6mlSkG3ZmkW5rVqTZBneEum6g8RsSHy3mRK3dMozxhFMmM/cGjaIOxvICtAt0AP4t7k68F6MhJ5GXFuZjHN9FBU7MmKoAmhLgAwfJBChRPndSnhcgvXq9AQA0QBMyPDpMXPbXwiR16JFEW2FVw/xMy02029kcRZfM11UiASmsISeU9QsoGCfrZdQEyjAg/MPmuU6EXw2Y3iHJNE2ZKKztTF9yT1mxLwCCs7qUbdJMbmHiDafjtGaMYJXxlUAhPVqMNk52Afw5vkBRMdfBtd3+c1KEMY2ZXt6GjXgXGf3+u7bTBqD2xvXHA3QGNqxpc43LUVXzU29DR0bdezcXHppCHtF6XP7FZO9765b1iPNmbvGj0UrcxNCiUkTs51mNuhAN1Adw/+aQ6EPHqBoulhAfbXusG4iINDCMdEaopm8ylxBgOzyptMG/Qz0FCz6Qvp/0ESugoOZDt4bfRRoxWdpgYzJxsTo/YDX0FJs5hphlu/umgtPXvUUtMrPP4=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PN3PPFE3DC47779.INDPRD01.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(56012099006)(6133799003)(18002099003)(10067099003)(261102123227099003)(261026140227099003)(261009223027099003)(261021121427099003)(261102130727099003)(261021123027099003)(261022105027099003)(261028144727099003)(261026121527099003)(38070700021);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?sWV5hbBiPfQYtPMC3kTcbjutDSrxXqldd1z5wW1UJjVEAM4pJG6eHjaUFY?=
 =?iso-8859-1?Q?lLHrts0qVdW2QTXp3zsHFqECazfHzo2DvllPdOCGEfHZwWa6nXfE6hnp/E?=
 =?iso-8859-1?Q?bWyJWiT2AFEfOIih+MeTDUayNCV7bcMj2GNPwK0H5oyiioUNfFTm3lgG3H?=
 =?iso-8859-1?Q?SXVJB5IV01/MYOtxfwwPEug5m0Oy7kEa+IPv3/0GxAAobX/16HIK59F94J?=
 =?iso-8859-1?Q?7DwWodAP83q3yk1Y4OmLFDXfKEET/wwiMxRGdfmtwuVesnv/2U+Zn8VHmn?=
 =?iso-8859-1?Q?cjKPXInkNm+Xi1bSkR6YH/dfyyc7uN7EATlFuf/VSP1O2jgd8TnPG9yPgY?=
 =?iso-8859-1?Q?fic3SBHm0mL0zZSDcrq8ExNcu5c/WQSKztClPAkNR/T82moso0xuVzHhNJ?=
 =?iso-8859-1?Q?j+tNKdLasXM/erg++iejG4Z/CMQc7QsrSaLnblEHUX2I8mUBb+iDv+0uur?=
 =?iso-8859-1?Q?pHs8ZAkdcZrJ7dMakA+NiDUIm5vXElY5B/ly9oBbvRLO20gfN4Y3cT2jMD?=
 =?iso-8859-1?Q?ULBOIZbmSFIBmhWrgEPylGiztWf7/uQmOKMWs0VEUsSLtPfeSJkqu9kDWE?=
 =?iso-8859-1?Q?DpndcCujXU89veW6HqgzgFwtigD5vjZe2q7+nOAq78qbq6UDSMAVjzbSqS?=
 =?iso-8859-1?Q?2CL8NfMMIZxxy/gt2VnFtY4+pOwMKO5mG/9kLnb5hpHveDozbW5aqI/gCs?=
 =?iso-8859-1?Q?nm4H5Nl5Bc3Al9wG0b6gVsXasKolW9Fkg0vHII1jC5dY3n8kHK60sv8FfA?=
 =?iso-8859-1?Q?skhupHFrvlK278fy2A//ti1+FxiGDY/UCm+acwc9+w3mgJ/2P6ykovaykZ?=
 =?iso-8859-1?Q?SgdIGvixKYOW0wtiu4Nwqmqmf/s85fsSzKXNqNrBj7vDaPqxAe7hni12Hp?=
 =?iso-8859-1?Q?CMsIktgTjxwVugIxjXtUcYlK2aCfLlcIryeq8x9y8GQLYCYGoqveEFSGXW?=
 =?iso-8859-1?Q?zostfUnFTdPDjQ2E0Tv5U5vwT8JvvIt4uMWgE/ptZMKTdahTIKea6YraaJ?=
 =?iso-8859-1?Q?fDYL2nFUmvoEVaToaiYwrjIrvtChHTYQ8jyBvWjyJk/G+2Ru4OJEOIQSNo?=
 =?iso-8859-1?Q?28fRGRdHTfeFxj/z0rNYdU9vkBRmyPixgnI0LrWy3z+tcJaKnWQ5H4D2+9?=
 =?iso-8859-1?Q?h63FgxrnbkyShs1SaggdccyzhlwPHmszqLPBDU58brOEFGEh3VcBd/9rmU?=
 =?iso-8859-1?Q?x4Duoz8g1wnCg/yDE+tk+02s4GpuemmyfYIx4+WdTNv2CYpBEmCpOlYY95?=
 =?iso-8859-1?Q?BMVNqNZs55l+fbJ+r6ER623FNlfEyxju++PSATBz5VzA/nuiBsKGXIuF2D?=
 =?iso-8859-1?Q?w5iDC2RbJrsfRqgk90WWKq+gI+HdlkNxMUv1/uBnQlzQA3j4PLUOShtYyW?=
 =?iso-8859-1?Q?D9nV4S1caCLmQbOtOfBtIBRFiZbo7E7Gp7Q9YSfAbJXwCp4KIU2kKQ0dJ4?=
 =?iso-8859-1?Q?TWhoZ9fOSXKE0imDoV56GLdXqUZSQCgIkMJVvgoxMs9tCB7lDChdT35aPE?=
 =?iso-8859-1?Q?wyCr5oFhBzWS+crczhUiGid1HU8mJ4kkF1/jV3AS+ZyhB7jU9Kd/SR1BTs?=
 =?iso-8859-1?Q?mFtprKEN6WHyzfLYbzI4/ikHqbS/sZhrFRKBk4sQd8ZyIEhweDve5AHv2U?=
 =?iso-8859-1?Q?Xu3p+vQKYMBDTTjPru63KeRxfEaAO6qp7iKoD+mv/Chj6kmpgmtB6SaLMX?=
 =?iso-8859-1?Q?kwLjevJrEqAEwf7rklG5LltQf4s2W6GS0TJJ5dzpKWBRpgPf7QLrThkn72?=
 =?iso-8859-1?Q?XtIMgMDN2EOzOqEEIhvZ+gBxk93neqJfuijv3g8w24B9OuILQFe+JXNLUG?=
 =?iso-8859-1?Q?ydHEudsdpq+a2mrNoP8/gMItMeVJekCFRGtzBwZkpCpgu8R9umt/?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked:
	MSNojPgGxmXszEiSOzWCtrk6TBSyowbtC31qMvTQiU+FYQji6aaPZNbQrI2ljfiRhwkDcV51DmGVc68Fho/2X+fdb334n9nuOMSfy6yjMT10zaVnfnwlm3pEbWKlUtDEoKCbuVUZSx2cYeQJsb3n0sUFgAdvVB2RSmbeJCBIUNDTRMVEXqYEGDm6qFN3zbjdLx0K9ePYZC7kXoSoI4WPVSgHL4/4B1OPtbJpo5fnimiYvYYxXMuZq5s2FeHkuA6oOOedxMFg8vWLkERTlUFMeIZHNX5tD6xh3qDLXjfUZGh8bAgRoAT+8JTUaQZGX3IZA1I8TJkzIA5DQH+cBKe6pw==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	OGRafA4JO8yRiIZZJci605rpXqk/VmgzpuBn2xmDkpnSoVksEWqHuUDotef+LehMqpSIgUy5uiZ/sQqxKFhi6OWI9FGVrdaUviLa998b2vHNqS2nbhwDX9TvFzwi3UgeAI13D8OX5ee3Z2RWakt78v2XeHDNHervuh/bo4pEILpvZ3T7ukDi0icad7NeutxM3gmBLee4J15r7uJkW2uzHSbB8oPrirXEYl376NT/fWUikB+r355+5ZN60CAC+xhgMnSaibpPiud7LsKQf6wmkRTq1YTe07rq86TKkeOrdpPG2+kIMbaPuV8UcindGm5m5M3VGPnMhYBN5RtBRgypRcJSng489YcsK7BMSHK9J0bGCCatufnSFecxLDYTWw3n0eG7ZdnTGZN+OZAgDqiq8r6dB0pximN6OfGJifJRdWDp4Ktk74iqn8DrmZLxfFU3nRYpYanbqsRjOx+ByUAyybwVXM9dsx3fbxSk7QwqoF41f6xQU5xPBtD6gAMGQQ7JpDtwnlBG9De0usEDubeF/zbbT/rb+rndJRQURvDuPGFaAPUxWyyTyRENzk/97QTziYZ87OMJkKGtp7NPClM2OrDv8fkggQeSetz6NvxIcZU=
X-OriginatorOrg: electrifex.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PN3PPFE3DC47779.INDPRD01.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: b8e869f9-8e1b-4171-148a-08df5778c6a7
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 11:20:34.9836
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: f2626450-e675-4872-bae6-db17376f7643
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: kIyZJjCeyyzaRC+mJ/IIwtE2qBevKDvQLwuixopEHjUQvAhiPWSP8AwniCxWyBzEhLXDm6zyE55qDhK4k2ghkDSk1BzV6Tk1UktFtUbzECE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MA5PR01MB280969
X-TM-AS-ERS: 52.101.225.88-0.0.0.0
X-TMASE-Version: StarCloud-1.3-9.2.1014-30374.007
X-TMASE-Result: 10--13.474000-7.000000
X-TMASE-MatchedRID: QVfk++ALZherV/xgA2Ny8AoqoYyXWsdsFST1Kl560HXnXTfbYmo88XYe
	CV6lBhH9so//2EOdzEi9v5uXHx55WpuBYEgl4gCviu6u4shZ+fEosWoVRearYWshUDcgZ8ILoMQ
	NBr66IpSafSaKq5WJL4kYtDYmgFFVHG4zK0MKhRafvSRjnTlyXQ2LmwHT7i+nMdqymWFGSWjRVa
	CKvzOY2+Sazff4fhF1ryBnsTzBtwT9kVXqkAXbsiojD85jfNIZqhSf773sopFxg7svMtapLrYUR
	QHAp3zKgoqfgZ3ImpxVonu6qHUoyY4XcJ4WVdYigv0/5BeICovALIIruGHH4g==
X-TMASE-XGENCLOUD: cfab2250-1166-48a8-985b-c07b9ce45506-0-0-200-0
X-TM-Addin-Auth: bES0f2HtKhEPArZebezd5hxloag8VW1qcbVWX51aLGAGkLS6JAhVfXFK3FY
	lieyWgOFfeZYSiaDVHOS3/iDwuAmuajlaWQ46vBwN3UHAP115d5ewtkX68VtinHtoNnEniji+Ha
	iHl/GRbz/1eVPLsuCs5EiZj3iQyXYwbc1sQ2XGe+qXFYazlJM09wziA6bgM6xkOMp/GaskF/HhW
	YOdDzyN34BOvMMBVKhggsBWgiWGnCVbxdX9m4v6kY51my35WljZ09ortZ9VGd4YqpW84if27uqO
	IRGcb0pyteTXahXgd+gsIrZR07HaigXGhoQHWo1Ci74gwDkaznVwsFUHfd0st5blQRNeLmMxVqY
	eMG4=.VGJ2N0jRkV+StNc+F/vzbkWkHNuSDa1t35939BYVw99GpZ33Si3ZKpB5TFJBJBBNFsF2B
	QRnuK0VruNzubaQLSXCXOBb++//du/Jl5o3SUjNzpPqAcTzMoC1HWGG+jJbNhhbfNTk7Ic7lwiy
	Ku9owQX/7rHHzg4aMg/aHxbqNMBDAiuImjRn6MY4KofgSe9gCBSf53SoQQx+d/NdnSk/7V2Gl7o
	n6pETo+J+ZvCPff6Uu3WmMFlGut7yWJvxHQETZQSGPxHwcbn4gxElYShZJoraVpkOSCiJnD/JJB
	CxU2Rk9ma5z8QiAWfBTMwcnyi+Us80I7Pw0zqYCpcHc29Rvw==
X-TM-Addin-ProductCode: EMS
X-TM-Deliver-Signature: 6D8A28098DFBFF8439AAA8E453937E77
X-purgate-ID: tlsNG-16d1c6/1796988044-1ECC577B-F7E7C2A4/0/0
X-purgate-type: clean
X-purgate-size: 3180
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

dmabuf_pages_to_sgt() merges pages with consecutive pfns into one=0A=
segment. For grant-mapped pages, pfn_to_bfn() returns the granted=0A=
machine frame, so consecutive pfns can have non-consecutive bus frames.=0A=
xen-swiotlb then has to bounce the segment, which fails above the=0A=
256 KiB swiotlb limit, so dma_map_sgtable() fails and the importer gets=0A=
-ENOMEM. Seen when importing a 4.6 MB guest framebuffer.=0A=
=0A=
Start a new segment wherever the pfn or the bus frame of the next page=0A=
does not follow on, as range_straddles_page_boundary() checks. Where=0A=
pfn_to_bfn() returns the pfn, the table is unchanged.=0A=
=0A=
Fixes: a240d6e42e28 ("xen/gntdev: Implement dma-buf export functionality")=
=0A=
Cc: stable@vger.kernel.org=0A=
Signed-off-by: Edwin Thankachan <edwin.thankachan@electrifex.com>=0A=
---=0A=
Tested on i.MX95 with Xen 4.21, dom0 and an Android domU.=0A=
=0A=
 drivers/xen/gntdev-dmabuf.c | 34 +++++++++++++++++++++++++++++++---=0A=
 1 file changed, 31 insertions(+), 3 deletions(-)=0A=
=0A=
diff --git a/drivers/xen/gntdev-dmabuf.c b/drivers/xen/gntdev-dmabuf.c=0A=
index 80fc91dc88e8..8596321c1a24 100644=0A=
--- a/drivers/xen/gntdev-dmabuf.c=0A=
+++ b/drivers/xen/gntdev-dmabuf.c=0A=
@@ -19,6 +19,7 @@=0A=
 =0A=
 #include <xen/xen.h>=0A=
 #include <xen/grant_table.h>=0A=
+#include <xen/page.h>=0A=
 =0A=
 #include "gntdev-common.h"=0A=
 #include "gntdev-dmabuf.h"=0A=
@@ -194,24 +195,51 @@=0A=
 =0A=
 /* DMA buffer export support. */=0A=
 =0A=
+/*=0A=
+ * Grant-mapped pages with consecutive pfns can still have discontiguous=
=0A=
+ * bus frames. Use the same test as xen-swiotlb, so that no segment=0A=
+ * crosses a bus frame break and has to be bounced.=0A=
+ */=0A=
+static bool dmabuf_pages_contiguous(struct page *a, struct page *b)=0A=
+{=0A=
+	unsigned long pa =3D page_to_xen_pfn(a), pb =3D page_to_xen_pfn(b);=0A=
+=0A=
+	return pb =3D=3D pa + XEN_PFN_PER_PAGE &&=0A=
+	       pfn_to_bfn(pb) =3D=3D pfn_to_bfn(pa) + XEN_PFN_PER_PAGE;=0A=
+}=0A=
+=0A=
 static struct sg_table *=0A=
 dmabuf_pages_to_sgt(struct page **pages, unsigned int nr_pages)=0A=
 {=0A=
+	unsigned int i, start, nents =3D 0;=0A=
+	struct scatterlist *sg;=0A=
 	struct sg_table *sgt;=0A=
 	int ret;=0A=
 =0A=
+	for (i =3D 0; i < nr_pages; i++)=0A=
+		if (!i || !dmabuf_pages_contiguous(pages[i - 1], pages[i]))=0A=
+			nents++;=0A=
+=0A=
 	sgt =3D kmalloc_obj(*sgt);=0A=
 	if (!sgt) {=0A=
 		ret =3D -ENOMEM;=0A=
 		goto out;=0A=
 	}=0A=
 =0A=
-	ret =3D sg_alloc_table_from_pages(sgt, pages, nr_pages, 0,=0A=
-					nr_pages << PAGE_SHIFT,=0A=
-					GFP_KERNEL);=0A=
+	ret =3D sg_alloc_table(sgt, nents, GFP_KERNEL);=0A=
 	if (ret)=0A=
 		goto out;=0A=
 =0A=
+	sg =3D sgt->sgl;=0A=
+	for (start =3D 0, i =3D 1; i <=3D nr_pages; i++) {=0A=
+		if (i < nr_pages &&=0A=
+		    dmabuf_pages_contiguous(pages[i - 1], pages[i]))=0A=
+			continue;=0A=
+		sg_set_page(sg, pages[start], (i - start) << PAGE_SHIFT, 0);=0A=
+		sg =3D sg_next(sg);=0A=
+		start =3D i;=0A=
+	}=0A=
+=0A=
 	return sgt;=0A=
 =0A=
 out:=0A=
=0A=
base-commit: b3b75d4f18c4fe2f2be3cb718095483d46330808=0A=

