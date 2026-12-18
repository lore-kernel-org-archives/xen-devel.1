Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 175CE606A32D
	for <xen-devel@archiver.kernel.org>; Fri, 18 Dec 2026 14:41:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=R2z2CdHT
Received: from list by lists.xenproject.org with outflank-mailman.1540332.1718068 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeZ9P-0002Xv-Bb; Fri, 18 Dec 2026 14:41:39 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1540332.1718068; Fri, 18 Dec 2026 14:41:39 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeZ9P-0002Xn-8l; Fri, 18 Dec 2026 14:41:39 +0000
Received: by outflank-mailman (input) for mailman id 1540332;
 Fri, 18 Dec 2026 14:41:38 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Roger.Pau@amd.com>) id 1xeZ9N-0002Xb-Qm
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 14:41:38 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeZ9M-00CbVj-Tt
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 15:41:36 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b254619-2eae-0a2a0a5409dd-0a2a45099530-32
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 15:41:36 +0100
Received: from [52.101.46.28]
 (helo=CO1PR03CU002.outbound.protection.outlook.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b25461e-be1a-0a2a45090019-34652e1cf85b-3
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 15:41:36 +0100
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13) by DM6PR12MB4186.namprd12.prod.outlook.com
 (2603:10b6:5:21b::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 14:41:32 +0000
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9]) by SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9%6]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 14:41:32 +0000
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
 b=PmY3r9cfNZ1MD6MkOZM8Xd9GXc6aMv6yUyii2iTmHd0XgkUbyr1YjADo/XNPL9YAapGFEQ6gIA2N8i69i/i6qH7dRdGvPo2CT2rk6N0vmShbG4VfjwUch8HPgqaNP4O0CN4qQnUesFvthGM0RwRwmk4RHhDMlJsshaGEXvufMH4P9cp1hbtne0Fz5yBxURvGqo8MXmsu0yLXNdVEs15fr/1vCyUV0J0escV3K9ymFKY+K3pDZZia6RHe0thy2e65f9jKeUy6vH8kUrs5Y2pB01Wg9kEgA3SJXE55nRLdj3esJoigRg4qaGONy84vIUyFk/1u+uRcw1IW0jsp9TWPMw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xHuLX4Y76m+l6QzPvxX9nEX82O0f1wjMl9VpxGlAtrw=;
 b=y1jrv+7QyZMEUWtaw8bt7bJoMJ51soQH5mPlx3goRafk2eBn/7rl/0SV+QI87DOceNYY5gLfe+Vi48viG/aiAjc9UWkdplBi+6oLdoKHjhueBuHacVNV9MV5RhL660201jSoUZ1gmZsaJFsrnScWghHTYgOsVxC2l2h/zi/Zx4RPPFRgX2mOE3GB5ue2erL3wLr6RphvUqKUEC/DbODGGoM/W8Nz7LiFyvrXhZopnJ7hhTy0sDZ27d6GmphsZGZB+vM69qYSiD6V8SJlTKXalPEHjbW8gfcDF5DSeIlmG6Uy0aFzVCHzjyzOZ/jfS1gewMdSXbffuNmbCCtAoxKOyg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xHuLX4Y76m+l6QzPvxX9nEX82O0f1wjMl9VpxGlAtrw=;
 b=R2z2CdHTp/9+6kKp5ukEfNitnRpKDRxIUGXlKN7dLZ2TfTRsLeEo7doZz+jbGau7mzaEYSsvhelAYNm93JtS7ElwYw4MI+IO4nALyygv+Ewb3hwS4Yp5XPuuxfylCRtcRyXeP/YJOQXNKZHEIeBJ7/Bp2UlvA5mGjpk9NFG7IWY=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
From: Roger Pau Monne <roger.pau@amd.com>
To: xen-devel@lists.xenproject.org
Cc: Roger Pau Monne <roger.pau@amd.com>,
	Anthony PERARD <anthony.perard@vates.tech>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Michal Orzel <michal.orzel@amd.com>,
	Jan Beulich <jan@xenproject.org>,
	Julien Grall <julien@xen.org>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Weiqi Wang <weiqi.wang-2@postgrad.manchester.ac.uk>
Subject: [PATCH v4 0/2] xen/pdx: reject regions crossing a lookup table index
Date: Fri, 18 Dec 2026 15:40:31 +0100
Message-ID: <cover.1797604516.git.roger.pau@amd.com>
X-Mailer: git-send-email 2.56.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MA4P292CA0011.ESPP292.PROD.OUTLOOK.COM
 (2603:10a6:250:2d::17) To SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SAWPR12MB999315:EE_|DM6PR12MB4186:EE_
