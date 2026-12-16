Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B693D606A31F
	for <xen-devel@archiver.kernel.org>; Wed, 16 Dec 2026 08:04:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=MXH+ijOS;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=MXH+ijOS
Received: from list by lists.xenproject.org with outflank-mailman.1533916.1715526 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdk02-0004Iy-1n; Wed, 16 Dec 2026 08:04:34 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1533916.1715526; Wed, 16 Dec 2026 08:04:34 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdk01-0004Ir-VO; Wed, 16 Dec 2026 08:04:33 +0000
Received: by outflank-mailman (input) for mailman id 1533916;
 Wed, 16 Dec 2026 08:04:33 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Bertrand.Marquis@arm.com>) id 1xdk01-0004Ij-2b
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 08:04:33 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdk00-0091nK-FS
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 09:04:32 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Bertrand.Marquis@arm.com>)
 id 6b224606-e002-0a2a0a5209dd-0a2a450cacbe-36
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 09:04:32 +0100
Received: from [52.101.66.13]
 (helo=DUZPR83CU001.outbound.protection.outlook.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Bertrand.Marquis@arm.com>)
 id 6b22460f-f479-0a2a450c0019-3465420dc04e-3
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 09:04:31 +0100
Received: from AS9PR06CA0160.eurprd06.prod.outlook.com (2603:10a6:20b:45c::23)
 by GV1PR08MB8332.eurprd08.prod.outlook.com (2603:10a6:150:87::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Wed, 16 Dec
 2026 08:04:26 +0000
Received: from AM2PEPF00070CF4.eurprd02.prod.outlook.com
 (2603:10a6:20b:45c:cafe::71) by AS9PR06CA0160.outlook.office365.com
 (2603:10a6:20b:45c::23) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 08:04:26 +0000
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 AM2PEPF00070CF4.mail.protection.outlook.com (10.167.242.6) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Wed, 16 Dec 2026 08:04:26 +0000
Received: from PAWPR08MB9518.eurprd08.prod.outlook.com (2603:10a6:102:2ed::19)
 by AM6PPF0931E3483.eurprd08.prod.outlook.com with HTTP via P2P;
 Wed, 16 Dec 2026 08:03:55 +0000
Received: from PAWPR08MB9518.eurprd08.prod.outlook.com
 ([fe80::9494:f5fe:7804:ebe0]) by PAWPR08MB9518.eurprd08.prod.outlook.com
 ([fe80::9494:f5fe:7804:ebe0%3]) with mapi id 15.21.0688.013; Wed, 16 Dec 2026
 08:03:55 +0000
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
 b=EiQOa+jh26PJPWLkCYF9xc5luqXP3FBplFbUscdLgZxmwErKVZzvKYSb46hrXs1LR5e2nqzvUosoYxnFW3vb+WFkTCGt+Mg7uxhd86slZ8MMA0jrUbVXT/rzRTnmk9Kvud0l1ehvppRVKrNSii5u1fVmRyK2t2YtKeeRtvLfzMMStgqdjLImDiizv6nmaoUghfCAAEHS34AIZ6OjasFUN5fQfxTHSQRlSQfqkJ2PgpAhWmv9Urnj8qrfOhHc6Oq1YUzqbgVkrRgADFHzTXk2rsJur1maMVgJx7vQKH6dBJtsyPbUvif8u3dIKZmwlyDe+QhaBDnJex97nDTlgJwe0w==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JUT7Z7QamYxpdDP1ixgJLKEsIPfmtcvArQoI4PLhJYg=;
 b=vK/3VAM0Rkm8grNxIACzIU5LTCO6gudnMbER0qwPD2M59yojsk91gF4RDnEWGAw4jS4HHLYOWzRrMHKAghd7BtxRzGWoKT63oCSwAdDzcAjZLA+pykik3ltEzZDbJ1WIAQImuAWXx8blgM9PJoNFmeUVVesQhC6vzKRIbSjcuJicTmKXDzw8Mn/pEjFv5WimbQaM1oX+TftwhQNKNCC9XH/vfRSx9Mm1TUu4B00HV9YzjU1wpvi/E7wWs5AqnvxzR5JK/fv/RJOBC5L1T1LISmdCosOj+9y++FqxGZcTzPQkcNtVXdcQjYv7Gig/41stNpJzeFQbGMvsoajYTxHclQ==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=epam.com smtp.mailfrom=arm.com; dmarc=pass
 (p=none sp=none pct=100) action=none header.from=arm.com; dkim=pass
 (signature was verified) header.d=arm.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=arm.com] dkim=[1,1,header.d=arm.com]
 dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JUT7Z7QamYxpdDP1ixgJLKEsIPfmtcvArQoI4PLhJYg=;
 b=MXH+ijOSDu10IKbklHXKfW1tPg+8Ay5IutZgup0aFOAQ2UslOCuD1WsZkg0GoOmkSNOlxG7b1tmxcfexOrAEpockclxRCkI5kot7dnmpFqfZuKeDju/Z+LgSpRdLcBKXx+hHpd7PSvNU/SEVsjvIF9KWkp+XZOySyv23aa1rbXw=
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com; dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UtF93nqqMtkQv6xSbls3u8HEn3avXwC2Ipu9JaoLSdrBRyaSrrFwrYIr+0VCriZUhO41KSqKCx5kbUaVEXYwPxRdzn0/cWxeyuYYMtpXNP/EeoRYM3xZ0e6RRIjI8XVpxz+M7sxQM5y3Aukh6LnnWQ79bhGb2Oiaq4N8FH4Kz2W+zoZSDvtKEHtBEjOX9cjKTs/byY5iSj5VSkiUzwxKhaAi29t8xPrajpQvu6p4BgMA6kwFZ8rlmNqJgDUAyPxO+duCbM3B/kNJwUTKVAToT1luFw/+HzS+ucywdSJEyoEwpmQ7z+O9LWAIjSGQvRRSDQOESZMWOo6zP5A8cqqMcQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JUT7Z7QamYxpdDP1ixgJLKEsIPfmtcvArQoI4PLhJYg=;
 b=wBICjAAUrtPKXxCFzpNAdct1hWqWScump6jhu6anXIzzf0Dw+vAA2RDkZ7o7Fp5ImlLkI9rT142wsVD/tJWMD4J7+lHAPeuskx3AyMcBciBRFrm85jz41onUcQ+gsdJ5ITYPjhvQ9FYF49BG1x3sXPI5aDW+mCIC71tiXM6p8OmXLc0S3LecftpZU1xTY83lZjo+8fgB+SpQsahNp4B3IJGt2e4FFx163gjJLtlTXdagdBsmDp9EQ30xp0jZg6Tttt+uAbZt+r2Hcxj1/PMSAknLF1s1Z3dQse1lciU7yXU/h+yZX+wgq3BSR5G5XXaP1yDkM99vrUrvKtHPZnAePw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JUT7Z7QamYxpdDP1ixgJLKEsIPfmtcvArQoI4PLhJYg=;
 b=MXH+ijOSDu10IKbklHXKfW1tPg+8Ay5IutZgup0aFOAQ2UslOCuD1WsZkg0GoOmkSNOlxG7b1tmxcfexOrAEpockclxRCkI5kot7dnmpFqfZuKeDju/Z+LgSpRdLcBKXx+hHpd7PSvNU/SEVsjvIF9KWkp+XZOySyv23aa1rbXw=
