Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A665606A31D
	for <xen-devel@archiver.kernel.org>; Tue, 15 Dec 2026 04:03:34 +0000 (UTC)
Received: from list by lists.xenproject.org with outflank-mailman.1531310.1713825 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdJl1-0005XF-9X; Tue, 15 Dec 2026 04:03:19 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1531310.1713825; Tue, 15 Dec 2026 04:03:19 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdJl1-0005X8-4V; Tue, 15 Dec 2026 04:03:19 +0000
Received: by outflank-mailman (input) for mailman id 1531310;
 Tue, 15 Dec 2026 04:03:18 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Anandu.Padinhare@electrifex.com>) id 1xdJl0-0005X2-39
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 04:03:18 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdJkz-00ElGq-Fo
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 05:03:17 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Anandu.Padinhare@electrifex.com>)
 id 6b20bbd2-bab6-0a2a0a5309dd-0a2a4502b9d2-18
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 05:03:17 +0100
Received: from [3.110.59.179] (helo=repost.tmes-in.trendmicro.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Anandu.Padinhare@electrifex.com>)
 id 6b20bc02-4900-0a2a45020019-036e3bb3e63d-3
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 05:03:16 +0100
Received: from 40.107.51.122_.trendmicro.com (unknown [172.26.73.106])
 by repost.tmes-in.trendmicro.com (Postfix) with SMTP id 8FF32C000097;
 Tue, 15 Dec 2026 04:03:13 +0000 (UTC)
Received: from PNZPR01CU001.outbound.protection.outlook.com (unknown
 [40.107.51.122])
 by repre.tmes-in.trendmicro.com (Trend Micro Email Security) with ESMTPS id
 4F7E3C00042C; Tue, 15 Dec 2026 04:03:09 +0000 (UTC)
