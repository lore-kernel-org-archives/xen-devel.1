Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A91C7606A31D
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 06:14:26 +0000 (UTC)
Received: from list by lists.xenproject.org with outflank-mailman.1529471.1712295 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xczK9-0003BZ-5Y; Mon, 14 Dec 2026 06:14:13 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1529471.1712295; Mon, 14 Dec 2026 06:14:13 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xczK9-0003BS-2D; Mon, 14 Dec 2026 06:14:13 +0000
Received: by outflank-mailman (input) for mailman id 1529471;
 Mon, 14 Dec 2026 06:14:11 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Anandu.Padinhare@electrifex.com>) id 1xczK7-0003BM-LJ
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 06:14:11 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xczK7-00Fveo-2A
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 07:14:11 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Anandu.Padinhare@electrifex.com>)
 id 6b1f8916-bab6-0a2a0a5309dd-0a2a4501d4b6-42
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 07:14:10 +0100
Received: from [3.110.59.172] (helo=repost.tmes-in.trendmicro.com)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Anandu.Padinhare@electrifex.com>)
 id 6b1f8931-5bcc-0a2a45010019-036e3bacec29-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 07:14:10 +0100
Received: from 52.101.225.116_.trendmicro.com (unknown [172.26.63.112])
 by repost.tmes-in.trendmicro.com (Postfix) with SMTP id A9BFBC0010E0;
 Mon, 14 Dec 2026 06:14:08 +0000 (UTC)
Received: from PNYPR01CU001.outbound.protection.outlook.com (unknown
 [52.101.225.116])
 by repre.tmes-in.trendmicro.com (Trend Micro Email Security) with ESMTPS id
 9721BC000429; Mon, 14 Dec 2026 06:14:04 +0000 (UTC)
