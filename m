Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81C4A60A260A
	for <xen-devel@archiver.kernel.org>; Mon, 21 Dec 2026 13:36:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=dWNKtDj2
Received: from list by lists.xenproject.org with outflank-mailman.1544130.1719478 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfdYN-00051t-1X; Mon, 21 Dec 2026 13:35:51 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1544130.1719478; Mon, 21 Dec 2026 13:35:50 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfdYM-00051m-Ud; Mon, 21 Dec 2026 13:35:50 +0000
Received: by outflank-mailman (input) for mailman id 1544130;
 Mon, 21 Dec 2026 13:35:50 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Roger.Pau@amd.com>) id 1xfdYL-00051g-NJ
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 13:35:50 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfdYK-00H5c9-Vk
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 14:35:48 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b292b25-e002-0a2a0a5209dd-0a2a4502aaf2-42
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 14:35:48 +0100
Received: from [40.93.201.55]
 (helo=CY3PR05CU001.outbound.protection.outlook.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b292b32-4900-0a2a45020019-285dc9371a39-3
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 14:35:48 +0100
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13) by SJ2PR12MB7821.namprd12.prod.outlook.com
 (2603:10b6:a03:4d2::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.12; Mon, 21 Dec
 2026 13:35:43 +0000
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9]) by SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9%6]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 13:35:43 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=amd.com header.i="@amd.com" header.h="From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck"
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=b2SXWTcZ6TnY8DW1JsnXAkMorm0mB7CHHLVH4ZaiwUW/YDEV1S32mKT1e8imv9JSTcymXCAZZ82r/NPZw7W7+/1mv19hKwqWDtxYNiygQhRx15mutfhxYuP7ucM7NWQfsBRS/zRAkgh3gvdmaRxqb0DrJTnoHvPLBw4kArPMawHw6iP4RCWCIIxHV40bImNbH1N+eRXLtjRcU7VI9qofB+evv0/wUs9HcAovTqVUv0fXjFBcob2rNJ/Lretu4UD04ZDFDvy56T/MQvu8tl68WsnbqZ51PQMqcSN2VkCUyYDQtfG5KHvHr1oUZUSUEX0NGo3nYMgzWDQbVQvk+qaG7A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=86qfiMuJ1qgUliX9tONIrSY+B13+hw5M1lcnEu7gY6U=;
 b=ZEM/AKNjQIMRx2MOKhU7Ob25rMQeWyArPMXwmwHVCLvkys2u8EeNjJjAaiOzlqy/LOBzshx1i6Dkvjnu5uOZkgxvBF+K2WmlgQD8AJ2d8/yoUtL+QVz8LKv6HyzIwWODm7pcJpDLk+Ym4PgflYISeslL1e8QvyvyYm8t1eLq06OPtwdbTpBt5vkqbggAod10pkddTgsi3ivn0DTZa+sXtXLwBFYPV/21EEFOBXb819DxM3EyczQFVhyU4Cl5StfXeaWTp9fRxzlbrGiQy+nYlS7qRgGtmCarHhe32WsRTh+63YmpDNE6SPVrIs9TUFVR3DHVB5u9UuKcOmht8/cU/Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=86qfiMuJ1qgUliX9tONIrSY+B13+hw5M1lcnEu7gY6U=;
 b=dWNKtDj2UwAkQNjQWUym5zYrnmX6VSKRtIE2gA93OrvqEOm5na3J6FOOtbZ3/YUckNzVeFUcgfYv9g08aaiANtPZJd+PvsZH6ZPoisD/35187YcNsgbW+pv69x4Ly6s2AfSRqnDRx0kn0PFCEzVvZ/VzOP+gpR1VcY315Ix+QXI=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
From: Roger Pau Monne <roger.pau@amd.com>
To: xen-devel@lists.xenproject.org
Cc: alejandro.garciavallejo@amd.com,
	Roger Pau Monne <roger.pau@amd.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Anthony PERARD <anthony.perard@vates.tech>,
	Michal Orzel <michal.orzel@amd.com>,
	Jan Beulich <jan@xenproject.org>,
	Julien Grall <julien@xen.org>,
	Stefano Stabellini <sstabellini@kernel.org>