From: Bertrand Marquis <Bertrand.Marquis@arm.com>
To: Mykola Kvach <mykola_kvach@epam.com>
CC: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, Rahul
 Singh <Rahul.Singh@arm.com>, Stefano Stabellini <sstabellini@kernel.org>,
	Julien Grall <julien@xen.org>, "michal.orzel | Guest" <michal.orzel@amd.com>,
	Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>, Oleksandr Tyshchenko
	<Oleksandr_Tyshchenko@epam.com>
Subject: Re: [PATCH v4] arm/smmuv3: clean stream tables for non-coherent
 hardware
Thread-Topic: [PATCH v4] arm/smmuv3: clean stream tables for non-coherent
 hardware
Thread-Index: AQHdhjgnlPZLv8Z73kKqpl/ir8bCebdfW3+A
Date: Wed, 16 Dec 2026 08:03:54 +0000
Message-ID: <B5B2A618-0F5F-4E7D-9748-228D2E9513B1@arm.com>
References: <20261207104523.100753-1-mykola_kvach@epam.com>
In-Reply-To: <20261207104523.100753-1-mykola_kvach@epam.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-mailer: Apple Mail (2.3864.700.51.1.4)
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
x-ms-traffictypediagnostic:
	PAWPR08MB9518:EE_|AM6PPF0931E3483:EE_|AM2PEPF00070CF4:EE_|GV1PR08MB8332:EE_
