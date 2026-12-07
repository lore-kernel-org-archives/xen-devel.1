Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB5B2606A326
	for <xen-devel@archiver.kernel.org>; Mon,  7 Dec 2026 15:38:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=L66Dpzws
Received: from list by lists.xenproject.org with outflank-mailman.1517641.1706446 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaanJ-0000RZ-7c; Mon, 07 Dec 2026 15:38:25 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1517641.1706446; Mon, 07 Dec 2026 15:38:25 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaanJ-0000RO-0p; Mon, 07 Dec 2026 15:38:25 +0000
Received: by outflank-mailman (input) for mailman id 1517641;
 Mon, 07 Dec 2026 15:38:24 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xaanI-0000RF-8N
 for xen-devel@lists.xenproject.org; Mon, 07 Dec 2026 15:38:24 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xaanH-00E1Yn-LI
 for xen-devel@lists.xenproject.org; Mon, 07 Dec 2026 16:38:23 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b16d2e8-bab6-0a2a0a5309dd-0a2a450ba2a6-22
 for <xen-devel@lists.xenproject.org>; Mon, 07 Dec 2026 16:38:23 +0100
Received: from [209.85.221.42] (helo=mail-wr1-f42.google.com)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b16d2ef-b7e8-0a2a450b0019-d155dd2ae8cb-3
 for <xen-devel@lists.xenproject.org>; Mon, 07 Dec 2026 16:38:23 +0100
Received: by mail-wr1-f42.google.com with SMTP id
 ffacd0b85a97d-48e09aa5264so2191335f8f.2
 for <xen-devel@lists.xenproject.org>; Mon, 07 Dec 2026 07:38:23 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbf1679cc8sm161712255e9.0.2026.12.07.07.38.22
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 07 Dec 2026 07:38:22 -0800 (PST)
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
        d=suse.com; s=google; t=1796657903; x=1797262703; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:autocrypt:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5Kvd+cgGYtwQzBirEH10KAqgC6HLVI8BlTxoGBT99QA=;
        b=L66DpzwsljdnWYVmU5dVJDAJgmlFmQ3yZMfgyLFIiAO9uAv4QHG1BgBW9Tl00cBMvL
         mO5Vcx3zdZl0m3Ik/l1tfBRvb8ZqhKmwJ7Z+U+XcOXJjY5ufRc1y9eKh2SGBeiJCu8KH
         Z8jxdfCCcJCD3lN8umSVbB9eFC8P3+89ZZ5v+Ct31cuPlPeS8lRN3RgBw95zykoU76TD
         m3DJsDJVP7AYlhz++k3PoKweu8d/crRCz8bjlMqWFVWJNBubiXxqxalGy+Pn8uOIpLUY
         oN2nnUU5qR1rp2BnG3iOmP6PS1tgsz2UtSnd50FSZtPd1BtHZu+Lm46Lotg5KLqzAKvS
         ulRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796657903; x=1797262703;
        h=content-transfer-encoding:content-type:autocrypt:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5Kvd+cgGYtwQzBirEH10KAqgC6HLVI8BlTxoGBT99QA=;
        b=JwZhKt7DkZBZJ+vWzSmCLHEA00KILODKEt/0pkYq52/gDGA2kXo7V7h/2A//Xg1p6v
         /9/OSTO+xS2zD/UlBfhxK7RaB48fxAcFLMVOC6iHczHJ4qPuJk+JrSQtghaA2mJnh/9n
         KNhBKdm4qMRgBoEU6wFq1SSf3Li2K0P6AygEekJvrK3fP4RTTolCStNMq3UrJw7nMn2n
         HYBZs1LdtmhB6sdK2NgAI2JQk8PCE7btdVXvrkozMvXYzIjGXZQbq0sSngHbk1ionft0
         v/EmqkcolCsnIP0bUiKDolqU/556PrXupjH05MWHwSnEJbjIBGbSoovH5A7vSERZCZYC
         1vbQ==
X-Gm-Message-State: APuU4Z/s3Iq3N3ifhBjHL70PinQRzIjB3AvOJcLhscXt7W1XVzfHxBTD
	C6yGjBBUrkWhdTap5G0GV4jQ4qXgNjPni34VE3xPIDKTFV4m1x28BfY781UN4y+Kxt7ecDvYO6y
	jUHkQmQ==
