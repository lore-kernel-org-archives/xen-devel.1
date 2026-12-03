Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D557E606A322
	for <xen-devel@archiver.kernel.org>; Thu,  3 Dec 2026 13:49:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=U0tRBRQ3
Received: from list by lists.xenproject.org with outflank-mailman.1512495.1704576 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZ7BZ-0007Pd-Gs; Thu, 03 Dec 2026 13:49:21 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1512495.1704576; Thu, 03 Dec 2026 13:49:21 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZ7BZ-0007PW-DZ; Thu, 03 Dec 2026 13:49:21 +0000
Received: by outflank-mailman (input) for mailman id 1512495;
 Thu, 03 Dec 2026 13:49:20 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xZ7BY-0007PO-LK
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 13:49:20 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZ7BY-00Ezo9-1c
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 14:49:20 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b117359-8faa-0a2a0a5109dd-0a2a45069994-12
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 14:49:19 +0100
Received: from [209.85.221.42] (helo=mail-wr1-f42.google.com)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b11735f-195a-0a2a45060019-d155dd2ae4f3-3
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 14:49:19 +0100
Received: by mail-wr1-f42.google.com with SMTP id
 ffacd0b85a97d-4a34ffd3e39so7924857f8f.0
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 05:49:19 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ceb834dfc5sm6108451f8f.40.2026.12.03.05.49.18
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 03 Dec 2026 05:49:18 -0800 (PST)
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
        d=suse.com; s=google; t=1796305759; x=1796910559; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:autocrypt:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vPK1+/Lt1WGT+f6CX38TOmpzKZuoIngioQUtW/UZTCM=;
        b=U0tRBRQ3W9eO9ECObCEDBlhI2WghBQdGqK+gUnum5hiV6HUiaIhxzci+LgliXOw4hB
         EmyQA63jgHozIKlVARwinJX2AqXW8LCX1C2Mt8Nwqqr9pU8iRJSZlxhmuEujwlvi2FoO
         CdgSbq/+W16PiuS2363ReRM+1BtkgchVDW+yly4UygWzLv+1c6MT/HFYaS6zvwL+OQHX
         /9gGNrPWHDaqV8ZfF1wBNKgn0Koj6wisCO5dPAkUvzqiwSHB48bZ5WYGVT4cxj/xmMVf
         h5DreFNkvK618LM+RhYnAZWbtOswbSyRbJ5FnQO+wNj1WPrQ2RbDzsisCo94hAF6h/Ch
         Gj/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796305759; x=1796910559;
        h=content-transfer-encoding:content-type:autocrypt:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vPK1+/Lt1WGT+f6CX38TOmpzKZuoIngioQUtW/UZTCM=;
        b=RpAdEJ3AnnCDL+ei1/TMhOjSzJeWn1KMFJThOxL7xyhqDiH0Z6VD+RW37beNxSaMjV
         26iuRLeqLXxbfl/sfKoUdNpWwtomCgXxDCUdYQiuGW45zKv/rRHVTu/NA/k64UYvPS/4
         5HU6a91J25pefWj8dW+i+PqOsBpcJBq499maJIevlxpz1qOBj/+7A58jSKIPssdrCj9e
         CQprY86Jz3q+YI/MsdU1HHgDeku9CZHFIIfqo0GfGcJcdr8xkOaaU1LcHFtDgUi4vqXR
         +E9+0rRVqR5HQ1gR36OMEvh5NmYPX5NirUQo1amc5PyLK0BMCRG30SQvmrFaIFiCZ+rK
         f8GQ==
X-Gm-Message-State: APuU4Z9nLstoQcdyrOVmaASAYtzjk0pIKLdlKII8YEsMVlXjnUJDh1ON
	KAG649eHMyi5S5R9cTF16mZrWpBFr0cNcu1Jggoa3aZ9+qfkT8QGLgntoRt8cpjXLhbQIksHlI7
	1ZkntmA==
