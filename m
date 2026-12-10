Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2226D606A327
	for <xen-devel@archiver.kernel.org>; Thu, 10 Dec 2026 16:55:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=UIo6zxBk
Received: from list by lists.xenproject.org with outflank-mailman.1522519.1709653 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbhQK-0007so-1e; Thu, 10 Dec 2026 16:55:16 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1522519.1709653; Thu, 10 Dec 2026 16:55:16 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbhQJ-0007sh-Ur; Thu, 10 Dec 2026 16:55:15 +0000
Received: by outflank-mailman (input) for mailman id 1522519;
 Thu, 10 Dec 2026 16:55:14 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Roger.Pau@amd.com>) id 1xbhQI-0007jp-Ff
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 16:55:14 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbhQH-00Dl0c-Sb
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 17:55:13 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b1ad966-8faa-0a2a0a5109dd-0a2a4508873a-20
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 17:55:13 +0100
Received: from [52.101.46.30]
 (helo=CO1PR03CU002.outbound.protection.outlook.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b1ad96b-f659-0a2a45080019-34652e1e74a2-4
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 17:55:13 +0100
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13) by SA3PR12MB9131.namprd12.prod.outlook.com
 (2603:10b6:806:395::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 16:55:06 +0000
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9]) by SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9%6]) with mapi id 15.21.0688.011; Thu, 10 Dec 2026
 16:55:06 +0000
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
 b=EqzBT9F8+woNXi2nr5Kzmkl83kyck7pxOhQ5R+LLrDVgK1UXq8flo+QXJHrn7kf1RW28mFfIYLVCAHHRK/GsynYq2ddGbg18P4VKtuntVR/bm/Hvc6dcbN57SDcDRkvkLJ58csjFc91KK9tNvsXnoTOo+yinJ2RXcpes5MyDL37/+AZWXWwPSzJAlkkLghAlefWrEUgdTEeQn12aoDWExp7zSZ4U9MN9NX5qQuWYOgZUbgRXUv+6qeLdFKrgFLmmuJ8cVaQovKOEWozaolZKbkLmOODeu9beKMnIeD5ewgkrf7thBuPTuUQCN+1e7lcQeQog64HzA9bw77Y0XIN1Rg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=l8YAbE+nnUA07/lDB9fTN81q91cu+bRqLdyzgMHFN68=;
 b=m8IcPzHwV2vedO4nCuZH8FnwhsWiDrPPnnHvrVQ4bYbCTTg5XMKFRsahW9gMyG/YfeCnVYqHf2nDIVAiEyY0uGoL8OksC6Hzxc1/2KAVNJgWOoY4amrnrXNUA1bmm08phETesIZC1Wsh0grOqoEjqVpZhdImhKtfdmWvCkEssIYRCMCZFcAlTUMS/4NmKqPTbYSkEtdc6Uwy6761Fdphnl0Jad12A26iblXHxFJzUEq5BvowV6sShEnskYD55fNkG5RrT/oiON192AdgGn3Hl/XZMlGdyP+EYOSiE46r/INr++lTMn4K8+A7tBXjzcNhPAwZiUf9JdjOMrbnrl2Dzg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=l8YAbE+nnUA07/lDB9fTN81q91cu+bRqLdyzgMHFN68=;
 b=UIo6zxBkj2X0TCRzpouCuf3Yqx6xPO7crYLiNjCgJqYgeosZrYv6NhE+hCy1qmC0M9bM0GBlo5N0Jkmf4yZ6XJ09QsI/g7BJ2h8eWI5/8ABdP/WPbk8SW1H9WkSQN2jL2SH3Q40wi5Zy/CcIt2pTUzvQFPJ5rrSwDWr2B1YMjeA=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
From: Roger Pau Monne <roger.pau@amd.com>
To: xen-devel@lists.xenproject.org
Cc: Roger Pau Monne <roger.pau@amd.com>
Subject: [PATCH 2/4] automation: let the x86 XTF runs choose the CPU model QEMU emulates
Date: Thu, 10 Dec 2026 17:54:01 +0100
Message-ID: <20261210165403.49679-3-roger.pau@amd.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261210165403.49679-1-roger.pau@amd.com>
References: <20261210165403.49679-1-roger.pau@amd.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MAD0EPF000008EE.ESPP292.PROD.OUTLOOK.COM
 (2603:10b6:140::31b) To SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SAWPR12MB999315:EE_|SA3PR12MB9131:EE_