X-Gm-Gg: AZFdTZccvCZ4i3XQN5Uvc5A0rb6Am3hHyhsdza1jKx2oIjrTxoQusPHzIkQPFqLEA28
	y5vxnfl7ckMD/hyaizKGLMdnAWCzuKE54A/Ho+1Clm4N5M2q2U6CsCUaQds68M481qw0lFViC5G
	vRxWAfp2fUYMJYSSBE/sA8PnbpMMKK3FW7tB1Opd7TaM0XTQf11q59VAWuAWuKhUhdfYZfm+zCQ
	y3qdnWh0fsj5xjZ9ZWP/6rKt2Wok836cTyepmCErNAxySK1PgJzvDXzYufhxdVn5VQcpBuuTf4n
	efidEOAFpDHub0bf1EzbmVwqT5x/FS0pwtADTVh7EVMA0+81hO4wARQft3JGFZujhJ+bklnO1UT
	43FLjiqkGr/nJq4KC/133V+6HBNqy0iuiTWjZ+1c5CRcrZAvwrqjeF/BKFvvgsnXkN1I3eeNhP9
	hwGRKOyrOGg6tdLWASm+VMmMX/3xVX+KaGiHn6nNOTZX4QqAEKKw9Lmt7b+k8bTYMlt8BL0XXc1
	FOA+P7/Jt9OVwKx0CoQnzp9L1jTMvP74ToXbr8DZkoMPnSBPkCzjV7lVgE+xq9f8jaE9iWp01GC
	qrM8JUofKBP1kE0uRbuDl9dO9KaH5jej6wIOnuuF3bnnal6xvY1VUB8klIeoqqH4n0PsJzEcVHs
	KcabKqZzsoV58FvvS
X-Received: by 2002:a05:600c:83ce:b0:4a1:9663:7639 with SMTP id 5b1f17b1804b1-4bbeb9117e9mr204510735e9.34.1796657902976;
        Mon, 07 Dec 2026 07:38:22 -0800 (PST)
Message-ID: <3096eb45-48f8-4955-b772-8d4f0c8ab15c@suse.com>
Date: Mon, 7 Dec 2026 16:38:24 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Teddy Astie <teddy.astie@vates.tech>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger.pau@amd.com>
From: Jan Beulich <jbeulich@suse.com>
Subject: [PATCH] VMX: don't have TS set in HOST_CR0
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
X-purgate-ID: tlsNG-42698a/1796657903-ABAD09EA-BCDE6D07/0/0
X-purgate-type: clean
X-purgate-size: 2295
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Latching the current CR0 to set HOST_CR0 in a VMCS is not only wasteful,
but problematic: The vCPU we're running on may, when it belongs to a PV
domain, have CR0.TS set. Code elsewhere in Xen, in particular in the insn
emulator, however expects to have CR0.TS clear except when running in the
context of a (PV) vCPU where the guest wants the bit set. Use the value
that trampoline_protmode_entry() and efi_arch_post_exit_boot() also use.

While dealing with CR0.TS, also extend the check on the VMX_CR0_FIXED{0,1}
value: We require CR0.TS to be a "flexible" bit - if not (anymore) for
Xen itself (e.g. when PV=n), then for guests. Also adjust the comment
there.

Fixes: 511ab162efe4 ("x86/vmx: Remove lazy FPU support")
Reported-by: Roger Pau Monné <roger.pau@amd.com>
Signed-off-by: Jan Beulich <jbeulich@suse.com>
---
"(anymore)" in the description because prior to the removal of lazy FPU
mode we would ourselves have required the flexibility for HVM as well.

--- a/xen/arch/x86/hvm/vmx/vmcs.c
+++ b/xen/arch/x86/hvm/vmx/vmcs.c
@@ -723,13 +723,14 @@ static int _vmx_cpu_up(bool bsp)
     BUG_ON(!(read_cr4() & X86_CR4_VMXE));
 
     /* 
-     * Ensure the current processor operating mode meets 
-     * the requred CRO fixed bits in VMX operation. 
+     * Ensure the current processor operating mode meets
+     * the required CR0 fixed bits in VMX operation.
      */
     cr0 = read_cr0();
     rdmsrl(MSR_IA32_VMX_CR0_FIXED0, vmx_cr0_fixed0);
     rdmsrl(MSR_IA32_VMX_CR0_FIXED1, vmx_cr0_fixed1);
-    if ( (~cr0 & vmx_cr0_fixed0) || (cr0 & ~vmx_cr0_fixed1) )
+    if ( ((~cr0 | X86_CR0_TS) &  vmx_cr0_fixed0) ||
+         (( cr0 | X86_CR0_TS) & ~vmx_cr0_fixed1) )
     {
         printk("CPU%d: some settings of host CR0 are " 
                "not allowed in VMX operation.\n", cpu);
@@ -1243,7 +1244,9 @@ static int construct_vmcs(struct vcpu *v
     __vmwrite(HOST_TR_SELECTOR, TSS_SELECTOR);
 
     /* Host control registers. */
-    __vmwrite(HOST_CR0, read_cr0());
+    __vmwrite(HOST_CR0,
+              X86_CR0_PE | X86_CR0_MP | X86_CR0_ET | X86_CR0_NE | X86_CR0_WP |
+              X86_CR0_AM | X86_CR0_PG);
     __vmwrite(HOST_CR4, mmu_cr4_features);
     if ( cpu_has_vmx_efer )
         __vmwrite(HOST_EFER, read_efer());

