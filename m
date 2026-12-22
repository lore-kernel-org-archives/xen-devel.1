Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2F50606A31A
	for <xen-devel@archiver.kernel.org>; Tue, 22 Dec 2026 10:51:53 +0000 (UTC)
Received: from list by lists.xenproject.org with outflank-mailman.1544885.1720073 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfxSz-0000Lo-9R; Tue, 22 Dec 2026 10:51:37 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1544885.1720073; Tue, 22 Dec 2026 10:51:37 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfxSz-0000Lj-2T; Tue, 22 Dec 2026 10:51:37 +0000
Received: by outflank-mailman (input) for mailman id 1544885;
 Tue, 22 Dec 2026 09:18:22 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Saajid.Basheer@electrifex.com>) id 1xfw0k-0001gs-90
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 09:18:22 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfw0i-005z4w-Ky
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 10:18:20 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Saajid.Basheer@electrifex.com>)
 id 6b2a4054-e002-0a2a0a5209dd-0a2a450cbed0-32
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 10:18:20 +0100
Received: from [3.110.59.171] (helo=repost.tmes-in.trendmicro.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Saajid.Basheer@electrifex.com>)
 id 6b2a405a-f479-0a2a450c0019-036e3babd629-3
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 10:18:19 +0100
Received: from 52.101.225.87_.trendmicro.com (unknown [172.26.63.112])
 by repost.tmes-in.trendmicro.com (Postfix) with SMTP id BE720C000378;
 Tue, 22 Dec 2026 09:18:17 +0000 (UTC)
Received: from PNYPR01CU001.outbound.protection.outlook.com (unknown
 [52.101.225.87])
 by repre.tmes-in.trendmicro.com (Trend Micro Email Security) with ESMTPS id
 6B092C00043C; Tue, 22 Dec 2026 09:18:01 +0000 (UTC)
