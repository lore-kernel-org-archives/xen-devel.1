Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 699C1606A31D
	for <xen-devel@archiver.kernel.org>; Wed, 16 Dec 2026 11:12:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=aP43VJ+e
Received: from list by lists.xenproject.org with outflank-mailman.1534127.1715661 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdmvg-00033z-R8; Wed, 16 Dec 2026 11:12:16 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1534127.1715661; Wed, 16 Dec 2026 11:12:16 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdmvg-00033s-O8; Wed, 16 Dec 2026 11:12:16 +0000
Received: by outflank-mailman (input) for mailman id 1534127;
 Wed, 16 Dec 2026 11:12:15 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrew.cooper@citrix.com>) id 1xdmvf-00033m-9y
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 11:12:15 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdmve-002EUM-FS
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 12:12:14 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b227209-e002-0a2a0a5209dd-0a2a4504c7e6-20
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 12:12:14 +0100
Received: from [40.93.196.23]
 (helo=SA9PR02CU001.outbound.protection.outlook.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b22720c-b57f-0a2a45040019-285dc4172128-3
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 12:12:14 +0100
Received: from CH8PR03MB8275.namprd03.prod.outlook.com (2603:10b6:610:2b9::7)
 by MW4PR03MB6537.namprd03.prod.outlook.com (2603:10b6:303:124::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 16 Dec
 2026 11:12:10 +0000
Received: from CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37]) by CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37%4]) with mapi id 15.21.0709.014; Wed, 16 Dec 2026
 11:12:10 +0000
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
 b=Pu9zc+pxAHOj8eDu1mJ9x48hMtdALOppm90+F4cV2tPzpUHq/UasnyFhnCBxXkm+dSEoitsj1WpeEpUr6w1pQqG/GhZ02YxliOswue8dfXw9J6AiBkhwUacahQS6tGwjphYbvdwzi3VFNgRJwKTcDrg5i068sOS4KirQCUm164T3hMxyGIz0W2ckqrDyctvnpTB1F/9dCwqyog+wMvx6E9DdjIknWh/dEu6bZeLRsS8LXNZ4R4/rIpayNY0ltexByiqyv+yN7X6tcNuFOozuKlevqT2ViQHSpkGyL/wl4ZBcstxuDEHd94EVqrnkeoK4tnMDpnrljWtGlDFNOMXstQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7mw8wH7BWuX+1NRCvPXq6ZSWKtozfYXZZd98nFYImDs=;
 b=XOYF/J+khsHvSmuJImt2NkxgVgR6V4riYa78/hxmw1jouiBWcofxvXWMWvrq0LB0X3UCO2saaqQK7+Le9XXH3y9/3r3oBOIytwzm6wl4gWY4D6+krEyjscbnHFRsg1eqojnRSkuEGSX2M+0VpDwv+Xa5zpzJA4sBgJq+Zhp2aSpF/sgG/nKrghlrfElFURlp4/J18nmiGxZBBY5MiYfswjOwUXkzCCK2gdZG08hqxzFcQ13aRFqzDqcBHuW1aJsHAx0JzfnkT/X8EzgobQ3Se91cJO44m9mDEStdhWIFxypbbZ02qfRfrnrRAaMczAD6eFi0MNt80GWG6Q+JDfcImA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7mw8wH7BWuX+1NRCvPXq6ZSWKtozfYXZZd98nFYImDs=;
 b=aP43VJ+edop2FybWAE9Jv2Hl+OCL5xwQa8Eu0GPOROD5tQigdM3x5PhVTK9WqRZ/YbMZr+cGRe0MGyGvHY1RTXDnqrZzsqZvYmTbdppylQbDK48p5pof4M54fMp6Su53OnTArjENdJR4HgLlmVlzIdUEKAYg8yiX2rzq/qJ+fBo=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
Message-ID: <2123f413-76ef-4229-8680-700d8f77a58f@citrix.com>
Date: Wed, 16 Dec 2026 11:12:06 +0000
User-Agent: Mozilla Thunderbird
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Baptiste Le Duc <baptiste.le-duc@vates.tech>,
 Connor Davis <connojdavis@gmail.com>,
 Oleksii Kurochko <oleksii.kurochko@gmail.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jan@xenproject.org>,
 Julien Grall <julien@xen.org>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger.pau@amd.com>, Stefano Stabellini <sstabellini@kernel.org>