X-MS-Office365-Filtering-Correlation-Id: f68908a7-0694-4712-5122-08df56de57b3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|376014|23010399003|18002099003|22082099003|10067099003|56012099006|261102130727099003|261102123227099003|261026121527099003|261021121427099003|261021123027099003|11063799006|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	Mji5SXq/ppyDv4Ri6GBbluEnEPVO4kFgMQlcBBVp8QSLUtIngPUhvwprDnau0ACpTDnQ96eMQ1EjoDwVEtX1qhoJoeoyD9pDVT8X3JiqfIXyPyepuJx3SBg2Ped7iDqm5S3b0TJzH/kYVUFrmkVhkD9V0v3AX2u30EfwCF0canKIDjjp0aehoML+xO/QvDACwocmMiPOThP2+MP5jHGS6Mo7yiJinMfNHoV23o7QD8Tv4jRpdzYFcWOpAPJzY2m3fb0E5zBcOqcAsPVTnjPBvQH69dvoCXYAIxBeebdlTK/wpypU1/iui1SX3hUXHhyM8tUzZqaBIHcOB106p4NKPN+leQGr5wp5hAQpKbVlLTDlHdzVMfRHtt3dh3AZusTgA8giYejWSwNc2BpxBMyRD0rFAx0yvNnbESnQx1j8BoXjV2hc1qzj7KARdoZHi88MoJ8TuHrJ/i6OMF+gpRUZI0ICjshity/fH9esLNoMRgkxE0R3FI0UmsLyXn9yVdvdS6T3VyjBsBqjKIcFUu1BpYfcVVLs5HKzJl1jFdCpdgZDqsspuzaQlq44sVlqsOjuaGZsdVIPufoTv8S8sgw3dMcKTo54SGn0cgohcWkSOhQ1cLx/KyQIb77aY7a4n/Sz
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SAWPR12MB999315.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(18002099003)(22082099003)(10067099003)(56012099006)(261102130727099003)(261102123227099003)(261026121527099003)(261021121427099003)(261021123027099003)(11063799006)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?athXorReCH/vEVN11Ctir6dlj/YcTTUDZEZQOgFxvRuTJIlhsQ5GFWfDp4Op?=
 =?us-ascii?Q?YHkUIXJdSLZnmWbhcfc6l9VILloeROt1RQy/rBETTS8UWHlCvLUDXsOXPZqb?=
 =?us-ascii?Q?q2Ri5VSbamg3bufpziVxuwlqzxQDBldKbyZuSCwoWZFdl3U/wFV1bj/1EXyN?=
 =?us-ascii?Q?BWUceXRjgyJVi1Nucyymt5AEHthxYgviJM3TAys+d6kdqco9U0uWSUM9EsiW?=
 =?us-ascii?Q?rgOs+bXUwegfWK2WeoWZtTJsI7/GVMLCSprGe9M1J0vnWPR5xIF/HPMmA7yT?=
 =?us-ascii?Q?/ebh02UKa1suF3F83tAyCh6jc3ksMOIjlH86lPFWVNRRTUTsIoyFzePhv6H7?=
 =?us-ascii?Q?JKexbDi1UelsbK65e0yyxsDToOSXH0iROnYTzFugiuplxfL4lClhvt3h0EvO?=
 =?us-ascii?Q?vIh16W5V1UBFt/nSfsKCxAdoUM0wnzCTLNh0/4+7pJoWCnGYlQV1BMBOx5ES?=
 =?us-ascii?Q?p8Zmsl/bI7rF19T6DLGJuuXBrPewHouhmdvWj+S3jlXGIj86FbGQvxl2DgnT?=
 =?us-ascii?Q?NtSayHeXCRKTUO7vvll0Z6bMNG5XxOnGdN7bvXziIuH0TZJ8rDVBoVVlSw3d?=
 =?us-ascii?Q?prF1QeNFZVvOsW3ri/w7gH/rf0ODXiu5vJLsB7b4IBwGjGOiQO2qZoEmJwUP?=
 =?us-ascii?Q?LXCuS3V28r3lL/dT4n8jE+zPHj271KG25jVa8u5zPwFSUWcJln50xJn6czT3?=
 =?us-ascii?Q?htlCU0n2LyneWh8BFF7FeFYHtMqdpB3yNJukyYA9fXLtX1BJmtWE+FOF4lPM?=
 =?us-ascii?Q?qBfOeJNjt5R2cSYB8e6BK5sdS6gn0mnCEO9UTpFJCdwr+cGxgMw69ykf1b0l?=
 =?us-ascii?Q?rOWiH3Fmz86XzWNkYp/eOF/plktS34Jt+1Ti/SFF40RpPFbfdbdrVaO0ISv/?=
 =?us-ascii?Q?t4BOH/O/rCIzPwA6PZa+HJN6yWElsMmWyRKhsw0uKfEilHV3hVpKtoX7RncT?=
 =?us-ascii?Q?ee8+cuvO5uEC+JW+2LnDWIk9m5oCj+btSuP3KYWpxZsD4GNfFPGLAULpe6v4?=
 =?us-ascii?Q?BwAinn9fnFGAYcprA2XhJrg9rO8zecuAhUydn6SggoClrDL7RLAn4IROniy+?=
 =?us-ascii?Q?Yq2iA9eJvcgNYDAlDpGfg5SuxPTrwcTcki2FT4E0d4sXo8oNSEIvWsi/lADt?=
 =?us-ascii?Q?ycRQAOx0lLyY0rGWMQxoX2vJswDMus4xa0aE9hLCh3bRoM39VZ6r/lIELA2+?=
 =?us-ascii?Q?wgh9f1pULLU1BNVCkacQTq1uYSwV7jL8gjFmVn8V/eulE+iWkrFWfLxKUlFw?=
 =?us-ascii?Q?Mbc+LRdKs2WuQvRqoXfyj+VkuQL81mxAT/VjDE0eG8gMp6QJQ99HklF0Vjuw?=
 =?us-ascii?Q?YnR9mM9Wgx4Yj93vvETzzpwaKRjAVVE72UHMNoCCRObiHovHyXv2dUE/SRnf?=
 =?us-ascii?Q?PEA0sQtmvBkGTaB/GaehJfqIEAEin8AENi/YHksSdHX6ooAzXXp5VnZXlDZ2?=
 =?us-ascii?Q?wr9qjXDyQjSfV4D2IBMf8wW55ozItQYXpDKcjTEPOoW+c2tE7ca5w31NXpa6?=
 =?us-ascii?Q?ueCB3HIEytllmE0UQv4nhHf5BX+Gnr4Eb5fwdY1Z8ayzILZoV19E8LJgHpXA?=
 =?us-ascii?Q?Ui0QPp1Y82T3rsY9fQbpLwUfajcSZQSPIZWxy3UTdNnOn2jkWHPLJQ5k4Izc?=
 =?us-ascii?Q?rpUzkB/atFZo/sr7g9f3pz+FaymUreA/p6jD9Kj4AfTDHHKrgSGq7O9k+Rdu?=
 =?us-ascii?Q?5dKvHLW5c2F7kg/CUiIKOvQeIQflVzpcr2y75EeXpqmdXq0A?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f68908a7-0694-4712-5122-08df56de57b3
