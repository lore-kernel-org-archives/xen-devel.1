Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CCE8606A33F
	for <xen-devel@archiver.kernel.org>; Tue, 15 Dec 2026 09:57:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=M67VR7uJ
Received: from list by lists.xenproject.org with outflank-mailman.1531646.1714110 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdPH2-0001EL-O4; Tue, 15 Dec 2026 09:56:44 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1531646.1714110; Tue, 15 Dec 2026 09:56:44 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdPH2-0001EC-KB; Tue, 15 Dec 2026 09:56:44 +0000
Received: by outflank-mailman (input) for mailman id 1531646;
 Tue, 15 Dec 2026 09:56:43 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xdPH1-0001E6-6G
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 09:56:43 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdPH0-000W7X-Bi
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 10:56:42 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b210ec9-2eae-0a2a0a5409dd-0a2a45038acc-42
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 10:56:42 +0100
Received: from [209.85.221.50] (helo=mail-wr1-f50.google.com)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b210eda-fae8-0a2a45030019-d155dd32c9d7-3
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 10:56:42 +0100
Received: by mail-wr1-f50.google.com with SMTP id
 ffacd0b85a97d-4ac109a8a12so348178f8f.3
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 01:56:42 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e95f66ccb7sm3073545f8f.58.2026.12.15.01.56.41
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 15 Dec 2026 01:56:41 -0800 (PST)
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
        d=suse.com; s=google; t=1797328602; x=1797933402; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:autocrypt:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=A61L+36BMdKyF40OcZxRKt8jM5tF3s8CUCMQAIZ4Ngc=;
        b=M67VR7uJIDJC2VYYI/JOEAQ3Ffgym20qy01gx+wn0ikptpw8m7OIlQW2p21/TZAJUx
         UtdknHYt3J0b3Rfv6pVEzgJlR5rAQFd04gPBS7hrryQJ0xcZyWzgl6jBOEYtKjukrE3m
         nwiE73seIE4MP7CdDX9V7yP7NOeG4T1DPlvvVMus+p1JLizXT4nbSugN5o02PVtShj5I
         w5PlbxIMYuLskO3aGMs6Z0Ojt64AS6tC6NMFzvUMUBG0OQQZ8FsXffOF9SmMFcAWmZ+3
         cqV7ieiynkJ+ISWBtdkgL+skpJaV2Bxe2K61y0xWBx1CLfFsAGAvTbHvCUBhXMn25wjq
         FJgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797328602; x=1797933402;
        h=content-transfer-encoding:content-type:autocrypt:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A61L+36BMdKyF40OcZxRKt8jM5tF3s8CUCMQAIZ4Ngc=;
        b=2VHay0amGbUIYZ5+SM4jVTSDajKrbJWR+TLxedkmO4kIrdnPT82li6KMY5H+SiPNmk
         LybzHj0lZB033sRNB/P8o2wlWPDiEXHIzXavt2R4Gom0g+M0j47bo5dkEyWTwB9yvApM
         RHCH1+oElj0aga8wYa9PLiC8FO5nWDtkfXh0XTFC6S057WvScTJNLDDschKz8x2YG7so
         xr+i/rQeqBTQN2OZWYlnLeSThbCZ9RbO5kLdGjie1yaUyDzSyUfWC2YDiBZsDfogOWIL
         0TIqxYJxfhmXZN3VWABQAoiX7QFrYxvluweD0KnWzRK3VUBiuTmIr7zVloVnOwZ8aCW/
         agsA==
X-Gm-Message-State: AB4q+uHsV8olpxKbFaGQ6OGyP7nDr8uVMrKoweRBTJ1FhwB9PE089RuS
	9voLMBnpD78ahOztIlECPF325b9sSjL9TqJFcuOIwgMLrre6b5zlpded8w6wtDtAzwsDtH4vg/u
	BIuxyOQ==