client-request-id: 6e42903d-7cfb-4c28-96c2-43868a6a2f31
request-id: 046e7402-a9c8-4101-7695-08df5b4b20d5
X-MS-Office365-Filtering-Correlation-Id: c9239197-6325-4d61-517a-08df5b4b343f
x-checkrecipientrouted: true
nodisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|376014|10070799003|23010399003|366016|1800799024|11063799006|261022105027099003|6133799003|261009223027099003|261021123027099003|261022075727099003|261021121427099003|8096899003|18002099003|22082099003|56012099006|261028144727099003|261026140227099003|261102123227099003|261102124527099003|10067099003|38070700021;
X-Microsoft-Antispam-Message-Info-Original:
 6bUAzctYSZ4jad58Vw7ZI9kX3dU0mu5hAVjSWotMjsUuX2b16VRLo7Ox7rgqX7tVUTCmx/+ridKkyTWKQj8SX+mrGXNv9595JtoG8qHgeIRggJeUadbvt+d6Y+qFl4reGYWb5rGEAeKDOOyMtKDIOjCk4jCtlUZJk8/RmMmSKCIW0RkwDKr+633tha9b+3v3A/fpkdZR1u24AnPAfBVqkowK2zGuYyNWmRX9UVS7WidfrLAbV7uMQEcMbzHRYkG5sA+r58n8VaNrLI6X3RIclhy8p32BKngl1w45W1sPwbVEFas6QSM7rQpvZsIMGfGdmA6MdcrcY05YbpjpwVa91vuz7vETo2cjpjs3XydJm8j60mFfoeyJEEdWDmMwYFmb8EXZCM9rxqZRdXZ5ILXlVqTNCBuxCE6K3FNkNaqcJuIFhab1mzbiU4UaevwznJDJWQsrOJsDEexracmB5bR8eFv+tz8hh9PKA/kjUS91tfjcHg59FOTTFe3ET4Jix0swFYSEEyZosjWAU1vs7drHZGlngDL3aL5fkWAkSsBRJESKAua07Seb4Wbt3ZWHJ0VQ2RFJCtytx4W0I4fn1it7l9/WrtA6lyYSbAyywE6oF0fa7EclwBPdyA/3NR2DiJ5v5gJJS4Ym4DCbsuKHrze+/w99TyvZsVnKZPmgvSx2wllOp5lC6br2n+VBc0i+VUOsFqkZ6/+KvUZCNA0n5C24kC2i0WwdGxd/zz0i2bwl1iQ=
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(10070799003)(23010399003)(366016)(1800799024)(11063799006)(261022105027099003)(6133799003)(261009223027099003)(261021123027099003)(261022075727099003)(261021121427099003)(8096899003)(18002099003)(22082099003)(56012099006)(261028144727099003)(261026140227099003)(261102123227099003)(261102124527099003)(10067099003)(38070700021);DIR:OUT;SFP:1101;
Content-Type: multipart/alternative;
	boundary="_000_B5B2A6180F5F4E7D9748228D2E9513B1armcom_"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked:
 KLxoS05XWQKG2MMU1j4HnrkBotHGc2HkaYHBKmYlEu5AsN+t0Hra05uQ0fTyQBQJskGvkl66NEfrFzSRu8V14b4L77bZ0FQQFjfuKwOhGWP2SbMM3vRdJCo9DX04gIhvjVqQMuAAKZ/h7cgUPAzZ7W2G9eIh35h9vTK+kXVXtAIz+e8sjOc9OGrN8KgzVV2D+aZEDQn+rIWSXB/11zmHzzTG/6qx9XBpAsijlS+OhBV1e49GznWn5ZNJuR7in7Vb62jkTXSCDdpQaY+ldgHheSyl55Dj0tBmCjJXGh3UJZAlfFnIz7Al2jSLwOIP/wvgOFc6kORCPR21GJhP3++2NA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM6PPF0931E3483
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 AM2PEPF00070CF4.eurprd02.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	046e7402-a9c8-4101-7695-08df5b4b20d5
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|23010399003|36860700016|376014|1800799024|35042699022|14060799003|11063799006|56012099006|6133799003|8096899003|18002099003|22082099003|261021123027099003|261021121427099003|261102123227099003|261028144727099003|261102124527099003|261026140227099003|261022105027099003|261009223027099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	UgPj86BugUnNqmlaHLiqIC7p9ZRcO0CjRJINL2u5yR7f61evFhc/hswQzmElWpqgsDL/gisVRyaNYtqAhroeO3v0jgXqZoFvq+Ll2hDIlpzJqYTSoeV1BsR5a2UYCXRkJJTWoLcYLhFjTSszVt4VXmySOOkgDg8VBxUNboBrV0fcrpbmnoe2f1TDwGUDqe4YQjuslqt5tKA6MXcEK+9Dtt6F5uvtDUD/IYcRclniODceFJcDZE5KGEg9iUOgSMOLXUaOKfJ0LNFUTlX/3ayhDN+8blbbSEKJ4frDZRBEqdr6+PuZN7rsQ3WCeZSXhDJwGSHmRriVpC6fkQruobSXaG97IxRnySkKD0pYgLxkKNfxn3xDVWjPeSvnHezRNCiGSw1IwnLPF4BhxGIGEANVn23K+XODJnjZ03pog9DclZb+rpXzqKYklaFLGd2DEvvO0JGIUkZ45FstcsNH5mWOEUT0wjVm2QOCtioXq2AMkBSP8aDmmAQ7mt2rRnQ/cHZms3GPIgcbZ3CxJBkRHr9XH8fuSS2BDHcyts0Osp3b8pT2MyrmjsMpZ8+2dploJX4G0QB1NPBbqEQKWSYP6qEWlo4l7qbYYZwaFFJJ5d2cxn0v579x4pQBHWvUL+Hmop41Y8aFhQvfJP4wan2eHpMity0UJGeY9kV/cJa3PuRaENzNvt8acyWaKVdrTGlTtzFcfCkgCOGJubZjPEvirpWNLA==
X-Forefront-Antispam-Report:
	CIP:4.158.2.129;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:outbound-uk1.az.dlp.m.darktrace.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(36860700016)(376014)(1800799024)(35042699022)(14060799003)(11063799006)(56012099006)(6133799003)(8096899003)(18002099003)(22082099003)(261021123027099003)(261021121427099003)(261102123227099003)(261028144727099003)(261102124527099003)(261026140227099003)(261022105027099003)(261009223027099003)(261022075727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	XuzTXjasEusrtkRRLPnz+eaKhdQd7M2IgunaW4OaS559jfNpniuEHZ2uNJ7nknv1D0lUGqDh7vpTy4HtEOm1bSJy/Ufn/86q+RYKwwWF76913sFVXnvQaiLfKdzYVJ55iiccqyMawVfLp824C9/wEhbjYVVYK6WWb9V6K4x1f50wsQpq/94PpuhXFyHjS1nkqAxwPEvGWhqeyukURHtI7Fw2tbX12U9yDzXY/j+dgMbw3m5hBXcS7RaTmdowA2YD6yuBc4Q+gWWnBZXOBpdOMn9dmME9Iml1r+1H9qUIIivJiIgUFrleZZlAYxkpfznIGcuC2Ny4d99OXtefcKbReqwyWLPxMtUCy3XuLvS47m7WKrAsBcPzdWCZ9BJAuvMsDbopK66GnonoqzimZTrZdOs/gV7H1zw6c9A7WnFJLFJujWu1q15wqrmgCR09UtWX
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 08:04:26.6159
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c9239197-6325-4d61-517a-08df5b4b343f
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d;Ip=[4.158.2.129];Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource:
	AM2PEPF00070CF4.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1PR08MB8332
X-purgate-ID: tlsNG-d25034/1797408272-5093EA5B-F7BECFC7/0/0
X-purgate-type: clean
X-purgate-size: 19502
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--_000_B5B2A6180F5F4E7D9748228D2E9513B1armcom_
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

Hi,

Sorry I answered the wrong patch before so ignore on v3.

On 7 Dec 2026, at 11:46, Mykola Kvach <mykola_kvach@epam.com> wrote:

Xen's dmam_alloc_coherent() returns cacheable memory. A non-coherent
SMMU cannot see writes that remain in the CPU cache.

On Orange Pi 5 (RK3588S), NVMe initialization failed with C_BAD_STREAMID
for SID 0x4100 while the CPU saw a populated L1 descriptor.

Clean new stream tables before use. Clean updated STE or L1 descriptor
data in arm_smmu_sync_ste_for_sid() before issuing CFGI_STE and CMD_SYNC.
Keep both sync points around the dst[0] update.

Clean the L2 table before writing its L1 pointer, then clean the pointer.
Skip these cache operations on coherent SMMUs.

See Arm IHI 0070G.b, sections 3.15 and 3.21.3.1.

Fixes: 452ddbe3592b ("xen/arm: smmuv3: Add support for SMMUv3 driver")
Assisted-by: Codex:GPT-6.1
Signed-off-by: Mykola Kvach <mykola_kvach@epam.com>
Reviewed-by: Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>

Acked-by: Bertrand Marquis <bertrand.marquis@arm.com<mailto:bertrand.marqui=
s@arm.com>>

Cheers
Bertrand

---
Changes in v4:
- Rebase onto fce6e50027 ("arm/smmuv3: invalidate L1 descriptors after
 publishing L2 tables") and pass the L1 descriptor range through
 arm_smmu_sync_ste_for_sid(). No functional change.

Changes in v3:
- Reuse l1size in arm_smmu_init_strtab_2lvl() to clean the L1 table
 after arm_smmu_init_l1_strtab() succeeds.

Changes in v2:
- Rename arm_smmu_clean_strtab() to arm_smmu_clean_dcache().
- Pass the STE pointer and clean size to arm_smmu_sync_ste_for_sid().
 Clean the given range there before CFGI_STE and CMD_SYNC. Keep the
 original clean ranges, both sync points around dst[0], and the
 explicit cleaning during table initialisation.
---
xen/drivers/passthrough/arm/smmu-v3.c | 32 ++++++++++++++++++++++-----
1 file changed, 26 insertions(+), 6 deletions(-)

diff --git a/xen/drivers/passthrough/arm/smmu-v3.c b/xen/drivers/passthroug=
h/arm/smmu-v3.c
index 996f78f83e..492ec1bad1 100644
--- a/xen/drivers/passthrough/arm/smmu-v3.c
+++ b/xen/drivers/passthrough/arm/smmu-v3.c
@@ -637,6 +637,14 @@ static int arm_smmu_cmdq_issue_sync(struct arm_smmu_de=
vice *smmu)
}

/* Stream table manipulation functions */
+static void arm_smmu_clean_dcache(struct arm_smmu_device *smmu,
+  const void *ptr, size_t size)
+{
+ /* Xen's dmam_alloc_coherent() returns cacheable memory. */
+ if (!(smmu->features & ARM_SMMU_FEAT_COHERENCY))
+ (void)clean_dcache_va_range(ptr, size);
+}
+
static void
arm_smmu_write_strtab_l1_desc(__le64 *dst, struct arm_smmu_strtab_l1_desc *=
desc)
{
@@ -650,7 +658,7 @@ arm_smmu_write_strtab_l1_desc(__le64 *dst, struct arm_s=
mmu_strtab_l1_desc *desc)
}

static void arm_smmu_sync_ste_for_sid(struct arm_smmu_device *smmu, u32 sid=
,
-      bool leaf)
+      bool leaf, const void *dst, size_t size)
{
struct arm_smmu_cmdq_ent cmd =3D {
.opcode =3D CMDQ_OP_CFGI_STE,
@@ -660,6 +668,7 @@ static void arm_smmu_sync_ste_for_sid(struct arm_smmu_d=
evice *smmu, u32 sid,
},
};

+ arm_smmu_clean_dcache(smmu, dst, size);
arm_smmu_cmdq_issue_cmd(smmu, &cmd);
arm_smmu_cmdq_issue_sync(smmu);
}
@@ -737,7 +746,8 @@ static void arm_smmu_write_strtab_ent(struct arm_smmu_m=
aster *master, u32 sid,
* the STE regardless of whether the old value was live.
*/
if (smmu)
- arm_smmu_sync_ste_for_sid(smmu, sid, true);
+ arm_smmu_sync_ste_for_sid(smmu, sid, true, dst,
+  STRTAB_STE_DWORDS << 3);
return;
}

