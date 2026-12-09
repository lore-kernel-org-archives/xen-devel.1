Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69B0F606A31D
	for <xen-devel@archiver.kernel.org>; Wed,  9 Dec 2026 13:13:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=D/uN8WBP
Received: from list by lists.xenproject.org with outflank-mailman.1519438.1707811 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbHTe-0000rm-NN; Wed, 09 Dec 2026 13:12:58 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1519438.1707811; Wed, 09 Dec 2026 13:12:58 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbHTe-0000re-JH; Wed, 09 Dec 2026 13:12:58 +0000
Received: by outflank-mailman (input) for mailman id 1519438;
 Wed, 09 Dec 2026 13:12:57 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xbHTd-0000rY-AB
 for xen-devel@lists.xenproject.org; Wed, 09 Dec 2026 13:12:57 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbHTc-00HRvS-8o
 for xen-devel@lists.xenproject.org; Wed, 09 Dec 2026 14:12:56 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b1953cd-2eae-0a2a0a5409dd-0a2a450cbac2-24
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 14:12:56 +0100
Received: from [209.85.128.47] (helo=mail-wm1-f47.google.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b1953d8-f479-0a2a450c0019-d155802fd096-3
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 14:12:56 +0100
Received: by mail-wm1-f47.google.com with SMTP id
 5b1f17b1804b1-4ba013938d7so6584415e9.2
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 05:12:56 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc11d99d2dsm38023045e9.8.2026.12.09.05.12.54
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 09 Dec 2026 05:12:54 -0800 (PST)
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
        d=suse.com; s=google; t=1796821975; x=1797426775; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:autocrypt:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=AE9vWoE7FPnJ1zNAouebW6Wa3uOoDaQX6xntnYE/OmE=;
        b=D/uN8WBPuTEVgyZOYj7WN9fNcZDHRhUMAMvDIIq4dZ8FTkrv1IcVfbqv5qxYVKlX00
         epVTLghlk19JwqN1VeFhxN45rTYT9Mip8CNk7ztiPFgYCsZi17NtPbAsUPgJ1vrJJLOV
         7yBkOVTX9Euln+f/kUT8udPgV2se7JAwh+CNbqSlCCupVXPf1Hzie5QIJKykC0MwxESF
         AwFBy0CfqI/BC9eY0wCqJx2uQl6IlFrbymBVnbsDJDyklFLch2h6u6pDMwZwcQ4Wr4DS
         Lzujh29ulOCuPvE82+PXH+iP9H+uVojTwlZ+ZHmb7n322nNRUnkYUfQtMNgFpsADODsd
         JudA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796821975; x=1797426775;
        h=content-transfer-encoding:content-type:autocrypt:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AE9vWoE7FPnJ1zNAouebW6Wa3uOoDaQX6xntnYE/OmE=;
        b=0iYYTMOzyyzyEJ/tZ9SYfZFug59sCvo8Vox+0IcNMOX+Mst+BzdXefrN34sReDCPHT
         o8+cVQPVdmBOdK2EEwTYIYxNYu3U4V8SDbdOIRvcaSpjJQWeKjjgDu78Te5jVQAELuRl
         KQc6wIINMBMsDV2RAbj0fR8t/UrWVrYRYsq9vPuPENG/z8YcRtZPUJYb6N692iEcXuk9
         ZvE4WP5i/7aEO7mpDda9OP180EqbR5dkH6Q9o6kdqoc7nILkhOjSfstWwxbY1HBd/85N
         4UmbC5ZHLdu///aAWg0er6sC1UhsIihnk8alaLEgDdtuf7k16PGoEYRA66Z7riwU67YI
         SAlA==
X-Gm-Message-State: APuU4Z+Oi8B53JVN7x5ZZDUtbrzx5mhQHb9fda4a8b88b+rCWYQTzyKu
	ZRMxc+fPGiD7Hy7I9apvDW0RJIPQQo8tUbknsmgFT2f9IyaCsTFQNOMT8k2h+GEmKGr0eVa4TMY
	uZGfGAg==
X-Gm-Gg: AZFdTZdZgq7BuwS6nlLrPQKAdkUSaL813Y8T/9pGgPQoiYr2RvQc4NExjsEiCCLf+Ns
	82q1QdLkLu1mbZmzuDVnZfBYucy2O2ROGrgSgIO60srqnoi0UYjskZuJxHPNhiGZ7822xfLhFeh
	qMcugtg8zINES8UtMTj4tRUnl13zpfNNHszVCEpcXh4C0wDIq1iuShiBjZJHO8B30YPPqhDUWP4
	WF3sFxjh64GZQAaLnCjIyRbkuqQDxHGg/ToNTEBiQHOo6AiHCLPx07wGdKxE9e7Gx6qPiMrpBUQ
	XElmim6qD58BSXIkNGxclx14K7Ea3ub/udenG/1J82GrPd5oIf3ZEsGHkwy3c2Jmp537Btqa2+D
	tlp7fQZRDpuzfLwt4GqDzJ/xhk5AsHgTaX2HyqRKsIcI47W9QrFjBu2cxu5vH/1ORqXiaYR62uS
	hltJNziLnKXCXnG8jC+8qdUC9LMbyGcVGUeMbhKLwd3KXsXa7mWdz4alk5ilReVBABt3fD4NyhL
	3c2m4BkjxNEz5OTZ9JUjGCxdf/DrFHzDASfAY4960Mm99/wEx96yg/7QMZNX5HNSedxYY9XXOws
	eBRAdIYBD9KfsTeMKVT5ic0rUMqjtj/EAXDxr5Rr6l5e/MtYDxV2xw9ick0RuRZNTm4zKSK4TiB
	AnO4pAl491sqm6hs=
X-Received: by 2002:a05:600c:800e:b0:4b6:267a:dd6e with SMTP id 5b1f17b1804b1-4bc0ed31000mr53437905e9.28.1796821975199;
        Wed, 09 Dec 2026 05:12:55 -0800 (PST)
Message-ID: <40f8601c-edfc-482e-b997-16af1c2b8944@suse.com>
Date: Wed, 9 Dec 2026 14:12:53 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>, Julien Grall <julien@xen.org>,
 Stefano Stabellini <sstabellini@kernel.org>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger.pau@amd.com>, Teddy Astie <teddy.astie@vates.tech>
From: Jan Beulich <jbeulich@suse.com>
Subject: [PATCH] ioreq: avoid insufficiently set up servers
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
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-d25034/1796821976-022C0A5B-D4AF8997/0/0
X-purgate-type: clean
X-purgate-size: 1384
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A server may not be enabled and it may not have its server page set at
the time it is designated for handling accesses to p2m_ioreq_server type
pages. Therefore what p2m_get_ioreq_server() returns cannot be used
blindly. Add an enabled check next to the "not found" one, and check that
a mapping exists in ioreq_send() just like ioreq_send_buffered() does.

Fixes: 3fefa0f15d0f ("x86/hvm/ioreq: defer mapping gfns until they are actually requested")
Reported-by: Roger Pau Monné <roger.pau@amd.com>
OSS-Scanner-ID: ANT-2026-TPWQV706
Signed-off-by: Jan Beulich <jbeulich@suse.com>
Acked-by: Roger Pau Monné <roger@xenproject.org>

--- a/xen/arch/x86/hvm/emulate.c
+++ b/xen/arch/x86/hvm/emulate.c
@@ -359,7 +359,7 @@ static int hvmemul_do_io(
 
                 s = p2m_get_ioreq_server(currd, &flags);
 
-                if ( s == NULL )
+                if ( s == NULL || !s->enabled )
                 {
                     rc = X86EMUL_RETRY;
                     vio->req.state = STATE_IOREQ_NONE;
--- a/xen/common/ioreq.c
+++ b/xen/common/ioreq.c
@@ -1266,6 +1266,9 @@ int ioreq_send(struct ioreq_server *s, i
         return IOREQ_STATUS_RETRY;
     }
 
+    if ( !s->ioreq.va )
+        return IOREQ_STATUS_UNHANDLED;
+
     list_for_each_entry ( sv,
                           &s->ioreq_vcpu_list,
                           list_entry )

