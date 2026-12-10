Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51FA7606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 10 Dec 2026 10:50:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=cYr1OvEb
Received: from list by lists.xenproject.org with outflank-mailman.1521171.1708696 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbbjC-0003A7-1F; Thu, 10 Dec 2026 10:50:22 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1521171.1708696; Thu, 10 Dec 2026 10:50:22 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbbjB-0003A0-Un; Thu, 10 Dec 2026 10:50:21 +0000
Received: by outflank-mailman (input) for mailman id 1521171;
 Thu, 10 Dec 2026 10:50:21 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Roger.Pau@amd.com>) id 1xbbjB-00035m-GV
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 10:50:21 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbbjA-002lTZ-Ta
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 11:50:20 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b1a83e7-e002-0a2a0a5209dd-0a2a4505dada-16
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 11:50:20 +0100
Received: from [52.101.52.14]
 (helo=BL2PR02CU003.outbound.protection.outlook.com)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b1a83eb-4cb1-0a2a45050019-3465340e07ba-3
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 11:50:20 +0100
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13) by CY8PR12MB7729.namprd12.prod.outlook.com
 (2603:10b6:930:84::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 10:50:17 +0000
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9]) by SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9%6]) with mapi id 15.21.0688.011; Thu, 10 Dec 2026
 10:50:17 +0000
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
 b=Q9mExfUZwrqqzs9a7Eny+qYOp1vC+HIUz3NCa/4MFXZeBjLROdOJ7RsMaFqBwQrOyXVvisULqAmju5yz4ps4Lasyuau2tZa3YhYf5S6WuYctJfW9W0lc2kldisLz15KHUoNQViFMg7GbU7VoWTjd3ZVap0pN2tKHqcRdOfXBLXmqI34aJYANh4PUBg+sfDRMxCuKJuEfmcqnisMddDsw8d81RLUAudOr8ritjNwZy9qw9ag8SylXDL0rmHzfirsPTku7WS6c04uIAye7vYMLxfXIG72FI0kk8/+NJ4JcgiChZTEhFbF2nmMpVFV2lhLTpSoaURK6WVkO7qNVxorvQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uBLwijaIB+3UToulh/Yf3fvUoOZaMuWknshoTP4117c=;
 b=b9in2o4T/yJiT8dyRseLhURFNS9HcfKdqZann+3Uc/Rgl0msc5C1cKnonJnaEWPPPqNjXMIGAwTrfGRItQUNXinvp2xy6N+ISJ5w/+9ngXLfNqSNbXYRVMVWNxYOn1r6GM1RZ77aK9uQfZo7BLVtTUM0TNpPTLqfOrs75x59+HvHFBYGc2hAidTOiTHpnlGukFhvtF3yJ88psO7hitjUOpfQoklf2POzUJKsvbQd8BKd/nwUCqBe5q+JGUJKLSrT7kmk7mcCJZjjQWPsqDNbtA58QJsh44p+0++FWFHTcQKpWioSfY3rN2Ks7E3C8uzddphmGXVbqlXhNxKgZkCDbA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uBLwijaIB+3UToulh/Yf3fvUoOZaMuWknshoTP4117c=;
 b=cYr1OvEbFKmSGOZUnOoC2cOAftYYEH7F1XofdsByk8A1XiEhra7y3m5YaeUJlb2kbNMGpTS9HQ3We9Jv1W9IdOvq9HxA1w99T4yLTGarV22T92TKywO0W+wi+yU1C5JvoaKOEUAzs+pOrcFpaYAAapFD03KC01B0PowKK4sDT+M=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
From: Roger Pau Monne <roger.pau@amd.com>
To: xen-devel@lists.xenproject.org
Cc: Roger Pau Monne <roger.pau@amd.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Anthony PERARD <anthony.perard@vates.tech>,
	Michal Orzel <michal.orzel@amd.com>,
	Jan Beulich <jbeulich@suse.com>,
	Julien Grall <julien@xen.org>,
	Stefano Stabellini <sstabellini@kernel.org>
Subject: [PATCH 1/2] xen/domain: refuse soft reset on dying domains
Date: Thu, 10 Dec 2026 11:47:14 +0100
Message-ID: <20261210104715.42416-2-roger.pau@amd.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261210104715.42416-1-roger.pau@amd.com>
References: <20261210104715.42416-1-roger.pau@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: ZR0P278CA0168.CHEP278.PROD.OUTLOOK.COM
 (2603:10a6:910:45::23) To SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SAWPR12MB999315:EE_|CY8PR12MB7729:EE_
