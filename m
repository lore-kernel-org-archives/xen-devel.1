Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73E2A606A33F
	for <xen-devel@archiver.kernel.org>; Fri, 11 Dec 2026 14:10:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=EBchr4oU
Received: from list by lists.xenproject.org with outflank-mailman.1524021.1710620 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xc1Kf-00039C-Lb; Fri, 11 Dec 2026 14:10:45 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1524021.1710620; Fri, 11 Dec 2026 14:10:45 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xc1Kf-000395-IY; Fri, 11 Dec 2026 14:10:45 +0000
Received: by outflank-mailman (input) for mailman id 1524021;
 Fri, 11 Dec 2026 14:10:44 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Mykola_Kvach@epam.com>) id 1xc1Ke-00038s-AW
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 14:10:44 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xc1Kd-004tDs-Mm
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 15:10:43 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b1c0463-bab6-0a2a0a5309dd-0a2a45039482-0
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 15:10:43 +0100
Received: from [40.107.130.108]
 (helo=MRWPR03CU001.outbound.protection.outlook.com)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b1c0463-fae8-0a2a45030019-286b826cba83-3
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 15:10:43 +0100
Received: from DU2PR03MB10163.eurprd03.prod.outlook.com (2603:10a6:10:49d::10)
 by BESPR03MB108440.eurprd03.prod.outlook.com with HTTP via P2P;
 Fri, 11 Dec 2026 14:10:41 +0000
Received: from DU2PR03MB10163.eurprd03.prod.outlook.com
 ([fe80::a0a:1c5c:7a65:5d5f]) by DU2PR03MB10163.eurprd03.prod.outlook.com
 ([fe80::a0a:1c5c:7a65:5d5f%4]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 14:10:41 +0000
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
 b=HeFymeTFKi8wDlzEJ4krYAzz094pMjVbaTpYoAbHrOU9QCnMtYigni/dTwzdOBzDemAvj+2jwtMydl58U280vqz27NQPBiwCpmTADveCheN+eVUd4b+gt1UDh9eWnu29unriXIWE2ArX3VSbwh7ra1eYdjsBfPwHvQjXRbJRucVZ4cD+vGHjFzBFCTCjoa5CZlLMt0HCwBEFUijymxEmb0txIerpDqNDHlnx+YjrtUHG42lqvPQN7OO1Jr+oEVxx21RDz4+R3xew69kMX9D/4vvQmnT1LKCQivjVbKbe8JWNcCgW0/EeRDRFOtkAB8IcF5UmdiDyhEN5zsDTZXe3AQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gyYyUrx3n26xF68TTanYyV6y5aIDUdSEtdBHVRL683M=;
 b=yXL8XIuW1NAX8JqA9sQrez5ZEO4RqL7F6T7CUVcjdJmIlodpucJemCjbzvYcYsWUKBpGLV7CKqGfaeWASbmNyLchQOD/0T1V/Z6c/w15fmkgn9y6tQMHt70f/Ruxg7WCGyYeH6hs6xYgE4FVNNkvyMg5LU+8gzUeXghaNjEk1rbf1lQ4IJz1KRiYfCCQuTZb56eBr4YaqJZATcr4WsS/cXjtlQw1/t0R2h5q9c2Q4o8hFHZIHIZgJ7zrRk0pZjZQ9297VMiUnyj58HXzSbLop8N3vLWowLceSAJnCbH6bxr8/WH90NHa+KnXQMFbQ43YichBCFbKFnyV+IEw1oecKg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gyYyUrx3n26xF68TTanYyV6y5aIDUdSEtdBHVRL683M=;
 b=EBchr4oUi/wJkYBk/d8ha1SQ/8GK1yq59KV3Znznr2PiX0K6LxsJv04OeZ/Zg9PPenpbnRgOiJqPgxTEJFeqsgBCTjRjpedhMpsdDVsNeFPHqGPiLNNE6imEE8QC6V0CpW2d7e9DxV++GGPIc5ERuyl2oeUkaXYi5uAx1tAELvjbWdI8XPb2/cVklv7vnLHKsP3q24VS7616tpwN3HuEw57OEXc4kGdtmS1Tg0UkAsnckOUs2ECjCGoQu00xiJUJeV9AXISF/JjTzitG/IIoTSKN/LLmaddaCCAdlSznUcOxC/ugFdzx0PaZY3+bMg/RUXPLfkN5hu5I6SztupQKhA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
Message-ID: <d1ee8fcf-5a93-4087-8d4c-a075397f7f55@epam.com>
Date: Fri, 11 Dec 2026 16:10:39 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/3] MAINTAINERS: add myself as reviewer for Arm system
 suspend
