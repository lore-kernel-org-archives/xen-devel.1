Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08530606A323
	for <xen-devel@archiver.kernel.org>; Wed,  2 Dec 2026 09:10:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=JFguxIlY
Received: from list by lists.xenproject.org with outflank-mailman.1509669.1702271 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYgLy-0001S9-VX; Wed, 02 Dec 2026 09:10:18 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1509669.1702271; Wed, 02 Dec 2026 09:10:18 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYgLy-0001S2-RV; Wed, 02 Dec 2026 09:10:18 +0000
Received: by outflank-mailman (input) for mailman id 1509669;
 Wed, 02 Dec 2026 09:10:17 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xYgLx-0001Rw-J8
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 09:10:17 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYgLw-00Adrm-Cf
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 10:10:16 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b0fe075-8faa-0a2a0a5109dd-0a2a4501d4f0-8
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 10:10:16 +0100
Received: from [209.85.221.51] (helo=mail-wr1-f51.google.com)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b0fe078-5bcc-0a2a45010019-d155dd33b0de-3
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 10:10:16 +0100
Received: by mail-wr1-f51.google.com with SMTP id
 ffacd0b85a97d-491f34b4e0fso5661816f8f.2
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 01:10:16 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab65cb41f4sm73527848f8f.7.2026.12.02.01.10.15
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 02 Dec 2026 01:10:15 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=google header.d=suse.com header.i="@suse.com" header.h="Content-Transfer-Encoding:Content-Type:Autocrypt:Subject:From:Cc:To:Content-Language:User-Agent:MIME-Version:Date:Message-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796202616; x=1796807416; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:autocrypt:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vNVW+ERu32/t/PZ5Qym0LlIZ4Hr1XJEFB28cfjuhKPk=;
        b=JFguxIlYQLAKv3I24kCpa0sygQ/1eAE4Rw8D++TSG8jWomwycU952hmTqzGyweZV15
         QreS1qhWZKcO16toJVAJ+/MMPyMX4EoXcaQkABpbHceh1RAfR2KCiAL1jlspzu77mGVp
         Y9bqdFrXv5JIJ4Zv/U4rwnW1lftmFh7vq9DAvD+LoV/PXKC4gjrIR+R+J1RAz7eMg0FS
         uxXbcyF/rQlz+8v48nzMHstZzNYJeUFmbHSbvnTP9Q+F8MQpGRSluczltcqMs5jfnlQS
         e0DHnh8LjB36Uii9Roj9nK6nj9zvCCiRmIQqHDUguMhewD4R7kA9YKW5H4C/3EvOUvy4
         A8BA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796202616; x=1796807416;
        h=content-transfer-encoding:content-type:autocrypt:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vNVW+ERu32/t/PZ5Qym0LlIZ4Hr1XJEFB28cfjuhKPk=;
        b=i6TFWO/6Txqb6hAUbtntwlu550mcIsI6kEsJhVuJv0lq07xrkTCFt2rQbSsjsgBHAY
         uYIS1miAuwMnQzYsG5XtR32XXtdlfTE4yH1rJdWAjmZxwM2pJbjJNIoH9ClDkM1kH6w1
         eZsZ6VB6jvrg2vdhPxhiXFcz+44l7ekDW3wq6g4SJhOsmYD5A2p9aBuc4L/wJ21bdAmb
         QGST127M/vwzMnJLBHqkGk0aDMeVwbd4xjFkIu8MWCnxyMF0IQHqfuNBXAmJc72Kb32o
         X/Rs6jdOrfw7QcYKmaymb1CpSMImbOiB/qElMxlH7hkEEdZXzv268Y7JxNhKCKM/n/QU
         ebiA==
X-Gm-Message-State: APuU4Z9JBndcIt8TTtaiJ5ZIsWL24P6v/xFbqUaeNm/d0JKgGuNPj6LO
	o6eOBKVSPJNBfDtq/TibGKI1XTUXd66eJGofdZRNzcLutNHXfFeJhT3gO+Kn2R4QjRzjbIVG4q4
	VYZvp5w==
X-Gm-Gg: AZFdTZd158rTnWT4OqAzHP9ynDSBCgPcKxuFhjG0MCvv2xXCNirLaBmXQL7OdPYes3L
	RFTjg/1NUHA7gqoEpuskaM6D7b+PKNju1zCOC5+rdLSdD1t2kJYRAAA0fr9uuAS37QKZKJRhJAm
	3O1ubEpPNvOUno1LDh4WmovUnfsLq9nvLYGA2a+W8ijx8BpOSXSxhqvvmZFO/+rtepwoAtei63N
	MblvUu/klUk1rWlUwRcMDdUFN6o+dLSVm605MQjwib048mmQ8x1J1QVoSq0MU8x5LstxHI7s+0I
	ZhK4roL9wmOe7Dwg4GJButgQDQMQJhDCo3ZLpoVNi++rWovfldLryviBk2GAcsrs2wzcF2WGtMl
	crzV1GhS2EXqRKI/2d4W6a6izrlfz5edKng9ph9Xls6nxhPRTOVYMfth93fhtW2I5Aec10S/c1X
	x7gHsFy6psRhren9emHp31pHwKy7EGRtNUPvpUfWpaIuse3+V3CbPfxr99Sfe2NKvRyDrJDzrZZ
	dUAIAdrwpeFPLCdeqqXSNebQggQZkoHoVCH0zZOMPLcXEvzXBEXepYlVuJ7BgeOT7fPOa3isBdQ
	Qsywzfqa+TpS1MarFh6hVs5XT+Bp8a3T/U/O/8d+eWY8HJuW4YAq9y0XlDkoSAmcdP+WQIfx1Ub
	TSfEeAQvMSQGTJ+8=
