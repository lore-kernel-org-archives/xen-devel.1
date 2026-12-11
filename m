Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7F68606A31A
	for <xen-devel@archiver.kernel.org>; Fri, 11 Dec 2026 00:40:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=DCOlGFkC
Received: from list by lists.xenproject.org with outflank-mailman.1523035.1709992 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbogN-0005lo-3j; Fri, 11 Dec 2026 00:40:19 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1523035.1709992; Fri, 11 Dec 2026 00:40:19 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbogN-0005lh-0s; Fri, 11 Dec 2026 00:40:19 +0000
Received: by outflank-mailman (input) for mailman id 1523035;
 Fri, 11 Dec 2026 00:40:17 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Jason.Andryuk@amd.com>) id 1xbogL-0005lb-3t
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 00:40:17 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbogK-001mEH-9n
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 01:40:16 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Jason.Andryuk@amd.com>)
 id 6b1b4651-e002-0a2a0a5209dd-0a2a4503ca58-16
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 01:40:15 +0100
Received: from [52.101.46.11]
 (helo=CO1PR03CU002.outbound.protection.outlook.com)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Jason.Andryuk@amd.com>)
 id 6b1b466d-fae8-0a2a45030019-34652e0b3333-3
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 01:40:15 +0100
Received: from CYZPR12CA0024.namprd12.prod.outlook.com (2603:10b6:930:8b::23)
 by CYYPR12MB8752.namprd12.prod.outlook.com (2603:10b6:930:b9::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 11 Dec
 2026 00:40:10 +0000
Received: from MWH0EPF000DD311.namprd05.prod.outlook.com
 (2603:10b6:930:8b:cafe::d) by CYZPR12CA0024.outlook.office365.com
 (2603:10b6:930:8b::23) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 11 Dec 2026 00:40:09 +0000
Received: from satlexmb08.amd.com (165.204.84.17) by
 MWH0EPF000DD311.mail.protection.outlook.com (10.167.249.9) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 11 Dec 2026 00:40:09 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 18:40:08 -0600
Received: from [192.168.19.2] (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Thu, 10 Dec 2026 18:40:07 -0600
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
 b=mIMehwnoVzq7UXeZxsYlByALxSSAnktYlPfWT1huEEUA8eciPf0PX3CKZ8OPRCJdYBHQRTvfCJdnOEBu8+HNs/aOiUWUOjFuppQloNPqiI76mnXEN6O7LoYgU+1ZNYGOQU65tuCH8fxjLR0uRfZnD0ayQT5GwGUUXDfl1tZTwp/3/tWhBKgAKb6bxm8eNlD4AuqIaX7OZdFiooanns3AJ/snCzUHDMAHIrCAjAqOox/zZjBET6erKWyw0EWkHXIAWNmU1l00xuqdIs/zBLJoThOx2FdxWJVYvIhUA3zMGD0iX0c0dqcNZvC88lQm5Yi6+PiVpVtzuwLGLaHGgDHBpQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GH3rs2hhe9KXUtzrP7RI6XditaCPkQTM8lgPIMH03aE=;
 b=WxjmxPvfhMbP1JEiblMaT3cNt4jNFt5F24+wZx1f9cvpUIfyMuT85rNBvsWHcx6eBOcClJKPXLQ7FtajLF3qpQLbO3mIqICqAkHCFh8FnUZYelkHaHpYvnEMyWvfl81buzLeJySslD1bKpBRKfpZu6MCFBQtxQl1DjV8kPa5jt5goh8TkdvLTMQzDawZjpYc98P+L5OtUjmWZNjfvcrA5kpAOmSvz6PcnVQ7c2G+s/58JT14bSJojSQqMwJlRZBeToST4ZHFbHsdIUzViKExArrq8mO711Vi6QPOT6gd+lLAQcg/CLKyWIGAdk7rdKSfpTC1JVhXgHPhkKng/YfJ7A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vates.tech smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=GH3rs2hhe9KXUtzrP7RI6XditaCPkQTM8lgPIMH03aE=;
 b=DCOlGFkCTzneHLAQOJLLaHnALloMQQ7oA+irrI4gCgBQ+2Tl5b8RexuYzzaRz3CA+CUgefySLxTVSKi/jK5IR0EIYMzh6pkh466kIF9K+lcnOswSrA6Ctu5OcWRYRKei7baIAnlvJd8wBMYfoHjY6bmKe5xLILjexzWWTyZsZ7k=
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Message-ID: <02c96fd4-57dd-4804-a312-f04d7a1fb4c9@amd.com>
Date: Thu, 10 Dec 2026 19:40:07 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/4] tools/libxl: add emulated TPM support backed by swtpm
To: Anthony PERARD <anthony.perard@vates.tech>
CC: <xen-devel@lists.xenproject.org>, Nick Rosbrook <enr0n@ubuntu.com>, George
 Dunlap <gwd@xenproject.org>, Juergen Gross <jgross@suse.com>
References: <20261106231526.482418-1-jason.andryuk@amd.com>
 <20261106231526.482418-4-jason.andryuk@amd.com>
 <1796316831.8631fc262581453bbf619ec5b2062170.1a23cd39f62000c7df@vates.tech>
Content-Language: en-US
From: Jason Andryuk <jason.andryuk@amd.com>
In-Reply-To: <1796316831.8631fc262581453bbf619ec5b2062170.1a23cd39f62000c7df@vates.tech>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MWH0EPF000DD311:EE_|CYYPR12MB8752:EE_
X-MS-Office365-Filtering-Correlation-Id: 8b774313-3189-494e-cb66-08df571f4f16
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|36860700016|376014|23010399003|82310400026|22082099003|18002099003|56012099006|261026140227099003|261021121427099003|261022105027099003|10067099003|261021123027099003|261022075727099003|261028144727099003|261102123227099003|261026121527099003|4143699003|6133799003|5023799004|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	NpWHz0K9w8oAsEYx38ZZJ0gA/1OImWpjWbLbD/cTP3jdnlaQDo1tRo9MinqHxloK0n8hwOGbjHXtHFF6N5wlipbwfe0QgkfoPrUq9RXvwE3LqDz6GmF3VwYw7QbMGMFxaLs6n+6ikPo40wLoBuCHJVPXUq4Wq826OcqHvW+X9iHfKxMY0IcorVlHFZWy2lqBX6kP5VLH+dcSLdMS8XL35UPIglDe7CjLMWcnQvLjZBJPGTehmtV2JBa7Sb/Q7MMMRZ6JeVXvkqw/cGx5alAEhxca6zjEVfMl6pvEJRniBcE4+ve8dvdxBU3juAWoACupAx9TxLmTmQdUpwPbKNOh991zE5imYb2/M5lKIRqxiDrwqd6hF3JA5xkEMK+Afl3fhYxtn+azrRrcLbnKl7opZzqynXC4zUAO9XSBrcjhC/wfQgH/jPWt3kMuyifdoLeFejA7R6Yy6Z3AklYGKp3dEs6FnYQFGW2iOCUTDMkoi7UiimR2dpJjJrzUGw/MTkzBjZk5l+fGgG1sT7SErmvEOrlE+T2da5J+vScxtNS80fDPYKPL/r+v7ujHeT3kGLJreq1FcBHB005OAWG3GVrdGm9Wpuy6BzdaTJwwoMM4KkLazBvjr6ZFe0oFp/P9L9DgXDQSQvOIO0/rY3RSxIpIH4GnellrQkUE5UxaCHHyMhrbNioDcB1rjNDbV1WTrcVc4Tufa5+QmTFhKMiaOHzXQg==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(376014)(23010399003)(82310400026)(22082099003)(18002099003)(56012099006)(261026140227099003)(261021121427099003)(261022105027099003)(10067099003)(261021123027099003)(261022075727099003)(261028144727099003)(261102123227099003)(261026121527099003)(4143699003)(6133799003)(5023799004)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	PLLgV+DEmNGD61ZKqSOBk8KPeHkToHYnk8f26M8L8QoHGbVAjC1mpqhaHQGWse28bUhkW5Lj8+KyUpMKV8V1zO2CkNPT8EpZwfL72Pap+OYAoo+D+OKNiJ0wteN0wPPmrzQiycPCaqi6/XEHgJBsRZKKJpVRkS3f4fcbldEO8IVm3WpKkphkKRTvvYA6WkUYDfbuP73Knk9GuEyKZPCjgWgEpbzoGxC+xMozu/6jmflLszE/g+5eEr0VD57soGJM9Dgni9gBMjjGTu6ZZL/XxCMJ88SkckMPeV8wpaou86Hxxvd9r/mBfbTXhc4FVHU1/+6MjOHdqeEajsJAwkR5T93b9KjrBUioIxQg/amhhFSgZ9apLBpQm59eygtxVgzQDxsijk4fsocIEHbF5HLqMUrHUlMcSNyUMhc8hQeSfUt2z5pyXG+Ot7I7da5pdano
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 00:40:09.1642
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8b774313-3189-494e-cb66-08df571f4f16
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MWH0EPF000DD311.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CYYPR12MB8752
X-purgate-ID: tlsNG-33051d/1796949615-6C4DF4E9-E9CCE67D/0/0
X-purgate-type: clean
X-purgate-size: 3883
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thanks for taking a look, Anthony.

Generally, all your suggestions are good.

On 2026-12-03 11:53, Anthony PERARD wrote:
> Hi Jason,
> 
>> libxl typically tracks spawned daemons through xenstore keys - like QEMU
>> writing its "state" key as "running".
> 
> That's not required, libxl can find out if QEMU is ready or not via the
> QMP socket. In some cases, QEMU isn't able to write to xenstore its
> current status, and we wait on both QMP and the xenstore path.

vchan-socket-proxy and xen-9pfsd also use a xentore write, and it's what 
I am most familiar with.  Also, the spawn code kinda expects a xenstore 
path with spawn->xspath.  I included "typically" to try to make it a 
weaker statement...

>> swtpm does not write toand/or the
>> xenstores, so that is not used.  Instead the daemon is launched first
>> and then QEMU launches and connects to it.  If there is a failure,
>> the QEMU log messages will list tpm in the error message.

Really, I was just trying to highlight this.  We don't positively test 
for successful startup.  I don't think we want to change swtpm, so we'd 
need some non-xenstore way.  I didn't save the message, but QEMU does 
say "tpm" (possibly including the socket path) if swtpm isn't there. 
IIRC, I verified by setting swtpm to /bin/false.

Is this okay?

>> diff --git a/tools/libs/light/libxl_create.c b/tools/libs/light/libxl_create.c
>> index a8b0c8c50070..94a2a0129f8d 100644
>> --- a/tools/libs/light/libxl_create.c
>> +++ b/tools/libs/light/libxl_create.c
>> @@ -230,6 +230,43 @@ int libxl__domain_build_info_setdefault(libxl__gc *gc,
>>       if (!b_info->event_channels)
>>           b_info->event_channels = 1023;
>>   
>> +    if (b_info->tpm.version) {
>> +        if (b_info->tpm.version != 1 && b_info->tpm.version != 2) {
>> +            LOG(ERROR, "TPM version must be 1 or 2.");
>> +            return ERROR_INVAL;
>> +        }
>> +
>> +        if (b_info->tpm.statefile && !b_info->tpm.statefile[0]) {
>> +            LOG(ERROR, "TPM statefile must not be empty.");
> 
> I'm not sure the check here make much sense. Or the error message lead
> me to believe both statedir and statefile needed to have a value. I
> guess here you mean "empty string" when it is set.

It was intended to catch an empty string, which would result in swtpm 
failing.

Thinking about this some more, since a statefile or dir is required, I 
think that should control enabling the feature and not tpm_version. 
tpm_version should default to 2, but allow for overriding to 1.  That 
simplifies the configuration.

>> +            return ERROR_INVAL;
>> +        }
>> +
>> +        if (b_info->tpm.statedir && !b_info->tpm.statedir[0]) {
>> +            LOG(ERROR, "TPM statedir must not be empty.");
>> +            return ERROR_INVAL;
>> +        }
> 
> `swtpm` seems to split the option on ',' for options. We might want to
> reject path that have a comma.

Yes, thanks.  Though we could leave these two as footguns if we don't 
want try to sanitize everything, which we don't do today.

>> +            NULL);
>> +    if (b_info->device_model_user)
>> +        flexarray_vappend(args, "--runas", b_info->device_model_user, NULL);
> 
> I don't know if just checking for device_model_user is enough. We might
> use dm_restrict without a specific user, and
> libxl__domain_get_device_model_uid() will find a user id in a specified
> range.

Sorry, yes, this is broken.  There are more complications with it - I'll 
have to look at this some more.  May need lots more fd passing to get it 
to work.

There is a more general issue with dm_restrict and -vnc none where QEMU 
allocates a large memfd and exceeds the write size limit.  -vnc none 
seems to have changed meaning from "do nothing", to "be ready to 
dynamically add vnc later."

Thanks,
Jason

