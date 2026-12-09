Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3B9C606A31A
	for <xen-devel@archiver.kernel.org>; Wed,  9 Dec 2026 23:46:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=VbGn5Mxu
Received: from list by lists.xenproject.org with outflank-mailman.1520516.1708237 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbRLu-0005a5-4V; Wed, 09 Dec 2026 23:45:38 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1520516.1708237; Wed, 09 Dec 2026 23:45:38 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbRLu-0005Zy-1Y; Wed, 09 Dec 2026 23:45:38 +0000
Received: by outflank-mailman (input) for mailman id 1520516;
 Wed, 09 Dec 2026 23:45:36 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <stefano.stabellini@amd.com>) id 1xbRLr-0005ZX-P6
 for xen-devel@lists.xenproject.org; Wed, 09 Dec 2026 23:45:36 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbRLq-00B6Yf-SW
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 00:45:34 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <stefano.stabellini@amd.com>)
 id 6b19e805-2eae-0a2a0a5409dd-0a2a4509cb6a-36
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 00:45:34 +0100
Received: from [52.101.85.40]
 (helo=BYAPR05CU005.outbound.protection.outlook.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <stefano.stabellini@amd.com>)
 id 6b19e81c-be1a-0a2a45090019-346555285ee6-3
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 00:45:34 +0100
Received: from MN2PR12CA0013.namprd12.prod.outlook.com (2603:10b6:208:a8::30)
 by CH3PR12MB7689.namprd12.prod.outlook.com (2603:10b6:610:14d::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 23:45:28 +0000
Received: from BN2PEPF0000A893.namprd04.prod.outlook.com
 (2603:10b6:208:a8:cafe::29) by MN2PR12CA0013.outlook.office365.com
 (2603:10b6:208:a8::30) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 23:45:28 +0000
Received: from satlexmb07.amd.com (165.204.84.17) by
 BN2PEPF0000A893.mail.protection.outlook.com (10.167.248.185) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 23:45:28 +0000
Received: from satlexmb10.amd.com (10.181.42.219) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 17:45:28 -0600
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 17:45:27 -0600
Received: from amd.com (10.180.168.240) by satlexmb07.amd.com (10.181.42.216)
 with Microsoft SMTP Server id 15.2.2562.57 via Frontend Transport;
 Wed, 9 Dec 2026 17:45:26 -0600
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
 b=VI6qMJ/F31qvYnmAkkdgRe6ziDNxG0hfFonxwlQUk7z5mugjpDLDG2mGOioGd9r1QaKx+QaXms+vXFmPKMwRTyS80ZThZTFD9Sh9lLIhzKUH5ebHk7U7oCMQoFkYrdmah/I2g4yFY3IeCYNwK9pfm9MYinswWcTz1U6VXKv5v4hRwn3Wl7vKTXCbL1BZLBS8NXni1Z7cGv1PS4Zk8xH74alKHMqklOwYx7J4fbrfet+txLserr3Elrvk3iMZw4CVZHhsGHyGsFvCNWIbmuqFta7W+jN8iLyOTTILU1nWRFQGBWyT/Do9z/mWmhxtbkVqRtbK3C3RtzPD06cDuWdCAA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zx2qtNEuKJbrqzR8K00zoLOpTF84TR6dThJ3ykoGIMU=;
 b=XoB8v56KyIewA7U6sF9VBpCkXQ7WKFWZbxlsF6htyzZ2SwXZ2RfCSdUHD973CDxxR2/AyT4U39NiMb+/2p+zk/R4WKI9EMpOFILwisXxDjN1ketSDF8EjWGm6IkGmG7+WbfaHYOPuJnzF8nOFkTSsds2CEU+Z9T2Tydq9uuRUk12VLPowUMEWANHFUE2RzM478UZFndvRz5OQ5AaiY22lMMDxdp4OSPO4+pQHTcLRAfJDIGeuoHv58QyVolejSqYEBbrVXxOlLTPFc7RuuSCmyi0ac68KD63YBNtPT+RH7jzBb7af6RbUcTXYysuBwlRRQlChgjHCRM/6peXoLqLDw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.xenproject.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zx2qtNEuKJbrqzR8K00zoLOpTF84TR6dThJ3ykoGIMU=;
 b=VbGn5MxuXp2yumZUSUQsK1jbj8FpNpwtYivdSGkUMsCnJifc3k5mjk0cghyeDjZGa49tDpsPNNDNcBDCcV7uoiUnJty5ZpeRoWXtdOGeEzKhBHp9u8nRlk3dc/nUz9egb2LLCwETZ/KOk7oHmREf8y8E8Ez2i5tDki5bWhST7zI=
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
From: Stefano Stabellini <stefano.stabellini@amd.com>
To: <xen-devel@lists.xenproject.org>
CC: <stefano.stabellini@amd.com>, <andrew.cooper3@citrix.com>,
	<anthony.perard@vates.tech>, <michal.orzel@amd.com>, <jbeulich@suse.com>,
	<julien@xen.org>, <roger.pau@citrix.com>
Subject: [PATCH] docs: drop the Assisted-by: tag
Date: Wed, 9 Dec 2026 15:45:25 -0800
Message-ID: <20261209234525.1518081-1-stefano.stabellini@amd.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN2PEPF0000A893:EE_|CH3PR12MB7689:EE_
X-MS-Office365-Filtering-Correlation-Id: f7cceddf-a491-4843-726b-08df564e8133
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|376014|36860700016|1800799024|82310400026|261022105027099003|261026140227099003|10067099003|260925021311599003|260925021911599003|261021123027099003|56012099006|260925022911599003|261028144727099003|261102123227099003|261009223027099003|261026121527099003|261021121427099003|261022075727099003|18002099003|11063799006|5023799004|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	cBEVLE7tU3xMoYYYaKUVyzyxsXf+KarC2+MpI8rOOO2uVOfvSDKxlR1qtOEgXTsq9lCKxT5QzykkhEk+hMp5lTw38MIx56C6AP0QaYF/+7kcx+4UXTmpthrOFtoO1JT0sXX2sbsYx9BZw0AI/3RvGMaUjFDutubTOXwl3x2Zu2mNtPKHRohPM1y3T/ppxBmHbgLhm9far44f06m6J9xtfd2PDJerqBLIFAhoxep4aIT5DoWZhkvpkdgpR4WEDAl5wRSppSdmFYLzRVNC2dtNydvASUuKgmApnSSU4lJQtQNbgMhzKjM8c2hffxr3hD5mwZCSUwcBlsWaHChEHQmNySDI9QDcoZYIDssvTmh+ObKwgxWrOUeFGGtp3wmKsBK7zUCIejPovDt+kOgmfVL99ij/3RKCpVrKyS+x3dsXRuwp02lxDYOGMDfYylaj9jRcgaW4+IJ1eiUhMO1QJgC7VuDHjRnccXfRmMfAl8eRM+ERMHeFhK6JSshI/PMiEDHlPyS3pp1vc5B7/InykyaofvUx9ZvePhRrs0pZh7SxOqLVsFONgWQB5AmbBRq/dqzRToR/1iP0on1pk11IvPXkElY5xMMRtXLC8sZhX415A5hrN3SA5Ry7pQoaII1vl3YX36QMTi0D42RGrOshxhPZj1TiRXvCkUPCXES2RVaZHI8kgITcnRDtN2jc2rd/yP3o3fpCuILdkC8Lm+3+gkOsRg==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(376014)(36860700016)(1800799024)(82310400026)(261022105027099003)(261026140227099003)(10067099003)(260925021311599003)(260925021911599003)(261021123027099003)(56012099006)(260925022911599003)(261028144727099003)(261102123227099003)(261009223027099003)(261026121527099003)(261021121427099003)(261022075727099003)(18002099003)(11063799006)(5023799004)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	Bwa/i5WMeTcuDDlrIkddpejOSlDOE1nQpcX1O4UP0/jLacZpSPG8o081joG/RrH8Lpz5qjMKqH43X3Gnxzh5HmGrBy2ikxlHsSbBghIh8WJKAtDitLTptRzk4NUFCEzB+Rk+FOWhj/JtaPQhxE7YtGg3/V5y27u0FvfqpqMGDt/mgJLI+hZHxhKUCj+Zte9xiLlZL1lLeCEL2euM50hxAl4aCVDcDKJeSkjfaWU906mReSvR7a9RnYhw+y+S3kY5XbQv1zs5RKlG4xfp9HFFI5RnhpjfJH/5IDnixi5C+CzOmYO4PUvrU81OK/E0QwegqsiMiARtzRkHd/uDHBsOzhjHtsNr/Q++wNaQT/mCuzAFCJrYRj5R02deEVYNDS9KvCvE1FOrE16rLwIwI91fmImUJJlDUtpw9XsnKj5Ar6dfr0PBdG77AddxL7MxkUWj
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 23:45:28.4005
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f7cceddf-a491-4843-726b-08df564e8133
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN2PEPF0000A893.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB7689
X-purgate-ID: tlsNG-bad1c0/1796859934-3BCD7034-250631BE/0/0
X-purgate-type: clean
X-purgate-size: 5612
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Assisted-by: tag was documented in sending-patches.pandoc following
the Linux kernel's coding-assistants.rst, and AGENTS.md asks AI agents
to add it to every patch. Linux has since dropped the requirement for
the tag, and the Xen committers have decided to do the same.

Remove the Assisted-by: section from sending-patches.pandoc, and remove
the tag from the commit message template, the tag list, the security
report contents and the checklist in AGENTS.md. Keep a tag list item
stating that Signed-off-by: names the human author.

Signed-off-by: Stefano Stabellini <stefano.stabellini@amd.com>
---
 AGENTS.md                           | 17 +++----------
 docs/process/sending-patches.pandoc | 38 -----------------------------
 2 files changed, 4 insertions(+), 51 deletions(-)

diff --git a/AGENTS.md b/AGENTS.md
index 674a0b3d913..2f9d26c4e5b 100644
--- a/AGENTS.md
+++ b/AGENTS.md
@@ -167,7 +167,6 @@ The format is defined in `docs/process/sending-patches.pandoc`. In short:
     situation, what is wrong or missing, what the patch does about it.>
 
     Fixes: 0123456789ab ("subject of the commit that introduced the bug")
-    Assisted-by: <agent name>:<model version>
     Signed-off-by: <the human author, added at their request>
 
 - **Subject:** a component prefix as used by recent commits to the same
@@ -182,13 +181,7 @@ The format is defined in `docs/process/sending-patches.pandoc`. In short:
   12-digit id and the full subject, on one line. Find the commit with
   `git log -S` or `git blame`; do not guess it. **`Amends:`** when it
   completes a commit without fixing a bug in it.
-- **`Assisted-by:`** is how Xen records AI involvement. The format is
-  `Assisted-by: AGENT_NAME:MODEL_VERSION`, optionally followed by
-  `# <what the tool was used for>`. It refers to the next tag that names a
-  person, so it goes directly before the author's `Signed-off-by:` when
-  you helped write the patch, and before `Reported-by:` when you helped
-  find the issue. Add it yourself. `Signed-off-by:` is different: it
-  names the human author, and you add it only when they ask you to.
+- **`Signed-off-by:`** names the human author.
 - **Other tags** (`Reported-by:`, `Suggested-by:`, `Reviewed-by:`,
   `Acked-by:`, `Tested-by:`, `Backport:`) are in chronological order and
   never split across lines. Only add a tag that was really given. A
@@ -447,9 +440,7 @@ Write it as plain text for the human to send to
 - how far it was verified: what was read, what was run, what remains an
   assumption. Say plainly if nothing was run;
 - a proposed fix as a patch, if you have one, formatted as in section 3.
-  The security team may use it, change it, or write another;
-- that an AI assistant was involved in finding it, and which one, so that
-  credit and `Assisted-by:` can be handled correctly.
+  The security team may use it, change it, or write another.
 
 Keep the report, any patch and any notes on local storage only until the
 embargo ends.
@@ -483,8 +474,8 @@ security team has said that it can be handled in public.
 - [ ] Subject has the right component prefix; the message says why and
       how; lines wrap at 75 columns.
 - [ ] `Fixes:` names the right commit with 12 digits and its subject.
-- [ ] `Assisted-by:` present; every `Signed-off-by:` names a person who
-      asked for it; no tag that was not given.
+- [ ] Every `Signed-off-by:` names a person who asked for it; no tag
+      that was not given.
 - [ ] Cover letter and per-patch change log for a series or a resend.
 - [ ] Maintainers and reviewers identified with `get_maintainer.pl`.
 - [ ] A summary for the human of what was built, what was tested, and
diff --git a/docs/process/sending-patches.pandoc b/docs/process/sending-patches.pandoc
index 2506a686bbd..9ccb918c3b0 100644
--- a/docs/process/sending-patches.pandoc
+++ b/docs/process/sending-patches.pandoc
@@ -195,44 +195,6 @@ E.g.:
 
     Requested-by: Jane Doe <jane.doe@example.org>
 
-### Assisted-by:
-
-When AI tools contribute to Xen development, proper attribution
-helps track the evolving role of AI in the development process.
-Contributions should include an `Assisted-by:` tag in the
-following format:
-
-    Assisted-by: AGENT_NAME:MODEL_VERSION [, ...]
-
-Where:
-
-* `AGENT_NAME` is the name of the AI tool or framework
-* `MODEL_VERSION` is the specific model version used
-
-Basic development tools (git, gcc, make, editors) should not be listed.
-Specialised but deterministic tools may optionally be listed, but their use
-should be clear from other context in the commit message.
-
-Note that an `Assisted-by:` tag relates to the next tag mentioning a
-natural person. So if you used AI to write a patch, the `Assisted-by:` tag
-should be just before your `Signed-off-by:` tag, while if AI was used to
-find an issue the patch is fixing, the `Assisted-by:` tag should be
-before the `Reported-by:` tag naming the reporter of the issue.
-
-The `Assisted-by:` tag can be followed by an optional comment mentioning
-in which part of the process AI was used, e.g.:
-
-    Assisted-by: Chat-GPT # commit message
-
-This allows even to list multiple different AI models used for different
-use cases, including the use of AI for finding an issue and the creating
-a patch for fixing it.
-
-Example:
-
-    Assisted-by: sashiko-bot # finding the issue
-    Assisted-by: Claude:claude-3-opus # patch creation
-
 ### Signed-off-by:
 
 This mandatory tag specifies the author(s) of a patch (for each author a
-- 
2.43.0


