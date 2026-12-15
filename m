Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EF40606A31D
	for <xen-devel@archiver.kernel.org>; Tue, 15 Dec 2026 08:30:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=hkcKbcFD;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=hkcKbcFD
Received: from list by lists.xenproject.org with outflank-mailman.1531502.1713959 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdNvF-0007m9-KP; Tue, 15 Dec 2026 08:30:09 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1531502.1713959; Tue, 15 Dec 2026 08:30:09 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdNvF-0007m2-H8; Tue, 15 Dec 2026 08:30:09 +0000
Received: by outflank-mailman (input) for mailman id 1531502;
 Tue, 15 Dec 2026 08:30:07 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Pierre.Gondois@arm.com>) id 1xdNvD-0007kg-IO
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 08:30:07 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdNvC-00EDk4-KY
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 09:30:06 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Pierre.Gondois@arm.com>)
 id 6b20fa89-2eae-0a2a0a5409dd-0a2a45079268-6
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 09:30:05 +0100
Received: from [40.107.130.44]
 (helo=MRWPR03CU001.outbound.protection.outlook.com)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Pierre.Gondois@arm.com>)
 id 6b20fa8d-b4ea-0a2a45070019-286b822c5195-3
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 09:30:05 +0100
Received: from GVZP280CA0013.SWEP280.PROD.OUTLOOK.COM (2603:10a6:150:272::17)
 by AM8PR08MB5618.eurprd08.prod.outlook.com (2603:10a6:20b:1d7::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 15 Dec
 2026 08:29:53 +0000
Received: from WA1PEPF00009B3B.eurprd05.prod.outlook.com
 (2603:10a6:150:272:cafe::9f) by GVZP280CA0013.outlook.office365.com
 (2603:10a6:150:272::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 08:29:53 +0000
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 WA1PEPF00009B3B.mail.protection.outlook.com (10.167.242.41) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Tue, 15 Dec 2026 08:29:52 +0000
Received: from BESPR08MB999898.eurprd08.prod.outlook.com
 (2603:10a6:b10:109::23) by AS4PR08MB7631.eurprd08.prod.outlook.com with HTTP
 via P2P; Tue, 15 Dec 2026 08:29:19 +0000
Received: from BESPR08MB999898.eurprd08.prod.outlook.com
 ([fe80::d62a:5300:bc89:9f62]) by BESPR08MB999898.eurprd08.prod.outlook.com
 ([fe80::d62a:5300:bc89:9f62%6]) with mapi id 15.21.0709.005; Tue, 15 Dec 2026
 08:29:19 +0000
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
 b=E6HpFgANq0DarcCxSFwtFj4brHKPYnYxX4HfTOHYG9EPQKTtAqOujvt2HhMippS2KkaSECX71RDzwS81l8tMZfWoTEMhAV7qYV3AcCzH0/JUvdmua7YqMgMKevZLOXCO6ju3I/TAQ6UKE57NESMbhlLY2EVgYCrDxECt7RPTj5O892wsHWcvxTp6JV1L/YotpiKyS/lws2R92M10I6CLvZ9Nfv7hM/mXhMVnPKT4/wxk0r/PyLz8EmqMOEzhDWC0WoXbnLkYBhJdWM3DpaPJauIPnvfAohuG64HUuG8SfU4RMl9vk9TTotkoRdaieWaTgtqI0Lx5zhBuggOZoIqJDA==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZpVV6Gf3AXj8UNFD9VxfBPM4r5HRcJQMRsf/ePqocdw=;
 b=bZ6nwiJIIxLgUDI5Oee9fH7CclxIRcks3fTp+IcAewIORc/iCkkpYIAu0zjRxIoBZW50mdf/wDbWAppOvs6Dkw5yLtoTESqQt8Tw3tqff/FDE/NWilXMRccBajKeg4Ae+0vTDUud5laf2IsB5tPsmTSwqQz/D6iosS9iqycUUiQU281k+3+YXhD69EPNkxFmdh0f2ZT4dW1rJng0+h7mq6ZwGmrYTcLESUldvp8UAwy4Zr6b2ARxUsT9SSDRQYyDjC8+DwkNDRe+RFyEJ9k0H9j2xovP6WvF14YuU7FFY06JxgU10b46ImqbcPq3hMqXrgKqE7uGuR86ZI6NpX6IFw==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=vates.tech smtp.mailfrom=arm.com; dmarc=pass
 (p=none sp=none pct=100) action=none header.from=arm.com; dkim=pass
 (signature was verified) header.d=arm.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=arm.com] dkim=[1,1,header.d=arm.com]
 dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZpVV6Gf3AXj8UNFD9VxfBPM4r5HRcJQMRsf/ePqocdw=;
 b=hkcKbcFDhsUaqjoQMB3uM4tAObG43pTZBpmKkccw9K3SP4s2oaP8Am9LyS79KNw8TpeZVsVJcIsAkUfguzVreHoLFmjjk4jv8Bq4EjIHvujIWrHL4birGSlxMKjHPQhP/O3pwj8cd7nTSTcEyrQlijMh/22+DCGnZzLO4yTcHQI=
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com; dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=T6L6B37RlT6nr1Td5jQwfkvMMlENVwDolmkzsTA7JODSMWkXzoTXBqC9N7eN+OZH0WW0tWdCbewi+NWecx5hZCuf+tcCKLglWQDq6N0CypVyT2+SxAZ2iA/Sk+YcQD3eUndiUt7iFrqfTHryCgVpPQEhty3l9bmABoSMsB6ioaGoxtQtsNGXZPzGDTSC5xSD65Yreb19S4j3fJOalNRMLzOL826RA4glzHegnfQO6ikDM6HeS8ZkRd0BDideMMeNVM3CcVtVlisKGaDT4PiPp7yM4sIyKs5eXd3EkCQ0lKY0rAsBzrMqEY/UEqv5zS+o0fAOCEuV7m7/g9wXnlqhFA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZpVV6Gf3AXj8UNFD9VxfBPM4r5HRcJQMRsf/ePqocdw=;
 b=WWLVpiL7edVS6WZ2DHasfVLPHhB2PDUbtsoUWIJooMYtv0IuHywu1q9SLRxzSLqJvQ/eeeGKMHCYqWvZUK2fXvgV7kH04G1vF9gdxHy/v5VEEoaXQb3sJ4Zobu9RxWllYKuKiaiO14yjo4F+ZVwxwQqisE2r7RqbHD8mUOCVnKofaW5fuqBoaQvnSz2cf7FaKxWCJDX2Dmf5L/zRk3bdysxx4HlKJsn02FEw0tedndBYcuXEbMX1jo1Ix3bB7la5HMbfgnjgVOuYh4CWAXoKDBAkVrQg3WfPNFuX1KvSg2LxyONch7XeZr1sPZpT4yMT1IY50EiQp1wqrFXSjcojHw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZpVV6Gf3AXj8UNFD9VxfBPM4r5HRcJQMRsf/ePqocdw=;
 b=hkcKbcFDhsUaqjoQMB3uM4tAObG43pTZBpmKkccw9K3SP4s2oaP8Am9LyS79KNw8TpeZVsVJcIsAkUfguzVreHoLFmjjk4jv8Bq4EjIHvujIWrHL4birGSlxMKjHPQhP/O3pwj8cd7nTSTcEyrQlijMh/22+DCGnZzLO4yTcHQI=
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
Message-ID: <ab3426fd-ea6a-452f-bcf3-1cd9a72d0de8@arm.com>
Date: Tue, 15 Dec 2026 09:29:18 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] xen/arm: efi: reset bootinfo banks before retrying
 ExitBootServices()
