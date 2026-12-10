Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ABDB606A6A1
	for <xen-devel@archiver.kernel.org>; Thu, 10 Dec 2026 16:55:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=SVRdsE2I
Received: from list by lists.xenproject.org with outflank-mailman.1522521.1709671 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbhQO-0008LO-Jv; Thu, 10 Dec 2026 16:55:20 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1522521.1709671; Thu, 10 Dec 2026 16:55:20 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbhQO-0008LH-HM; Thu, 10 Dec 2026 16:55:20 +0000
Received: by outflank-mailman (input) for mailman id 1522521;
 Thu, 10 Dec 2026 16:55:19 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Roger.Pau@amd.com>) id 1xbhQN-00086x-2l
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 16:55:19 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbhQM-00Dl5G-Fp
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 17:55:18 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b1ad974-8faa-0a2a0a5109dd-0a2a450ab1dc-14
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 17:55:18 +0100
Received: from [52.101.46.52]
 (helo=CO1PR03CU002.outbound.protection.outlook.com)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b1ad972-f2d2-0a2a450a0019-34652e34796e-4
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 17:55:17 +0100
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13) by SA3PR12MB9131.namprd12.prod.outlook.com
 (2603:10b6:806:395::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 16:55:13 +0000
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9]) by SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9%6]) with mapi id 15.21.0688.011; Thu, 10 Dec 2026
 16:55:11 +0000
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
 b=tEY73KgbosCOveuDBnc51FulISXQ2+OBB0Hc0Fj4PUGgCftKClSwBHfB/bYlTe+/Nv90fyHyeOZv1IRjTEx3+2NNiEO8zJDhMH9wqW8wsgSFYkxN6YXaj+yWCT+/H9cXFUZNGEIgIUTI+q8VC2fDlGfexBE9gNaFeA71Yxm1B9565+nt9P4HB2B+LdOUI4qxUN17Q8tk+hshICn7TEL2N1xfERANQnfPgISGNh0LUUvfDaoH3ZUoJJO/Ap55/J7T2p5tYrzVzI4CAYj9m69/d/bkBjn8lOu+CcVal+D2CutHDZ5IXA5djxO/f/k6jDPGgDkb+MNK+EnW2CrluV4zFA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HwmA6BPI4ic+v7tDQIsZBcc/rR10bjeA0DH+I+5OxJw=;
 b=UqEFvQPYNBFJby0Jcv3IfYs1tyj/0q3qW+w8+8FB0w3FnkBzWrYmcyS97+WpaChnZz2QdLlSxRvaWDc4ALrYsmdGG9C2qp3+ProRr2zKwjSnorwjZdn0D3illzLs/3JKdkjUCzQu5zlcVzy1W2SU4KHcudUYz10hiRuqLdBABtztZr57fvnJskIT+P/8jwcFtfzj3RS3RmYTsBVHcWfuXsGIFt5s3wTU4GodedW35YS2FuRaY28s+U3EEVwtOmwB8drRnR78AdbLcfUublSA/Hjlv2jJaD93kcslZXvKM8zAontWGPfE5t5WLW4gfxWCh/3Ug1bWVezEU70nrVTfow==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HwmA6BPI4ic+v7tDQIsZBcc/rR10bjeA0DH+I+5OxJw=;
 b=SVRdsE2INksxxWsePfuTAIeQ5ahUvxCToRhRDcPTBEyUiFFK4C1pqCDOomWCbkK34EIPgrrQ1ur7BYZfGdQvVst2rKb1kbzcl/rkq5Mt8eHIawpwcS0BlPHpKotJKnhpbYiDlXjU+ZrB/b+HIusClBE5IshH9JuO4GtuwK1Dmcs=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
From: Roger Pau Monne <roger.pau@amd.com>
To: xen-devel@lists.xenproject.org
Cc: Roger Pau Monne <roger.pau@amd.com>
Subject: [PATCH 4/4] automation: exercise the p2m of a domU on the test boxes
Date: Thu, 10 Dec 2026 17:54:03 +0100
Message-ID: <20261210165403.49679-5-roger.pau@amd.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261210165403.49679-1-roger.pau@amd.com>
References: <20261210165403.49679-1-roger.pau@amd.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MA3P292CA0012.ESPP292.PROD.OUTLOOK.COM
 (2603:10a6:250:2c::16) To SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SAWPR12MB999315:EE_|SA3PR12MB9131:EE_