Received: from MA0PR01MB8420.INDPRD01.PROD.OUTLOOK.COM (2603:1096:a01:93::14)
 by PNXPR01MB6916.INDPRD01.PROD.OUTLOOK.COM (2603:1096:c01:c3::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 09:17:58 +0000
Received: from MA0PR01MB8420.INDPRD01.PROD.OUTLOOK.COM
 ([fe80::51e1:72d1:6d4:953e]) by MA0PR01MB8420.INDPRD01.PROD.OUTLOOK.COM
 ([fe80::51e1:72d1:6d4:953e%5]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 09:17:58 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; none
X-TM-MAIL-RECEIVED-TIME: 1797931081.438000
X-TM-MAIL-UUID: 491f265c-95a6-4620-b043-b99e2bff5324
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gv1GMcGeubJWUmaq86fWaTlS8zJCRvLokNKaL9KjX1wiNN7AZ6IvKCbuDNmAtwXi88sbck7Pom8YRPbam5buBvaq/JzuqyZ1c9lczIdV0QlFewZYFDmR8ix+e+rrIS7Yz+hN/EQ/f36V8ldJfTqOMQFEl13KNiV/1dEz5JsDqR7BTGuPyvFwuFba3hMvBXx1rGw55ngYtulZkyT3WRT9YAmFJnG0A2MsaIGK4tJHkiFDPQS5X3fdi5TlQ2Z2zd8LDlZ7fEy7W1j6Puvf+HGtwghFei7LB5fwWzH2m9va8kTXPPLlwNWXQY/gV3lgqqiAyVwr3aevxaSGED8XNMl2IA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0BxNKAva0MKcBwXtRSZc2yZAQTeGe/+slHAnbqpZO7E=;
 b=ymzZKVox8MGtRp2J6/ywyy6kz7VKN+3f8g15rI7O7sKO/LWe8jzu7GBbEvkG44zuMOi1xkb6OoIAnzyLAhsXu37mEqK64MEUgizQB4T8034OJhIZjBJeUAj2nk19ZPBK16BDJUrqBWrJGHZ1xBX5GuPgwsGj59uhDbLS3IfnCpxfjU6X9QOmUnWonkLTh0M0UVdHIKMEwTZj4TjJesv9CZ3QJgnyd+PD3F4ladoFnxd6aid56mv0TpqDfJHeSB6y+9Z9PTALEppFZOe7OpZXqE8JG/fcLw7+bdHUVVoQjiED/vm1zS36uAt2DhElIGg/yTnI9GkRH3NG5Oo+g7b91Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=electrifex.com; dmarc=pass action=none
 header.from=electrifex.com; dkim=pass header.d=electrifex.com; arc=none
From: Saajid Basheer <Saajid.Basheer@electrifex.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Stefano Stabellini <sstabellini@kernel.org>, Julien Grall
	<julien@xen.org>, Bertrand Marquis <bertrand.marquis@arm.com>, Michal Orzel
	<michal.orzel@amd.com>, Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>, Anas
 Nadukandiyil <Anas.Nadukandiyil@electrifex.com>
Subject: [PATCH] xen/arm: resume relinquish_memory() where it stopped
Thread-Topic: [PATCH] xen/arm: resume relinquish_memory() where it stopped
Thread-Index: AQHdkfUkJoIi0q2iP0i2XK8eEV94ug==
Date: Tue, 22 Dec 2026 09:17:58 +0000
Message-ID:
 <MA0PR01MB842091ED0ED2A719D2503F47FE58A@MA0PR01MB8420.INDPRD01.PROD.OUTLOOK.COM>
Accept-Language: en-IN, en-US
Content-Language: en-IN
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=electrifex.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MA0PR01MB8420:EE_|PNXPR01MB6916:EE_
x-ms-office365-filtering-correlation-id: dc84531f-ea77-4ba1-d183-08df600c787f
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|366016|376014|23010399003|56012099006|38070700021|18002099003|6133799003|10067099003|261021123027099003|261009223027099003|261022105027099003|261021121427099003|261028144727099003|261102123227099003|8096899003|261026121527099003|261026140227099003;
x-microsoft-antispam-message-info:
 xu+iLef8utJouuGLTGWAsgFjrcNZT6E1F9u/0LhaTmgcE21WBbesBY7whdUh8YVfmdo/hycmyPm5bLOM5VgzJhu5ecVUxRytMliyRob5wS3rQWn9xrp4x38Xv0/BLJF3UqkaGm8ry6c48EDIwxXU5nfN63k22tnhxUVALhd6zIBeW/K5KoZMHaGoVaVt8F5mhkMfQ+dOrOwAw81WRqSsW+hyTvKplBpFTQAnTR9ToVnTg4uEFHN31RAVCk0s575lm3g7QfWP4BCHLDL2LQw4QMMihqcqsnWu6XKPtCm4nW7YxGC49A4PzLYKhMAsZMNQXAlqQQ+eCOki6cqX+PWeLKcXjc8MzQfLCQNPTrvfnZH8Y8EyZjmYgE0X/HNhFRbH4GWIlwOTtCKnoDupAzcm6NmICJNaLEFZ+45E61pNrxRDtPtb4GWCUSxa5NsA8oR8qMkg0a6btfSqa9gJqlIhwFFZn24BjCEL46oRx+qtDHhHWvaRBKndqk1wHcYWPaxjU76Lkh5esqdzvqxPVL+vXyTMe5a5Ynvzr9KO2M8I1opl7mQcMAssV85gVj9gKvAzy0htZYB3MRnvfohMrYO/b9J20EqUDp6XQom6tHZ4vLbimJ2zH47j4CdOtWTkvGoNSNRMi9UwXUlVZrsn6IR/pky3eSfbSKZvfpHgzHv3AfUHYR2unC5SVJQXqg23ifoSCPS/l6ekHGLUIu4AuaUQk3+gYSyi3oML69+qhxQTipI=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MA0PR01MB8420.INDPRD01.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(56012099006)(38070700021)(18002099003)(6133799003)(10067099003)(261021123027099003)(261009223027099003)(261022105027099003)(261021121427099003)(261028144727099003)(261102123227099003)(8096899003)(261026121527099003)(261026140227099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?A5sT8D6juIdPNE3Kv7LRTy21y7poayw0NG6gRJorhgZPFT1mr/6fFlWCzu?=
 =?iso-8859-1?Q?Lf43zIAOG6sFJ/o4BhBST9ez0Ly7G/cvR12HmVivzOVgbENc4/1XwvxDaW?=
 =?iso-8859-1?Q?WC7XQnbTbuIh6PgavtfQ1/rCAh1N3McGOExe0/LVRq93DIQ9ayYDkg2pEH?=
 =?iso-8859-1?Q?UOTAhVVwzYlpcV8QwwN3nNacNKxdcCkbkFBYpCpEjDT7GFRUobV90iWWE/?=
 =?iso-8859-1?Q?IKEq8RgfXzUFNDfzzyUZ4d/g17QS+H2YbsfPU3bzbxNI1xhenWPsQUD1Ta?=
 =?iso-8859-1?Q?KShSTeQAOYGgoL9CkJX23rkRP8nIfnhsUclqk2h5swPprQJ0zsuzt7LmHa?=
 =?iso-8859-1?Q?AIxZMXqZiDFe9KxOzsPMb+TA8Hoet518oSj4z0FnDSHiPeGUbQpgWse1Ea?=
 =?iso-8859-1?Q?5lFc1aBPJF/4mAN3c53JvXR97Anup5BCraDFLe8l+8gy6C2wlvab/ib/Qq?=
 =?iso-8859-1?Q?XYtUBHxkJqGdNpu8OmWt1LOCapCT+nsScjwXXEc9pLKDPOmveupuOO0+B/?=
 =?iso-8859-1?Q?FCF60o49cofkDsoy83oANQHCtCaaaZfTiQhvgub1OLYR9968XtjwSPpfUm?=
 =?iso-8859-1?Q?RxnuOOqwnV77/6hriSTcRpTrtOLYqQF/f1QFMJburbGzvecRLsmEY5dRBi?=
 =?iso-8859-1?Q?NyEGdNOTby1YjTVq+p1UWj1W634xai+RUZQ1usDattnxxK69lCp2iQ2RgU?=
 =?iso-8859-1?Q?awdPXuTn1/IaCnwUagxy6JZqw7vQlk1+7dM3YRq4jPlI0H+w7VRpTDj8mw?=
 =?iso-8859-1?Q?VdHnAzbKg5Vb2hDGkkDKUL2WB0WcTbUWbHkcO/WrWn/eW9C9cLJvifSJ8f?=
 =?iso-8859-1?Q?3sPjQmonwMOgU0QJ8ao3Vp5jSo15d1FpWvSN4qxRbQNCm5kt7O1cm56TVG?=
 =?iso-8859-1?Q?TH4+uNUuW/h6QsLp7O3dijdVNYVN4ubftINpX67aUvvJYIBtHt/gXsMp/7?=
 =?iso-8859-1?Q?4ssMsc5Mqd3KsH43jFmsZQzR3q4f8E9avOkLZwLdfZ0/tGGQfyG7gqG/a2?=
 =?iso-8859-1?Q?48QnifFgQN1hKuH+FszvxwlDcz4b6xhBiCSZJOsXayl5DFftTL6iVWtbRf?=
 =?iso-8859-1?Q?JAdwZmM2SFFDjzBwuyTXAAFmc0h20uoVXOWdSqGOKtqrnYvIeALj5oMsux?=
 =?iso-8859-1?Q?DI3CoiCzyBl69FT5wR0YbDG4TK6vVybQ/AIomhRQSSfDIgf/Gn/67HSxwQ?=
 =?iso-8859-1?Q?GyFajhbKNazE3mpt31ljkhLy0KRYnkATYA0y7kaiYJyyVZC1y6YO8V61mF?=
 =?iso-8859-1?Q?tArjrS8kT5iiMw2L0DBCMhWT45vTNRW8WsWAX1OdYEOZwGRENOLSSb80W7?=
 =?iso-8859-1?Q?wPqmXuXAraza8VG3xuJdFYMoCiQ2UN5QZRMFhJuHQGFFV58dXIIeCbZ+vn?=
 =?iso-8859-1?Q?ioGuR0ylAQEc8jSy/f8dKrgbrOfAh6yUycFZNwdZOzSvOisDaJm1Ot5leh?=
 =?iso-8859-1?Q?XNyMW9sik+IpfgZZN7Cn25V656hYiYbvwCqcBaWYuxUqUds8wiViDfYav7?=
 =?iso-8859-1?Q?wqHkgjbR6BeqfGCqNHKPX+XmwB4QlUetyEjFXxM3EHXIAlhlsMJll19vjU?=
 =?iso-8859-1?Q?J/a2QXUre8bxad/Ssf1J+4POfZGoV4PPzmHSMFrT8CWE1bjcGUfapqablW?=
 =?iso-8859-1?Q?6/GwM+astVa+QdqBk29p14QZhQ38FJW5d9Ur2Bg6pGat2nLUKRHwYYRVUK?=
 =?iso-8859-1?Q?Ssuy7bcEAeTq51xUlniXpnlYGQSoBVJP3SUpNUvLCG8nCTyzMxGSdU7FRw?=
 =?iso-8859-1?Q?htcVwpi8DCPIuWkdI/WxHo08r7bo0Cdk3P4UuwO7NqxfSwc4LCWV5PKr5c?=
 =?iso-8859-1?Q?SQfLR3Vm+RU1eJX9W3ichWpIf86jtkI=3D?=
Content-Type: multipart/alternative;
	boundary="_000_MA0PR01MB842091ED0ED2A719D2503F47FE58AMA0PR01MB8420INDP_"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked:
	VdmfCkLX/UT5K8cELWVn9biY76akfrskNr8stg7Y4dr5E11BSILPyzEt2BC4mJZLWkfluZ1JNh19NGGOfYIF9Gxg1b3Vvre3wJ7gthWizoMfCSgYRer58LQ1TvgQiEe9oDRMKshBzIKz8vf+coz7+Vjhf8aWNyot/XfFGNx9n3trQx6yWUffs1WOlJKZ+KSi/2X/bfdwcs7JYLfiiV3OtFyS/UM4KU5Gkt7B+U0aGgdfPVFIWiD3wwOlW57ft2EYIJLJOqkqiV3w1nNGzpXXgGv+iETCvVO47PBGqhTbcrDPV1uknsJc8muXBJI6XVA6ZQo2ZYMIwHcyq/R7ChSr8A==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	45zCeCyzX5AStndpZdnHd18I7XQHPWO+LicFRQ0yM0pGmzf/l8Cvz/c9m1uwdt4jgK/fU2BHgpN7rEeeVhfolDrJjrFSMGTm09t2vRAOYuw9OC4lcQ1393La5zIIfi/QZYT23/Jy2kAJ43XNCMU/6JkrYYFPglTWO7oeC3/SBpdYfgDGXUsijflVLv8FsZeZ8D/VpJyosp+KdZPmfuguy/fDbcqDtFMwqN+qPbvKHAo+W6HSikdiXhZYu/iMgW90TkPw+Q+DJtzAFZsSuHWHUcITsf3adkqkb5iDvKD+nrr8dZrWsLRmvAIfsZ9tOc5BgAW7M/lw9ETcVdEqpbit8bd7MctUOqSbkInsYtlV5d/LBeIKPVxwUNrZXcBf/qPC6ymeEAP1OquvV6vvuSLAmlwaW6c6JouH5gDCiKMbB5oI0fCO6TbLD+JG9U6ee1b8g+t4mK2UuLTu6jGZ7ByqsUdomQVvCISP1it/9dHGeSerokXg7pjkVVpp0uPWR2zFNxcpuD0pxBQVJ5hJLnfQB8bkX7zxRmiuBq4L0dAj4m+e0a23zf/HQDnTtcoNapOt1/JorNHZU5CqbI2ImXNgeU5Z13vAHZmWs0G9ine1g70=
X-OriginatorOrg: electrifex.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MA0PR01MB8420.INDPRD01.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: dc84531f-ea77-4ba1-d183-08df600c787f
X-MS-Exchange-CrossTenant-originalarrivaltime: 22 Dec 2026 09:17:58.6904
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: f2626450-e675-4872-bae6-db17376f7643
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Hn4gwH1jbRv20V7P8A+JNLV6CVMLnSaxwesr6Xj7LRGxo5f5eZ2LjnoANWPksI3NPE1dHZ6VsArPCCn9eK67yvSjPEiKKMwpnuRRdl1ayT8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PNXPR01MB6916
X-TM-AS-ERS: 52.101.225.87-0.0.0.0
X-TMASE-Version: StarCloud-1.3-9.2.1014-30396.006
X-TMASE-Result: 10--24.880800-7.000000
X-TMASE-MatchedRID: IpB6qLw2gd24uG0TMH4LzTnP3JZqsdOa59KGlOljPvs5dFqRzWYS5qx1
	DrnEYzVg4l6iU8OUa9xG9Mr2pkKACvpt+vxtQuYPxxh6MdbXuKCEx+FyVcWRij/HZC1e17Gsups
	X9zw6kTtBWkX540coGja6T0dI3Os69peEVMMYUKM70BtMXRaQwkTrh3TFw9fF40UoaJcPPXp8HL
	53GfCvGPGlwMf828xP14mdSOeeO6Nxcvc/d2qgHJIdC0Q5JDAc3O2+pOfl+vcwLJ9PZUBQhayAs
	+m+gejLWvzESEdfYxBM8oF1lOcJpNxAcGl18Me3sX4aFYAMIYORcfFQRqdB9gRm/9gR3h/5Sd24
	t6Bnn9PBBheWsCDFTHf0ZE5PMvg444nvGWfISHN0CtK0DggAXuKyfRqSYeXh5LGd87xcOHcvj++
	kTxR2HO9p3x/cWv2Yg81Ss8baW8a4qQNJhTbTwzLQDRE2HBBrWkxarUapj2Mq+u/xbrZiZFDjrH
	P7JTKjRCmZalkGoN60f5+oOoaBivZ2o3VtqCC8csNPBsbN2thzol6VKGKiPdbojhKG7WOq6KEJO
	7SR6Xis6C0o3jpWN1wJ057ljktmvQMh+fJYtUMqIw/OY3zSGaoUn++97KKREXXdqJ+iIE8G/cHA
	Xeyuhw==
X-TMASE-XGENCLOUD: 3b1e349a-f138-42de-a3b4-cc6b5039960d-0-0-200-0
X-TM-Addin-Auth: jk9A7I7gXPql7XXhxAL3/Tz80DJdU3eLLKFDmEs7J9UFVfRoqPQnbH+gPC5
	KQFAGC7mhcKeVng28sHZQ3rQQNFHleu4sWzoJJTY/rZwblw+mBBri60Yw4rtJ9OQR/GRiZA+fyB
	TFXRHp5SwFNvNY3AUAPNV8GGJrkDXBI7zD8xbUHy5bTel/DXeZ1TBiIMLugFGnq+LijVNjpzTzI
	z5OCSwXEomQUkhum5tuOI3YlohPTACil2EqyOA4LsNvQn7p1l0jKvgQWciRuJAvNEuyst/t6kN6
	XzMrXI9GXLcX3l5BNnIJ2ToudIUsrg4/cca7ZxTQw0niL3Tm+muBqFwZmg==.S3knKheeNUkFR6
	Xp/W7sKLCWrvzyHS2arAehOcRpGd32JTWOqKDUD8QBDHkBv/POfkmXG2W2N0D3tsjuvIBswpc9l
	s6UES6aCVFkToFnKBNhB055OZ5M0PVLQV8ZvMFKkPgnDIb722GHJe+nhJemhIgwqIxEVEPFg0LM
	Lg/FWPBJe3geXnuIhyBhN2f9lzRPWdAhmZc88HhZnN21qkeY5UjAQkZJQSi/tyJVDbbfnYAjgHV
	xp3et3ed06qXlgVlm/mvU1+QacA2dz8QcDEDIqMMp2FBEc55UEsjJpx9x92mlg1r2gqIfiWea1z
	l07RC5vXjPsmBJ4Mma/Z9Ygr83Mw==
X-TM-Addin-ProductCode: EMS
X-TM-Deliver-Signature: 7B573AEFFA7C5A4E59B9AE66C34AC4AE
X-purgate-ID: tlsNG-d25034/1797931100-50321A5B-4F8E308E/0/0
X-purgate-type: clean
X-purgate-size: 31395
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--_000_MA0PR01MB842091ED0ED2A719D2503F47FE58AMA0PR01MB8420INDP_
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable

On Arm, destroying a domain whose RAM is still foreign-mapped by
another domain can take minutes. On an i.MX95 a 3.9 GB guest, whose
RAM several dom0 processes had mapped (a virtio-mmio device model and
vhost-user backends), took 338 s to be destroyed.
relinquish_memory() walks the list from its head on every hypercall
continuation. A page that another domain still maps keeps a reference
after put_page_alloc_ref(), so it stays on the list, and every run
walks all such pages again with page_alloc_lock held. With ~1M of them
a run is preempted before it reaches the end, so the toolstack spins
in XEN_DOMCTL_destroydomain at 100% CPU. Meanwhile, each page dom0
unmaps for the last time is freed by free_domheap_page(), which needs
the same lock, so those unmaps crawl at a few thousand pages per
second instead of ~100k, and the walk only finishes once nearly all of
them are gone.
x86 avoids this by moving each processed page to d->arch.relmem_list,
so a continuation resumes where the previous run stopped, and by
letting arch_free_heap_page() remove a page from either list with
page_list_del2(). Do the same on Arm. This also makes it safe to take
a page that is being freed concurrently off the list: it is parked on
relmem_list, and the freeing path removes it from there.
With this the guest above is destroyed in 28 s, now bounded by dom0
dropping its mappings.
Signed-off-by: Saajid Basheer <saajid.basheer@electrifex.com>
________________________________
Tested on an NXP i.MX95 board with our downstream Xen 4.21.1-pre tree,
which carries the same change: destroying the 3.9 GB guest described
above went from 338 s to 28 s.
On staging (4d908c5ec815) it is build-tested only, not booted: arm32
and arm64, debug and release, plus arm64 with CONFIG_STATIC_MEMORY,
with no compiler warnings.
xen/arch/arm/domain.c | 28 ++++++++++++++++++----------
xen/arch/arm/include/asm/domain.h | 1 +
xen/arch/arm/include/asm/mm.h | 3 +++
3 files changed, 22 insertions(+), 10 deletions(-)
diff --git a/xen/arch/arm/domain.c b/xen/arch/arm/domain.c
index 589dd48..3dc0046 100644
--- a/xen/arch/arm/domain.c
+++ b/xen/arch/arm/domain.c
@@ -673,6 +673,8 @@ int arch_domain_create(struct domain d,
BUILD_BUG_ON(GUEST_MAX_VCPUS < MAX_VIRT_CPUS);

  *
INIT_PAGE_LIST_HEAD(&d->arch.relmem_list);
  *

     *
#ifdef CONFIG_IOREQ_SERVER
ioreq_domain_init(d);
#endif
  *
@@ -1007,29 +1009,32 @@ int arch_vcpu_reset(struct vcpu v)
     *
return 0;
}

+/*

  *
* Processed pages move to d->arch.relmem_list, so a continuation resumes
  *
* where the previous run stopped. Same as x86.
  *
/
     *
static int relinquish_memory(struct domain d, struct page_list_head list)
{
  *
struct page_info page, tmp;
  *
struct page_info page;
     *
int ret =3D 0;

/* Use a recursive lock, as we may enter 'free_domheap_page'. /
rspin_lock(&d->page_alloc_lock);

  *
page_list_for_each_safe( page, tmp, list )
  *
while ( (page =3D page_list_remove_head(list)) )
     *
{
/* Grab a reference to the page so it won't disappear from under us. /
if ( unlikely(!get_page(page, d)) )
  *
/*
  *
* Couldn't get a reference -- someone is freeing this page and
  *
* has already committed to doing so, so no more to do here.
  *
*
  *
* Note that the page must be left on the list, a list_del
  *
* here will clash with the list_del done by the other
  *
* party in the race and corrupt the list head.
  *
/
  *
{
  *
/* Couldn't get a reference -- someone is freeing this page. /
  *
page_list_add_tail(page, &d->arch.relmem_list);
     *
continue;
  *
}

put_page_alloc_ref(page);
+

  *
/* Put the page on the list and /then/ potentially free it. /
  *
page_list_add_tail(page, &d->arch.relmem_list);
     *
put_page(page);

if ( hypercall_preempt_check() )
@@ -1039,6 +1044,9 @@ static int relinquish_memory(struct domain d, struct =
page_list_head list)
}
}

  *
/* list is empty at this point. /
  *
page_list_move(list, &d->arch.relmem_list);
  *

     *
out:
rspin_unlock(&d->page_alloc_lock);
return ret;
  *
diff --git a/xen/arch/arm/include/asm/domain.h b/xen/arch/arm/include/asm/d=
omain.h
index c3d2c49..754719f 100644
--- a/xen/arch/arm/include/asm/domain.h
+++ b/xen/arch/arm/include/asm/domain.h
@@ -54,6 +54,7 @@ struct arch_domain

/* Continuable domain_relinquish_resources(). /
unsigned int rel_priv;

  *
struct page_list_head relmem_list;

struct {
uint64_t offset;
diff --git a/xen/arch/arm/include/asm/mm.h b/xen/arch/arm/include/asm/mm.h
index 9a87e71..5b2e391 100644
--- a/xen/arch/arm/include/asm/mm.h
+++ b/xen/arch/arm/include/asm/mm.h
@@ -360,6 +360,9 @@ static inline void page_set_xenheap_gfn(struct page_inf=
o p, gfn_t gfn)
} while ( (y =3D cmpxchg(&p->u.inuse.type_info, x, nx)) !=3D x );
}
+#define arch_free_heap_page(d, pg) \

  *
page_list_del2(pg, page_to_list(d, pg), &(d)->arch.relmem_list)
  *

     *
#endif /* __ARCH_ARM_MM__ /
/*
     *
Local variables:

base-commit: 4d908c5ec815a81eb4c98108ec3eb5492fa62671
--
2.43.0

--_000_MA0PR01MB842091ED0ED2A719D2503F47FE58AMA0PR01MB8420INDP_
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
On Arm, destroying a domain whose RAM is still foreign-mapped by</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
another domain can take minutes. On an i.MX95 a 3.9 GB guest, whose</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
RAM several dom0 processes had mapped (a virtio-mmio device model and</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
vhost-user backends), took 338 s to be destroyed.</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
relinquish_memory() walks the list from its head on every hypercall</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
continuation. A page that another domain still maps keeps a reference</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
after put_page_alloc_ref(), so it stays on the list, and every run</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
walks all such pages again with page_alloc_lock held. With ~1M of them</div=
>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
a run is preempted before it reaches the end, so the toolstack spins</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
in XEN_DOMCTL_destroydomain at 100% CPU. Meanwhile, each page dom0</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
unmaps for the last time is freed by free_domheap_page(), which needs</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
the same lock, so those unmaps crawl at a few thousand pages per</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
second instead of ~100k, and the walk only finishes once nearly all of</div=
>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
them are gone.</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
x86 avoids this by moving each processed page to d-&gt;arch.relmem_list,</d=
iv>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
so a continuation resumes where the previous run stopped, and by</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
letting arch_free_heap_page() remove a page from either list with</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
page_list_del2(). Do the same on Arm. This also makes it safe to take</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
a page that is being freed concurrently off the list: it is parked on</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
relmem_list, and the freeing path removes it from there.</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
With this the guest above is destroyed in 28 s, now bounded by dom0</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
dropping its mappings.</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
Signed-off-by: Saajid Basheer &lt;saajid.basheer@electrifex.com&gt;</div>
<hr>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
Tested on an NXP i.MX95 board with our downstream Xen 4.21.1-pre tree,</div=
>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
which carries the same change: destroying the 3.9 GB guest described</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
above went from 338 s to 28 s.</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
On staging (4d908c5ec815) it is build-tested only, not booted: arm32</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
and arm64, debug and release, plus arm64 with CONFIG_STATIC_MEMORY,</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
with no compiler warnings.</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
xen/arch/arm/domain.c | 28 ++++++++++++++++++----------</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
xen/arch/arm/include/asm/domain.h | 1 +</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
xen/arch/arm/include/asm/mm.h | 3 +++</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
3 files changed, 22 insertions(+), 10 deletions(-)</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
diff --git a/xen/arch/arm/domain.c b/xen/arch/arm/domain.c</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
index 589dd48..3dc0046 100644</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
--- a/xen/arch/arm/domain.c</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
+++ b/xen/arch/arm/domain.c</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
@@ -673,6 +673,8 @@ int arch_domain_create(struct domain <i>d,</i></div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
BUILD_BUG_ON(GUEST_MAX_VCPUS &lt; MAX_VIRT_CPUS);</div>
<ul>
<li style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, C=
alibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
<div role=3D"presentation">INIT_PAGE_LIST_HEAD(&amp;d-&gt;arch.relmem_list)=
;</div>
</li><li style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontServi=
ce, Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
<div role=3D"presentation"><br>
</div>
</li><ul>
<li style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, C=
alibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0); displa=
y: block;">
<div role=3D"presentation">#ifdef CONFIG_IOREQ_SERVER</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
<div role=3D"presentation">ioreq_domain_init(d);</div>
</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
<div role=3D"presentation">#endif</div>
</div>
</li></ul>
<li style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, C=
alibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0); displa=
y: block;">
<div role=3D"presentation">@@ -1007,29 +1009,32 @@ int arch_vcpu_reset(stru=
ct vcpu <i>
v)</i></div>
</li><ul>
<li style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, C=
alibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0); displa=
y: block;">
<div role=3D"presentation">return 0;</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
<div role=3D"presentation">}</div>
</div>
</li></ul>
</ul>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
+/*</div>
<ul>
<li style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, C=
alibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
<div role=3D"presentation">* Processed pages move to d-&gt;arch.relmem_list=
, so a continuation resumes</div>
</li><li style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontServi=
ce, Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
<div role=3D"presentation">* where the previous run stopped. Same as x86.</=
div>
</li><li style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontServi=
ce, Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
<div role=3D"presentation"><i>/</i></div>
</li><ul>
<li style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, C=
alibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0); displa=
y: block;">
<div role=3D"presentation">static int relinquish_memory(struct domain <i>d,=
 struct page_list_head
</i>list)</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
<div role=3D"presentation">{</div>
</div>
</li></ul>
<li style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, C=
alibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
<div role=3D"presentation">struct page_info <i>page, </i>tmp;</div>
</li><li style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontServi=
ce, Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
<div role=3D"presentation">struct page_info <i>page;</i></div>
</li><ul>
<li style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, C=
alibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0); displa=
y: block;">
<div role=3D"presentation">int ret =3D 0;</div>
</li></ul>
</ul>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
/* Use a recursive lock, as we may enter 'free_domheap_page'. <i>/</i></div=
>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
rspin_lock(&amp;d-&gt;page_alloc_lock);</div>
<ul>
<li style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, C=
alibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
<div role=3D"presentation">page_list_for_each_safe( page, tmp, list )</div>
</li><li style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontServi=
ce, Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
<div role=3D"presentation">while ( (page =3D page_list_remove_head(list)) )=
</div>
</li><ul>
<li style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, C=
alibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0); displa=
y: block;">
<div role=3D"presentation">{</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
<div role=3D"presentation">/* Grab a reference to the page so it won't disa=
ppear from under us.
<i>/</i></div>
</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
<div role=3D"presentation">if ( unlikely(!get_page(page, d)) )</div>
</div>
</li></ul>
<li style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, C=
alibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
<div role=3D"presentation">/*</div>
</li><li style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontServi=
ce, Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
<div role=3D"presentation">* Couldn't get a reference -- someone is freeing=
 this page and</div>
</li><li style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontServi=
ce, Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
<div role=3D"presentation">* has already committed to doing so, so no more =
to do here.</div>
</li><li style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontServi=
ce, Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
<div role=3D"presentation">*</div>
</li><li style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontServi=
ce, Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
<div role=3D"presentation">* Note that the page must be left on the list, a=
 list_del</div>
</li><li style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontServi=
ce, Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
<div role=3D"presentation">* here will clash with the list_del done by the =
other</div>
</li><li style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontServi=
ce, Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
<div role=3D"presentation">* party in the race and corrupt the list head.</=
div>
</li><li style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontServi=
ce, Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
<div role=3D"presentation"><i>/</i></div>
</li><li style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontServi=
ce, Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
<div role=3D"presentation">{</div>
</li><li style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontServi=
ce, Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
<div role=3D"presentation">/* Couldn't get a reference -- someone is freein=
g this page.
<i>/</i></div>
</li><li style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontServi=
ce, Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
<div role=3D"presentation">page_list_add_tail(page, &amp;d-&gt;arch.relmem_=
list);</div>
</li><ul>
<li style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, C=
alibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0); displa=
y: block;">
<div role=3D"presentation">continue;</div>
</li></ul>
<li style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, C=
alibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
<div role=3D"presentation">}</div>
</li></ul>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
put_page_alloc_ref(page);</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
+</div>
<ul>
<li style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, C=
alibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
<div role=3D"presentation">/* Put the page on the list and /then/ potential=
ly free it.
<i>/</i></div>
</li><li style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontServi=
ce, Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
<div role=3D"presentation">page_list_add_tail(page, &amp;d-&gt;arch.relmem_=
list);</div>
</li><ul>
<li style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, C=
alibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0); displa=
y: block;">
<div role=3D"presentation">put_page(page);</div>
</li></ul>
</ul>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
if ( hypercall_preempt_check() )</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
@@ -1039,6 +1044,9 @@ static int relinquish_memory(struct domain <i>d, stru=
ct page_list_head
</i>list)</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
}</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
}</div>
<ul>
<li style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, C=
alibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
<div role=3D"presentation">/* list is empty at this point. <i>/</i></div>
</li><li style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontServi=
ce, Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
<div role=3D"presentation">page_list_move(list, &amp;d-&gt;arch.relmem_list=
);</div>
</li><li style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontServi=
ce, Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
<div role=3D"presentation"><br>
</div>
</li><ul>
<li style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, C=
alibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0); displa=
y: block;">
<div role=3D"presentation">out:</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
<div role=3D"presentation">rspin_unlock(&amp;d-&gt;page_alloc_lock);</div>
</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
<div role=3D"presentation">return ret;</div>
</div>
</li></ul>
<li style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, C=
alibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0); displa=
y: block;">
<div role=3D"presentation">diff --git a/xen/arch/arm/include/asm/domain.h b=
/xen/arch/arm/include/asm/domain.h</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
<div role=3D"presentation">index c3d2c49..754719f 100644</div>
</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
<div role=3D"presentation">--- a/xen/arch/arm/include/asm/domain.h</div>
</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
<div role=3D"presentation">+++ b/xen/arch/arm/include/asm/domain.h</div>
</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
<div role=3D"presentation">@@ -54,6 +54,7 @@ struct arch_domain</div>
</div>
</li></ul>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
/* Continuable domain_relinquish_resources(). <i>/</i></div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
unsigned int rel_priv;</div>
<ul>
<li style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, C=
alibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
<div role=3D"presentation">struct page_list_head relmem_list;</div>
</li></ul>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
struct {</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
uint64_t offset;</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
diff --git a/xen/arch/arm/include/asm/mm.h b/xen/arch/arm/include/asm/mm.h<=
/div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
index 9a87e71..5b2e391 100644</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
--- a/xen/arch/arm/include/asm/mm.h</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
+++ b/xen/arch/arm/include/asm/mm.h</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
@@ -360,6 +360,9 @@ static inline void page_set_xenheap_gfn(struct page_inf=
o <i>p, gfn_t gfn)</i></div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
} while ( (y =3D cmpxchg(&amp;p-&gt;u.inuse.type_info, x, nx)) !=3D x );</d=
iv>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
}</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
+#define arch_free_heap_page(d, pg) \</div>
<ul>
<li style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, C=
alibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
<div role=3D"presentation">page_list_del2(pg, page_to_list(d, pg), &amp;(d)=
-&gt;arch.relmem_list)</div>
</li><li style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontServi=
ce, Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
<div role=3D"presentation"><br>
</div>
</li><ul>
<li style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, C=
alibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0); displa=
y: block;">
<div role=3D"presentation">#endif /* __ARCH_ARM_MM__ <i>/</i></div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
<div role=3D"presentation">/*</div>
</div>
</li><li style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontServi=
ce, Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
<div role=3D"presentation">Local variables:</div>
</li></ul>
</ul>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
base-commit: 4d908c5ec815a81eb4c98108ec3eb5492fa62671</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
--</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
2.43.0</div>
</body>
</html>

--_000_MA0PR01MB842091ED0ED2A719D2503F47FE58AMA0PR01MB8420INDP_--