@@ -763,9 +773,10 @@ static void arm_smmu_write_strtab_ent(struct arm_smmu_=
master *master, u32 sid,
dst[1] |=3D cpu_to_le64(FIELD_PREP(STRTAB_STE_1_EATS,
STRTAB_STE_1_EATS_TRANS));

- arm_smmu_sync_ste_for_sid(smmu, sid, true);
+ arm_smmu_sync_ste_for_sid(smmu, sid, true, dst,
+  STRTAB_STE_DWORDS << 3);
write_atomic(&dst[0], cpu_to_le64(val));
- arm_smmu_sync_ste_for_sid(smmu, sid, true);
+ arm_smmu_sync_ste_for_sid(smmu, sid, true, dst, sizeof(*dst));

/* It's likely that we'll want to use the new STE soon */
if (!(smmu->options & ARM_SMMU_OPT_SKIP_PREFETCH))
@@ -806,9 +817,12 @@ static int arm_smmu_init_l2_strtab(struct arm_smmu_dev=
ice *smmu, u32 sid)
}

arm_smmu_init_bypass_stes(desc->l2ptr, 1 << STRTAB_SPLIT);
+ /* Clean the L2 table before writing the L1 pointer. */
+ arm_smmu_clean_dcache(smmu, desc->l2ptr, size);
arm_smmu_write_strtab_l1_desc(strtab, desc);
/* IHI 0070 D.a, section 5.1: L1STD changes need non-leaf CFGI_STE. */
- arm_smmu_sync_ste_for_sid(smmu, sid, false);
+ arm_smmu_sync_ste_for_sid(smmu, sid, false, strtab,
+  STRTAB_L1_DESC_DWORDS << 3);
return 0;
}

