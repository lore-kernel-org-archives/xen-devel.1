Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48560606A31D
	for <xen-devel@archiver.kernel.org>; Tue, 15 Dec 2026 01:08:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=Xf6Kcqhh
Received: from list by lists.xenproject.org with outflank-mailman.1531112.1713662 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdH19-0001R8-1h; Tue, 15 Dec 2026 01:07:47 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1531112.1713662; Tue, 15 Dec 2026 01:07:47 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdH18-0001R1-Ur; Tue, 15 Dec 2026 01:07:46 +0000
Received: by outflank-mailman (input) for mailman id 1531112;
 Tue, 15 Dec 2026 01:07:45 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <milan_djokic@epam.com>) id 1xdH17-0001Qf-2j
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 01:07:45 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdH16-00DEyJ-Fr
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 02:07:44 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <milan_djokic@epam.com>)
 id 6b209265-e002-0a2a0a5209dd-0a2a45088f52-48
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 02:07:44 +0100
Received: from [40.107.130.105]
 (helo=MRWPR03CU001.outbound.protection.outlook.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <milan_djokic@epam.com>)
 id 6b2092e0-f659-0a2a45080019-286b82698fce-3
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 02:07:44 +0100
Received: from AS2PR03MB9587.eurprd03.prod.outlook.com (2603:10a6:20b:595::7)
 by VI1PR0301MB6685.eurprd03.prod.outlook.com with HTTP via P2P;
 Tue, 15 Dec 2026 01:07:40 +0000
Received: from AS2PR03MB9587.eurprd03.prod.outlook.com
 ([fe80::daa7:3b97:acb3:67d5]) by AS2PR03MB9587.eurprd03.prod.outlook.com
 ([fe80::daa7:3b97:acb3:67d5%6]) with mapi id 15.21.0709.009; Tue, 15 Dec 2026
 01:07:40 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=epam.com header.i="@epam.com" header.h="From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck"
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qQGXOcekTyEVLFtzo+3D1rLzdUhDLGxw64Eo+HUmldGF9FwrcJXkP6rxqgxrbAYaIqjdn3c/5IgULFR/sem11Wad33PUKxKSb0kmJiJBs+vlpGfzZG1jwEnsiZ8C3feLkvn86l2CScXinQ+xgBg+Yh4WnQ7emqYHcx0aeC9fcjUlpHZCc3V/2+LG4iw6BOzSI90MhOKHtNHIhwt6nKSBGwsI5mm+cYLaDc3Dixhaaq+UJc3OX4YEodAr2BSnjc0p8TE/H6JmpcAIn2oPCDnHtWO97eoekgixxciYjC2assrA6rW3VylBttEf0trZUWWh8YBzL60jmJgbS02cEQ8X5Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=h2pCWLbxew/3SQfNXLdXSR6F+oE5EDnM2IE6uu4/Dpk=;
 b=yRvuD+lCBqIcQQfRn5Phq8lCTNaGkSklxGY5qzZQqsjD1XI1pGeHJgX6uM4uXpr8M/B0LAE1AJ60KOGBCFGDhpv1a2VwExJWMolFIRxxda4GAZLgcqYd+kKbTAT3I2JvxdOhuOMiShIzj+1V/Ny3oETqEmA/7+tGEJKjNQslJLa6BTLE+fpNqkR0OmvbtBd6l7YBeujoLUyv6eGgs/pASXTgNZYdkJF65RnQZtHDe0/TdSOEjO+Ul0M44nIEfiS/kiNmYF1KVyM3lJSDNyML29aQl6zCmPKi9F0LxFEtFXhPH9t6Jea3Zlyg/GJr5dI9mUv4R7QNsU2Hx8chVMdHQg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=h2pCWLbxew/3SQfNXLdXSR6F+oE5EDnM2IE6uu4/Dpk=;
 b=Xf6Kcqhhb2BLofybexdJAqxIirX+ajzt5XerF7/kMhXdkr7poDtc9j1NulM2LtcWZOByw4g+v16b8puyeu8betzHn86JDHL3iMdrBDkAwSDNLC+zDm+kV9dQ+qR408jHPQQrOQnVbodfYeu85ekPSHOZ7RtLz4x1OlrUgktIl/fk5Jq64JcJHTIQ5PLeHxn+jqMEBZo+ppETo7Ne9d/PZQvk32CSXh11y0t9CusjZXpD/6taTPOQidUo4kFbAU19NMb6PfritB5hGBDtdVuruddBkfOD8WspMzYFheATtd1+7fhv24uabpTZ9ZohwNOvFCvz2l5wgAbbCwYjkwoLzg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
