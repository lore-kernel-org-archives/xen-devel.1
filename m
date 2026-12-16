Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 049D2606A31F
	for <xen-devel@archiver.kernel.org>; Wed, 16 Dec 2026 09:32:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=E9y7tCjT;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=E9y7tCjT
Received: from list by lists.xenproject.org with outflank-mailman.1533992.1715553 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdlMV-0004WN-CL; Wed, 16 Dec 2026 09:31:51 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1533992.1715553; Wed, 16 Dec 2026 09:31:51 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdlMV-0004WG-8x; Wed, 16 Dec 2026 09:31:51 +0000
Received: by outflank-mailman (input) for mailman id 1533992;
 Wed, 16 Dec 2026 09:31:49 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Bertrand.Marquis@arm.com>) id 1xdlMT-0004WA-1z
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 09:31:49 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdlMS-006acE-Ev
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 10:31:48 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Bertrand.Marquis@arm.com>)
 id 6b225a81-bab6-0a2a0a5309dd-0a2a450ce260-8
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 10:31:47 +0100
Received: from [52.101.72.35]
 (helo=AM0PR02CU008.outbound.protection.outlook.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Bertrand.Marquis@arm.com>)
 id 6b225a80-f479-0a2a450c0019-34654823248a-3
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 10:31:47 +0100
Received: from FR3P281CA0028.DEUP281.PROD.OUTLOOK.COM (2603:10a6:d10:1c::19)
 by AS8PR08MB9814.eurprd08.prod.outlook.com (2603:10a6:20b:615::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 09:31:36 +0000
Received: from ZR1PEPF0000E6B1.eurprd05.prod.outlook.com
 (2603:10a6:d10:1c:cafe::51) by FR3P281CA0028.outlook.office365.com
 (2603:10a6:d10:1c::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.4 via Frontend Transport; Wed, 16
 Dec 2026 09:31:36 +0000
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 ZR1PEPF0000E6B1.mail.protection.outlook.com (10.167.241.88) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Wed, 16 Dec 2026 09:31:35 +0000
Received: from PAWPR08MB9518.eurprd08.prod.outlook.com (2603:10a6:102:2ed::19)
 by VE1PR08MB5712.eurprd08.prod.outlook.com with HTTP via P2P;
 Wed, 16 Dec 2026 09:31:00 +0000
Received: from PAWPR08MB9518.eurprd08.prod.outlook.com
 ([fe80::9494:f5fe:7804:ebe0]) by PAWPR08MB9518.eurprd08.prod.outlook.com
 ([fe80::9494:f5fe:7804:ebe0%3]) with mapi id 15.21.0688.013; Wed, 16 Dec 2026
 09:31:00 +0000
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
 b=xVDwX8HJea/yRPcw9Nhnr/5RxbQxbW3r99jKhSMfNGoOZrDjPo/EBBVQQ9UdTUuTPcpwX9nVSYOScw9VB6mdGmWdDf0ZDeFm/RgZiu6dqXN6Q4RxB5rtYg0nAvs/CNSL03H8BRTwdVgWLFKtHWYTf0iW/UiZj3ExdUdewY1dmPjfwpNXhe3dZFfXasLYNQ+Xw/TVxvms7IbhR0vh24eMcNE/yhbEp3NZVXES2A4Ol5Obka/QdRhZb9MN1z9sBRKjUy6WmqplA59pcucCrMh0IwppNAfxlvtKepfcWPB+ntygUTEijc3cFNOcTwG29c7N3+OEFBkQo/mJSiQG6sC1nw==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dpp5qQ9deHs2m5zqUTIZb+9yasPEo9lJcn9JZUwIsA8=;
 b=AEOKvRAf9LRjf6ATZtmD+6e+adcW/Q2atZ6uOGOUNbuHX2wtiE97vv0kaPDhKr3a0RuNXQUAHDx+wZAePFI2EBfKiYTUOENVVodQInXajyxGJSWTY6vs6eejytzR65tmSsvyAMkJrT9Xk7hEQPmocTG9f7IqlhP4b+/3aQpUefeyZwkM1wfQ2A2Y4pjeRg+Knh3kbyLlnacrxo+H976u322p1AD+l/Uguendux2cfTvDLxTs7GBpUFvcTiNJIophcqW6Wvic6BTZoOr1NCJSj3Hdr8O7eRt/QKQ3c/ww9FFGO+52W/mamzuY0sOnD/2kw3Nm/FtoMT5tVitAisTSOg==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=epam.com smtp.mailfrom=arm.com; dmarc=pass
 (p=none sp=none pct=100) action=none header.from=arm.com; dkim=pass
 (signature was verified) header.d=arm.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=arm.com] dkim=[1,1,header.d=arm.com]
 dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dpp5qQ9deHs2m5zqUTIZb+9yasPEo9lJcn9JZUwIsA8=;
 b=E9y7tCjThwm2DdFxFmEqdyfQ2rZt0+cF64dFRTnYh3eusV5N+lrTqkBBGs8Hko32q37T7RgUJniJvoDe6rOS8XKiu/NtZb00fZ00FPAVqeshUVyBPQ/7oqJVvwOSe9lm1tbq/zHoJYrTaHlscdIuik4XhBquW1Ww2TY+qIzm6TM=
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com; dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kMeC4T6ATvuGyfnXX2XHwLIwC6/TT3ko71K1b3pni38qQShICt7Swwwx1bdxCz3UV2xZujXNr1CkMSb6JPaFV45bNKxCHtp9G/YyJpNwzvXKxgXVV7Jv3tOHmShl9XyC0DksMgy41DPqmxRzXKcjzBRW288/1h4A1SUSOApQBQ4YPwo7F1WI6S1wNxx5x7nfTWn7X6zMzrGxIZeEPG2IN7rVIBrVisgogbAYowbpmy5dEbtts4SxFhv8QWaOa6voOsTjWu+4ejElQD/+PhR3K3l1FYDzZexpFW132wEdMeg9FBJBqIjKTx/0MYxxRN/yCiJfNmHI0AMiQzbWcC3Uww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dpp5qQ9deHs2m5zqUTIZb+9yasPEo9lJcn9JZUwIsA8=;
 b=aMBrNp0B2WMR9aYmQJWfwxOzi9WSauCvmec0dWmnZN5XP3+Kfx6muRgmMfM6KG1qtsjxdAkKINYs22xgGXoNgx+LNbWZhVKgojcpRfPxiYHske3t1fulYXsXLchNwEIU8ukWAQ1VDj0bwBdw+Bo8rfLJ2pMH5NbPQCI0nf+YD8VKCeyVc0p0N6FW6K3asqddwXU2B4tCuRL04NhsWje4yCZge6i8KKTHH0bSPZl3pcTItQepQuehHc02M3rRASLNiX3Q3kBUH2C2YO/x/MjzhI7LL+vf+MPa/Z3RBGDn5JNzKcztcEpprk5U0JBkCLSvSzOwVQFzslk21mJvPZX1Iw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dpp5qQ9deHs2m5zqUTIZb+9yasPEo9lJcn9JZUwIsA8=;
 b=E9y7tCjThwm2DdFxFmEqdyfQ2rZt0+cF64dFRTnYh3eusV5N+lrTqkBBGs8Hko32q37T7RgUJniJvoDe6rOS8XKiu/NtZb00fZ00FPAVqeshUVyBPQ/7oqJVvwOSe9lm1tbq/zHoJYrTaHlscdIuik4XhBquW1Ww2TY+qIzm6TM=
From: Bertrand Marquis <Bertrand.Marquis@arm.com>
To: Oleksandr Tyshchenko <Oleksandr_Tyshchenko@epam.com>
CC: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, Rahul
 Singh <Rahul.Singh@arm.com>, Stefano Stabellini <sstabellini@kernel.org>,
	Julien Grall <julien@xen.org>, "michal.orzel | Guest" <michal.orzel@amd.com>,
	Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Subject: Re: [PATCH 1/2] xen/arm: smmuv3: Fix ioremap failure detection
Thread-Topic: [PATCH 1/2] xen/arm: smmuv3: Fix ioremap failure detection
Thread-Index: AQHdi9rv+erVaQwDY0uzJXvd45ybybdfaJAA
Date: Wed, 16 Dec 2026 09:31:00 +0000
Message-ID: <174C794C-E26F-4BA6-9C15-CD13095DA8AE@arm.com>
References: <20261214145336.2173339-1-oleksandr_tyshchenko@epam.com>
 <20261214145336.2173339-2-oleksandr_tyshchenko@epam.com>
In-Reply-To: <20261214145336.2173339-2-oleksandr_tyshchenko@epam.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-mailer: Apple Mail (2.3864.700.51.1.4)
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
x-ms-traffictypediagnostic:
	PAWPR08MB9518:EE_|VE1PR08MB5712:EE_|ZR1PEPF0000E6B1:EE_|AS8PR08MB9814:EE_
client-request-id: 6b4a993f-a79f-43a4-bee2-3b6d89c1f9b3
request-id: 0d18ee77-e810-419e-57f6-08df5b574bed
X-MS-Office365-Filtering-Correlation-Id: f42552a2-3e3a-43ab-5911-08df5b57610f
x-checkrecipientrouted: true
nodisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|376014|10070799003|366016|23010399003|1800799024|11063799006|56012099006|4143699003|261009223027099003|6133799003|8096899003|38070700021|18002099003|22082099003|261028144727099003|261102123227099003|261021123027099003|261026140227099003|261021121427099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info-Original:
 U6WhW3FGokS77IycPg6h7R29xMGwTQ0JC1KQ1X09Z5L/zn9s9uHb2eheYngCU8k7pfe5hRGFZiAaG3yIZov8SKaDJJN637rGQozdLYV1eCuDIczwqKHS+Pfoq6p1wV+He32LMU4tGsQB9yH8Lb9XJfvJQdfprXiUd0jdK0ww5We/+nKAMtlJ40U3H/8jiBR9OWpzdDWLRNBDsQUr9kB2I4zks/oQSthYPDbcyd+svbIfKog6jenHI9bGOsIjWTM0BkpWzbIMV4f2ogBHk1U7N8kghQtzx7y5WXPaAKDqOdRs1xBarx7YdS9Bm/7i7BXhnmWXy1XlVtcjWHjyQ9r3+OHZE95i71yRJ2OlA3QUCKc1+EhoUaDDrH58ZKPTb0C2CW3UqHqmM/kPRmg6f4qsvx5nMZNVBpxpZAoqqWXbljc63EUgU5ucVbdPq81tCasPQ3ThJlyIbN9KBR6ddyjLen0A0AdjUFHKqXxyFPhbz8wDHdFc5fziBhmajnFiGqZ3J+hDucjIWRMuTfKspVRiqmKDoW3gQw+KFUtQ7COdVIAjmLXZwnAuEBSXdcD8kW3lq9lDQL32lqalCYcvDttERFPY64yuQe8agrCdpaSYE44nqb+i3+l1AZ9Bdbxv/Ma0OCBV/RLE9ZRCKZhtZ0TcuafDrzypUFEN0DsxD5UVoMJCooEUy7Z0EM996kbT4rquah7gW0XjA90xnBhSNReneTTWmIUegK3TEhVMqSiiBRQ=
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(10070799003)(366016)(23010399003)(1800799024)(11063799006)(56012099006)(4143699003)(261009223027099003)(6133799003)(8096899003)(38070700021)(18002099003)(22082099003)(261028144727099003)(261102123227099003)(261021123027099003)(261026140227099003)(261021121427099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
Content-Type: multipart/alternative;
	boundary="_000_174C794CE26F4BA69C15CD13095DA8AEarmcom_"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked:
 XKZFq5bpx/hhXdnjmYkcSPSGZVrovUux+ZRwIXAkwlz1lvTd4Z5Yn6jsm/+6a006etMKdGBOBXdxJLP/+r36EnKu/P2fcx/x6fXuhVAUkbMFmVSFX5uuVS7ZXuQH5qKWtjERYx2zZPSgjyXtnXJWApMFw1G6mjUyi02no5YJlDMDfDswIXjQhI0wm4PFotG+hIxHsX+b2V7H40T4U6xtG7VZ71rMaCqzQhvkKZTmYXBz+LOmp1cWK7KbjCbUC/HYcYTWWyB+/eMCfQNA4IuvmvRDUV4LsEuo8EKsgH2k7+SvujJJMXsGq9zAQQovw8jv5mWlVs9+E0E8bdUUOZ3HFQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VE1PR08MB5712
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 ZR1PEPF0000E6B1.eurprd05.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	0d18ee77-e810-419e-57f6-08df5b574bed
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|35042699022|14060799003|23010399003|82310400026|376014|36860700016|18002099003|22082099003|10067099003|261022105027099003|261021123027099003|261026140227099003|261028144727099003|261021121427099003|261102123227099003|261009223027099003|6133799003|4143699003|56012099006|11063799006|8096899003;
X-Microsoft-Antispam-Message-Info:
	piMvrYZ/CbQqnwD+vBeL4BTOqr5VI/9UDzEc/nvlTWihXxIlUTBjWEO6mJzidb1DdopuJ4oh62InfW5CBeycRbN6oLG71HPh7mWRSffvGclMm1Z6jPfViwno0WD3NitqYVXdp2rRKzw6Zzw1VIA/+umHlhdU+NXO+Cjd39KEkc59N6khmDElT6A+Wn91kSYIBqDQr0MWnnX/SNV/1ltuR5LbIBIW4dJm+nOY62snMNo1bkOp9Sivn/m0Tke6rdBpWExjZ+5gCAPBTjQzM6+KSVEVI4qzak0I7eeBq9dvGewSupFEfHrFFv08uhdt0jLa2Rn5hLRGN1LgcY+FpQETBsl2cyCfVHkPpTznkdMhIkb6DtJX6V6MvZnGbb9N77iWFlR5uJkf4tzGJHkqwtlft9GIA8h2MKUN/4R3r2twkJxwMHHZpOGoi/2cDiFW0u1UGIVvnfgt7Q1Ve61qx1oSFvQIZfCLp5gg7/m1llKBdWq+Mh97kpdTN9bPPWp3lusWtoPGODTJkSxbipvxmsukAFgPUxQFE6hwxsHVPZWEDB3/lfQ41IrTtqvPVl3BVB7V7yABHttkhGBg6AOuM4WBtLvM/cMTQ2A9MzdACQJ0KHHBk3/CReUQXT7FnkD1/zaCyMhpRIkebsSFh/lE7NEvX00JPFgBJqzFYNMernvj2l+WhvCj1jsubE+ryB5WFLmvDdPUAX78xZjQW1U817wKHA==
X-Forefront-Antispam-Report:
	CIP:4.158.2.129;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:outbound-uk1.az.dlp.m.darktrace.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(35042699022)(14060799003)(23010399003)(82310400026)(376014)(36860700016)(18002099003)(22082099003)(10067099003)(261022105027099003)(261021123027099003)(261026140227099003)(261028144727099003)(261021121427099003)(261102123227099003)(261009223027099003)(6133799003)(4143699003)(56012099006)(11063799006)(8096899003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	kV03FVj1e/PDF0uMaxZ4InTR+KL/RUeTxb77DqiXR+fP+Q+fEevDoy32h2C1xjUqvmmhuw9GndIrrTDFougXA9rFy5OEzSCqWD7nxgLZ5coVsageQ2JPpzyYnL3rgjUi2ydYBH/OrblVuTUEGb767sdO5pTcL3h+KFt4kySJ9qcyjLklMmOq+6Icu9wwEG5CwZ6SYhyaezk8oJQYKnOjV4EodhkuQ5gpxW5pcv4i/W1j2RNqagpM1/TZbwYTfzZkPKdIoNs9vw/fX1EIool+8gGfIrW3BL2H/mVsyEtSo5XURR5gKRZlPe/FiK36L38EpPBwEGSTo4mstjYZV9AcJBCjiYiKB0aHvkbj2z2T9UdZ4O45EVP5OnJTpwv4SgVoYHGJ8JtuCb9WB9q8qE6NVXS0dV9r+XICac/h8amrH9zP4UOZ+Jum4qodk8ESXJ3O
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 09:31:35.6863
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f42552a2-3e3a-43ab-5911-08df5b57610f
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d;Ip=[4.158.2.129];Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource:
	ZR1PEPF0000E6B1.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR08MB9814
X-purgate-ID: tlsNG-d25034/1797413507-51737A5B-9C54575B/0/0
X-purgate-type: clean
X-purgate-size: 6773
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--_000_174C794CE26F4BA69C15CD13095DA8AEarmcom_
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

Hi Oleksandr,

On 14 Dec 2026, at 15:53, Oleksandr Tyshchenko <Oleksandr_Tyshchenko@epam.c=
om> wrote:

ioremap_nocache() returns NULL on failure, not an ERR_PTR, so the
IS_ERR() checks in arm_smmu_device_probe() never trigger and probing
continues with a NULL register base. Check for NULL instead.

Fixes: 452ddbe3592b ("xen/arm: smmuv3: Add support for SMMUv3 driver")
Signed-off-by: Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>
Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>

Acked-by: Bertrand Marquis <bertrand.marquis@arm.com<mailto:bertrand.marqui=
s@arm.com>>

Cheers
Bertrand

---
xen/drivers/passthrough/arm/smmu-v3.c | 8 ++++----
1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/xen/drivers/passthrough/arm/smmu-v3.c b/xen/drivers/passthroug=
h/arm/smmu-v3.c
index c5c8c90375..eb8ced636f 100644
--- a/xen/drivers/passthrough/arm/smmu-v3.c
+++ b/xen/drivers/passthrough/arm/smmu-v3.c
@@ -2643,16 +2643,16 @@ static int __init arm_smmu_device_probe(struct plat=
form_device *pdev)
* the PMCG registers which are optional and currently not supported.
*/
smmu->base =3D ioremap_nocache(ioaddr, ARM_SMMU_REG_SZ);
- if (IS_ERR(smmu->base)) {
- ret =3D PTR_ERR(smmu->base);
+ if (!smmu->base) {
+ ret =3D -ENOMEM;
goto out_free_smmu;
}

if (iosize > SZ_64K) {
smmu->page1 =3D ioremap_nocache(ioaddr + SZ_64K,
      ARM_SMMU_REG_SZ);
- if (IS_ERR(smmu->page1)) {
- ret =3D PTR_ERR(smmu->page1);
+ if (!smmu->page1) {
+ ret =3D -ENOMEM;
goto out_free;
}
} else {
--
2.34.1


--_000_174C794CE26F4BA69C15CD13095DA8AEarmcom_
Content-Type: text/html; charset="us-ascii"
Content-ID: <A6A220D0A12AA34F8EB83CAD264C5BF5@eurprd08.prod.outlook.com>
Content-Transfer-Encoding: quoted-printable

<html aria-label=3D"message body">
<head>
<meta http-equiv=3D"Content-Type" content=3D"text/html; charset=3Dus-ascii"=
>
</head>
<body style=3D"overflow-wrap: break-word; -webkit-nbsp-mode: space; line-br=
eak: after-white-space;">
Hi Oleksandr,<br id=3D"lineBreakAtBeginningOfMessage">
<div><br>
<blockquote type=3D"cite">
<div>On 14 Dec 2026, at 15:53, Oleksandr Tyshchenko &lt;Oleksandr_Tyshchenk=
o@epam.com&gt; wrote:</div>
<br class=3D"Apple-interchange-newline">
<div>
<div>ioremap_nocache() returns NULL on failure, not an ERR_PTR, so the<br>
IS_ERR() checks in arm_smmu_device_probe() never trigger and probing<br>
continues with a NULL register base. Check for NULL instead.<br>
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
xen/drivers/passthrough/arm/smmu-v3.c | 8 ++++----<br>
1 file changed, 4 insertions(+), 4 deletions(-)<br>
<br>
diff --git a/xen/drivers/passthrough/arm/smmu-v3.c b/xen/drivers/passthroug=
h/arm/smmu-v3.c<br>
index c5c8c90375..eb8ced636f 100644<br>
--- a/xen/drivers/passthrough/arm/smmu-v3.c<br>
+++ b/xen/drivers/passthrough/arm/smmu-v3.c<br>
@@ -2643,16 +2643,16 @@ static int __init arm_smmu_device_probe(struct plat=
form_device *pdev)<br>
<span class=3D"Apple-tab-span" style=3D"white-space:pre"></span>* the PMCG =
registers which are optional and currently not supported.<br>
<span class=3D"Apple-tab-span" style=3D"white-space:pre"></span>*/<br>
<span class=3D"Apple-tab-span" style=3D"white-space:pre"></span>smmu-&gt;ba=
se =3D ioremap_nocache(ioaddr, ARM_SMMU_REG_SZ);<br>
-<span class=3D"Apple-tab-span" style=3D"white-space:pre"> </span>if (IS_ER=
R(smmu-&gt;base)) {<br>
-<span class=3D"Apple-tab-span" style=3D"white-space:pre"> </span><span cla=
ss=3D"Apple-tab-span" style=3D"white-space:pre"></span>ret =3D PTR_ERR(smmu=
-&gt;base);<br>
+<span class=3D"Apple-tab-span" style=3D"white-space:pre"> </span>if (!smmu=
-&gt;base) {<br>
+<span class=3D"Apple-tab-span" style=3D"white-space:pre"> </span><span cla=
ss=3D"Apple-tab-span" style=3D"white-space:pre"></span>ret =3D -ENOMEM;<br>
<span class=3D"Apple-tab-span" style=3D"white-space:pre"></span><span class=
=3D"Apple-tab-span" style=3D"white-space:pre"></span>goto out_free_smmu;<br=
>
<span class=3D"Apple-tab-span" style=3D"white-space:pre"></span>}<br>
<br>
<span class=3D"Apple-tab-span" style=3D"white-space:pre"></span>if (iosize =
&gt; SZ_64K) {<br>
<span class=3D"Apple-tab-span" style=3D"white-space:pre"></span><span class=
=3D"Apple-tab-span" style=3D"white-space:pre"></span>smmu-&gt;page1 =3D ior=
emap_nocache(ioaddr + SZ_64K,<br>
<span class=3D"Apple-tab-span" style=3D"white-space:pre"></span><span class=
=3D"Apple-tab-span" style=3D"white-space:pre"></span><span class=3D"Apple-t=
ab-span" style=3D"white-space:pre"></span><span class=3D"Apple-tab-span" st=
yle=3D"white-space:pre"></span><span class=3D"Apple-tab-span" style=3D"whit=
e-space:pre"></span>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;ARM_SMMU_REG_SZ);<b=
r>
-<span class=3D"Apple-tab-span" style=3D"white-space:pre"> </span><span cla=
ss=3D"Apple-tab-span" style=3D"white-space:pre"></span>if (IS_ERR(smmu-&gt;=
page1)) {<br>
-<span class=3D"Apple-tab-span" style=3D"white-space:pre"> </span><span cla=
ss=3D"Apple-tab-span" style=3D"white-space:pre"></span><span class=3D"Apple=
-tab-span" style=3D"white-space:pre"></span>ret =3D PTR_ERR(smmu-&gt;page1)=
;<br>
+<span class=3D"Apple-tab-span" style=3D"white-space:pre"> </span><span cla=
ss=3D"Apple-tab-span" style=3D"white-space:pre"></span>if (!smmu-&gt;page1)=
 {<br>
+<span class=3D"Apple-tab-span" style=3D"white-space:pre"> </span><span cla=
ss=3D"Apple-tab-span" style=3D"white-space:pre"></span><span class=3D"Apple=
-tab-span" style=3D"white-space:pre"></span>ret =3D -ENOMEM;<br>
<span class=3D"Apple-tab-span" style=3D"white-space:pre"></span><span class=
=3D"Apple-tab-span" style=3D"white-space:pre"></span><span class=3D"Apple-t=
ab-span" style=3D"white-space:pre"></span>goto out_free;<br>
<span class=3D"Apple-tab-span" style=3D"white-space:pre"></span><span class=
=3D"Apple-tab-span" style=3D"white-space:pre"></span>}<br>
<span class=3D"Apple-tab-span" style=3D"white-space:pre"></span>} else {<br=
>
-- <br>
2.34.1<br>
</div>
</div>
</blockquote>
</div>
<br>
</body>
</html>

--_000_174C794CE26F4BA69C15CD13095DA8AEarmcom_--

