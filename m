Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0656606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 23:47:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=kBQSgqHU
Received: from list by lists.xenproject.org with outflank-mailman.1538669.1717690 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeLBq-0006RX-6K; Thu, 17 Dec 2026 23:47:14 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1538669.1717690; Thu, 17 Dec 2026 23:47:14 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeLBq-0006RM-2t; Thu, 17 Dec 2026 23:47:14 +0000
Received: by outflank-mailman (input) for mailman id 1538669;
 Thu, 17 Dec 2026 23:47:13 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <takakura@valinux.co.jp>) id 1xeLBo-0006RG-I5
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 23:47:13 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeLBn-00AtiG-3l
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 00:47:11 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <takakura@valinux.co.jp>)
 id 6b247451-8faa-0a2a0a5109dd-0a2a45039f62-34
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 00:47:10 +0100
Received: from [52.101.228.123]
 (helo=OS0P286CU011.outbound.protection.outlook.com)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <takakura@valinux.co.jp>)
 id 6b24747c-fae8-0a2a45030019-3465e47b9772-3
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 00:47:10 +0100
Received: from TY5P286MB319683.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:403:511::19) by TY4P286MB155137.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:403:721::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Thu, 17 Dec
 2026 23:47:05 +0000
Received: from TY5P286MB319683.JPNP286.PROD.OUTLOOK.COM
 ([fe80::5f8d:a6bf:3b84:5a82]) by TY5P286MB319683.JPNP286.PROD.OUTLOOK.COM
 ([fe80::5f8d:a6bf:3b84:5a82%6]) with mapi id 15.21.0731.009; Thu, 17 Dec 2026
 23:47:05 +0000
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
 b=a8yU1kMf/eKggaJEBIGM0Oh30iATH7NvN8MUc1xlae8atxJzaPJvI3xIYvuTvL15QFtoU2S4zWuGbQ/eVw9qAcqA1Mt7OwMHrwFME3JZHG4tmXX4sB+zA/H9h7VxYgEkrJ5hx954RRPVZXAHFUCadS6txlf3DA++oZO/Gg1rLdQQnmOolZuCQUthI08uK+0DQuP6tocp7MsP7FPuGHih25+dUbE/b/E+XvWUKyJsTLoAcLv+rsCj4cd47nObgGnnsgx8ANStDSUWTKnPOR9Vpuhoqa8QCNI5O0I2xhg5rPHjnojzAC/SKPgY6XIxv2g7+pbmyxKP93ZxiTijGnfB2Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jYeLX7bE1OlgGuJnxiQTBneIiwaZ8YE0JQYwRCcln1Y=;
 b=Z6gzGAhFFqwbxTakZ0cm9UzATQ//bjIFITeb9K9xKa/uyRLvfKLKrNuM4yJdl1RF3nIhFeonAiMOelfn6Yoh4u6sbktTCzKQTL5eXL9rBwBqUhznjVdsWWKcNKI63M/vhapHiukCo4ghnd2cdVJvgHN9oKrAHDX1t6qksCLvefHaMtRwOq0eJcc2B/Aun0/SlUN845JB2hBq5c2gxLzYknqLQWBjAe6Y2e+o/GJUajPCkhg1l1u3RcIOAY3a6KEDNPq05QaFX0QoiZImTU2d2NqqDDWxP8LrnWmDpRlovQFqHYiBFNWvtc9mYTDDEohn8Q55S0y6BWbNn2NX27rPDQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jYeLX7bE1OlgGuJnxiQTBneIiwaZ8YE0JQYwRCcln1Y=;
 b=kBQSgqHULiEwsEQqGZG5acJMAf6vL3TX1KItzAIECnS4R8IjX/+MAfT/8l50QuO9zUqsWXnqN57nVvD+eWt57vGZ1QzVBXCQSqc3JyJVlk6lJFFYLHWjyKJNnz+mU/rXYE6kR3tOxbAsksK8dU7376+8PN2o8egdr6H6f1cIYNg=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
From: Ryo Takakura <takakura@valinux.co.jp>
To: sstabellini@kernel.org
Cc: andrew.cooper3@citrix.com,
	anthony.perard@vates.tech,
	bernhard.kaindl@citrix.com,
	jbeulich@suse.com,
	julien@xen.org,
	michal.orzel@amd.com,
	roger@xenproject.org,
	ross.lagerwall@citrix.com,
	takakura@valinux.co.jp,
	xen-devel@lists.xenproject.org
