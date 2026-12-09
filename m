Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C01B606A31D
	for <xen-devel@archiver.kernel.org>; Wed,  9 Dec 2026 07:16:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=WrIcmIrt
Received: from list by lists.xenproject.org with outflank-mailman.1519011.1707517 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbBuh-0003hZ-Lx; Wed, 09 Dec 2026 07:16:31 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1519011.1707517; Wed, 09 Dec 2026 07:16:31 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbBuh-0003hQ-FV; Wed, 09 Dec 2026 07:16:31 +0000
Received: by outflank-mailman (input) for mailman id 1519011;
 Wed, 09 Dec 2026 07:16:30 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xbBug-0003hK-I9
 for xen-devel@lists.xenproject.org; Wed, 09 Dec 2026 07:16:30 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbBuf-003omx-V8
 for xen-devel@lists.xenproject.org; Wed, 09 Dec 2026 08:16:29 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b190045-bab6-0a2a0a5309dd-0a2a4506c982-30
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 08:16:29 +0100
Received: from [209.85.128.46] (helo=mail-wm1-f46.google.com)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b19004d-195a-0a2a45060019-d155802eb8dc-3
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 08:16:29 +0100
Received: by mail-wm1-f46.google.com with SMTP id
 5b1f17b1804b1-4a5177d78c7so4471305e9.2
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 23:16:29 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e02a3380fdsm4189246f8f.55.2026.12.08.23.16.28
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 08 Dec 2026 23:16:29 -0800 (PST)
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
        d=suse.com; s=google; t=1796800589; x=1797405389; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:autocrypt:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8MViGEc61u9Q/eHNGX5vNMZ3HMB0HBKkTN1kDwAMvz0=;
        b=WrIcmIrtLBArisOMdU8H7UAfPr8bqGdYgwpwEvS0hK49aTIpFhLFzlncVsd9cVEMqU
         eDRc8lRvpwhErOoQ8caKCrsATnOcH4I2c4mV6mlfVVXwS2iIUA24N1tAr58PXUDj4I8I
         3piCwdoP5Tkf4tHVoM0QBCW6k4dMhblKvceVyZUrrysOmQe5ZOVfoG2vu6ql4Ze8wmEz
         N4Vz+ppfPRkhQwe3LqV2NL3pivHnNzs/iNQmKe1fepTHv77u4+zVBk69SrJ1QweTaKwT
         MRlQcmVehltPXzVAbCZxAZz/FzQ8Z3qqXfkyF0HAxY7sWqSHOFM4n0KEQfJXSd87YlRX
         5OIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796800589; x=1797405389;
        h=content-transfer-encoding:content-type:autocrypt:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8MViGEc61u9Q/eHNGX5vNMZ3HMB0HBKkTN1kDwAMvz0=;
        b=GypgYWp5YnzQFFykeUTpb40RJKhMVCa9azgEpPAIyFFEVNA3+6NQBTFG5thpTMV4B3
         WrAqDHY0nS5EVcpDmtcubqBfX1XfCIuyYbNZ10JMDLAwH/MV9J1kXrup4oKXmzTi1pEp
         8Wu7nncdgSQ8QNZKYAsNl92Qy0TuPklzI6jIyHnPKICJja39QSNn+2npryF2DqAsDSw9
         sgJN9dD+CO7aBzDIFX3naOVRfDGa6liizck5jssSB3oI/4kGX6JBfP7XVgvqCJvg3J0w
         5RLNMom++CGnzkXLbMyCj5LY911mItp+cp97LndO08zw/L1t2BiiYc5DcyA5waH7k9eg
         ESSg==
X-Gm-Message-State: APuU4Z/G3l4gunmgmEuwQYRnb1PiCsMryjfDj8jkSqwDQozYFomy6b+M
	nCEEcn8OIdzi2bdHf8D32EaFxEG8PKPxpw8tfXU4u/XUuRBuulmjitvSXOHHTzeTKbnToNB4Ji8
	MuWxa5A==
