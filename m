Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71B77606A6A9
	for <xen-devel@archiver.kernel.org>; Thu, 10 Dec 2026 16:55:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=UbbMdtpo
Received: from list by lists.xenproject.org with outflank-mailman.1522520.1709664 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbhQN-00087M-9u; Thu, 10 Dec 2026 16:55:19 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1522520.1709664; Thu, 10 Dec 2026 16:55:19 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbhQN-00087D-4u; Thu, 10 Dec 2026 16:55:19 +0000
Received: by outflank-mailman (input) for mailman id 1522520;
 Thu, 10 Dec 2026 16:55:17 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Roger.Pau@amd.com>) id 1xbhQL-00085l-Kp
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 16:55:17 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbhQL-00Dl0c-1O
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 17:55:17 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b1ad974-8faa-0a2a0a5109dd-0a2a450ab1dc-0
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 17:55:16 +0100
Received: from [52.101.46.52]
 (helo=CO1PR03CU002.outbound.protection.outlook.com)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b1ad972-f2d2-0a2a450a0019-34652e34796e-3
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 17:55:16 +0100
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13) by SA3PR12MB9131.namprd12.prod.outlook.com
 (2603:10b6:806:395::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 16:55:09 +0000
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9]) by SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9%6]) with mapi id 15.21.0688.011; Thu, 10 Dec 2026
 16:55:09 +0000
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
 b=Xo3CEBc38datnxu4SF/YQ8iyojebkDkB+6i9xUjU6I6Wdkkn0BArGnlIOGDcCEt/HgiCIWgy307Ygeqe6ZGMMeKGT6d/IdtgVX8ouztaRIktFoT/EwKTemPbGnLNWYYCT5WK2rC65P9+LvuMZc/t6M0/0fEyNsx+RjeE3C1XOW7SRk8N2St9BvKJ6stKd/VzA5RdlfE+YMC3KLZG6XN/RkA3GzM5xqkoILzMipxGR/FLX93NuO2CaIt4VTSzTmYV7YDOStwuc3xSA5pe2kUA1DpAa6Y/dfb66ptkui/72gAP0YYLb5E8tFYoSaxBSkH/YOUYV5ZBzAz1Kq5wh43EDw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BR0j28O4FskDmd8/zn3X4Zc4BYhDo2SVaJekNh0Pe5A=;
 b=V40mGAKCYn2z0me/f8SQfoUOdji6KFhLJLjpBMgkrvXCvYPnWA9Y/tVQeItj9L/EVB/QHWI8HjvBIG3rLohZ4Cpe9fNQIIs6YLGwXppAV7RKU3/GsbTwwjuam5pdeqxUWquXoOJSH2lI049FYrqpmCDLsoIfz4FJfYQgjqXtqWo3XuVRhQbyrKdqy3hDTTTk9osoYj4DWd4yR3aMYnHLhkioaGWHr5DJmMcxnest/cauaphn55lV80Vccrv3V8sOQ27xi3hX2Q1GlrA34UDq37DNX0MSyzmi/hC8YBKspGST3lkEgLZ6p+Ytv+al4x/tCQp1O1XL/UQR8I0mgEntXQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BR0j28O4FskDmd8/zn3X4Zc4BYhDo2SVaJekNh0Pe5A=;
 b=UbbMdtpoz8q/mPzcw2huiwnBpNAFy5DMIBJ3pVNo/svhLK3ZACpY57HvLJ6Z2uYfZVuq6xSvr9ONgZj0V/yHbmKee8WbjIaYKeaaKSfMpKPnS3zL7VnE78W8d9ZDK2Sw7XzJ/ZlvwP0DU6UVeabBElXtE4PumDu2Phk+ehRMqr8=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