@@ -1768,6 +1782,7 @@ static int arm_smmu_init_strtab_2lvl(struct arm_smmu_=
device *smmu)
void *strtab;
u64 reg;
u32 size, l1size;
+ int ret;
struct arm_smmu_strtab_cfg *cfg =3D &smmu->strtab_cfg;

/* Calculate the L1 size, capped to the SIDSIZE. */
@@ -1798,7 +1813,11 @@ static int arm_smmu_init_strtab_2lvl(struct arm_smmu=
_device *smmu)
reg |=3D FIELD_PREP(STRTAB_BASE_CFG_SPLIT, STRTAB_SPLIT);
cfg->strtab_base_cfg =3D reg;

- return arm_smmu_init_l1_strtab(smmu);
+ ret =3D arm_smmu_init_l1_strtab(smmu);
+ if (!ret)
+ arm_smmu_clean_dcache(smmu, strtab, l1size);
+
+ return ret;
}

static int arm_smmu_init_strtab_linear(struct arm_smmu_device *smmu)
@@ -1826,6 +1845,7 @@ static int arm_smmu_init_strtab_linear(struct arm_smm=
u_device *smmu)
cfg->strtab_base_cfg =3D reg;

arm_smmu_init_bypass_stes(strtab, cfg->num_l1_ents);
+ arm_smmu_clean_dcache(smmu, strtab, size);
return 0;
}

--
2.53.0


--_000_B5B2A6180F5F4E7D9748228D2E9513B1armcom_
Content-Type: text/html; charset="us-ascii"
Content-ID: <7920BA4C50DC4B4DA397E91813F4E783@eurprd08.prod.outlook.com>
Content-Transfer-Encoding: quoted-printable