Subject: Re: [RFC v2 2/5] xen/tracing: prepare a livepatch payload and its controlling interface
Date: Fri, 18 Dec 2026 08:46:29 +0900
Message-Id: <20261217234629.8204-1-takakura@valinux.co.jp>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <f1912fa3-b7a3-5383-37f1-771af3a13edc@kernel.org>
References: <f1912fa3-b7a3-5383-37f1-771af3a13edc@kernel.org>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: OS7PR01CA0016.jpnprd01.prod.outlook.com
 (2603:1096:604:24f::13) To TY5P286MB319683.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:403:511::19)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: TY5P286MB319683:EE_|TY4P286MB155137:EE_
X-MS-Office365-Filtering-Correlation-Id: 9205f548-df46-4a70-21df-08df5c980e50
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|376014|7416014|1800799024|5023799004|56012099006|3023799007|18002099003|22082099003|261026140227099003|261028144727099003|261021121427099003|261009223027099003|261022105027099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	PYQjttoDwTOc0T8qaIwOKAjsJityTdF7nGG+9rpt0n4cd04sirGen7Qw5dE51UpIpgavqgj7Ey4HREQyMJ0wwO50NFfn6XIILJWSk04fV3NceqnijsVhxGdcl2V339JOIamzfNbp7GF3oxcKR56EyeMqx1pkZFne3aYAgD2LZ2Dtt3uYtxS3qQyCApApD+RQ7ezwnYypkWPfdSWnt7Huauw0seY4UDgPOdhBff0lVBkkIiF7/hWh9CZIeNPShvRIu0Qgakn55S7Q1E0iFdfnkD+GvaCwBcmuL+ZrSQsXW4iQN7tcJlEGWnP3uvCE05KSdbfczWqBMEjeMYTRFiTpGirrDQXpmIUg7A3LakZrEWfLFpNsz1CeUjwjF6SKEP6J98PNj6BHzOsVqcfcWbiOnIx+O/gH1/YkqiWs3p/fKDhxLJri0dJFzD9WdjAySHD7xEF5bxPyFvOW7Y0ZPV5sZK27DQJpDkVRyZ9zeDVWARtcsMuU87ZLZI16M6e2VTy1h/YEfyEPl/kuEVECLEDJG9GkkSFQIqU2NzKwmYKK+E5zxuPEHVhPB/A6RV4RKpQZtgNf6uozh4r6l/z8edVaEEzkPpXEczivPm54uI0roTSVeJ0mQd5ZvqftK8vmbWYth6O1+oEqI454/P4ysGlk47wDHcI3dxRxHeGZF36gTmo=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TY5P286MB319683.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(7416014)(1800799024)(5023799004)(56012099006)(3023799007)(18002099003)(22082099003)(261026140227099003)(261028144727099003)(261021121427099003)(261009223027099003)(261022105027099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?kT71M5Hx7Tcyw7hRlk9xkqWl7y/qUAn4wPdxG5HN6zSb+bUk7AqJ9zWVsSnj?=
 =?us-ascii?Q?VRJTh4VfjC2Uj7hn4oa5lQpJTF5Ul6S81uTPem+dyouPH3dxZ6vlh7bLNRCA?=
 =?us-ascii?Q?iZzKjg+A5FbisabwVOHce76jDo2u6WRRhreIYXADbwr8plVtqUqI4LgjV4n1?=
 =?us-ascii?Q?Z9pxuKd1iij/QJubJ8GU97BQzIfW5FoAX4aTy3W/zVKjlkp/h2gYSe/DkXbO?=
 =?us-ascii?Q?3Gds4K/8qT6xNJQk4PzBvYCMCMA2tkl5S7/HoefGKwbU2deDkgnMxNrMSsTY?=
 =?us-ascii?Q?fshdlwf3L+U0NMlifOoVxt0uoKm9NgS4NHbpOBP4d7OLn7ET6M26MmCOBhpz?=
 =?us-ascii?Q?nKJsyyxq+7EgELxzbdz3Tg9EHUdbv8dpFkra2SopWTulRxDsgiCrYIWuWon2?=
 =?us-ascii?Q?dJKwJvM6+R96Junr/jjj3pOs5TTjjtzls8XUkZdKJV5lU0LZSLXHkedyICuv?=
 =?us-ascii?Q?x3lDT/+PKi3ry93saJZiNIjRipImi1OXIYPKKMtH+TVXXI9MUAjByJ29RRJM?=
 =?us-ascii?Q?oGPGesquHiTHAZecNGZcGr0VJ2uWQMxEflqG4bYHUJxbu7krPO/rhhkpzBgb?=
 =?us-ascii?Q?I9n3dcyKak34Q1dsQsG3VHhMUoWO4Bm1ffk986n9PYAReR2fG2s5O87g7vws?=
 =?us-ascii?Q?ifvtxyvaqCSdZG+pPgY7B9AxwPfTc7dAExQ5ecz8279DFSJqdihhvv+auFFa?=
 =?us-ascii?Q?XnU504yDwBTJXFnufGCBu9XgBqILuCmBuZbMS0ETa92oVB6iMzEf/K6qRIk8?=
 =?us-ascii?Q?1ujzockGZdg/bqdmKfULaP40sqnbEBwK+spzxbdeXzmKY9CPq17TCKnXpfiC?=
 =?us-ascii?Q?l+yOqrCjR5iLoAvaZWxGd/d/JBQD1sIGUxT8udA9wPfWvh6swrxUWgj8EOek?=
 =?us-ascii?Q?LzhSDmA9zybYRz9qWUUk6lDWOVD4mwrZYOtKK1gb038xvrGIbmsxqXBdwomU?=
 =?us-ascii?Q?Ks1tYYmn245TFo7Re9QI+cb2hbdoDuw1fWW2pe9QIN64kjy+6DrA8aUKvlnz?=
 =?us-ascii?Q?C901qk3zrVLNtg0yRQ1jejUjxfV3yJnmqkoZQw/ZFgC6t9dj0lgcEvvt3mEg?=
 =?us-ascii?Q?xcbY/Z8lCfbfsJftCmg4MA0fU2K6aYX9Wv3uMBwBV4DsJgI2fRH+fSlg2XBA?=
 =?us-ascii?Q?lfpf+G2Ps8TMMsm6mF+Oc5bnz5mCSCB284MxIZeANYPT+PluTKjDs8yhpOY0?=
 =?us-ascii?Q?4h1ESxsY2S+2DfrPOzv/SRrL8AVETigU+vbOIxbZrhMtBe4OFIdbIwY/ZOut?=
 =?us-ascii?Q?sz+C4TsHvg6RXrPJM3kZEw6q65B7/kQZyu91+3RKvKSlYffKjhPTSoKMmfb2?=
 =?us-ascii?Q?Skr2YzBPVBXXotF8u4T/v828sTOEX22MXHrNoLZ1e5FoZ3it8jOWKE/Dyssp?=
 =?us-ascii?Q?pdg2zJq/v9tXDHa3nraEzKMWNjhePrJKbEEyeJv//0QwL52bIDJ5PO4TEjC+?=
 =?us-ascii?Q?+ykiU7tyFnI05LtJLjemoqNUKX0GYQGl8Xo+4zDHtwpmQKbhdWWvpx6mchwS?=
 =?us-ascii?Q?3FAWKGHgU6k+KzaxY+yUzzGt9s+Nl+X7UA5sdbet4bV8R7dpmew2mOibG/Wt?=
 =?us-ascii?Q?Zq5SwMxlgTiUL4fdgV1Dz6p+nH1y1S1y7utFeMz4HnuR8CFueJiIwRqGA/nl?=
 =?us-ascii?Q?zDf9ugwrwhCkFtZaYnYag0WcaQToGL03OeRtUSUrposQw9yxLag0HGSk2OLR?=
 =?us-ascii?Q?wAdAdcw16k94pU01Iu9aXECSr+d9TgANTFNRZrYpLQKaofUfYf0YbU+D7AnL?=
 =?us-ascii?Q?UJ/aANLHaQ=3D=3D?=
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-Network-Message-Id: 9205f548-df46-4a70-21df-08df5c980e50
X-MS-Exchange-CrossTenant-AuthSource: TY5P286MB319683.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 23:47:05.5650
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6Qs4z4ZKH7gKgHhYV+CNcGvEarzANzTNl4+Roev1DM+bJqBAbt3Zmkj7ChVqAkCDu1gZ0TJcGENF2SkvZRCIAg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY4P286MB155137
X-purgate-ID: tlsNG-33051d/1797551230-7468B4E9-B0662D4E/0/0
X-purgate-type: clean
X-purgate-size: 5048
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 17 Dec 2026, Stefano Stabellini wrote:
>On Thu, 17 Dec 2026, Ryo Takakura wrote:
>> On Wed, 16 Dec 2026, Stefano Stabellini wrote:
>> >On Wed, 16 Dec 2026, Ryo Takakura wrote:
>> >> +/* The dispatcher holds the RCU read-side lock */
>> >> +void trace_dispatch_callbacks(unsigned long ip, unsigned long parent_ip)
>> >> +{
>> >> +    livepatch_trace_func_t callback;
>> >> +    unsigned long addr;
>> >> +
>> >> +    if ( !tracing_is_on() )
>> >> +        return;
>> >> +
>> >> +    callback = (livepatch_trace_func_t)(unsigned long)
>> >> +                rcu_dereference(global_trace_func.new_addr);
>> >> +    if ( !callback )
>> >> +        return;
>> >> +
>> >> +    addr = (unsigned long)global_trace_func.old_addr;
>> >> +    if ( !addr || arch_livepatch_trace_entry(addr) != ip )
>> >> +        return;
>> >> +
>> >> +    callback(addr, parent_ip);
>> >> +}
>> >
>> >This can call the function tracer for a function it is not attached to.
>> >old_addr is set before the tracer is attached, and is not cleared if
>> >attaching fails. Nothing here checks that the attach succeeded.
>> >
>> >I think we should return early unless global_trace_payload.state is
>> >LIVEPATCH_STATE_APPLIED
>> 
>> I missed that case. Thanks!
>> I think your suggestion works.
>> I'll make sure to fix it in the next version.
>> 
>> >> +/*
>> >> + * /tracing/trace
>> >> + * Print the output from the current tracer.
>> >> + */
>> >> +static unsigned int cf_check trace_getsize(const struct hypfs_entry *entry)
>> >> +{
>> >> +    const struct tracer *tracer = global_trace.current_trace;
>> >> +    unsigned int size;
>> >> +
>> >> +    if ( !tracer->get_trace_size || !tracer->print_trace )
>> >> +        return sizeof("");
>> >> +
>> >> +    size = tracer->get_trace_size(&global_trace);
>> >> +
>> >> +    return size ? size : sizeof("");
>> >> +}
>> >> +
>> >> +static const struct hypfs_entry *cf_check trace_enter(const struct hypfs_entry *entry)
>> >> +{
>> >> +    const struct tracer *tracer = global_trace.current_trace;
>> >> +    int rc;
>> >> +
>> >> +    if ( tracing_is_busy() )
>> >> +        return ERR_PTR(-EBUSY);
>> >
>> >To list a directory, hypfs calls ->enter on every entry in it, and
>> 
>> Thank you for the input. I wasn't aware of that.
>> 
>> >gives up if one fails. So while tracing runs, listing /tracing fails
>> >with -EBUSY.
>> >
>> >If you move the busy check out of ->enter, into read and clear of
>> >/tracing/trace, it should work.
>> 
>> The tracing_is_busy() check is still needed here for the function tracer
>> to safely snapshot the records.
>>
>> I think I'll keep the check to test it later in case if the access was
>> for /tracing/trace, something like below:
>
>This approach looks OK

Thank you for checking.

>> diff --git a/xen/common/hypfs-trace.c b/xen/common/hypfs-trace.c
>> index 7b9b88c4e5..2a995da88f 100644
>> --- a/xen/common/hypfs-trace.c
>> +++ b/xen/common/hypfs-trace.c
>> @@ -718,6 +718,7 @@ static HYPFS_VARSIZE_INIT(tracing_on, XEN_HYPFS_TYPE_STRING,
>>   * /tracing/trace
>>   * Print the output from the current tracer.
>>   */
>> +static int trace_enter_rc;
>
>This should be per-CPU? Reads only take hypfs_lock for reading, so
>several CPUs can be inside /tracing/trace at once and overwrite each
>other's rc.

I see.
I'll make it per-CPU.

>Also, now that ->enter always succeeds, hypfs might call ->exit and
>->getsize even when tracer->enter are skipped or failed. We should
>probably check the rc in trace_exit() and trace_getsize() too

Yes, that makes sense.
I'll make sure to fix the two as well so that they can handle
the failure correctly.

>>  static unsigned int cf_check trace_getsize(const struct hypfs_entry *entry)
>>  {
>>      const struct tracer *tracer = global_trace.current_trace;
>> @@ -734,17 +735,14 @@ static unsigned int cf_check trace_getsize(const struct hypfs_entry *entry)
>>  static const struct hypfs_entry *cf_check trace_enter(const struct hypfs_entry *entry)
>>  {
>>      const struct tracer *tracer = global_trace.current_trace;
>> -    int rc;
>> +    int rc = 0;
>> 
>>      if ( tracing_is_busy() )
>> -        return ERR_PTR(-EBUSY);
>> -
>> -    if ( tracer->enter )
>> -    {
>> +        rc = -EBUSY;
>> +    else if ( tracer->enter )
>>          rc = tracer->enter(&global_trace);
>> -        if ( rc )
>> -            return ERR_PTR(rc);
>> -    }
>> +
>> +    trace_enter_rc = rc;
>> 
>>      return entry;
>>  }
>> @@ -764,10 +762,10 @@ static int cf_check trace_read(const struct hypfs_entry *entry,
>>      unsigned int size;
>>      char *buf;
>>      ssize_t len;
>> -    int rc = 0;
>> +    int rc = trace_enter_rc;
>> 
>> -    if ( tracing_is_busy() )
>> -        return -EBUSY;
>> +    if ( rc )
>> +        return rc;
>> 
>>      if ( !tracer->get_trace_size || !tracer->print_trace )
>>          return copy_to_guest(uaddr, "", sizeof("")) ? -EFAULT : 0;

Thanks,
Ryo Takakura