Received: from MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM (2603:1096:a01:cc::6)
 by PN7PR01MB967670.INDPRD01.PROD.OUTLOOK.COM (2603:1096:c01:361::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Tue, 15 Dec
 2026 04:03:07 +0000
Received: from MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM
 ([fe80::c284:c893:95b6:d2a3]) by MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM
 ([fe80::c284:c893:95b6:d2a3%5]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 04:03:07 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; none
X-TM-MAIL-RECEIVED-TIME: 1797307389.325000
X-TM-MAIL-UUID: 1a7139c5-e43a-41ed-971d-3c50b24eba54
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=U2JqeZQIbYC97Y41EXvmcR/+BGxhUS2camuF9DIQLQWuhuQykeSjePFO0fFgmRnYK1VH1dfBnqVMZB99ikV+qH6ycbU7mvrq6k0UsSwdmeCVQi/xfhahv0LXpX+cBV8bZw82kghdXg8A0s71WC7t52L1CgX85BBxSQw9e4DhN3WIhiKe0BmvemevUZAHQfNnPwVcvTjT7RIHevoiEzxIaN6tn6Igg7QbwQ/d6HyO2m/F0dKIIQQP9mPDz4w74+LDca847CunLWIaSA9+SESQ4LnfERiL+DlKiXnanaGMBaZFRjII0ZLGqnd0RmH4ovdSJc9PhlcIOAilNaszHva5Jw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=efR+okkCkU1oYjLCrTFy9T3G+1IcPZthG8ObDI7BD8U=;
 b=vxmX0XY07terOdH6/oLMlR3jF0hfzK+xJNLHdi+jwASY+2Ifo3AyXu65h1AtgRJ46cgQ9TSZf1zMSogLaWNBDVyD6qOJBJcv75NTLaWkfLqlnZR5AQgfOF3tuQIJmL2QLjukz6pmF4aMGlgdfK0LqfTws/UwiRWmgjyBPxUlfAJDv/U8y3z4lZCfzkFWisY5bgQwKGTkIESdkZJdYDhJ4PSOOuskZ+o/2mGzAhJm5+ZY7Z5EX5cIgkZvpeOPYrIPWE7Pl+ZOhML2yA38o7pJpAzL9pqB06lrTTPZcQ65aQzu0aXFVT2Ljbvr/IUbdNsH55tCM/EemgWYAnMPWAL6Lg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=electrifex.com; dmarc=pass action=none
 header.from=electrifex.com; dkim=pass header.d=electrifex.com; arc=none
From: Anandu Padinhare <Anandu.Padinhare@electrifex.com>
To: Stefano Stabellini <sstabellini@kernel.org>
CC: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>,
	Alistair Francis <alistair.francis@wdc.com>, Baptiste Le Duc
	<baptiste.le-duc@vates.tech>, Connor Davis <connojdavis@gmail.com>, Oleksii
 Kurochko <oleksii.kurochko@gmail.com>, "andrew.cooper3@citrix.com"
	<andrew.cooper3@citrix.com>, Anthony PERARD <anthony.perard@vates.tech>,
	Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jbeulich@suse.com>, Julien
 Grall <julien@xen.org>, =?iso-8859-1?Q?Roger_Pau_Monn=E9?=
	<roger.pau@amd.com>
Subject: Re: [PATCH v4 1/2] xen/riscv: implement udelay()
Thread-Topic: [PATCH v4 1/2] xen/riscv: implement udelay()
Thread-Index: AQHdi5JQMwcoMUgJ10Oq94GRR+EfmLddM6WAgABCUD8=
Date: Tue, 15 Dec 2026 04:03:07 +0000
Message-ID:
 <MA0PR01MB92179C626FF8FC866BE23280FD5F2@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
References:
 <MA0PR01MB92178019BB1BF6D05BB8C812FD502@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
 <MA0PR01MB9217A323B64DED3F56CCE22CFD502@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
 <c50b0cb4-87f6-78ff-6dde-b4033eb5d7c2@kernel.org>
In-Reply-To: <c50b0cb4-87f6-78ff-6dde-b4033eb5d7c2@kernel.org>
Accept-Language: en-IN, en-US
Content-Language: en-IN
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=electrifex.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MA0PR01MB9217:EE_|PN7PR01MB967670:EE_
x-ms-office365-filtering-correlation-id: 07cfb22b-2802-49cc-ca38-08df5a60539b
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|56012099006|4143699003|38070700021|18002099003|22082099003|261022075727099003|10067099003;
x-microsoft-antispam-message-info:
 aH3UNe4oA+usIY+h7suTK7EMl1swav9g0UEVTiaJ9rp5DdreLKdUi/x4BNzSAfVMrr/wVbcH0FNEQJA3PXIEQc3WpfzPx9bsZGt407VYDl1qKGXY9I/mUJivpyjPSb/GW0vusBPJtlv7p6pzBlJdKhHn8amPj1DneX+AEbEuJMiItuOBIK3sbs8+KSFBtzDvKUp5N7EsITaARGBfHgA9O0yOhydl0gWULQyZ2f7KDMDgGNsLQGyBtWx7RjyXkA6Ge94T2Qj1oamrIJ1gRHST3p8LrboqJwzgjAf0uKBk9eC+ExL3QGuRXgF4cZU4N67SEVUuCTmQkQzaNzbgSz8HIwMo0kVXqix0YgSha6aMj0962PrDPSuzsp3bFvXzdJoAaLfQKQ4UAetAZSU9e+ukEtiu9pYnS2UjHFDiYXm8y8KfpYAeEYqjWoR16YumXi5PrrJBUaQJx91BY3iiO5uFOMxVH/7mzA8qBnlUGBuoHQXzswqkO0xMHd1vSXv10at5h7LJAlY46kvEubucmtBdVZCu25mVX3rIh/Zj0VSQLnkau4PF3z0+TwqZGZIGnP1SxFbkvugTzzcRlkP61eS/2uY+gH2nqEBzxmNtIdwzXl4vOW0ay+2w/K+Euj+AZjTlPHY00x48244JrjNyKkcSkZPBaqesoJNm65jYE9/2OfUOmzqLEKuoqEXAicNxVgvwL6bSEeO1IHzZh9smZyqU9VlmCkn1NHMdX7HfY5oTLcc=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(56012099006)(4143699003)(38070700021)(18002099003)(22082099003)(261022075727099003)(10067099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?Eqgk/uLs08L5v2+aMEqTy4YW1ipj3SiaLM+uVof1fa3+dxEgE966um6T4G?=
 =?iso-8859-1?Q?UKThPZQhFhAPt6S51G9IJIcFCBfA/W8+FX+5RLWYGjrb5uppJE3aW4Sume?=
 =?iso-8859-1?Q?2AelUB9MJMhq9X3jskjcEKe3WtHOIHBTdNTBvh42yhgDyJwwgLFv+/3HII?=
 =?iso-8859-1?Q?AZrj2KH/KGiN7j8/0/mUkeOV/agFZ1+RLCcLb+EPm4oq9Piux0EgYAifJr?=
 =?iso-8859-1?Q?00k8uJKQyNnJIshpC6WmVl+QWJRWE7+w13h4CbV5Zjiw+f3Gy5TilMlKU5?=
 =?iso-8859-1?Q?xX9g6XFTe92aViuRyxXI/YHpYV0zoIjjPPDzCdQmbONby0jse/TF844ZxG?=
 =?iso-8859-1?Q?IR/cxKfd0spKwiGlaTqlHzUULweHC0SJwRgZ+s3bVpK+EAQSSyK7fqAAAf?=
 =?iso-8859-1?Q?kUGzNgPd29VNX7x0yEffF2MeQtIFcqZqUSzlmkH88QPUJMf9O3gX3N6ld2?=
 =?iso-8859-1?Q?3ZGz+VKFZuyx0P49NUPelJzATIUYOJKUbAk57IRhczH7HKDa53DSS0I3No?=
 =?iso-8859-1?Q?czksIgypby+T0JGKgGtKMrKyVRgW8Mwfo2q/W+UHPTZcWb8ksaEGDJe2BW?=
 =?iso-8859-1?Q?9q8TvohHZ9R2Ou2hLkGoeFNiD+pwrgck4gP+yNOYV47ob7pVYaSo+R60as?=
 =?iso-8859-1?Q?1BKqBpWACZshhTwamRhDooBTVQQX/VbNfxwZsFOGmi33ZLkpGSPD+3Ozi/?=
 =?iso-8859-1?Q?kw0bE0iKtZOvT81Rcmd/FjbNWZzCzvqT0srZooZmlEiQ5PNuy0iDj4AO9U?=
 =?iso-8859-1?Q?pRMbh+4htV9MOrL6Q1czgljoHpq59UYuTamvvMeeRpIxbtmIPU4BcAvjpn?=
 =?iso-8859-1?Q?EXryTZuICqDwLneIWdd5zEkurKaPZq+QA7CY8xy+KVN49QGk10TIAQDZm3?=
 =?iso-8859-1?Q?TEsI/RMxL8yloO+qUN/eYzCfxQh3tDCje1eamqMgjofRGtuGC1tYJFlPtw?=
 =?iso-8859-1?Q?pDShuu1Fa17nZeqkl3/9kfJ7R6UKQFS/fLk3DrfPIl5mbSOJX5jlqcNwbb?=
 =?iso-8859-1?Q?R/0c+0iBWivMBCxv8kQtFrYf2qunc1rYsx2NyqSvW9G9jSOfyTP8dxdeED?=
 =?iso-8859-1?Q?qzdk2hQ700uF3rrVJvouuAhRDGfZRzrosuJGqEhzJMaoZPlIIIRH49wyMR?=
 =?iso-8859-1?Q?aEQ6f6CfdkKo+CDHo044HAgcguaLwLbS33jI5RiH4GxQVaXnCIMJjsufq3?=
 =?iso-8859-1?Q?KYe9vo4VJHN9QfUqsuc+4jqAqZpjYlohHKiVBBKDmWIvwUFTBQ9mIzakbK?=
 =?iso-8859-1?Q?Yaq40esOTNrdfbOiR23z1xf+pdEz8DuY7nHC0/SzTv45XJXWkmFC3tOcVA?=
 =?iso-8859-1?Q?LrcAckUXPUmT8z88J6PEGFFp1meLxCzhwJJIJhspc1oU+fyza1mlLzi0yx?=
 =?iso-8859-1?Q?ctpJ7A1V6RZF/R6//WBTxDMxp6BKwfM7a1O/+th5i2u2ILPUxtIjGE/ZoW?=
 =?iso-8859-1?Q?VrjpIRbvZTV9XIRLKf4roTlKhLRNY0d/5qcUEwlSJF8xaIixBmYp4Dk81J?=
 =?iso-8859-1?Q?EE3dAh+W2A4Bh0IdYnLqiIuVrNqUMc2kXT/j9job1Bz7DbeAk8EFrCklse?=
 =?iso-8859-1?Q?1yBhqHJygMhO2A0xvU+aohmiVDWhbXqGLgWuuP5eubMFuQvvAJOkvyU566?=
 =?iso-8859-1?Q?f9CqcF3RrxaeMk9mPhtFWk3BmInZJinvsnG0zL7Wj4D1Ky6wxL/EKRJLXs?=
 =?iso-8859-1?Q?hIoJnyC7q/0+kVxg9Y1XzSOlbGqk2zoBENyuZaQiJ2qTO/R1go0cyPmQ7c?=
 =?iso-8859-1?Q?GvU5qiwmaZtnVEo4I2xZBaM9c9xOaZNCGo05qCkn2s6FGqmlfGtlD1zIRZ?=
 =?iso-8859-1?Q?gg8PDH7ZBXD44sT29RVkkBcHG6H7JKXZlDdPOEQyxnWUUdL+r46l?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked:
	QVLjbhn6r0dzJJIuj/JUKpAGFi8TLjyMOWIqXKsRRxjz4p5yMj4oOUuh/Hn0EJaOJjuxW28Z2ezOwTtpSGup83EVBGoULhY042SJGKwGA4I842kGeNrDU4xqEBB6orW0uPasrQ+2F5IZDeepF3ERTwWCpHZuw6cJje/8+tZmeDMS4Mp/wnxcFNnibqp+whUkfFCSZQiZxoPgt9jTWAV3aflYzsAkZOnfnKyIoNpg5n1jtp1bwC7BMKqZ/NOzD+XX44rJM86IMFekLbp3oItoOzMDVtixgTOBMBuNNOiqDzkZNatWy66P24AV2BWATeXml4S2zNSccm/liE2Y2UAG4Q==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	pM35cBw7AGQhT6xOZpS5ly6L7AcMB+D78I3a2toYyebqdQIB93pa5d9pZZSScOHlU3PeRJc27QgXefKPRGxWg84gph91lnUTdSiDsZxhsV4l5etaiI41QLK2af6UEGEkf4Y9BKdTAtfnwrvDiAm3XZkpL3FeFcTay4yGxUGBo4zPLlbDS2YsBWnGROSXR8Iz6G4DrqNwIdCq0p7NrQeBDhw2t+H0AebDUfUyfmX8MLeDIF1xJ2rARnR5R4f28B79WPOQgU8ZIOnEU4JmXaOO/4huzslFk21XSF7K7seo8tYKSRnag/dlGr9QyjWNraYvkvQ8zaTOzS7pvHeXjXgFCcMqKD9bAJNypSGy565vyzfVrbnSDnjHMTlMgwx1aCtm5DgfPB8Faa/zOraYNAHrt4a/tpATJYTVTrurbqJ6bM2cK5WMnKcZmh+29g/fFYYUriG6N0nte0heWMyD/7Lql6z4FmuFEnUYUcabWipeZYp0gC2Zl7lM45bBwijkTEFrcH8FQ/MDKaTpcUFJXLLqqCGH+9QaPvjQF10Yz+9114XZF2xMBKoITGgIYBwfM3s4idKm8ZKQv5EKipqJo+2wPn5NPFv7ZtikBWlRrrtkK6I=
X-OriginatorOrg: electrifex.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 07cfb22b-2802-49cc-ca38-08df5a60539b
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 04:03:07.5416
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: f2626450-e675-4872-bae6-db17376f7643
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: l2jtjcnkDJwzjdVt44k3j3LkdiIFR3VrMj3oVPTYrLCd8BMccK8WYGIbJDSFFeCtBWOWdS5vQ9eLp3eUPJZh0ishNSB5SNbqZUkJo0xeJCU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PN7PR01MB967670
X-TM-AS-ERS: 40.107.51.122-0.0.0.0
X-TMASE-Version: StarCloud-1.3-9.2.1014-30382.004
X-TMASE-Result: 10--8.974500-7.000000
X-TMASE-MatchedRID: nVQUmLJJeyaEmpKn97lgFSVDHvrOXL2jsCWpgcv/xeCy2KcDnJPR2eZd
	NI5cmL7Ea+COKU1rx7KEZ8+s6V+wzPWetVXpBH7/WZxYhPYYrMmoHJcUcHtaqoqaAzaBa5cn0VW
	gir8zmNvkms33+H4Rda8gZ7E8wbcE/ZFV6pAF27ILsv6YZrL+VmKaajCLWxIDhnbFyzkkGP2/2t
	J3foSBQpaH8PNDhzL4ZFKei+dhtfi4kOmq0uNBwv/R4EJgSVsQ74Yy+qL6laFutBzeseMkaD6Qr
	n3xh/cy
X-TMASE-XGENCLOUD: 248adb01-c91d-469d-a009-bcf16471726e-0-0-200-0
X-TM-Addin-Auth: JK0Y9lLOehEgmanU/KAID44CRZZfKsV0iPzwq1ar1YTma7XLqgXAnHkDJY9
	NkoHIzn1xsxUGeO1OhrMpfBaG7DmoDY4St1fdNr84IVNUjrbSFqKimuk01P5ji1821k7ur7GpzG
	uecsYNe7vAK8lMyMhUpTToBr7QRRMh7Qy19YLZkl9kkZFBGsJHgv5OOs+VcaV6CKnTCjEUc+9iy
	IRPidb7OupaGm7Pd73PNKUgAe3zPkkoj2Dww35zr8U/y4bX6HFg27QpjXKzBCJhkz0vgCXRj3bC
	2SvuPTuRFSBmxg0kFznUR7P87X55nWhZo32/xNNyi1HF//gjeZJKKvXgYA==.EQ4IewB4sMl3L3
	tjyNoYFKySuyUpKs17oixIaCbZaMes36kN9q3lVPUv9glKrIp/hq4CFjnTX/NcxBbFST+RHuBG/
	XFnWrA6UcYFnInJ3VruG39pCEjJRMDN5QChI+CsKOuvX3oGyTd5OD16CP16hrGbeaD2v8n16LZR
	rSspoMWFRmsOXtDuPeh8RcxoGS/8o2xdJqVzD1o9H0YS9dcPAFgomHRoExe2w2p3cbaqsP24btK
	XQayu27B3yahhAx7XZZB9ZEyFPTqLlm6eazWoKfuSvsjlvNZCsmf0Am0yqFYrffPhEYyCm+hyoX
	jchwJsPr2P7Q8ixkUr/mIdTIEbRw==
X-TM-Addin-ProductCode: EMS
X-TM-Deliver-Signature: B0A22A17821B6BA7C09DD6D88AF8B6FB
X-purgate-ID: tlsNG-720697/1797307397-F25946C6-33DE043E/0/0
X-purgate-type: clean
X-purgate-size: 330
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 14 Dec 2026, Stefano Stabellini wrote:=0A=
> This is what I have in mind, let me know what you think.=0A=
=0A=
Thanks, your version looks good to me, and rounding up the total is=0A=
better than what I had. I've also built it and boot tested it in QEMU=0A=
with patch 2 on top, without issues.=0A=
=0A=
Anandu=0A=

