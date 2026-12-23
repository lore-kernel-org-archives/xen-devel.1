Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE300606A31A
	for <xen-devel@archiver.kernel.org>; Wed, 23 Dec 2026 23:07:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=CT257/ir
Received: from list by lists.xenproject.org with outflank-mailman.1547119.1722118 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgVQO-0006pf-HS; Wed, 23 Dec 2026 23:07:12 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1547119.1722118; Wed, 23 Dec 2026 23:07:12 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgVQO-0006pY-EV; Wed, 23 Dec 2026 23:07:12 +0000
Received: by outflank-mailman (input) for mailman id 1547119;
 Wed, 23 Dec 2026 23:07:11 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrew.cooper@citrix.com>) id 1xgVQM-0006pS-Rv
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 23:07:11 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgVQL-007f8Q-Kr
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 00:07:09 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b2c5406-8faa-0a2a0a5109dd-0a2a4503992c-26
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 00:07:09 +0100
Received: from [40.93.195.8]
 (helo=SN4PR2101CU001.outbound.protection.outlook.com)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b2c541a-b64b-0a2a45030019-285dc308f503-3
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 00:07:09 +0100
Received: from IA1PR03MB8288.namprd03.prod.outlook.com (2603:10b6:208:59e::6)
 by MW5PR03MB6930.namprd03.prod.outlook.com (2603:10b6:303:1cb::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.12; Wed, 23 Dec
 2026 23:07:03 +0000
Received: from IA1PR03MB8288.namprd03.prod.outlook.com
 ([fe80::b5ee:28c6:e04b:5599]) by IA1PR03MB8288.namprd03.prod.outlook.com
 ([fe80::b5ee:28c6:e04b:5599%5]) with mapi id 15.21.0731.011; Wed, 23 Dec 2026
 23:07:03 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=citrix.com header.i="@citrix.com" header.h="From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck"
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=e+PlgKw9oEQekUaI/xZrgPZF/pyD37NkR6hY6TcSu5lOBjX7GFgcB2aH1FG6iiLPgpHlF2T8spGKSNlBRXNsg7Wvh9zne9pbUpThd0zMOguLEED2DkHVLfIAKiPaScKouoM3xg70rsPTUIXc1jFjY5+K3PIvG2UIq1ez6+fEIzlQPUXo6juJX+BCm0+Q1h4ccYC63H9Nciy5xEE7HcxKeJM2ZSlkPQq8P0gufTPXhqrHEIoNqwkaGmQprwghxWKrE3JUEBlMNNW+CPZohTRotEEgeHd4sVUA/0y8aNscA7RZd4hSYkHuSr2PPuE2825KNXjeTDicHtmlxepjTZO+Ng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tflnzJ6zq4x1SsGlmn/nm3jYouTn7LkqVnNtFAWbZoY=;
 b=Lc4ab5idCGWCjnvtvqZRq62cLWAFyTz3AVfzg3hyNeij+Gx6L7Dqttwwh0UIy+UzzzfX9o7mGzm9Acbx5omDWBxzzhApMrvRUcNBhuUcURs1Exnl9uFrBSx1iEJlqQ8vVglcB9zPPGMkHZYvh5a+q6tj61sf+gHPe54xYrDbRS7TCVdznoH7LDMyTrZu+kqEBmtax8r9UChY8R+MX2hVrDGN71i5e5IKzmW8nBwTzEOABScnIxGyCq2miGWEFc4IUB07ZONqNJIgl1k4y8HfUxo77/++b/lVfuAowBiDxnOP5ASxkAZTdM/6Hz4uZCn3VirRCXuG6DlW81hirRqqRw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tflnzJ6zq4x1SsGlmn/nm3jYouTn7LkqVnNtFAWbZoY=;
 b=CT257/irn/IF7MYKd2gccrEvm3OSOTLFIXo6jMDMfwPrssaYORl2RJuO3cWGBkSDF4wDdzMNG+xfl3A2pgech6XiybR9viCBOj+5tPpi37IThslo5NULDiWkzFU1c1wIdAPb/dwWUcSCdREr88CcUYYxVufq2s0OOGiGw+TEUPM=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
Message-ID: <73580ed1-6c1f-4676-95bc-7fdb757716b9@citrix.com>
Date: Wed, 23 Dec 2026 23:07:00 +0000
User-Agent: Mozilla Thunderbird
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>,
 Bertrand Marquis <bertrand.marquis@arm.com>,
 Jens Wiklander <jenswi@kernel.org>,
 Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>,
 "michal.orzel | Guest" <michal.orzel@amd.com>
Subject: Re: [PATCH] xen/arm: optee: pass Xen's client ID when probing OP-TEE
To: Mykola Kvach <Mykola_Kvach@epam.com>,
 "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
References: <20261223222412.1055675-1-mykola_kvach@epam.com>
Content-Language: en-GB
From: Andrew Cooper <andrew.cooper3@citrix.com>
Autocrypt: addr=andrew.cooper3@citrix.com; keydata=
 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
 6+ahAA==
In-Reply-To: <20261223222412.1055675-1-mykola_kvach@epam.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: LO4P123CA0653.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:296::23) To IA1PR03MB8288.namprd03.prod.outlook.com
 (2603:10b6:208:59e::6)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA1PR03MB8288:EE_|MW5PR03MB6930:EE_