To: Jan Beulich <jbeulich@suse.com>,
 Stefano Stabellini <sstabellini@kernel.org>
Cc: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 "michal.orzel | Guest" <michal.orzel@amd.com>, Julien Grall
 <julien@xen.org>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>
References: <cover.1796719824.git.mykola_kvach@epam.com>
 <a97bd99556695bda273f6b8d6d1ab516d896dd2e.1796719824.git.mykola_kvach@epam.com>
 <6c6fcb03-0337-e921-cd9a-4804cc527fba@kernel.org>
 <1df20d91-2d9b-4e9a-bdc2-2e38ef4cf8e0@suse.com>
Content-Language: en-US
From: Mykola_Kvach <mykola_kvach@epam.com>
In-Reply-To: <1df20d91-2d9b-4e9a-bdc2-2e38ef4cf8e0@suse.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: WA3PEPF00000860.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d8::6ea) To DU2PR03MB10163.eurprd03.prod.outlook.com
 (2603:10a6:10:49d::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: DU2PR03MB10163:EE_|BESPR03MB108440:EE_
X-MS-PublicTrafficType: Email
client-request-id: c10caa45-237a-4ef1-a5a7-03aa06ba5d9c
request-id: 0131109a-1c57-4285-f6e5-08df579089f8
X-MS-Office365-Filtering-Correlation-Id: 0131109a-1c57-4285-f6e5-08df579089f8
X-LD-Processed: b41b72d0-4e9f-4c26-8a69-f949f367c91d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|18002099003|22082099003|10067099003|261028144727099003|261021123027099003|261009223027099003|261022105027099003|261026140227099003|261026121527099003|4143699003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
 a1pyZccmPE9x4OXIM+XNZ0kKRL61TGgYJHpB0m8SJs3NEn26nW7jIFvMrMFvZVPgMl/WcMEIHoPyNL3fbOxYJXPG+HCpzcIv+pmT9vDrujgeTRJDfFeyslpdHOelq+iI6+cLHmdNqIGmaRcDHfcmlFxXwAfcCgV41NcD1gMI9H5teDW/M8aW+KK1fFy1UCseLRdJClwwfcQAKphNxW52UStRPH/I/x/iOjx/CJVTVX/Jo+U6QNc+9wm+dNuHyYE8Q///rZUYxHsbmIzaW0H5VUaNL81vmUI8m14RQPlLdZby29JPuIQe7yBqxL5sGSl3KMrMqDdX0KCabtkDtkRYhI66cKcTcDBc1Ysk8ECtHkKbWgWD7A7zLvViRnR5J9hddRzAF9JtkDUlxJwowzIeSb6BQzvQPFRbO3NeMjkAOBvE2DuN0vl4fXlvbr0Rz/bhCbrY7Ey7mBCB3WYja1U/Z48W+ahNxFKLz0m6WZQTnG8aeBfNMONLSDDbdF9FbUmfKS8PRdpVmrEJNeGV32LQJTQbXkMj6ihYgUnQ9ShMufWbCzu4QtTfaRtgecdCCUby7QCZXeWIQR0eesN6qzv2Y+zRUthEtxNgi83nu927Saplf0XJeA7KmGly1iJ/K0wMQS1VqUxyRDDL1tY6nFISfzUSVpUBiWKKEBr824zpCco=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(10067099003)(261028144727099003)(261021123027099003)(261009223027099003)(261022105027099003)(261026140227099003)(261026121527099003)(4143699003)(56012099006)(11063799006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?SnorS0lqZ00rVWszY3Q2VDg0OUhPTzNDckJRdEkyaGYzSjNjVFVrQWNQQVlh?=
 =?utf-8?B?czVTempuK0F6LzhYSmZaSmtNWEl0a0VuSGVKdzR0eHZWME9YR2VYQ0lPUTFj?=
 =?utf-8?B?Mkx0OWdNWlAvQ0RVRzZvOHp5dU5hdGVQM1RUdmFUQzdueXFOM3J3STltbkdU?=
 =?utf-8?B?OEhBZXhNa0xld0JOTXE0blNuV2llZVZYajJZTDVEWFNCV3YzK2xtOTlMMTV6?=
 =?utf-8?B?RS9Xa0lEOThGUkp5Y0dwYXdJM3A1NUhFeEF1WE9RYVVMd0hVSXpxbGQvQkJL?=
 =?utf-8?B?K0YwTFpUWXBjNko2cTltQ1hzRGRrdE90YmhpOFd0TG1MNWs3UGt0ZDkvZTZS?=
 =?utf-8?B?ZEtMTmtLbGt2RFcwckhHc3hKRnJYVFlZckJ3dVMwcjlNckw5bW1ZVjFiNFhL?=
 =?utf-8?B?eWFWeFYzRmgzaUdWTjFOaEY3NS84dGJZMmZibTJqMUN2VTFOakNuajU2eVRO?=
 =?utf-8?B?UDNNSk9Yd1R5dUZ3MTdpVHBvOHlldm0ySERKSUdIbkRWVXZMajg2R1M4VW9S?=
 =?utf-8?B?cEp4ai9VeFUyaUpKNmM2UXFyVXEyMEEzZXhobElWZFdJaGN4OEordGR1MUc3?=
 =?utf-8?B?dDRQbm5Nc01Ya2ozWDBOb2M3Qzh4WnRIeXcreTRxVVVEUjk5TG1PaTAxTFFm?=
 =?utf-8?B?Qkc2SGtuTVBvVUJjZ1pnMHp3c1kzbFdEcU5VUzJUWm1KWWNMZXN2UFFEa0pI?=
 =?utf-8?B?KzE1NFI5c0VoUWhNNDBWR29VMG1Mb2RiUldUcmhBNFN5MkxKc3RJZ3YyUk45?=
 =?utf-8?B?VVRoeHZIcGNrZDZkWDZoeXBrOUVIdEVEOGlmZFQydkhXSE5WRHBwN2UwbXZ5?=
 =?utf-8?B?QWxMTFJLQjFJMlNJUWhIdXM4NHBmMTRjMm41RlNGaVlaY2dsc3VzKzhqOVpm?=
 =?utf-8?B?cmdsY29GbFRVY1pPTkhQYjlPT1BzMnhyMW85UHl4OUh1bDQ0UnMxRHVQU1ZL?=
 =?utf-8?B?NkFMcjJKS2t3VFI1ZmlPYVlVMjVndXhXV2tOWTNpWURzZnFoMzFuSCt1eFdW?=
 =?utf-8?B?bFJDK2pndjlQRGdGWmkycFYvY3BsNC90em10RExVMEJWcUZPdTh5YWU4QzJj?=
 =?utf-8?B?citDcmx0bEFKTGlQRFFxMExTbnlOa1VDaHloYXJYanUrSVVpK2lIUDQ2VEpi?=
 =?utf-8?B?WVYramN6Mzh3NndGdGNRbXE3NjZHR2tIVW1TWXdGZlpBOUYrUWdjeVBqeHNE?=
 =?utf-8?B?bjBuYVFMbjJBb3RPNndqM2FhZTlDZnlCS243dFUzeW1aRTNWU0J0ZWxTUElM?=
 =?utf-8?B?clFVQXZSTER6clpDVStuaUtLNUNPZUMyWmFjNktjOXBHTHdxaVMydVVTTUVB?=
 =?utf-8?B?Z3ZFVUZNMGVGOEdLTEQ0K2pKeTM5Z1lreFdTWG1BK0dPeGwwRWVhM2h3azFo?=
 =?utf-8?B?bUhpb1VqSlMxNEgwT3VmQ2R6QU1mNEJ1cnp3ZG92N3c3TjJsdUpnOHZUdkV4?=
 =?utf-8?B?RTlaZ2RoK25GWW01NysxN2xxSFM3dEdvZzZ1WHN4TWNCZDhEL3B3OGY0VDhy?=
 =?utf-8?B?Z3FmUHRQMTllV1MwWUZCN3BLeTk4djQ4Slh6YjJwUmhlUUswbHkxNW9TM0RG?=
 =?utf-8?B?cU9lalRtREtJb0MzUTd4VmljdTNIWTBMSEpsWEpMTzVRSjBqNUdQR2d5K1NH?=
 =?utf-8?B?RlpUNTRaMWRRUGhXVVV5dzhxaW1IOEtNZWJtaTZqbzZ3YVM3OWJPdmNTQ1gx?=
 =?utf-8?B?RUV2eHF5WGxmRUs3UmlLV1lRR1VDY2ZGLzNnYjRRTDE1ckNCM3kzbVEyWnMy?=
 =?utf-8?B?ZWNGZjhOMXd6bDEvVWt5KzVHSlFrbnMxZ0dldXQwOXRHQ2xIVlQwWWVuSUhq?=
 =?utf-8?B?SXNSbE9rUTNVd0h0enNkSGVlOXkwQ1hlZ3hTK0g4U1JrK2RDeFo5RjlMZHpr?=
 =?utf-8?B?ODdTaUU0WkZjaU9CNXMxRGhPN0UrK0h3TFRYOVlxaWpLdVhHUmQ2QmJWRWpq?=
 =?utf-8?B?alErM0hEOS9PWE04V2Q3MFVNVnM5NGRqNWJvQ1hUOVowK0FUTmtMbXBUM2t0?=
 =?utf-8?B?eWk4UlhORGdyVFhvbk5Ja3JTSTJuS01XSXd0d0NGUTNzbVlPRzBHWUhNSUha?=
 =?utf-8?B?K1RRZlZQK1Q5NlF5ZDdkcWFpMzhuemxxVWpYSkpYQlN0WVEzbS9VY3JRS09t?=
 =?utf-8?B?bHhXUTl3OTlmYUhVNHA1S09vRFB2MGlmby9reW0wS2dXR3lPMU1yY09SRGdS?=
 =?utf-8?B?UWYvNyswMVZWUW5zbzcrUWFxVmg3TGV4WTY2emhuL29RekVpRnowRVp3U2hB?=
 =?utf-8?B?OVVhNE81VVY1eVhYVUNkdiszSUJYclZKaEk1WmRZR1JjajNHME9GVzlGc3FX?=
 =?utf-8?B?YkFwNmlFZGY2cHRxcDZWQURCNzFzeXhUOGN3QzU0RnZ1RUtFaE96QT09?=
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0131109a-1c57-4285-f6e5-08df579089f8
X-MS-Exchange-CrossTenant-AuthSource: DU2PR03MB10163.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 14:10:41.5164
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: zEhLeLdDQ9YiL3NNLgDj70TPvA63cFGxsKEltn6xGMWFGtXKYuGNm3DGRd7E9TRKbFLFoTbx3CZmL04gnpcNCg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BESPR03MB108440
X-purgate-ID: tlsNG-33051d/1796998243-7468B4E9-170EA2E0/0/0
X-purgate-type: clean
X-purgate-size: 1127
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Stefano and Jan,

Thank you for the review.

On 10/12/2026 09:19, Jan Beulich wrote:
> On 10.12.2026 01:43, Stefano Stabellini wrote:
>> On Tue, 8 Dec 2026, Mykola Kvach wrote:
>>> --- a/MAINTAINERS
>>> +++ b/MAINTAINERS
>>> @@ -291,6 +291,16 @@ M:	Rahul Singh <rahul.singh@arm.com>
>>>   S:	Supported
>>>   F:	xen/drivers/passthrough/arm/smmu-v3.c
>>>   
>>> +ARM SYSTEM SUSPEND
>>> +R:	Mykola Kvach <mykola_kvach@epam.com>
>>> +F:	xen/arch/arm/include/asm/suspend.h
>>> +F:	xen/arch/arm/suspend.c
>>> +K:	(host|psci)_system_suspend|HAS_HWDOM_SYSTEM_SUSPEND
>>> +K:	\b(prepare_resume_ctx|hyp_resume|mmu_resumed)\b
>>> +K:	\b(resume_cpu_context|RESUME_CTX_\w+)\b
>>> +K:	\b(gic(v[23](_its)?)?|arm_smmu|ipmmu|scif_uart)_(suspend|resume)
>>> +K:	\b_?ns16550(_delayed)?_(suspend|resume)\b
>>
>>
>> I don't mind but this is a bit overengineered :-)
> 
> Imo all the K: should really go away, especially if the plan / hope is to
> eventually promote R: to M:.

Fair enough. I'll drop all the K: entries and keep only
the R: and F: lines in the next version.

Best regards,
Mykola

> 
> Jan


