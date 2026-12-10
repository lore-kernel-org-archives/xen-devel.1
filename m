Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E0A3606A6A5
	for <xen-devel@archiver.kernel.org>; Thu, 10 Dec 2026 16:55:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Vny+FK7x
Received: from list by lists.xenproject.org with outflank-mailman.1522518.1709641 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbhQH-0007W2-N1; Thu, 10 Dec 2026 16:55:13 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1522518.1709641; Thu, 10 Dec 2026 16:55:13 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbhQH-0007Vq-J5; Thu, 10 Dec 2026 16:55:13 +0000
Received: by outflank-mailman (input) for mailman id 1522518;
 Thu, 10 Dec 2026 16:55:12 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Roger.Pau@amd.com>) id 1xbhQF-0007TT-Ll
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 16:55:11 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbhQE-006Y2f-H8
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 17:55:10 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b1ad960-2eae-0a2a0a5409dd-0a2a450986d4-18
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 17:55:10 +0100
Received: from [52.101.56.3]
 (helo=BN1PR04CU002.outbound.protection.outlook.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b1ad96b-be1a-0a2a45090019-34653803701b-3
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 17:55:08 +0100
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13) by SJ2PR12MB8159.namprd12.prod.outlook.com
 (2603:10b6:a03:4f9::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 16:55:01 +0000
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9]) by SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9%6]) with mapi id 15.21.0688.011; Thu, 10 Dec 2026
 16:55:01 +0000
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
 b=kLMtyTXBCBPLXpYSE7Hei32FOxN8DCT3PR/8SW/8vTI+eYQgF5C7uGdx3FAOgGV3sV+MBa9Sbf43e2kQBFHxNMl1lGZ+YVriv2YznRjlQXI0Y4etOugwLurg1jWPhTVnIWPb9G8RtsWZS3WbNvBFJek9AYdpdMaHK3yRNu6pLjIf5fWxtbWaQxS6d/iSv05wu4pGMovrjyyhfe9RXCD95Y1Enu+RcyIGyqlMpQwxlQoV16OvqKTHQbaLRznlEJoHjzs01Y4VJWyAifLgR/1sycqvO6ZwPLbpGJjKhcQw23YiLxGblOLgYTv2ZIiQE0qB7JmInyYpdwAYH8MtGoB1xw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Yai4/cQ3NCHai4kJ9S6vlk8pOnhRnm4ArYdrKwawPMw=;
 b=gXaSz3DsjiRnsuBsU+DHP+oGrzJoL2Bzbga8fnWoCH84XRuw9cmqOGzpUu+WptAhnPArQUlCAwnI8WwPvFbgdA6Kpav+dUOhM9A1GtpyyGdoWOXlhFOaLGKNJu1v1qiPT9E7I+hHJSZ7wzBN4pRs+3/lCMdwAE0ltnAo9Pk2KOZiW5zzdouJrN+NdE+sni3EqlsyOlREWv2Nldk5sutcSEy1VvDXwniFTEVeCzJl01qDWbwykaEzrLo4AxODuOq44i0+VfYO5ZVx+EXkAktDKvR4ELJEzPTGh/jNl+WqPf3nNVqGU8cttpNWYdhmikwwcH/kkLkBZAvAri44WOF18A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Yai4/cQ3NCHai4kJ9S6vlk8pOnhRnm4ArYdrKwawPMw=;
 b=Vny+FK7xP41o9U60rA6G6U9d05R7ocQZgxLYNAcGkMazGhFQDjBAbovz5dHlmKbAzCAtnXSPSRnli97FiBmqQ9mtU+W4mnWw5bI2KBWG6kMsIgWo7ji/rttAI5orGPkNXBEzjNlDhpjJl98kgaA86ADD3kf31lO1pG1mvy4OKHc=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
From: Roger Pau Monne <roger.pau@amd.com>
To: xen-devel@lists.xenproject.org
Cc: Roger Pau Monne <roger.pau@amd.com>
Subject: [PATCH 0/4] automation: exercise changes of the x86 p2m
Date: Thu, 10 Dec 2026 17:53:59 +0100
Message-ID: <20261210165403.49679-1-roger.pau@amd.com>
X-Mailer: git-send-email 2.55.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MAD0EPF0000090D.ESPP292.PROD.OUTLOOK.COM
 (2603:10b6:140::32b) To SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SAWPR12MB999315:EE_|SJ2PR12MB8159:EE_
