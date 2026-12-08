Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E12A4606A31D
	for <xen-devel@archiver.kernel.org>; Tue,  8 Dec 2026 13:06:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=VfLugwTV
Received: from list by lists.xenproject.org with outflank-mailman.1518380.1707149 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xautD-0003hG-4V; Tue, 08 Dec 2026 13:05:51 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1518380.1707149; Tue, 08 Dec 2026 13:05:51 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xautD-0003h9-1k; Tue, 08 Dec 2026 13:05:51 +0000
Received: by outflank-mailman (input) for mailman id 1518380;
 Tue, 08 Dec 2026 13:05:49 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xautB-0003h2-O1
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 13:05:49 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xautB-001bNl-1E
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 14:05:49 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b1800a4-8faa-0a2a0a5109dd-0a2a4504adbe-14
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 14:05:48 +0100
Received: from [209.85.128.46] (helo=mail-wm1-f46.google.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b1800ac-b57f-0a2a45040019-d155802ebded-3
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 14:05:48 +0100
Received: by mail-wm1-f46.google.com with SMTP id
 5b1f17b1804b1-4bc0b0c5eefso3626715e9.1
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 05:05:48 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc06baeb2fsm68473115e9.5.2026.12.08.05.05.47
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 08 Dec 2026 05:05:48 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=google header.d=suse.com header.i="@suse.com" header.h="Content-Transfer-Encoding:Content-Type:Autocrypt:Content-Language:Cc:To:Subject:From:User-Agent:MIME-Version:Date:Message-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796735148; x=1797339948; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:autocrypt:content-language
         :cc:to:subject:from:user-agent:mime-version:date:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=2GPGBMcCKg+GKD3fYmX8Qfr61lO40Dp8KIXqxy+WPEU=;
        b=VfLugwTVcs+AOmV3PbE1y0BCmAyjO40I4Kq+DYDqJh4hxbrzbB0WA0Z9aM64beULFh
         PIIUMkrPOvj22bZYTO7gjljrHTLKjkH83biDJ0NUzcr/U7l6F53QAW3LYK+vMa1c6e+f
         UJ9rrU62d3zX8qG1e6lvklYcFj66HN1TpNt0bBa3DWA9csFth3Ji785l7zo/N7QpD9Z0
         reZ21YaW15DC/dgiHXPbRpiRiMmPrC587nJk5E/Cy91pPP0vbhatUO2OCtt6Pqc077aL
         jdo1KuP4Fup4nTnONYYse9JY6bD9PEUBjl3ns/mThW6HWqS5e3yaCBlQmxCA2yKloRPO
         NEyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796735148; x=1797339948;
        h=content-transfer-encoding:content-type:autocrypt:content-language
         :cc:to:subject:from:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2GPGBMcCKg+GKD3fYmX8Qfr61lO40Dp8KIXqxy+WPEU=;
        b=hq7b/ri5VNRbgZfhBkFs1Ald1ArW80DIxVvgvAhFKNiP1kmqdLcRNmqGxv2SR7ylww
         GDfCxj0NeBaL1dyFqUB7ykbB+DnGdlmwA5vvrqnUQuP0mUafBXRz4UeTdQrGBckakvd5
         wZZrY+tQPXN7RNpzFPweJUvWJkp4KRVWMqzkrS+YuspA1nXKTApj7I0sKoD6x7nq7ze9
         MxnNMf1YxlP3GhgtPeWXI6QIvssqU689Sjq7nU1u/7a770kIyQvX5Gpf+1QmnPoKsMvz
         i51cTR5h8LebUEw8ra4jh2EKUs9csVpgNfEwOk65KWBMJuc2HARkRFLcsbL4VHzlkTgg
         61cQ==
X-Gm-Message-State: APuU4Z+Z4gw9+ihRLmptQL/plq/1TYZFP56+bA1WYq+BbmWA4pMq7ri/
	xAFXoHPyFLy4K/N2n3g3/ApXEZr1iFHLYlnmesb+YYlVDM2f4+BCvOk/Gkv/WdWVb3iQL9dVG9c
	LJ85LWg==
X-Gm-Gg: AZFdTZd+0nTo25SliSGVqMWHIkMwTap8LMZ6HG4lpeC8JLBQVDWO0YTTAvZrBGcH+WU
	9vbkxqDZTMIqWsFzkAdZdEyuxr1HEKiF8juFsTkuCA9U9Kmx1V+9hM2VMeZegIeHOgdysjOJdaP
	3cZaAt0IngmXK4oPlvCHFrg2n4N4qTxwqQ7H5jpY2zvi0BhOXLVJTjLLCGNFrNfri5NSfWcWW42
	wZUtq7DyprohwHJP/UzxzHq4nE3D6J3mkD1vt3SUtSjl6DJOnH9mIrWWHZU4TiCEeeWQ5ELhFDN
	g1GA2zBMXxzlh1yh9uNkju4WbpG7bx6ARzUFc/2kkDFXjvivcWjAnZCYVZGr3oR8aA4sGW3SGKf
	Zk5RRlKDvLtwqayvRG1FWOA7JEo8njkR+LIAEFsbjoJfwcOxavYqoILLWwON5ezdMKm+7rNleLD
	WaYM9vlX2rQZ1taNKPnQ85QLLruh6PrkLsRjuu+ugs/bwURr5tJtoMiZsHUNPnXrW1eWFqMpUjE
	Cm6GqY/8DoGQnIhQA8xX90xLPP5ttatIhLx7izrdg+aW21LAfLrweDbQBz8YPfdDwY8FucrN2+Y
	3KmBwUiUmeTnPfKJkuTE9FNniB+5/fQgTFWqn0EWhkWlFvKHsRWxSPSX6Tzg1ydFgClwPWvalFi
	CxEe7MWYsqJD45sVXgw==
X-Received: by 2002:a05:600c:4f04:b0:4a2:677:ad8e with SMTP id 5b1f17b1804b1-4bbeb90c4famr288273845e9.34.1796735148382;
        Tue, 08 Dec 2026 05:05:48 -0800 (PST)
Message-ID: <c503b329-78a7-4d3d-b7cb-c1ecdd6f4b63@suse.com>
Date: Tue, 8 Dec 2026 14:05:47 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Jan Beulich <jbeulich@suse.com>
Subject: [PATCH v2] VMX: don't have TS set in HOST_CR0
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Teddy Astie <teddy.astie@vates.tech>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger.pau@amd.com>
Content-Language: en-US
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
X-purgate-ID: tlsNG-ebf023/1796735148-518D1B50-11636361/0/0
X-purgate-type: clean
X-purgate-size: 2615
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
In fact, introduce XEN_CR0 to centralize which value we want uniformly
set.

Fixes: 511ab162efe4 ("x86/vmx: Remove lazy FPU support")
Reported-by: Roger Pau Monné <roger.pau@amd.com>
Signed-off-by: Jan Beulich <jbeulich@suse.com>
---
v2: Drop adjustment to check on the VMX_CR0_FIXED{0,1}. Introduce XEN_CR0.

--- a/xen/arch/x86/boot/trampoline.S
+++ b/xen/arch/x86/boot/trampoline.S
@@ -102,8 +102,7 @@ trampoline_protmode_entry:
         or      bootsym_rel(trampoline_efer, 4, %eax)
         wrmsr
 
-        mov     $(X86_CR0_PG | X86_CR0_AM | X86_CR0_WP | X86_CR0_NE |\
-                  X86_CR0_ET | X86_CR0_MP | X86_CR0_PE), %eax
+        mov     $XEN_CR0, %eax
         mov     %eax,%cr0
 
         /* Now in compatibility mode. Long-jump into 64-bit mode. */
--- a/xen/arch/x86/efi/efi-boot.h
+++ b/xen/arch/x86/efi/efi-boot.h
@@ -266,8 +266,7 @@ static void __init noreturn efi_arch_pos
     efer |= trampoline_efer;
     wrmsrl(MSR_EFER, efer);
     wrmsrl(MSR_IA32_CR_PAT, XEN_MSR_PAT);
-    write_cr0(X86_CR0_PE | X86_CR0_MP | X86_CR0_ET | X86_CR0_NE | X86_CR0_WP |
-              X86_CR0_AM | X86_CR0_PG);
+    write_cr0(XEN_CR0);
     asm volatile ( "mov    %[cr4], %%cr4\n\t"
                    "mov    %[cr3], %%cr3\n\t"
 #if XEN_MINIMAL_CR4 & X86_CR4_PGE
--- a/xen/arch/x86/hvm/vmx/vmcs.c
+++ b/xen/arch/x86/hvm/vmx/vmcs.c
@@ -1243,7 +1243,7 @@ static int construct_vmcs(struct vcpu *v
     __vmwrite(HOST_TR_SELECTOR, TSS_SELECTOR);
 
     /* Host control registers. */
-    __vmwrite(HOST_CR0, read_cr0());
+    __vmwrite(HOST_CR0, XEN_CR0);
     __vmwrite(HOST_CR4, mmu_cr4_features);
     if ( cpu_has_vmx_efer )
         __vmwrite(HOST_EFER, read_efer());
--- a/xen/arch/x86/include/asm/processor.h
+++ b/xen/arch/x86/include/asm/processor.h
@@ -51,6 +51,8 @@
 #define X86_XEC_IDT         (_AC(1,U) << 1)
 #define X86_XEC_TI          (_AC(1,U) << 2)
 
+#define XEN_CR0 (X86_CR0_PE | X86_CR0_MP | X86_CR0_ET | X86_CR0_NE | \
+                 X86_CR0_WP | X86_CR0_AM | X86_CR0_PG)
 #define XEN_MINIMAL_CR4 (X86_CR4_PGE | X86_CR4_PAE)
 
 #define XEN_CR4_PV32_BITS (X86_CR4_SMEP|X86_CR4_SMAP)