X-MS-Office365-Filtering-Correlation-Id: 44920077-56e2-4746-a077-08df56ab609c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|376014|1800799024|18002099003|22082099003|10067099003|261102123227099003|261026121527099003|261026140227099003|261022105027099003|261021121427099003|261028144727099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	UW1TySIueaJLCXksOS4IaMOk9j1CZ1PHzwpge98mS+xaQ9KTc1KE1olT06fMJL4c6QiGM7MGCL/9ShM+USeLIQbMNvOeiQ5hKR6aawqh68WGnlGLpI1UKTjXHw8QDv/GKIo/Nb7CH7Ln0QNSAcKrW1axjplPbC82y/lzw9dAoZpbwITcaDfMWWmpd7NcrCq81iLAZvbK58lYWumUJEgYdhmAdUcXLlWh/Kpw7WE77iTPkZx4aLdx3EMpy8a1CO5Ac5SWXJq0u9K5kSxy7pCIfQo8IEmGuLS3MfrEa9WE4HmmDHkbFpk36N/5f7hGmNPacBqHp6q52lSUPF7GaOHhd8UH3RQ2AzKicBX5RSOpNXUaP7GIFfpmNUkt/1c4EM/Ew9tdGFz40sH1T23nm0qA+2NC691T/MkLI2/YQMo4f7BvEw7k3csc9N/e2W+w75lZMtZzEzR33Vw88NyD+aEKCPEtywlt09xxWVBUyed2HfD7He+oOXoa2S4MSCzZt9ceF57e/bHY5QLv2rAdCQsUU+/uayygfYWE/q2m8L0H/lPUvH/blaJ+B72qpw+Zey4wSBqZiEG/4B/84F1TrfJux1y599s2n11qATMrvYSUE8Z7wOD/jDv3TkHE1sw/3G/igFM+ywKv0cEaCP6sq3fma7RQSrQtKdW7lO9xDQpGMMs=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SAWPR12MB999315.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(18002099003)(22082099003)(10067099003)(261102123227099003)(261026121527099003)(261026140227099003)(261022105027099003)(261021121427099003)(261028144727099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?MWdvdSszck12REdLTlcwSzF1T2dlR2lXUlFRdjdtSG1XWVpKaFVFRGtCN0hB?=
 =?utf-8?B?ZmM3SHNzOHpiQVlsMGFOMEdudjU1cWhwcEUvaENBdDdJVDRIQWhHU3MxNVVC?=
 =?utf-8?B?VE9BVFVKWTF3TmVmV1ZobDNHUmV6TXgvSnE5RGR5bkI4WVo5WE50dVBNQkNY?=
 =?utf-8?B?VnVQb0hQbms4cS9DZGxXK2Z2eGU3UzFpT2llc1RUVnp0aFJhQlZOVzlIN3Y0?=
 =?utf-8?B?SUwzQTJRT0UxYk1jdUgxS2oxTVlKb3ZWRGFqK2VCWWFtOStOK2I1U05JOUdz?=
 =?utf-8?B?NlNrMWhFRHc4eGVoT0lDRi9BYzhwWDFwVXRiQmRIcmt6bUdnSUFYZTZWdjls?=
 =?utf-8?B?Tm1BdFJJck41Sk1vTGNUTXZROVJiZDZ2VXdMQmtYRmxkeG1pR25YQkNaUlY1?=
 =?utf-8?B?TTlJbzk5eEIvTXBXNmpuUjVwdkxjdnlUZ3FMRTgzS242ZURyZ0oxbHpaWUJa?=
 =?utf-8?B?UDlHRC8rRit0K2sza0FrQVpCWXNYaER3UDFFaFNkTWs0Ti9HYnlXa1lCOGhJ?=
 =?utf-8?B?WmVmVnVtakZKWlh3OEZtekY1cndpckI0V3N5cTZ6aGlyOGlIbGNBUWc1YXNn?=
 =?utf-8?B?U0ZQSzE5ekQ0elNxTDkyc0FLN3FNeEtYRzZGSDRLL1NJczBLM3FoSllZRStT?=
 =?utf-8?B?KzFLUWpKUUNIdWZMcGVVS2hLSlc3b05zWlhldXIzQWVoNmFsT0FFZi9YUlMw?=
 =?utf-8?B?bExBcUM5MnVSOWlCZHFQOThQUGtZVWZlQlpVajlhdlcwTU9wZmk2VWhsM3NG?=
 =?utf-8?B?YmltVTRVRWVlNFV6RTFVRVFWQXJrVTF6NFhqSnZ3Z05WRWlVUndSL2lJbkZL?=
 =?utf-8?B?SkJFbU5jemtmNzJHdXFNVFVqVVMxTGxkMjN0R2RvKzhHdEcxZGdROGpxK1VC?=
 =?utf-8?B?Y3U5OFM1aGJURlFscmFpT0tvQVEwZ2JTUVVTcUFtQjc4NDVlQTN3NEpKYndM?=
 =?utf-8?B?RlJsek9Yd0MwVkVTQklOdXcxWkYxV0p2T3dBVEpHK1ZqQUxlWFZja21iZ0Rj?=
 =?utf-8?B?dnphd0tVazFleVVLSWhCT2JTcm9heG1idEttL0RzSVRWMURkb0U1YzNxTU4y?=
 =?utf-8?B?OFRhclIvUDc3R2pzdjVvdEtPeThUTTRrYVJSUVNBam5mZ3hrai90c2h5NzRm?=
 =?utf-8?B?OGI2KzJ3d2FlT0U0OUxsMjFFSjhQb1ZqcUpsbitIVm9hM21UTW54Rm11V1hL?=
 =?utf-8?B?dXVNOUdWaUlHM0xaUy95Q2hQWXlSVE0vRjZxdWdMaU9sNm1GcmczMlJ0MVZC?=
 =?utf-8?B?SzVEZzE4MUZPdld2NUw4RWkvWUhmN0xxTWo2WnA5RWdkVnJXTnNGeHQwVWd2?=
 =?utf-8?B?S3BWcWRuUWFjVWpUSXV1a3dnODAzVmVJbUhJL2RZYXExZlVtUjI3NkJTV25w?=
 =?utf-8?B?dFJOaHQ3Q1JWcTIrWmhuU2dNUXV0VVlVTWNVa25PTjExa0ZnaklReCtubDFM?=
 =?utf-8?B?Z1lCa0xQU2t5MmtrWm1pTlIvbS83djFBRUFKRVhBaHEwbmdUTlBrL2g3RVNq?=
 =?utf-8?B?ZlA5c2JSWWlyOGVPUDBZL09qdExGbWxGb3pGTzM2d2Zsb0xialA3MWpJUVl0?=
 =?utf-8?B?UlJXV2ZHQkNaeEJOTVppM3FCMm91bTlQS2hNMDhXa1NMUzB0emxVS1puUXp0?=
 =?utf-8?B?TW9GR0FZcmRjTkpzdU5sZFFTVVJSSisrTndyaEhxdTBYM2lhcEdKcUc0V3Nx?=
 =?utf-8?B?TG91RTZEb3VnSzBrUHlIQjVyVXBjcFVwVmNLWUgycEg4RnJ4bDRzb0NraTNO?=
 =?utf-8?B?R2RLVE5Cb1NPdHdPQzhpNUZCcUZrdUxRNzFxMElpdGxMRTdnb1gveTdnNTBF?=
 =?utf-8?B?R1JVUitHeU5wTEFxRUNpTE1QcFZudDdWZHJxSWJ4dTNYRENGSHJmT1dBSjl5?=
 =?utf-8?B?NjRqcncwUTJSSnMzcW4yNFhMdDFzWGN6ZlYzcVhybnBSS1lCR1pqcEs0amdF?=
 =?utf-8?B?TWlMQXg5ZDBTOFV0aVlJS3Y5ejRnNFB5SEE0NGZmcGptUEtUVno5U2FNcHU4?=
 =?utf-8?B?cEVCRkRVZm5XNEhuMFd4UXJQVDJGYnJHbDF5RGdweXFkamhSMVRHMkt2VFdT?=
 =?utf-8?B?RnEvdjFZaGYwWDlYallPMGN6N1FJVFEzR2QyeXg1am1qeThQZVkvK2VrTGhr?=
 =?utf-8?B?ZmlHRzRSR0JHdUZaMTFYeHVvTjhkUlo5T0RrWG44UTBILy9UQlN2S21VNUl2?=
 =?utf-8?B?dmFCczJqczVRZTgwdzRPSkJyZDZKQmVkUGtOSGlHeUVMVndXRm0wVzF4RVZO?=
 =?utf-8?B?ei9kSFFDamRYanVCdThld1d6TnNNSnJ5cS9idnZLVHlVTXEzc1pQOWRkWjZz?=
 =?utf-8?Q?lm8NUOBAUxXOSmRQn7?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 44920077-56e2-4746-a077-08df56ab609c
X-MS-Exchange-CrossTenant-AuthSource: SAWPR12MB999315.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 10:50:17.2357
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: pUrbhZsMeO+Tsm0wEoyptIFmB9m39P2sVV9Uuq1XJqxSEpBw8hfi26MV5JxXEFAKYpBJ4K2sBkNQyQpTDIMUfw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB7729
X-purgate-ID: tlsNG-c201ff/1796899820-73CB82A1-C39B07F5/0/0
X-purgate-type: clean
X-purgate-size: 679
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

There's no point in attempting to do a soft reset of a domain that's being
torn down.  Refuse the operation.

Signed-off-by: Roger Pau Monné <roger.pau@amd.com>
---
 xen/common/domain.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/xen/common/domain.c b/xen/common/domain.c
index bf2cde44a81c..d3af6452fbf6 100644
--- a/xen/common/domain.c
+++ b/xen/common/domain.c
@@ -1784,6 +1784,9 @@ int domain_soft_reset(struct domain *d, bool resuming)
     struct vcpu *v;
     int rc;
 
+    if ( d->is_dying )
+        return -ESRCH;
+
     spin_lock(&d->shutdown_lock);
     for_each_vcpu ( d, v )
         if ( !v->paused_for_shutdown )
-- 
2.55.0