X-MS-Office365-Filtering-Correlation-Id: b9aabdbf-5c86-40b0-ec66-08df5d15021d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|376014|1800799024|18002099003|261026121527099003|10067099003|261102123227099003|261009223027099003|261021121427099003|261021123027099003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	VhgimIbO8MwZlkbULinWuQYqFwRU712dLMLJHQeeIEVc8uJNPMRDVQ7fg2FScRLRl2moXOd9GR7CyiSUSyTH77u0OqJPl+a4kV95hBn2GJ9Bmw/SCW4TMzN8DwalN8N/0qqxeXKq8n+21NiZ8O/ZOAdIC4feNC5Iutq/ShlsMDantFQgT8yhvJCq17n9HNL+HElplRv+i/uTDhsR7BxMU2qTUOx0G76a/ri609MKAUKcYiHQjjNj6EBflzphSguYZoLIA/WEmCZmTFbnrP//2gNYgbSOV6vW7dtCvggniKo0hLUGKVxRZq6WCEqK04H8B784hZ03tPP4WkS2nv28/y0JMwXOE6v8O73nOaXYrMXiMrA9vMu42Hv0H3pdzqU4Asd9HwsG2Gpi3wU1YvPIvXNs8RXDatF3f+DFAE4cufTW2923NzqZSmP8Na8NFkYJv1dY6PgF+KzyM0OeBZwID0QWW4jkA3RKMzqEDeFliD+YU9p0X+kJMcp3FR21woCJh9d74MyVVWHtCYOmkC+6tP5t0g7V/aDAo7At/lLhg8ouLVj+ur6spV2w5gHCaHDUoL4/rjS8A7n05Hl076XA9OWlSUJQXCWXKgsR9ExEaVYnSr9dRurVy3LeinshYkfX6XBi9bFL6/PlVhIQSq/s5oBMWDnMq6qI+l8POc1LC8o=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SAWPR12MB999315.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(18002099003)(261026121527099003)(10067099003)(261102123227099003)(261009223027099003)(261021121427099003)(261021123027099003)(6133799003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?iBW1yyYnzRGMvmMxn52lkVNda/N8TjpL7+WrvYUOxoh9YC/h4U+j+pYhNGLS?=
 =?us-ascii?Q?jeFLfWK9l/R73nfE0ciY9nWOT7gvLgXCw2/fQd+0FV9D7yNH+P37xOHzLxUw?=
 =?us-ascii?Q?nWCExiCgLatzK1SGaOeBqOAeKlHmcf2uklP6KvXqSksIotSIsghS/t9DPXeK?=
 =?us-ascii?Q?/LNZWJQh8C3U8uTjMGpjqyRQQV9dpCPUB+y7U1czEMicSrPFCnS78ZDbTt+o?=
 =?us-ascii?Q?E11EEVETQOlWG2A5AU6L47Cq2Y/WV7DuQn7G1qkt9CgbbgDSSRaFDz5yUf5F?=
 =?us-ascii?Q?sxeBMO8XXuCOGLenwJVRPamVDEim6lLwPrzfshkriSomt2vS8P4vBG4zKGlp?=
 =?us-ascii?Q?fhGkphzJsftFUezIdDj9JtO8VUSCPkCVWpup85SXJhwKfoAAvanr4eZD5HIR?=
 =?us-ascii?Q?OnJn6fH7j/QhetfjuWg0MOOTRAaEBx1a6h90XBC+PD8ZNDa7tqJ1Taqu9gyc?=
 =?us-ascii?Q?qnMFJ6gQrVlkUhJi0akGYHQXWTe6Yiy9vj8FeBeMKJThkQrlR3oH1EFjGDrJ?=
 =?us-ascii?Q?WHp+C6wmnB9zAp+3C2l4EuAdSp8/QyzC+fy6f2qoziFKOH5OqqVvm3PA9UMx?=
 =?us-ascii?Q?M1VQ4/piTVE//o3kPAOI/5RDOzjvLe4l8bXR4KP4tPfRVx9MddTvn1bMNmO/?=
 =?us-ascii?Q?AfKwZr7mJAXbCpo3pPEAQTs9jHKviC7qNa03iOmJIpDEhurGgHkvIKB6mYi4?=
 =?us-ascii?Q?YFmeyyy8XKzFxOp7gcw/uXQNpUs86zGyv8q9V6yX+QB9iC39fzGeYNYrbriC?=
 =?us-ascii?Q?Tk4mtc08CJyVr6MLBWPuWQ6XPlWcG3Q9c9hkRqS09erAkJd7uojIPxThagLj?=
 =?us-ascii?Q?qd3Yd1vcesB3UknsFOtLUEPVIWfQcjZgsfjZC/zU3yDQHUcfEko8ZQqIgqJm?=
 =?us-ascii?Q?NKGaudYYPqWXR6Em7BIdOF/O1ZzY/zOHsjOjY4E/5l+e6Oy2H2qmvO6cO2sH?=
 =?us-ascii?Q?P5O51xm/kjmB0OaV+mXWN86hU4kcSNiOvyy/kYrguRJklo90fZOwNQyEKES5?=
 =?us-ascii?Q?gOsNB38DwFXdrjbCthgjrc5HOx1UKjVRKRnHB76URkgmNyFdixUBDRsMlfob?=
 =?us-ascii?Q?wQnZE2cjOwj6V9Ji4IUdX1GC04fz5bNf0FWOVCyN6AKAHTd4LHfMxrYL7G7b?=
 =?us-ascii?Q?3Azi6PSKGrvcdeoelA50/rW6mWAoISP6yFogqAsw55EKp2M3WFOCSUXrsv2r?=
 =?us-ascii?Q?SF1QZSmoiiv49WQDd58je/wrfcbAeFhk62B5LT2rxXt2CQywPakavfLoDxA3?=
 =?us-ascii?Q?bztws1TGxlqJW+cphmuOt8g2xYBEfP/Si9XmePJNafA61abVXh2ThZ9UkuX0?=
 =?us-ascii?Q?I9ms4epYns5+q6ftLlnzEQw9ebeGEDyQJfNxD0CDEbyeYSaZ1+YPQxGTAU+J?=
 =?us-ascii?Q?wzrepsa0X5tXyYFVbYyvdvmK2jd0A6qQGwXYn//QQcczN9v6kuMnIx5TPZiz?=
 =?us-ascii?Q?yOAt7YJXYUWpw9Txxl0kW/BOuGc/ptYpEuLv9OZKPvFMJ22ZGmdQwgFYdjYL?=
 =?us-ascii?Q?Dx3gUsWyCP5KDvkZjwzHfIDWyPhz2S0Zfl6ZgcORmAEYBiV9rdc3moGVxPLP?=
 =?us-ascii?Q?E8XQbqQftiSXAWtDZcrzEWJWSck4cHv2VeY23FI73VdlGunaLCtCxOGJIaAo?=
 =?us-ascii?Q?0JCYLTSK0HZokjSwcsDCo0b87eUyZTBHaqLN88EjcKKYDan5cWtiKxu8ijUM?=
 =?us-ascii?Q?nikQgo4vWhjAKpfPCe+rFE6R186ay9UX2xyv1yw55FTSnxmUDs4i5XvD1d09?=
 =?us-ascii?Q?F/DFVzDH/Q=3D=3D?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b9aabdbf-5c86-40b0-ec66-08df5d15021d