To: Julian Vetter <julian.vetter@vates.tech>, xen-devel@lists.xenproject.org
Cc: Stefano Stabellini <sstabellini@kernel.org>, Julien Grall
 <julien@xen.org>, Bertrand Marquis <bertrand.marquis@arm.com>,
 Michal Orzel <michal.orzel@amd.com>,
 Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>,
 Anthony PERARD <anthony.perard@vates.tech>
References: <3d783a50-06bc-4c6b-815e-bd42ce5e54d1@arm.com>
 <1795596084.8631fc262581453bbf619ec5b2062170.1a211dde4c80000fa0@vates.tech>
Content-Language: en-US
From: Pierre Gondois <pierre.gondois@arm.com>
In-Reply-To: <1795596084.8631fc262581453bbf619ec5b2062170.1a211dde4c80000fa0@vates.tech>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: LO6P123CA0006.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:338::13) To BESPR08MB999898.eurprd08.prod.outlook.com
 (2603:10a6:b10:109::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic:
	BESPR08MB999898:EE_|AS4PR08MB7631:EE_|WA1PEPF00009B3B:EE_|AM8PR08MB5618:EE_
client-request-id: c493a595-c7ae-4f2b-a75d-084278ca7daa
request-id: 9957641b-1e3d-4f4b-eaa1-08df5a858382
X-MS-Office365-Filtering-Correlation-Id: 5409cf86-1f55-4685-61d2-08df5a859785
x-checkrecipientrouted: true
NoDisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|376014|1800799024|23010399003|366016|4143699003|11063799006|56012099006|22082099003|18002099003|10067099003|261022075727099003|261021121427099003|261028144727099003|261026140227099003|261026121527099003|261009223027099003|261102123227099003|261022105027099003;
X-Microsoft-Antispam-Message-Info-Original:
 +VTyUdCM095YK08VAals1uZPLdIQZE2K1zwFA3MvdYxBjqlnNuC7fJ2f5/7tJY8bOPOL3fGZOvp61Wb1dFrF2+1sHI4QrXMT97QN/EBFx5vp2TEY0JhI6P+vbIDNWvrsIM1XbGuXsxM875Cd5a3h9n7+9Fo23TblCxV+cCrrqEJuLd3XLGg/D0vhH1C9QhS1vJgemP1UZkFkwIx/TFqIMBuQTckP3eYN+VZcKH+xom3r+BqeoOb4P3L5Z51ngA/DWgJd2FrcZ+ypYGm6/wnxodxri2FN7Di4ao0W5GpJXl/atb+e7hIeOGSCBHuJr3uk+/92v6KfIcKdlbugl73dIxNCOSVfm5KlaQ2P4dRFn4mvAr+Gykg4WiQfn8NPkP1Xp0c2s4tznJKmP2y8rQnq+kALh6oj85XH3qc2rAzaBUQFEHsP1+SQ+ysOg3Wy/HHzGxGG3EB/e0n1dxYa6yqTIWWotoULqNAwPFIKdQrjMhWHiXtHzc+rSdve56Akmzh7WSZ3rCu3nn2383nZpfBEaNu+lhDOJ5QWmVz1RKALCkc8FVV9tv5BnJ8+aqPQnq8CXB53GNLK8o6Yyz5fomreR4K3wuG3q4niv8y6yPSFrem0wRGy5NH1pr2wH4p26KKaNYsFs1d36CtCm14iUwsj30sm27k/3Hale4yCZfUNdqM=
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(4143699003)(11063799006)(56012099006)(22082099003)(18002099003)(10067099003)(261022075727099003)(261021121427099003)(261028144727099003)(261026140227099003)(261026121527099003)(261009223027099003)(261102123227099003)(261022105027099003);DIR:OUT;SFP:1101;
X-Exchange-RoutingPolicyChecked:
 iRf0+VW38pb8InoyN0GySWiaaJrPCBi3a+MF5M5lfMp9r7yENp2DNNldEjpMeomT0yt6L2/AAOQ+0cedHPQ5O6QB2n3BZCAch7ELDWOrsN2ru6PY4s6CeG4qeNTgIpOuEkQSZFSOB05AXVMarhU2Z3wP283zRubSZc9eNqwG7GcpgQW2q0wx4BnoNkTIa7vKMY/HcdwYeAB/ZRdS/GRDMcQsdJ2goUdsP2yMYBRYCcMb5jtHtU1CU/3RAV4vOdMzCsPixcOVkes+8jph+roiNWic+UeBbXv13hWUnfgv61Y8OQ7tHp9w2Z21k7f+yB8FCtSOLbxlySQ4LXTNue8puA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS4PR08MB7631
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 WA1PEPF00009B3B.eurprd05.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	9957641b-1e3d-4f4b-eaa1-08df5a858382
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|14060799003|376014|82310400026|35042699022|22082099003|18002099003|261028144727099003|10067099003|261021121427099003|261026121527099003|261026140227099003|261022105027099003|261022075727099003|261009223027099003|261102123227099003|4143699003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	zNZvg7X4qGrZRmf/4gFTAZf44/XsPHWKqvh954Gkao7ojP/JUB9aF7DQmfJlcA8t0Gz8efa9JWHD5UeBUU9hDSZ8o1Z0tbCh67XZCROQ8iAs1sr6tafvfWs034szyrLYWFn9ezZ0ZuQf2elU89t8tlIzIZUKV7OHRMb/OZpBFs/qj7t8u+rHWipyjbCD4TxZJNaXewhrSjc1REptk1wgv3IpoQfhAQPvh84W+CfGQYdmMvbd/+9LM82HyT7ZlAxKGiCJety7fid2gj6YUK59dWgPXly8T0+X+4H0v2cL7RdhMMknPErZDUwFCLELuzohc2TSpMWSvtKIMd3UXf/r0YYzN1a8WsqS+PN3z2H77iWpZ3AD3BvFUKvxeAB7/Cm1POXjVKD1ELd2U2oXuiRf+mu9s2bgq97sNOHdiiIdej6Y/zopTGstc0zRuvmaNerYtaVPUJpo8n1XjSn05MSLJ+SGjSGN/SsyS0szKijiYqPSn4t5wAXdVi9b8FEssoAvD7w5EvbD8033KCu3M+e5F1ou2Ek2Vku0RJbVh67/Gan7Q1dNPKDzux6rWZ78VZ21zrElCWPvU/qlY677VuTi44W4GkBp42k7iKIl+aWsnoJpnSfUtiBCOoNdy65LIfxA5jScVFjX7QgZi3tnzsIgr2pF/zKkIUjv+LzZKCAW9NvUTB8ZeyTPlTDVW9Nowc0IwI/DM+0m/dffXsDUcp8h3Q==
X-Forefront-Antispam-Report:
	CIP:4.158.2.129;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:outbound-uk1.az.dlp.m.darktrace.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(14060799003)(376014)(82310400026)(35042699022)(22082099003)(18002099003)(261028144727099003)(10067099003)(261021121427099003)(261026121527099003)(261026140227099003)(261022105027099003)(261022075727099003)(261009223027099003)(261102123227099003)(4143699003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	HRoJnp9SQARCAX7us14pcFCBy72d7VevAn6Oqm678eTJS2T58lIe+5w30e5RQouVJIdKc+5uB0BzyDkbCyWoWXwlBg6KNj85/3xgOYVfZfbyuwWgJlLWAgPC9OUOdtfo/iO3UrIjIdrOLqY/bhjdGImb/oGCul4b4oKAmFYQGZPupiZuxB2ebaV3FfawLypPx9bZxYBXacv/d2AOeXl7S2duIBSRq4KC4DgXPW3ZX73B3GlNBkvvlYMxgeBN3mlMAVk2nYGy/TTaMxnDsgAiq+ZvvKVVPB87Dhx/31314Qm376QwbvvqC4AGESSCb7D021UjV6EawRcBQHi3SMOd7vk+Vp5B7kG0cshCpXpE0NehGGV7IyUfuuBnSVmgbHCNV5RafwHXqNkuzirtrwtJp7sYpCKMHozJwE2ReZfHPLuLrT7Z0nyq6+H6JEIDFNXj
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 08:29:52.7250
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 5409cf86-1f55-4685-61d2-08df5a859785
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d;Ip=[4.158.2.129];Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource:
	WA1PEPF00009B3B.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM8PR08MB5618
X-purgate-ID: tlsNG-ef75cf/1797323405-A5EC6AE4-FA24A861/0/0
X-purgate-type: clean
X-purgate-size: 2862
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thanks for the patch Julian.

To the maintainers/reviewers in CC, does this patch need additional 
approval ?

Regards,
Pierre

On 11/25/26 09:41, Julian Vetter wrote:
> efi_exit_boot() retries ExitBootServices() once if the first call fail.
> But each pass calls efi_arch_process_memory_map(), which on Arm appends
> the memory regions to bootinfo_get_mem() (and bootinfo_get_acpi() with
> CONFIG_ACPI) without clearing what the previous pass added.
>
> After a retry every RAM bank is therefore registered twice, and
> populate_boot_allocator() hits a BUG in bootmem_region_add() on the
> overlapping ranges:
>
>    (XEN) RAM: 0000000040000000 - 000000004668ffff
>    (XEN) RAM: 0000000040000000 - 000000004668ffff
>    ...
>    (XEN) Xen BUG at common/page_alloc.c:308
>    (XEN)    [<...>] page_alloc.c#bootmem_region_add+0xd8/0xec (PC)
>    (XEN)    [<...>] init_boot_pages+0x44/0x1b0
>    (XEN)    [<...>] bootinfo.c#dt_unreserved_regions+0x70/0xac
>    (XEN)    [<...>] populate_boot_allocator+0x124/0x1c8
>    (XEN)    [<...>] setup_mm+0x60/0x84
>    (XEN)    [<...>] start_xen+0x118/0x988
>
> This is hit with edk2 since commit 12c5ded287 ("FatPkg: Clean any volume
> caches during exit boot services"), which flushes FAT volumes from an
> EFI_EVENT_GROUP_BEFORE_EXIT_BOOT_SERVICES handler and can change the
> memory map during the first ExitBootServices() call. It reproduces on
> QEMU virt with a Debian qemu-efi-aarch64 2026.08 package when xen.efi is
> started directly from the ESP.
>
> Reset the bank counters at the start of each pass so the bootinfo view
> is rebuilt from the current memory map. x86 already does the equivalent
> by resetting e820_raw.nr_map in efi_arch_process_memory_map().
>
> Reported-by: Pierre Gondois <pierre.gondois@arm.com>
> Suggested-by: Pierre Gondois <pierre.gondois@arm.com>
> Signed-off-by: Julian Vetter <julian.vetter@vates.tech>
> ---
>   xen/arch/arm/efi/efi-boot.h | 10 ++++++++++
>   1 file changed, 10 insertions(+)
>
> diff --git a/xen/arch/arm/efi/efi-boot.h b/xen/arch/arm/efi/efi-boot.h
> index 069cc68b0a..44ebc9fbba 100644
> --- a/xen/arch/arm/efi/efi-boot.h
> +++ b/xen/arch/arm/efi/efi-boot.h
> @@ -197,6 +197,16 @@ static EFI_STATUS __init efi_process_memory_map_bootinfo(void *map,
>   {
>       int Index;
>   
> +    /*
> +     * efi_exit_boot() may retry after EFI_INVALID_PARAMETER from
> +     * ExitBootServices(). Rebuild the bootinfo view from scratch on each
> +     * pass so later boot allocator population doesn't see duplicate banks.
> +     */
> +    bootinfo_get_mem()->nr_banks = 0;
> +#ifdef CONFIG_ACPI
> +    bootinfo_get_acpi()->nr_banks = 0;
> +#endif
> +
>       for ( Index = 0; Index < (mmap_size / desc_size); Index++ )
>       {
>           EFI_MEMORY_DESCRIPTOR *desc_ptr = map + desc_size * Index;