X-MS-Office365-Filtering-Correlation-Id: 3db34ec7-7b28-400b-6aad-08df6149752c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|366016|23010399003|22082099003|18002099003|10067099003|261021123027099003|261021135927099003|261021121427099003|261009223027099003|261022105027099003|261102123227099003|261028144727099003|261026140227099003|261026121527099003|11063799006|56012099006|6133799003;
X-Microsoft-Antispam-Message-Info:
	iZU+2EgAYUSL3LOHRxZphV9z8Nu4UHNsxC9rvmyWgqAKxPT7B9t0yrqqadi1EVy2GXFkLPSRbr5FzealHEQpDsg8txkFnxdztueSXBuOTeK1vKjc3dwx0CnHT2+lLOXxbgq/mSh3swTJIinjCz9C5+PvPTGEligv3NQtt00aW80NPK2fVkkyFl0gRzcN5bQ703oGkLi0WAooEQmfuWLViEN6TTvWq/hPhSBUJROAHwCPwMdrJWAipy+ouJbTgHJYPyYlT0sGTW21r623zKWmYwE/0sc/a+8CEGeNDlQwHyHLdNK+Uycef6Rfdi6fRujyeDH2vsZ6puI4IABXyPnwCGFKwhNrYwUXMDYS3nO25HAyu/zjqYMM+yVT6Q+JnXKTCzjuIdl/2SwLn73zB9//d1kW9cJkilmg04At6O3SppP3TJe1/HThvO2s9j2tmzqFx9clPevu/EiqzHToy1opCbRqPtovnB3GfoAR5ByTMccK7I16bs/4qwiGsxMvkJ4ZDbkfSHwsXVEdVvZG8Nb4aJSfg5VpfCpXZWifdxFyP4R963k0ScBqW9gAwZoier3jPsDjtAgt8GX48sdfU211VTqFAg28TYvN4KYHA5gSPzNuTuRkZCkxQp7U+Z1i551n9syTR8intE5uxDwaATNe2tQ5vQwuVbZ10nEqAWTmSJU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA1PR03MB8288.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(22082099003)(18002099003)(10067099003)(261021123027099003)(261021135927099003)(261021121427099003)(261009223027099003)(261022105027099003)(261102123227099003)(261028144727099003)(261026140227099003)(261026121527099003)(11063799006)(56012099006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Wk40V1N0WE1QS0hYNzdReURYM1plU3dmWWFDM2ZXS2g3eXJzR1dBblBOclZJ?=
 =?utf-8?B?RjZ4TzZFZUFUYlNvVHU5eWc5cUQvK0YycnF6WkMrQkNQV0MxNG9JUGVCR2F6?=
 =?utf-8?B?MTd2a3RvaGh0RDk2TjRJWGphV1Y4cVVMMmQ0VEtQZkx3N2oranR4N1JFeXYx?=
 =?utf-8?B?RkVTUVVkNldndTl6NGl3d1A3eFFLbW4wLzNVcm50cUl5d2x3QVkybDRhS1Fm?=
 =?utf-8?B?aGY4Y0dlbUlsYTg0RG4vdDd3Z3Q0QXpFK1NuQ2c1NTVOSVdBM0k2QmZjNHlx?=
 =?utf-8?B?QTVTSGVPV094T243bEZsMTl2MVVJd3haT0FRc0l6UG5JUHZ4Y29BSC9tZ2t1?=
 =?utf-8?B?RnB2MFVKSjNQVUJOdlJkdTBPLzRraTVud0d1RHk0RUpGbkw0RVNpZDdGR3Fz?=
 =?utf-8?B?TTFYRVhwV1FtU2huU04rS3M1Sy9BTFVGOVQxbisxbWpUeXl3SkdJTDRQNnBq?=
 =?utf-8?B?Y1BuOFJuRFNDWk9iT1JrYnNZaVFHSjRoMDZUL0toaTJFZ0hueDQrWWdtU0I3?=
 =?utf-8?B?SWYvM1g5c0FLOWZEeVpZQWRha0hZWnQ5aEdwaDFkRlZzSGlTODRKa2IwbVZQ?=
 =?utf-8?B?L3BEL3QrOFpiNWdiYnpqVGR2enBYeHlZandqcjY5c0M5WXQvY1pKRkhrbU9I?=
 =?utf-8?B?UTdNblBTNWRQbzNESHFaQ3ZlSWdTbGx0ZmFYbzY2U2w1SG80TzBoajg3TTJy?=
 =?utf-8?B?SFV5UzZKcG5xQzBLdm9pT0pmMmdlS2kyYmEvYVVDM3RxcDhScXB4SHNDeUF6?=
 =?utf-8?B?bWJLWWhKdWJmWnZiWXlRZlJBQUh4bGNnVU9lWEN3NkxYTTVvYVRvOWkvcEhX?=
 =?utf-8?B?KytBR29USm8vcDdtbTRCUmcwZUdEdktWaE1uMm50STlSVnJqWU90M1hQaDEy?=
 =?utf-8?B?LzRFQnExNEQ5czdQNkdmSDVRMkNJalRuMFVtWisrMURuZ1grYXZ0bVdSL2hG?=
 =?utf-8?B?eXpHbXlBZkZMMWphM2dCSmhBa08yZ0xvSDVUT3A2T0o1UGRkTTVsdlZWekFa?=
 =?utf-8?B?a01ZY3FiMXlQOW0xTkNGeGVIaGVIM3J4Tit0bk9SSUNyQ3FPMGp4MndOVys2?=
 =?utf-8?B?cCt0cHZKdW5VaTRWQ1FpRDRTcnlyam52YmRjaVhKbTg5eElTVENXK0tkdlgr?=
 =?utf-8?B?TEFHU25UYVhlVFZrYVltRmhtcHF0Z3QwVjJFUk5nY1gwZDhXZjlacUVHajha?=
 =?utf-8?B?RlA0ZmIyZklORjdyMG84RW4wM3hlMEhNYzAxdVZHOCtlREI4OFc5ZVdqZTU3?=
 =?utf-8?B?UXZIVEFGZ1ZXRGx0a1RUVDFHeEs1aU0rVXYxY3FmOStWOTVQZnJUK3NZTTNZ?=
 =?utf-8?B?ZmdTQnJKejNvK1Z6ak9MTi9xbHJxc0QycFVzM2RsOHMxdTM4MVU2Zmt2dllq?=
 =?utf-8?B?SEdZUHFoZkp3OTdjK3hMQzNGeFd6U0ZZOS9WbG96RzFYU2hNZTRHRWMySnVL?=
 =?utf-8?B?aGxNNXNOTGFHdm5neUdSc2ZnV0c5NVBNUVRjQVdFbXZVN1VVZktyQ243NUV2?=
 =?utf-8?B?ZFdDSzdEQ3d1blp5VTdrNHRyOVFLZnhLeDlVL0poZWpRYlY4ZExubFE2ZlJF?=
 =?utf-8?B?bXIyMThKQ0M4bnM3QjVHcnpKR3VuSmdjNldOeWVESmp2Q3RlUERXOFBJZVhs?=
 =?utf-8?B?ZTFrNXRRWitSWkxTVkpydnhDNGFvcW15MmtkUmg3b2J2YVdUQUdVYkdyRHpH?=
 =?utf-8?B?QUwvZTZURE1ETVdQWHVsa3M4T1FLZHVFK1NZdkh5V3puVFJ6TEpwdWpJZDN5?=
 =?utf-8?B?cEhraTBaK05zNHdLdUdObjdOVkJtVTB6UU53anQyNDNSUmorRjVWWGpxU0Ru?=
 =?utf-8?B?bE5JWXEzT1hJSWRRZ3FhRmc2ZEFmMk9aOVA0RUlGelNPMldpTmczZ044MHRM?=
 =?utf-8?B?R2RrR25qb2JZVjljdzZNUEV1MGFHd01LVmNjVC94aHJ0V2NnY2RFOFRJd3hp?=
 =?utf-8?B?YjFsMkVPd211eExYSG5iY0crbjdCWEVwMjd1cGE0ZXgyWUFtMnFNM3BIcE05?=
 =?utf-8?B?ZXZDdUZnUWc3OXJoRE8xNFhCc041ODRoL0VmK1RhR3MzTEtvcldUWUZkaHJJ?=
 =?utf-8?B?ckk0ZGZsaVhMaXM0WXNCcVBDcm5vVm5iZzQ5Y3lzeGdSU2xBUnVtM0tKUlRG?=
 =?utf-8?B?SnV2NFRjRVpxd0tCU2NKcEIzTmRkWW1abGNUN0lqenZMcXluQjdsanhmcTM3?=
 =?utf-8?B?UzRMRUNwb1ZPcXFWb0hqWXFET3dISi95dklOYjVpRVN4R0RTWHIvb1RjZTgr?=
 =?utf-8?B?RkdoU0d3R1gwdlY3SVFnMVlJTmM3SDh2ZHgyVmQrcFVTcnBYOFp0bG5jWHor?=
 =?utf-8?B?WUhSOFBHOENMRG1xSmJGd0Z0K1p2WDN1aHhzTElaWGVHT0VBL2lHdzZXdXdQ?=
 =?utf-8?Q?K5VWSZDRoD/uJ6rk=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3db34ec7-7b28-400b-6aad-08df6149752c