X-Received: by 2002:a05:6000:4203:b0:4a7:557:f96 with SMTP id ffacd0b85a97d-4b10dc5e3ccmr63220073f8f.21.1796202615684;
        Wed, 02 Dec 2026 01:10:15 -0800 (PST)
Message-ID: <8b528f87-3ea4-45a4-9286-2b2fcbc983ab@suse.com>
Date: Wed, 2 Dec 2026 10:10:14 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>, Julien Grall <julien@xen.org>,
 Stefano Stabellini <sstabellini@kernel.org>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger@xenproject.org>
From: Jan Beulich <jbeulich@suse.com>
Subject: [PATCH] gnttab: correct XENMEM_resource_grant_table_id_status
 handling
Autocrypt: addr=jbeulich@suse.com; keydata=
 xsDiBFk3nEQRBADAEaSw6zC/EJkiwGPXbWtPxl2xCdSoeepS07jW8UgcHNurfHvUzogEq5xk
 hu507c3BarVjyWCJOylMNR98Yd8VqD9UfmX0Hb8/BrA+Hl6/DB/eqGptrf4BSRwcZQM32aZK
 7Pj2XbGWIUrZrd70x1eAP9QE3P79Y2oLrsCgbZJfEwCgvz9JjGmQqQkRiTVzlZVCJYcyGGsD
 /0tbFCzD2h20ahe8rC1gbb3K3qk+LpBtvjBu1RY9drYk0NymiGbJWZgab6t1jM7sk2vuf0Py
 O9Hf9XBmK0uE9IgMaiCpc32XV9oASz6UJebwkX+zF2jG5I1BfnO9g7KlotcA/v5ClMjgo6Gl
 MDY4HxoSRu3i1cqqSDtVlt+AOVBJBACrZcnHAUSuCXBPy0jOlBhxPqRWv6ND4c9PH1xjQ3NP
 nxJuMBS8rnNg22uyfAgmBKNLpLgAGVRMZGaGoJObGf72s6TeIqKJo/LtggAS9qAUiuKVnygo
 3wjfkS9A3DRO+SpU7JqWdsveeIQyeyEJ/8PTowmSQLakF+3fote9ybzd880fSmFuIEJldWxp
 Y2ggPGpiZXVsaWNoQHN1c2UuY29tPsJgBBMRAgAgBQJZN5xEAhsDBgsJCAcDAgQVAggDBBYC
 AwECHgECF4AACgkQoDSui/t3IH4J+wCfQ5jHdEjCRHj23O/5ttg9r9OIruwAn3103WUITZee
 e7Sbg12UgcQ5lv7SzsFNBFk3nEQQCACCuTjCjFOUdi5Nm244F+78kLghRcin/awv+IrTcIWF
 hUpSs1Y91iQQ7KItirz5uwCPlwejSJDQJLIS+QtJHaXDXeV6NI0Uef1hP20+y8qydDiVkv6l
 IreXjTb7DvksRgJNvCkWtYnlS3mYvQ9NzS9PhyALWbXnH6sIJd2O9lKS1Mrfq+y0IXCP10eS
 FFGg+Av3IQeFatkJAyju0PPthyTqxSI4lZYuJVPknzgaeuJv/2NccrPvmeDg6Coe7ZIeQ8Yj
 t0ARxu2xytAkkLCel1Lz1WLmwLstV30g80nkgZf/wr+/BXJW/oIvRlonUkxv+IbBM3dX2OV8
 AmRv1ySWPTP7AAMFB/9PQK/VtlNUJvg8GXj9ootzrteGfVZVVT4XBJkfwBcpC/XcPzldjv+3
 HYudvpdNK3lLujXeA5fLOH+Z/G9WBc5pFVSMocI71I8bT8lIAzreg0WvkWg5V2WZsUMlnDL9
 mpwIGFhlbM3gfDMs7MPMu8YQRFVdUvtSpaAs8OFfGQ0ia3LGZcjA6Ik2+xcqscEJzNH+qh8V
 m5jjp28yZgaqTaRbg3M/+MTbMpicpZuqF4rnB0AQD12/3BNWDR6bmh+EkYSMcEIpQmBM51qM
 EKYTQGybRCjpnKHGOxG0rfFY1085mBDZCH5Kx0cl0HVJuQKC+dV2ZY5AqjcKwAxpE75MLFkr
 wkkEGBECAAkFAlk3nEQCGwwACgkQoDSui/t3IH7nnwCfcJWUDUFKdCsBH/E5d+0ZnMQi+G0A
 nAuWpQkjM1ASeQwSHEeAWPgskBQL
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-d62444/1796202616-BC6E65FD-20932086/0/0
X-purgate-type: clean
X-purgate-size: 628
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

GNTTAB_MAX_VERSION is solely the default for the maximum permitted
version. opt_gnttab_max_version needs using in all runtime checks.

Fixes: 9244528955de ("xen/memory: Fix acquire_resource size semantics")
Signed-off-by: Jan Beulich <jbeulich@suse.com>

--- a/xen/common/grant_table.c
+++ b/xen/common/grant_table.c
@@ -4274,7 +4274,7 @@ unsigned int gnttab_resource_max_frames(
         break;
 
     case XENMEM_resource_grant_table_id_status:
-        if ( GNTTAB_MAX_VERSION < 2 )
+        if ( opt_gnttab_max_version < 2 )
             break;
 
         nr = grant_to_status_frames(gt->max_grant_frames);

