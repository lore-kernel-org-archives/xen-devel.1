Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD5C7606A31A
	for <xen-devel@archiver.kernel.org>; Sun, 20 Dec 2026 19:21:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=rIgz4osm
Received: from list by lists.xenproject.org with outflank-mailman.1543304.1718789 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfMSX-0005Hn-46; Sun, 20 Dec 2026 19:20:41 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1543304.1718789; Sun, 20 Dec 2026 19:20:41 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfMSX-0005Hc-04; Sun, 20 Dec 2026 19:20:41 +0000
Received: by outflank-mailman (input) for mailman id 1543304;
 Sun, 20 Dec 2026 19:20:40 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <milan_djokic@epam.com>) id 1xfMSW-0005HW-5d
 for xen-devel@lists.xenproject.org; Sun, 20 Dec 2026 19:20:40 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfMSV-000X2S-IR
 for xen-devel@lists.xenproject.org; Sun, 20 Dec 2026 20:20:39 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <milan_djokic@epam.com>)
 id 6b282a62-e002-0a2a0a5209dd-0a2a4502a53c-12
 for <xen-devel@lists.xenproject.org>; Sun, 20 Dec 2026 20:20:39 +0100
Received: from [52.101.69.132]
 (helo=AM0PR83CU005.outbound.protection.outlook.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <milan_djokic@epam.com>)
 id 6b282a87-4900-0a2a45020019-34654584b590-3
 for <xen-devel@lists.xenproject.org>; Sun, 20 Dec 2026 20:20:39 +0100
Received: from AS2PR03MB9587.eurprd03.prod.outlook.com (2603:10a6:20b:595::7)
 by DB3PR0302MB9233.eurprd03.prod.outlook.com with HTTP via P2P;
 Sun, 20 Dec 2026 19:20:37 +0000
Received: from AS2PR03MB9587.eurprd03.prod.outlook.com
 ([fe80::daa7:3b97:acb3:67d5]) by AS2PR03MB9587.eurprd03.prod.outlook.com
 ([fe80::daa7:3b97:acb3:67d5%6]) with mapi id 15.21.0731.011; Sun, 20 Dec 2026
 19:20:37 +0000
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
 b=OFGZhL3+0+spSm+TTmT5ex9+pL/zeiasUwuMjA8Yz03oW76iX1V81sZHp5Ui9S+aXvCDV0JnL94k2fH6MaTEaETm0W2cROtrerUFDSgX6R+d1eNArAsPZJyUH6RxbUPUig7LWcbXhLAmfgCjiFoH4TZgjrpUkDbtBox7JTBzwii8kIPqfQ/qAaUkG7avrzaPDpswCS1q06bMLQUpMezGsKmqHO60hQNtu8e24rP3NZqOD2nANWRDoXekr+dGXsAiiyAA3etfq+zC+/W/D3KexR83HfcMrk0QHtoMcH/YNbQVh5o72mxF9u7yHDoWhfbYnfWeRJOk/SdliPHdwY/f2Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MZuRbuvH3OHUsfj154osFtVeRabhM8IMLfgUNVNU9hU=;
 b=FRKKh45d0G13C04bKwqmOS0aApyPezXcaqj8qSPw1dPqf9yoMkRB/WH5Fwky1CwZoyGT976p/pvr5Qb1uIEtcRN6x3tncOoZmy6K2l2DAMGfDkM5cT3z7msLzu7m+a00KtG/I+26ZIbC1YW99tShHLROSSvyDTZ3LwJJ8tHtFJt8qxo44zXd/3Nywcny9OafcpQM+Hxb1ViamTK8avBYbA8022BoZ6GOghzs+Ii2O4hfjL+gFPS4TgzZd5ul1ORVPi9wM7d0n3flfmWUufrW7k/sNeceoq4peOj5FW+ovejgOPDhCkDpI9pbbEKioW6/3nM/3jKPE3BBM0ZfC2LM3w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MZuRbuvH3OHUsfj154osFtVeRabhM8IMLfgUNVNU9hU=;
 b=rIgz4osmsFp8sziHpiWgzAfDD5mKwZgj5yr29cBrI2EYLl0g5gmvTy2yvwkGjGTLo3tGfMuafw5czNvNmmFGyR1ovSUGeZACjcVWCyA6SQcUFiZHSv7Mj/oCD0Qpb/I7Gxx8ygvztp97GfthgKws/NWo9vWgHOlVesBbrL8y+ZfUti2Q11AZKjMxQaWsiLLckjDhFap1DVe1glduoI/gmBYZcxnaSyXCr76QxQTcH+FCTkUlzYNYg7ROcOMeRtASgQfBr61YygoaLkJUxl22mM97jzYZPMQr7Uca7nRQI55Bbc6N3NK5gg+Rb6Z4ypseoQ8COKp+DBTRv5W+0/sWnA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