Subject: Re: [PATCH] xen/riscv: don't crash on a dom0= command line option
To: Carlo Caione <ccaione@baylibre.com>, xen-devel@lists.xenproject.org
References: <20261216-riscv-dom0-param-v1-1-9fa0f74c86d4@baylibre.com>
Content-Language: en-GB
From: Andrew Cooper <andrew.cooper3@citrix.com>
Autocrypt: addr=andrew.cooper3@citrix.com; keydata=
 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
 6+ahAA==
In-Reply-To: <20261216-riscv-dom0-param-v1-1-9fa0f74c86d4@baylibre.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: LO0P123CA0008.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:354::7) To CH8PR03MB8275.namprd03.prod.outlook.com
 (2603:10b6:610:2b9::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH8PR03MB8275:EE_|MW4PR03MB6537:EE_
X-MS-Office365-Filtering-Correlation-Id: 9d65466f-7f2d-4333-4a8e-08df5b656dee
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|7416014|376014|22082099003|18002099003|261021121427099003|10067099003|260925021311599003|260925021911599003|260925022911599003|261009223027099003|261102123227099003|261021123027099003|261026140227099003|261028144727099003|261022105027099003|261026121527099003|11063799006|56012099006|5023799004;
X-Microsoft-Antispam-Message-Info:
	ZLFPUxkGnjA3xOjqTyR75qAZkdaf5M+09ztTdo2Tx6BtKJP7emm9tuMZo2fA1IpZGxq1QG3ki8TPnc4EzeNktAnvStCFRLsws24Ee93Ru3A3wRiBcUZyoXzhEI9P/eRMXVXw9cps+c4ckxOR7OSH6Adjr7/SqWv/LmreXJKzWgIaNDSITRiKJAMkEz+OyWYqr+tG/wK9tnHvlGJUNJTMI705H2hPEtRejm/rI3iSaIr9XqO3fa7mHapC1r6/WR1sKGMXBuNKC7Hg578ZGOWG+KjPUxzFzeMOIm5KdETHCKs8/7RHU+S+/ocXVUXPnuMvxwD86pvkbV1+L+9014RfYCuZU9XRYvEsyJK5iS6ilU2vzJyEqa5Wvgadw+K6+ZyOacHe0aw/hoxc5a6jlA4D5fTUDIj2Va3WZd7V5hVV3MbeK+rma+80dgKu46UpAf+2U+dGfkiNbKqwKSQCVLEY+5z+cL9JXPcNscD+aKaT0N66y1kDP7IZ+tFbPOLy0xHFkq5AMwY/HVnbGpS4oe07F6Gpqmnq+fGXMIZ9SLBLx149wQwuc/w6IR0cm9bmT3yXp8YV1AbqNP4WBEpjDWrltJ656CaSQ9q4LHxz1GzoCbJM1Ua/T6xuqkDdpdnKTARd8wcijdXUuuP9OyvbYtubs5jTMAA9I+dOomtJ0oTCP3M=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH8PR03MB8275.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(7416014)(376014)(22082099003)(18002099003)(261021121427099003)(10067099003)(260925021311599003)(260925021911599003)(260925022911599003)(261009223027099003)(261102123227099003)(261021123027099003)(261026140227099003)(261028144727099003)(261022105027099003)(261026121527099003)(11063799006)(56012099006)(5023799004);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?cnNJU0ZNZEpSNXBoai82SndtUnJJOENPREViV0xyVWdOOUQ5alIyZlBOK0VD?=
 =?utf-8?B?OGt5WnBUNHdhMVdpbjRaclIzdVM0UElBRGxzcTdmekFtSmNhd1JSRHVUT2JQ?=
 =?utf-8?B?c2ZZSWZJSlgrNk5jUjlJMjBRSUsycUphMWpEK1BMMVhsZEZKY3B4OHhueS9G?=
 =?utf-8?B?RGJaN3lGSXB6bk1VWWdDZm1EWG9lYUgyQ3U5VTNaSVRqRHRoWWV1QTR1RnMz?=
 =?utf-8?B?czBVM25GUEZmU2hybEdhU3FxcTdUaUwzWDFaT2puT2dZY2VQRmwzcm81VGVm?=
 =?utf-8?B?RVovTEI0ZWxNS3BuNE53OUNhSGJmQm5ZU2orS1hib2JCUVcwa0JTRjJCblFo?=
 =?utf-8?B?QmVIYWhaSk45UHlTMEJRd1NCWHlqakY0ZFZOYllWYXFYelg4blE2Mk9VdG5J?=
 =?utf-8?B?dS9mMFRpc1JTYXJnSGZJeUYrMUhoR2xsWkw1S3RsOGorczFmOVBSMURhbkla?=
 =?utf-8?B?OTI4Mjg1UFVpRXRhdkRNMlNGZzZ6M1hGQjF3OVYrYlFXNmptOFlMWWl4M2pE?=
 =?utf-8?B?anJyQ0pWTUhDZTB5UVpDSEhCMDYxR3llLzR3d0R2VVFnT3RvaXNsVmdSTjEy?=
 =?utf-8?B?N09xeVp0ekVwMFhlU25RVXFlcUdhV2g4Y1hhTk9laWVkMzFUM2VmS1Z2Mm55?=
 =?utf-8?B?YnQ1MDZJazFpMER5NkplT2dLRUJnVi9jL3ZOY2ZIaWYrWjFTby9hd25GY1Jp?=
 =?utf-8?B?RDJ1OGhrTTJHYUYrOEp2Y242Z0h1Z1hXVk1WalhGdkNRZU5QRm9zYUhVdWxM?=
 =?utf-8?B?SmpMOTNPa0plTWkrQVYwWTE2REdKemtJTXhVVnl3TXNVeE9JbUxZKzJvdWhV?=
 =?utf-8?B?em1nN3hOQS9qQXU0bHVwdkJ4VTFUdm5VSUlEdVF4akE0ZE03SzJ5YmJTRHhI?=
 =?utf-8?B?VzFlMngxRGg4bndXNGlKRDJ2N25OUkt0UGMvanlGUmRITEJ4cVMvRk84c3Z6?=
 =?utf-8?B?T3dOaG81ZDh3c085bGhvdlRZdm5Za0RTeGthQTY3MngraXg2Qi9GSVFwY0ln?=
 =?utf-8?B?MjJVL3dwdnZ1TFZWTFNNNzRiNXlDQ1pHRE5qK3dVS0tGNlNBTWdML3FuSVJE?=
 =?utf-8?B?aU84bHE3a2lKOEo2cFYrM2w1eERLcTdOSXR3UEsrM0ZNQmlsZ1RKTlM5QjNO?=
 =?utf-8?B?R0JtR0pOOE04ZkhvMEc4MjlOZlQyRmphUTdXUlhiZ3RJNWFNY1lxMHI4RHNF?=
 =?utf-8?B?SFRNY3o3enZ4VTEzME43ZjFIYy9BTmovUUN1enI2WjhuMDdQbmh6N3JUK0lr?=
 =?utf-8?B?VGZsQ0dTVE9YTE1ndHFsZVdKQXhpRG9XalNreDRFTkJrQW1SWngxSVVwMndx?=
 =?utf-8?B?Yk0xM1lPS0c5V01peHozN1FEKzRaaVpESUJndFlGQVM5SEhEL0d0TXppa2dm?=
 =?utf-8?B?aERnUEJKTHk5dzQyUGZPY2RHcUl2c3lmMUlZaFBnaWJxOFpyQzdCYXErUU5U?=
 =?utf-8?B?QjNGa2c0SW03WUk5RW4xOWZkNGZrYXBGUVpVOCtncWVtYVR3d0s2RThFeUZm?=
 =?utf-8?B?eU1KRUYvdmlOU0dGWGYzN3NhNWlNdjF2cjYvOFo4VERkU25FT25Gd2Q4NHVM?=
 =?utf-8?B?UDk3U0l5dFY2bUF5MzMyVWJMNGJaQU55TUZOeVQreGpScVFMWk4xcFk3akx3?=
 =?utf-8?B?VWcvZlZ1YUwrNWNoVUJFUXZ2VmZiTG9kT21IRkpDRXJnSUdPOGpvWTYyRTFS?=
 =?utf-8?B?T0QySTdiV215R2Z6WHdLdmlzT1BqVUpHNFdzMmhweXdzOW1xRkVEbVdlNk5Z?=
 =?utf-8?B?SWpiS08ybmN6N3ViUWxndDFNZFFFVDNzVnZEMEtWRStqUHBiSHRrcFNsYnB1?=
 =?utf-8?B?b0lvMkJlV3VvTnl4KzBYMi9HbFpkV3FKS1FJdDRHZGdxd2FJT0l6UG9UU0pu?=
 =?utf-8?B?VWdqSG5tY1ZpUFBKdEVZb3lONURKQ0t5QjFKZk5ZRVR1eGtwVEtKRHNaejZZ?=
 =?utf-8?B?TGs3ZXJyOHJjcjNJZW9Ya3I4SFJHN25kMzVNWHEwbWNpVm1pdkY2OVpzQVVZ?=
 =?utf-8?B?elN2Znd5MUZvQnB1Z3JSSHNiREMvUm44N2RWSGRsZThqeVBuKzBlaWZ6MDJS?=
 =?utf-8?B?UXB4ZGU3UTVUL0RtcmdxUVJDdXB3Z25IKy9NLzVMa2NJNHVtUU9RNkgyVlBO?=
 =?utf-8?B?cTBWbnN0Q1FSMHB1dnordnFVQUc3byszemdCYXVOM05vbDBOOXJwd3RCbzZM?=
 =?utf-8?B?YVU4TWsrbHVZVXRUaDlGZnNIZytUVXBTV2YzWnhRNk96RGFTTTZXUUpsa045?=
 =?utf-8?B?QkE0dVE3d2xRdVRwcENwOFZ6dkx1SjF3OHFuSlMzQTk0UUtvT2VzcWpCQUhW?=
 =?utf-8?B?QkpaaXUzS3RJUE5ZRGh5TXIrdXJrV0JvT0JMQm55OGk3WkRoY2pMMDZQN0hl?=
 =?utf-8?Q?Rc6wIn0Mv0F92c88=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9d65466f-7f2d-4333-4a8e-08df5b656dee
X-MS-Exchange-CrossTenant-AuthSource: CH8PR03MB8275.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 11:12:10.5783
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +8QectjItheHD66A/mD/PO74sC90UQFNoP5SufwpZoJt41twwScrvEwbTI4TSEbvOUz+8kqvQ7vx4FymLL4JlSU8zVAqKRr9TP34yv817mA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR03MB6537
X-purgate-ID: tlsNG-ebf023/1797419534-C2AC8B50-FD49E04A/0/0
X-purgate-type: clean
X-purgate-size: 2363
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 16/12/2026 10:49 am, Carlo Caione wrote:
> parse_arch_dom0_param() is still a BUG_ON("unimplemented") stub, so Xen
> crashes while parsing the command line as soon as it has a "dom0="
> option.
>
> Align with x86 and Arm, which return -EINVAL for a dom0= option they
> don't know: RISC-V has none.
>
> Signed-off-by: Carlo Caione <ccaione@baylibre.com>
> ---
>  xen/arch/riscv/domain-build.c | 7 +++++++
>  xen/arch/riscv/stubs.c        | 5 -----
>  2 files changed, 7 insertions(+), 5 deletions(-)
>
> diff --git a/xen/arch/riscv/domain-build.c b/xen/arch/riscv/domain-build.c
> index 4c8e505df0..ce713bad35 100644
> --- a/xen/arch/riscv/domain-build.c
> +++ b/xen/arch/riscv/domain-build.c
> @@ -167,6 +167,13 @@ int __init construct_hwdom(struct kernel_info *kinfo,
>      return -EOPNOTSUPP;
>  }
>  
> +int __init parse_arch_dom0_param(const char *s, const char *e)
> +{
> +    /* There are no dom0= options for RISC-V. */
> +
> +    return -EINVAL;
> +}
> +
>  int __init make_timer_node(const struct kernel_info *kinfo)
>  {
>      /* There is no need for timer node for RISC-V. */
> diff --git a/xen/arch/riscv/stubs.c b/xen/arch/riscv/stubs.c
> index 98231e39cc..b5e19767bb 100644
> --- a/xen/arch/riscv/stubs.c
> +++ b/xen/arch/riscv/stubs.c
> @@ -177,11 +177,6 @@ hypercall_create_continuation(unsigned int op, const char *format, ...)
>      BUG_ON("unimplemented");
>  }
>  
> -int __init parse_arch_dom0_param(const char *s, const char *e)
> -{
> -    BUG_ON("unimplemented");
> -}
> -
>  /* guestcopy.c */
>  
>  unsigned long raw_copy_to_guest(void *to, const void *from, unsigned int len)
>
> ---
> base-commit: c80dd26f481fa3658920015b7eb436c642153fc5
> change-id: 20261216-riscv-dom0-param-75d9b67efdfc
>
> Best regards,

Eww, this is horrible.  PPC has the same BUG_ON().

But really, the bug here is having a common implementation of "dom0="
which forces architectures to implement this helper even if there's
nothing to do.

Furthermore, parse_arch_dom0_param() is named wrongly because it looks
like it ought to get the whole string, but is only passed the
comma-separated list.  I would have objected to f2095a51ac53 if I'd
reviewed it.

I'm incredibly tempted to revert it.  I don't see any way to make this
scheme work in a pleasant or adequate way...

~Andrew

