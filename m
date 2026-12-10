Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A253B606A6A7
	for <xen-devel@archiver.kernel.org>; Thu, 10 Dec 2026 14:00:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=QtDGiUh+
Received: from list by lists.xenproject.org with outflank-mailman.1521649.1709216 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbegj-00050c-0I; Thu, 10 Dec 2026 14:00:01 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1521649.1709216; Thu, 10 Dec 2026 14:00:00 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbegi-00050V-Tq; Thu, 10 Dec 2026 14:00:00 +0000
Received: by outflank-mailman (input) for mailman id 1521649;
 Thu, 10 Dec 2026 13:59:59 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xbegh-00050N-KA
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 13:59:59 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbegh-001dZK-0r
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 14:59:59 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b1ab05d-e002-0a2a0a5209dd-0a2a450c932e-6
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 14:59:58 +0100
Received: from [209.85.128.42] (helo=mail-wm1-f42.google.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b1ab05e-f479-0a2a450c0019-d155802ac1b8-3
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 14:59:58 +0100
Received: by mail-wm1-f42.google.com with SMTP id
 5b1f17b1804b1-4bc0b273d2dso16892685e9.3
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 05:59:58 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc1aa9b9c5sm42925225e9.1.2026.12.10.05.59.57
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 10 Dec 2026 05:59:58 -0800 (PST)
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
        d=suse.com; s=google; t=1796911198; x=1797515998; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:autocrypt:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=krfuSHCAgPFOOWDQbIZLDzkWM6rAhvmDJ3zfxVb+RY4=;
        b=QtDGiUh+YE++8rB1axU6nueVfgWc/fRWF2S9L9fwp+ZBxLQiLa2P9uf08UsKIh+lq3
         G3kEpS0s2/OzL9WCjAOgdiK2R5u3eOL3AgW6qlJ5f+vSehNmG9ALH/7Lwc+YWwDVSTDo
         wFus2Ds9ejX3rEgbrKGwI2vQ2f3UMuc6Wu7O+z8jImm7++2nlyaD+RoN81JlhNzwqGtH
         YbRqO170HnC2cnZhFTMdMtxkUFzG8weatfLZoVyyGgQN2VucdejWebsCkW+QpRlaQ/Oj
         8Qyt18PouVoLxHTX0zA1nFT9EVYD3zj70Rpk5Emy7dTXnIKdM5WrjqgtQ5I5pMfFUeAM
         bHvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796911198; x=1797515998;
        h=content-transfer-encoding:content-type:autocrypt:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=krfuSHCAgPFOOWDQbIZLDzkWM6rAhvmDJ3zfxVb+RY4=;
        b=IiCQ3ZVO7aOUuRX7aD+4Rv1ksjv3fJu615dYDeyqi8WDne1BICEf8RnqqC+gQtAaJw
         wsXayEljmQxcVwFYuh4ak4XQxiD0Xpt3gnLD4PPVTwNJr/435TsRx3vGug5DofMOaqsL
         V2BqThDZ1R5rP+KxnD/2MEFvqs4yjJdXPe+KANoKEDuu+yP8TikU9WdXs5d5jmzzPgW2
         7o17ei2yosC/HVIRPZQq2d1+GAO6Tl5oqDeVMOWcyKJ6v5mI0kHMw9IPHA40yLeq2ufC
         yu0Y+xo19lR8fN9AXavebVQ2tSy9SuA7kHmhwPDHmJWdSIPZV60IsDXksPrXMtyf4GLX
         Inyw==
X-Gm-Message-State: APuU4Z+FLToTt9NlB0pAyAHkEhb/TBStZ+z6ZQcQFah21eS2WXkENOtN
	ZRNaJnpDDokgXxeg65gQH/lW70WuWlJ9GOSXw/orVBDy6UN9iRUJ23Ej4c8fT18QITXNnemz9F4
	A7CDBow==
X-Gm-Gg: AZFdTZdd5vDwj6a/kgQrw4I95v1CTJwfeuKkC137tynUCtIQKpq1Aa1EgUwDHraCmbp
	iAq9ZB0AQNV84VlWvaJ7INu2CxLrSXQ6DxlRqaxKIo0XmWwwyC5jH4FzXETpu4plEaat0yadGDl
	kwy6R/fRABOfK8cklUsKXN+7yvG9r50tQw31PXP1np0XhDT1rf0AoVIWM44AliT6auwk2RZjKCl
	kE5k4YK9sAHY1akdNxvDs7pl836SzzSrmWmFvPYR/KqKcnGbVYG17MqkODOJi8XbgNcL3A3Jy65
	J2r1qyuP9TZrDPUW5tD6CgX6FZ6vL7s+aFwEA+XCXG8wDfX5qvVFMnOVuJpPnFI6fBi5dr8KvJp
	Lv2+3QaPRLNhGSVTkvk5oeFEp5dyYjrDBYIbMLQiydPW/d+P2A0Q/mVPOzMTHBxnvoxXksXA1vf
	WBbXkjdIE/lqsrwlQBMWV4cTPZLbTvx2ZoWjEPd3cCPPXqzjQso0kwl+gA05r0eLSUp/wzaOS1A
	RkQykSlOaalWx0VwJQwejwgwSWSSMwClHVAdWblNJqaZy5zyA6TBSXX0pRrnihdpaBYUmirxj0/
	/ILV+uptcpfWaPKdtWL8c8Y9/HCrzEpXF9ECNBzi+VbIAeJhixI+r6NWkn2+A1ZPpHb6gp2cJpr
	QCWRkzllu2tD/MFH77g==
X-Received: by 2002:a05:600c:a4e:b0:4b7:6a8b:9df2 with SMTP id 5b1f17b1804b1-4bc0ed59410mr113666805e9.25.1796911198292;
        Thu, 10 Dec 2026 05:59:58 -0800 (PST)
Message-ID: <51badc64-cee5-49a7-b0dc-bccd06dee594@suse.com>
Date: Thu, 10 Dec 2026 14:59:57 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Teddy Astie <teddy.astie@vates.tech>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger.pau@amd.com>
From: Jan Beulich <jbeulich@suse.com>
Subject: [PATCH] x86emul: add feature check to RDTSCP emulation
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
X-purgate-ID: tlsNG-d25034/1796911198-76ADCA5B-CE862C77/0/0
X-purgate-type: clean
X-purgate-size: 1432
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Fixes: ea817bcbf516 ("x86_emulate: Emulate RDTSCP instruction")
Reported-by: Roger Pau Monné <roger.pau@amd.com>
Signed-off-by: Jan Beulich <jbeulich@suse.com>

--- a/tools/tests/x86_emulator/x86-emulate.c
+++ b/tools/tests/x86_emulator/x86-emulate.c
@@ -66,6 +66,7 @@ bool emul_test_init(void)
     cpu_policy.feat.rdpid = true;
     cpu_policy.feat.lkgs = true;
     cpu_policy.feat.wrmsrns = true;
+    cpu_policy.extd.rdtscp = true;
     cpu_policy.extd.clzero = true;
 
     if ( cpu_has_xsave )
--- a/xen/arch/x86/x86_emulate/0f01.c
+++ b/xen/arch/x86/x86_emulate/0f01.c
@@ -210,6 +210,7 @@ int x86emul_0f01(struct x86_emulate_stat
         break;
 
     case 0xf9: /* rdtscp */
+        vcpu_must_have(rdtscp);
         fail_if(ops->read_msr == NULL);
         if ( (rc = ops->read_msr(MSR_TSC_AUX,
                                  &msr_val, ctxt)) != X86EMUL_OKAY )
--- a/xen/arch/x86/x86_emulate/private.h
+++ b/xen/arch/x86/x86_emulate/private.h
@@ -553,6 +553,7 @@ amd_like(const struct x86_emulate_ctxt *
 #define vcpu_has_rdrand()      (ctxt->cpuid->basic.rdrand)
 
 #define vcpu_has_mmxext()      (ctxt->cpuid->extd.mmxext || vcpu_has_sse())
+#define vcpu_has_rdtscp()      (ctxt->cpuid->extd.rdtscp)
 #define vcpu_has_3dnow_ext()   (ctxt->cpuid->extd._3dnowext)
 #define vcpu_has_3dnow()       (ctxt->cpuid->extd._3dnow)
 #define vcpu_has_lahf_lm()     (ctxt->cpuid->extd.lahf_lm)

