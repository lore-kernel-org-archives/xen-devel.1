Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 546F9606A31A
	for <xen-devel@archiver.kernel.org>; Tue, 22 Dec 2026 12:48:01 +0000 (UTC)
Received: from list by lists.xenproject.org with outflank-mailman.1545099.1720231 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfzHM-0007sv-0w; Tue, 22 Dec 2026 12:47:44 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1545099.1720231; Tue, 22 Dec 2026 12:47:43 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfzHL-0007so-US; Tue, 22 Dec 2026 12:47:43 +0000
Received: by outflank-mailman (input) for mailman id 1545099;
 Tue, 22 Dec 2026 12:47:42 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Saajid.Basheer@electrifex.com>) id 1xfzHK-0007sJ-3g
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 12:47:42 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfzHJ-002vn5-Gi
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 13:47:41 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Saajid.Basheer@electrifex.com>)
 id 6b2a7167-e002-0a2a0a5209dd-0a2a4504afba-20
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 13:47:41 +0100
Received: from [3.110.59.180] (helo=repost.tmes-in.trendmicro.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Saajid.Basheer@electrifex.com>)
 id 6b2a716b-b57f-0a2a45040019-036e3bb4ae69-3
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 13:47:40 +0100
Received: from 40.107.57.132_.trendmicro.com (unknown [172.26.51.191])
 by repost.tmes-in.trendmicro.com (Postfix) with SMTP id CAF1AC000086;
 Tue, 22 Dec 2026 12:47:38 +0000 (UTC)
Received: from MA0PR01CU012.outbound.protection.outlook.com (unknown
 [40.107.57.132])
 by repre.tmes-in.trendmicro.com (Trend Micro Email Security) with ESMTPS id
 0EEA7C00042E; Tue, 22 Dec 2026 12:47:35 +0000 (UTC)