<html aria-label=3D"message body">
<head>
<meta http-equiv=3D"Content-Type" content=3D"text/html; charset=3Dus-ascii"=
>
</head>
<body style=3D"overflow-wrap: break-word; -webkit-nbsp-mode: space; line-br=
eak: after-white-space;">
Hi,
<div><br>
</div>
<div>Sorry I answered the wrong patch before so ignore on v3.<br id=3D"line=
BreakAtBeginningOfMessage">
<div><br>
<blockquote type=3D"cite">
<div>On 7 Dec 2026, at 11:46, Mykola Kvach &lt;mykola_kvach@epam.com&gt; wr=
ote:</div>
<br class=3D"Apple-interchange-newline">
<div>
<div>Xen's dmam_alloc_coherent() returns cacheable memory. A non-coherent<b=
r>
SMMU cannot see writes that remain in the CPU cache.<br>
<br>
On Orange Pi 5 (RK3588S), NVMe initialization failed with C_BAD_STREAMID<br=
>
for SID 0x4100 while the CPU saw a populated L1 descriptor.<br>
<br>
Clean new stream tables before use. Clean updated STE or L1 descriptor<br>
data in arm_smmu_sync_ste_for_sid() before issuing CFGI_STE and CMD_SYNC.<b=
r>
Keep both sync points around the dst[0] update.<br>
<br>
Clean the L2 table before writing its L1 pointer, then clean the pointer.<b=
r>
Skip these cache operations on coherent SMMUs.<br>
<br>
See Arm IHI 0070G.b, sections 3.15 and 3.21.3.1.<br>
<br>
Fixes: 452ddbe3592b (&quot;xen/arm: smmuv3: Add support for SMMUv3 driver&q=
uot;)<br>
Assisted-by: Codex:GPT-6.1<br>
Signed-off-by: Mykola Kvach &lt;mykola_kvach@epam.com&gt;<br>
Reviewed-by: Oleksandr Tyshchenko &lt;oleksandr_tyshchenko@epam.com&gt;<br>
</div>
</div>
</blockquote>
<div><br>
</div>
<div>Acked-by: Bertrand Marquis &lt;<a href=3D"mailto:bertrand.marquis@arm.=
com">bertrand.marquis@arm.com</a>&gt;</div>
<div><br>
</div>
<div>Cheers</div>
<div>Bertrand</div>
<br>
<blockquote type=3D"cite">
<div>
<div>---<br>
Changes in v4:<br>
- Rebase onto fce6e50027 (&quot;arm/smmuv3: invalidate L1 descriptors after=
<br>
&nbsp;publishing L2 tables&quot;) and pass the L1 descriptor range through<=
br>
&nbsp;arm_smmu_sync_ste_for_sid(). No functional change.<br>
<br>
Changes in v3:<br>
- Reuse l1size in arm_smmu_init_strtab_2lvl() to clean the L1 table<br>
&nbsp;after arm_smmu_init_l1_strtab() succeeds.<br>
<br>
Changes in v2:<br>
- Rename arm_smmu_clean_strtab() to arm_smmu_clean_dcache().<br>
- Pass the STE pointer and clean size to arm_smmu_sync_ste_for_sid().<br>
&nbsp;Clean the given range there before CFGI_STE and CMD_SYNC. Keep the<br=
>
&nbsp;original clean ranges, both sync points around dst[0], and the<br>
&nbsp;explicit cleaning during table initialisation.<br>
---<br>
xen/drivers/passthrough/arm/smmu-v3.c | 32 ++++++++++++++++++++++-----<br>
1 file changed, 26 insertions(+), 6 deletions(-)<br>
<br>
diff --git a/xen/drivers/passthrough/arm/smmu-v3.c b/xen/drivers/passthroug=
h/arm/smmu-v3.c<br>
index 996f78f83e..492ec1bad1 100644<br>
--- a/xen/drivers/passthrough/arm/smmu-v3.c<br>
+++ b/xen/drivers/passthrough/arm/smmu-v3.c<br>
@@ -637,6 +637,14 @@ static int arm_smmu_cmdq_issue_sync(struct arm_smmu_de=
vice *smmu)<br>
}<br>
<br>
/* Stream table manipulation functions */<br>
+static void arm_smmu_clean_dcache(struct arm_smmu_device *smmu,<br>
+<span class=3D"Apple-tab-span" style=3D"white-space:pre"> </span><span cla=
ss=3D"Apple-tab-span" style=3D"white-space:pre"></span><span class=3D"Apple=
-tab-span" style=3D"white-space:pre"></span><span class=3D"Apple-tab-span" =
style=3D"white-space:pre"></span>&nbsp;const void *ptr,
 size_t size)<br>
