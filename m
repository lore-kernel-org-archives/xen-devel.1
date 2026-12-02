Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D699C606A31A
	for <xen-devel@archiver.kernel.org>; Wed,  2 Dec 2026 14:31:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Ba+VIXbg
Received: from list by lists.xenproject.org with outflank-mailman.1510607.1703306 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYlN5-0003Yq-Kz; Wed, 02 Dec 2026 14:31:47 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1510607.1703306; Wed, 02 Dec 2026 14:31:47 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYlN5-0003Yj-Hz; Wed, 02 Dec 2026 14:31:47 +0000
Received: by outflank-mailman (input) for mailman id 1510607;
 Wed, 02 Dec 2026 14:31:46 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xYlN4-0003XQ-QR
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 14:31:46 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYlN4-00GPE2-6d
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 15:31:46 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b102bcb-e002-0a2a0a5209dd-0a2a450abebe-18
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 15:31:46 +0100
Received: from [209.85.221.42] (helo=mail-wr1-f42.google.com)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b102bd2-f2d2-0a2a450a0019-d155dd2ae0c9-3
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 15:31:46 +0100
Received: by mail-wr1-f42.google.com with SMTP id
 ffacd0b85a97d-4aa5833c263so12559799f8f.2
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 06:31:46 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6a67fe48sm71636335f8f.23.2026.12.02.06.31.45
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 02 Dec 2026 06:31:45 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=google header.d=suse.com header.i="@suse.com" header.h="Content-Transfer-Encoding:Content-Type:In-Reply-To:Autocrypt:Content-Language:References:Cc:To:From:Subject:User-Agent:MIME-Version:Date:Message-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796221905; x=1796826705; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt
         :content-language:references:cc:to:from:subject:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YUkIX9NF1/hPymO9bn/FPgnRGnO4mmeBzdTBH65UOPU=;
        b=Ba+VIXbghopzVl1W+7dqoTOibrP/IOym41uKaoeCvCp6753tgg187kKSqnWL26smd7
         u/t2JpRkZfcWgX/CBeqQUSP7mC6Rnpk4la+NoaDm4Pxq0I1aJ351Uavsooa1hX5DhpP6
         PP9wTEsCwuX3uqXHr0rWeB6OPCjKj200czsx9rKEN0Bm9Ax8KMe3SEhrY8qdv65AIGw+
         YEH/gtF5VtN/Y8irFOVICDKnUJ6HFdzxnX9XABak7qOnrEGP3C3evmIBdWKRek9P7DOL
         0/TmMvd9iAkanLLfEgC+Pqjddlc1AhJl2A6I/jPBg0CLFkH1B21OrXeXB8M9Lth1OCpb
         G+LA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796221905; x=1796826705;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt
         :content-language:references:cc:to:from:subject:user-agent
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YUkIX9NF1/hPymO9bn/FPgnRGnO4mmeBzdTBH65UOPU=;
        b=rqhBFJEZlXYS0h38ePxIYdqpXXevaRiNtcN0ZOSFVpBLdHmphw1McPLNoJvqZ4qJWh
         98lZKPisBELiCQkgJU5MKbspxN3LL3fL3Z3sHFZchsrS98zgz2WImg8w3PNiSklIT/Bm
         lxpn/rBgXPIq6Ct7JsPhrZ29ATBu40z2T6XXk9DnvBMWRl9Ue5h05oc4DhnFBhbn6drR
         zbikUYbxeIMwzFYNZPLAS1DedCJm5fmCkeHgNYR5ZzP4njl3d16lD6iL4lYv4N3C3UGh
         RKHRV4f+S4GckFvlDZbgGfIrM96i5MKJk44SLquK8JEMKrgNugeDvi2FveptNvDb5SFa
         kfog==
X-Gm-Message-State: APuU4Z+D353/oP9M4NLPXWtaKUJQTy6TloTc4QB3zWbSHhGuWIuOHdrM
	KqsYqWT27Px3xC+YraZHqeZQxkkpzao8hKGlQVlnUwK57qC4pu98s4Bmx01Uec1qaxNkjT5qQSJ
	Ksg55bA==
X-Gm-Gg: AZFdTZdImSqnVb+LqXmvnU8Gx0jDifeMpB3htk5LFZj6OuawbeCwSlmNkbTRhvkhSsW
	dyvlogoXt98xIIQyfrGcgnUOdt7qcfZTR7ijsAFt+2m+cOJtkBoQTSAm+fORIiO34cwP51nYQV/
	ewdM6rVabfgC34ZlePZFkb8oGUtkyuL5hSIWuKK9aPUKIuvAcOfkYQby8pIHMx0hPsYrHZ6C25B
	VO1qPNvE8vBvXz86l2euGpZDNEweUySG2jUVOipJImZeCiPmO4wtAanQ32bGZ3JlIu6wEIrrPWX
	NFNDUJmHjGStXM1zBSiGjDryCaO5laXClZfFPV3jww2nwqMthOOrkVVIzdonmGGSuvfc0WrUzdM
	l0psoFp1PJA42ZgVNvnZ4p3V+gk4ApQ6bIe5ycNTWwVKm/PazzvMRRQ94OjzepjZl9eOs6CZ7FH
	aKBI3PC3H2mpbf5I1aL/SsvzoZSIMiuwxIpvWhYWDazZB58YV2DF7mWvYJiq4MYZzWiaJwNmrjA
	/RITjImzqFoHdNyB+P+JJ+JE/e/E05coFchFeKch0R3ibW36f+vE+s7XDP2JykflEfg7sfVSTq9
	l48FtqF1tAosdvpSForpu8ZoDaskCS7ezcnG6y+xgK3Hvv7bLc6mVkCPP8uPlQfH+2iINovK3QG
	1wTXNA+MckOpxkCuV
X-Received: by 2002:a05:6000:491a:b0:4ac:37ff:140b with SMTP id ffacd0b85a97d-4ac37ff143amr73864219f8f.25.1796221905624;
        Wed, 02 Dec 2026 06:31:45 -0800 (PST)
Message-ID: <db8fc45d-9d62-4421-a7b1-d23508867d2e@suse.com>
Date: Wed, 2 Dec 2026 15:31:44 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: [PATCH 1/2] brk: short-circuit secondary calls to brk_cease()
From: Jan Beulich <jbeulich@suse.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>, Julien Grall <julien@xen.org>,
 Stefano Stabellini <sstabellini@kernel.org>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger@xenproject.org>
References: <90f9ce82-3477-4882-b1f2-550f27e4e3d7@suse.com>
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
In-Reply-To: <90f9ce82-3477-4882-b1f2-550f27e4e3d7@suse.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-4011c0/1796221906-4B2D8CFC-56835797/0/0
X-purgate-type: clean
X-purgate-size: 666
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

See the code comment being added.

Fixes: 18b2e1fc6e ("x86/EFI: replace ebmalloc()")
Reported-by: Andrew Cooper <andrew.cooper3@citrix.com>
Signed-off-by: Jan Beulich <jbeulich@suse.com>

--- a/xen/common/brk.c
+++ b/xen/common/brk.c
@@ -55,6 +55,13 @@ void *__init brk_alloc(size_t size)
 
 void __init brk_cease(void)
 {
+    /*
+     * Per-arch code may have further adjusted brk_end (e.g. for alignment).
+     * Bail if we're called a 2nd time (in particular from brk_free_unused()).
+     */
+    if ( brk_end )
+        return;
+
     allocated = ROUNDUP(allocated, PAGE_SIZE);
 
     brk_end = (unsigned long)__brk_start + allocated;