X-Gm-Gg: AZFdTZc4IMaHXbVHR3C3IbNbGXkevHo7khEKEQuqofOl6IRoClGVNQKS0GciHk/TX0b
	jej+DFHsuTszNb1NGSkv/S50wyBj1oJcCbmw2K/HSnplSnfwy8ckqN7GL/3ckAVM26QCTN6DIlU
	OB4jtkvgPNH/GGvhm1vB56HH62FiWntCKHsCZPO3tPEP5mDtk6p8nUXVI/jZ0UqTv3FSXiFDaLB
	Asryr1NE3Hj52pq1nW0nJzYjo9h/EMiTX95tSpudSp21ksEZax/B7ihL3l+Xn9kmEASIrEV9Nwf
	lyuXPWSRPfa5RN4qtlP03w9Jn1pWPP8ON6LIl+39lAfA/1GVN89aQDqeMT70DGpHeyufCCOK9M/
	mK0AKEqaJDHF/Z0zCKUkLlpFTYyXUs/jN551GR+HqhQEiGBR58AqwDGDPycu71X3B17KCm5jhtB
	5yesD2Qwtqzb4WFsde8NcrMrezlawFobQvCHVOaIjTZm79UlKA+0VWmi3zgelbZJ8OJPZQX9HcA
	ZIzKEfpof6iBcapfCecX2Nz6ZQoBsvF9kvC/Uff/n8RWY20Q+iVUvs+ylRVMHMJFzdAKHuAP66V
	CRTClLAyztmhpQV+6jVMdIZPLcsKL3h6ICYg9hO35rGfDDcrYpTkzNQCiIzlNa32UAgzHkW92F7
	CmLjFIMHwi5AXk+8=
X-Received: by 2002:a05:600c:8116:b0:4bb:e5d9:d50 with SMTP id 5b1f17b1804b1-4bc0ed39842mr33959465e9.27.1796800589359;
        Tue, 08 Dec 2026 23:16:29 -0800 (PST)
Message-ID: <e8e80d3c-add0-4d94-bb09-e7238842b76f@suse.com>
Date: Wed, 9 Dec 2026 08:16:28 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Teddy Astie <teddy.astie@vates.tech>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger.pau@amd.com>
From: Jan Beulich <jbeulich@suse.com>
Subject: [PATCH] x86emul: make RDRAND/RDSEED actually write their destination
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
X-purgate-ID: tlsNG-16d1c6/1796800589-F70C777B-48040ECF/0/0
X-purgate-type: clean
X-purgate-size: 1161
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With the decode_twobyte[] entry having ImplicitOps, s->ea.bytes will
remain zero. Fill dst.bytes from s->op_bytes.

Fixes: a8fe4ec532 ("x86emul: support RDRAND/RDSEED")
Reported-by: Roger Pau Monné <roger.pau@amd.com>
OSS-Scanner-ID: ANT-2026-TKTEZZ9F
Signed-off-by: Jan Beulich <jbeulich@suse.com>

--- a/xen/arch/x86/x86_emulate/0fc7.c
+++ b/xen/arch/x86/x86_emulate/0fc7.c
@@ -35,7 +35,7 @@ int x86emul_0fc7(struct x86_emulate_stat
             generate_exception_if(s->vex.pfx >= vex_f3, X86_EXC_UD);
             vcpu_must_have(rdrand);
             *dst = s->ea;
-            switch ( s->op_bytes )
+            switch ( dst->bytes = s->op_bytes )
             {
             case 2:
                 asm ( "rdrand %w0" ASM_FLAG_OUT(, "; setc %1")
@@ -77,7 +77,7 @@ int x86emul_0fc7(struct x86_emulate_stat
             generate_exception_if(s->vex.pfx >= vex_f3, X86_EXC_UD);
             vcpu_must_have(rdseed);
             *dst = s->ea;
-            switch ( s->op_bytes )
+            switch ( dst->bytes = s->op_bytes )
             {
             case 2:
                 asm ( "rdseed %w0" ASM_FLAG_OUT(, "; setc %1")

