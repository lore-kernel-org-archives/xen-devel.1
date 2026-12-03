Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFDE2606A330
	for <xen-devel@archiver.kernel.org>; Thu,  3 Dec 2026 16:57:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=iLPjng85;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=iLPjng85
Received: from list by lists.xenproject.org with outflank-mailman.1512783.1704727 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZA7d-0004gO-Su; Thu, 03 Dec 2026 16:57:29 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1512783.1704727; Thu, 03 Dec 2026 16:57:29 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZA7d-0004gH-PQ; Thu, 03 Dec 2026 16:57:29 +0000
Received: by outflank-mailman (input) for mailman id 1512783;
 Thu, 03 Dec 2026 16:57:28 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Bertrand.Marquis@arm.com>) id 1xZA7b-0004gB-CM
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 16:57:27 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZA7a-00FXpf-Om
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 17:57:26 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Bertrand.Marquis@arm.com>)
 id 6b119f60-8faa-0a2a0a5109dd-0a2a4507b238-46
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 17:57:25 +0100
Received: from [52.101.72.12]
 (helo=AM0PR02CU008.outbound.protection.outlook.com)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Bertrand.Marquis@arm.com>)
 id 6b119f75-b4ea-0a2a45070019-3465480c62f8-3
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 17:57:25 +0100
Received: from AM8P190CA0023.EURP190.PROD.OUTLOOK.COM (2603:10a6:20b:219::28)
 by AS4PR08MB7506.eurprd08.prod.outlook.com (2603:10a6:20b:4f8::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 16:57:22 +0000
Received: from AMS1EPF00000091.eurprd05.prod.outlook.com
 (2603:10a6:20b:219:cafe::18) by AM8P190CA0023.outlook.office365.com
 (2603:10a6:20b:219::28) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.11 via Frontend Transport; Thu, 3
 Dec 2026 16:57:22 +0000
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 AMS1EPF00000091.mail.protection.outlook.com (10.167.242.88) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Thu, 3 Dec 2026 16:57:21 +0000
Received: from PAWPR08MB9518.eurprd08.prod.outlook.com (2603:10a6:102:2ed::19)
 by GVXPR08MB10763.eurprd08.prod.outlook.com with HTTP via P2P;
 Thu, 3 Dec 2026 16:56:47 +0000
Received: from PAWPR08MB9518.eurprd08.prod.outlook.com
 ([fe80::9494:f5fe:7804:ebe0]) by PAWPR08MB9518.eurprd08.prod.outlook.com
 ([fe80::9494:f5fe:7804:ebe0%3]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 16:56:45 +0000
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
 b=sjwc/BlWDcuL7W6XFxamsEu0Ka0q9GAWHq2hBqSgagUPH2iDQh5HmlB1HIt7huKLKsPFlZIOPveXVZbnSTTwOx9HGhmWGpyCp5G2J9u+1x3MQI23j+8R0HSLLMq/mVYuGvhs2+BXsBG8J81yH6G26zx8kqOvPKVh4DRHUIbuhvI4HN6MePIRfffr+E5dPSYAmxN4ojbLKlUd33PvOwIXEROajJHw0d9fIEcKxI07DZAoUBkmzNHNG6nJMBACte0ybqxWvoVg5ZzKCJsRLaAvGCkbqt0r7v8/MnaV/zwT7P6HpjFfdnk5OyHvWGIuspue+NHlu+aH+94uUX2ZzUi3hg==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DMQGYHFko3DihTLIuRyUcQvCY4XK3a0as9L8XrVlgmY=;
 b=Hwwf9GP/oX63jm00ZkBTVcNutz0g2Sq8KrhBIo3fDE1Z835dAcmtQgUnyDbJshcdHlQQ4On+v8udq4jQu5ZnEavvtW8rcgGch1Xmv1C7kcfgqdpbOb1ZjWOihK3T0IuwR4yjTZ/UMbmG4iH8ykYoKYN7FMCz64aABRe9+l6CL0jK8iqPIalWVJXtSCXDY21GejLfbdxTBbnHK2hthCmgoIsFuSxjgmnhW9RA0wHhcd0VpEKjtx9WbMjoVl2y4YhT7QF2Gy4DQyWGwRJCyur3RwrJQhC8AyHfY+rqe1TznjWfGcuNXR4JOeE7d1ReSVTVc1l61LvfZjL/FAKyFDCo9A==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=epam.com smtp.mailfrom=arm.com; dmarc=pass
 (p=none sp=none pct=100) action=none header.from=arm.com; dkim=pass
 (signature was verified) header.d=arm.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=arm.com] dkim=[1,1,header.d=arm.com]
 dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DMQGYHFko3DihTLIuRyUcQvCY4XK3a0as9L8XrVlgmY=;
 b=iLPjng85ULN7JhxGlp8MweJsq082CwSviaGBEY4oXV+qVu8EfDr82e1CMNnjF6WY4lODml57XG9sGJnWTeJg0F1gloUkkT8YQhEypMCbLhSHtWqjdBRoaOzxxWe5w5CRWzJVMh+aRYTo2lqZqD3UUEBw52CSPoUXleWYXL/d0Qg=
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com; dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pG5VjulT1wzInuH0VjHH0h+LUJnAtDYOaTtJ+cE9o0ypYilkwXf2SQSAwRYfZPZKRVfk6FojBIPFsaGaHC3HEwq9GucXqN1JJIQNzGXrC7FECpBB/+6D9OQtx8j2whDbMbDDeSnKkzLebZ7CLNTfUdQkLgO2YCbYdcml/9+JPjC7g/0M1Ts17y1Ntmfg1bke92x82p+9+W7DcZmGsu2TAbdH16ClhU4qjgCvPry4wzI4JGMwoh6YmHrM3etQ8HbdAcVF+6G4y7wFTZvbJlE/CYJ8q5aR5sM3SEK3AOZIB0bIIM7fcfpc/AvhKEjUlIW2laKVQGiPq4vgkC1LV/c2VQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DMQGYHFko3DihTLIuRyUcQvCY4XK3a0as9L8XrVlgmY=;
 b=Ccn3IGVSJB3j267sbL4jXkvuQL47e/Y1KS3o+fFbhI1h/6XL93+kYNb0DNn0tDqCwwSx1OveB468ElulDVk6quH6aBIdlopL+cmGYe4ctfwPbtFnSQhUTRNpiju2UXmNcxwFq7ZkZ4tbXyRcYVlS1RlOAxGHYl/YuBEvS2CK8IHxToqpw5acsJhokYtgcN2prZTEpTRRLVGcwN8l1NbpD1cwGg9cFPl6N7qakHzu5MqtCONBSCzZuiPIeTHrCeN0n3vrcYT+Y8eBejdACm53jDXIHS9rjuEclysML/Kh10gpm9ORCMjW8rPTPTobN80zyLVQipkaLHwSyFxQpC9DbA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DMQGYHFko3DihTLIuRyUcQvCY4XK3a0as9L8XrVlgmY=;
 b=iLPjng85ULN7JhxGlp8MweJsq082CwSviaGBEY4oXV+qVu8EfDr82e1CMNnjF6WY4lODml57XG9sGJnWTeJg0F1gloUkkT8YQhEypMCbLhSHtWqjdBRoaOzxxWe5w5CRWzJVMh+aRYTo2lqZqD3UUEBw52CSPoUXleWYXL/d0Qg=
From: Bertrand Marquis <Bertrand.Marquis@arm.com>
To: Mykola Kvach <mykola_kvach@epam.com>
CC: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, Rahul
 Singh <Rahul.Singh@arm.com>, Stefano Stabellini <sstabellini@kernel.org>,
	Julien Grall <julien@xen.org>, Michal Orzel <michal.orzel@amd.com>, Volodymyr
 Babchuk <Volodymyr_Babchuk@epam.com>
Subject: Re: [PATCH] arm/smmuv3: invalidate L1 descriptors after publishing L2
 tables
Thread-Topic: [PATCH] arm/smmuv3: invalidate L1 descriptors after publishing
 L2 tables
Thread-Index: AQHdgzsLrmUHjv/WnkGkRgYrvDS6S7dLiAyA
Date: Thu, 3 Dec 2026 16:56:45 +0000
Message-ID: <164026EB-9167-4B12-9A96-89DF8C4190D1@arm.com>
References: <20261203152857.56202-1-mykola_kvach@epam.com>
In-Reply-To: <20261203152857.56202-1-mykola_kvach@epam.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-mailer: Apple Mail (2.3864.700.51.1.3)
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
x-ms-traffictypediagnostic:
	PAWPR08MB9518:EE_|GVXPR08MB10763:EE_|AMS1EPF00000091:EE_|AS4PR08MB7506:EE_
client-request-id: 6b610728-0f34-4f7b-93e6-d4bf3ab20575
request-id: 4777d48e-e1f2-4b63-db81-08df515e6a09
X-MS-Office365-Filtering-Correlation-Id: ac1f047e-5990-4db0-a7db-08df515e7f3a
x-checkrecipientrouted: true
nodisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|23010399003|1800799024|376014|366016|22082099003|18002099003|8096899003|56012099006|10067099003|11063799006|261026121527099003|261026140227099003|261028144727099003|261021121427099003|261009223027099003|261102123227099003|261022105027099003|38070700021|261021123027099003;
X-Microsoft-Antispam-Message-Info-Original:
 DF6NaAsuGKui+ZuVfBX0b6/vXVUPixLr1tqE62O/tEe3Z+FsfLuqb6cPb/VkU07jxx5lRLW/Hqag8ubc6jYcXg/Rnn0kLuGsgUBzTG9YYDrpWN8hbhbeLnSpyYSDFlGwTQ//+gbsSkPLFo8x5rr07NtskADIDLDwpmKJ5Aa2BBf+tZOG8hecP7cmbjYbI4AhXO7Gv3584xHffFkoaxQ63ar9H6YuwZN/GWA0PFndEXAaOvzW/erA6TC2gDmhLIkWx64TxeW8trQHeJE8+awCENIOiB7I7s2vMhsTQEmkkofnY76YHErF+gLzh/+D2E42GzjldMY2LlvP18C4u7nvX733okGZbP3Ph0/3uZ8EHyu9e52dqrNAZfrHLbNiVf1EcBgemEqM1amKS4o5pU0MN+9HWzdAylZIhzXt+/H4M18znFe+uliApbQonGB2Q9isNt7a+M02P9eDdZLEW/SLaE8QuY3GH31byiraz6O+l5wM9xnfo+ylhVl3BZua75iguM8bLzGinnLRFBZf6iUHxIFpsNE25uJ1Ps315ljawzJQxR5VTaCjQ6QpQSAayLDhcx2eqoe/Nb9JQwV5q3EiVVQ/HP/YdITZaInV/FXyzIeNOmQIebaj0NzzwnafweBIaDu1OapX2J0Pf6jshA8VH8dkyz7LSqgmX9g/42MHQQ13klqBOlT9nJIM2qjY6JjupkGMumU3QfajBIh283wloQ2+93zJyeRx3W62e8X4QoQ=
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(376014)(366016)(22082099003)(18002099003)(8096899003)(56012099006)(10067099003)(11063799006)(261026121527099003)(261026140227099003)(261028144727099003)(261021121427099003)(261009223027099003)(261102123227099003)(261022105027099003)(38070700021)(261021123027099003);DIR:OUT;SFP:1101;
Content-Type: multipart/alternative;
	boundary="_000_164026EB91674B129A9689DF8C4190D1armcom_"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked:
 pEv3Hcnw8wIgsnXqcV9KVAWnbh0eVhPhy1uP+oFZg+5ymKrGPTpdiLmDwxoBSKsKLOJAf6OerM23fMV7xGg+Kt8hodXiNVgZO2QZDX6mrV4NMeEvKHbzUIsva0qy+h9nIEZ6jgnaX6lZ//Kj6PxYKNqNdl/60fFfUxuXfMxSKeOO6hX3d2prsqUyXWOoKKBRipCZab0W5h9ovHh6IMnIYwlAxHYn15yXjj3Qx7cG1kh4TjDqzxQU9avlKoSq5yYXc64BEuzF4t1RLp4XAmH9pL25wqBqRTZtqxt6ottnhOzSdxlPu+qvfzgp82JhVuRbD0TjOFxapbY1qyU/9SCzpA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR08MB10763
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 AMS1EPF00000091.eurprd05.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	4777d48e-e1f2-4b63-db81-08df515e6a09
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|14060799003|36860700016|23010399003|35042699022|1800799024|82310400026|261021123027099003|261022105027099003|10067099003|56012099006|11063799006|261009223027099003|261021121427099003|261026121527099003|261026140227099003|261028144727099003|261102123227099003|18002099003|22082099003|8096899003;
X-Microsoft-Antispam-Message-Info:
	JLB6yblilIf/KSnvm1MXNnEPjq71zuBXryVc2MkHj3nvogBYDJdE38xK465nRMw4XX3YXzrIUjPQbm8gJr45rMS4xcFEk9zVj6dCZjhXl7LZx95zPbHwLH/bCpAFaVNQc6kI8Mfh2sZ1Rl4HP97SSzvY8mTZ6jkcin8lfTGYqXL0czw4hG9HWfLQu++S1lL24c+TYDSEI7TSc/ECGII3AaM09Q7hyyd6FN5f69KQjzi7ckpeokKB4I9N7QfwTDlU6w/8/88827lnQx7hZoPMnzmSywefhIatJ5pBQm4OK/7EwX7fPfm73r1jlC5onFM7Bs+NUTrF6cpZ2Mbi1s1bMtHt2R+q2Y/Lsxu7/OY67O7C2gwqp8rYfrDJP978M8cnhuVLqW2dP4BJ4m4F9B7/ApHza3gBrvsV1iwpXew+oKIgrWwxWVpozHX0OsYsmeiG1IlMZ96YgbiFDDCu8tVhy6BKp8nuGYHNWvTPpXkUkmiV4365BhKU/TGA3qd/A0YeA33NpVltsMdi8Zh6dGjSgBI1Q4iqug3wW0bQR7ZSdye1q0llTmAR7t2MHg/yvxM8b14M1R4c34wfU42SgFLItikSz3e9faoEgjiuO71yxepuNaj+a5oOK47eP6wTpO2hPGYsVP4eVvJ7Rn2Osh1mMmNvB05BLFQbaO0ndMaMRWO398JASkQa7GWXyDRhBm+NRa6dxSrHQTEsLL4lqzKrcA==
X-Forefront-Antispam-Report:
	CIP:4.158.2.129;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:outbound-uk1.az.dlp.m.darktrace.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(14060799003)(36860700016)(23010399003)(35042699022)(1800799024)(82310400026)(261021123027099003)(261022105027099003)(10067099003)(56012099006)(11063799006)(261009223027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261028144727099003)(261102123227099003)(18002099003)(22082099003)(8096899003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	/roacqcRVG10vuxCuoEScAXL2M4vD1ta1KdNOd3StTimA06HsirDx8pSa0p5B5V87RxD8yBJ0im0nascvACjFegyZVoHwM4Z6qJSU95MDQfeedxuo4RNUkae4H2cEjHgb5acVYMf9rTTvPzfDrf42o2fF2JfQQ0VzH7rGU0kNLuj0UXYVoqXzOIset6roTOnJsM5SAkBp1pkESlFQpQNNmy+BOAUcuQ64zIsLFJoyqHYEbTxDyw0ygd9TvuroKvDVue1v0eFEosdOQeIuxaYyuZSx2+UfHTIFIaiO2qgZiI+lTrWeYTc6DjQNT+y2WYKg0Ovei80T7ggKeWjDxvswgLFzuukcnicOduzVMI79pTup6rNFPYX8vdKDjH4jAZachSHXk0nrB4ECEHT8g2y3DE68XF6GjFSDi4sPuMh+OOxsabQr5rkUPYpTtMhKvj3
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 16:57:21.2016
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ac1f047e-5990-4db0-a7db-08df515e7f3a
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d;Ip=[4.158.2.129];Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource:
	AMS1EPF00000091.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS4PR08MB7506
X-purgate-ID: tlsNG-ef75cf/1796317045-A6CDFAE4-ED393424/0/0
X-purgate-type: clean
X-purgate-size: 11410
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--_000_164026EB91674B129A9689DF8C4190D1armcom_
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

Hi Mykola,

On 3 Dec 2026, at 16:29, Mykola Kvach <mykola_kvach@epam.com> wrote:

The SMMU may cache an invalid L1 stream-table descriptor before its L2
table is allocated. Updating the descriptor in memory does not remove
that cached entry. Existing leaf-only STE invalidations need not remove
it either.

Issue CMD_CFGI_STE with Leaf=3D0 after publishing a new L2 table, then wait
for CMD_SYNC. Keep Leaf=3D1 for ordinary STE updates. This is needed for
both coherent and non-coherent SMMUs; CPU cache maintenance is separate.

Arm IHI 0070 D.a, sections 4.3.1 and 5.1, specify the non-leaf
invalidation and require it when an L1 descriptor becomes active.

Fixes: 452ddbe3592b ("xen/arm: smmuv3: Add support for SMMUv3 driver")
Assisted-by: Codex:GPT-6.1
Signed-off-by: Mykola Kvach <mykola_kvach@epam.com>

Thanks for this.

Reviewed-by: Bertrand Marquis <bertrand.marquis@arm.com<mailto:bertrand.mar=
quis@arm.com>>

Cheers
Bertrand

---
xen/drivers/passthrough/arm/smmu-v3.c | 13 ++++++++-----
1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/xen/drivers/passthrough/arm/smmu-v3.c b/xen/drivers/passthroug=
h/arm/smmu-v3.c
index 232df2421c..996f78f83e 100644
--- a/xen/drivers/passthrough/arm/smmu-v3.c
+++ b/xen/drivers/passthrough/arm/smmu-v3.c
@@ -649,13 +649,14 @@ arm_smmu_write_strtab_l1_desc(__le64 *dst, struct arm=
_smmu_strtab_l1_desc *desc)
write_atomic(dst, cpu_to_le64(val));
}

-static void arm_smmu_sync_ste_for_sid(struct arm_smmu_device *smmu, u32 si=
d)
+static void arm_smmu_sync_ste_for_sid(struct arm_smmu_device *smmu, u32 si=
d,
+      bool leaf)
{
struct arm_smmu_cmdq_ent cmd =3D {
.opcode =3D CMDQ_OP_CFGI_STE,
.cfgi =3D {
.sid =3D sid,
- .leaf =3D true,
+ .leaf =3D leaf,
},
};

@@ -736,7 +737,7 @@ static void arm_smmu_write_strtab_ent(struct arm_smmu_m=
aster *master, u32 sid,
* the STE regardless of whether the old value was live.
*/
if (smmu)
- arm_smmu_sync_ste_for_sid(smmu, sid);
+ arm_smmu_sync_ste_for_sid(smmu, sid, true);
return;
}

@@ -762,9 +763,9 @@ static void arm_smmu_write_strtab_ent(struct arm_smmu_m=
aster *master, u32 sid,
dst[1] |=3D cpu_to_le64(FIELD_PREP(STRTAB_STE_1_EATS,
STRTAB_STE_1_EATS_TRANS));

- arm_smmu_sync_ste_for_sid(smmu, sid);
+ arm_smmu_sync_ste_for_sid(smmu, sid, true);
write_atomic(&dst[0], cpu_to_le64(val));
- arm_smmu_sync_ste_for_sid(smmu, sid);
+ arm_smmu_sync_ste_for_sid(smmu, sid, true);

/* It's likely that we'll want to use the new STE soon */
if (!(smmu->options & ARM_SMMU_OPT_SKIP_PREFETCH))
@@ -806,6 +807,8 @@ static int arm_smmu_init_l2_strtab(struct arm_smmu_devi=
ce *smmu, u32 sid)

arm_smmu_init_bypass_stes(desc->l2ptr, 1 << STRTAB_SPLIT);
arm_smmu_write_strtab_l1_desc(strtab, desc);
+ /* IHI 0070 D.a, section 5.1: L1STD changes need non-leaf CFGI_STE. */
+ arm_smmu_sync_ste_for_sid(smmu, sid, false);
return 0;
}

--
2.53.0


--_000_164026EB91674B129A9689DF8C4190D1armcom_
Content-Type: text/html; charset="us-ascii"
Content-ID: <EF3B86AEC7A97C45AE0F58F3D1A674A8@eurprd08.prod.outlook.com>
Content-Transfer-Encoding: quoted-printable

<html aria-label=3D"message body">
<head>
<meta http-equiv=3D"Content-Type" content=3D"text/html; charset=3Dus-ascii"=
>
</head>
<body style=3D"overflow-wrap: break-word; -webkit-nbsp-mode: space; line-br=
eak: after-white-space;">
Hi Mykola,<br id=3D"lineBreakAtBeginningOfMessage">
<div><br>
<blockquote type=3D"cite">
<div>On 3 Dec 2026, at 16:29, Mykola Kvach &lt;mykola_kvach@epam.com&gt; wr=
ote:</div>
<br class=3D"Apple-interchange-newline">
<div>
<div>The SMMU may cache an invalid L1 stream-table descriptor before its L2=
<br>
table is allocated. Updating the descriptor in memory does not remove<br>
that cached entry. Existing leaf-only STE invalidations need not remove<br>
it either.<br>
<br>
Issue CMD_CFGI_STE with Leaf=3D0 after publishing a new L2 table, then wait=
<br>
for CMD_SYNC. Keep Leaf=3D1 for ordinary STE updates. This is needed for<br=
>
both coherent and non-coherent SMMUs; CPU cache maintenance is separate.<br=
>
<br>
Arm IHI 0070 D.a, sections 4.3.1 and 5.1, specify the non-leaf<br>
invalidation and require it when an L1 descriptor becomes active.<br>
<br>
Fixes: 452ddbe3592b (&quot;xen/arm: smmuv3: Add support for SMMUv3 driver&q=
uot;)<br>
Assisted-by: Codex:GPT-6.1<br>
Signed-off-by: Mykola Kvach &lt;mykola_kvach@epam.com&gt;<br>
</div>
</div>
</blockquote>
<div><br>
</div>
<div>Thanks for this.</div>
<div><br>
</div>
<div>Reviewed-by: Bertrand Marquis &lt;<a href=3D"mailto:bertrand.marquis@a=
rm.com">bertrand.marquis@arm.com</a>&gt;</div>
<div><br>
</div>
<div>Cheers</div>
<div>Bertrand</div>
<br>
<blockquote type=3D"cite">
<div>
<div>---<br>
xen/drivers/passthrough/arm/smmu-v3.c | 13 ++++++++-----<br>
1 file changed, 8 insertions(+), 5 deletions(-)<br>
<br>
diff --git a/xen/drivers/passthrough/arm/smmu-v3.c b/xen/drivers/passthroug=
h/arm/smmu-v3.c<br>
index 232df2421c..996f78f83e 100644<br>
--- a/xen/drivers/passthrough/arm/smmu-v3.c<br>
+++ b/xen/drivers/passthrough/arm/smmu-v3.c<br>
@@ -649,13 +649,14 @@ arm_smmu_write_strtab_l1_desc(__le64 *dst, struct arm=
_smmu_strtab_l1_desc *desc)<br>
<span class=3D"Apple-tab-span" style=3D"white-space:pre"></span>write_atomi=
c(dst, cpu_to_le64(val));<br>
}<br>
<br>
-static void arm_smmu_sync_ste_for_sid(struct arm_smmu_device *smmu, u32 si=
d)<br>
+static void arm_smmu_sync_ste_for_sid(struct arm_smmu_device *smmu, u32 si=
d,<br>
+<span class=3D"Apple-tab-span" style=3D"white-space:pre"> </span><span cla=
ss=3D"Apple-tab-span" style=3D"white-space:pre"></span><span class=3D"Apple=
-tab-span" style=3D"white-space:pre"></span><span class=3D"Apple-tab-span" =
style=3D"white-space:pre"></span>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;bool leaf)<b=
r>
{<br>
<span class=3D"Apple-tab-span" style=3D"white-space:pre"></span>struct arm_=
smmu_cmdq_ent cmd =3D {<br>
<span class=3D"Apple-tab-span" style=3D"white-space:pre"></span><span class=
=3D"Apple-tab-span" style=3D"white-space:pre"></span>.opcode<span class=3D"=
Apple-tab-span" style=3D"white-space:pre">
</span>=3D CMDQ_OP_CFGI_STE,<br>
<span class=3D"Apple-tab-span" style=3D"white-space:pre"></span><span class=
=3D"Apple-tab-span" style=3D"white-space:pre"></span>.cfgi<span class=3D"Ap=
ple-tab-span" style=3D"white-space:pre">
</span>=3D {<br>
<span class=3D"Apple-tab-span" style=3D"white-space:pre"></span><span class=
=3D"Apple-tab-span" style=3D"white-space:pre"></span><span class=3D"Apple-t=
ab-span" style=3D"white-space:pre"></span>.sid<span class=3D"Apple-tab-span=
" style=3D"white-space:pre">
</span>=3D sid,<br>
-<span class=3D"Apple-tab-span" style=3D"white-space:pre"> </span><span cla=
ss=3D"Apple-tab-span" style=3D"white-space:pre"></span><span class=3D"Apple=
-tab-span" style=3D"white-space:pre"></span>.leaf<span class=3D"Apple-tab-s=
pan" style=3D"white-space:pre">
</span>=3D true,<br>
+<span class=3D"Apple-tab-span" style=3D"white-space:pre"> </span><span cla=
ss=3D"Apple-tab-span" style=3D"white-space:pre"></span><span class=3D"Apple=
-tab-span" style=3D"white-space:pre"></span>.leaf<span class=3D"Apple-tab-s=
pan" style=3D"white-space:pre">
</span>=3D leaf,<br>
<span class=3D"Apple-tab-span" style=3D"white-space:pre"></span><span class=
=3D"Apple-tab-span" style=3D"white-space:pre"></span>},<br>
<span class=3D"Apple-tab-span" style=3D"white-space:pre"></span>};<br>
<br>
@@ -736,7 +737,7 @@ static void arm_smmu_write_strtab_ent(struct arm_smmu_m=
aster *master, u32 sid,<br>
<span class=3D"Apple-tab-span" style=3D"white-space:pre"></span><span class=
=3D"Apple-tab-span" style=3D"white-space:pre"></span>* the STE regardless o=
f whether the old value was live.<br>
<span class=3D"Apple-tab-span" style=3D"white-space:pre"></span><span class=
=3D"Apple-tab-span" style=3D"white-space:pre"></span>*/<br>
<span class=3D"Apple-tab-span" style=3D"white-space:pre"></span><span class=
=3D"Apple-tab-span" style=3D"white-space:pre"></span>if (smmu)<br>
-<span class=3D"Apple-tab-span" style=3D"white-space:pre"> </span><span cla=
ss=3D"Apple-tab-span" style=3D"white-space:pre"></span><span class=3D"Apple=
-tab-span" style=3D"white-space:pre"></span>arm_smmu_sync_ste_for_sid(smmu,=
 sid);<br>
+<span class=3D"Apple-tab-span" style=3D"white-space:pre"> </span><span cla=
ss=3D"Apple-tab-span" style=3D"white-space:pre"></span><span class=3D"Apple=
-tab-span" style=3D"white-space:pre"></span>arm_smmu_sync_ste_for_sid(smmu,=
 sid, true);<br>
<span class=3D"Apple-tab-span" style=3D"white-space:pre"></span><span class=
=3D"Apple-tab-span" style=3D"white-space:pre"></span>return;<br>
<span class=3D"Apple-tab-span" style=3D"white-space:pre"></span>}<br>
<br>
@@ -762,9 +763,9 @@ static void arm_smmu_write_strtab_ent(struct arm_smmu_m=
aster *master, u32 sid,<br>
<span class=3D"Apple-tab-span" style=3D"white-space:pre"></span><span class=
=3D"Apple-tab-span" style=3D"white-space:pre"></span>dst[1] |=3D cpu_to_le6=
4(FIELD_PREP(STRTAB_STE_1_EATS,<br>
<span class=3D"Apple-tab-span" style=3D"white-space:pre"></span><span class=
=3D"Apple-tab-span" style=3D"white-space:pre"></span><span class=3D"Apple-t=
ab-span" style=3D"white-space:pre"></span><span class=3D"Apple-tab-span" st=
yle=3D"white-space:pre"></span><span class=3D"Apple-tab-span" style=3D"whit=
e-space:pre"></span><span class=3D"Apple-tab-span" style=3D"white-space:pre=
"></span>STRTAB_STE_1_EATS_TRANS));<br>
<br>
-<span class=3D"Apple-tab-span" style=3D"white-space:pre"> </span>arm_smmu_=
sync_ste_for_sid(smmu, sid);<br>
+<span class=3D"Apple-tab-span" style=3D"white-space:pre"> </span>arm_smmu_=
sync_ste_for_sid(smmu, sid, true);<br>
<span class=3D"Apple-tab-span" style=3D"white-space:pre"></span>write_atomi=
c(&amp;dst[0], cpu_to_le64(val));<br>
-<span class=3D"Apple-tab-span" style=3D"white-space:pre"> </span>arm_smmu_=
sync_ste_for_sid(smmu, sid);<br>
+<span class=3D"Apple-tab-span" style=3D"white-space:pre"> </span>arm_smmu_=
sync_ste_for_sid(smmu, sid, true);<br>
<br>
<span class=3D"Apple-tab-span" style=3D"white-space:pre"></span>/* It's lik=
ely that we'll want to use the new STE soon */<br>
<span class=3D"Apple-tab-span" style=3D"white-space:pre"></span>if (!(smmu-=
&gt;options &amp; ARM_SMMU_OPT_SKIP_PREFETCH))<br>
@@ -806,6 +807,8 @@ static int arm_smmu_init_l2_strtab(struct arm_smmu_devi=
ce *smmu, u32 sid)<br>
<br>
<span class=3D"Apple-tab-span" style=3D"white-space:pre"></span>arm_smmu_in=
it_bypass_stes(desc-&gt;l2ptr, 1 &lt;&lt; STRTAB_SPLIT);<br>
<span class=3D"Apple-tab-span" style=3D"white-space:pre"></span>arm_smmu_wr=
ite_strtab_l1_desc(strtab, desc);<br>
+<span class=3D"Apple-tab-span" style=3D"white-space:pre"> </span>/* IHI 00=
70 D.a, section 5.1: L1STD changes need non-leaf CFGI_STE. */<br>
+<span class=3D"Apple-tab-span" style=3D"white-space:pre"> </span>arm_smmu_=
sync_ste_for_sid(smmu, sid, false);<br>
<span class=3D"Apple-tab-span" style=3D"white-space:pre"></span>return 0;<b=
r>
}<br>
<br>
-- <br>
2.53.0<br>
</div>
</div>
</blockquote>
</div>
<br>
</body>
</html>

--_000_164026EB91674B129A9689DF8C4190D1armcom_--