X-MS-Exchange-CrossTenant-AuthSource: SAWPR12MB999315.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 16:55:06.4687
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 72yh/N/sMBh+oB6VRpZ+ChO8iWeZhLojTh4NDPqRZmOY2GhvQOXQ9Fxq1wRnAQXRnxV+PnSkilU23/Amf7N9UQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB9131
X-purgate-ID: tlsNG-c1860d/1796921713-CDF4787B-E4393269/0/0
X-purgate-type: clean
X-purgate-size: 1471
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The default CPU model of QEMU has no nested paging, so the HVM tests run
with shadow paging.  Let a job select the model through XTF_QEMU_CPU.
"qemu64,+svm,+npt" gives the test NPT, which TCG emulates.

Signed-off-by: Roger Pau Monne <roger.pau@amd.com>
---
 automation/scripts/include/xtf-x86_64 | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/automation/scripts/include/xtf-x86_64 b/automation/scripts/include/xtf-x86_64
index 186f074bd8e..d4d42af4fce 100644
--- a/automation/scripts/include/xtf-x86_64
+++ b/automation/scripts/include/xtf-x86_64
@@ -10,6 +10,9 @@ function xtf_arch_prepare()
     export QEMU_PREFIX="${QEMU_PREFIX:-}"
     export XEN_BINARY="${XEN_BINARY:-${WORKDIR}/xen}"
     export XEN_CMDLINE="${XEN_CMDLINE:-loglvl=all noreboot console_timestamps=boot console=com1}"
+    # CPU model for QEMU.  The default one has no nested paging, so HVM
+    # tests use shadow paging.  "qemu64,+svm,+npt" gives them NPT.
+    export XTF_QEMU_CPU="${XTF_QEMU_CPU:-}"
     export XTF_SRC_BRANCH="${XTF_SRC_BRANCH:-master}"
     export XTF_SRC_URI="${XTF_SRC_URI:-https://xenbits.xen.org/git-http/xtf.git}"
     export XTF_SRC_VARIANTS="hvm64 pv64"
@@ -25,6 +28,7 @@ function xtf_arch_setup()
         -serial stdio \
         -m 2048 \
         -smp 2 \
+        ${XTF_QEMU_CPU:+-cpu ${XTF_QEMU_CPU}} \
         -kernel ${XEN_BINARY} \
         -initrd ${XTF_BINARY} \
         -append \"${XEN_CMDLINE}\" \
-- 
2.47.3