+{<br>
+<span class=3D"Apple-tab-span" style=3D"white-space:pre"> </span>/* Xen's =
dmam_alloc_coherent() returns cacheable memory. */<br>
+<span class=3D"Apple-tab-span" style=3D"white-space:pre"> </span>if (!(smm=
u-&gt;features &amp; ARM_SMMU_FEAT_COHERENCY))<br>
+<span class=3D"Apple-tab-span" style=3D"white-space:pre"> </span><span cla=
ss=3D"Apple-tab-span" style=3D"white-space:pre"></span>(void)clean_dcache_v=
a_range(ptr, size);<br>
+}<br>
+<br>
static void<br>
arm_smmu_write_strtab_l1_desc(__le64 *dst, struct arm_smmu_strtab_l1_desc *=
desc)<br>
{<br>
@@ -650,7 +658,7 @@ arm_smmu_write_strtab_l1_desc(__le64 *dst, struct arm_s=
mmu_strtab_l1_desc *desc)<br>
}<br>
<br>
static void arm_smmu_sync_ste_for_sid(struct arm_smmu_device *smmu, u32 sid=
,<br>
-<span class=3D"Apple-tab-span" style=3D"white-space:pre"> </span><span cla=
ss=3D"Apple-tab-span" style=3D"white-space:pre"></span><span class=3D"Apple=
-tab-span" style=3D"white-space:pre"></span><span class=3D"Apple-tab-span" =
style=3D"white-space:pre"></span>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;bool leaf)<b=
r>
+<span class=3D"Apple-tab-span" style=3D"white-space:pre"> </span><span cla=
ss=3D"Apple-tab-span" style=3D"white-space:pre"></span><span class=3D"Apple=
-tab-span" style=3D"white-space:pre"></span><span class=3D"Apple-tab-span" =
style=3D"white-space:pre"></span>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;bool leaf,
 const void *dst, size_t size)<br>
{<br>
<span class=3D"Apple-tab-span" style=3D"white-space:pre"></span>struct arm_=
smmu_cmdq_ent cmd =3D {<br>
<span class=3D"Apple-tab-span" style=3D"white-space:pre"></span><span class=
=3D"Apple-tab-span" style=3D"white-space:pre"></span>.opcode<span class=3D"=
Apple-tab-span" style=3D"white-space:pre">
</span>=3D CMDQ_OP_CFGI_STE,<br>
@@ -660,6 +668,7 @@ static void arm_smmu_sync_ste_for_sid(struct arm_smmu_d=
evice *smmu, u32 sid,<br>
<span class=3D"Apple-tab-span" style=3D"white-space:pre"></span><span class=
=3D"Apple-tab-span" style=3D"white-space:pre"></span>},<br>
<span class=3D"Apple-tab-span" style=3D"white-space:pre"></span>};<br>
<br>
+<span class=3D"Apple-tab-span" style=3D"white-space:pre"> </span>arm_smmu_=
clean_dcache(smmu, dst, size);<br>
<span class=3D"Apple-tab-span" style=3D"white-space:pre"></span>arm_smmu_cm=
dq_issue_cmd(smmu, &amp;cmd);<br>
<span class=3D"Apple-tab-span" style=3D"white-space:pre"></span>arm_smmu_cm=
dq_issue_sync(smmu);<br>
}<br>
@@ -737,7 +746,8 @@ static void arm_smmu_write_strtab_ent(struct arm_smmu_m=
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
 sid, true);<br>
+<span class=3D"Apple-tab-span" style=3D"white-space:pre"> </span><span cla=
ss=3D"Apple-tab-span" style=3D"white-space:pre"></span><span class=3D"Apple=
-tab-span" style=3D"white-space:pre"></span>arm_smmu_sync_ste_for_sid(smmu,=
 sid, true, dst,<br>
+<span class=3D"Apple-tab-span" style=3D"white-space:pre"> </span><span cla=
ss=3D"Apple-tab-span" style=3D"white-space:pre"></span><span class=3D"Apple=
-tab-span" style=3D"white-space:pre"></span><span class=3D"Apple-tab-span" =
style=3D"white-space:pre"></span><span class=3D"Apple-tab-span" style=3D"wh=
ite-space:pre"></span><span class=3D"Apple-tab-span" style=3D"white-space:p=
re"></span>&nbsp;STRTAB_STE_DWORDS
 &lt;&lt; 3);<br>
<span class=3D"Apple-tab-span" style=3D"white-space:pre"></span><span class=
=3D"Apple-tab-span" style=3D"white-space:pre"></span>return;<br>
<span class=3D"Apple-tab-span" style=3D"white-space:pre"></span>}<br>
<br>
@@ -763,9 +773,10 @@ static void arm_smmu_write_strtab_ent(struct arm_smmu_=
master *master, u32 sid,<br>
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
sync_ste_for_sid(smmu, sid, true);<br>
+<span class=3D"Apple-tab-span" style=3D"white-space:pre"> </span>arm_smmu_=
sync_ste_for_sid(smmu, sid, true, dst,<br>
+<span class=3D"Apple-tab-span" style=3D"white-space:pre"> </span><span cla=
ss=3D"Apple-tab-span" style=3D"white-space:pre"></span><span class=3D"Apple=
-tab-span" style=3D"white-space:pre"></span><span class=3D"Apple-tab-span" =
style=3D"white-space:pre"></span>&nbsp;STRTAB_STE_DWORDS
 &lt;&lt; 3);<br>
<span class=3D"Apple-tab-span" style=3D"white-space:pre"></span>write_atomi=
c(&amp;dst[0], cpu_to_le64(val));<br>
-<span class=3D"Apple-tab-span" style=3D"white-space:pre"> </span>arm_smmu_=
sync_ste_for_sid(smmu, sid, true);<br>
+<span class=3D"Apple-tab-span" style=3D"white-space:pre"> </span>arm_smmu_=
sync_ste_for_sid(smmu, sid, true, dst, sizeof(*dst));<br>
<br>
<span class=3D"Apple-tab-span" style=3D"white-space:pre"></span>/* It's lik=
ely that we'll want to use the new STE soon */<br>
<span class=3D"Apple-tab-span" style=3D"white-space:pre"></span>if (!(smmu-=
&gt;options &amp; ARM_SMMU_OPT_SKIP_PREFETCH))<br>
@@ -806,9 +817,12 @@ static int arm_smmu_init_l2_strtab(struct arm_smmu_dev=
ice *smmu, u32 sid)<br>
<span class=3D"Apple-tab-span" style=3D"white-space:pre"></span>}<br>
<br>
<span class=3D"Apple-tab-span" style=3D"white-space:pre"></span>arm_smmu_in=
it_bypass_stes(desc-&gt;l2ptr, 1 &lt;&lt; STRTAB_SPLIT);<br>
+<span class=3D"Apple-tab-span" style=3D"white-space:pre"> </span>/* Clean =
the L2 table before writing the L1 pointer. */<br>
+<span class=3D"Apple-tab-span" style=3D"white-space:pre"> </span>arm_smmu_=
clean_dcache(smmu, desc-&gt;l2ptr, size);<br>
<span class=3D"Apple-tab-span" style=3D"white-space:pre"></span>arm_smmu_wr=
ite_strtab_l1_desc(strtab, desc);<br>
<span class=3D"Apple-tab-span" style=3D"white-space:pre"></span>/* IHI 0070=
 D.a, section 5.1: L1STD changes need non-leaf CFGI_STE. */<br>