X-MS-Office365-Filtering-Correlation-Id: e0ff9957-2667-4f8c-76e4-08df56de5492
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|18002099003|261026140227099003|56012099006|261026121527099003|261022105027099003|261021121427099003|261028144727099003|261102123227099003|10067099003|261021123027099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	JbPNJST13l8DdoVLgsByHkcmjkz9K94ehPdsq5t+X5q4dAuFDxcYy4KgnKkh6Icmgm4ixoOq+3AbJKt9HCgN6KfykH0DvaHjzGBJq4mEqIxaCy+irwYFeMZqq3sSL0eXBHfIUuouIVE/AOCOOhW1UoE/c2NEUuoXFMc9nDgmI7D74JQA3l/ZO0iC20rtr1gc0Gf1y3qisRmObi9HhAfwF8XmrDv0J5KK7AwRT/lgTn6q1zeYZfC1NJyoToFQzeW1kFai0htox7NIHBxs0GTp5c7O1Y196ECVU73PHhIUwBvRMcmjlg9o4o0wtuyA/pxIJgyqHFKdUXHldK0nZe2YZslSHKbOLIO8xq/X4STHINEtmDl6//9YeLWusCqvHk3Pz81WtjIAxX+zWPliXx18TpLd3iMXAvaOYLJNLAjNfWeqVvVV2h0rTwMpvbB7Qq0zeqkRa41sMouatkvvGbp0Mz0AS3P5t73NAgfGeWFvm6mg1asLCvLNweXeb2m9fwEgrzdH6Vo4VZJsjnY8wiscUMRGjYyXrnAK1cFPKFMs/iuOiaBYiy8kA5GaXpGsDOMLk3XjgzDRrhQTEFgguqY/gPVzjHPLOra9c/XGu9r/OebvdIN4CWgIBExqS5mo0aXezErx/bxXZ5eMg9azvdIB8KCDSkmybrQko1akSjOe2lU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SAWPR12MB999315.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(18002099003)(261026140227099003)(56012099006)(261026121527099003)(261022105027099003)(261021121427099003)(261028144727099003)(261102123227099003)(10067099003)(261021123027099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?/9ESu7kF1XttEcxz6TR5bYH9pvLquiK34fPNvOBO/maXlhraXc3R2TG8GEFe?=
 =?us-ascii?Q?yqkBk80qtwstY7qCqd41YNHRo6aAwoEbGc0RVtWgvAa2NNiaTJqeYEp0p8ZG?=
 =?us-ascii?Q?gL4x0WdAQ2n3B6U/e0Hp4BWrclKjECgHkvxGY2hW1aaYsII2NZ0Rc4S6iFP1?=
 =?us-ascii?Q?8DuRF9NWWFowtqc7OnkkfUt4E8QcIIeJLiDQL4gy8W6i5EahBRP7lTXjJUPD?=
 =?us-ascii?Q?B0Ny6twSB8m/aX52OF6uZs5zKl0cDoGAMSSFkKNW1MSCg1qP/Pp1b2isZZbf?=
 =?us-ascii?Q?D2dhavP3pRN6Z7AtJL0bhLUm0yfeiuIYVzsHWsEI5CM0CpwWB0gQWcpEoxP4?=
 =?us-ascii?Q?KTjAtIx7XSRY/tv9FUXLqRxo1AUukUUkbCBenwgmpyEmyAWKZH1HB++HDVJa?=
 =?us-ascii?Q?h0rJkgRC5MevyGfISKtKg3FCcDExqz9V4Ta1iuz0iI4kgTfqaxQCQiOZTwLc?=
 =?us-ascii?Q?5ak+AggYr9t+zrui2HTV0N9zZhfZEIAWENMfQS9Gu6wYIbbAJXrX94zU+Oap?=
 =?us-ascii?Q?mSJiZ0H2F30l5MyJ7bjKSOygVDRHG0VHrZlwZ5TQD4ayZg1v/qA4UTgngOG1?=
 =?us-ascii?Q?+3UN5DPNxrHAp4Nw1ocorOTcwn/bk3G5GZUSjaDMIdV2BvLzrc7HpkORhiiy?=
 =?us-ascii?Q?a8qTcusv0IDNaMrAUtdJOGD+YqbUPk8ubpbuZXDMjORV+jkCYAhjP4Xo1kUc?=
 =?us-ascii?Q?4oDOl/zqTZ+hZSH0kNa1Rz5jV2YlPrNWBpuET5sB62wZXgYw67x9O8MaCQFd?=
 =?us-ascii?Q?znRQQvfpRk0IiI91HASWNKXF08sV15S+DNujziqypAfwahE6aFt2MplB7Dai?=
 =?us-ascii?Q?0WLxf+AwCItmlki1P2Izwl4hR0dST0UNS5E+bL3+fXARLSZmGfeS0iXAw8Uu?=
 =?us-ascii?Q?zvaBXNAIKYPQyYoLx8VQ9sbPQ9uKoKbo/i6d9hqISQscsAlph4tk9YluD7L4?=
 =?us-ascii?Q?WOoGK728CCKDJUVfYBpXAh4S6uGTJTZLQUsxoyNy5lh9Kw/fe8vg2Cs2SztM?=
 =?us-ascii?Q?RPAT0MrYQSV3Ch1fWtS+2dVJ+UBGNm72W+9g5SUAHKFYWg3YMaeL2HCqUlYn?=
 =?us-ascii?Q?YZvkKCl6enLoYD3a6W5wSp8aLmGr6/perYbkd1WUqxlgf8o0+lR42Ydx5+YA?=
 =?us-ascii?Q?aJYbsLp2AJHG3Bj66VAFxLTHntjiKnmTTHZTBzl7jgrH8DZPCNmvO/mCF3SG?=
 =?us-ascii?Q?Gmp65dzGDBadl87mJfHhoohCYpi2fQzwg4gh8mKxaM1NegxJpC0EJf7x4LxP?=
 =?us-ascii?Q?vsieDbvya+4Ppk7+zyq8TbUGooHkoiYvZ8D44kxc90m5gQGAZmuKrjVggJIP?=
 =?us-ascii?Q?blgEwsAnEsXfgvURf+it/zzW5Dkn61gib/6fWYRCoyC9awfMy/iITLn1nS+H?=
 =?us-ascii?Q?ilDHA1IDu09TE7ad110S7BG+SWAGzebSs/fkP8xIcETyIt3xjh5UI2vAKc/8?=
 =?us-ascii?Q?c7z7Q7O5CiFFO07Av5ZWOv3sjAOEY/Pab8PjO9El9+ZKDKQ5sEYTCu/rNX95?=
 =?us-ascii?Q?dlIJTSXV7hSKssl3kON20RPaXChyzoKL3TbcT69mxI202FNokl0sqLAkkWAc?=
 =?us-ascii?Q?CmNZ0lfL2dL/ibu6GQ/fa0295jYo/nR6xxUqg8SKOZrSSmg/2S3bsmRoZGYD?=
 =?us-ascii?Q?PztBzSvQM3Xgqu+RSq4MzA1ui7V/UJu810zhAghvNSlcXD0XwVmmNfCTwXS2?=
 =?us-ascii?Q?LfJX99bXE3gOaKNbfxmb51I6Ojs6gNpPNYe5AkVXrspWPKwI?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e0ff9957-2667-4f8c-76e4-08df56de5492