X-MS-Exchange-CrossTenant-AuthSource: SAWPR12MB999315.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 14:41:32.1757
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7yae4jcKKyn//HzOZXIeG/MaqfEArL2Tc05701E/8bUCBkAwtW+fZUwgONmXf13AvZ8Laj1tibXo52NJYKsvxg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR12MB4186
X-purgate-ID: tlsNG-bad1c0/1797604896-BC8C9034-2E4291FC/0/0
X-purgate-type: clean
X-purgate-size: 833
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

This is a new version of Weiqi's fix for pdx_is_region_compressible()
accepting a region that reaches into the next lookup table index.  I
have picked it up to make its test generic.  While doing that I found
that the check in v3 rejects almost every region when offset compression
is built in but not in use, so the fix itself has changed as well.  The
first patch of v3 is already committed.

Thanks, Roger.

Roger Pau Monne (1):
  tests/pdx: check the ranges of examples that are not compressed

Weiqi Wang (1):
  xen/pdx: reject regions crossing a lookup table index

 tools/tests/pdx/test-pdx.c | 60 ++++++++++++++++++++++++++++++++++++--
 xen/common/pdx.c           |  3 +-
 2 files changed, 59 insertions(+), 4 deletions(-)


base-commit: abfac67ceddcd55ea2c6080e40fbdc77941f4fae
-- 
2.47.3