X-Gm-Gg: AZFdTZcuLt59NPSnwBlOL5w0rKQorSawKryYOwIEjy21rGpeaCFCkVdzwp7/cvleggP
	Ex9RKE2i6T+krHhFuhtNTfOUmG9E0ybvLpoRyQixbF4MriyQ03jx8IkIt5MlQThWO0RCnWi9Xpb
	JC8bL8RITAK2jQjSV1CjrnojSBxJV9P/iQFPeZe1Uc9bviH9kCphyh8ot6yIk9c5OsgdX+IQkVR
	uVbptprHbfebz1rh2Hw0ywg4Beawzb0lvegr8zQWglfwmSxoI72V4f6SHRblouVM1P2A1ogBgVK
	8MbBrxITOEKmWgUlVrF2rcybQmrRGwTWrilrhL6n90e3QJbze4QDT8lTa/glNxj5k4itif6dXeE
	lkoqo8YMrsouKXC7JAt7+qODYkiEtMF8ME2FFCDPmLeP8VJP6IoP7KPNY5vnFfoGrgrqyjY/IVw
	tLx20jInlq9h0IEOnO5N/o2zzlGzbrezaUy8j8qULMcA3wRtSyqkVVPduHOCJt/oqcNOkZkq8e4
	d/S2u8QuXLT+5sdezPM+vsTyT9TqInvDPGpRww+MSbnzofmEp2DU4TNi37R3Pygw/tsvMxkdSri
	a+PSxXqIZr7LVDMLICgGflmOH/frG5Kg1n347T/elFRVzEq8+/wMLB1jfuzprPKIIN/O8eP7o0o
	q7sSvEPAUJQ+n8J3U
X-Received: by 2002:a5d:5d0c:0:b0:4e9:c152:4234 with SMTP id ffacd0b85a97d-4e9c15243bamr606914f8f.50.1797328601642;
        Tue, 15 Dec 2026 01:56:41 -0800 (PST)
Message-ID: <9a2ffb10-2cd9-40f1-a7f9-61aa628842ea@suse.com>
Date: Tue, 15 Dec 2026 10:56:40 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Teddy Astie <teddy.astie@vates.tech>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger.pau@amd.com>
From: Jan Beulich <jbeulich@suse.com>
Subject: [PATCH] x86emul: add feature check to 3DNow! PREFETCH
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
X-purgate-ID: tlsNG-33051d/1797328602-774F44E9-AA6D3263/0/0
X-purgate-type: clean
X-purgate-size: 1781
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

While we "emulate" them as NOPs, check availability nevertheless.

Fixes: 4c5eeec98349 ("Begin integrating new instruction decoder and emulator")
Signed-off-by: Jan Beulich <jbeulich@suse.com>

--- a/xen/arch/x86/x86_emulate/private.h
+++ b/xen/arch/x86/x86_emulate/private.h
@@ -554,6 +554,7 @@ amd_like(const struct x86_emulate_ctxt *
 
 #define vcpu_has_mmxext()      (ctxt->cpuid->extd.mmxext || vcpu_has_sse())
 #define vcpu_has_rdtscp()      (ctxt->cpuid->extd.rdtscp)
+#define vcpu_has_lm()          (ctxt->cpuid->extd.lm)
 #define vcpu_has_3dnow_ext()   (ctxt->cpuid->extd._3dnowext)
 #define vcpu_has_3dnow()       (ctxt->cpuid->extd._3dnow)
 #define vcpu_has_lahf_lm()     (ctxt->cpuid->extd.lahf_lm)
@@ -561,6 +562,7 @@ amd_like(const struct x86_emulate_ctxt *
 #define vcpu_has_lzcnt()       (ctxt->cpuid->extd.abm)
 #define vcpu_has_sse4a()       (ctxt->cpuid->extd.sse4a)
 #define vcpu_has_misalignsse() (ctxt->cpuid->extd.misalignsse)
+#define vcpu_has_3dnow_prefetch() (ctxt->cpuid->extd._3dnowprefetch)
 #define vcpu_has_xop()         (ctxt->cpuid->extd.xop)
 #define vcpu_has_fma4()        (ctxt->cpuid->extd.fma4)
 #define vcpu_has_tbm()         (ctxt->cpuid->extd.tbm)
--- a/xen/arch/x86/x86_emulate/x86_emulate.c
+++ b/xen/arch/x86/x86_emulate/x86_emulate.c
@@ -3212,6 +3212,8 @@ x86_emulate(
 
     case X86EMUL_OPC(0x0f, 0x0d): /* GrpP (prefetch) */
         generate_exception_if(ea.type != OP_MEM && _amd_like(cp), X86_EXC_UD);
+        if ( !mode_64bit() && !vcpu_has_lm() && !vcpu_has_3dnow() )
+            vcpu_must_have(3dnow_prefetch); /* Intel: prefetchw */
         fallthrough;
     case X86EMUL_OPC(0x0f, 0x18): /* Grp16 (prefetch/nop) */
     case X86EMUL_OPC(0x0f, 0x19) ... X86EMUL_OPC(0x0f, 0x1f): /* nop */

