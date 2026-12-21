Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1205606A31A
	for <xen-devel@archiver.kernel.org>; Mon, 21 Dec 2026 16:29:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=o2R/bybr
Received: from list by lists.xenproject.org with outflank-mailman.1544284.1719568 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfgGW-0007BE-9G; Mon, 21 Dec 2026 16:29:36 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1544284.1719568; Mon, 21 Dec 2026 16:29:36 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfgGW-0007B2-5i; Mon, 21 Dec 2026 16:29:36 +0000
Received: by outflank-mailman (input) for mailman id 1544284;
 Mon, 21 Dec 2026 16:29:35 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Roger.Pau@amd.com>) id 1xfgGU-00078v-VZ
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 16:29:35 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfgGT-004Bah-PA
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 17:29:33 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b2953eb-bab6-0a2a0a5309dd-0a2a450a8ebe-2
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 17:29:33 +0100
Received: from [40.107.201.16]
 (helo=CH4PR04CU002.outbound.protection.outlook.com)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b2953ec-f2d2-0a2a450a0019-286bc910ada2-3
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 17:29:33 +0100
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13) by IA0PR12MB8976.namprd12.prod.outlook.com
 (2603:10b6:208:485::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 16:29:28 +0000
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9]) by SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9%6]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 16:29:28 +0000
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
 b=PZMjac0cWnLDsk3rMJW1QTcs4RhnV/lzLOvP+ngMnae2Z7kdDIo6w9pf7ZTt2ptNezUdoptstlAIjduvXUTcLcmHbVbWePZBRlfhxsC+0Fr95w2yD0nTxvDS9nJCpVPYMWpH9THcjZ73l0Tr5u+UpH5KVf2iWBrGrY9h/zezfBzMdzrUKSVqGKgC/5MSqI5zxD/5sPkVl6HIhi4DKt4lx4TiNnuwJ0I9SUlYrB2vUqfk7wpfARdtch2lUk6k2bCL9JjXrCKNe2wS5pm9wMhk4HchhpeHXX+SZcxF+HuCitGwLL4nZQKN6uzX4qXMC3NtUoOqtU4/fWmUIfiZ7hix4A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VL/IGSAWujPwR1J07wuxvL1LTAUao44Trqjd6qI3RZc=;
 b=xVQx2eTE+c9MyuguaI4PSTxSQJq6cVH8j8B/9TeYkyLiKluTIrNjtEG7fg6mUtHp54/1JlFCXIOD/o0raR8MXbud8qqk/5IAKXG+sJigo1xJlRK8tRNx4/To4nNmzXbQtXtXKLs7pIdPUMsdxrXvLEIUIld+d426g9C9t06KG7OgzqeCB7UY0sTW+w0n5J2Tw4D9fxyakuKH6+NPE/L9/eusfKvkqx7labFGU9vW0cY55KtHnKId1kpeysvfMk60CB/Pp64qwkFIwgEuTcKVBNRh0UQgjK4hWs75NCTZe10kTB+NOVQpRLsvLtJVNlvZdly3UQFlhf8FKcuhOg34BA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VL/IGSAWujPwR1J07wuxvL1LTAUao44Trqjd6qI3RZc=;
 b=o2R/bybrb3Llxvu3RoEx++kpb06dy/T5AlRlSh24ilDeXDbLvuHL9/v8D8FnrZ4WVYBYlLUSSGuxB0IzIlbUxMNzyXcG8vtBwts5Lfwz94EmpPHvArFQ6i6SsMe/AdzqT7xEI6r6lQTJVrl5Jp5HB3megbzy7PECWMdhfuwVZsk=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
From: Roger Pau Monne <roger.pau@amd.com>
To: xen-devel@lists.xenproject.org
Cc: Roger Pau Monne <roger.pau@amd.com>,
	Anthony PERARD <anthony.perard@vates.tech>,
	Stefano Stabellini <sstabellini@kernel.org>
