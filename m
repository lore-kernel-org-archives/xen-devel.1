Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7107F606A31D
	for <xen-devel@archiver.kernel.org>; Fri, 11 Dec 2026 13:48:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=p+5dFoSJ
Received: from list by lists.xenproject.org with outflank-mailman.1523942.1710444 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xc0ye-0002ML-Si; Fri, 11 Dec 2026 13:48:00 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1523942.1710444; Fri, 11 Dec 2026 13:48:00 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xc0ye-0002ME-Q2; Fri, 11 Dec 2026 13:48:00 +0000
Received: by outflank-mailman (input) for mailman id 1523942;
 Fri, 11 Dec 2026 13:48:00 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Roger.Pau@amd.com>) id 1xc0yd-0002M8-LT
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 13:48:00 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xc0yc-00GRBT-Qz
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 14:47:58 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b1bfefc-8faa-0a2a0a5109dd-0a2a4501980c-34
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 14:47:58 +0100
Received: from [40.93.196.26]
 (helo=SA9PR02CU001.outbound.protection.outlook.com)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b1bff0b-5bcc-0a2a45010019-285dc41ac6fb-3
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 14:47:57 +0100
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13) by PH8PR12MB7302.namprd12.prod.outlook.com
 (2603:10b6:510:221::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 13:47:53 +0000
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9]) by SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9%6]) with mapi id 15.21.0688.011; Fri, 11 Dec 2026
 13:47:53 +0000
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
 b=yHhAuOgGM6c4/HeUH4LJhO7GtRpH1AnbWsXYuUWPb7PQ8tlQe9EHcgteoELnN/feguJQP3u6BnOoxW0IEQQ48gmnPFvZpKMF/QuYq1u0F++zHpSfbKNlW28ZY6eCsVMlSURvP3F369AzCiXy205+ByLCTc6a0R36E0XhSPAAVHaGos5yx3Jgxa/gEfn8YEFI2PO0fNhHN6dQ24Gd0WLD7MhvAsbIi3n4vQnAeGE9XnP1bo5rgP79jHpb7ynREhImbNG8w78K7P+MQzAVNVhhbcEeAlLe3QXgWHX4MkJV/zt8+K4uvp7IGlez/R71h/ZpypCO1bp61b3/oEpfLgs2+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NaVUh0/ecahw4ETEp7Yfss1BNjDDmEJIGlW1j3SqS14=;
 b=YIss1HL9W3iwTObn94ftzcsIElDS5ynPg+FE7h8NRbXD9NbhkoIxkogeNgt3m73RB/ukrw5Q/tSfTY7H8yh0Oq+M7ov1XuO1wk5bZBswcCcdXUov0Did25DKDk/x9E5CQjFP8Z9oCiLoK7QPvxgiHi1wHlqd+gdsWwFInqZ4WTufphpARXgviPAKLxNK1flVO+vjZOyb/ylc0RvP4cX3pKRPLl2mkZ/2WRn7zcfOOltpKh+Ltic/8tXm9U3Ovn10LesKDxcQF9ntP/PDRxGdWEd++Zg7dit5L+IHc2WXoSuOOBgy/JH+//xeDZ1YB2blMceJ2AWA29Ak1Q0IzRXzIQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NaVUh0/ecahw4ETEp7Yfss1BNjDDmEJIGlW1j3SqS14=;
 b=p+5dFoSJOp7StxyC2IWjhXAwmWRrbHXqN6OY4/ph5LIem6m33s709jAjj2JWNqih74w3gRAxPfhP7XwdHm5Lna3zGR4g9ubKJx9fROltaRBpWmpkqNiUq4HLgG825PCoQUx/MNBbO+2FljD9nnItobRntIBPnLRATlpODZmAMug=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
From: Roger Pau Monne <roger.pau@amd.com>
To: xen-devel@lists.xenproject.org
Cc: Roger Pau Monne <roger.pau@amd.com>,
	Jan Beulich <jbeulich@suse.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Teddy Astie <teddy.astie@vates.tech>,
	Anthony PERARD <anthony.perard@vates.tech>,
	Michal Orzel <michal.orzel@amd.com>,
	Julien Grall <julien@xen.org>,
	Stefano Stabellini <sstabellini@kernel.org>
Subject: [PATCH 0/6] tools/fuzz: add harnesses that OSS Verify can build
Date: Fri, 11 Dec 2026 14:47:26 +0100
Message-ID: <20261211134732.68134-1-roger.pau@amd.com>
X-Mailer: git-send-email 2.55.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: CPBP307CA0019.DNKP307.PROD.OUTLOOK.COM (2603:10a6:380:2::7)
 To SAWPR12MB999315.namprd12.prod.outlook.com (2603:10b6:806:560::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SAWPR12MB999315:EE_|PH8PR12MB7302:EE_
X-MS-Office365-Filtering-Correlation-Id: ec992706-b92b-4d9d-698f-08df578d5a86
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|11063799006|56012099006|6133799003|3023799007|18002099003|10067099003|261026140227099003|261026121527099003|261009223027099003|261021121427099003|261022075727099003|261022105027099003|261028144727099003|261021123027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	Slu+wEQJYHS11KMnOo0m1uYQ4VYCXtHFERm6uID+NLvDsyDvXE4igRn1hUuNU6mDeOMrKgZynPvOezTI8/KdMkRZGk/8gSguK+P6fZZ3OGRqKgvQ3vezQOMlE0le3kJ3eHpQOxg4biOnn9X57fcXf+RmhsVAgMnnhLhfcFD6277mLmrJDZrEgNyCHFsvOuTvQKqF9A+ZN/wtfMqs+dvZeJmFbiJUG+MSjOe+uw1DJ/1DjS/HbN/5UOjexMbBBhE0LsI0UicONinTs115UVffBlvjhvckVNnmLRg+hj/tLwK/5nukEkf4h9wTvlq3g7LSXxX6C3EElfhJXzdQDHojlsfpf7RFr3de+Up7mxDKvJ992iGTsXL/csf1+mPDX7k5xSJ9JrOlnDN6xaSUglZ74Uy+6IW3Woqdof+t4JnD5Jze2N2k+osFD2nUKMSuzpEzgchrbIAwN6F3fjsOy5aJbIYqObhfq4nsjfGbyxRECAx23SEp8fdUvewBQba7YY8hEdQbIa+eP82dXVnegGegFbC8FVeSeXZOIcM0f/wTTavFJtsE7MPs6A/BspKnD9rUeA+Z3MR0SfLrkr4HtYOs1kN6Ld42SGuSTV0F10N7bLmlilH8fq94LjWnjmKVjDjCvcnRDnXzTbSqQ/mGjG+FCneNGcj9mVL/CSvL2x/rY4Y=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SAWPR12MB999315.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(11063799006)(56012099006)(6133799003)(3023799007)(18002099003)(10067099003)(261026140227099003)(261026121527099003)(261009223027099003)(261021121427099003)(261022075727099003)(261022105027099003)(261028144727099003)(261021123027099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?WDdiOHA1NmJIUHlDa1pNbHdGVnAzWWlDVEtkUldmSE1hMXhVVTJid0Z2VmFS?=
 =?utf-8?B?a25qZGwyRkYrS2hnUlhVZ2s2OG8yYkV2eVNhU1YrTUh2N2wrSEFXMW0vV3BQ?=
 =?utf-8?B?WFVybnN6R1Ewam5tVXVXQXZPOFd0L2tFS1BUNzZreXBRVWR4SHhsbUdwU0o5?=
 =?utf-8?B?bGw2dVBGdXRrUmZKRldKSS9ORjRWbThCOEs4MURaUy92OGZaNGE0ZlNaUXln?=
 =?utf-8?B?ajViQlRoVFl5K3J2dnNSRkEyRjFFRXFhazhSL3kyNUw3YmE5WVV4aDlPR1dM?=
 =?utf-8?B?OE5MNWo3aDgvbVk4T3JHMTFycFpXN2ljQlVKZDlIZFNHRXRzZ2VHUlcrN3hv?=
 =?utf-8?B?VEpLenN2ZEZVenQxdHBjODlQQU1rNXREaS9Jam1rOEE2TTBHTHZhYkZONVNX?=
 =?utf-8?B?RVdFbTVrc09mSHIwVDY1TS8wQlhYdTNCWDh3YitYTzVIQVhHTWN0bHZWbmlG?=
 =?utf-8?B?amkyWFNuQm9SaHQrZEMxTjdMUG11U3htODJVTHpUM1M2WVl1bXNNb2U3Ykow?=
 =?utf-8?B?dHJtVzJXdGJOR2Q4UkNjZmdweEVrWjVMa0w2WmMyMVlzQ29kYTA4NWpZYWFm?=
 =?utf-8?B?Z0ozak14LzRUVXJNbVVqMnV5Qm9hTUhGQWJaeS9mM1FkU2NzQUtWcUJzR0p5?=
 =?utf-8?B?QVVtc2s3UC9keTJFTXZJRzJ2dHVySGcvc2V6RjMvU3VJUnMvRnBMbk9GVFBr?=
 =?utf-8?B?QmRxUTF5dmYzVGx3OFJQVVYvRXZ0K3NVejMrbzVUQWZZNTk1UnptUzlqcW5D?=
 =?utf-8?B?aGhiaFF3TERiOGszdmdWYmZhUlhMMVFGeHpFb0dqeTRyK3QxaTA2L1RQSGY2?=
 =?utf-8?B?d1loSlhHejZRcEdCMUxjV09iM0NubCs1VFQ0em9ZZHkvZXdDeFpFaDUyVklQ?=
 =?utf-8?B?Q0lyek9mczRBU0pHTVhBdUdEWTRLZFc5TUNycjl1WWptRmVlQnBkTlR3L25s?=
 =?utf-8?B?a3hFM1ROYWl0OE9XQjM3aXFyK3BkV2pkS1pSWkgzOFNveml5RmYvNEI1TUZU?=
 =?utf-8?B?dlNyZUc3emZtL1BDTnVDeWRVR0N2cmd2eUFsSFBpOGFvVVZNdVZjelU5a21V?=
 =?utf-8?B?RHpjTm9vSEdmeGNaQXZIZ2c0UnNJR25mZFF0djZRWThJaExsUWczV01Mdlhq?=
 =?utf-8?B?RXB0U2pOL1lvMjBpTnJtRlNpV2c0Vkx5N1g1M05mbjgvWm9ib1NvU2VjbEkx?=
 =?utf-8?B?WjJqWFhZUzRMdVEySnBCNnVmeVR5L0xBQ1JhdWVOMTlmVjZ2aU0vRlE4RWw2?=
 =?utf-8?B?MGVaa21XQnNXT2JacEc2REhvV1NJa1JXbmZlTlZZQTNGSkdPdDFDK1g1L0Rj?=
 =?utf-8?B?REh3RVdIRmVPd1pSdWUyY2M1cTQvUzUxeUlQU21zc2dQUTJtUytKMno0Ymdy?=
 =?utf-8?B?V09WSWUyYXNIcHZiTFd4UzV0NmtoQVMvNTBPdkduS0syNmd5VFZXakxnOFVk?=
 =?utf-8?B?SEYxRkRsUm5mdS9NYnBFMm1zQ2JWSEdKYnNZcGp5eGxUWjNNZ2JoMit2MzJ5?=
 =?utf-8?B?aUJMSmFCNjVqSmYwY2J2Y2FrTHhCci91RGVLeGpFM2hDc3FiWTNIL2FyZC9Q?=
 =?utf-8?B?UU9Mb0d1OGxVaExVUUYrc0dZZWYyNnFOc3RHMTNzdXBZU2JYcTN3MWRyQjZu?=
 =?utf-8?B?THN3QnJDM3g3MnlSVXBsanpRUEdpTHdscURxK2puR3U0ZFJtVndUaEdHcDIr?=
 =?utf-8?B?MW43Sm94K29GMzVjenRTNUdXY29oSk1ZM0lLaFFXQXhzMVd6R3d0TXNUNGNH?=
 =?utf-8?B?ckwxekFOZEpLRUtoRlpYblpEakpjaUYwVXErcEpzek5CbVJuRzZEc0pMUFE3?=
 =?utf-8?B?aGk4V0x5VXJNOUZlKyt3cGQ1bGhnZ1N2emhadXo1WHdkNHVydXhrQzd3eU5G?=
 =?utf-8?B?SzJJaUptU2hpTE9xc0xXdnplN1pKemVDSUtmNFp5N0FEbUxIWUdOYUdKYkdU?=
 =?utf-8?B?bnEwT2kzdnVibVNyVEx3dHpMUnNDQ3dZVWJwWmlZK2lMYWVUL04yUmJZd1VC?=
 =?utf-8?B?cDlCdENRdTBGb1Y4eUoydUpQUmN3dVRGWU1HNFdlaCtSSDdYOG0rOTdrRmxr?=
 =?utf-8?B?YlVSa3JlakVrUTQrZ2dnNno1YmJLZDliNUplV0wwSWFReThwbmx6eTBxbkZt?=
 =?utf-8?B?Ty9Od0VxZkpmRmp1cWYvcW1QMnBLazJLZE5oTmM5d2diYmpQN0hWck40aURE?=
 =?utf-8?B?S2FWY282b0FYSklaOVowZDNOcmZpdCt6bmZWdjNGK2svbVpHYyt2M0t5VHFD?=
 =?utf-8?B?VWpKSGFxNUNvYXhiNEl5dnp6Q1o1M28xUFBNa2xvSVpSRGh4UG5UeDVYZ0Nl?=
 =?utf-8?B?YzhxaFh6S2JVeUV2YXJYVkdQMHRPNGtqckMrVG1ZTmtXSkhLYjF3dz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ec992706-b92b-4d9d-698f-08df578d5a86
X-MS-Exchange-CrossTenant-AuthSource: SAWPR12MB999315.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 13:47:53.2616
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: u3D7g3CSizGWnOKtLqE1OXHnN9cFmbznUnlrC7FBA6zgSbiePOPxoR4gHggoHwr3nNA4WL5x2udWFX499f8KOA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB7302
X-purgate-ID: tlsNG-d62444/1796996878-4FB4E5FD-E8F701A8/0/0
X-purgate-type: clean
X-purgate-size: 9025
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

OSS Verify (https://github.com/theorem-labs/oss-verify) proves statements
about the fuzzing harnesses of a project, for example that no input makes
a harness crash or fail one of its checks, and reports what it finds to
the project in private.  It builds each harness as a static riscv64
program.  Of what tools/fuzz has today it can build neither the harness
of the x86 emulator, which executes instructions on an x86 host, nor the
libelf one, whose header does not build for riscv64.

This series adds four harnesses that are plain C and build on any host,
and the files that OSS Verify builds them with.

The harnesses could live in the OSS Verify repository, next to Xen's
enrollment there.  But they use internal interfaces: the headers of the
unit tests in tools/tests, and the private header of the emulator.  Out
of the tree they would stop building, without notice, each time one of
those changes.  In the tree they are built with the tools, so such a
change shows in the build, and the fix can go in with it.

The enrollment itself (the repository and branch to build, the contact
address, the report preferences and the example inputs) is a directory
of the OSS Verify repository, and is not part of this series.  The
OSS-Fuzz build (tools/fuzz/oss-fuzz/build.sh) is not changed.

I expect last patch to be controversial: it adds a set of "mutants" that
change the Xen code to introduce errors and ensure the fuzzer catches
them.  Those patches are checked when building tools/fuzz (which happen
as part of regular tools build).  This means that changes to the code
being fuzzed might require adjustments to the mutant patches.

Thanks, Roger.

Roger Pau Monne (6):
  x86emul: move two definitions that the decoder uses to util.c
  tools/fuzz: add a harness for rangesets
  tools/fuzz: add a harness for vPCI
  tools/fuzz: add a harness for PDX compression
  tools/fuzz: add a harness for the x86 instruction decoder
  tools/fuzz: add the build files for OSS Verify

 MAINTAINERS                                   |   2 +
 tools/fuzz/Makefile                           |   5 +
 tools/fuzz/README.oss-verify                  |  87 +++
 tools/fuzz/oss-verify/Dockerfile              |  16 +
 tools/fuzz/oss-verify/Makefile                |  40 ++
 tools/fuzz/oss-verify/build.sh                | 116 ++++
 tools/fuzz/oss-verify/mutants/pdx-01.patch    |  17 +
 tools/fuzz/oss-verify/mutants/pdx-02.patch    |  15 +
 tools/fuzz/oss-verify/mutants/pdx-03.patch    |  16 +
 tools/fuzz/oss-verify/mutants/pdx-04.patch    |  16 +
 tools/fuzz/oss-verify/mutants/pdx-05.patch    |  17 +
 tools/fuzz/oss-verify/mutants/pdx-06.patch    |  17 +
 tools/fuzz/oss-verify/mutants/pdx-07.patch    |  13 +
 tools/fuzz/oss-verify/mutants/pdx-08.patch    |  18 +
 tools/fuzz/oss-verify/mutants/pdx-09.patch    |  14 +
 tools/fuzz/oss-verify/mutants/pdx-10.patch    |  17 +
 tools/fuzz/oss-verify/mutants/pdx-11.patch    |  16 +
 tools/fuzz/oss-verify/mutants/pdx-12.patch    |  18 +
 tools/fuzz/oss-verify/mutants/pdx-13.patch    |  17 +
 tools/fuzz/oss-verify/mutants/pdx-14.patch    |  17 +
 tools/fuzz/oss-verify/mutants/pdx-15.patch    |  17 +
 .../fuzz/oss-verify/mutants/rangeset-01.patch |  16 +
 .../fuzz/oss-verify/mutants/rangeset-02.patch |  15 +
 .../fuzz/oss-verify/mutants/rangeset-03.patch |  16 +
 .../fuzz/oss-verify/mutants/rangeset-04.patch |  17 +
 .../fuzz/oss-verify/mutants/rangeset-05.patch |  14 +
 .../fuzz/oss-verify/mutants/rangeset-06.patch |  16 +
 .../fuzz/oss-verify/mutants/rangeset-07.patch |  14 +
 .../fuzz/oss-verify/mutants/rangeset-08.patch |  17 +
 .../fuzz/oss-verify/mutants/rangeset-09.patch |  15 +
 .../fuzz/oss-verify/mutants/rangeset-10.patch |  16 +
 .../fuzz/oss-verify/mutants/rangeset-11.patch |  16 +
 .../fuzz/oss-verify/mutants/rangeset-12.patch |  16 +
 .../fuzz/oss-verify/mutants/rangeset-13.patch |  16 +
 tools/fuzz/oss-verify/mutants/vpci-01.patch   |  15 +
 tools/fuzz/oss-verify/mutants/vpci-02.patch   |  18 +
 tools/fuzz/oss-verify/mutants/vpci-03.patch   |  15 +
 tools/fuzz/oss-verify/mutants/vpci-04.patch   |  17 +
 tools/fuzz/oss-verify/mutants/vpci-05.patch   |  17 +
 tools/fuzz/oss-verify/mutants/vpci-06.patch   |  18 +
 tools/fuzz/oss-verify/mutants/vpci-07.patch   |  15 +
 .../oss-verify/mutants/x86-decode-01.patch    |  18 +
 .../oss-verify/mutants/x86-decode-02.patch    |  17 +
 .../oss-verify/mutants/x86-decode-03.patch    |  16 +
 tools/fuzz/pdx/.gitignore                     |   2 +
 tools/fuzz/pdx/Makefile                       |  43 ++
 tools/fuzz/pdx/pdx-fuzzer.c                   | 207 +++++++
 tools/fuzz/rangeset/.gitignore                |   4 +
 tools/fuzz/rangeset/Makefile                  |  48 ++
 tools/fuzz/rangeset/rangeset-fuzzer.c         | 521 ++++++++++++++++++
 tools/fuzz/vpci/.gitignore                    |   5 +
 tools/fuzz/vpci/Makefile                      |  50 ++
 tools/fuzz/vpci/vpci-fuzzer.c                 | 430 +++++++++++++++
 tools/fuzz/x86_instruction_decoder/.gitignore |   2 +
 tools/fuzz/x86_instruction_decoder/Makefile   |  51 ++
 .../x86_instruction_decoder/fuzz-decode.c     | 148 +++++
 .../x86_instruction_decoder/x86-emulate.h     |  64 +++
 tools/fuzz/x86_instruction_emulator/Makefile  |   2 +-
 xen/arch/x86/x86_emulate/util.c               |  32 ++
 xen/arch/x86/x86_emulate/x86_emulate.c        |  32 --
 60 files changed, 2489 insertions(+), 33 deletions(-)
 create mode 100644 tools/fuzz/README.oss-verify
 create mode 100644 tools/fuzz/oss-verify/Dockerfile
 create mode 100644 tools/fuzz/oss-verify/Makefile
 create mode 100755 tools/fuzz/oss-verify/build.sh
 create mode 100644 tools/fuzz/oss-verify/mutants/pdx-01.patch
 create mode 100644 tools/fuzz/oss-verify/mutants/pdx-02.patch
 create mode 100644 tools/fuzz/oss-verify/mutants/pdx-03.patch
 create mode 100644 tools/fuzz/oss-verify/mutants/pdx-04.patch
 create mode 100644 tools/fuzz/oss-verify/mutants/pdx-05.patch
 create mode 100644 tools/fuzz/oss-verify/mutants/pdx-06.patch
 create mode 100644 tools/fuzz/oss-verify/mutants/pdx-07.patch
 create mode 100644 tools/fuzz/oss-verify/mutants/pdx-08.patch
 create mode 100644 tools/fuzz/oss-verify/mutants/pdx-09.patch
 create mode 100644 tools/fuzz/oss-verify/mutants/pdx-10.patch
 create mode 100644 tools/fuzz/oss-verify/mutants/pdx-11.patch
 create mode 100644 tools/fuzz/oss-verify/mutants/pdx-12.patch
 create mode 100644 tools/fuzz/oss-verify/mutants/pdx-13.patch
 create mode 100644 tools/fuzz/oss-verify/mutants/pdx-14.patch
 create mode 100644 tools/fuzz/oss-verify/mutants/pdx-15.patch
 create mode 100644 tools/fuzz/oss-verify/mutants/rangeset-01.patch
 create mode 100644 tools/fuzz/oss-verify/mutants/rangeset-02.patch
 create mode 100644 tools/fuzz/oss-verify/mutants/rangeset-03.patch
 create mode 100644 tools/fuzz/oss-verify/mutants/rangeset-04.patch
 create mode 100644 tools/fuzz/oss-verify/mutants/rangeset-05.patch
 create mode 100644 tools/fuzz/oss-verify/mutants/rangeset-06.patch
 create mode 100644 tools/fuzz/oss-verify/mutants/rangeset-07.patch
 create mode 100644 tools/fuzz/oss-verify/mutants/rangeset-08.patch
 create mode 100644 tools/fuzz/oss-verify/mutants/rangeset-09.patch
 create mode 100644 tools/fuzz/oss-verify/mutants/rangeset-10.patch
 create mode 100644 tools/fuzz/oss-verify/mutants/rangeset-11.patch
 create mode 100644 tools/fuzz/oss-verify/mutants/rangeset-12.patch
 create mode 100644 tools/fuzz/oss-verify/mutants/rangeset-13.patch
 create mode 100644 tools/fuzz/oss-verify/mutants/vpci-01.patch
 create mode 100644 tools/fuzz/oss-verify/mutants/vpci-02.patch
 create mode 100644 tools/fuzz/oss-verify/mutants/vpci-03.patch
 create mode 100644 tools/fuzz/oss-verify/mutants/vpci-04.patch
 create mode 100644 tools/fuzz/oss-verify/mutants/vpci-05.patch
 create mode 100644 tools/fuzz/oss-verify/mutants/vpci-06.patch
 create mode 100644 tools/fuzz/oss-verify/mutants/vpci-07.patch
 create mode 100644 tools/fuzz/oss-verify/mutants/x86-decode-01.patch
 create mode 100644 tools/fuzz/oss-verify/mutants/x86-decode-02.patch
 create mode 100644 tools/fuzz/oss-verify/mutants/x86-decode-03.patch
 create mode 100644 tools/fuzz/pdx/.gitignore
 create mode 100644 tools/fuzz/pdx/Makefile
 create mode 100644 tools/fuzz/pdx/pdx-fuzzer.c
 create mode 100644 tools/fuzz/rangeset/.gitignore
 create mode 100644 tools/fuzz/rangeset/Makefile
 create mode 100644 tools/fuzz/rangeset/rangeset-fuzzer.c
 create mode 100644 tools/fuzz/vpci/.gitignore
 create mode 100644 tools/fuzz/vpci/Makefile
 create mode 100644 tools/fuzz/vpci/vpci-fuzzer.c
 create mode 100644 tools/fuzz/x86_instruction_decoder/.gitignore
 create mode 100644 tools/fuzz/x86_instruction_decoder/Makefile
 create mode 100644 tools/fuzz/x86_instruction_decoder/fuzz-decode.c
 create mode 100644 tools/fuzz/x86_instruction_decoder/x86-emulate.h


base-commit: f0afc445e94540f0ebc60905225b11b28da822c6
-- 
2.47.3