X-Gm-Gg: AZFdTZf+bZOA2GpFrLfELk3TctsCnb+n72QXM5+d830RG3rfSYSB1g6lR62dNy5S9Tf
	UAPQqXxnAAYqLRiaqJiwkq9usK8J6NsUBf6oE964YvuFl1WV6obbPGJxv7Yd4/MAE4zzCSuwX2j
	wohxvlMQd/T1cAbjuC0/pn888pQaccwJxSLHuE91YBCFwsmLiTFs+pDxJOtbD5Ar7XPyzaVM3xr
	M2a/o27Wqoa6q+ygrBdPmHtXbASlqpoh9bfkLqq0o1MvVUx8yT++gDDF/giH9qtmlgWFFqnhTTn
	HUtYCf6fLgVOZFwdg4rcxO6mA7JWyQQgUw6/yoXziR0+e9cKNOurxMi0r7oGpKv6R/A8nIIRVwD
	IWmSzFtxhxVkyYqmN1DmKIh3OpaffvLPSY9oYzkj2wVyoDRrSVvO0puQ+k6z9JkgHRgIHj1iC7V
	MILXwFZjsRUqZIB/8me6qySfJmN/bV9iNm/eq7vYDlTjip+ZufGRxOPDYUNsP4+k0BNvS0iFXdY
	uaqvThWVX0rimZiXOgAstNZ9B+TKDWP3J/d5iYBT4NtvIDkkdRUK39gIls6QmxPwAUPIEDpbo8p
	WliJTluyY8c3oNIMpbNBuPEIRUbgGEWym0hb2zUUjXEb6HfgAnXUeXccLDZW7Q+E+kC7VExqOBD
	IMeIiAKluYa6YRpM=
X-Received: by 2002:a05:6000:258a:b0:4a6:4f35:1bdb with SMTP id ffacd0b85a97d-4abb44d3448mr86899484f8f.39.1796305758741;
        Thu, 03 Dec 2026 05:49:18 -0800 (PST)
Message-ID: <5c4eaae9-52b8-4463-bef3-418f7f7899e0@suse.com>
Date: Thu, 3 Dec 2026 14:49:17 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Teddy Astie <teddy.astie@vates.tech>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger@xenproject.org>
From: Jan Beulich <jbeulich@suse.com>
Subject: [PATCH] x86emul: ADCX/ADOX/MOVDIRI don't permit 16-bit operand size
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
X-purgate-ID: tlsNG-16d1c6/1796305759-F4A0477B-BCABB6EB/0/0
X-purgate-type: clean
X-purgate-size: 1240
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

They use NP encodings, which means the 0x66 prefix doesn't affect operand
size.

Fixes: 5ad98e3c7fa9 ("x86emul: support ADCX/ADOX")
Fixes: a9ecb9e780e2 ("x86emul: support MOVDIR{I,64B} insns")
Reported-by: Roger Pau Monné <roger.pau@amd.com>
Signed-off-by: Jan Beulich <jbeulich@suse.com>

--- a/xen/arch/x86/x86_emulate/decode.c
+++ b/xen/arch/x86/x86_emulate/decode.c
@@ -920,9 +920,6 @@ decode_0f38(struct x86_emulate_state *s,
     case 0xf7 ... 0xf8:
     case 0xfa ... 0xff:
         s->op_bytes = 0;
-        /* fall through */
-    case 0xf6: /* adcx / adox */
-    case 0xf9: /* movdiri */
         ctxt->opcode |= MASK_INSR(s->vex.pfx, X86EMUL_OPC_PFX_MASK);
         break;
 
@@ -957,6 +954,13 @@ decode_0f38(struct x86_emulate_state *s,
             ctxt->opcode |= MASK_INSR(s->vex.pfx, X86EMUL_OPC_PFX_MASK);
         break;
 
+    case 0xf6: /* adcx / adox */
+    case 0xf9: /* movdiri */
+        if ( s->op_bytes == 2 )
+            s->op_bytes = 4;
+        ctxt->opcode |= MASK_INSR(s->vex.pfx, X86EMUL_OPC_PFX_MASK);
+        break;
+
     case X86EMUL_OPC_VEX_66(0, 0xe0) ...
          X86EMUL_OPC_VEX_66(0, 0xef): /* cmp<cc>xadd */
     case X86EMUL_OPC_VEX(0, 0xf2):    /* andn */