Subject: [PATCH v5 3/4] tests/pdx: check the ranges of examples that are not compressed
Date: Mon, 21 Dec 2026 17:26:49 +0100
Message-ID: <6c353c0e5863fbcd99ebbe7d6fe73c39929d0d78.1797869501.git.roger.pau@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797869501.git.roger.pau@amd.com>
References: <cover.1797869501.git.roger.pau@amd.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: CPH1EPF0000054A.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:388::649) To SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SAWPR12MB999315:EE_|IA0PR12MB8976:EE_
X-MS-Office365-Filtering-Correlation-Id: fee5e712-cfcd-4c0d-93eb-08df5f7f951f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|22082099003|18002099003|261026140227099003|10067099003|261026121527099003|261028144727099003|261021123027099003|261022105027099003|261021121427099003|261009223027099003|261102123227099003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	nw5Fr1/LxsuVGQN/mMhdYNAeyenniIL7+3exfGT4X/bkGZoe1Y6Eynrfq7DwCY4FhQl47VSh6bTZIHcTCFzZjA4szDtolH3hp1aHQR5RRpsNoeIq3ZzEtcd5U+gbEVXjvTCgvWD8hkhFKCi/NorboaVU7ZMM5WXyz5MvUiA7CHNyJYvrkeOhwynHOVYxfVl6+FiQrf83oUCMIbIiOsuWJfy5AyidOTAx5NaH7cVYwcG7tud096bUDE5ud8NMKDxcf6YsJkuBurTtEb1PzORw4xNN1x1VoT3sCzzDblxLc6XlMJi+PGdh1FznhqTt00zPqig3PoqAjohUR3Pty6BhqoXzQ0JJTn3XxCeeJh1+TGB9XK0Dtkiyud+BwdW8XKIblqLt57uqFn/676+Jw62zBOcUpPiAUbzfo2fbPldKu3FNOMKM3kYCI9+TlgpPEwi45hYbQriJvpUNxmN2y8ynwRnl53G6cysWALGPtV2HZuulZRFAMNIhPSIV1oX72ATz7zL1qJ3E1sK1NOJMCkPP4TCFbbOiuUJMRG6K7s/EFO9VMUeL0beEHaUujfRR3S9e0/zudjIK+Ylj/5A+gig+cZ97ivDDGtVeKOzf9jvdWX8KeZkmUTtLYA0L/6OV1NcJQGIJSjiTXITAM7v1/zT5vvVmh0y3XMfMJwrDRRGiNA8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SAWPR12MB999315.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(22082099003)(18002099003)(261026140227099003)(10067099003)(261026121527099003)(261028144727099003)(261021123027099003)(261022105027099003)(261021121427099003)(261009223027099003)(261102123227099003)(6133799003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Pa9px0mddirz4IQ02hVRXiHOH02+kb3+08XxXM8HeUWyAsRXWsmqcw+h1G7P?=
 =?us-ascii?Q?IcKUJhe2kUp+R15dwzj7LDJGvPBiutfoRvkreqJ8EE7OwW9y2WdyTlzNc/Ks?=
 =?us-ascii?Q?gjiDLw23CEwJm002D/adDcWBrF+q3Rc335Wg7TWI0Ywm9jeqhlBD6wps6yFj?=
 =?us-ascii?Q?VKV8IlJZz01V4a0fslq00Xt2DoJuFNliH3CRvNzSxE5Dxf3+EEon12WnUnc5?=
 =?us-ascii?Q?ZXr88bLpgFzvJo+9hfTPdbB5pSR4cHPDICayEkXXR3UOuilWrRiAFZkQRlQk?=
 =?us-ascii?Q?3MNy+GsyLSHRQS0x0KmVnk3TFcHkhLIkpZCV6ke7srFr0qcNVkSLDOBRQ9le?=
 =?us-ascii?Q?MZ8nlkUd0dcRV0bpLiZxtrVAQJTlCz1tOPFj21nQ7bPvZ8uZlyr/6zV6g4te?=
 =?us-ascii?Q?GyU+IoO74Kcx8XZp+RjnrpxnmUGtmckBDVmlasztNSSa2MsrnoDYKoVqvx4Z?=
 =?us-ascii?Q?r5oc9NeQLVv4DhMwqd0hfAy5BsQ8KBJ8MnLnXvILSYxT4mwlJOcjYvSo2Vs5?=
 =?us-ascii?Q?U0XiVkl9JcIIyM7dLC+21Hu5AldpP2iBqv0wWpFYOceRrZPSI7Ma3vr2M2pj?=
 =?us-ascii?Q?viNNinkJDvFkYXfX7UyoQJ5QpcZFTaX+mbOEFQUtTFU9CozgsbRTIw7x21Nn?=
 =?us-ascii?Q?DriqekMBFrXj5eQkxAa2oC2YAlEAmZ/QlCe9Gi2c+dz39ow9JUT3Iwsim5ow?=
 =?us-ascii?Q?76JYirAD+MVcOZ1/TbC0lYu/CEIus8qJyRZF+IBxGv7Ep3Fy23Jn0W1LOqF8?=
 =?us-ascii?Q?jjUZ5GO8FQLQVP0/GhQ1FhqC/S02hS0U9qQ9G+reG2lrnB9fEfO0Asirodg3?=
 =?us-ascii?Q?gez9r5EuT5xUcOeVLPuz5LpDYnWHPxir5lpn5JdQKFX2acHMeWGppIK3dYBz?=
 =?us-ascii?Q?wmhW3j4NVCKkAoSd6/jZMTsQ1Pk4e8aWFBiw3vyHkjEUr4HzFkS2V+q8EqET?=
 =?us-ascii?Q?V/sYSJzJnmgMZiLB1kHTr6w/Fq4lFssrxftTM2MltCHVJdkb/lxP98I5heMo?=
 =?us-ascii?Q?/L1YlqlXOR2b+ZmlKURCtFHYuZr+J5s4+pSkxke8L3wTMsQgtI3bvGJaVxhR?=
 =?us-ascii?Q?VvkV80do40VB9d9VqFAgTq44V5mdEmLdOgJms48UkYzBRtiXujavUaQsAykn?=
 =?us-ascii?Q?pFm0MzL2KMoLw9sNCYLRvgCbxqiKicsNIIzSTG545BE1tRUnIwUEj85j7Q00?=
 =?us-ascii?Q?wwxADYW8wkd3naoylgRqyUTcOcYVMJy/1AJOdlfF3JuyEF7ssQ/d0FDpf5fI?=
 =?us-ascii?Q?rMa8/KfTe6+esdbpIxMqr4XbP1OLtI74W6PMsSPXNPJtlA++5DU0y9/BsO+q?=
 =?us-ascii?Q?7JT+uP9LX9X5tB6DO7VWUq7wXXVoUatsMtb5niCqrzd4dKrx6FOchoBCHx/i?=
 =?us-ascii?Q?2tiNsOJ7+ZiJhUdztKeQMduokOj/Ix8BbXWQZXqUosS1I/D3SayWSf5QEbOB?=
 =?us-ascii?Q?vBcfZpvphOOUEpLoFAbmyROAWWj12PPtg3KQerrRs+d5fwADrGSBNcd9AB2Y?=
 =?us-ascii?Q?nq3N+3U2Dh7fnk1v8YQaSvesmkiDvWTYSURIgD9KMRmT3YxyHOyI7QqK9RAn?=
 =?us-ascii?Q?w9ranDAWPy8y9wiS+Cv13Axrx8bT1QYMuf4y9zcUiSkr65DURtwxigzjGzd/?=
 =?us-ascii?Q?zdafotD/MWLP7pu6UeJ8BVETJX+5KDoIETl6oxASNfHWvfbIPchO4yyPx2Bx?=
 =?us-ascii?Q?lc+LLxE8DqqZjCsVZz+L8KWy2AuRyTSyqF1QPGs/VVJxx6Pa?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fee5e712-cfcd-4c0d-93eb-08df5f7f951f
X-MS-Exchange-CrossTenant-AuthSource: SAWPR12MB999315.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 16:29:27.7821
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ApTpMC3XRDPLf/aZLpZOPVvSoBvC7EgVb/t4S/zHG7D0euBKDtpHct0137YfDzbEjKfIP3D9OTpNsDDraC5ZvQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB8976
X-purgate-ID: tlsNG-4011c0/1797870573-5A7DACFC-36C6956A/0/0
X-purgate-type: clean
X-purgate-size: 968
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The checks on the ranges of an example are only done when the example is
expected to be compressed.  They hold without compression as well: every
page is compressible then, and a PFN and its PDX are the same.

Do the checks for every example.

Signed-off-by: Roger Pau Monne <roger.pau@amd.com>
Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>
---
Changes since v3:
 - New in this version.

 tools/tests/pdx/test-pdx.c | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/tools/tests/pdx/test-pdx.c b/tools/tests/pdx/test-pdx.c
index abd7e043251d..7ba6b0427dcf 100644
--- a/tools/tests/pdx/test-pdx.c
+++ b/tools/tests/pdx/test-pdx.c
@@ -252,9 +252,6 @@ int main(int argc, char **argv)
             continue;
         }
 
-        if ( !tests[i].compress )
-            continue;
-
         for ( j = 0; j < ARRAY_SIZE(tests[i].ranges); j++ )
         {
             unsigned long start = tests[i].ranges[j].start;
-- 
2.47.3