Subject: [PATCH v4 0/4] xen/rcu: rework the RCU logic
Date: Mon, 21 Dec 2026 14:34:36 +0100
Message-ID: <cover.1797859711.git.roger.pau@amd.com>
X-Mailer: git-send-email 2.56.1
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MR1P264CA0169.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:501:55::17) To SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SAWPR12MB999315:EE_|SJ2PR12MB7821:EE_
X-MS-Office365-Filtering-Correlation-Id: 0973472d-af0a-4fd5-f1ac-08df5f674fc5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|376014|366016|1800799024|261021123027099003|261009223027099003|261021121427099003|10067099003|260925021311599003|260925022911599003|260925021911599003|261022075727099003|261022105027099003|261026140227099003|261026121527099003|261028144727099003|261102123227099003|11063799006|56012099006|18002099003;
X-Microsoft-Antispam-Message-Info:
	LDqGW+r96cnUb1MV03qkcx77gIMmWjrn03gWGKbWVgGI9Wr34oRQGAyfCrHllNgCkDVULj97ciq6uF9A3CWlEWksZ65iIYsS/bL6uhcMNmitJ4/s63gTxvF3W+7qvYpsnir/kRbacZaEGMDeywMwSsAGYKBmSYgFRpkilaeCqLM8WSeoo7KYglMa70J5b3cHVUGrnEgOOmZGc1nTGry0V7Gozee0m+YNCBqtv2BKRgpJn217uioJM5nQ4nxTBWEU87mi19WtEqA+tiY0Eqgn6UY/AAZp9FaVzMuSfcziMy/GXdbX1G6xlThEyYIOk4BBRbfpe6JXvztPtL9tR2F3LfMWRE+mrZ1RbGLnFO75eXFZVYPhWbHh6zeSDDYO1aBY706iToL4KTxD4WuZdF86GWwykkO7dKTXCCPraiqvxbR4Ol4qzx1i2BCAZ7+c5JAzgFY7mFlL2i6nbWUE1ruhZFRNY7hIiCP6qXDed+yXyyQ/7xMvDgGXdd8IxjZ1FMZ4ggvZ4lW4BCyovgyOKbtH3ZorYDv7a3kC1VxFevfXjTKFX89VCYtHrNQpfTI/yFzbcYdqXVlsZ9i0842e6kW41wM9adQDh70ic7yKxMA0pQgG2pyuOGKWiyK4qfSP5DHw
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SAWPR12MB999315.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(366016)(1800799024)(261021123027099003)(261009223027099003)(261021121427099003)(10067099003)(260925021311599003)(260925022911599003)(260925021911599003)(261022075727099003)(261022105027099003)(261026140227099003)(261026121527099003)(261028144727099003)(261102123227099003)(11063799006)(56012099006)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?bnI4Mm1MYWJSMWt3Y3J6SVA3dWVoVTFuRGlJSlUwaS85dHBBZXBmd1NveGJP?=
 =?utf-8?B?M2FDUzFnQm5PUm9oWVA1QmQ5SGE3SitVbmtvNFdramd0eHJIL1l3ZkRUZ05h?=
 =?utf-8?B?WXdsOWVIM0pLU2NiSTFoeEcvc2VsSUZPdmZ0ckJveGRQUGJVQkNFcDMvQmhW?=
 =?utf-8?B?a0F0anJyaHgxRGQxbnFGSnMrSDRSV0dIWWc0RnBxMXE2RC9QRkI2YlVYdGJp?=
 =?utf-8?B?RjI2bFQ2TnVHYVlpK045VEhMbTBJQWxwYzJ2aGw2clFUT1BIOWR3T2N2WlAr?=
 =?utf-8?B?eHFDRjVOaWJJcW0rbW14RnFKRnZHU0Z0alc4Mkc3bEdKeG5UM3dwQzh3MHlv?=
 =?utf-8?B?V2E5aDl5S1dSRTFpeFNMSm1yQy9xMitaYlQ4NFQ3MmR4K1lpM0gxUUxFSktZ?=
 =?utf-8?B?T3hRUXlVZFBDUmlIVnJsZjlXR2R0RnhxbkNTYS8rOTB2RzRFWEZ5YmlYUEd6?=
 =?utf-8?B?ZUY3RFZxNEZrWURNS0pEUVRXL1lWUDdHcS9Cc3AxTWdUZUNHejdQdWx3V21T?=
 =?utf-8?B?bUtYWStjV2lwNkd1akNBV1RPNjVyODZTSGwwRTBBTnBiZUg1TUl2Rkk1Q0lJ?=
 =?utf-8?B?Y0ZCOFBQcjN5UkVhWFZKZVNCUVJtNGJEWWdiK1dPbHBncXNCTkl2T2FubzRw?=
 =?utf-8?B?WXlNWE5zaUwxQXVhSlRGZWlJcFlBVTU5L0pJbXF6bXE0bFZQUHkzRGFnM0Y0?=
 =?utf-8?B?Y2NwRVE2MEJsa0xGL01aL3kzaDlqWXZFZjJBQXArZStkL1FDKzQ1U2wzaTRy?=
 =?utf-8?B?Z3h1TFZsVFJQdGV6M0ZjM3o0QWZBZnd4d3lVQURDTDN0RDU2SGVxNjhpVHpQ?=
 =?utf-8?B?bmRUOUUwM2g2Mi9tUDVQUFNVMWtrUTgwZ01BMEE0TGxYOXR4aUdrVjlwN0V5?=
 =?utf-8?B?NTh4Nzd4R0VGVkdwTFFXR1paNHljWEJpTEJZSks3dzMwd2pEWmdKcml0V1Vo?=
 =?utf-8?B?RzVGVVlnWEh2R0Nsbkw4T3NwQzRjV2ZDaVBKTkJZcHczZ2RKMTZFNU9kWE1I?=
 =?utf-8?B?RkRJd0lXVFY5bFpLN3VwKzl2ZDZlNWJrbHVEbXRUamxOSDAzRjBxVE1UN2xa?=
 =?utf-8?B?ditVQWpoRmJwU1hVeFFhMDB2YVNPUmNXcHZ4SUZGU2VMSnRpbXVseUs5Q1hM?=
 =?utf-8?B?dnhVSjY1cm1KVDVPY21DemNWT05ZUVlHQWlIaHFIWGlwNU5TaTRHbkJFcHoy?=
 =?utf-8?B?Y2VUc01uWGNjSnBBYWxnSmRFM01KdnZEYklBOS9TUU5JRjl6cUpNYUxZQkx3?=
 =?utf-8?B?cFplYU9VSlU2SzEvVEx5Yi9rYXBRK0ttSzBoQlMyRUJIN0E2blUwM2Z0QlVz?=
 =?utf-8?B?Z0dnejFmenZldGdMczVIcHlGZXpoTjUxekhuTzJPMHM2V2E1V2I0cW1kTmFa?=
 =?utf-8?B?QS9NQzFqTG9FemZqaTRrcklVSEtYNzI1cGdYN2Zic1VUMXd2OW5qcE13b0Zx?=
 =?utf-8?B?V3M5c01WY2pqLytvb2txS2hJVFZ3NWM4VTVlalgrbGpEZTBEYmp0SzJBZHVt?=
 =?utf-8?B?YzNtcVJSRTZZbmlReER6Rk8yQzRWOXV5Nk1abFYrek01dS9GdkdVYVF4c0lu?=
 =?utf-8?B?UWh2bllydDFLTnMwL0NVYUpOMGk2dVhGWnFDaWplSGVCbkVKeVRmRjQvNFNi?=
 =?utf-8?B?SEJwYUhkbWlSeDhDZ091Yng4WlRjUjBVL2pLQzZGdjRicEVManRBSHVFS1Vn?=
 =?utf-8?B?WjR5YXpUKzhkV3B3TEcxZlJzbHArK1JVZ0Q5VXd2aUtDUXArWDEvNURvN0d2?=
 =?utf-8?B?bFF2eXVJb2xsR1lDbldEVXNRRGNiZmJWUXNWRmJuSllNMUk1OVhFQUZxSTA2?=
 =?utf-8?B?eHpiLzYvdWovdnZqenpmUWlzZkpOS2tIVWd3RyttaFNsY1N5di9kak44aGVW?=
 =?utf-8?B?UUhDM1FLWnRIQnR4ODF1WlRSTU5JR2JkQXlrU3ZqaGx0bzE1WmN5SmFZYUZ2?=
 =?utf-8?B?VHBPMTlsb3A5enFWU2VDYnVudUR2U2ErRUhubmd4U1ErdmNLbXdYTTAzRm9T?=
 =?utf-8?B?SFA0Nzl2dmxENU5SeVBhcXlERzFTVTBjZVVKOERqRXBiYnljRitIYkRPM3Vv?=
 =?utf-8?B?QWo0Smk3bE9TNnRIa1U1Mi85SlpvblBXaFdab3ZvTXBjUngvQlJvMnV1RUZr?=
 =?utf-8?B?bWVKc1Uya2Q1OUhrZU52SW1BQXFFOXNmL2dudTlDZ2FoM2NEb0tML2Ixbmwz?=
 =?utf-8?B?Y1Rlb2FiK2VMM2hhWDlpdlRLLzR1ZFlHUnd5QU5xVDlOT2FLU0cvQS9UTWZH?=
 =?utf-8?B?MDJnUFpnRXNHRmdYaUJsbGRSNnBkY1RQNlJhd0lvZ2NWZEVSTjB4d2dCdWpk?=
 =?utf-8?Q?tBdUvS410bhtG35YqQ?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0973472d-af0a-4fd5-f1ac-08df5f674fc5
X-MS-Exchange-CrossTenant-AuthSource: SAWPR12MB999315.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 13:35:43.6443
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: JY0Vl4pKlRs65BUd1OjKT204ZvlPGyO07n1/PCO2Amwxf75qGHMvNihM595+Tdm+7nNUylY3aqoMueKEZPfPlg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB7821
X-purgate-ID: tlsNG-720697/1797860148-F89276C6-D58A2026/0/0
X-purgate-type: clean
X-purgate-size: 1286
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

Following series aims to solve two problems we have observed with the
RCU subsystem, complete details on patch 2.

The series is basically a re-write (and IMO simplification) of the RCU
logic, patch 2 containing most of the newly introduced logic.  Patch 3
moves the code of rcu_quiesce_{disable,enable}() unchanged into
rcu_read_{lock,unlock}().  Patch 4 removes the references to grace
periods left in comments and documentation.

This "simplification" is only possible after the introduction of
rcu_read_{lock,unlock}() helpers that identify RCU critical sections.

The changes since v3 are listed in each patch.

v3: https://lore.kernel.org/xen-devel/cover.1797620983.git.roger.pau@amd.com/

Thanks, Roger.

Roger Pau Monne (4):
  xen/rcu: introduce the concept of RCU epoch
  xen/rcu: simplify RCU implementation
  xen/rcu: remove rcu_quiesce_{disable,enable}()
  xen/rcu: remove references to grace periods

 docs/misc/xen-command-line.pandoc |   5 +-
 xen/common/rcupdate.c             | 521 ++++++++++--------------------
 xen/common/softirq.c              |   4 +-
 xen/include/xen/rcupdate.h        |  52 +--
 4 files changed, 197 insertions(+), 385 deletions(-)


base-commit: abfac67ceddcd55ea2c6080e40fbdc77941f4fae
-- 
2.47.3