X-MS-Exchange-CrossTenant-AuthSource: IA1PR03MB8288.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 23:07:03.7736
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: fFRRwZHR7IQrn1egaDABMY9uop7UHvLmFx825OBnuoey+lBEgqrL/Pw8p68vvQMAeJI5pmpJ+K/vklJkhADxnxEXXqZYPP3ZUO/mRjrtXic=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW5PR03MB6930
X-purgate-ID: tlsNG-33051d/1798067229-A0A5D87D-D41BCC06/0/0
X-purgate-type: clean
X-purgate-size: 7373
X-Spam-Status: No, score=-18.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 23/12/2026 10:24 pm, Mykola Kvach wrote:
> With virtualization enabled, OP-TEE checks the client ID in a7 even
> for UID and thread count calls. Xen's ID is 0. If a7 is non-zero
> before any guest is created, OP-TEE rejects the call. Xen then
> fails to detect OP-TEE and panics if tee=optee is set.
>
> On Arm32, arm_smccc_smc() sets only the arguments given by the
> caller. On Arm64, optee_probe() runs before alternatives are applied.
> At this point, the old arm_smccc_smc() used the SMCCC 1.0 helper,
> which filled missing arguments with zeros. Commit 1b5ff89cc33d
> ("xen/arm: Rewrite arm_smccc_smc() for arm64") removed that helper
> and exposed the bug on Arm64 too.

