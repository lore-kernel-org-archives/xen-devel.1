Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77762606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 08:03:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=clkQyfZ4
Received: from list by lists.xenproject.org with outflank-mailman.1536470.1716582 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xe6Sl-0006uK-1A; Thu, 17 Dec 2026 08:03:43 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1536470.1716582; Thu, 17 Dec 2026 08:03:43 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xe6Sk-0006uD-U2; Thu, 17 Dec 2026 08:03:42 +0000
Received: by outflank-mailman (input) for mailman id 1536470;
 Thu, 17 Dec 2026 08:03:42 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <takakura@valinux.co.jp>) id 1xe6Sj-0006u1-VY
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 08:03:42 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xe6Sj-00A1KE-3r
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 09:03:41 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <takakura@valinux.co.jp>)
 id 6b239759-2eae-0a2a0a5409dd-0a2a4509a164-22
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 09:03:40 +0100
Received: from [52.101.228.129]
 (helo=OS0P286CU011.outbound.protection.outlook.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <takakura@valinux.co.jp>)
 id 6b23975a-be1a-0a2a45090019-3465e48143b4-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 09:03:40 +0100
Received: from TY5P286MB319683.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:403:511::19) by OS3P286MB1592.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:161::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 08:03:35 +0000
Received: from TY5P286MB319683.JPNP286.PROD.OUTLOOK.COM
 ([fe80::5f8d:a6bf:3b84:5a82]) by TY5P286MB319683.JPNP286.PROD.OUTLOOK.COM
 ([fe80::5f8d:a6bf:3b84:5a82%6]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 08:03:35 +0000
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
 b=KWTkO/4ZCgHohiXGUqvHmfOR+dpVYRc8yalJTzBXn+EfCqaA2cbthxvSNOQzQPjrpHHvv1rW0V3xOFOEemSI+7DtGOe06WI4Go0FXzgAI+KbvtCUiIejKivUFeYzixgC/wkUQdT/NjJ1jmVKH9Nz+6AF18AKBxr5F0wqf9wdunyn7J1cfB+cvGQoRIWjw7rJ77NcndGrJhrAe9JJ5/xODFK2CENGVrdx66acmlp383/14h3KxxwmGhlWIFz7UXKLIZ5JXxoTnFkqgAFUbmnfwsjYNULL1EAEp0861GJF44OB4w0lpaHj8a9P8S+7i9Qz5LkMjZgGtJ3Xtgdgn5OkOQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qzun6eZr2xi7ILjwD+c1Fmt469vqMmLmFtz/jT21i4c=;
 b=UCcc3j0XfJFHcqPHOhtmGhseMQ4U5CjizogYemdM6IP6euZkikRLLJT9oFAw+VJakiN8n1peOHjkHBvbSiF/1/ig9WrqevOpc/2b+FF4su8boA9RI4QMHSHZArngjICWab/joJMtwiRkaxX909gzN2cmIPJ3kL6wblyfryVsxyo7cMg63n9IzkAY/E9rhX3b/4XJjyKoSnZNlnXarqzD+543pnS/KmivtDcLHEPmU6LZnGnuOwSM7a/RgTwuw9oY4RnllBv0ac/PuLBmyHXVY1Xd6cS90TPu4nYZTUGIVSJdyMPBU20i2lBoj+98DFw7869A0YwJLvfJpT0bIx9X/g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qzun6eZr2xi7ILjwD+c1Fmt469vqMmLmFtz/jT21i4c=;
 b=clkQyfZ4JplEc9xQPjUB7WCORFCQpgvssbhznAxa1cKxGwUc3ip7XMOh2zpbbHYPJTa17dElz13ZX75xOLZc49QatCmSO4D7iZV7CtEZa7RIq+cdTkdTERLAEODXzcVcEgW0KyGcdQs9wF2hU0K8I6PV9NUwpasOyMAHL5B86BM=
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
Date: Thu, 17 Dec 2026 17:03:24 +0900
Message-Id: <20261217080324.39516-1-takakura@valinux.co.jp>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <fca9eff6-fc5d-a451-6469-5616b50052b9@kernel.org>
References: <fca9eff6-fc5d-a451-6469-5616b50052b9@kernel.org>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TY4P286CA0107.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:380::7) To TY5P286MB319683.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:403:511::19)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: TY5P286MB319683:EE_|OS3P286MB1592:EE_
X-MS-Office365-Filtering-Correlation-Id: 93b24acd-67cf-45ac-7f0e-08df5c143fcc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|376014|23010399003|7416014|56012099006|5023799004|3023799007|22082099003|18002099003|261028144727099003|261022105027099003|261026140227099003|261021121427099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	pVnnebNxW36GBLr1InejZMu6/y/r02ZeuaqUjiWjoEsp0eXxjmCp+sCNXF1+bjvz6PP01w4O0AibcTMaHOV3TKV5e6UexS4dToywU7ZOUiiPqBu54olECfFa5PRHKjeYNvTI9HADvHjVGIw73SBSf2OI9F55pdxO4P53seqJqzdGull1vfWpwmx6QPrffP6akuPw5TAq0MQwoeFvrQuGeAkmpxf4KgQEXRD1FG+9db9181SRLwTw+ZAdX0Ow5G9DZj5CJIc++OyXI4rDU5OPnBwFNSSh2cP6iUXs+9V/tSiTYW2FAgy8kcmdxBtgLxx2zr2r3XwqqpBzGB+ZKg/8VevOCEOYrJBwTTd1AqQm+KYc/pgqB0qQLj+Kvgbbv/dFl82a6XS71c8zOzf7s2FOwEx3x20zF5bOEMrsu2uEoNVgHNeTj4HR5Nu92SH3G5b1byxcTIhpzqGOoaWk+lt7j9Niuo645UsUKxdGGA/h0UI2++/nDrOoRB2+4dovYutojNSr6kkbZ1PUOrCb9uzSo95nI9h2xquKENU7HE/ZL/GSJLC85cwyvdzWoeDpvMAVDfsrCbDobuhDW3pzipCz1Jn4YOpH6M9tJDBSid0HBTQwd4L1821og3jgJ+MY9UsO87hy7bCn+RBPdcN0kyJ+jvtn9+Yl/F+aD7dL1aP4e0E=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TY5P286MB319683.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(7416014)(56012099006)(5023799004)(3023799007)(22082099003)(18002099003)(261028144727099003)(261022105027099003)(261026140227099003)(261021121427099003)(261102123227099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?/cTTC2y/l6tIX/5h7k6VMcQjFcm782gDiebhFYqLp9qH2bvologJpDzsIWDb?=
 =?us-ascii?Q?soiyHjwJn4NHVSUHLgnzNFYT9sm9FqJVOyJz9sbkZ6UpCZU+NGD5hOUXRFXg?=
 =?us-ascii?Q?olKCjeC0eL5rYcHl5i0UUhW0OZ5SkY7EcUY1N8ZoDZRyQ6mNQV8qxhQiua/2?=
 =?us-ascii?Q?bqP2h/XLoUs204y/Vdsa94djlM9SjfY9w56Je+0oI/RWo104dCMPU7mIx5Y2?=
 =?us-ascii?Q?33vd8Lt8pgMyDlS9EFg/WFjQ5gzh5mkn1bHOAhfJFMzQZLddymUWXq/Kjtx9?=
 =?us-ascii?Q?aLXQ4MYhrR3VLmmheCOpahC50BAD3hEk0aDj1esMrDg0zkjR1sN+Mq6+jWd9?=
 =?us-ascii?Q?TWSU3nLwMkHZrcySGNbr8nZfPNgg+D3mx+dvoyR0bElYYtqdclbuFTTOOIJT?=
 =?us-ascii?Q?cQraSTSEgjOcZDt7g0bm7/mdWH9n8G4YCJwjREdVQLWKRfNbVH2tW6IcSQn+?=
 =?us-ascii?Q?pBp5Jo8frc+CIjPFlcG3jmCTba/7OKlxMkH/suNtpTioLTFD7wLbO3rnSW3P?=
 =?us-ascii?Q?+QlTYEPRYHcp+OnR7jkWStpYawI+D0ly35aNtYyZzcDZzannNce1woqUtk+O?=
 =?us-ascii?Q?IyTZyfvduC8uGzXjstlyp8xtAIvBJKmf5gWYeUKLBFzwkWXKqGWmg3yYtYN7?=
 =?us-ascii?Q?CmDfPoY9sXibMXPvrhaaU9/Xc9lHUV0Qk86UAhkvZof3nBo/UrkvH8HPsIY9?=
 =?us-ascii?Q?ZsJxNDfqdtGd/LZbaiAdFv3lW9SCMXUk/kbWHPS4aeC6ffto51UpBoRb+vy0?=
 =?us-ascii?Q?cBA6RujtRQeIwgx3iDKCBct7OrvGagZN19TYu53RUty0PFiM6LQBTiR735+y?=
 =?us-ascii?Q?X5qxsxKlOEKYTBg5RDz1DtLaIklQ3aNBKFZCfzgtxiKjBFQOr9Ua1YeGY2gL?=
 =?us-ascii?Q?vnTSmZIy74X8WdD53OzyeLeX3ZU/qIfyd79RLhNd6KK0sxa6Yv5+BdAb7PrM?=
 =?us-ascii?Q?Zdo3E/3ltWrD4xWiK9zeUb1j6hVSw1PgkWLMx9RVu4naR5q4VWnQ6S3mziMv?=
 =?us-ascii?Q?WDg2JkLDdDf+Oa/3HI8YUJ0v99sPmfzBNWJfPWbcIk9tFtiiT/w85HU+Y+zd?=
 =?us-ascii?Q?qRoW7gmj6gYiyIAtmlxDf6VdJi/mdqO3VmbVfwHev9TsC9iTcy5LbRW8kaVy?=
 =?us-ascii?Q?OXpYEdw5ipmpSEuf5yWLBv2vHvcw3nBemK3nI84i51j2AWHJep0ja4o9EJiV?=
 =?us-ascii?Q?VN9WGD4aZU8Jo/Ez66sJ1xL82DnHRfaIDQLT1u4Z38S9k7r7beo6pmDCC04R?=
 =?us-ascii?Q?hdVSMCG0vTRWkaoXT0RMNCorQr+Prtr4kmzJV2YRGQmr1fkN4COjU301fcyj?=
 =?us-ascii?Q?CMqmLuF60qa6Uqx9tvqty/Y5PGk7LaIdvMYgEnYJjE5gMFbvCZUUdCJZOgwi?=
 =?us-ascii?Q?HcyERiRd2kbbFbnp4DAKMw81hB0fnJuLtvXEenmuIipmbO4rDwHskyURX9yf?=
 =?us-ascii?Q?lphMV9cilE55nHKNi+tZesGpLfQxCdLRXXaVJOyAt2F4s8QKFkBUfNXGjZcL?=
 =?us-ascii?Q?bFcZq2Hafdl3+VMh7ZQkvYKtVaYkiIQZkonqfk1eqsKsyX8s9reSDwCQDR/3?=
 =?us-ascii?Q?lWMtU/4JFRde9n6zta1/8+D6oWzhw2YU8UYQUAlS3lBFk5/8WWi21kFUXiKm?=
 =?us-ascii?Q?dtByf+3veVXE83Icg6qj3lKhakZl+MyI+icWCPQ2KCfxYftfP3fSQcwMt113?=
 =?us-ascii?Q?WLCXOL2cMlpRVan7PEVpMSqetAWQIEu4pv/fJcAr5wc915WJ/Klhuw+pcAxd?=
 =?us-ascii?Q?4xXsooskrA=3D=3D?=
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-Network-Message-Id: 93b24acd-67cf-45ac-7f0e-08df5c143fcc
X-MS-Exchange-CrossTenant-AuthSource: TY5P286MB319683.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 08:03:35.0052
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: R0NBkdEr0093LhI8KGNyflv1HEVK0kS5uoA+kwzOtIAfHI/f/5V80XAfrf8CPab+0VK8RsfLbYs72fJmGmijEg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS3P286MB1592
X-purgate-ID: tlsNG-bad1c0/1797494620-3BAD0034-94A3EE25/0/0
X-purgate-type: clean
X-purgate-size: 4022
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 16 Dec 2026, Stefano Stabellini wrote:
>On Wed, 16 Dec 2026, Ryo Takakura wrote:
>> +/* The dispatcher holds the RCU read-side lock */
>> +void trace_dispatch_callbacks(unsigned long ip, unsigned long parent_ip)
>> +{
>> +    livepatch_trace_func_t callback;
>> +    unsigned long addr;
>> +
>> +    if ( !tracing_is_on() )
>> +        return;
>> +
>> +    callback = (livepatch_trace_func_t)(unsigned long)
>> +                rcu_dereference(global_trace_func.new_addr);
>> +    if ( !callback )
>> +        return;
>> +
>> +    addr = (unsigned long)global_trace_func.old_addr;
>> +    if ( !addr || arch_livepatch_trace_entry(addr) != ip )
>> +        return;
>> +
>> +    callback(addr, parent_ip);
>> +}
>
>This can call the function tracer for a function it is not attached to.
>old_addr is set before the tracer is attached, and is not cleared if
>attaching fails. Nothing here checks that the attach succeeded.
>
>I think we should return early unless global_trace_payload.state is
>LIVEPATCH_STATE_APPLIED

I missed that case. Thanks!
I think your suggestion works.
I'll make sure to fix it in the next version.

>> +/*
>> + * /tracing/trace
>> + * Print the output from the current tracer.
>> + */
>> +static unsigned int cf_check trace_getsize(const struct hypfs_entry *entry)
>> +{
>> +    const struct tracer *tracer = global_trace.current_trace;
>> +    unsigned int size;
>> +
>> +    if ( !tracer->get_trace_size || !tracer->print_trace )
>> +        return sizeof("");
>> +
>> +    size = tracer->get_trace_size(&global_trace);
>> +
>> +    return size ? size : sizeof("");
>> +}
>> +
>> +static const struct hypfs_entry *cf_check trace_enter(const struct hypfs_entry *entry)
>> +{
>> +    const struct tracer *tracer = global_trace.current_trace;
>> +    int rc;
>> +
>> +    if ( tracing_is_busy() )
>> +        return ERR_PTR(-EBUSY);
>
>To list a directory, hypfs calls ->enter on every entry in it, and

Thank you for the input. I wasn't aware of that.

>gives up if one fails. So while tracing runs, listing /tracing fails
>with -EBUSY.
>
>If you move the busy check out of ->enter, into read and clear of
>/tracing/trace, it should work.

The tracing_is_busy() check is still needed here for the function tracer
to safely snapshot the records.
I think I'll keep the check to test it later in case if the access was
for /tracing/trace, something like below:

diff --git a/xen/common/hypfs-trace.c b/xen/common/hypfs-trace.c
index 7b9b88c4e5..2a995da88f 100644
--- a/xen/common/hypfs-trace.c
+++ b/xen/common/hypfs-trace.c
@@ -718,6 +718,7 @@ static HYPFS_VARSIZE_INIT(tracing_on, XEN_HYPFS_TYPE_STRING,
  * /tracing/trace
  * Print the output from the current tracer.
  */
+static int trace_enter_rc;
 static unsigned int cf_check trace_getsize(const struct hypfs_entry *entry)
 {
     const struct tracer *tracer = global_trace.current_trace;
@@ -734,17 +735,14 @@ static unsigned int cf_check trace_getsize(const struct hypfs_entry *entry)
 static const struct hypfs_entry *cf_check trace_enter(const struct hypfs_entry *entry)
 {
     const struct tracer *tracer = global_trace.current_trace;
-    int rc;
+    int rc = 0;

     if ( tracing_is_busy() )
-        return ERR_PTR(-EBUSY);
-
-    if ( tracer->enter )
-    {
+        rc = -EBUSY;
+    else if ( tracer->enter )
         rc = tracer->enter(&global_trace);
-        if ( rc )
-            return ERR_PTR(rc);
-    }
+
+    trace_enter_rc = rc;

     return entry;
 }
@@ -764,10 +762,10 @@ static int cf_check trace_read(const struct hypfs_entry *entry,
     unsigned int size;
     char *buf;
     ssize_t len;
-    int rc = 0;
+    int rc = trace_enter_rc;

-    if ( tracing_is_busy() )
-        return -EBUSY;
+    if ( rc )
+        return rc;

     if ( !tracer->get_trace_size || !tracer->print_trace )
         return copy_to_guest(uaddr, "", sizeof("")) ? -EFAULT : 0;

Thanks,
Ryo Takakura

