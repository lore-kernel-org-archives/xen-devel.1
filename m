Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C57D8606A320
	for <xen-devel@archiver.kernel.org>; Wed, 16 Dec 2026 09:32:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=hXfIOrIy;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=hXfIOrIy
Received: from list by lists.xenproject.org with outflank-mailman.1533993.1715562 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdlMb-0004kh-N4; Wed, 16 Dec 2026 09:31:57 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1533993.1715562; Wed, 16 Dec 2026 09:31:57 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdlMb-0004ka-JQ; Wed, 16 Dec 2026 09:31:57 +0000
Received: by outflank-mailman (input) for mailman id 1533993;
 Wed, 16 Dec 2026 09:31:57 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Bertrand.Marquis@arm.com>) id 1xdlMa-0004kP-Se
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 09:31:57 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdlMa-00Dlkk-94
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 10:31:56 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Bertrand.Marquis@arm.com>)
 id 6b225a86-8faa-0a2a0a5109dd-0a2a4504e902-30
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 10:31:56 +0100
Received: from [40.107.159.63]
 (helo=OSPPR02CU001.outbound.protection.outlook.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Bertrand.Marquis@arm.com>)
 id 6b225a8b-b57f-0a2a45040019-286b9f3fbf7c-3
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 10:31:56 +0100
Received: from PR1P264CA0173.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:344::19)
 by AM0PR08MB083641.eurprd08.prod.outlook.com (2603:10a6:20b:80b::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 16 Dec
 2026 09:31:53 +0000
Received: from MI3PEPF0000855F.eurprd05.prod.outlook.com
 (2603:10a6:102:344:cafe::7b) by PR1P264CA0173.outlook.office365.com
 (2603:10a6:102:344::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 09:31:53 +0000
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 MI3PEPF0000855F.mail.protection.outlook.com (10.167.240.27) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Wed, 16 Dec 2026 09:31:52 +0000
Received: from PAWPR08MB9518.eurprd08.prod.outlook.com (2603:10a6:102:2ed::19)
 by AS8PR08MB7837.eurprd08.prod.outlook.com with HTTP via P2P;
 Wed, 16 Dec 2026 09:31:18 +0000
Received: from PAWPR08MB9518.eurprd08.prod.outlook.com
 ([fe80::9494:f5fe:7804:ebe0]) by PAWPR08MB9518.eurprd08.prod.outlook.com
 ([fe80::9494:f5fe:7804:ebe0%3]) with mapi id 15.21.0688.013; Wed, 16 Dec 2026
 09:31:16 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=arm.com header.i="@arm.com" header.h="From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck"; dkim=pass header.s=selector1 header.d=arm.com header.i="@arm.com" header.h="From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck"
ARC-Seal: i=2; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=SN8NCexC+ciWz3faJg54eY3+OxTOQaKdiywvy9RmmIbD/nNRN1/U+WkWQeNH4K2aF3wwHtw3sCqn1GXF1l+kgJVLUrCJYwhQnu3L7rGa7acSeCIOoIwi8eU6f4ATp0uZuIJNzIyWPVweBs6pOx5HVgn7P49GD8Pj6SPk0+ZNufcfIVeOhNAZp8h46jRsSZA1tsQRB8O8AmavLQD9ChK5gJCYXLcRAM44+xBFbS2WF/bhJKAcbP6Yy3JSiX5wnyZLE5jxWWA+QH+6By1fefK71O+BGfu21rjCMhDxP6rmhq8dO6FcN5C4+cBrDVYPmwr4/iyZBTpVxhHLe44d8GXaGg==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SnKh3N/laKI3FM5M2H20tCHo9z8W4X53gFcCzi1zi1Y=;
 b=dbEpZojMxuyKrnd19ijf4uQ9FgW6878b4wvRcIbG03FCXFeii5HKvY+AIt4zaZ8E0PJNBJy5ByBAiBO442bTOLBNAtWG++R9aw3vtk3r72371gOfSRfT2d5D+5nLQEK4dQblNG/owQ897/lA+0VzEPkiif08ChAg+yma4DvRdN4TO1JUEncy4nZzD1V9LHBSkCv+7mGWL6woqK6GB0haW1oLQwL5vTeHb85/qFpTU05UPP6Fib2BpyN18+0UFS9N2ggS2UBN/zxtrEp9Q14NUXiIjoHRILve9XQDYLl7Xa8Zo/KZHa8O3fGtvPc7p1aHTfUmuea7BDKqqVc5BSrXyw==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=epam.com smtp.mailfrom=arm.com; dmarc=pass
 (p=none sp=none pct=100) action=none header.from=arm.com; dkim=pass
 (signature was verified) header.d=arm.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=arm.com] dkim=[1,1,header.d=arm.com]
 dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SnKh3N/laKI3FM5M2H20tCHo9z8W4X53gFcCzi1zi1Y=;
 b=hXfIOrIyKMx5Bf58P3N4AF2b+OA1kuFsh85YmTOIJjcXuLJ/NTEFc7QhKhREwPXY+f+7u6xc2r9Bg0bKRyQe6f42IsW4NaGTdLIwt7gHE/UBi8T3A15r19Z3FuFb/8kYsVFY5TaFnd6pHypxR/lXULCqG8+Cg1fmpn0Np1EDRmo=
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com; dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AKxDwuVokibL96fM/Lnko3gFSxW0e/Ky8Hdm0KQOEmhiTqp39lX7LuBaw3ebuxpmTyxRtjbSLVGPZRPpVooZxf6hU0lrZeXqL3gP5ck95zYoWjydZDkrCKpvE09Vh/Wa3nrJO/I6RaW5uG0NsHkrnCJv4LkzGTZdYTc3dSy+Tz8ZxEdjd5c9E/q5YpXq7JBLfkl5Ma8Mtl5jprzJr3gmIsZUU3Oi9GsJ+Py+17AvUjk1DXOz4zaM4hJgQ/2jPsKl2bX2XzI4GpEXragqbqzwJG0w7zSH1fal99r06KsuKx9TN8b85l+z0LgIVOgitP19IdiSQQ13cPhGW3Ier8tOAg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SnKh3N/laKI3FM5M2H20tCHo9z8W4X53gFcCzi1zi1Y=;
 b=r6bOgMfHLWcdvSMVy1cAfmHnN5aF9j0F0N3aP8BEWw+YsDd44onmBVb0cMPy9voqhvxbvamtmmkaxV1Ks+7OxCHwyBuC+o9rpl9oUBJ2Mn+SLrBedvovA/ltr+IkulTXdAsk8iJ2b6/dCA/vmaoEY441cmsFpt9UeZ7esaFeLB4vTRS0+7fJx+xubizF4M5Svrt3Bv0/L2k71NKrS2WlORWC0dctxvCUc6p72NZJ6hXZaqGKqVAAbKXpB+66CDGaGy7nD+Fs9DRNii8vUv4sj5i8mA97if4//yC+4a0EA4uWmiit8asAytYLRTQzeOD9RAUbOshRZPuT3u4I97ZDBg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SnKh3N/laKI3FM5M2H20tCHo9z8W4X53gFcCzi1zi1Y=;
 b=hXfIOrIyKMx5Bf58P3N4AF2b+OA1kuFsh85YmTOIJjcXuLJ/NTEFc7QhKhREwPXY+f+7u6xc2r9Bg0bKRyQe6f42IsW4NaGTdLIwt7gHE/UBi8T3A15r19Z3FuFb/8kYsVFY5TaFnd6pHypxR/lXULCqG8+Cg1fmpn0Np1EDRmo=
From: Bertrand Marquis <Bertrand.Marquis@arm.com>
To: Oleksandr Tyshchenko <Oleksandr_Tyshchenko@epam.com>
CC: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, Rahul
 Singh <Rahul.Singh@arm.com>, Stefano Stabellini <sstabellini@kernel.org>,
	Julien Grall <julien@xen.org>, "michal.orzel | Guest" <michal.orzel@amd.com>,
	Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Subject: Re: [PATCH 2/2] xen/arm: smmuv3: Avoid double iounmap() on probe
 failure
Thread-Topic: [PATCH 2/2] xen/arm: smmuv3: Avoid double iounmap() on probe
 failure
Thread-Index: AQHdi9rmlO6MxZYO+kOprx9vjexQ3bdfaKKA
Date: Wed, 16 Dec 2026 09:31:16 +0000
Message-ID: <66A593B6-D8B4-495F-A88D-A16ADC57FDF5@arm.com>
References: <20261214145336.2173339-1-oleksandr_tyshchenko@epam.com>
 <20261214145336.2173339-3-oleksandr_tyshchenko@epam.com>
In-Reply-To: <20261214145336.2173339-3-oleksandr_tyshchenko@epam.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-mailer: Apple Mail (2.3864.700.51.1.4)
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
x-ms-traffictypediagnostic:
	PAWPR08MB9518:EE_|AS8PR08MB7837:EE_|MI3PEPF0000855F:EE_|AM0PR08MB083641:EE_
client-request-id: 9d415113-26e7-4526-93c0-b3513de8bead
request-id: ca29de0f-33d5-491f-4a55-08df5b575554
X-MS-Office365-Filtering-Correlation-Id: 4ce16e4e-d438-4124-6894-08df5b576aea
x-checkrecipientrouted: true
nodisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|10070799003|23010399003|376014|1800799024|366016|56012099006|11063799006|4143699003|261009223027099003|6133799003|38070700021|18002099003|22082099003|8096899003|261102123227099003|261026140227099003|261028144727099003|261022105027099003|261021123027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info-Original:
 c097siFFYUtKdCl2O3yXGhxvbaplkwNCI1o12ncl4HEx8QlQt3rEgiJwGV6Yvq2fP08V0h6GZorm5lsCQxCtgYipGFYFwYG/shymDywmLnVUfOWXCZBNcbTTmSW20DK8XV10ES76uqu8Skfc5LAZ2hHYb2e/WY4P5XdPUdMh0u/BUMsV1P9pG3ffbmbzYFYnFkUyrY6O/e8M7t+D+iqNG1XMg1YZYJ4o1t7tdRGGTPTxSnVusrR73TYLI9/M8V0b8kRTySrcz+3hV8Iqrx42oTAFLoupUxxbG81RGPwviWPpJQRqFXgtYZPzfspXyWXeu73Fmjn1P+9YwrmlsGp8A2WHjOUN79U6nElI6v85kX/gtMpQJhJhJ7JFV2xep/OhCXKGCT2AoeeqkoVvjln2tlvee5Yh0LiTW1zSkf9sO/llfOozEUoni00iqMoRmnGWtTzwA0gCNSyqf6nEvxB046BuMiXQ7JARyNfo2yQ0jQ7uyyluV37F5yODZFagoIczxQE/tanLRypVIej8b3gUmcoQMSk4FIk/4JYKWUNDOS0D5SUyjnoH8tniWkx4lbbgKG3XDGSdA/F+JhpfhBpaup4F08tV1W2VKcd4386hV9C4+ggc+N32sEq8byuVuFDb0nUnONqEdlA+aHWjCXMys4LLPTfcRlZoZ9/qT6C6nig1oj68PJyMo057nUS2qa10mNOmvOAPYWEEqXP9k6X+zWMkbIUPcGD/CIvYtNNckd4=
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(23010399003)(376014)(1800799024)(366016)(56012099006)(11063799006)(4143699003)(261009223027099003)(6133799003)(38070700021)(18002099003)(22082099003)(8096899003)(261102123227099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021123027099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
Content-Type: multipart/alternative;
	boundary="_000_66A593B6D8B4495FA88DA16ADC57FDF5armcom_"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked:
 BSL7s9drvjytj87V3ZTAXqNtAHO/IAMP5fujXhYrCtQds17iRbqNhYeZjLgYeY00lfuyQyA+WmPU3y+mfkJ4YXyTj/GJC5YsWfJxbUEJFLau9Ho+CaxuXC2eMrNHrt0jE+WkczbKO1gbj4cbdCt9VtDkJ/Kt9WX+eNewiIzC42MKW4Yan+S8NbWPwPzOtYvA5XPaC3/53xW9qwycRpFaGtZYbGT+EBId7VILC8OxSQJHq/YXQ5a2L6SI4bIBOrcbSQXacRnx/Rwf7IIDDWP0Qc+1cFgh7PF4wQJhyiQ5/gWOHLINSa1Vs/xXitkREhRAlzlV+HjZlE1yWZd1a8Hkpw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR08MB7837
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 MI3PEPF0000855F.eurprd05.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	ca29de0f-33d5-491f-4a55-08df5b575554
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|23010399003|1800799024|14060799003|36860700016|376014|35042699022|18002099003|22082099003|10067099003|261021123027099003|261021121427099003|261026140227099003|261102123227099003|261028144727099003|261022105027099003|261009223027099003|6133799003|4143699003|11063799006|56012099006|8096899003;
X-Microsoft-Antispam-Message-Info:
	LJ7wPdGq0I+cGAwLJnvohplu+s4W+T7MhGLpHOHTgQIdTi5ffHfNprwQPKNwCpn8+EiJ9+XmNKAxme8AeIfIi39pKRW0AApI8W/Rl9zPdCKOvPBGWgoi6njwMOLlKpKRF6KWfEtqMEOv3dqxkx91A5L12/9CZhuQ2p0E5PqGhquKFXCe1cxyCqiLQwke/mHZmMUy9eI+OljxUrfi0lTCNpnxUbly+gk7U164lW9LKATVNcr0DCXTuIO36rFg6IDgRRLKSm4z4ggPUuyEXSTLhM0oC02ex6D5Jh/g5VuSqpI7jJpraxnLxRdGg1HjzgDx4IRZPZp9rzXis7XCQlVzxXcpbSAiF9dbVZvY+uBlkx3WaP0gWD+tgFInoWjgiUbFsDle6mqlrrDK9kP75g6iud4VgHT7LoYU7X/oIm0cGxBiGO3FlrmHTI1Kqlk4flMqw9QsyqLTyaLWJkCLZOUtd0W2jqb2h08R9iQYPaYhPbSD2rfTiwSxykSe55psP5D7zx0Tv5FkWSGshV4895Wth0H61TMtnBbXVF15NkiOclrxFzH1Nkj+8UT2jHzZIgx3uqzRUGbbjHX/AIUd9qHDt40+WxOPxbTE2UPvgsRvTVGQeN3dBMA35sq/gJNL3M6FtzmmYcsf+dc6mpE2fF9aQo9mLrUG0HPyU8wT15p2HhVfRPjm0pJfSrDIcTjIM3Ebn1i+FkN+hFHjvTNlZ+FONA==
X-Forefront-Antispam-Report:
	CIP:4.158.2.129;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:outbound-uk1.az.dlp.m.darktrace.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(1800799024)(14060799003)(36860700016)(376014)(35042699022)(18002099003)(22082099003)(10067099003)(261021123027099003)(261021121427099003)(261026140227099003)(261102123227099003)(261028144727099003)(261022105027099003)(261009223027099003)(6133799003)(4143699003)(11063799006)(56012099006)(8096899003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	C7ar6r56YQ6QQCfBvVRqgWzCRfGmPyjAd04Msl2Tg1fCV6CKQr56e8YHGBMoQP3A7N1SYtmqYUWQ0xSvRcEYiPHbGbtNOZxTWwA5eBCoOLx/ZylB57Js2njSk1qVlmt2Wj5v1OynlRGdUrNkRitE4GkwIPBTtQcAN7KK3y7iHL/OiIvMeG910kdFXNncxuGEmgHWOYhbX2YNgmX+g6iwAraiEsI3ks1pRE9Ba9HGSde2JVy3vayAOPIEiynyDYs/VAT4Dib6MucygG2eIiSfgTC9FhLs6bD390tD+UYntXZISAznZQmyl56kGBh70txu+liPCz6xPrN05oyQFIpbFnlhwPMW36q7ZDGet4wy0cXqKxe3U01Nym3tO7SVbAggUqV861e56XcC1VBDmvO3jp3dMeK7eHgYqf/m3/Yu8ZsIedCk+ZAtlMcZhGHKTEd6
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 09:31:52.2146
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4ce16e4e-d438-4124-6894-08df5b576aea
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d;Ip=[4.158.2.129];Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MI3PEPF0000855F.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM0PR08MB083641
X-purgate-ID: tlsNG-ebf023/1797413516-526CAB50-F1F3E503/0/0
X-purgate-type: clean
X-purgate-size: 4301
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--_000_66A593B6D8B4495FA88DA16ADC57FDF5armcom_
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

Hi

On 14 Dec 2026, at 15:53, Oleksandr Tyshchenko <Oleksandr_Tyshchenko@epam.c=
om> wrote:

When the SMMU register region is not larger than 64K, page1 is set to
base. If probing fails afterwards, the error path calls iounmap() twice
on the same mapping. The second call triggers a WARN in vm_free().
Skip the page1 unmap when it aliases base.

Fixes: 452ddbe3592b ("xen/arm: smmuv3: Add support for SMMUv3 driver")
Signed-off-by: Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>
Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>

Acked-by: Bertrand Marquis <bertrand.marquis@arm.com<mailto:bertrand.marqui=
s@arm.com>>

Cheers
Bertrand

---
xen/drivers/passthrough/arm/smmu-v3.c | 2 +-
1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/xen/drivers/passthrough/arm/smmu-v3.c b/xen/drivers/passthroug=
h/arm/smmu-v3.c
index eb8ced636f..2a3e9f9e5f 100644
--- a/xen/drivers/passthrough/arm/smmu-v3.c
+++ b/xen/drivers/passthrough/arm/smmu-v3.c
@@ -2719,7 +2719,7 @@ static int __init arm_smmu_device_probe(struct platfo=
rm_device *pdev)

out_free:
arm_smmu_free_structures(smmu);
- if (smmu->page1)
+ if (smmu->page1 && smmu->page1 !=3D smmu->base)
iounmap(smmu->page1);
if (smmu->base)
iounmap(smmu->base);
--
2.34.1


--_000_66A593B6D8B4495FA88DA16ADC57FDF5armcom_
Content-Type: text/html; charset="us-ascii"
Content-ID: <B7913BC1552ACC45A2500F17997E5665@eurprd08.prod.outlook.com>
Content-Transfer-Encoding: quoted-printable

<html aria-label=3D"message body">
<head>
<meta http-equiv=3D"Content-Type" content=3D"text/html; charset=3Dus-ascii"=
>
</head>
<body style=3D"overflow-wrap: break-word; -webkit-nbsp-mode: space; line-br=
eak: after-white-space;">
Hi<br id=3D"lineBreakAtBeginningOfMessage">
<div><br>
<blockquote type=3D"cite">
<div>On 14 Dec 2026, at 15:53, Oleksandr Tyshchenko &lt;Oleksandr_Tyshchenk=
o@epam.com&gt; wrote:</div>
<br class=3D"Apple-interchange-newline">
<div>
<div>When the SMMU register region is not larger than 64K, page1 is set to<=
br>
base. If probing fails afterwards, the error path calls iounmap() twice<br>
on the same mapping. The second call triggers a WARN in vm_free().<br>
Skip the page1 unmap when it aliases base.<br>
<br>
Fixes: 452ddbe3592b (&quot;xen/arm: smmuv3: Add support for SMMUv3 driver&q=
uot;)<br>
Signed-off-by: Oleksandr Tyshchenko &lt;oleksandr_tyshchenko@epam.com&gt;<b=
r>
Reviewed-by: Stefano Stabellini &lt;sstabellini@kernel.org&gt;<br>
</div>
</div>
</blockquote>
<div><br>
</div>
<div>
<div>Acked-by: Bertrand Marquis &lt;<a href=3D"mailto:bertrand.marquis@arm.=
com">bertrand.marquis@arm.com</a>&gt;</div>
<div><br>
</div>
<div>Cheers</div>
<div>Bertrand</div>
</div>
<br>
<blockquote type=3D"cite">
<div>
<div>---<br>
xen/drivers/passthrough/arm/smmu-v3.c | 2 +-<br>
1 file changed, 1 insertion(+), 1 deletion(-)<br>
<br>
diff --git a/xen/drivers/passthrough/arm/smmu-v3.c b/xen/drivers/passthroug=
h/arm/smmu-v3.c<br>
index eb8ced636f..2a3e9f9e5f 100644<br>
--- a/xen/drivers/passthrough/arm/smmu-v3.c<br>
+++ b/xen/drivers/passthrough/arm/smmu-v3.c<br>
@@ -2719,7 +2719,7 @@ static int __init arm_smmu_device_probe(struct platfo=
rm_device *pdev)<br>
<br>
out_free:<br>
<span class=3D"Apple-tab-span" style=3D"white-space:pre"></span>arm_smmu_fr=
ee_structures(smmu);<br>
-<span class=3D"Apple-tab-span" style=3D"white-space:pre"> </span>if (smmu-=
&gt;page1)<br>
+<span class=3D"Apple-tab-span" style=3D"white-space:pre"> </span>if (smmu-=
&gt;page1 &amp;&amp; smmu-&gt;page1 !=3D smmu-&gt;base)<br>
<span class=3D"Apple-tab-span" style=3D"white-space:pre"></span><span class=
=3D"Apple-tab-span" style=3D"white-space:pre"></span>iounmap(smmu-&gt;page1=
);<br>
<span class=3D"Apple-tab-span" style=3D"white-space:pre"></span>if (smmu-&g=
t;base)<br>
<span class=3D"Apple-tab-span" style=3D"white-space:pre"></span><span class=
=3D"Apple-tab-span" style=3D"white-space:pre"></span>iounmap(smmu-&gt;base)=
;<br>
-- <br>
2.34.1<br>
</div>
</div>
</blockquote>
</div>
<br>
</body>
</html>

--_000_66A593B6D8B4495FA88DA16ADC57FDF5armcom_--