X-MS-Exchange-CrossTenant-AuthSource: SAWPR12MB999315.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 16:55:01.2315
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: cdV8hZYoXbJVh02Ndq23cIN8CA08EEnFHdSsNDueWdWqT5/MezsrW9HGqhBWzrl28TPktICbO0JQgY8O+3j/yw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB8159
X-purgate-ID: tlsNG-bad1c0/1796921708-BD4C3034-EB8E6DE1/0/0
X-purgate-type: clean
X-purgate-size: 1541
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

The existing jobs boot domains and pass devices through.  That exercises
the construction of a p2m, its faults and the IOMMU mappings.  It doesn't
exercise what changes the mappings afterwards (populate on demand,
ballooning, mem_access, log-dirty), nor a domU with shadow paging, nor
NPT under QEMU.

This series adds that coverage:

 - Patch 1 is for xtf.git.  It adds a test that changes the p2m through
   the memory operations of the guest.
 - Patch 2 lets the x86 XTF runs choose the CPU model QEMU emulates.
 - Patch 3 runs the HVM XTF smoke test with NPT too, and adds jobs for
   the new test, with shadow paging and with NPT.  Those jobs fail until
   the XTF tree they clone has the test of patch 1.  There is none for
   EPT, as QEMU doesn't emulate VMX.
 - Patch 4 adds two test variants on the hardware boxes, for both
   vendors: an HVM domU with shadow paging, and a PVH domU that is
   populated on demand, ballooned, monitored with xen-access (on VMX)
   and checkpointed while it writes to its memory.

Thanks, Roger.

Roger Pau Monne (3):
  automation: let the x86 XTF runs choose the CPU model QEMU emulates
  automation: run the HVM XTF tests with NPT too, and the p2m test
  automation: exercise the p2m of a domU on the test boxes

 automation/gitlab-ci/test.yaml        | 71 +++++++++++++++++++++++++++
 automation/scripts/include/xtf-x86_64 |  4 ++
 automation/scripts/qubes-x86_64.sh    | 71 +++++++++++++++++++++++++++
 3 files changed, 146 insertions(+)

-- 
2.47.3


