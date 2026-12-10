Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21102606A31A
	for <xen-devel@archiver.kernel.org>; Thu, 10 Dec 2026 14:20:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Xgm6YKTo
Received: from list by lists.xenproject.org with outflank-mailman.1521687.1709226 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbf0V-0001J5-Mt; Thu, 10 Dec 2026 14:20:27 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1521687.1709226; Thu, 10 Dec 2026 14:20:27 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbf0V-0001Ix-JF; Thu, 10 Dec 2026 14:20:27 +0000
Received: by outflank-mailman (input) for mailman id 1521687;
 Thu, 10 Dec 2026 14:20:26 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xbf0U-0001Iq-KL
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 14:20:26 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbf0T-008zcD-TY
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 15:20:25 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b1ab520-bab6-0a2a0a5309dd-0a2a45089904-28
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 15:20:25 +0100
Received: from [209.85.128.43] (helo=mail-wm1-f43.google.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b1ab529-f659-0a2a45080019-d155802bb190-3
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 15:20:25 +0100
Received: by mail-wm1-f43.google.com with SMTP id
 5b1f17b1804b1-4bc1e2f1082so5059925e9.3
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 06:20:25 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e028671555sm12666759f8f.25.2026.12.10.06.20.23
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 10 Dec 2026 06:20:24 -0800 (PST)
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
        d=suse.com; s=google; t=1796912425; x=1797517225; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:autocrypt:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Mc2mMZjrXAbyGIhc/CV8KwvIGVp2/CQ7fMFGa7/fKWE=;
        b=Xgm6YKToWoIlFIiQqMlxT2xKR+/wof1wVGbIN2cpqHpq6oWN2crrnJIdRf/qIbdwsA
         YJqjgKVG+7UCHP8foSlH8nPA6YUjBHroioVYbPVCqNr7hsD6Qthin5LFB+G+FTTB8lJw
         DmleTMstm5gJuNonMXJgcUkNtSkUm4O7djMWZWS8Np3JWOthaWSm79LRAy5WsHE/0zLh
         1nMeaO+lEh/R72UxwL9tmhz1Wnh4WI6vWnAOqFzyPwK4YDXYDZ/l3ZtMg2f+BUMHJs01
         fFIijZ3bOkueqANZNsO6lFHwoQXTZKnp8dtbhNyEzf5jkyC8aCphi9kJl+erZBGQ098e
         tJRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912425; x=1797517225;
        h=content-transfer-encoding:content-type:autocrypt:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Mc2mMZjrXAbyGIhc/CV8KwvIGVp2/CQ7fMFGa7/fKWE=;
        b=bTtnfxtIwiTGG7/2/Eb+CDpYmg7bP3iErLvpHnszcNdos3TrVzKSxz/09mYgoen9YH
         6oBLCDDXO0MJmBv+36uVEMdHoaV9EQXDUjXpURekyf77ifN2hB5eKHzl5L+VSpUUTfVI
         GG22iEXO6iLMSVbqKfPAiAGqtcVJbesN3T+8LAT1lgol1YY3irLmInn+qUXX4P29jS46
         l5fZZUBvzdKsB60EYSZyIo7PqHpLRkn78AiXJ7N6sQ+ZT8CQ3D4DNadfWMTP3NquYr1v
         AmDcyPoLAlyc7RbDvaUyhxoBgirDhMA6qc0rkv/UiSVT4VgVGU5cKADb0tOoeqNL6M+p
         9a3g==
X-Gm-Message-State: APuU4Z/G4u4UAJZZWRPRf2iSS1nodDS37RR+a4H8j4RsxrSjQK2eTGKE
	PiJCJ+DtlLJGRcPv5aH61Smqlg2z4eMGTfjnLd7HJFsejl3NMC4aNgh3/3rdImie6w+CgmC1TfA
	OZxRgKA==
X-Gm-Gg: AZFdTZdIwktMJni+54avkQxxotwJcTduur3Is6BEkbMqwMlVMhqRyEUbuYmhItyhnmq
	qQOvx8VAKQ9J3Br8v6FZOfk66Speze9ouwAEha3JejKJBcUhpHLxwjPRcb7vW2jckdqqzeU4z/c
	9Wo5bKaJm5mMiJUEFDQ3RcfSXCdjngS0Z9Jtj9bOr6q8Ij4un89mB4gGR1GEmmEG9/atFJlXxzv
	Aw7KEv7PFZIBO9RX5zsOo6tMl4BbbNW4mLbkZGyY3js5DXBqLsL4uAqdw73y29+efL5VXD26FCu
	tc+0DCICR1IZYtDYSdR6ipcaz01kg2VXz9OHevB7kL4ngITxnvxuGKsvk5eEw8qNkIpYawHp3zG
	4Q4O4GLokJZ0+U2J5iQT/pnojjigvdPTaocr64qjCna1w629gRYVUgwzYfORh3krvtwfJDkbkZK
	pA3fSD9S4JGnlIMQBTAT+dAdrx1eKmfQmtKp/FQ8BtuEtF5hiOjxHsO2VQLKAf7gOsluHYe3ybN
	R4ZwYU6adB/aFm4o6bfDSOnxZ97kqsuEbo5jMiEV2Cx5s05Hd2IDSIzVfHRsc1Q7DGzU2Cll+Fw
	gseyYU3ehzw/2hJLIZpKN/UfKANLlsd+pVtMof954mSbyLV3PclpgHvaII0v97O2W/Ob0SUPZ37
	7Xp63EvEtnqB1OwpHMA==
X-Received: by 2002:a05:600c:83c3:b0:4bc:22df:90b4 with SMTP id 5b1f17b1804b1-4bc22df928bmr25610625e9.20.1796912424702;
        Thu, 10 Dec 2026 06:20:24 -0800 (PST)
Message-ID: <84a48526-4943-4f0f-a7e9-c8345c0356fd@suse.com>
Date: Thu, 10 Dec 2026 15:20:23 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Teddy Astie <teddy.astie@vates.tech>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger.pau@amd.com>
From: Jan Beulich <jbeulich@suse.com>
Subject: [PATCH] x86emul: ARPL register form doesn't access (write) memory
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
X-purgate-ID: tlsNG-c1860d/1796912425-CD74B87B-5B3B02D2/0/0
X-purgate-type: clean
X-purgate-size: 1501
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

We would have noticed this far earlier if only predicates.c:legacy[]'s
entry had indicated to also test the register form. Adjust its neighbour
(MOVSXD) as well.

Fixes: e28d13eeb65c ("x86emul: address x86_insn_is_mem_{access,write}() omissions")
Fixes: 3351acaee706 ("x86emul: also test decoding and mem access / write logic")
Reported-by: Roger Pau Monné <roger.pau@amd.com>
Signed-off-by: Jan Beulich <jbeulich@suse.com>

--- a/tools/tests/x86_emulator/predicates.c
+++ b/tools/tests/x86_emulator/predicates.c
@@ -116,8 +116,8 @@ static const struct {
     { { 0x60 }, { 1, 0 }, F, W }, /* pusha */
     { { 0x61 }, { 1, 0 }, F, R }, /* popa */
     { { 0x62 }, { 2, 0 }, F, R }, /* bound */
-    { { 0x63 }, { 2, 0 }, F, W }, /* arpl */
-    { { 0x63 }, { 0, 2 }, F, R }, /* movsxd */
+    { { 0x63 }, { 2, 0 }, T, W }, /* arpl */
+    { { 0x63 }, { 0, 2 }, T, R }, /* movsxd */
     { { 0x68 }, { 5, 5 }, F, W }, /* push */
     { { 0x69 }, { 6, 6 }, T, R }, /* imul */
     { { 0x6a }, { 2, 2 }, F, W }, /* push */
--- a/xen/arch/x86/x86_emulate/util.c
+++ b/xen/arch/x86/x86_emulate/util.c
@@ -134,7 +134,7 @@ bool cf_check x86_insn_is_mem_write(cons
         switch ( ctxt->opcode )
         {
         case 0x63:                         /* ARPL */
-            return !mode_64bit();
+            return !mode_64bit() && s->modrm_mod != 3;
 
         case X86EMUL_OPC_66(0x0f38, 0xf8): /* MOVDIR64B */
         case X86EMUL_OPC_F2(0x0f38, 0xf8): /* ENQCMD */