Message-ID: <70ed5d7d-45c0-415a-aaf2-883d5a44deaf@epam.com>
Date: Tue, 15 Dec 2026 02:07:39 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 04/22] xen/arm: vIOMMU: add generic vIOMMU framework
To: Mykola Kvach <xakep.amatop@gmail.com>
Cc: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>,
 Rahul Singh <rahul.singh@arm.com>,
 Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>,
 Bertrand Marquis <bertrand.marquis@arm.com>,
 Michal Orzel <michal.orzel@amd.com>,
 Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>,
 Jan Beulich <jbeulich@suse.com>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger@xenproject.com>
References: <cover.1793726692.git.milan_djokic@epam.com>
 <28ea15da6f8b3d85e6d068b9ecd96bcd76d556f1.1793726692.git.milan_djokic@epam.com>
 <CAGeoDV_7JWz1RQ9eEsW7+X1iSLfxPB=TjFO3qg_caH_GrfXQNg@mail.gmail.com>
Content-Language: en-US
From: Milan Djokic <milan_djokic@epam.com>
In-Reply-To: <CAGeoDV_7JWz1RQ9eEsW7+X1iSLfxPB=TjFO3qg_caH_GrfXQNg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: AS4PR09CA0028.eurprd09.prod.outlook.com
 (2603:10a6:20b:5d4::16) To AS2PR03MB9587.eurprd03.prod.outlook.com
 (2603:10a6:20b:595::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AS2PR03MB9587:EE_|VI1PR0301MB6685:EE_
X-MS-PublicTrafficType: Email
client-request-id: 0957d4bf-026b-4451-bfd8-a862a1c4f687
request-id: dc75612e-1974-4b4a-3168-08df5a47d0cf
X-MS-Office365-Filtering-Correlation-Id: dc75612e-1974-4b4a-3168-08df5a47d0cf
X-LD-Processed: b41b72d0-4e9f-4c26-8a69-f949f367c91d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|18002099003|22082099003|10067099003|260925022911599003|260925021911599003|261026121527099003|260925021311599003|261009223027099003|261102123227099003|261028144727099003|261021123027099003|261022105027099003|261021121427099003|261026140227099003|261022075727099003|6133799003|4143699003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
 inmGReF+dbCatjX6jAzTFxnjRXRaSOhrtbrwm3p/RLOPcWjdVQiETZBsv/dKpeHdBCsWl1SCw/FamKQoj7cJj7rxamXqAm6sGtGfwM70Ov1OkPzqnHeQT0lVeWwYnUhHc1aSf3AlQSvFKKDfyoYrHIampfaFRaMU5l3Aoz3Phu8/xJjXzVDtKazTY3VYhCTiMwhyr143u4wV7EagHjmaNejXax/10+M0wwFHCkLbmsNuB8NFWpdNGRSr6EGsMU8ZGz87GBCxIclylGmQ90NYqOqx0eWYiPe4VRj9zMWX9ZBW+hFgqvaJy5ghqRiqm96nCSruC9fvfpk/wurofW+E5g44JMeLbU4+HkYTC6Tlk5NX+xLomhZTAnqLBrvgoHldEmJHW0GWY5TvO9LAO7GLtcPSH+iYpf394ZgOgaS6+myYfPGd0bRl3IZ+/8wN57DNUM4uzohTZOVqo7NwFzRfPTJpR8YtecyZx2Ikc8ZsMMfRKPtUx1TFurql8NWkZp1OXCdQrpNUuaC3rQ1oPWcaYz3cZm+/X4KIz3eHDQFsvBVBrObRTDv/jKD80nsKYVhCD8QTrGq4OmF65GE9u3XFKSRx88hFNz724hmBbaOIUxXZPMyu+vUaE2YaE3IxjzSatdN80s0+qb2yRRjru0/NmxAjR5Ryx0FTjjg/uDi+3dg=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(18002099003)(22082099003)(10067099003)(260925022911599003)(260925021911599003)(261026121527099003)(260925021311599003)(261009223027099003)(261102123227099003)(261028144727099003)(261021123027099003)(261022105027099003)(261021121427099003)(261026140227099003)(261022075727099003)(6133799003)(4143699003)(11063799006)(56012099006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?ZVhCOU54cWhJWjZaMGU0c3RkVjZqZDNxbW93TWlTVDJwK01XT21oRVhJTm8w?=
 =?utf-8?B?K1kvT204QzdnS0NmN0NFWGVZWVVRL3NseklZclhMR21CQVdZdm1Tb08wc0NV?=
 =?utf-8?B?Z0gvb1pRN3hhTm9Od3g4alBsVzBod1hUUG5xeFI5Y2R3M24vU1UydE9obit0?=
 =?utf-8?B?K2c0dkxicGx5Mmh1dVFTY1llTWZiaWZZWmNjRjQ3UlBJWlJtWk0rU1JaVmhx?=
 =?utf-8?B?YzZpRG1QeHhzWnpYcWE1eUoyUkpRUXlEY1J0RWxzRWV3WFNuOGo1cUpCcWsz?=
 =?utf-8?B?OTNKMlF3TjlmWm5JVndFWWhDYmJHTzNqZ2FYajJzaEpnTExOamhaeFlXeHJU?=
 =?utf-8?B?cmM3Y21Sc0tVYXVhR044TVdmUERjS0FFVDNmZXVJSlZ3ZW9hT056V09sN1Zr?=
 =?utf-8?B?NllrcTlNRDBZTlNlMGRrYzdqcWNZMmd5TUF1T0Z5NGNtYzI4MytKemlKUXZX?=
 =?utf-8?B?MWtWZW56OEhqa3NkUkJya1VVSkQwRTJKQTAvV2FzeFBCcjI3eUpEVHd5NlNj?=
 =?utf-8?B?UjJZL1lVOSt1bHBRUHFvTENVRGtmRnk4Y2NOM1VWK0FPQU5WUDE2WUlOM1U3?=
 =?utf-8?B?bFZ0UG15blVOdTNVOEEyOGpGMmd1bHNvNUNvaHQ5NTB3SDdnTjBJRnViVEp1?=
 =?utf-8?B?eDN5eFgxanI0RS9kRnVYWU9sR3c5Z1U5YmVpcFh0TnJTcENiZ2E0aGNxak1H?=
 =?utf-8?B?RFpJLzd6NEU2bkcyWllKWjZHL1N2eU1lNnovK0tLbktwZ2hHeFdYUjF1SnVx?=
 =?utf-8?B?d0pZTFBkcVhLSm5QbUxjQ0dCNTJiZHdNbmJkSUx4OWNXU1BCNWYzWS82Mzd4?=
 =?utf-8?B?ZmpOb1ZDTVZNeWRxcG40L0Z6V2VhNzczY1g0UkFMM09iRFNkM0xaeWpsbWpY?=
 =?utf-8?B?KzVYbS9lL1pPTlJoeVI5czh1TVpDZnpHczdHZnFVQU40YWRRNCtLYkd3ZGZ3?=
 =?utf-8?B?R01kY3BUVkI0ZFZuQzgzK1h3UHBEaitlUEZxYTdPaHVJNFp3cSs2dDMyYXZI?=
 =?utf-8?B?ZEcwVTQ3WG9EWEd6MGFqbmhIT1lpZ1M3aWdKbGVramlJV3dZYmg3SUEwRUtC?=
 =?utf-8?B?NmZtcVdtUzFMaTdGRGJ5UE5ZT2c2YWY2ODNlb1FPY2REbE9WeHJNeFBVRW56?=
 =?utf-8?B?ZmtEREhrazliMEFiS2RBOWZRWTNlYndEWENsQnR2RVBTZ004TTUwMjhjemp6?=
 =?utf-8?B?Rk9mZGdueWQvQTRzSy9DQ2hKUDBZYjdRTnFKWWhSVmw0VHBQMzhsSkcrMVFz?=
 =?utf-8?B?QUYyQ052aldEUnJ1S1JSOXlFSWpmS1BMUFNyTk5LdzNhdTRvNzBUbXFJa2Jw?=
 =?utf-8?B?YUlHV1NsMUk5UlRHbjZJWnQ1dCsvT3MwUXFKbEN3NEtMbFIySHR6U21YanRB?=
 =?utf-8?B?N25lKzdmME94anh5b3dGaEQzR1hXNEJKQlBJdjlFajZkSlpHMnl5ZG9WRUFw?=
 =?utf-8?B?WUtBblYyTzR1QlFDSEY2MnEzWGdqRVhXVXl6a00zL1JJYkFZNGx6QnBZbCs3?=
 =?utf-8?B?NW1BbmsrdHhSQ2RvZ2d6Nm9HMGVXdTE4SWUzdWI0eWphY1FuRmtRS3NFOUxN?=
 =?utf-8?B?c3dPUEl6U1ZPRWJrOTN1NVM2djBYc082eWZUcnBkSWNzRk85Q1l6NnZUM3Jw?=
 =?utf-8?B?NVYwanlQbmNBY2lhQkpzd1RCaTNRZHppMzVLcGtmUHRJcHZQTm5uamhZbFM5?=
 =?utf-8?B?NjBTcDQ2N2dOZytMWGJ0RFZBSWNWYytUZmpSNUVWQ2YxbHJZczdzR2V3MStB?=
 =?utf-8?B?c0p4YktjMjVNZk5mTGkza2VHbzhYb0E4ZFF0dVgwbVd0WElKYWQ2Z2wxcXpF?=
 =?utf-8?B?b0U1cGxkcVZ2ZEZKVk8wMFgyZGlZUGswMEQvelVPaXUyY09wdjB0eHJTeFIy?=
 =?utf-8?B?bXk3ZW5CNzNMeDJJa05zdGhnL3RCd0twNE9WNlp4MjRpbldiRytMSDhVR2E3?=
 =?utf-8?B?MVc2L1QvcEkwWExyMGx3QnNOMEpaa2RVUytvcmRsZUk5N2oxWFJ3OUxCZDVl?=
 =?utf-8?B?QWxpSG5UNDZEbXRZalNxVkFUMVBPNWJYQzBRQnBONVRtMmpSelFTOGJNYmtr?=
 =?utf-8?B?NjRzQk4vQzJmWTdSZVovYysvUERSRHNmT1JvckFXZFNCckZjTmF4WStJa0RR?=
 =?utf-8?B?VkljNkt4clNta2FwS1NXeDBOM2tucXhocHg5SGJUc1NEZDlXUVpFRkt1cngv?=
 =?utf-8?B?V3oxTEh2RnpTWjA5M2g0QnBWdXRISlNjMmQxejVZT2I5enVEY3pRM1hTZHlQ?=
 =?utf-8?B?QlpZenR1UUxRRFNsSUlEczN1WTVBZjhhQlRLTDlHVHlIMnNuODJlcHg2djNa?=
 =?utf-8?B?aVg3NW5JYjFNekY0NGw4cVlMRnYxbUFZbXhWd0wxMFErYjkySVJHQT09?=
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-Network-Message-Id: dc75612e-1974-4b4a-3168-08df5a47d0cf
X-MS-Exchange-CrossTenant-AuthSource: AS2PR03MB9587.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 01:07:40.3341
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: UsrzPL1+WHqlGUXgzkxvPhtxTBCFL7nMnqgXXrvcHAgZF+SkQTLtp+sOHz4EJF7/4gvSgkyy44pkVBrRqo+QEw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1PR0301MB6685
X-purgate-ID: tlsNG-c1860d/1797296864-CD94A87B-60C8F62C/0/0
X-purgate-type: clean
X-purgate-size: 8563
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mykola,

On 12/14/26 05:16, Mykola Kvach wrote:
> On Tue, Nov 3, 2026 at 8:11 PM Milan Djokic <milan_djokic@epam.com> wrote:
>>
>> From: Rahul Singh <rahul.singh@arm.com>
>>
>> This patch adds basic framework for vIOMMU.
>>
>> Signed-off-by: Rahul Singh <rahul.singh@arm.com>
>> Signed-off-by: Milan Djokic <milan_djokic@epam.com>
>> ---
>>   xen/arch/arm/dom0less-build.c        |  5 ++
>>   xen/arch/arm/domain.c                | 31 +++++++++++-
>>   xen/arch/arm/domain_build.c          |  2 +
>>   xen/arch/arm/include/asm/viommu.h    | 70 ++++++++++++++++++++++++++++
>>   xen/drivers/passthrough/Kconfig      |  5 ++
>>   xen/drivers/passthrough/arm/Makefile |  1 +
>>   xen/drivers/passthrough/arm/viommu.c | 49 +++++++++++++++++++
>>   xen/include/public/arch-arm.h        |  6 ++-
>>   8 files changed, 167 insertions(+), 2 deletions(-)
>>   create mode 100644 xen/arch/arm/include/asm/viommu.h
>>   create mode 100644 xen/drivers/passthrough/arm/viommu.c
>>
>> diff --git a/xen/arch/arm/dom0less-build.c b/xen/arch/arm/dom0less-build.c
>> index 7bbb2eafb6..b55218d920 100644
>> --- a/xen/arch/arm/dom0less-build.c
>> +++ b/xen/arch/arm/dom0less-build.c
>> @@ -24,6 +24,7 @@
>>   #include <asm/domain_build.h>
>>   #include <asm/firmware/sci.h>
>>   #include <asm/gic.h>
>> +#include <asm/viommu.h>
>>   #include <asm/grant_table.h>
>>   #include <asm/setup.h>
>>
>> @@ -370,6 +371,10 @@ int __init arch_parse_dom0less_node(struct dt_device_node *node,
>>       uint32_t val;
>>
>>       d_cfg->arch.gic_version = gic_domctl_hw_version();
>> +    /* Set detected vIOMMU domain type only if IOMMU is enabled for the domain */
>> +    d_cfg->arch.viommu_type = d_cfg->flags & XEN_DOMCTL_CDF_iommu ?
>> +                              viommu_get_type() :
>> +                              XEN_DOMCTL_CONFIG_VIOMMU_NONE;
>>       d_cfg->flags |= XEN_DOMCTL_CDF_hvm | XEN_DOMCTL_CDF_hap;
>>
>>       if ( domu_dt_sci_parse(node, d_cfg) )
>> diff --git a/xen/arch/arm/domain.c b/xen/arch/arm/domain.c
>> index 34b5a85f9f..950163a927 100644
>> --- a/xen/arch/arm/domain.c
>> +++ b/xen/arch/arm/domain.c
>> @@ -33,6 +33,7 @@
>>   #include <asm/vgic.h>
>>   #include <asm/vpci.h>
>>   #include <asm/vpsci.h>
>> +#include <asm/viommu.h>
>>   #include <asm/vtimer.h>
>>
>>   #include "vuart.h"
>> @@ -659,6 +660,21 @@ int arch_sanitise_domain_config(const struct xen_domctl_createdomain *config)
>>           return -EINVAL;
>>       }
>>
>> +    if ( !(config->flags & XEN_DOMCTL_CDF_iommu) &&
>> +         config->arch.viommu_type != XEN_DOMCTL_CONFIG_VIOMMU_NONE )
>> +    {
>> +        dprintk(XENLOG_INFO,
>> +                "vIOMMU requested while iommu not enabled for domain\n");
>> +        return -EINVAL;
>> +    }
>> +
>> +    if ( config->arch.viommu_type != XEN_DOMCTL_CONFIG_VIOMMU_NONE )
>> +    {
>> +        dprintk(XENLOG_INFO,
>> +                "vIOMMU type requested not supported by the platform or Xen\n");
>> +        return -EINVAL;
>> +    }
>> +
>>       return sci_domain_sanitise_config(config);
>>   }
>>
>> @@ -758,6 +774,9 @@ int arch_domain_create(struct domain *d,
>>       if ( (rc = sci_domain_init(d, config)) != 0 )
>>           goto fail;
>>
>> +    if ( (rc = domain_viommu_init(d, config->arch.viommu_type)) != 0 )
>> +        goto fail;
>> +
>>       return 0;
>>
>>   fail:
>> @@ -818,7 +837,8 @@ static void resume_ctx_reset(struct resume_info *ctx)
>>   void arch_domain_destroy(struct domain *d)
>>   {
>>       resume_ctx_reset(&d->arch.resume_ctx);
>> -
>> +    if ( viommu_relinquish_resources(d) )
>> +        printk(XENLOG_ERR "%pd: Domain vIOMMU teardown failed\n", d);
>>       tee_free_domain_ctx(d);
>>       /* IOMMU page table is shared with P2M, always call
>>        * iommu_domain_destroy() before p2m_final_teardown().
>> @@ -1054,6 +1074,7 @@ static int relinquish_memory(struct domain *d, struct page_list_head *list)
>>    */
>>   enum {
>>       PROG_pci = 1,
>> +    PROG_viommu,
>>       PROG_sci,
>>       PROG_tee,
>>       PROG_xen,
>> @@ -1101,6 +1122,14 @@ int domain_relinquish_resources(struct domain *d)
>>           if ( ret )
>>               return ret;
>>   #endif
>> +    /*
>> +     * PCI devices may rely on the vIOMMU, so its resources
>> +     * should be relinquished only after the PCI devices are released.
>> +     */
>> +    PROGRESS(viommu):
>> +        ret = viommu_relinquish_resources(d);
>> +        if (ret )
>> +            return ret;
>>
>>       PROGRESS(sci):
>>           ret = sci_relinquish_resources(d);
>> diff --git a/xen/arch/arm/domain_build.c b/xen/arch/arm/domain_build.c
>> index 1ee1f1f6a7..f749f9ae10 100644
>> --- a/xen/arch/arm/domain_build.c
>> +++ b/xen/arch/arm/domain_build.c
>> @@ -37,6 +37,7 @@
>>   #include <asm/arm64/sve.h>
>>   #include <asm/cpufeature.h>
>>   #include <asm/domain_build.h>
>> +#include <asm/viommu.h>
>>   #include <xen/event.h>
>>
>>   #include <xen/irq.h>
>> @@ -1988,6 +1989,7 @@ void __init create_dom0(void)
>>       dom0_cfg.arch.nr_spis = vgic_def_nr_spis();
>>       dom0_cfg.arch.tee_type = tee_get_type();
>>       dom0_cfg.max_vcpus = dom0_max_vcpus();
>> +    dom0_cfg.arch.viommu_type = viommu_get_type();
>>
>>       if ( iommu_enabled )
>>           dom0_cfg.flags |= XEN_DOMCTL_CDF_iommu;
>> diff --git a/xen/arch/arm/include/asm/viommu.h b/xen/arch/arm/include/asm/viommu.h
>> new file mode 100644
>> index 0000000000..95f82d9cf5
>> --- /dev/null
>> +++ b/xen/arch/arm/include/asm/viommu.h
>> @@ -0,0 +1,70 @@
>> +/* SPDX-License-Identifier: (GPL-2.0-or-later OR BSD-2-Clause) */
>> +#ifndef __ARCH_ARM_VIOMMU_H__
>> +#define __ARCH_ARM_VIOMMU_H__
>> +
>> +#include <xen/lib.h>
>> +#include <xen/types.h>
>> +#include <public/xen.h>
>> +
>> +struct viommu_ops {
>> +    /*
>> +     * Called during domain construction if toolstack requests to enable
>> +     * vIOMMU support.
>> +     */
>> +    int (*domain_init)(struct domain *d);
>> +
>> +    /*
>> +     * Called during domain destruction to free resources used by vIOMMU.
>> +     */
>> +    int (*relinquish_resources)(struct domain *d);
>> +};
>> +
>> +struct viommu_desc {
>> +    /* vIOMMU domains init/free operations described above. */
>> +    const struct viommu_ops *ops;
>> +
>> +    /*
>> +     * ID of vIOMMU. Corresponds to xen_arch_domainconfig.viommu_type.
>> +     * Should be one of XEN_DOMCTL_CONFIG_VIOMMU_xxx
>> +     */
>> +    uint8_t viommu_type;
>> +};
>> +
>> +#ifdef CONFIG_ARM_VIRTUAL_IOMMU
>> +
>> +int domain_viommu_init(struct domain *d, uint8_t viommu_type);
>> +int viommu_relinquish_resources(struct domain *d);
>> +uint8_t viommu_get_type(void);
>> +
>> +#else
>> +
>> +static inline uint8_t viommu_get_type(void)
>> +{
>> +    return XEN_DOMCTL_CONFIG_VIOMMU_NONE;
>> +}
>> +
>> +static inline int domain_viommu_init(struct domain *d, uint8_t viommu_type)
>> +{
>> +    if ( likely(viommu_type == XEN_DOMCTL_CONFIG_VIOMMU_NONE) )
>> +        return 0;
>> +
>> +    return -ENODEV;
>> +}
>> +
>> +static inline int viommu_relinquish_resources(struct domain *d)
>> +{
>> +    return 0;
>> +}
>> +
>> +#endif /* CONFIG_ARM_VIRTUAL_IOMMU */
>> +
>> +#endif /* __ARCH_ARM_VIOMMU_H__ */
>> +
>> +/*
>> + * Local variables:
>> + * mode: C
>> + * c-file-style: "BSD"
>> + * c-basic-offset: 4
>> + * indent-tabs-mode: nil
>> + * End:
>> + */
>> diff --git a/xen/drivers/passthrough/Kconfig b/xen/drivers/passthrough/Kconfig
>> index b413c33a4c..a92cfbea98 100644
>> --- a/xen/drivers/passthrough/Kconfig
>> +++ b/xen/drivers/passthrough/Kconfig
>> @@ -35,6 +35,11 @@ config IPMMU_VMSA
>>            (H3 ES3.0, M3-W+, etc) or Gen4 SoCs which IPMMU hardware supports stage 2
>>            translation table format and is able to use CPU's P2M table as is.
>>
>> +config ARM_VIRTUAL_IOMMU
>> +       bool "Virtual IOMMU Support (UNSUPPORTED)" if UNSUPPORTED
> 
> Shouldn't this depend on HAS_PASSTHROUGH?
> 
> With CONFIG_MPU=y, HAS_PASSTHROUGH is not selected, so
> drivers/passthrough/ is not built. However, ARM_VIRTUAL_IOMMU
> can still be enabled, which leads to linker errors.
> 
> Alternatively, would it make sense to add "if HAS_PASSTHROUGH"
> before "if ARM" and close it at the end of the file?
> 

Yes, that's correct. I think adding ``if HAS_PASSTHROUGH`` is the proper 
solution here. I'll update the patch accordingly.

Thanks.

> Best regards,
> Mykola


