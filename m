Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B27E606A31F
	for <xen-devel@archiver.kernel.org>; Mon, 28 Dec 2026 08:12:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=qhx5wl8H
Received: from list by lists.xenproject.org with outflank-mailman.1551598.1723314 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xi5pv-0003KU-8l; Mon, 28 Dec 2026 08:12:07 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1551598.1723314; Mon, 28 Dec 2026 08:12:07 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xi5pv-0003KM-5Q; Mon, 28 Dec 2026 08:12:07 +0000
Received: by outflank-mailman (input) for mailman id 1551598;
 Mon, 28 Dec 2026 08:12:06 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <takakura@valinux.co.jp>) id 1xi5pt-0003KG-FG
 for xen-devel@lists.xenproject.org; Mon, 28 Dec 2026 08:12:06 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xi5ps-001VQf-13
 for xen-devel@lists.xenproject.org; Mon, 28 Dec 2026 09:12:04 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <takakura@valinux.co.jp>)
 id 6b3219c7-8faa-0a2a0a5109dd-0a2a4506e7a4-16
 for <xen-devel@lists.xenproject.org>; Mon, 28 Dec 2026 09:12:02 +0100
Received: from [40.107.74.96]
 (helo=OS0P286CU010.outbound.protection.outlook.com)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <takakura@valinux.co.jp>)
 id 6b3219cf-3eaf-0a2a45060019-286b4a608f4a-3
 for <xen-devel@lists.xenproject.org>; Mon, 28 Dec 2026 09:12:01 +0100