From: Roger Pau Monne <roger.pau@amd.com>
To: xen-devel@lists.xenproject.org
Cc: Roger Pau Monne <roger.pau@amd.com>
Subject: [PATCH 3/4] automation: run the HVM XTF tests with NPT too, and the p2m test
Date: Thu, 10 Dec 2026 17:54:02 +0100
Message-ID: <20261210165403.49679-4-roger.pau@amd.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261210165403.49679-1-roger.pau@amd.com>
References: <20261210165403.49679-1-roger.pau@amd.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MA4P292CA0010.ESPP292.PROD.OUTLOOK.COM
 (2603:10a6:250:2d::13) To SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SAWPR12MB999315:EE_|SA3PR12MB9131:EE_
X-MS-Office365-Filtering-Correlation-Id: 374c921b-6642-45f9-ac86-08df56de593e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|376014|23010399003|18002099003|22082099003|10067099003|56012099006|261102123227099003|261026121527099003|261021121427099003|261021123027099003|11063799006|261009223027099003|3023799007;
X-Microsoft-Antispam-Message-Info:
	vKxWt3AskOYEq5HMQROJ4RYwYprb6YemnxFakUQmI1WMGT807U0tgdO0Q3lEUVK/IdAtrwTrH5YAx5hcRU6hB1MAaWEKzU38UDVmYF2okL3Qqkl9BXcQ+Y+DJs1bqanV4gaNhlzQ9DCRTyp13FNu2QJbcNFgZCMwxFvCdgrEaVCFEdStdYqUNsNxnPren2B4AE6gkLLmJx+3u+17AZo7744lcEoeRDcHHToI9je2rUF8+fkVWP1IGVzkNaPtTnYOp0G+K/fYE0tl37uUBJpAKaF9b8bP67sEOzWzwkwZ21mbUSiIyHMYxy4n6QhRlD23vGrqpCojJ3QpY198xAt5xt2PwvJ6OFcD2ahA2dkQoKAWHLnHHHHKTWnjuqi8inx/AhqrqQlyfiE0XuQo9cajhPmGNn7EQN8fclnCSo6SvXTqKdnEQy0dckxQLsQlCHOL5VizmR77y0rdm/PDGXlf202S8FJQFLDKVb+NZukRkEcl/tNDfovbghRf94n7H9kFQkts1M5Bk+785kiSw3uLlOFXZs8CFQnK/t7fdcm3HscWzcFa4U0QoIxBjA8kSiEoeYuUXiGjOz+YfPVq5JJZ+wbzcuzgUhRC0VYQPnYhAZuzjReZOIMBsNN/GwWv4bUwxrzpXUmHc61XNP3F/qEVVt2t12bMpWv9sc2DkOCj5T0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SAWPR12MB999315.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261026121527099003)(261021121427099003)(261021123027099003)(11063799006)(261009223027099003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?fPDo4GM0C2FlFd3s9HtYDtw3nQLG3MeSDD30AB9Wu4WqsX5OxH1ZJj9OIy9D?=
 =?us-ascii?Q?mJGtbIIRGwgVPoMxn/i4eT+JtabzctuvA5IrHnYlydgkFfW9L7DPspqK4PpY?=
 =?us-ascii?Q?x6c2/tTh5iZY0+4Q/ryhb05xxu/4EEGcowq1fgeNgTmw/UveE3NMAwPQT+58?=
 =?us-ascii?Q?LmJdYK5N9cod1NnETJh1rIoVAd+/HJiRpav720adepDBiqJJcdc7AN0rcDqB?=
 =?us-ascii?Q?HxA5sBcPst4u7spRh+nMDxMGKYugyv2PwWSM7UAahDHyjnjspqsZzGsVWmUm?=
 =?us-ascii?Q?z/pNqKMU+CP6PJrX90ALy77wn6dCvaKZ50kaDkZZch6ojhSgK04xCM0zbGZ5?=
 =?us-ascii?Q?faQLFs6I6VNyAB9sTGImPNlwTiu+hAuE0Cwcp/cT0WMroSFNMlQb43yxZTOs?=
 =?us-ascii?Q?N2It69rKdZRaoyJ7SlcY+u6HvDnIEAAdNj3ZiONg1qKh07F2+c5O5H3MdOAG?=
 =?us-ascii?Q?pAuYr3pXPOH0qRyqXmkgv8Cgp/KyNHbzY/Z2Ml1Ebzaa9TGJ3dInHBGrdVCu?=
 =?us-ascii?Q?tkh41AhmYf4f2U4Q59JRMcsaTsXtV/FIrsW5Ki4p72ZYcWg0EGQrFUf0Bv8t?=
 =?us-ascii?Q?bQb1cQ77iuVQUQPpQXzWJFFEvZPoT1yYsHK+dOCJHIK7do+pow2mg9uOjKo5?=
 =?us-ascii?Q?N409TSyRqJpqLzpdoG1ci4DcGIZbhFsxGgfUcJ03/F7kRzdCdSUzYipxZ6mT?=
 =?us-ascii?Q?ufyLD6VDE9jwx2vZBJotjJsi9J6F5a4RDk0NcUhYfGi/18P7ngRPpEDxEYDp?=
 =?us-ascii?Q?VX/YyALtpDwPuR3/Qh+8Ljsidh8Ng7V8hgGE4imKGYFaFcv3JT7z6cDZAhkV?=
 =?us-ascii?Q?eXsSkDybK28ZfhMxlPWpng8NBy+HuRgG2RO30oDptoFMMqxeN2NKwyrRnM3Q?=
 =?us-ascii?Q?gZ4YT2TqVPhGgOzYWEr6XtCfQf+bKe9UvrnU0PHLHVaD5bEhiyfytDag9VGw?=
 =?us-ascii?Q?NTUzktOG0KYz2/2Hq3YKB4utrJID0STvmGNwlHdnIUuY0GRFJMiLFbEQfO4B?=
 =?us-ascii?Q?md40637rpeZ6to69Y0c6/AS+VjzVQdL1ZqKB6jca5/D+6o87/gBP1gvkYls1?=
 =?us-ascii?Q?lwjXWTOHw4CgSfWUmw7MIBzcZ77abuo2PFex99xGJXSrc5YGRM074cij6fDt?=
 =?us-ascii?Q?v/2U3skXbn2V0P3/KR3JGmLPNfYbNUPCogl6skEW3LpIxhI9bXnvCiX6K7Qc?=
 =?us-ascii?Q?RmxCLs02NmkZu9nIreCWet+zrL9EESM1jcrDFn+SvIGielPWK6xwDMRm/Gf9?=
 =?us-ascii?Q?FAdyd2WKr1PVkZS/rxOe4wc4WlTjnU4C7mv073PtbK+zq0OAIZGZKyXUlK/6?=
 =?us-ascii?Q?13OZ09iF3n+GBsUnLDzR6JG9BF3/uPVpaYlF089wm83Pr+qEchC+dPkcuian?=
 =?us-ascii?Q?oWvGlPu0u9eW+5z8LML7yDJp2QtUB7l7yuFJmGI7U2v3pkbY3+16k+HR0z/b?=
 =?us-ascii?Q?zZexnhf6okEbILcupxMue/h3JOullkvAzDUkkOqNTkANmEZLwVVvZ7YT4zXm?=
 =?us-ascii?Q?97RwnE2tZUlVK5Uk7PFskcBdXk+whKKxSPTXrbyVeCYKruKqlFleUbSKUT9M?=
 =?us-ascii?Q?a/CWAgBSIgJ6mwTJ5oTfuQSwcp6ssd3o/Heylky/1R+gO27knzxflIiaHSVu?=
 =?us-ascii?Q?9BkhGWMaUG/8B9OZMSNoOqqNPtIaEO1DQdEiugdy8417jl48Ji0xdRJX8dti?=
 =?us-ascii?Q?gmOj74mBHiMESJEUk+/ogaOnFAAxlbeuhiySBHCiapMOn9tp?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 374c921b-6642-45f9-ac86-08df56de593e
X-MS-Exchange-CrossTenant-AuthSource: SAWPR12MB999315.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 16:55:09.1502
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: HIi+m606TX+ht/8hIk0p/7dTnQebOdhT+C0mhR0ZM+5hRjgAFkNZdeSN81MYZsoP0Opj02J/rXkApcWJKEAGbw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB9131
X-purgate-ID: tlsNG-4011c0/1796921716-4ABD8CFC-7D0155CB/0/0
X-purgate-type: clean
X-purgate-size: 2458
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The x86 HVM tests of the QEMU jobs only run with shadow paging, as the
default CPU model of QEMU has no nested paging.

Run the smoke test with NPT as well.  Also run the XTF p2m test, with
shadow paging and with NPT.  That test changes the p2m through the memory
operations of the guest.

No job is added for EPT.  The jobs run QEMU without hardware
virtualisation, and its emulation provides SVM with nested paging but
not VMX.  EPT is only exercised by the jobs on the Intel test box.

The p2m jobs run a test that xtf.git doesn't have yet.  It is posted
alongside this series.  Until it is merged, XTF_SRC_URI and
XTF_SRC_BRANCH can point the jobs at a tree that has it.

Signed-off-by: Roger Pau Monne <roger.pau@amd.com>
---
 automation/gitlab-ci/test.yaml | 39 ++++++++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)