-<span class=3D"Apple-tab-span" style=3D"white-space:pre"> </span>arm_smmu_=
sync_ste_for_sid(smmu, sid, false);<br>
+<span class=3D"Apple-tab-span" style=3D"white-space:pre"> </span>arm_smmu_=
sync_ste_for_sid(smmu, sid, false, strtab,<br>
+<span class=3D"Apple-tab-span" style=3D"white-space:pre"> </span><span cla=
ss=3D"Apple-tab-span" style=3D"white-space:pre"></span><span class=3D"Apple=
-tab-span" style=3D"white-space:pre"></span><span class=3D"Apple-tab-span" =
style=3D"white-space:pre"></span>&nbsp;STRTAB_L1_DESC_DWORDS
 &lt;&lt; 3);<br>
<span class=3D"Apple-tab-span" style=3D"white-space:pre"></span>return 0;<b=
r>
}<br>
<br>
@@ -1768,6 +1782,7 @@ static int arm_smmu_init_strtab_2lvl(struct arm_smmu_=
device *smmu)<br>
<span class=3D"Apple-tab-span" style=3D"white-space:pre"></span>void *strta=
b;<br>
<span class=3D"Apple-tab-span" style=3D"white-space:pre"></span>u64 reg;<br=
>
<span class=3D"Apple-tab-span" style=3D"white-space:pre"></span>u32 size, l=
1size;<br>
+<span class=3D"Apple-tab-span" style=3D"white-space:pre"> </span>int ret;<=
br>
<span class=3D"Apple-tab-span" style=3D"white-space:pre"></span>struct arm_=
smmu_strtab_cfg *cfg =3D &amp;smmu-&gt;strtab_cfg;<br>
<br>
<span class=3D"Apple-tab-span" style=3D"white-space:pre"></span>/* Calculat=
e the L1 size, capped to the SIDSIZE. */<br>
@@ -1798,7 +1813,11 @@ static int arm_smmu_init_strtab_2lvl(struct arm_smmu=
_device *smmu)<br>
<span class=3D"Apple-tab-span" style=3D"white-space:pre"></span>reg |=3D FI=
ELD_PREP(STRTAB_BASE_CFG_SPLIT, STRTAB_SPLIT);<br>
<span class=3D"Apple-tab-span" style=3D"white-space:pre"></span>cfg-&gt;str=
tab_base_cfg =3D reg;<br>
<br>
-<span class=3D"Apple-tab-span" style=3D"white-space:pre"> </span>return ar=
m_smmu_init_l1_strtab(smmu);<br>
+<span class=3D"Apple-tab-span" style=3D"white-space:pre"> </span>ret =3D a=
rm_smmu_init_l1_strtab(smmu);<br>
+<span class=3D"Apple-tab-span" style=3D"white-space:pre"> </span>if (!ret)=
<br>
+<span class=3D"Apple-tab-span" style=3D"white-space:pre"> </span><span cla=
ss=3D"Apple-tab-span" style=3D"white-space:pre"></span>arm_smmu_clean_dcach=
e(smmu, strtab, l1size);<br>
+<br>
+<span class=3D"Apple-tab-span" style=3D"white-space:pre"> </span>return re=
t;<br>
}<br>
<br>
static int arm_smmu_init_strtab_linear(struct arm_smmu_device *smmu)<br>
@@ -1826,6 +1845,7 @@ static int arm_smmu_init_strtab_linear(struct arm_smm=
u_device *smmu)<br>
<span class=3D"Apple-tab-span" style=3D"white-space:pre"></span>cfg-&gt;str=
tab_base_cfg =3D reg;<br>
<br>
<span class=3D"Apple-tab-span" style=3D"white-space:pre"></span>arm_smmu_in=
it_bypass_stes(strtab, cfg-&gt;num_l1_ents);<br>
+<span class=3D"Apple-tab-span" style=3D"white-space:pre"> </span>arm_smmu_=
clean_dcache(smmu, strtab, size);<br>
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
</div>
</body>
</html>

--_000_B5B2A6180F5F4E7D9748228D2E9513B1armcom_--

