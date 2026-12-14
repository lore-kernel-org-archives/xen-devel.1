Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84E21606A31D
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 12:03:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=IYAzzYL+
Received: from list by lists.xenproject.org with outflank-mailman.1529920.1712695 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd4m4-0005m3-6n; Mon, 14 Dec 2026 12:03:24 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1529920.1712695; Mon, 14 Dec 2026 12:03:24 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd4m4-0005lw-3j; Mon, 14 Dec 2026 12:03:24 +0000
Received: by outflank-mailman (input) for mailman id 1529920;
 Mon, 14 Dec 2026 12:03:23 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xd4m3-0005lq-4v
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 12:03:23 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xd4m2-00Cbhr-9X
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 13:03:22 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b1fdb06-bab6-0a2a0a5309dd-0a2a4506a510-16
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 13:03:22 +0100
Received: from [209.85.128.46] (helo=mail-wm1-f46.google.com)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b1fdb09-195a-0a2a45060019-d155802ecc98-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 13:03:22 +0100
Received: by mail-wm1-f46.google.com with SMTP id
 5b1f17b1804b1-4a1fbd52ab6so25851305e9.0
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 04:03:22 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e64c6d92a3sm10771085f8f.21.2026.12.14.04.03.19
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 14 Dec 2026 04:03:19 -0800 (PST)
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
        d=suse.com; s=google; t=1797249801; x=1797854601; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:autocrypt:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=PQecVjVTET9sRGQOFJxHDBsRexPFdBMLl8qoGJMK1T8=;
        b=IYAzzYL+w3r5Kv0P/y1TQYtmXxKXcBxpaS96aeam6qbZbzlYm5BzkPjRuIiVZ+GOU0
         LkO0Ihq93wg+J7Nip7FYV1aY0BEDMqqf/KqgDgUn40OPA73/w7XxhA53k59UlJrcBWa3
         GHiLvWVucPB/0+BzC26MQlGByKdevQaDaeCLCFoTO1h5Sk5tmJEIZ68uegfuYD+ErFSn
         UGy9qfqlIFP5ho0X12wU3pB/rx9ey+jRUSHBq/O3zGrMuNOeVFBqONiQqyHXjyyNx1fl
         Gmjbb/i08uxqK8CQKByWeCgdMaeN/Q6YM1Cpa++x6f+EngHCem9W41lQAo+wYFumbdjD
         HDgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797249801; x=1797854601;
        h=content-transfer-encoding:content-type:autocrypt:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PQecVjVTET9sRGQOFJxHDBsRexPFdBMLl8qoGJMK1T8=;
        b=OSMMRWRPnMjTcUTg7T5VKyxJ7qYOUd88OB09nRH/QB9rtQMGNGKAZK54Nym7LTNgHV
         CJ8ag83sQye3oV/eEAX063ERNHUnQuZH5oV5Dy1tDY8n3YV1L1XB6YRIXBe2f8aqEQPG
         DQLqYyhmQ1lSpjU9wFQIZfaOQKq6c/OS9Pis2oBmsCPS4vvZ4sWVIG0XwFBzNDUvc4NR
         uAC2T/xvt93Tq+CO71PgTuKvzBFMAvjjP2sMjpOXdz4urGpLpMMXmTFM82TTOdlX4hFR
         1bEng1dU+EV9j7kezv7s+3lD7JT+lRits8846XtikDiXsNr4fFC+8s3nRLS0mvICz+rA
         bBmw==
X-Gm-Message-State: APuU4Z+G/zg2KqduayWP2vqzTjpa4SpdLX7jECc2NL1lILnoLkv1LLg7
	64BjYMdCrnIRn3db/SrTGCeOfLxQWYqn6gb4qCIjcizdw/MtXsGNSImUPj4Zx8uCtDlENatJKYl
	r/jkrxA==
