Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38A02606A31D
	for <xen-devel@archiver.kernel.org>; Wed,  9 Dec 2026 07:18:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=QRZ74IeX
Received: from list by lists.xenproject.org with outflank-mailman.1519018.1707526 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbBwB-0004HZ-W3; Wed, 09 Dec 2026 07:18:04 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1519018.1707526; Wed, 09 Dec 2026 07:18:03 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbBwB-0004HR-Qj; Wed, 09 Dec 2026 07:18:03 +0000
Received: by outflank-mailman (input) for mailman id 1519018;
 Wed, 09 Dec 2026 07:18:02 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xbBwA-0004HL-7r
 for xen-devel@lists.xenproject.org; Wed, 09 Dec 2026 07:18:02 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbBw9-007twX-Kz
 for xen-devel@lists.xenproject.org; Wed, 09 Dec 2026 08:18:01 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b190099-e002-0a2a0a5209dd-0a2a4505db86-40
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 08:18:01 +0100
Received: from [209.85.221.51] (helo=mail-wr1-f51.google.com)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b1900a9-4cb1-0a2a45050019-d155dd33d540-3
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 08:18:01 +0100
Received: by mail-wr1-f51.google.com with SMTP id
 ffacd0b85a97d-48e47347279so216375f8f.1
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 23:18:01 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e023ca6c20sm4647824f8f.6.2026.12.08.23.18.00
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 08 Dec 2026 23:18:00 -0800 (PST)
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
        d=suse.com; s=google; t=1796800681; x=1797405481; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:autocrypt:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/a3XzHXu1CtaPCp6YNw147ls/TP/IhtSW8iL2WkbhM0=;
        b=QRZ74IeXefE1t8F3nAFJJlbDSux23y0T9oQijaeAfErc1CfJXh+WTWwxMYevc6Qs3O
         6B+oQCkcCmzq1hiFIvJO9QdH2CR/gg4hd/qLstlT++VHIShhJJ1FFLgx8evac+/SGtTg
         UwWMas5RqxmgPNki32fh4Xp93a2J/ZXqRn95Ht0CdLKdhtC+Cg0pr/DsiKyS83KB1lGD
         HC+mT5RuAqq1LMnbcuB1gvES0mYgLUZ2Uq42r+Y4v4ym2Fte8L56MXbjxvUxFoDOOoTt
         ffvl8dHSdexngaDWDTm+5wUjMBvgzZo2zMGD83RsK0OWJ6wts+s2az4HyRxzeoOqg0mK
         aDIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796800681; x=1797405481;
        h=content-transfer-encoding:content-type:autocrypt:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/a3XzHXu1CtaPCp6YNw147ls/TP/IhtSW8iL2WkbhM0=;
        b=p7frjr56O/KXXaLaDmh83nUXMpg7TAWzMovaqofl3w2NEeRg3BcLOKK4M5P4504uaN
         Rrxp8DLJmx03PD+CRCxYMCfiJ2Em1tksS6X1luH0S9BEYkEiJD1RCyAEuODhRoCyfwoA
         oMJzYsjm2Gn6mZIegPAWA6G8ki8plKK5XIksRvf21j7zqh3Ii4MCixTlwrcXid2Abysw
         cbU7Paa1Y2DwSl3ZTfoCvbHdroIzJDhczfuKZOeL2LVpgMZ0oAHwmlipgzwUidEkqiZP
         g4nnHzWNwB5p9mbIXDXvX7gzHgOKwhfmk88IcGFQa3DP+W1GdY/g/6PI6l+uPNDFL+rT
         P4Mg==
X-Gm-Message-State: AB4q+uFh2AFKNp2GFq1s6tKlDLyJcSo6ODO9kFy4ErWPBZO8MwwBIl4Y
	n0YXZJD4C2XbejUG3RZp7eQ9PngVEF+PGzozUMRcGItHqX5Wjxy4xfr0xD+IgxkOtu73b/Jb5i/
	mwokMdg==
X-Gm-Gg: AZFdTZffKnKFkxhS1ttcZVMIHG/wXkxpCtN8jn1T4F9QuCrXV5MkzdjpgWidf+QJhMt
	F3M9IEGaos/MO2WqGpL9SDAFQxTkgl7urmWblNdAEg50pFWs/KCY8LPrFRTueDYx2ezILm8fYhp
	WqxOHmUq11Stg02addMY/K4Ku91GJdD/wHi6rqpTnKc1EbLEbBP0mmZ+eDmabAmyvVIWSvkUlCf
	aeHcI7xfv7WH+ttMq6gxSlClFEMI9dn0V5Mtr3dZuCPzTceZbmeJZHyBtaB2Sw/idIga3Nwl6Lo
	7UuTD35zTNhh/f6Y0nSrc7/AaouKojCKQK7gXV9FSvFcvM9zQAk2d0NBHWI3MXqpP742S3oFyV2
	CBxwIAmTfbtj2FQRWfGDT5NAqu4SBP0UUB+VOqByf7560H480ZOImpt7FMnuEvO2fCWheuVCFPp
	Amo3VAJSFepwuh90Ns09l2Ou63twyLHLulVrbJAoYmlo4Ej/r5JvOEXCEvr2oSkgKoPrtWNfwPZ
	vHEcBS980ChRM3LVbGNK327DHfHJudTpkR6oENmPdFg+N7xH6+KkRr0ZyKf66mKVuBU5Z9HmFyR
	T5qF8/+y5W/qjhH5Moq7tFKKXTsru4ZCL3tAyWRrT9mEizaNsgiln2hXHV7eIjyX00OcDCQp6Wn
	/y63iTePWR89rY5T1
X-Received: by 2002:a05:6000:4312:b0:4b8:6c3e:95e9 with SMTP id ffacd0b85a97d-4e04793ae56mr3252795f8f.28.1796800680955;
        Tue, 08 Dec 2026 23:18:00 -0800 (PST)
Message-ID: <1c36d390-1f1f-4789-932f-4da20702dc52@suse.com>
Date: Wed, 9 Dec 2026 08:18:00 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Teddy Astie <teddy.astie@vates.tech>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger.pau@amd.com>
From: Jan Beulich <jbeulich@suse.com>
Subject: [PATCH] x86emul: VPBROADCAST from GPR has no GPR destination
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
X-purgate-ID: tlsNG-c201ff/1796800681-F70B22A1-ED7D591E/0/0
X-purgate-type: clean
X-purgate-size: 850
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The ext0f38_table[] entries use simd_none to have source operands handled
by generic code. This, however, implies a GPR destination then as well.
Override that to DstImplicit, thus suppressing the writeback to an
unrelated GPR.

Fixes: a6201de76c97 ("x86emul: support AVX512{F,BW,DQ} integer broadcast insns")
Reported-by: Roger Pau Monné <roger.pau@amd.com>
Signed-off-by: Jan Beulich <jbeulich@suse.com>

--- a/xen/arch/x86/x86_emulate/decode.c
+++ b/xen/arch/x86/x86_emulate/decode.c
@@ -939,6 +939,7 @@ decode_0f38(struct x86_emulate_state *s,
     case X86EMUL_OPC_EVEX_66(0, 0x7a): /* vpbroadcastb */
     case X86EMUL_OPC_EVEX_66(0, 0x7b): /* vpbroadcastw */
     case X86EMUL_OPC_EVEX_66(0, 0x7c): /* vpbroadcast{d,q} */
+        s->desc = DstImplicit | SrcMem | Mov;
         break;
 
     case 0xf0: /* movbe / crc32 */

