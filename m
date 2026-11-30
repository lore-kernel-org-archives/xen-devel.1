Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AE4C606A32C
	for <xen-devel@archiver.kernel.org>; Mon, 30 Nov 2026 02:38:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=cIxTiYSM
Received: from list by lists.xenproject.org with outflank-mailman.1507271.1700287 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xXrGu-0006cH-Il; Mon, 30 Nov 2026 02:37:40 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1507271.1700287; Mon, 30 Nov 2026 02:37:40 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xXrGu-0006c8-Dn; Mon, 30 Nov 2026 02:37:40 +0000
Received: by outflank-mailman (input) for mailman id 1507271;
 Mon, 30 Nov 2026 02:37:39 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <stephen.cheng@citrix.com>) id 1xXrGt-0006bw-Cl
 for xen-devel@lists.xenproject.org; Mon, 30 Nov 2026 02:37:39 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xXrGs-000fhO-AK
 for xen-devel@lists.xenproject.org; Mon, 30 Nov 2026 03:37:38 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <stephen.cheng@citrix.com>)
 id 6b0ce146-e002-0a2a0a5209dd-0a2a450c9a24-6
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 03:37:38 +0100
Received: from [40.93.196.3]
 (helo=SA9PR02CU001.outbound.protection.outlook.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <stephen.cheng@citrix.com>)
 id 6b0ce170-f479-0a2a450c0019-285dc403e7d1-3
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 03:37:38 +0100
Received: from CO1PR03MB7889.namprd03.prod.outlook.com (2603:10b6:303:275::14)
 by CO6PR03MB6209.namprd03.prod.outlook.com (2603:10b6:5:355::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 02:37:33 +0000
Received: from CO1PR03MB7889.namprd03.prod.outlook.com
 ([fe80::2d02:5605:87a2:6767]) by CO1PR03MB7889.namprd03.prod.outlook.com
 ([fe80::2d02:5605:87a2:6767%4]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 02:37:33 +0000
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
 b=cqAwGRSv82d32rfhxMpxaxY6U3J/nR/3MbyLU49R5uBFCEPpDtjS0/STIVvZpj/8eUo7PIVhQYWi3BWDTMV3AGWwlg7aLkpi874whqRn3PrKKqQHxWDieBsUlHCknsOI6uJFMi+Q1yrEoRoCrhECLLZATU//MqhhzNgzFJA8GqqQLsWfpbAO3EX0iIaKDZFjxXa+31D2fnm67laAKv7KqhT5ZiQX4SPDE8yO7avwnqCsvsy0DD9jZLUM9+yA6Xnf3Jph385cVJ9su/O88EZvf5kjUVlJiXYTJWp8a8v+pWKzRYM/GEF0iNsEU+kO9EDmlQqNL648SAmaBt03SRTAyw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Y50nUgAxdD8KEHv0QheIt9PMJQe6xvIEJmayrddMZGY=;
 b=LKYtCb3VnChrn1hwG7sY+r9VxQcwkkRMtc2HKmJbUO+uq+ePjOUxHoxMDvmjSHtPN/1jfflFSeFhnet/GuGNX84QbITrtonC7yy5gnfVE5tW/DEpG+XkFSqCxePJRl8ws+Dd1L0Rq0yTrQbYqoo7mIoIn+L/IHYWjKzf4MAKTaJKR6qZSkY75/eD+YQG1HSJBJwJcX55cObBZU+1Yi29AmNqRwGlse3Fm21dyenWxSdSlf6sPIth+tab2boGLKdXGp6w+8EIbMa0vqYJ/5GqSdixXPKsuNlkYvJ6QEa5iuf+zJcL7ZoWUh1YYbtu0smrvA5DHnNX2HsajlYu28dteA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Y50nUgAxdD8KEHv0QheIt9PMJQe6xvIEJmayrddMZGY=;
 b=cIxTiYSMUSIBHy6UdEQ6Q6uyiiLp/SWtn1LZr9zJ1JAs+qpqWGstegyTCp9sYsKK98LFQz+aHBFLh5S3fADavHlKcP1ZUG0i7itnMJXf9mWUgbp+FuolhxQoWUpVoOwoCHLYPZ7Co0q3xWhhKrLU/y7uqRxmF0KJXtRbSSCNMiA=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
From: Stephen Cheng <stephen.cheng@citrix.com>
To: chunjie.zhu@citrix.com
Cc: andrew.cooper3@citrix.com,
	jason.andryuk@amd.com,
	jbeulich@suse.com,
	roger@xenproject.org,
	stephen.cheng@citrix.com,
	teddy.astie@vates.tech,
	xen-devel@lists.xenproject.org
Subject: Re: [PATCH v2 2/2] x86/nestedhvm: Don't treat an emulated INT $n as an exception
Date: Mon, 30 Nov 2026 10:37:16 +0800
Message-ID: <20261130023716.16079-1-stephen.cheng@citrix.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261127075524.1138427-1-chunjie.zhu@citrix.com>
References: <20261120090013.271926-3-stephen.cheng@citrix.com> <20261127075524.1138427-1-chunjie.zhu@citrix.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: JN3P275CA0087.ZAFP275.PROD.OUTLOOK.COM (2603:1086:0:c8::16)
 To CO1PR03MB7889.namprd03.prod.outlook.com (2603:10b6:303:275::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR03MB7889:EE_|CO6PR03MB6209:EE_
X-MS-Office365-Filtering-Correlation-Id: 07e0a76f-472d-4946-ac1e-08df4e8ae2a9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|23010399003|1800799024|10067099003|56012099006|11063799006|261021121427099003|261102123227099003|261009223027099003|18002099003|22082099003|4143699003;
X-Microsoft-Antispam-Message-Info:
	/Cu/IJOqi5rFSlVeGxJ3JqMIz9Vlk7P/WgNQZSPJt7cNM6YS/hQrCtH2sJ5j04rEXHettK4HCp4dYV1QDm/BGUDtcVzr/c5k2N0zgA99Zf/OLweUECPnx2aOfZtMWBmHo2ZXrLmuC/kfMYg4Ho/2puSwgjGN3D659+CvKI9POYhwTAzipzLpeaiZ/XVrXRKNgmVNxC74J0/1ynT84hpX1cpARVSyZheijJWUi60dOnVXkONvEPiuRT9QUm36TmqrE3RFQdIJONf9BdLsjEyRJJnTNr0z6OTkXNh/4kDhDmLjfzjYvCo7stkTEhHuwgy4R7ENuwSyQ7F9DsR5T1OmZHaNofqX1zdixL3sd4ySRPvqRpF2jIru10Quunn3dvhP7nCOt0YDks5m/edKDgBOQYUr4LHMDsud3WR1ACjX3AnPYrC+WjvsfdlmvrTWY0a+QLrzBOaGVubii1I6KMJ2l64j8QPUTmmxBEGrJAQ8RFniMbNUDpcGqgakhLLuOq5ODwYuXwh0MM4mbVacBsOJpGayZa+hnyz626EV30IJZvSEWsHWBgJ8/SDRByMCWrTw3reCYQObQ6/QgQ5mPlMOTHOWG8uPXCXTbWvDAbUX3x0oPHE69IIEMfo6j/q7loi5cQWUw5XhxNegWBh5oBRjLPgjbUQC9VPbHkjpCYX2YL0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CO1PR03MB7889.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(10067099003)(56012099006)(11063799006)(261021121427099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?wJI1XD9b5XJ0C+uQB9MaQaFgbp1OjooCYhpBlKZFKjci8YeYobUFeGXA12Ql?=
 =?us-ascii?Q?gZlLXl5b+gk72zylEdUP9KIDoMXvh511a3Q49nW0o7fbpX/z8CLq/leUQ0UT?=
 =?us-ascii?Q?U6SOPjakwn8BdXUO8KHrMOURf0Hnxg4EOdgzY1Cmk16knrl1XPF1qsLI8Zi3?=
 =?us-ascii?Q?OG4LmQYsGsOsP/1QFly7qaMTO75EQkB/+vkA3EQxbx6plh/uYDzxbhZ9fXQ4?=
 =?us-ascii?Q?xMcHY9m14GP8fgrVrF+A0l82CLcUO46s2rAci5jl/V6w7vz8Im56hLyF3zh4?=
 =?us-ascii?Q?SB6645YcHYyN1b2faEzyMwaLoUfRpKudPxjmVs2EEr3ycN10U4TXDmrJAT2y?=
 =?us-ascii?Q?0FTfvkofFXRWh/P7uDwcnm7e5Mwtp4/1vfgx9lUXki/51psFjY8Mosu1KMhi?=
 =?us-ascii?Q?y5ImSy5HzDg9b5yvTRYYotM6jkyPAfCTCKh5mnc5p3THUTvg80I2+Sz64swH?=
 =?us-ascii?Q?MwHbhuR4WBxmnAvQ7uNQ0lrOpAq+zSRV3WBuNRlMewiG0j9w936LMB15+jNZ?=
 =?us-ascii?Q?H7ObB672Cc+PQ9lvjULoNnUNApVTKbOV9DvkNoSosGYigxBqNFMg60/bf8z5?=
 =?us-ascii?Q?hLjyRvIIvguWW4CoQd88AtHxdSAEYcNyz/RZpE0CIhFA8YjlljIbncbTjou3?=
 =?us-ascii?Q?OsnEZa7IcHo5fAjkoFV/7IZ4x2zude2en9P5+o/lhHF/zRNFYkTRlb2tI3H3?=
 =?us-ascii?Q?j+AZFGrGQWrEpS2og444oK2P9mFlDI840RNCFs4yXL5+NOhQLzA0o6RNfN+8?=
 =?us-ascii?Q?76esoKiPTJ3j3NNKzz+TfD6UYwZgY/ZbLOCmbsh+cQg9L3m0YOuhUIWTm3IC?=
 =?us-ascii?Q?he4FeaGbnfELONDKIitW06JK+01o9YwMcub7Hyu8nyCrNa+Qlx2q7ABbh8Fj?=
 =?us-ascii?Q?Y5g7QjQSo4zsOCC88zGV3jVsfRkwrLPbjK2rCDGv3auZDqsPJjnidsSc0Gmn?=
 =?us-ascii?Q?YgNf3oXQQoA74FIYGPWC+ivtndYux2e09IzgE8/3x7p3ZoslRB2itgN9FxLm?=
 =?us-ascii?Q?71i2WQSseNUhWMn/QNengSK+Oeov3sr8PtQTYHZFun7iZWTXPrxVsPHP0Kjx?=
 =?us-ascii?Q?xLO+F/cvwcf8wZPH4Trjpv04A1FJuWPQa4CsQvb02kWy4TeR9VffAuySwZqF?=
 =?us-ascii?Q?nOHu9MGkGst5ggrUhlC6AKvB4qIRijzwZ2r0WCKBis+0MUmc8pMikcZYc6h7?=
 =?us-ascii?Q?Yl0mXFudHu7buzH49WUrxBQF6lMqrMXGs0pI8SroKgTf8KCVX9w5QLPvfMcE?=
 =?us-ascii?Q?SiW8HHKV8eVrITTeo49arWNqUOpL4ZcCrxOqkejsCuW7Fjy2PeInQhBnhusG?=
 =?us-ascii?Q?DQEC93VmSEIUMQqsBN8st+Oqh+8UEM8xfkHcbgvC8rYbcAfk3Suoyvog/SkE?=
 =?us-ascii?Q?Il4jkN/GsylLXCP9NSpJ4iozhQvqY5M9ZbwC1DgvK2wt2RnmHy9EKVW5KU9E?=
 =?us-ascii?Q?HIUIqaAbDAdK45B58jlmWJoxi635AL02FOrdczsK24qgy9LlEdvX3DJPtwIZ?=
 =?us-ascii?Q?HWfRpwaAquJQtU3zFFjLmzBunHwdV0osFkzmM20AKrVDF1ktEjigwfQUlLIC?=
 =?us-ascii?Q?8CowC3unyAwiTglRc4GW0AYAIrda9diiEz5+qwIi2/EVNArGMKbzIIHXP55k?=
 =?us-ascii?Q?6L7I/5lxZTL5MXqnW86DF7p1zuNAw+M4I0kZV/p1G977llo23L5f3lGKBcKv?=
 =?us-ascii?Q?yl06bdOYIeNV8HWKdExF2rZbIrw/afPEAqFa9PLwcBXvuu0aCNluqc6vPmHn?=
 =?us-ascii?Q?hqYREJe2Tg=3D=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 07e0a76f-472d-4946-ac1e-08df4e8ae2a9
X-MS-Exchange-CrossTenant-AuthSource: CO1PR03MB7889.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 02:37:33.2500
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1iutwuKvTDu+H9dRgdCxaXBZjJDTYqxFICG7PI7X1x50uzMiv7oTuENiPsV2rxEXQSxFn6kUDJxgFagazanJZGIMflkCOIfhUym9WgIeFwc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO6PR03MB6209
X-purgate-ID: tlsNG-d25034/1796006258-50F3BA5B-C1B2BECD/0/0
X-purgate-type: clean
X-purgate-size: 2517
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/27/26 7:55 AM, chunjie.zhu@citrix.com wrote:
> On 11/20/26 9:00 AM, Stephen Cheng wrote:
>> +bool cf_check nvmx_intercepts_event(
>> +    struct vcpu *v, const struct x86_event *event)
>>  {
>> +    const unsigned int vector = event->vector;
>> +    const int error_code = event->error_code;
>>      u32 exception_bitmap, pfec_match=0, pfec_mask=0;
>>      int r;
>>
>> +    /* INT $n is not an exception, and is never in the exception bitmap. */
>> +    if ( event->type == X86_ET_SW_INT )
>> +        return false;
>
> An alternative idea,
>
> Since nhvm_vmcx_guest_intercepts_event() cannot tell an exception from
> a software interrupt by itself, would it be cleaner to split the hook
> in two and let hvm_inject_event() pick one by event->type?  Roughly:
>
>     nhvm_vmcx_guest_intercepts_exception(v, vector, errcode)
>     nhvm_vmcx_guest_intercepts_swint(v, vector)
>
> SVM would check VMEXIT_EXCEPTION_DE + vector in the first and
> VMEXIT_SWINT in the second.  VMX would keep nvmx_intercepts_exception()
> as it is, with its ASSERT(vector < 32) still meaning "exceptions only",
> and the second hook would simply return false, as INT $n never causes a
> VM exit on VMX.  That also avoids passing the whole struct x86_event
> to the hooks.

Thanks for looking at this.  I did think about splitting the hook, but
I'd prefer to keep passing the event, for two reasons.

hvm_inject_event() is not the only caller on VMX.  In staging,
vmx_inject_event() also calls nvmx_intercepts_exception() directly,
before queueing the event for L2, and it gets there with an INT $n
too: with the split, hvm_inject_event() would ask the swint hook, get
false, and fall through to hvm_funcs.inject_event, i.e.
vmx_inject_event(), still with the X86_ET_SW_INT event.  For n >= 32
that hits ASSERT(vector < 32) in a debug build, and in a release build
tests bit n of the 32-bit exception bitmap.  So vmx_inject_event()
would need its own X86_ET_SW_INT check as well.  Every caller would
have to remember to pick the right hook by type.  When the hook takes
the event, that check is in one place, inside the hook.

It also matches the hook next to it.  nhvm_vcpu_vmexit_event(), which
hvm_inject_event() calls right after the intercept check, already
takes const struct x86_event *.  Passing the same event to both means
the "is it intercepted?" question and the #VMEXIT that follows are
worked out from the same input.  On SVM both use
nsvm_event_exitcode().

Stephen