Received: from TY5P286MB319683.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:403:511::19) by OS9P286MB7384.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:451::17) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 08:11:58 +0000
Received: from TY5P286MB319683.JPNP286.PROD.OUTLOOK.COM
 ([fe80::5f8d:a6bf:3b84:5a82]) by TY5P286MB319683.JPNP286.PROD.OUTLOOK.COM
 ([fe80::5f8d:a6bf:3b84:5a82%6]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 08:11:58 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=valinux.co.jp header.i="@valinux.co.jp" header.h="From:Date:Subject:Message-Id:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck"
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=M1yerv7ydPZZa4g5CcfdtkfWj2o0A38KboYZ5yH2nzPQiUJwFMb+MijyhZbUXa3hWOpJSyYjvvL3iDTYxWG+UdaoTOkK0nkoB3cQnCJxJxf1pr9LZkiQGpJS5hlx+CNIJasXUq3whV8P74u5RmJhymYkPYsylFzVd+KXC6osqB/KmgXyg53X0TJ6mW/DCOQn+2r9bnJ5sowAjB3zhEawgdLnxDD7SA9dFS9ikow2N//BxVgmrguAI+Wpdv9uptYfVgTfx4CMnTDogrXR2uJH+44X8iYJoOJ6QF6PZmRjTXF/GYX3sTJV0CqouruFYRV4nNblyIdG6ZfKDhIi95wDdQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Fc85jMGahcXmIEMP4jjXwB5I64OdDv38YZfqkCzI2ns=;
 b=IZKW0MAXEiIyq//mM1jUHL9FlyNAY0k+v3nyxMJ3bwy+4qCACIIOMCFdaYIlz/Bxx1+iEePQpVzYxjclcRngYCZdPMpeyGRA8OS5ezog7TEpalOYN1DqfYLYT5dzwELnl+Q3vFq9z31h9gEgY+6BsS/HmfVyDpX2gfTKsYDQgALYJZddv5Ju1y4nfNHnlsfc15Uc7vO3dwFunQtTdJnLpxLH0oN2zYKnhzR97oNYbyo70W5fCzL2nb2vQz3n/I5+jOdgh5Zm17AoPiWzwjOICuGLsBP859sY1QRdEmk5Y8c27JWRw4eNHmmP5S5ZFMWGBFKPtBi0xiuhdI0wpkLsWw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Fc85jMGahcXmIEMP4jjXwB5I64OdDv38YZfqkCzI2ns=;
 b=qhx5wl8HLRkYtwV1jIFixvtvcYOohaCwo5kxqAYzRinoXXij7Y+vRojexwj6+IjZRV8vyjkrZd+RO0pQn0mgzKEd3B2TUqGPbXeP3JpHBJTaCHKexIaH5ehY4W+MP12qkBs0qsNYYjHsUmwQQ4TkXa1Iym27iT7NeiUPpeV1rc8=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
From: Ryo Takakura <takakura@valinux.co.jp>
To: jbeulich@aol.com
Cc: roger.pau@amd.com,
	ross.lagerwall@citrix.com,
	takakura@valinux.co.jp,
	xen-devel@lists.xenproject.org
Subject: Re: [PATCH] xen/livepatch: Reject duplicate old_addr within a payload
Date: Mon, 28 Dec 2026 17:11:51 +0900
Message-Id: <20261228081151.97854-1-takakura@valinux.co.jp>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <1a52cba6-dccc-4995-92f7-4db316685837@aol.com>
References: <1a52cba6-dccc-4995-92f7-4db316685837@aol.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TYCP286CA0170.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:3c6::11) To TY5P286MB319683.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:403:511::19)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: TY5P286MB319683:EE_|OS9P286MB7384:EE_
X-MS-Office365-Filtering-Correlation-Id: 6f379141-b4c9-462d-9ada-08df64ba3e24
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|366016|23010399003|261223233116899003|18002099003|22082099003|10067099003|261022105027099003|261022075727099003|261026121527099003|261026140227099003|261028144727099003|56012099006;
X-Microsoft-Antispam-Message-Info:
	F7m4D6L5U3knXHDnnQ0uGkAMwG0Xjl/B3Ys1Fld6SGU6iVoZJeTX3i56JYo4u3oEbYzCEKVHK4lvemDIuJO+Zb1K8aPTGt3eI+vMLuHs+4jMk5pSe5mJ44ZhC2DH8Dx/8DH0QEurSPKhC0rrgCXbp4NFDL8CelwS2abA7v/esQlfXpoZ78Vwp5yuOhvhjs4WOWCm6A1enNwV/l3pCGUtZoeZ2AkOo9E/siekxf3IGU1pf1CQmCNJcOyBVc19FAK8QHgbwA+XGBN/Fp/wVkiTixifFpGWcAaHeBgrfkbFn+B7KsO7oKhVcPIxLhAl/8uS/YoOKFxLcKYsqYlKZmBsj00x1irKsbfDwfQn8JqV+2ns2YHBmAgKIWlcnggu/H2qburqL+T6pdko39SSwfrkY2dg17HsDbDnStLB1TyQnsSJ8IgiAoQekkMiM7IckSAJvQDftB/vSiY5xjBW+e+JulmRlnYPgRNNYjDX9aKpBRbOUeiZrGi8zBG/c9I3QyrcjASLUWEV2V9dgk9M+RpIn0yPMZ61VIuj5wers60UsSYKThDk32Bq3BVk0Cf+kx4YzwsMKqRSMiK9TDywIJw6YWEvmAqwO+yJba0R686lVTZzHjCucvxMcJAgOM7eV0a+fYMuwTfwXQXDddtiUZXubW8/zRsIiR8hBSHrnw/HAS8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TY5P286MB319683.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(261223233116899003)(18002099003)(22082099003)(10067099003)(261022105027099003)(261022075727099003)(261026121527099003)(261026140227099003)(261028144727099003)(56012099006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?jgOLTV2C3ICTa4+t0fC8+yDvbQGA7QHhcGINCyJsRzgFHX0yPa1STXtl5bU8?=
 =?us-ascii?Q?cTVUkXSUC3gVFlrq6SBjO8E5cnmN6xvP88iuqS5jUI3WYjwHETa9PX5zXE2c?=
 =?us-ascii?Q?TTYcAd4mpNz1RrCQHKFvUfp4b6jE1wZzn0vs2m65ff2W0/GqNaGY9ulIXQvl?=
 =?us-ascii?Q?P4KJ17NjyVQXpc+lPlyBAu5bFNhWSVpVVpoyfNJrXBHSc8AiL3+TJ0oE/yYg?=
 =?us-ascii?Q?XR9ECqE3Sr0SzBlD2XAuD78jAGQbtkaPGZzSRgyCtN0SKYBvzFLlZzinIi/F?=
 =?us-ascii?Q?piAzvL/OVkkWg83qwCvGQCPmyetIieJBFk1Ov61wavNxj48NPGLzCM4YH5at?=
 =?us-ascii?Q?PH/pZkVlhdNmOzOjbtwrF7GYuqf+UCWfjSAWOv4WyGgPpPb5kuNBkOM0+RBz?=
 =?us-ascii?Q?Fl3aXC4pxiq+vDr9nVl2Gic6lO9yRhjj3k7K9B3tG0qfEX5Y1RkGvzFbB1c4?=
 =?us-ascii?Q?VCO7UjyrKau5uC7zPYGPtqK4/Oql6TdMYRQxtzemYIA2aew62lb5jmxYeOiT?=
 =?us-ascii?Q?/tXpWJDn/qIdnEvEidQpQlbB5XMQURbPPKbVpP8TUXnXG+OQjjkykXEAEQIK?=
 =?us-ascii?Q?QSpf9oA3l2XdflPZzsGDngZjsTVFlTP3t315/5vuyFFSpPRqseyy3Rl1oLld?=
 =?us-ascii?Q?8z44lRwW2nXjweTMc9v4eMnPyusVYvBSXoSN5K4uUBn6awts+lVqNAf+4sqI?=
 =?us-ascii?Q?dxZKs6g5pSOv8UGD60GoV6LlRwFiA1sfOMAOxhAXCTGF69C03n/ZYk5YFsNy?=
 =?us-ascii?Q?7f27ASXrOhH1Aulb6XsduzDUDPJTw8EEJ3jwJMnqAO2HlljRNqMEToTgET1I?=
 =?us-ascii?Q?6aPCH/nH5x0GW7uMHGdsVflFrykJfQhu3tN/flTm0QQeVxEGLrLCB6LjiQ8g?=
 =?us-ascii?Q?xYo/VqmbOsknC3XpQ8p6NMT3Aid1SNx8S+4b/5tepDwVlx1/ofGgti0vhVw9?=
 =?us-ascii?Q?6TpuKJCHDOhojLHztyBRvhjan4o5naDfRKWB1E5tEYUd+X7/MSpgLIlW/J5d?=
 =?us-ascii?Q?bfUdoWBfQWW+Rn6c605I2KCEcONHm28xoWhgm/sAQfSu7OvoH6ZMoW4UfkIU?=
 =?us-ascii?Q?EA0Q4qYUcyhgAyp81gBoofV/8ZSXD7J0whLQwNx60JWdRDYSboyHoQc61VTn?=
 =?us-ascii?Q?p9nL1szi43h2WLaFWujByaQdeN773A/EBL7/26pxvX1bWwZoWeQetqHW5tvC?=
 =?us-ascii?Q?H4wNyCMITNCUK3o1UKjpRznseHLiu2QYN3alHEPgbRZQRgdnJvfLsvb47HBO?=
 =?us-ascii?Q?2kAvJEyY7ruExaG7brubR8pKzBmiyv/bgyF5nt+YR+pCmau4USRevFy5fKrO?=
 =?us-ascii?Q?0JKWJfMZVcMx80Id0xYwYXoOcwMUbQ8BJjyqDGPJShkg2cOlJ9XrgA2CNEdA?=
 =?us-ascii?Q?oyHXzjG1ey9W94JC20w/hRIZWuGyI+Wk0N8NIibfwcdzDlWp2hNJ63bs1cpv?=
 =?us-ascii?Q?fqPe3D4gvA/LWat8cejzUyJf2ZgM9d3xo57L4wRrSf3TWP3TyP0hYHmJZord?=
 =?us-ascii?Q?si4lo87iugwDX/E6amEBUHFRB8NJ8g2Lhg34fDMJpTedx6U37ljIViFYDnLy?=
 =?us-ascii?Q?hqiDThrqxMlfhPjCf9AxX27kxDzoVSZ/6KmmGHWb4opQRRDVj0ZhGUSdbz+x?=
 =?us-ascii?Q?iEes3Gl0ZZuCb6ZmV4uW7gJYD6zGwd2OkHoIU8GOFuxX9RaZr7fhV4PYnekv?=
 =?us-ascii?Q?Avx0W1V0vyKftkBf3m1xitkeS2eZhS/KzKEdDl+hz3Sw8O4hBUf6VtYBjOYn?=
 =?us-ascii?Q?zvMTLPQRTQ=3D=3D?=
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-Network-Message-Id: 6f379141-b4c9-462d-9ada-08df64ba3e24
X-MS-Exchange-CrossTenant-AuthSource: TY5P286MB319683.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 08:11:58.0212
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ZpWVVmdd9dXhjCCGNIt/23l2T6GJ/yv04dMCmAL4Y+ErKCDas6q7v8lbXaIdrkfBnNEzzXT79HwcAnes0t6zuQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS9P286MB7384
X-purgate-ID: tlsNG-16d1c6/1798445522-8614D099-C3E30B38/0/0
X-purgate-type: clean
X-purgate-size: 1466
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jan,

Thank you for your comment.

On Mon, 28 Dec 2026 07:46:03 +0100, Jan Beulich wrote:
>On 28.12.2026 01:39, Ryo Takakura wrote:
>> @@ -728,6 +728,16 @@ static int prepare_payload(struct payload *payload,
>>              if ( rc )
>>                  return rc;
>>  
>> +            for ( j = 0; j < i; j++ )
>> +            {
>> +                if ( f->old_addr == funcs[j].old_addr )
>> +                {
>> +                    printk(XENLOG_ERR LIVEPATCH "%s: The payload contains duplicating address\n",
>> +                           elf->name);
>This is checking a special case, while leaving the more general one
>(overlap without exactly matching address) alone. I'm not sure this
>is overly helpful.

Ah, I see. I overlooked the overlapping case.
Thanks!
I'll make sure the next version covers the case.

>Further, for this kind of error message I think it would help if some
>indication as to the specific conflict (address and/or name) would
>also be logged.

Ok, I'll make the log more helpful.

>Finally, nit: Formatting-wise imo this would be better as
>
>                   printk(XENLOG_ERR LIVEPATCH
>                          "%s: payload contains duplicate address ...\n",
>                          elf->name, ...);
>
>Yes, we allow format strings to go past the 80-cols limit, but what
>can be done to avoid that should (imo) be done.

Ok, I'll make sure to follow this.

Thanks,
Ryo Takakura