Received: from MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM (2603:1096:a01:cc::6)
 by PNVPR01MB13587.INDPRD01.PROD.OUTLOOK.COM (2603:1096:c01:350::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Mon, 14 Dec
 2026 06:14:01 +0000
Received: from MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM
 ([fe80::c284:c893:95b6:d2a3]) by MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM
 ([fe80::c284:c893:95b6:d2a3%5]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 06:14:01 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; none
X-TM-MAIL-RECEIVED-TIME: 1797228844.618000
X-TM-MAIL-UUID: 0749fbc0-2374-49b9-afc7-ebdcb54e2d61
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=satgeITswlRoM4T8S5q35FmiEn9p0X5o+2+1QKhW3rhQYpjsfq4yAl2qc/DNSOTQZUfLxbec/hu+7ecHJaD3+HNFYRKaToRo/3se0NoeIhtR8D+jVsDAb6lWWu0Rl/wC5u2bunQuOv9hrwilR3N0dU+S0OQwBOgunUXxR8aidBlXEobvLF41W+rbzQQEFYBxhdsUkyKqPFWKwtt4tyrupiAQiIKq1LWS8FSzP16mTTpRNWXKssBAAvkJUDTu0xzASeMMrLPVUskPc46swC+3FouNrpigNCkq8QpZLiwYej9tBHD13o75oirp+/iiF3XiWXPMb1aRZOD1hdNorGobLg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=N/4CUJtZS9AQBXK5vIKcxrUN/jwrHOEBkgDkbmyBmhU=;
 b=lMwWpOoIPAUoVi770q3r+bvK+BXXfKjLBkkgXl111eMJ2T0F1YVPnGBBL/Uha+IeE4AYVijr+/T1xJgfdMzfB+pmp6JIUBLsrYI1z/CKwzBukvwWU3EZUyr48mLyAVFu5KBj45CBCJi+TLYhjILXXlIfs+/P53mAu2wyWn3DIMXaJEe/jbsqtLce+E8yt/PfNO1NbgCOMIUJmLH+tYeIwov9PeAWhKBgRJpxW1WJeetzqd4mjToBSf2IKPQdzCdtiJvhMmBj8dQQXKc/MYnBvmgRHWoTCwbizFROR+NS8yJRqQy+SHM3xR5wdmAMhedHVAQ7P4/NLDrJ7kAa3lFeTA==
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
 Grall <julien@xen.org>, =?iso-8859-1?Q?Roger_Pau_Monn=E9?=
	<roger.pau@amd.com>, Stefano Stabellini <sstabellini@kernel.org>
Subject: [PATCH v4 1/2] xen/riscv: implement udelay()
Thread-Topic: [PATCH v4 1/2] xen/riscv: implement udelay()
Thread-Index: AQHdi5JQMwcoMUgJ10Oq94GRR+EfmA==
Date: Mon, 14 Dec 2026 06:14:01 +0000
Message-ID:
 <MA0PR01MB9217A323B64DED3F56CCE22CFD502@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
References:
 <MA0PR01MB92178019BB1BF6D05BB8C812FD502@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
In-Reply-To:
 <MA0PR01MB92178019BB1BF6D05BB8C812FD502@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
Accept-Language: en-IN, en-US
Content-Language: en-IN
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=electrifex.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MA0PR01MB9217:EE_|PNVPR01MB13587:EE_
x-ms-office365-filtering-correlation-id: 9bdbca07-2e34-4335-5fd3-08df59a9728a
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|1800799024|7416014|376014|56012099006|261009223027099003|38070700021|18002099003|22082099003|261022075727099003|261028144727099003|261102123227099003|261021123027099003|261021121427099003|261026121527099003|261026140227099003|261022105027099003|10067099003;
x-microsoft-antispam-message-info:
 YXATOOEHp76AsEhgMl9UtqRHoMJk9WtJRu2GyXzxllqaM6E3huy5eAxkDBtPcUc2oQF76sx4OYtaCaaLN4qyaSPaXyLjswH6yGcXsEvuS/fricrrsHKQwZaEnp1XENNK3/VfYz27YeqPlLdimdh84ReUqspj3ArPE9uJmYPvqby9O30IsVOXdAkFBYiVdkXItumlqDxgwG4I1u3MEiLkq+E2U5Yov+rmhlgMQPojh82arLi3GWhk9BHHLFx0fXVp9fBr58aaftNFQaLZ8a/8HuFeYuP54/MQ1UO376OyvzieVgs7Ubn150Q106hPi1xNQ1zMt2m/jdwG7tCWd97H+eULrLDzAPlUI6XGKqyGIF5xALcHE2kUj6quecQoQoZ9DyTgYI+GiMAkkRG33jtGHg6XgeYMcnAhc6J/lhHUQPcW9Anb4GOGEzsy/5w79TKGb0Y4PDLu4bt4mpxqTVm0ctifrelgSmcyPgE2Z2IPRTgbDgpxAzZ0R3nwoKlyGmDtowIUVWCpUzZCObUQGJMIbtCbiLEtcWFrmqij3WhcvZiUXfRRQ9Tb5ciL2TPRSxeoWkG0htOR43bN15KooqIT1pCuuWzhdMQsGa+ZcFJhXK1LzxL+90x1wsj5fWytbU8G0L2Ni3FUh7UhJU3yydsFhNWIoJLHwyaCjkgM7OTV/0ZYK04imX+hYXOxdpR7jP8idljwefohKP6Jire4UKtH/4AsaFW8xCG62kz+LQVO8Jk=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(7416014)(376014)(56012099006)(261009223027099003)(38070700021)(18002099003)(22082099003)(261022075727099003)(261028144727099003)(261102123227099003)(261021123027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?mViFVxFKS6bFAZCZ6aNRaJQhlfXfXD1UjJNtUopKQKS7lHmRQnzZFFLb+D?=
 =?iso-8859-1?Q?5YU2AzW7pi8IAC1shuXChkIcw/TV+YpE8ecGtrx+YmD/TcdsxNCPHJDWgQ?=
 =?iso-8859-1?Q?PutSwF/FwflwKfFPPMzO9Boe97RMPBtqqehasS8a9jBrQ6FOp+EGZdOi45?=
 =?iso-8859-1?Q?xOn7A24ovUc6W51vcF1jzJmhTCG6dsCqsPcaIRxIOERkbKDocVZGavoXxK?=
 =?iso-8859-1?Q?r3dHk4yLnWUA/o3yr9wn+l8Sb0FCPVtbFQ/Bi9PQeTdRJQ60fWys9tDE9j?=
 =?iso-8859-1?Q?WMTbwgom/rjaFyjetAlEozE2p2rXWjU4lePcaE8Lcm2b4HfQV3z5mQjvtE?=
 =?iso-8859-1?Q?kC5zuO1/z0Wze+u+GaqQrKUh6BuE0WnNzW/VY23LgO1KFQA7Jm5h5xu1Hj?=
 =?iso-8859-1?Q?ma2jImATW+3soizmWermoAwMe7NRvcU4SzkZAh2kjUrEkA7kc4kSggFgaQ?=
 =?iso-8859-1?Q?VASvJfSrYJ8ke2UFWvYUl1cG+r28gktfyALRaqq2FAbLhW8o5N2mLMKv55?=
 =?iso-8859-1?Q?qXNW5MbZ+Eix/5emyUHTNIpzKh4vl1ROfXVcBM5r/elSUrFjNw45yaVK26?=
 =?iso-8859-1?Q?NuVVrt3UDSn2IbEdydjsEQLZrwz7ykDQpgZIHGonM31Oz6XtSbBHKG5tC8?=
 =?iso-8859-1?Q?a9u7TDNr5qEnw6uaxtp7sw1bxpJm6eS2aK+bEkf+BOg0iX0oipGLbgqYe/?=
 =?iso-8859-1?Q?4MOF/BZ4J4Ic+29tTrBP2dNMpT9W1DaH3RSZVz2v4OlDgs/TkfuT59ssrj?=
 =?iso-8859-1?Q?W5p0T/OB7G7lu/2DAGeyBkho0cyFwUEQa/dGqjraFt2qKxez8ptGf8jzmm?=
 =?iso-8859-1?Q?zH6wLuvkbSaGRypLRN80YahgTSoGM/0mbh++kUKAxi8esjbDSvPi4+L0A9?=
 =?iso-8859-1?Q?ik+y2D1PTrWxy2k4TbbFb3EAZbmX6LjBDL8ezcI868BtT/p5KBHy2bPcZI?=
 =?iso-8859-1?Q?gzzvV/t9J6QE01AbJLTFm+UYccmruP95JP0IBTQ5mlCXlRXcYUNleILnA1?=
 =?iso-8859-1?Q?tTfQsFp0fuZWOEDDtYWHhDBwcQlJgy2srfc/Nzh4t8gR3eu/dRmbYQmM8V?=
 =?iso-8859-1?Q?SmeX0IsWsKxCjiqGn9oABVyipmJ2uckrY923dz4gTnMhD/MJAeWvL3sTF1?=
 =?iso-8859-1?Q?0N7bLqR4LlkSPfLPSb/w/aaAEM5U/MqxKCumPqmZNvbU+MqS/IHaBCRmUv?=
 =?iso-8859-1?Q?DdhehRWLgPYSMLDd8rtKndNbODUU+wW2DQur5S6Yj54cXhD99LJWhWZoz/?=
 =?iso-8859-1?Q?Q7ItKdBivQ8aYFxFPbEJ7feIVUfsak3+5PXfPOO8R0wNmqavIpHG5WUuIW?=
 =?iso-8859-1?Q?AbEzgwRtrFw1ZI4/yxz/X4zIAitlVRuASOMsXSet/iqNcFTOlWPpeJxhVz?=
 =?iso-8859-1?Q?z9j+qg3JueKB8IIuNmMFpAoywy2Nv9VUhrlBNJRbsWiBfOTVCmeb/nHYKY?=
 =?iso-8859-1?Q?yLOf3DHQzYDNByviiHN5Lpji8idC1UYpb84/VjJdMP66stDDk/gGxNY2SZ?=
 =?iso-8859-1?Q?JGXVDp0ldxXEd4sxsGxDEuBKd24F7DZM+zCnSdFd0LGV+IDJ1EIfmZIJPN?=
 =?iso-8859-1?Q?/LemjSoN7t2FYaJv6j0Lja4gjkoG69Wh7mINn5Z8JT13jtAzewyGOMii6M?=
 =?iso-8859-1?Q?mCIQXqs6bitdHURNoa4RR2tF3nw3+fG9TiC4aGgBGPRgFXcv+Je/ax9ax4?=
 =?iso-8859-1?Q?Xn+eAwZTGKsjF7coh0MkN93+jfTbTvPbWNfKyeaeqDxxTjeZ/1XvH1G+9H?=
 =?iso-8859-1?Q?Dm4qi25u6NNEs04jhJN0BhrVGRbZllyp2M+sX4SAqL50tiR2Gu8EakP1FQ?=
 =?iso-8859-1?Q?S2GAlpxk3uMReIHMFq/jG/Ngy5BxWlo/YTGQaFv4dvzmwlzFGrx8?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked:
	c+DCUiU9efFU91ZGX2PvxH0K5HZyrNhxhjAnYy2kFQheX+SzeIPd8TDCRWWQjXzV50lW3KgJ8H8GJLLtfMrh2Egf1qVcrAOjZfcaiTWW1IQTeblFIAjuY9MCBhjwBL5zsDbZP+n09jjPq/I8jcxQl1v3/egLavV5gQEDIyCCpzke8xQFFVOKgr0tfsQUZaH6Z0UEXtWDF47QmVYkAriTiTfKC8fWDo35fisWAyeMcJNNhDUJQ/gaj1rlsWZFLNNu7NL06oSc1/8USBDQNf4+VnjGegnN4soDlJ5zSHg1M45XPxsTxrtesSJcN5rPydyOW/pu2Hr5GvhcPRjfYtq32w==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	Wk6PdtTCYyPuWTULeMuxy+m83lVvTU0/nbTRA+Oj3fWrfyLIu31BLtE2w1+iJZSADNI835R3Viicv/VoSVQEwIq+k5xN1lEhh8YHrRsNJtkozHFfEzhFy+uBEMVDPC2hivWrDclFiioB/VgMyeDsM3xmIOe6XVy4Wx41q8c+eA2/Yo3xpeQhZYozlJX1rwZkFCV3B3Id34+9ZaPRrN7cxQk/3wN5YQg+LWRcWiez0kfSpIeduwAehMuXUqq7iVZDeIsvjKCYxJAQkBfIjvpKCPsue6KHyRf4WYFVx846kktisTKVUYcBOE2yBrXvNnMQHS6iGHwdD/wIzzRT0CjOFMemWwVT/zVEMKtNGuSMy3eDAV8gzjQKsIfoXifdJaMdA58uNA/uceNz/cHxtaA/lPX4ElWw7XAp7P/YM6Dn1sBLMEjzLGBAUbc62wXIWpf8EWlpl+2SoWeow3VHD6HkrnZYxbIAj1ejsxtIiV1wXQXT4IrkYmqgVoV7yHHL1W8IRR2iJIJqEdOJ4D4SPO4UA9cyH/4ukfM3ynksYTNZ59JbhkDOKQRD4grcKQbw3lK7ObwzSdOuE6wBvtaE9WPBAFOK+OepfmUrBXZafs7OP8w=
X-OriginatorOrg: electrifex.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 9bdbca07-2e34-4335-5fd3-08df59a9728a
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 06:14:01.5745
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: f2626450-e675-4872-bae6-db17376f7643
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: WE/KjY+6NtO485WaiD/RzIX/dpK7ZJR3xk7xp3bH1RxWPIqpHZlNoVZ+Pm3vG2AvDeEEFk5PHJbBhZ0jghSnJcRrbb4IBekQBR2UEy4Ul2o=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PNVPR01MB13587
X-TM-AS-ERS: 52.101.225.116-0.0.0.0
X-TMASE-Version: StarCloud-1.3-9.2.1014-30380.003
X-TMASE-Result: 10--4.178200-7.000000
X-TMASE-MatchedRID: vP5VAypCNb2SCdEIB96XGlOLy7rRXaBmcVXPruWz8IDSzAWuZC7sRh87
	Llxga1tZKMmcFSJQVlUEPlmSMgJlo5iU9E7qU9yfYdhOdiv4miZR3UkpERYmZK3hlzDKLny5w5n
	Zy2X+Nx4ObBW6/DqoDOUTedInjF4ziRz4gknBIqD3vtfEQLhtk13qOIjXnJ6NwnWkERiSip0PFo
	+Mzn4RgT6KrNPuF5lFgptlgsbx031t/9ulvM0QMaSYFFz3IpxkyfjF8MS6pxUKfRG6d6HFrK+eC
	SMeOiOkQF65QdqOJ5iN4P4XksxlVznxJqun3snz5niL7fqNiFsh4WWPHpPFyrxlHLxKMKaRug5G
	IC7bkUaYo80Z5pDAuJwtLYi7BsD0ftwZ3X11IV0=
X-TMASE-XGENCLOUD: 2ff0d2c5-28ff-4480-8cff-4fa2cbc35fe1-0-0-200-0
X-TM-Addin-Auth: BdjMD9MbM6YowPIe2Me+ugQaK+EfqBrSdU6k5RsvxYlSIm88lUUllYjgvjn
	dW+raKyUs21psmI1TDF4nsitI4P3Cabws+OJMjjR1fTrU1Wsvrjs7jukuk4aLeKOAOiY72dqJAN
	xzUWJo+Sfe9JKEG9pqg7QM4TFoAL+vaK2DcNFpFPwuUlBTqmnXns7+3zSqS3ujZIjwYWrNPYkTr
	CXmZg0SjlpyDaFy2CSUlnBhCN+eEfNaG08CjtA+ArvNQzKtbe7nEDCDeA2He3Ex7q9TwhqG9Wk5
	WD3x78GBDuPHGwEfW6kC92h/nBTsBxWwdK6H17w7EzPdT7W6xnVhd9DUrA==.yiBRqvwtuSGFZg
	ewfrKeW8s4uA0BzEHTx4ocRNNTEy7EJEGc5nErOnmprXmO9PoSQm69pX63ERlmpHx7+lvX8KmlQ
	Zq87npufXJslrBxIuWfdIbFWuP8v7f03Tl3I4A1Tk0cmHAonj6lq0pt5wmb9eImffu8OTKBP3JT
	wnOf/zainL/9kqn6/yNCrlgmP9lhY5pyM8D4Ny8oFii/WsDe0ur2tuZLx7DU/pBfoqM2lCXmq+Y
	akC/PGmZHRVF3OpeQ06AsXHzjvusPX0D7nkLJcAZrI9pG2siN+AJDkxL60N2ZR9lJ35/C3N0ZBe
	6aeOJCHrMU/XUWCYwJsMyrWgfIpA==
X-TM-Addin-ProductCode: EMS
X-TM-Deliver-Signature: 5913B34FC3A9880FEF9F795797B3AB60
X-purgate-ID: tlsNG-d62444/1797228850-4E5455FD-5D85EEDD/0/0
X-purgate-type: clean
X-purgate-size: 3242
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

udelay() is still a stub that hits BUG_ON(), so mdelay() can't be used=0A=
on RISC-V, for example to honour the delay in machine_restart().=0A=
=0A=
Implement udelay() by busy-waiting on the time CSR, as Linux's RISC-V=0A=
__delay() does. Convert the delay to timer ticks once, dividing cpu_khz=0A=
by 1000 first, as x86 does, to avoid overflow in the multiplication.=0A=
Round the division up, so that a timebase below 1 MHz doesn't turn=0A=
every delay into zero ticks, then spin until that many ticks have=0A=
passed.=0A=
=0A=
cpu_khz is only set by preinit_xen_time(). Before that it is 0, and=0A=
udelay() returns without waiting.=0A=
=0A=
Assisted-by: Claude=0A=
Signed-off-by: Anandu Padinhare <Anandu.Padinhare@electrifex.com>=0A=
---=0A=
Changes in v4:=0A=
- Divide cpu_khz by 1000 before multiplying, rounding up, to avoid=0A=
  overflow in the tick calculation, and use do/while so that=0A=
  cpu_relax() runs between any two get_cycles() calls, as x86 does=0A=
  (Jan).=0A=
- Baptiste's v3 Reviewed-by isn't carried over, as the code changed.=0A=
=0A=
Changes in v3:=0A=
- Move udelay() into time.c (Baptiste).=0A=
=0A=
Changes in v2:=0A=
- Reword the commit message and return early when cpu_khz is=0A=
  0 (Baptiste).=0A=
=0A=
 xen/arch/riscv/stubs.c |  7 -------=0A=
 xen/arch/riscv/time.c  | 17 +++++++++++++++++=0A=
 2 files changed, 17 insertions(+), 7 deletions(-)=0A=
=0A=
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
diff --git a/xen/arch/riscv/time.c b/xen/arch/riscv/time.c=0A=
index 97ebe402ae..1d0ba41fd8 100644=0A=
--- a/xen/arch/riscv/time.c=0A=
+++ b/xen/arch/riscv/time.c=0A=
@@ -1,5 +1,6 @@=0A=
 /* SPDX-License-Identifier: GPL-2.0-only */=0A=
 #include <xen/acpi.h>=0A=
+#include <xen/delay.h>=0A=
 #include <xen/device_tree.h>=0A=
 #include <xen/init.h>=0A=
 #include <xen/lib.h>=0A=
@@ -9,6 +10,7 @@=0A=
 =0A=
 #include <asm/cpufeature.h>=0A=
 #include <asm/csr.h>=0A=
+#include <asm/processor.h>=0A=
 =0A=
 unsigned long __ro_after_init cpu_khz; /* CPU clock frequency in kHz. */=
=0A=
 uint64_t __ro_after_init boot_clock_cycles;=0A=
@@ -29,6 +31,21 @@ s_time_t get_s_time(void)=0A=
     return ticks_to_ns(ticks);=0A=
 }=0A=
 =0A=
+void udelay(unsigned long usecs)=0A=
+{=0A=
+    cycles_t ticks, start;=0A=
+=0A=
+    if ( !cpu_khz )=0A=
+        return;=0A=
+=0A=
+    ticks =3D usecs * DIV_ROUND_UP(cpu_khz, 1000);=0A=
+    start =3D get_cycles();=0A=
+=0A=
+    do {=0A=
+        cpu_relax();=0A=
+    } while ( get_cycles() - start < ticks );=0A=
+}=0A=
+=0A=
 /* Set up the timer on the boot CPU (early init function) */=0A=
 static void __init preinit_dt_xen_time(void)=0A=
 {=0A=
-- =0A=
2.53.0=0A=
=0A=