Oh, that was unintentional.

>
> Pass 0 in a7 for both calls, as we already do for
> OPTEE_SMC_VM_DESTROYED.
>
> Fixes: 2e35cdf9b2ca ("xen/arm: optee: add OP-TEE mediator skeleton")
> Fixes: c688a8afb264 ("xen/arm: optee: add std call handling")
> Signed-off-by: Mykola Kvach <mykola_kvach@epam.com>
> ---
> Tested on Arm FVP with TF-A (opteed), OP-TEE with virtualization
> enabled and tee=optee. The same test passed on Xen 4.22 and on the
> parent of 1b5ff89cc33d. It failed at the UID check on 1b5ff89cc33d
> and on xen/master (6dbe0f67f1cb).
>
> With this patch Arm64 builds booted. Dom0 read the UID, exchanged
> capabilities and opened and closed a session with device.pta. Arm32
> builds passed with and without debug.
> ---
>  xen/arch/arm/tee/optee.c | 10 +++++++---
>  1 file changed, 7 insertions(+), 3 deletions(-)
>
> diff --git a/xen/arch/arm/tee/optee.c b/xen/arch/arm/tee/optee.c
> index 6e29074e8b..7ffc2e04f3 100644
> --- a/xen/arch/arm/tee/optee.c
> +++ b/xen/arch/arm/tee/optee.c
> @@ -178,8 +178,12 @@ static bool optee_probe(void)
>      if ( !node )
>          return false;
>  
> -    /* Check UID */
> -    resp = arm_smccc_smc(ARM_SMCCC_CALL_UID_FID(TRUSTED_OS_END));
> +    /*
> +     * Check UID.
> +     * OP-TEE expects Xen's client ID (0) in a7 for all probe calls.
> +     */
> +    resp = arm_smccc_smc(ARM_SMCCC_CALL_UID_FID(TRUSTED_OS_END),
> +                         0, 0, 0, 0, 0, 0, 0);
>  
>      if ( (uint32_t)resp.a0 != OPTEE_MSG_UID_0 ||
>           (uint32_t)resp.a1 != OPTEE_MSG_UID_1 ||
> @@ -188,7 +192,7 @@ static bool optee_probe(void)
>          return false;
>  
>      /* Read number of threads */
> -    resp = arm_smccc_smc(OPTEE_SMC_GET_THREAD_COUNT);
> +    resp = arm_smccc_smc(OPTEE_SMC_GET_THREAD_COUNT, 0, 0, 0, 0, 0, 0, 0);
>      if ( resp.a0 == OPTEE_SMC_RETURN_OK )
>      {
>          max_optee_threads = resp.a1;

I found the need to pass gratuitous zeroes be an anti-pattern when I was
fixing up the underlying asm, but left it alone at the time because I
was already fixing a regression.

But, as it's come up again, surely this is better:

diff --git a/xen/arch/arm/include/asm/smccc.h b/xen/arch/arm/include/asm/smccc.h
index 91c9bc1186e5..5d46a93dc0af 100644
--- a/xen/arch/arm/include/asm/smccc.h
+++ b/xen/arch/arm/include/asm/smccc.h
@@ -95,15 +95,6 @@ struct arm_smccc_res {
     unsigned long a3;
 };
 
-#define __constraint_read_1 "r" (arg0)
-#define __constraint_read_2 __constraint_read_1, "r" (arg1)
-#define __constraint_read_3 __constraint_read_2, "r" (arg2)
-#define __constraint_read_4 __constraint_read_3, "r" (arg3)
-#define __constraint_read_5 __constraint_read_4, "r" (arg4)
-#define __constraint_read_6 __constraint_read_5, "r" (arg5)
-#define __constraint_read_7 __constraint_read_6, "r" (arg6)
-#define __constraint_read_8 __constraint_read_7, "r" (arg7)
-
 /*
  * Macro arguments MUST be evaluated before being assigned to a register
  * variable.
@@ -150,8 +141,35 @@ struct arm_smccc_res {
     __declare_arg_7(a0, a1, a2, a3, a4, a5, a6);        \
     register auto           arg7 ASM_REG(7) = __a7
 
+/*
+ * The number is the count of real arguments provided.  Zero all remaining
+ * arguments.
+ */
+#define __declare_zero_8()
+#define __declare_zero_7()                              \
+    register auto           arg7 ASM_REG(7) = 0;
+#define __declare_zero_6()                              \
+    register auto           arg6 ASM_REG(6) = 0;        \
+    __declare_zero_7()
+#define __declare_zero_5()                              \
+    register auto           arg5 ASM_REG(5) = 0;        \
+    __declare_zero_6()
+#define __declare_zero_4()                              \
+    register auto           arg4 ASM_REG(4) = 0;        \
+    __declare_zero_5()
+#define __declare_zero_3()                              \
+    register auto           arg3 ASM_REG(3) = 0;        \
+    __declare_zero_4()
+#define __declare_zero_2()                              \
+    register auto           arg2 ASM_REG(2) = 0;        \
+    __declare_zero_3()
+#define __declare_zero_1()                              \
+    register auto           arg1 ASM_REG(1) = 0;        \
+    __declare_zero_2()
+
 #define ___declare_args(count, ...) __declare_arg_ ## count(__VA_ARGS__)
-#define __declare_args(count, ...)  ___declare_args(count, __VA_ARGS__)
+#define ___declare_zero(count, ...) __declare_zero_ ## count()
+#define __declare_args(count, ...)  ___declare_args(count, __VA_ARGS__); ___declare_zero(count)
 
 #ifdef CONFIG_ARM_32
 
@@ -182,8 +200,8 @@ struct arm_smccc_res {
         asm volatile (                                          \
             "smc #0"                                            \
             : "=r" (r0), "=r" (r1), "=r" (r2), "=r" (r3)        \
-            : PASTE(__constraint_read_,                         \
-                    count_args(__VA_ARGS__))                    \
+            : "r" (arg0), "r" (arg1), "r" (arg2), "r" (arg3),   \
+              "r" (arg4), "r" (arg5), "r" (arg6), "r" (arg7)    \
             : "memory" );                                       \
         (struct arm_smccc_res){ r0, r1, r2, r3 };               \
     })
@@ -245,8 +263,8 @@ static inline void arm_smccc_guest_smc(struct cpu_user_regs *regs)
               "=r" (c8),  "=r" (c9),  "=r" (c10), "=r" (c11),   \
               "=r" (c12), "=r" (c13), "=r" (c14), "=r" (c15),   \
               "=r" (c16), "=r" (c17)                            \
-            : PASTE(__constraint_read_,                         \
-                    count_args(__VA_ARGS__))                    \
+            : "r" (arg0), "r" (arg1), "r" (arg2), "r" (arg3),   \
+              "r" (arg4), "r" (arg5), "r" (arg6), "r" (arg7)    \
             : "memory" );                                       \
         (struct arm_smccc_res){ r0, r1, r2, r3 };               \
     })



and always zero any inputs which are not explicitly given?  It certainly
feels like it would be less fragile.

~Andrew