X-MS-Office365-Filtering-Correlation-Id: 58d23a83-e624-4790-0c02-08df56de5aa4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|376014|23010399003|18002099003|22082099003|10067099003|56012099006|261102123227099003|261026121527099003|261026140227099003|261028144727099003|261022105027099003|261021121427099003|261009221227099003|261009223327099003|261009221727099003|261009220027099003|11063799006|6133799003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	PE+SoUOXMwHXx5s+HIupGs0tSf4b+OpbhM9j28BCKKR0oELrBRu9yjR6iX8g8sYYQjAUOFh3YrLX2pG3YCiAI3zaTB89ofGFjGmlID1B2tywcYzstMrn36fSkLVYqklsQ51XAfoIp/SFKS8KI/74xAQOdhJUFiTNrv5Ee8h9YxIDH2oH9sgJDRyoAzq66icEpGNc9as+L1BHOofSQ+YG9c+VZpjRQIIRNvitCsqZYBO0oplWqUVcN1qe/mNsnrUTetupu99V+dmaC1TFxvV1itzbOX42gTjMop/w2nt1/2hBrtsL6k7CjiqwXV6uCPeosQVwRhCds06DN5m3dEVB2dUupT2QUE2olkPcnBzHwjR4D0raKh2Qa3/wxolT24dGP7jIMTyGO2wGgj4M4yKkw+FTQQLAkE8ck47XuEb3KWWauh7BO1dGC0x4ELwUn5n90wpB095bxHM6XXYUG8eJwhZ2Vs2liPYVarh5sdzPPnsj+4eM260TnTWpR86C1JqC4s5R9gIMb94VwT30yfIoNC0ynx1T9EaQhxRyl+vi4HlS9Xw5PfLwsEx1pr+ZBFRjwtzTbo4Z56KcY1pqatYZjFiofRYLqQ1/FxZDjBdCk7jrAulbBFtMVaUBgR/WQIcFz3x2j0yRCagldrkyYX5UAigIxPb86v/t2ZQ2gGissXk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SAWPR12MB999315.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261009221227099003)(261009223327099003)(261009221727099003)(261009220027099003)(11063799006)(6133799003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?2pf/JSNhACOuDh2sY9sY7ywS0VJMMTt2WDu7p6Ac7QRJd9tmVj83jFa+NorN?=
 =?us-ascii?Q?INh/jL+j2WOa72toEJIJCHQ1wtgZMAMnLRZo+epGGJDChCmiicrDqI8KKk0k?=
 =?us-ascii?Q?h78rNqGcOIktIY908CSI7MAakA7btuPyfcQqcmCyd5cP7N7JS70xaE2tFyon?=
 =?us-ascii?Q?T2+iKqsw3MQaXATopLzY4tyhpP2BeatuIDRpsXpc5iQSGd2vcAWy1rC9jmqF?=
 =?us-ascii?Q?QT+EH6EWwKcsl9ASqn2QfvKzzSp4rd1GLL5fO+3HBxrV82BOP5QhHHgMc8XJ?=
 =?us-ascii?Q?q7eJyvS+1acYFqA9yyQSLUcEdlgMuBSqlf2CF0aip/5MCh6hWoGZi6gMtJ7p?=
 =?us-ascii?Q?xw2DoCo880ar3ebl5w7lWdxoX24GCYbaNdN55ZNF8kSsI6jeB+Dyi+m8yO0u?=
 =?us-ascii?Q?0TYmNbsKanFpmd/MXpYHrMrizEx2hsOgABOR9hTPU+CNgm9gQ7abwPW8YwYB?=
 =?us-ascii?Q?iwuavQEpTnPZkR7XHaxwafMAfQ+FH8IxrdqCR7AtPNSXROZ1DzunKSvLP6Oz?=
 =?us-ascii?Q?EYCEpfpRfqrvGBlTmojHtgg2WnepaT3jyUkx4ND0RJQocbLuTzVxt0yAy+Su?=
 =?us-ascii?Q?2wd8TNjkPkbjTQ1w5Aw0tdeCWfDORVrkETB7AviwnSv0aFZpsIA8J3hBjDUw?=
 =?us-ascii?Q?LM+oZIaQb3PV+c+WT9oMckfPRjbB+39CYTDZF1Ztw4O6Anb/2r/YIyvcH4L2?=
 =?us-ascii?Q?UIKMhF/lYYDbl1THiEnu8Orb1d+J5nsNBJicDAm/7V/ibNJzzWms+ljmjG1z?=
 =?us-ascii?Q?4BU8Bp1kOgiuQdhWPwhyV9tX1mmSPLSQonOE+644KrY/b0I8pBMNLpnE2KNh?=
 =?us-ascii?Q?MBYMmLUKdX2aWdzyEXArrVZ5mh3/LHO1+i83Gz+mLGn2ZNWWasJuhtuAjxup?=
 =?us-ascii?Q?eeS62XsYyOUF99OC3wHQl+AqkYpkCPuEf6/JUI68nVdS7PEWIHXwkDOFPUbq?=
 =?us-ascii?Q?3pLTaqycE/UvO7OIKnzA6qVnbvQrOMkvCyZDREU3e0cgI7q7wKc7ApOz7xVR?=
 =?us-ascii?Q?UgPleo/QYfR5AuYuW3BUidTdHqeKIWYoErWhGUFtPjAjP1baEt5WgPNSbH1I?=
 =?us-ascii?Q?p18XslBirDmfa2rlgnYRjDDdahyasJ5uz21lt/RSz/+0svX3yUgAcTtpWkVs?=
 =?us-ascii?Q?5TY9fTIScJ2A85u574C/Iow8co+/r/XqIuSY/sgWeTID8nrLTOxIqX+gFic8?=
 =?us-ascii?Q?WK3ZfnKZyHUoHNWoy9IaNAa/nSFFm2hBMDDPs/bU+a4aAO6nZQojQ+E8+wAr?=
 =?us-ascii?Q?7Kam1XNThBt7eSWzV+ltpBYHjbB4upgJbWTTfhou5tVAJDj46ByzX0Fd1RAU?=
 =?us-ascii?Q?2AE5xhZm/416nCknZsWOfDCWBvoiDRy2Bmui0WZlJ0IBFlvX9NIZ+XbQuI7D?=
 =?us-ascii?Q?fEzMsahFMq1HB43vs90AHuQy+MNbe1K29TZWJ7plGw7b23b1IkTUhwTekX0/?=
 =?us-ascii?Q?TMo5Lx1m9eUYUMazHQy/u+dcDAONkuuFF3XVHPE7/kyG7hX4kPsPGALU+TZp?=
 =?us-ascii?Q?3G1VpUUn7gVkf2/oRf4ci1Vd2U738Q0GL+jaUseSTtRLiEziZY45e83MDzYn?=
 =?us-ascii?Q?ya6uayMGUUqWHcfY8wzGGDDViwYsE9Rso0xQ8cLc9SFO51OuulB6lIKKs3tI?=
 =?us-ascii?Q?MT3na3rtYyVVuseftC5w6M81FW13CjZ0FqDn5xk1TOZKRG13m9TalFVCp+ej?=
 =?us-ascii?Q?yG9qzswX6ClWfitnGXpWFavyBGCc6dmT2EKxNlg1jjUjcbZW?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 58d23a83-e624-4790-0c02-08df56de5aa4
X-MS-Exchange-CrossTenant-AuthSource: SAWPR12MB999315.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 16:55:11.5073
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: dxgnE9TK8lomm3bAYzNgsi1WuodgDtYoiKAB/gpvK3wScf3mIDolVFRCs0N6v7iJHJ3n2Q8TRzDWR4AALW9YcA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB9131
X-purgate-ID: tlsNG-4011c0/1796921718-583CCCFC-18892578/0/0
X-purgate-type: clean
X-purgate-size: 4979
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The hardware jobs boot PV, PVH and HVM domUs and pass devices through.
That covers the construction of a p2m, its faults and the IOMMU mappings.
It doesn't cover what changes the mappings afterwards: populate on demand,
ballooning, mem_access and log-dirty.  No domU runs with shadow paging
either.

Add two test variants, on both vendors:

 - hvm-shadow: an HVM domU with shadow paging.
 - p2m: a PVH domU populated on demand, which keeps writing to its memory.
   It is ballooned down and up, and checkpointed with xl save -c.  On VMX
   its writes are also monitored with xen-access for a while.  SVM has no
   mem_access.

Signed-off-by: Roger Pau Monne <roger.pau@amd.com>
---
 automation/gitlab-ci/test.yaml     | 32 ++++++++++++++
 automation/scripts/qubes-x86_64.sh | 71 ++++++++++++++++++++++++++++++
 2 files changed, 103 insertions(+)

diff --git a/automation/gitlab-ci/test.yaml b/automation/gitlab-ci/test.yaml
index 3385fcebce9..481d31690fa 100644
--- a/automation/gitlab-ci/test.yaml
+++ b/automation/gitlab-ci/test.yaml
@@ -285,6 +285,22 @@ adl-smoke-x86_64-dom0pvh-hvm-gcc-debug:
     - *x86_64-test-needs
     - alpine-3.24-x86_64-gcc-debug
 
+adl-smoke-x86_64-hvm-shadow-gcc-debug:
+  extends: .adl-x86_64
+  script:
+    - ./automation/scripts/qubes-x86_64.sh hvm-shadow 2>&1 | tee ${LOGFILE}
+  needs:
+    - *x86_64-test-needs
+    - alpine-3.24-x86_64-gcc-debug
+
+adl-p2m-x86_64-gcc-debug:
+  extends: .adl-x86_64
+  script:
+    - ./automation/scripts/qubes-x86_64.sh p2m 2>&1 | tee ${LOGFILE}
+  needs:
+    - *x86_64-test-needs
+    - alpine-3.24-x86_64-gcc-debug
+
 adl-suspend-x86_64-gcc-debug:
   extends: .adl-x86_64
   script:
@@ -527,6 +543,22 @@ zen3p-smoke-x86_64-dom0pvh-hvm-gcc-debug:
     - *x86_64-test-needs
     - alpine-3.24-x86_64-gcc-debug
 
+zen3p-smoke-x86_64-hvm-shadow-gcc-debug:
+  extends: .zen3p-x86_64
+  script:
+    - ./automation/scripts/qubes-x86_64.sh hvm-shadow 2>&1 | tee ${LOGFILE}
+  needs:
+    - *x86_64-test-needs
+    - alpine-3.24-x86_64-gcc-debug
+
+zen3p-p2m-x86_64-gcc-debug:
+  extends: .zen3p-x86_64
+  script:
+    - ./automation/scripts/qubes-x86_64.sh p2m 2>&1 | tee ${LOGFILE}
+  needs:
+    - *x86_64-test-needs
+    - alpine-3.24-x86_64-gcc-debug
+
 zen3p-pci-hvm-x86_64-gcc-debug:
   extends: .zen3p-x86_64
   script:
diff --git a/automation/scripts/qubes-x86_64.sh b/automation/scripts/qubes-x86_64.sh
index 580a1e86f1e..4103bb8ae18 100755
--- a/automation/scripts/qubes-x86_64.sh
+++ b/automation/scripts/qubes-x86_64.sh
@@ -12,6 +12,8 @@ set -ex -o pipefail
 #  - s3                  PV      S3 suspend/resume
 #  - tools-tests-pv      PV      Run tests from tools/tests/*
 #  - tools-tests-pvh     PVH     Run tests from tools/tests/*
+#  - hvm-shadow          PVH     HVM domU with shadow paging
+#  - p2m                 PVH     PVH domU: PoD, balloon, mem_access, log-dirty
 test_variant=$1
 
 ### defaults
@@ -56,6 +58,75 @@ echo \"${passed}\"
         fi
         ;;
 
+    ### test: hvm-shadow
+    "hvm-shadow")
+        passed="ping test passed"
+        domU_check="
+ifconfig eth0 192.168.0.2
+until ping -c 10 192.168.0.1; do
+    sleep 1
+done
+echo \"${passed}\"
+"
+        dom0_check="
+set +x
+until grep -q \"${passed}\" /var/log/xen/console/guest-domU.log; do
+    sleep 1
+done
+set -x
+echo \"${passed}\"
+"
+        extra_xen_opts="dom0=pvh"
+        domU_type="hvm"
+        domU_extra_config='hap = 0'
+        ;;
+
+    ### test: p2m
+    # A domU populated on demand that keeps writing to its memory.  It is
+    # ballooned down and up, monitored with xen-access (VMX only), and
+    # checkpointed.  Wait for its userspace first: the kernel balloons at
+    # boot from an initcall, which can't be frozen for the suspend.
+    "p2m")
+        passed="p2m test passed"
+        timeout=300
+        domU_check="
+ifconfig eth0 192.168.0.2
+echo domU started
+while :; do
+    dd if=/dev/zero of=/dev/shm/churn bs=1M count=128 2>/dev/null
+    rm -f /dev/shm/churn
+done &
+until ping -c 10 192.168.0.1; do
+    sleep 1
+done
+echo domU ping passed
+"
+        dom0_check="
+until grep -q 'domU started' /var/log/xen/console/guest-domU.log; do
+    sleep 1
+done
+set -x
+domid=\$(xl domid domU)
+xl mem-set domU 384 || exit 1
+sleep 10
+xl mem-set domU 768 || exit 1
+sleep 10
+# mem_access is VMX-only.
+if xl dmesg | grep -q 'HVM: VMX enabled'; then
+    timeout 20 xen-access \$domid write || [ \$? = 124 ] || exit 1
+fi
+# Only the checkpoint matters: discard the stream.
+xl save -c domU /dev/null || exit 1
+xl list
+until grep -q 'domU ping passed' /var/log/xen/console/guest-domU.log; do
+    sleep 1
+done
+echo \"${passed}\"
+"
+        extra_xen_opts="dom0=pvh"
+        domU_extra_config='maxmem = 1024'
+        ;;
+
     ### test: S3
     "s3")
         passed="suspend test passed"
-- 
2.47.3