X-Gm-Gg: AZFdTZczwbF6gOJ27Z0wurZq/K1MHkfZm0T/HchPd4afc/5QQ4p22m/BsaPUY79IB0U
	SfSworTSU2zjwkZhR8nXlwT31gXoZE499KHKKLqLqdSSE2qK3kKBdDfiDE/F3GeV+bKXfsgrOrJ
	YZJsm6dEbFEt1PgC6rkjV4edb5bSjfAJmqZuP/Yit3xEv4/cHL/8DYK3UCbkY/QIfpsg6YkfAJf
	Yjksl17l5QYmC9gYctCiEYSxXM4LVAqaWpkv8k29wivwdVmH+jZhGGrxoecKITnVtfUmhGLfjdg
	di8AgvdrLYm02HPzQ3n7szD3tN7IA0nrrrqwLmM0/fkTm7ODpzENKm6Hx6ifZf12EbKGt/RKgdq
	I3fSUEkSfkg6VX3fLLZH6GbA+NUxujAvzIHgQR6r8nh2ihoZPgYcV8bvcaRX+PigDjnnlbh+0sc
	6nhxZVzdb6QGH3eA+N8EFmAqU1Yizd6fBdTMZl6mF7o0Uxkle7YBdEHvf5zadXE/aVJ2TZv8Rkx
	3yI2+hSipcdz2QC+oGGQ2hUChBfCpp+fApUb4Hnw+yDDRFRiHvPCN97u5UWA5OG5RYaHCYATMER
	27Up7X+XhixoRM5hZdhgXDR91jVsz2DoFkVN+EoMYHbggva8+JgMI+IvhgUvWA9EXIBX27Zq7vL
	43LpG7xHiYP9gV7ut
X-Received: by 2002:a05:600c:6304:b0:4bb:679a:86ee with SMTP id 5b1f17b1804b1-4bc368bd0famr107778205e9.29.1797249800040;
        Mon, 14 Dec 2026 04:03:20 -0800 (PST)
Message-ID: <cff52504-fecb-4e72-b6bd-44b83c720a24@suse.com>
Date: Mon, 14 Dec 2026 13:03:18 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Teddy Astie <teddy.astie@vates.tech>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger.pau@amd.com>
From: Jan Beulich <jbeulich@suse.com>
Subject: [PATCH] x86emul: VPACK{S,U}SDW permit broadcast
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
X-purgate-ID: tlsNG-16d1c6/1797249802-F480577B-C740D290/0/0
X-purgate-type: clean
X-purgate-size: 1472
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Unlike VPACK{S,U}SWB, which don't.

Fixes: 7520e6fc2f06 ("x86emul: support AVX512BW pack insns")
Reported-by: Roger Pau Monné <roger.pau@amd.com>
Signed-off-by: Jan Beulich <jbeulich@suse.com>

--- a/tools/tests/x86_emulator/evex-disp8.c
+++ b/tools/tests/x86_emulator/evex-disp8.c
@@ -377,9 +377,9 @@ static const struct test avx512bw_all[]
     INSN(movdqu16,    f2,   0f, 7f,    vl,    w, vl),
     INSN(pabsb,       66, 0f38, 1c,    vl,    b, vl),
     INSN(pabsw,       66, 0f38, 1d,    vl,    w, vl),
-    INSN(packssdw,    66,   0f, 6b,    vl, d_nb, vl),
+    INSN(packssdw,    66,   0f, 6b,    vl,    d, vl),
     INSN(packsswb,    66,   0f, 63,    vl,    w, vl),
-    INSN(packusdw,    66, 0f38, 2b,    vl, d_nb, vl),
+    INSN(packusdw,    66, 0f38, 2b,    vl,    d, vl),
     INSN(packuswb,    66,   0f, 67,    vl,    w, vl),
     INSN(paddb,       66,   0f, fc,    vl,    b, vl),
     INSN(paddsb,      66,   0f, ec,    vl,    b, vl),
--- a/xen/arch/x86/x86_emulate/x86_emulate.c
+++ b/xen/arch/x86/x86_emulate/x86_emulate.c
@@ -4389,7 +4389,7 @@ x86_emulate(
 
     case X86EMUL_OPC_EVEX_66(0x0f, 0x6b): /* vpackssdw [xyz]mm/mem,[xyz]mm,[xyz]mm{k} */
     case X86EMUL_OPC_EVEX_66(0x0f38, 0x2b): /* vpackusdw [xyz]mm/mem,[xyz]mm,[xyz]mm{k} */
-        generate_exception_if(evex.w || evex.brs, X86_EXC_UD);
+        generate_exception_if(evex.w, X86_EXC_UD);
         fault_suppression = false;
         goto avx512f_no_sae;
 