diff --git a/automation/gitlab-ci/test.yaml b/automation/gitlab-ci/test.yaml
index b7c8f647295..3385fcebce9 100644
--- a/automation/gitlab-ci/test.yaml
+++ b/automation/gitlab-ci/test.yaml
@@ -792,6 +792,45 @@ qemu-smoke-x86_64-gcc-efi-strictnx:
   needs:
     - fedora-45-x86_64-gcc-debug
 
+# The HVM tests above run with shadow paging.  Run them with NPT too.
+qemu-smoke-x86_64-gcc-pvh-npt:
+  extends: .qemu-smoke-x86_64
+  variables:
+    XTF_QEMU_CPU: qemu64,+svm,+npt
+  script:
+    - ./automation/scripts/qemu-xtf.sh x86_64 hvm64 example 2>&1 | tee ${LOGFILE}
+  needs:
+    - debian-13-x86_64-gcc-debug
+
+qemu-smoke-x86_64-clang-pvh-npt:
+  extends: .qemu-smoke-x86_64
+  variables:
+    XTF_QEMU_CPU: qemu64,+svm,+npt
+  script:
+    - ./automation/scripts/qemu-xtf.sh x86_64 hvm64 example 2>&1 | tee ${LOGFILE}
+  needs:
+    - debian-13-x86_64-clang-debug
+
+# The XTF p2m test, with shadow paging and with NPT.
+qemu-xtf-p2m-x86_64-gcc-debug:
+  extends: .qemu-smoke-x86_64
+  variables:
+    TEST_TIMEOUT_OVERRIDE: 120
+  script:
+    - ./automation/scripts/qemu-xtf.sh x86_64 hvm64 p2m 2>&1 | tee ${LOGFILE}
+  needs:
+    - debian-13-x86_64-gcc-debug
+
+qemu-xtf-p2m-x86_64-gcc-debug-npt:
+  extends: .qemu-smoke-x86_64
+  variables:
+    TEST_TIMEOUT_OVERRIDE: 120
+    XTF_QEMU_CPU: qemu64,+svm,+npt
+  script:
+    - ./automation/scripts/qemu-xtf.sh x86_64 hvm64 p2m 2>&1 | tee ${LOGFILE}
+  needs:
+    - debian-13-x86_64-gcc-debug
+
 qemu-xtf-argo-x86_64-gcc-debug:
   extends: .qemu-smoke-x86_64
   variables:
-- 
2.47.3