Message-ID: <2190d480-26e8-4282-8c42-402bec2631ab@epam.com>
Date: Sun, 20 Dec 2026 20:20:35 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 16/22] xen/arm: vsmmuv3: Insert vIRQ properties into
 vIOMMU device tree node
To: Anthony PERARD <anthony.perard@vates.tech>
Cc: xen-devel@lists.xenproject.org, Rahul Singh <rahul.singh@arm.com>,
 Juergen Gross <jgross@suse.com>, Stefano Stabellini
 <sstabellini@kernel.org>, Julien Grall <julien@xen.org>,
 Bertrand Marquis <bertrand.marquis@arm.com>,
 Michal Orzel <michal.orzel@amd.com>,
 Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
References: <cover.1793726692.git.milan_djokic@epam.com>
 <cf1f3be236c99fa0a0ed1b25f9e580a0be3c411f.1793726692.git.milan_djokic@epam.com>
 <1796206982.8631fc262581453bbf619ec5b2062170.1a236477695000637a@vates.tech>
Content-Language: en-US
From: Milan Djokic <milan_djokic@epam.com>
In-Reply-To: <1796206982.8631fc262581453bbf619ec5b2062170.1a236477695000637a@vates.tech>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0076.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:cd::20) To AS2PR03MB9587.eurprd03.prod.outlook.com
 (2603:10a6:20b:595::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AS2PR03MB9587:EE_|DB3PR0302MB9233:EE_
X-MS-PublicTrafficType: Email
client-request-id: 7272aeab-ac56-4e50-9de1-6cfd7e45d0af
request-id: 91e9fa75-fb9e-4c47-a5fb-08df5ece53ac
X-MS-Office365-Filtering-Correlation-Id: 91e9fa75-fb9e-4c47-a5fb-08df5ece53ac
X-LD-Processed: b41b72d0-4e9f-4c26-8a69-f949f367c91d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|376014|23010399003|1800799024|366016|4143699003|11063799006|6133799003|261021121427099003|261009223027099003|261022105027099003|18002099003|22082099003|56012099006|261028144727099003|261026121527099003|261102123227099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
 8WiOiB04m1e0UsvO4q6dFOU0E3oPgTjiBNzxfN9TP3gbbReGBqb+vR1pRgC3TWXhz46bcZZxwxrgxPHJHEz0yP1Tr4ifScMdlkVpy8cN1DfIYL+NHvnHxJgeN0TY92bev8p4xIhzLr1LrOZ2V21YiXsD+wEJYQoplwtSKCEGnw+U2CMXJhVJfbsmM9GjmNtkI0DpXk8pOhfYhMoP1M5EfEDvlT2lIywHkQ6S9P1S41OfZ6zoxFmkTXH2esfJKrhaLqdRr7ichq7dlECgw8Ihr6fmWtVQl1Z8+EsJLR15Nl4J4WulPFKmNYbga4iT4cdstGVnN6j1AOmxZtft71XhGnVzSYMmsE8lYPDPbaYnZWGmzYviU0uJrnlq4Opx2engPHI+kuHzPbikJKENZxYmmChf0IvPCx1pNe9vqt+ZYUr87y3X7GtkgJp6aVYNFyVPx8jdRGfx1ksELdAQDB4dNRwkZOnFxAb0bUR5Dfub0Y7vOvVMWyQeEX4LNJJLtmYd9QreDpDNkKB0v3CN0JKxqTwr4CMFVdsq2wL3zK4KBPqHNB/kbqwiPlKFqPBDp2+gV+CeDKn4MXMCkI7qWpHpkBJtFDsNz+B9v1yRb9juXpu/tDVPuHnSWj95AWE97S8ehXJZoM6ibQQDdHQPQriJ6s7LhaylzJ6qzlrHV4gaDwM=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(1800799024)(366016)(4143699003)(11063799006)(6133799003)(261021121427099003)(261009223027099003)(261022105027099003)(18002099003)(22082099003)(56012099006)(261028144727099003)(261026121527099003)(261102123227099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?YzBGWEU5cHpVZGlUV3pJNzc5MkxoaEZOYlE1cmdDaFhORlRCTUlybHAvVzli?=
 =?utf-8?B?cVloSytrSlE3K1JEZGxiM2ljWjZxK3BVQ1U3QVdKbzZQUG5nK3BqMUhlQnJD?=
 =?utf-8?B?RjF6K2w0aTAxZGJUckNyT1g3TkVJRHptd213UTdVOUoxVDZGcVN2WFRyYkhD?=
 =?utf-8?B?TDZmVEp1dEhWSDl0czZRbUI3T2RkZjl2bk5CclgvSDZqZ1pYWlN0T1FhU1hC?=
 =?utf-8?B?Qm1iaEg5U2FJZG50MkhJVEZUVmo2S21JZzgwTXA1NE1EWkJIdU00SzREZDF1?=
 =?utf-8?B?TWF2VTBrVjJENTZocUQ5dHphdU52WEhkTjZJVDBXSGh2MVpmd1p3OTFQSFRz?=
 =?utf-8?B?Qk8wcFozaDVlY1d2K2FoUk90UkY0KzNzRDUvN093dVY0dnZwUk9wSFhBTVhl?=
 =?utf-8?B?cEg5MVZIVGpjY09uUnJub2t3YnY4WlVZY2lCYm9vTWhLTStRWmpyby9MRUhU?=
 =?utf-8?B?NTFHVnJaMmU3a0paNFcvSk5hKzVOVWd4UUJRTis3K3l5RlI1V2dJU2dYUDZr?=
 =?utf-8?B?Qkt4czlXUXU3MUhpbUJsRFBqSmhqSUh1djZmMktrWDdGc0duNzYzWFM4VDIv?=
 =?utf-8?B?dkxDeFJQSlRWdmRDcGZ3Q1VuZVdwVisrb1FKTEZPQ1N0L3hmclRTOC81UUY2?=
 =?utf-8?B?RVNwSmU5ZDF0U2tvU0puVjllMHNwYWNJcFYvQW1XcG5iUDhEKytUeG1kL1k4?=
 =?utf-8?B?ZXI3QVEvR0oxR01xbk9yU0RqcDFvWVVwZ0V5SzhGRlVrUjhlUGxhZ2lUY1E0?=
 =?utf-8?B?ZFh3OTE0N2ZtVVNEK1FqS3hOT2VxQzFCam9OV0hBdXdhZzFzb3c3MUE2Wmll?=
 =?utf-8?B?YTBXUjRxbFM4S2hDdHBXaVdNRXRaTVc2Zjc2K0NWZmZuUDFiNkZnc2FXdUdr?=
 =?utf-8?B?UGpPTVNTNkRId2VVOGZ3S0d1M3lhQm9MN3E1enBieVg1d2RMWFhzdEp5NGE0?=
 =?utf-8?B?KzloMHFsZWxvcFdkVURGdGhNMzNZTlNCZDBQMkdBZTE3YmRxdFppdUdSMDdX?=
 =?utf-8?B?UmVVRS93MEwycnY1ZDVQTDh0dk50eW1rQWxSUkxuMVZrZ3VZMVVlcGNUUXA5?=
 =?utf-8?B?eGw2dEFtYW9vaGNmZGxlUXM0TWtFb29yRHNEdE1pbGd6MHhpMGNaM01lMTZB?=
 =?utf-8?B?YUZvY3VUMk9RcXJvbm1RUXJCYU5zRk0vZ1REZzNWVUtTT3kvNG5OVWZFWVUy?=
 =?utf-8?B?aGhhNGpLRjFjRlBBVHBiWHpSbWp4VHM3VmZ3NzdqUU53QXYrNXpBemUrbVlB?=
 =?utf-8?B?bU5iaVZDVWN3VUprdHNHb3pxN3RCQm5QQnlObDhLVEVHeEpPU0FmVWJqMFlW?=
 =?utf-8?B?Z2NOYU1NcmdZYWdSTldtbi9PR2phVHJrTktqRHJVV2VNemxNNWFJa3dWYmVr?=
 =?utf-8?B?MlNKL3BZSWs1SnJFcXYyLzFlNWVnQmtPWGN1ckpRa0dYa1Z3RSsyQnBMTm9I?=
 =?utf-8?B?SjlIM25hYUR3RXBHNzB6QWRlVGN1cTZZQWxDbUdKRkpPdG5GUytNdnFKY00y?=
 =?utf-8?B?VVZ3aUsxNndjdElaNFNacWpHdTlSb1FndUlOMmQ4REMzVUFkS1JLNkhESi9K?=
 =?utf-8?B?NC9UUVZxSlR0VytRdUlWZS9aQnE1SEROSGVtcFFXODAwUVhzTm80Q1hWOW96?=
 =?utf-8?B?MEhCUG5nV2RQZXA3Q1FPVmRIR1lPRUVSVjN0L1BKSVROTjdYd3ZORlVZblRl?=
 =?utf-8?B?VFcxaHFxSzRKb0locm93eXQrVDlsUzNKRnh0aExwSHJBZlFOYWhsN2xUT2c0?=
 =?utf-8?B?RVUwdjhQUXdIRWdWQlJ6QzlmS3FoRlhTdDgvSXlCekFZeXdwT0t3ZWg3ci9D?=
 =?utf-8?B?M08vbnlpcG52RVhpWktEcUM0dlBnR2tFckFnQUc2ZTBhRUQyZW9BZmtXdGVs?=
 =?utf-8?B?bXhTLy9sRS83SlRYVlNuVWk2MVpRYXhNRTdYbmx5eWNjQm1BRDkrdWQzMC80?=
 =?utf-8?B?SzhqWXVIeFFkWGhkcmcvWEhXYUk2TDBUZ2cxc1MxdlR3V2dCQ0lPSXUxSjVJ?=
 =?utf-8?B?N2kzWVFuN1h3TEt4Zlk2TzNOOStnUjdlSmFYK1ZyWG55Mk5HanJaSEE5TzVw?=
 =?utf-8?B?ZVplSkJNbDJrRDB5STlNVkNFN1hhMktOQ3pNblhESFpjclExNGxrTTR6eVZC?=
 =?utf-8?B?VkxDdmVvYnlqYjFrdzdmVmtwZEtWUDU3T3FaYjk5WG8zM2RMVnNCTnBZbEt0?=
 =?utf-8?B?cnRwQWo0NHZ1eEdZQ1EwakRxaWxFK2RBVzNzeW9PUkt0bkdkQUJNdUVKOHBI?=
 =?utf-8?B?WVU0K2xpcHFEY3RBZFp0NFZXTUNBclFlRkFNSkF6L0tIaFIyWUFCTXI1ZHUr?=
 =?utf-8?B?OHFXT3NxK1dkSGZ3MGF2VUwydjFjOHdweW9kOGZsYzNDcEdVUlZTdz09?=
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 91e9fa75-fb9e-4c47-a5fb-08df5ece53ac
X-MS-Exchange-CrossTenant-AuthSource: AS2PR03MB9587.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 20 Dec 2026 19:20:37.1335
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: KQz91AXFi1TKklPjDE/K6YS4ilM8a7uwXpwc0nsnupIN9fgnbX2BupPvxAhVOFWVSfDDk8qBZQLHQC4aTb62CQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB3PR0302MB9233
X-purgate-ID: tlsNG-720697/1797794439-F87266C6-1CB42E54/0/0
X-purgate-type: clean
X-purgate-size: 3756
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Antony,

On 12/2/26 11:22, Anthony PERARD wrote:
> Hi Milan,
> 
>> Insert vIRQ properties for event queue and GERROR handling into the
>> emulated IOMMU device tree node for dom0less and libxl guests.
>>
>> Signed-off-by: Rahul Singh <rahul.singh@arm.com>
>> Signed-off-by: Milan Djokic <milan_djokic@epam.com>
>>
>> diff --git a/tools/libs/light/libxl_arm.c b/tools/libs/light/libxl_arm.c
>> index bbcc989284df..72b19d68af10 100644
>> --- a/tools/libs/light/libxl_arm.c
>> +++ b/tools/libs/light/libxl_arm.c
>> @@ -86,8 +86,8 @@ int libxl__arch_domain_prepare_config(libxl__gc *gc,
>>   {
>>       uint32_t nr_spis = 0, cfg_nr_spis = d_config->b_info.arch_arm.nr_spis;
>>       unsigned int i;
>> -    uint32_t vuart_irq, virtio_irq = 0;
>> -    bool vuart_enabled = false, virtio_enabled = false;
>> +    uint32_t vuart_irq, virtio_irq = 0, vsmmu_irq = 0;
>> +    bool vuart_enabled = false, virtio_enabled = false, vsmmu_enabled = false;
> 
> Could you add the new variable on a new line instead?
> Having many variable defined on the same line is just hard to read, and
> even more when some are initialized and not other.
> 
>>       uint64_t virtio_mmio_base = GUEST_VIRTIO_MMIO_BASE;
>>       uint32_t virtio_mmio_irq = GUEST_VIRTIO_MMIO_SPI_FIRST;
>>       int rc;
>> @@ -97,11 +97,21 @@ int libxl__arch_domain_prepare_config(libxl__gc *gc,
>>        * of SPI VIRQ for pl011.
>>        */
>>       if (d_config->b_info.arch_arm.vuart == LIBXL_VUART_TYPE_SBSA_UART) {
>> -        nr_spis += (GUEST_VPL011_SPI - 32) + 1;
>>           vuart_irq = GUEST_VPL011_SPI;
>> +        nr_spis = max(nr_spis, vuart_irq - 32 + 1);
> 
> Why is this changed? The comment say to "increment" the number of SPI,
> but with max() the value isn't increased anymore. The fact that
> `nr_spis` is currently `0` is irrelevant.
> 

This change is not necessary for the vIOMMU work, I'll revert it and 
keep the original increment.

>>           vuart_enabled = true;
>>       }
>>   
>> +    /*
>> +     * If smmuv3 viommu is enabled then increment the nr_spis to allow
>> +     * allocation of SPI VIRQ for VSMMU.
>> +     */
>> +    if (d_config->b_info.arch_arm.viommu_type == LIBXL_VIOMMU_TYPE_SMMUV3) {
>> +        vsmmu_irq = GUEST_VSMMU_SPI;
>> +        nr_spis = max(nr_spis, vsmmu_irq - 32 + 1);
> 
> Here again, the code say `max()` the comment say `+=`.
> 

For this case, I will update the comment to reflect the used logic.

>> +        vsmmu_enabled = true;
>> +    }
>> +
>>       for (i = 0; i < d_config->num_disks; i++) {
>>           libxl_device_disk *disk = &d_config->disks[i];
>>   
>> @@ -170,6 +180,11 @@ int libxl__arch_domain_prepare_config(libxl__gc *gc,
>>               return ERROR_FAIL;
>>           }
>>   
>> +        if (vsmmu_enabled && irq == vsmmu_irq) {
>> +            LOG(ERROR, "Physical IRQ %u conflicting with vSMMUv3 SPI\n", irq);
> 
> No need for newline "\n" with `LOG()`.
> 
>> diff --git a/xen/arch/arm/dom0less-build.c b/xen/arch/arm/dom0less-build.c
>> index 6bd705102f09..9e519ff3da94 100644
>> --- a/xen/arch/arm/dom0less-build.c
>> +++ b/xen/arch/arm/dom0less-build.c
>> @@ -256,6 +257,22 @@ static int __init make_vsmmuv3_node(const struct kernel_info *kinfo)
>>       if ( res )
>>           return res;
>>   
>> +    res = fdt_property_string(fdt, "interrupt-names", "combined");
>> +    if ( res )
>> +        return res;
>> +
>> +    set_interrupt(intr, GUEST_VSMMU_SPI, 0xf, DT_IRQ_TYPE_LEVEL_HIGH);
>> +
>> +    res = fdt_property(kinfo->fdt, "interrupts",
> 
> There's `fdt` local variable that you can use instead of `kinfo->fdt`,
> like every other call in the function.
> 

Will do, thanks.

BR,
Milan