Received: from MA0PR01MB8420.INDPRD01.PROD.OUTLOOK.COM (2603:1096:a01:93::14)
 by PNXPR01MB6948.INDPRD01.PROD.OUTLOOK.COM (2603:1096:c01:c3::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 12:47:32 +0000
Received: from MA0PR01MB8420.INDPRD01.PROD.OUTLOOK.COM
 ([fe80::51e1:72d1:6d4:953e]) by MA0PR01MB8420.INDPRD01.PROD.OUTLOOK.COM
 ([fe80::51e1:72d1:6d4:953e%5]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 12:47:32 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; none
X-TM-MAIL-RECEIVED-TIME: 1797943655.060000
X-TM-MAIL-UUID: 3ef4fc6c-2f5d-4df6-a12d-b330a87eaaec
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MBy6VZ+dImIckFHPjkg60qjBagbD9h8NAXH9aOVVr/ghXk3mf2usCHMGbw9P5IgHANWEc+sSSVSrEI7bDZ+S9CIB9MiFFc4F8AfK38PX0ZLbGckWB92fFferssu0ZSGJthf0zRLqcovx2yOVwS4anXjfdnBe1CEpQRNRMqQamXLJR07UFzDy+eJemf9rPrMgWwhXxOjnmUKUEWoYx1AaHPEJVaLcGI6SLNCy+C7ZXbcXknQ5O5EU1/KgbfNTZ5NcYxBlb/ESkR7x2fJCMV/6f7c5L8r/xXPAOn5A4KTmCQSKI6GE8P1P185j7h84i5JCDQvzSiaFhXKanznzKAgs2Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UFd28xXI26ckWrp9xkKc4+W2rbbhmFkJ44sOvghfYQE=;
 b=jYsnZbibhfb6PBWyQjzsiu/IvOzGPwNl2Hm0YcOvA4+h0Mhl9DC1EHQR51T4b/lhhGeDLSxcZiSslDX36wJm3TlTgieisbB8AbDSGSxAQWqX5B4+6FLVSE4t0WcAqlOclkfXemQePDqq54wAYlHwNc+M4T9e7KmN+KHE0ZBP6uGXC96tA8m+5BO8csc+XVCkehAyCWMedStzVrpjDW8jSnQxIxpEgS7JbVmOrJb85dHpLJ4waXkzaJKONk5QwHvB8U2g9Y3a7ePtvJUldsrGmRHryF4d+5PD5S2xDhrnD8qWn3YjuSdMgmpX8uW7a3MctO8gfXOGyzbgYMjb8sxNYA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=electrifex.com; dmarc=pass action=none
 header.from=electrifex.com; dkim=pass header.d=electrifex.com; arc=none
From: Saajid Basheer <Saajid.Basheer@electrifex.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Stefano Stabellini <sstabellini@kernel.org>, Julien Grall
	<julien@xen.org>, Bertrand Marquis <bertrand.marquis@arm.com>, Michal Orzel
	<michal.orzel@amd.com>, Volodymyr Babchuk <volodymyr_babchuk@epam.com>, Anas
 Nadukandiyil <Anas.Nadukandiyil@electrifex.com>
Subject: [PATCH v2] xen/arm: resume relinquish_memory() where it stopped
Thread-Topic: [PATCH v2] xen/arm: resume relinquish_memory() where it stopped
Thread-Index: AQHdkhJYOStN3oNvR0KiDbqGo0SGeA==
Date: Tue, 22 Dec 2026 12:47:32 +0000
Message-ID:
 <MA0PR01MB84202BA7AB7EE2EA8E711413FE58A@MA0PR01MB8420.INDPRD01.PROD.OUTLOOK.COM>
Accept-Language: en-IN, en-US
Content-Language: en-IN
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=electrifex.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MA0PR01MB8420:EE_|PNXPR01MB6948:EE_
x-ms-office365-filtering-correlation-id: 338173f8-ae62-4af3-1a9e-08df6029bf15
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|376014|366016|23010399003|38070700021|18002099003|10067099003|3023799007|261009223027099003|261021123027099003|261021121427099003|261022105027099003|261102123227099003|261026140227099003|261026121527099003|261028144727099003|56012099006;
x-microsoft-antispam-message-info:
 E1xVaVKEM+EwrbInXy6rd2Vvf4w4+D1qoDda3lYDp00HPhJTTbLMy5O1fU6HkmmtW09kJp1477VHBt1QYQiAiVSYU2hvrc1cFjKSU77e0WYDKunS9MYFHG6EWLI92J5hTVfS+KITVdkNYN6QiRiHYXdLJTHu7qyJXc9yuqjB72hOnYlc9k8DPAscklQlLVxDAPLgie/yUNVE8Gg0YB4e1Uo9pEH/2ez0nEpeZJYyJPzf3xrUWKqjn6gTAopulB1iqcWnJBjWLVoUReAre3KbHC910HOVWJgJmj0xmu6d0/T/xovdFRWALtwDcnAV8aV3WwmE35skWViA4DDHexWaJvagQa8m8y1eOBxw2UWsmK0WBd5ZXfQOyh4jf2sAFDvKkRo71DGn/ku3tFryMaw2F8N5Glsqb64gjjqi+S9NXlN8mhkNnKPZTVxGhdCc2R9TiBSncq8uKcyOtVQ9mBAGY6pKz8U8gYt8xz307/Qbt7RSbScZbJiWEIQ5xJZthbKe/sfFQjoioMYZHANQvAfDNqg3ZVMlB1tOw9nZfyL9E4xrJdKsBG39c1bdF5h5yEVbCTt6RLh/UhzfNJRzBVpkuFcvT/FB4TEc2qxMeU33cvxJMRPKiZ5Zy8TdO/k4Ypw1/zvvooV9AvzRhGQXA+WhOx3WFqvXumy6aw9izIp3yBRIzqQkiwkA0gme7oaNw/NBc6ypJqHbP70OEY0hJ8bu9AB4cOl8nWTyuslZD3MTWDc=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MA0PR01MB8420.INDPRD01.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(38070700021)(18002099003)(10067099003)(3023799007)(261009223027099003)(261021123027099003)(261021121427099003)(261022105027099003)(261102123227099003)(261026140227099003)(261026121527099003)(261028144727099003)(56012099006);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?24UyQRJibFqLKbiMyGTMZ++bSBw/uu5yPPqkUKJlE6xNuFJU8J7dTryf/H?=
 =?iso-8859-1?Q?IVF/QeV3uCSO50ez5l2yOU6+OFjwdHNXMdmRUqeGb672HrTVE43GY8TxX4?=
 =?iso-8859-1?Q?bO8+BVEg1TOac45S8fgpAupvo2heZTECXBNxrI8+ZKGa26noxJb1z5wP/T?=
 =?iso-8859-1?Q?9Ok8Ni48ER0vmnoQb0c72U1weqPUrY6QV0+PGD7JPw/Mir3zN90Q9YKLzD?=
 =?iso-8859-1?Q?gBMni9UC5jEpXOCAj/BiCNnN48+WKs6WEK5GiuOyv44OidfZnxBXesScwg?=
 =?iso-8859-1?Q?NBE+CTDTO94I4cUr6eCj25f7JV/hoE83VrFgyiWCY+YsmV45/GM5tShZaD?=
 =?iso-8859-1?Q?df3/jUHf3SuRKCNNqC5oyUQg36t+ViNxKixb1JqywSnmDGuaYUo+z5GOAr?=
 =?iso-8859-1?Q?/4aV1B1STSCABJ5ACKDOon59HuCnaQQ9JCBRlER9MxdGJ42H2XTwILvVAC?=
 =?iso-8859-1?Q?PP7d6DRSKnAQdeRyFBpCuNv/5jUuPSNU4XlvFp2BlPg+Bo/PE5sv4VXTFg?=
 =?iso-8859-1?Q?u7v+TTVespPZX+FAiwsX76oEn6LhUzCDJvTViV8kYQbWVKBbs+yUFVtUDt?=
 =?iso-8859-1?Q?aWhREBnGrTHyP5lfWDimg+55x/1tv4Km0fwcU9IwcqdrhNq/u9n34koe1A?=
 =?iso-8859-1?Q?o/j66XibjvOQ2lxfxg+G8AizH04h6YfegyFLmu0mW1N9KV9OOJ5di0bYPK?=
 =?iso-8859-1?Q?Y3xVrll4PzdWMk66XEDPUEW+10jqAO1llQOe2uvXY29Wj2UtiBHJjLvWZV?=
 =?iso-8859-1?Q?hs6KKHtNKInEeAUZdIqcML7oKNS2AT5kL/s/ogmU+AcDmQHdNSKkdD0rz6?=
 =?iso-8859-1?Q?/B2duICMj7H0ezUZHprzNPCi4h6xlX1KoQ8ztBvuNEuMIpzkabNbFgCog+?=
 =?iso-8859-1?Q?NZiUQjbSdK6Rz4hpopjlAuJlDqYHYqvmJVK+DqJzwElTW1pisFWKdpzV+z?=
 =?iso-8859-1?Q?h4QRVEL64U4GIGSV9yCm8v47/WNFlbMjg/7JEoWDUulHgKcZHt9lI4gCZU?=
 =?iso-8859-1?Q?EBGvDTz+3wUTkDu9Zc28pLFnaFql6QmWS5EJpbD/zh3lFjCaVOQmiIdpiT?=
 =?iso-8859-1?Q?lifcuAeEAJGc+OM4++lB0wsBcswEaQz+HK9q+zxpJwAarqJt0fGqdZofxV?=
 =?iso-8859-1?Q?nYkpxHOyzonSChwiuzeTC/hFStd7ZDIiVRdeP3hhTTogZn+lZby+Lvy6CL?=
 =?iso-8859-1?Q?PmY+liBX8vW6y0L6f7ZU4cgcn6bId/QS9IQQBioBEVegu93vVs2R5hxV4E?=
 =?iso-8859-1?Q?hSmvRlJVoPjy6Do/fLBYq3ulXBi/3lpYdlS9W+tpAcS1oSk37Ru7xRUwCJ?=
 =?iso-8859-1?Q?ICaYrN5dyp2mXnmx+TSyTBMxWAwDYYFzskiwgJlmjt+KjOwIyldJx/T/hE?=
 =?iso-8859-1?Q?iOAJoMHmmCPT1fzxd5kM6C9nhZA4kgWOv+w8m5UanvlIu+y9x11LoQ+1oO?=
 =?iso-8859-1?Q?u3mXC6LkMXoW+tyOhxhjEwTlx9ho2ICcI9oK+T5E+InKglhCr5eKttCzrn?=
 =?iso-8859-1?Q?i5OG6Yod7QpNOhVx2Jpa6nx6PiFY9yPfzWDnJc/2gCHTMu3SE5lr0bwRY9?=
 =?iso-8859-1?Q?UFZMe0BXg1MuZ4rvOoN9vtuEfXeK9SL+b0xMC1tCHpOfAxGZx9cGoERPLK?=
 =?iso-8859-1?Q?MDf6MHS0xO+CxteZvQ4AtH9CVeiEqRg2PdEca5YRAEeNWDfOck6lQ4GE4f?=
 =?iso-8859-1?Q?nyj8F0HFlUvvYRytHVh3LSkD7+XsRxI/IWLr0ezCMfJs98K8bTibGO9DAq?=
 =?iso-8859-1?Q?LMkEwltnPioWdRz+Bova9wQTaBOV5HPNtMJN7ncv4FcdarFNOc44WxhQpd?=
 =?iso-8859-1?Q?vkm78Ivyj5QFKKtnoue3IZuUuNAicaI=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked:
	Iuutky11+0TGLn3lyjjc8NQnxJH+9w6wsfBgwtzU6bPWLDLb2GkuTltUO7OEdGKIhyv8Up7oZ9GAn+J8Qd93bgB83KbT70ANtNA2yt3qKF8/RrjzGtwAnRrPeBAWfqLbQ12NKK12n627c3NocMhN6tcIVQL27gjsZbdVJMbsbTQdllugnlDGN1r17NuEWLSOyjzkK1SmGUvaAjkOM26A53WeW/MrBksWW43z/xc4Z273Q1eJSs5ZDEI3NfgCv36DDhTIQZ9tee6j0STNxnjuNErHXoVc8/tl/4JBiE/X9SQdVYHgif0PXW8q/GburFGaRYUlwTxmX/Osmt88+SdW4g==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	lvn0Cc0s3rAtwyd4/Nopvi09wAMvXFFZnTxvUmz1gZJY0cAS5cTodnW4OZ1KR9iJbcoFX0W7hCj+iK4MUKzSKvIPlvIguJeDd8IpUSoCibpNCH0w9+ZUbJ6Zx/Ue3dIEgi2vkJDxVoetGZLj50H1UzmDDAa04k15M9+6697DB5HgNftlVor4hyRFSUlps/cCfVWc+kw3n4K2Wx34/ghPCnIMYKdN8g84UTVlqCgZdrzFzyTkvFgvkx/JSJBZEEXuorPXQX78u/zhwmqTGzWgQQM8O5KuOkQzDD/xRBotlDuR3x4qQpkKMpKxgIoFIvTv1MO2AnIcMTsBxyYJfG2GW0Rvme/nT4r6VZ0ccC2v1OI6ja6DzmoD0fu/ETXvJuY6BL4GuETx2FDoiFIJhBNnZaFWC2haD0AwQBtT23xI3MgWb08KJ9KZK4mU85AZGcQRSJY0XDU8pUGfAMM21YBEdcQU9tPzJWbX5r0XZmaI+EbFLTz+X9ND0MbMHScWMSljnzZS2bdXbKRWg+U1HRBfMzchfVDx7ORUDvdhxMG05biJvYkSKf1dY7flyQLx4lSXmBbc+9fxkJHg6MKuUutl780uttJJM2A30sztUH/RrZs=
X-OriginatorOrg: electrifex.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MA0PR01MB8420.INDPRD01.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 338173f8-ae62-4af3-1a9e-08df6029bf15
X-MS-Exchange-CrossTenant-originalarrivaltime: 22 Dec 2026 12:47:32.5278
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: f2626450-e675-4872-bae6-db17376f7643
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: vzCkSpGQUJ2u8gDxEF+uwmms5n4hx++wfuSZvgWvQ9og7ULL1Cg8fL2YM9P+lILPCxA/rhm1kkC0sV7Jo/T9ClwDyyTQZyBRaakkRsq5GQA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PNXPR01MB6948
X-TM-AS-ERS: 40.107.57.132-0.0.0.0
X-TMASE-Version: StarCloud-1.3-9.2.1014-30396.007
X-TMASE-Result: 10--15.317500-7.000000
X-TMASE-MatchedRID: jIoBpvQnNU+4uG0TMH4LzTnP3JZqsdOabyUMAclB+jixkd2cuO/tDkjp
	EC5KD3lzQVpF+eNHKBrnAxos2nXAwXvz1Fvf7ThV6x+Q+uPsJqpE64d0xcPXxfKRRDf7VCkp/sQ
	ZhgJCheB7zdw/0prYYvdVEY4fqQWwcjyLhb8FfLEKKqGMl1rHbOyuc3ac5Y9eZGFgboWLscgexV
	cFt1mXsA5sFbr8OqgM5RN50ieMXjOJHPiCScEioEiFscI0m1mo7814D0cDbtDYZzS1G+reTCzlB
	ITdumPtjaRdWjiOnK1a3mpxISgDX3SVLJXxVfLVhYRqfRjTw62VmuhG06IIbT2WTrEM8MBcnr+d
	Wxpk8EjRsxylKdHEUBYVoLbZeePq/9hS8b1cDrA5qDAZK5rn/5gmDODGqBVPEgg3cwDHl/2bQrE
	UPLWlDmdtARg0IcL9v9rSd36EgUKWh/DzQ4cy+E/xK0jAVuQE
X-TMASE-XGENCLOUD: 2d0f1edb-cb47-47be-b63c-0cac7d5c318f-0-0-200-0
X-TM-Addin-Auth: bvU7ywpSFiCHBYvlI9wezyCOmgoJGTnpLTq2MPp2q/1Bkr4kr0DX2ZYbbc3
	Wq2+zFb0EU/wskducW8S474XTR6trfzbz9kM0TV2gPtq4CFDwesUDedrRVqonqvrkmGzkAomcKf
	DfuoZQHOZDSp0yh0zjI8AsybphnvndnRyPFBHWDxWxS2hOJM5OgzdychdbNY+KtXFCtnVbQkem+
	hWiVW0gkcAZbO4Z7U2k7DHfwpXjnB5NwAeqEYOtkVeknmPvGqeHNmdVXfOKrelzMeKwIskipXWk
	ACooyIIfWzn8xs4wSq5kgL9ejccGTJeWXWAYwLiUS/c4l66onnwGPqTHag==.zP98x4ojWD+eb8
	BgJL8dVHhmDWL+OLuXWKa1W7VLv6eAho2+MkacX4xgbuummcFTCROGwjn6w7VKd1if8u46hrzSL
	Gj1+7mMSEpq+3KpJZDdLnv0PNlqY4OgOt0mmV7Rl4fOkh67N2pOEtw1/id0j9tSItUzotyA6v9M
	vIg8gv9g2W3ivULcEzjuOuUSlr97TtjfM4Z5egFPlqlAv7G2xoHMOmibHLHu6PIZuQpSUzIoP+C
	7TYxHbxGjIJ2FWL+tUEBHsYVLRX5J/LHV6EIUqCQ/YxKUR/MuiTuOAO0YMjOrKz8qNRYx1+WXJb
	QZWZ0KLS8yUSlLGdrHOmdSK7A+pQ==
X-TM-Addin-ProductCode: EMS
X-TM-Deliver-Signature: B96F0ACA78C7C8785F6BE753BF4EDC95
X-purgate-ID: tlsNG-ebf023/1797943661-50AD8B50-F5B6E24B/0/0
X-purgate-type: clean
X-purgate-size: 4971
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Destroying an Arm domain whose RAM another domain still has mapped=0A=
can be very slow: a 3.9 GB guest mapped by dom0 took over 5 minutes.=0A=
=0A=
relinquish_memory() restarts from the head of the page list on every=0A=
continuation. Pages that are still mapped can't be freed, so they stay=0A=
on the list and every run walks them again while holding=0A=
page_alloc_lock. dom0's unmaps need the same lock to free those pages,=0A=
so they slow down too.=0A=
=0A=
Do as x86 does: move each processed page to d->arch.relmem_list, so a=0A=
continuation resumes where the previous run stopped. A page that is=0A=
being freed concurrently can still be taken off relmem_list: on Arm=0A=
the default arch_free_heap_page() is a plain list_del().=0A=
=0A=
With this the same guest is destroyed in under 30 s.=0A=
=0A=
Signed-off-by: Saajid Basheer <saajid.basheer@electrifex.com>=0A=
---=0A=
v2:=0A=
- Drop the arch_free_heap_page() override: on Arm page_list_del() and=0A=
  page_list_del2() are both list_del() (Gabriel).=0A=
- Drop "Same as x86." from the comment above relinquish_memory()=0A=
  (Gabriel).=0A=
- Shorten the commit message.=0A=
- Send as plain text: my mail client mangled v1.=0A=
=0A=
Tested on an NXP i.MX95 board with our downstream Xen 4.21.1-pre tree,=0A=
which carries the v1 change: destroying the 3.9 GB guest described=0A=
above went from 338 s to 28 s. v2 builds to the same arm64 machine=0A=
code as v1 (identical .text, debug and release).=0A=
=0A=
On staging (779c0514aa27) it is build-tested only, not booted: arm32=0A=
and arm64, debug and release, plus arm64 with CONFIG_STATIC_MEMORY,=0A=
with no compiler warnings.=0A=
=0A=
 xen/arch/arm/domain.c             | 28 ++++++++++++++++++----------=0A=
 xen/arch/arm/include/asm/domain.h |  1 +=0A=
 2 files changed, 19 insertions(+), 10 deletions(-)=0A=
=0A=
diff --git a/xen/arch/arm/domain.c b/xen/arch/arm/domain.c=0A=
index 589dd48..4811c7f 100644=0A=
--- a/xen/arch/arm/domain.c=0A=
+++ b/xen/arch/arm/domain.c=0A=
@@ -673,6 +673,8 @@ int arch_domain_create(struct domain *d,=0A=
 =0A=
     BUILD_BUG_ON(GUEST_MAX_VCPUS < MAX_VIRT_CPUS);=0A=
 =0A=
+    INIT_PAGE_LIST_HEAD(&d->arch.relmem_list);=0A=
+=0A=
 #ifdef CONFIG_IOREQ_SERVER=0A=
     ioreq_domain_init(d);=0A=
 #endif=0A=
@@ -1007,29 +1009,32 @@ int arch_vcpu_reset(struct vcpu *v)=0A=
     return 0;=0A=
 }=0A=
 =0A=
+/*=0A=
+ * Processed pages move to d->arch.relmem_list, so a continuation resumes=
=0A=
+ * where the previous run stopped.=0A=
+ */=0A=
 static int relinquish_memory(struct domain *d, struct page_list_head *list=
)=0A=
 {=0A=
-    struct page_info *page, *tmp;=0A=
+    struct page_info *page;=0A=
     int               ret =3D 0;=0A=
 =0A=
     /* Use a recursive lock, as we may enter 'free_domheap_page'. */=0A=
     rspin_lock(&d->page_alloc_lock);=0A=
 =0A=
-    page_list_for_each_safe( page, tmp, list )=0A=
+    while ( (page =3D page_list_remove_head(list)) )=0A=
     {=0A=
         /* Grab a reference to the page so it won't disappear from under u=
s. */=0A=
         if ( unlikely(!get_page(page, d)) )=0A=
-            /*=0A=
-             * Couldn't get a reference -- someone is freeing this page an=
d=0A=
-             * has already committed to doing so, so no more to do here.=
=0A=
-             *=0A=
-             * Note that the page must be left on the list, a list_del=0A=
-             * here will clash with the list_del done by the other=0A=
-             * party in the race and corrupt the list head.=0A=
-             */=0A=
+        {=0A=
+            /* Couldn't get a reference -- someone is freeing this page. *=
/=0A=
+            page_list_add_tail(page, &d->arch.relmem_list);=0A=
             continue;=0A=
+        }=0A=
 =0A=
         put_page_alloc_ref(page);=0A=
+=0A=
+        /* Put the page on the list and /then/ potentially free it. */=0A=
+        page_list_add_tail(page, &d->arch.relmem_list);=0A=
         put_page(page);=0A=
 =0A=
         if ( hypercall_preempt_check() )=0A=
@@ -1039,6 +1044,9 @@ static int relinquish_memory(struct domain *d, struct=
 page_list_head *list)=0A=
         }=0A=
     }=0A=
 =0A=
+    /* list is empty at this point. */=0A=
+    page_list_move(list, &d->arch.relmem_list);=0A=
+=0A=
   out:=0A=
     rspin_unlock(&d->page_alloc_lock);=0A=
     return ret;=0A=
diff --git a/xen/arch/arm/include/asm/domain.h b/xen/arch/arm/include/asm/d=
omain.h=0A=
index c3d2c49..754719f 100644=0A=
--- a/xen/arch/arm/include/asm/domain.h=0A=
+++ b/xen/arch/arm/include/asm/domain.h=0A=
@@ -54,6 +54,7 @@ struct arch_domain=0A=
 =0A=
     /* Continuable domain_relinquish_resources(). */=0A=
     unsigned int rel_priv;=0A=
+    struct page_list_head relmem_list;=0A=
 =0A=
     struct {=0A=
         uint64_t offset;=0A=
=0A=
base-commit: 779c0514aa27b5d6dc996d39f4c333fde9fa49fd=0A=
-- =0A=
2.43.0=0A=
=0A=

