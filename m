Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A72D606A680
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 11:33:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=AZ/kuO6T
Received: from list by lists.xenproject.org with outflank-mailman.1529904.1712687 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd4Iq-0001GG-SJ; Mon, 14 Dec 2026 11:33:12 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1529904.1712687; Mon, 14 Dec 2026 11:33:12 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd4Iq-0001G9-Ol; Mon, 14 Dec 2026 11:33:12 +0000
Received: by outflank-mailman (input) for mailman id 1529904;
 Mon, 14 Dec 2026 11:33:12 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xd4Iq-0001G1-Dv
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 11:33:12 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xd4Ip-00En2w-Q4
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 12:33:11 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b1fd3e3-e002-0a2a0a5209dd-0a2a4504ceea-42
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 12:33:11 +0100
Received: from [209.85.128.45] (helo=mail-wm1-f45.google.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b1fd3f3-b57f-0a2a45040019-d155802de546-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 12:33:07 +0100
Received: by mail-wm1-f45.google.com with SMTP id
 5b1f17b1804b1-4bd8159a322so7425075e9.1
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 03:33:07 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc2a7acc02sm261156295e9.14.2026.12.14.03.33.06
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 14 Dec 2026 03:33:06 -0800 (PST)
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
        d=suse.com; s=google; t=1797247987; x=1797852787; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:autocrypt:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=y6ygSLDZ6TrlC2iCoO4ecX39QYSklSQmsf80u9BhrBY=;
        b=AZ/kuO6TYoMQ21Kvkq4rNKFTJL9jwcCN2E2nCionlagO0Vu9yxwZpwmfmo6c+HDgs5
         TwtV3BGOmMLhb4eYRXZfywMiVIeAfeuMtP8TBOqpqb+WHjEeryxY758ix064ItfJk5pb
         B5MKy8SxnSl8iBwtcBGUAzxp0mksVintOXVZ8vV4Gdf0NTxsfArkb/3Et+nN3ZKqY8g/
         c/DRGcg9WufY/IfDPWfjEiSTfvIs9shHbkECnJZj5g1htkBZrpuZ4DzW9Ii2j/Ea0Wd/
         lixy48TQZ0X62OJ7NjTTzRsyDvFVypbycI7ziF1rOMTV0xl1agtNOFmCi/CUA+/LQTLV
         clBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797247987; x=1797852787;
        h=content-transfer-encoding:content-type:autocrypt:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y6ygSLDZ6TrlC2iCoO4ecX39QYSklSQmsf80u9BhrBY=;
        b=tYeTj9FD3anSuwDTZ8/rzcQWuchlkZAnB1BC0HoHekwjhDNojVI94oyRI4UtXabEv1
         S8Aet91klTrlPa55D8b8XbZPGL+dlX/hH0+Bgj6xlK/7HIUeClYSe/+jqXtVAh61aY31
         rvqiarViQcboqFO+M9vj1/9hVRNlDshUeXDw/e+e7Y+jgWdUiN2elYV/ydhwZcGr3+k1
         vAzWeUvL6rm7Vpb9dXxXoa2eIO8AyVS4wVlEC7IQAHOdiNatUvxV0HxJGlqv2cZivF2c
         T+0pHxfOG7S0uBdgEkH+eryjMYThRrRqhP880Iul9kce9RmvZFLpAuxZ+mNTtvsVu/QE
         WTcg==
X-Gm-Message-State: APuU4Z+BmAY64FJOJaBKl7B/rHa5U7mrEjk38R1OMHW/jliGdmHU0AUz
	m3zCEAo9q8wm3lLQKN7DhJYmVYwA18WgY/2OtIOoly/sOQhkkHsU1LqlJF9sAWFgJuMCNYmexyb
	gmHHB5Q==
X-Gm-Gg: AZFdTZfFgPx2zPYvyuPNa0TMHFbbjSOwubOK72L6Ueernw4co0aoIwWKHn8vcHpM8jB
	HvE0L9y7OlNZ7sRTuY2Av0MsaPkSMfUS3dtQ9xamx48dL/vFAOR9HGViClsWts2D5ApKBBA2pXt
	qMuOfohd1paVNf+Ko0PIbIo6J61mb6IdRljekfH/w71XKHmkWKNhlDF0v6mCQGNWtwhWUkRPWJ2
	OQR6iJNA0cOvhLugeQAHir+KGwcseMq1cmxcGXXElhfa3VT6Hj5PbwjFRP4/6gMs721i7ll/3Az
	qtJbvUptJ7BM/U+wL1gYLQ2LGisFysIUcnIMeJ5xyhrq6IlYSBqlZ8QodT1epQ2egEWjjO7kPR3
	5G0BnotbAT5E64/MIapMXusRHGDQf3vKV5gVHsDeVtsue3N3tVyEiWCKbb+k30Cyg05+BLmxkuH
	Bl0FXsOG1dvj9rOM7s6XSCAC2LnlcV7CSqMNe4oVHRRgEs0tyQDMMU4FMYSzPPbNtJwAFexWql4
	HigBC+DY4SmdDuTr4ybcZKamwVn4qOfx7xfxCSKk6I5EfU1mOPMiuV9JMXN1Ka+nh+caRY86nhm
	GJvS/bK0Wry7KeGDqc6fJXb3kasQ5fGRlR6AnO43hz45HknLj0+hOOu1SQ4kmMv3bGFEhMdw/X+
	I6Z3w0tpmYtq7QKIWyg==
X-Received: by 2002:a05:600c:3b82:b0:4bd:7f34:68a6 with SMTP id 5b1f17b1804b1-4bd7f3469eamr73180115e9.22.1797247986650;
        Mon, 14 Dec 2026 03:33:06 -0800 (PST)
Message-ID: <c9c243a3-6dd0-4b2a-922c-9de8184394ac@suse.com>
Date: Mon, 14 Dec 2026 12:33:05 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Teddy Astie <teddy.astie@vates.tech>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger.pau@amd.com>
From: Jan Beulich <jbeulich@suse.com>
Subject: [PATCH] x86emul: don't reject prefixed forms of 0F 18 /r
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
X-purgate-ID: tlsNG-ebf023/1797247987-C38C1B50-2C5EA8AC/0/0
X-purgate-type: clean
X-purgate-size: 746
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

PREFETCH and Grp16 are documented as ignoring 66, F3, and F2 prefixes.
Hence including them in decode_twobyte()'s opcode ranges having these
prefixes ORed into the canonical representation was an off-by-1 mistake.

Fixes: ab082ffa87 ("x86emul: generate and make use of a canonical opcode representation")
Reported-by: Teddy Astie <teddy.astie@vates.tech>
Signed-off-by: Jan Beulich <jbeulich@suse.com>

--- a/xen/arch/x86/x86_emulate/decode.c
+++ b/xen/arch/x86/x86_emulate/decode.c
@@ -779,7 +779,7 @@ decode_twobyte(struct x86_emulate_state
             break;
         }
         /* fall through */
-    case 0x10 ... 0x18:
+    case 0x10 ... 0x17:
     case 0x28 ... 0x2f:
     case 0x50 ... 0x6d:
     case 0x6f ... 0x77:

