Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AF5B606A31A
	for <xen-devel@archiver.kernel.org>; Wed,  2 Dec 2026 14:32:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=TndgIwet
Received: from list by lists.xenproject.org with outflank-mailman.1510616.1703316 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYlNZ-00040U-RV; Wed, 02 Dec 2026 14:32:17 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1510616.1703316; Wed, 02 Dec 2026 14:32:17 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYlNZ-00040N-Ot; Wed, 02 Dec 2026 14:32:17 +0000
Received: by outflank-mailman (input) for mailman id 1510616;
 Wed, 02 Dec 2026 14:32:16 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xYlNY-000408-6b
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 14:32:16 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYlNX-00Bfln-Ip
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 15:32:15 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b102beb-e002-0a2a0a5209dd-0a2a4504de7e-22
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 15:32:15 +0100
Received: from [209.85.221.44] (helo=mail-wr1-f44.google.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b102bef-b57f-0a2a45040019-d155dd2cb481-3
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 15:32:15 +0100
Received: by mail-wr1-f44.google.com with SMTP id
 ffacd0b85a97d-492f0a1b685so9499492f8f.0
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 06:32:15 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf630esm79864286f8f.16.2026.12.02.06.32.14
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 02 Dec 2026 06:32:14 -0800 (PST)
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
        d=suse.com; s=google; t=1796221935; x=1796826735; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt
         :content-language:references:cc:to:from:subject:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vbPCoMJiBNXHZ338dnOxkXy8+MlUZkIoU5Pa/TEcLkY=;
        b=TndgIwetGLAzaA75ywmhQp9k4Do5OAa51g96JdD9ZeAbxEAPXw5HqGF5q8ZhbdX2av
         1hlMlCxdQqLIigoUn/ut9BmLj6ob/hnvGhSVI938Bcy8SI/2qCZfink+0SeRdXxOiUoS
         lJso3NTuROymbvLmjgUbNtqsfzSuz3bM3iBlMmNdmpdJThYBM+zmtlJVMcxtGWFZQWMs
         U/o3l5oaO1V4IOFBUss+n9IYc4sR326j0fZt8tMNZH+0NbvnFxFEs6NXBXLV0r0M4Gzn
         tWCkkhP8fMrTOTposfTJUygVb+0dZHWHGkNk4ULnTM7z5+yJUnYVA+UvG3nBsjK3gkDg
         qp6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796221935; x=1796826735;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt
         :content-language:references:cc:to:from:subject:user-agent
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vbPCoMJiBNXHZ338dnOxkXy8+MlUZkIoU5Pa/TEcLkY=;
        b=SC6oLZBRW8VTSgnmIE7WORuAc2YtxFmQmj5eLwkx5u4tOgx+PibOiz8ah9/nT7Z1PH
         UQFwlVub16TZk5Qe04o6mTySyZFXNymC2vSffQdNoF9Ql/kQKJcf5fCtYYK5VGcqZAwi
         nhh0NX6IuzTnAfGikUYNhUPtQmdD1paoLj6uAZyGlJPLE/vIMZRmX/wUum9uvNFLlc2E
         Rgkx2w0dzOQjwpsofcpUVGfW63CgkFdHm4pIyFc8j3Vlvar78xP1GTKz6tN9x8tvwnsW
         tv0Le8b8aGPExUl3RYPe7nTyXhYb0zRfUdm+WrOUMUJZyigHRdOo9zgcrsyea/gjyEc5
         0fzg==
X-Gm-Message-State: APuU4Z/wl6rJosd+4TKYK/ySlnyGgv5ylBEMoHrZbRBtCezPLHubDmCY
	OMCG2fnBasZ9mVqmzGw67ROe6mQD+LmJ4+Zv3KaJ0N1O59Hq4T5rCsoLk2k7+liyIdadDNpnhdl
	K72jwyQ==
X-Gm-Gg: AZFdTZeCiOJu80wX85krHYLsGieEZg8ehAAuvB2Jyo3NFdWIm3zucqwtNJIqqQuuY6g
	Of+KN7xPzKwnEUjiJTr0NElN2T8EiEjijXnLgCo+KDV4PHCpDLMaBNhPGY0yy2Ioz/Ghz9tnb9o
	vBDTu/v+3g63CF54QI5jH4FQUAR9xhbKoYQ+E/wHbsxbVZwsAnQVBprIDyhWgdhcB//pbnJkTrg
	YWYEYLN0Q5ABvohfqFILOOJjWSN3hi9XmbnuvW7bZ1oKgWBInlJsnM9X4xCKpatSW+T8ytFyhyS
	eZqQqtffIXnpFAtzkJYnqVvtRyhM6Cc1wR3A+7STpBIg9L760VMXq1P/Rr5tlJNl9nMB4z1mXXd
	3wIljxT6h/9cjH1OwzvCTn1EJFv6Vwpj+AOrVE/xkx3ByKxzT3W/K3zS23aS6B7dyJhxDtNHLy5
	+ghkPPGbnDTT8bNsDOjsO1vVUtE8cc2V3r3qzIzJQdSl7oSrfm9uLS1HdG53Ypgw2bzAfDhKAap
	RhhK1v1XskgiocnMrxmoJ5qBg4+lkTVY609BmR3zqICK811cdsMfa0m6vjR1idF2EbtOBS9X0XT
	sKHTFIJ3zG3Zs4n1aFD4U0+BWbBixN3VWFZXm5RKPJnmU6H9E3d2oGWtJtHHC9KS4r3nToTy6Yv
	ocbKIeJGIY1cvbbaF
X-Received: by 2002:adf:e00f:0:10b0:491:d224:aa78 with SMTP id ffacd0b85a97d-4abb27275e7mr57622082f8f.26.1796221934972;
        Wed, 02 Dec 2026 06:32:14 -0800 (PST)
Message-ID: <a06bb0df-2d0c-457c-9054-509cea4b12d6@suse.com>
Date: Wed, 2 Dec 2026 15:32:14 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: [PATCH 2/2] docs/misra: efi_boot_mem_unused() is gone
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
X-purgate-ID: tlsNG-ebf023/1796221935-516D2B50-2724B44F/0/0
X-purgate-type: clean
X-purgate-size: 950
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Drop it from the "database" too.

Fixes: 18b2e1fc6e ("x86/EFI: replace ebmalloc()")
Reported-by: Andrew Cooper <andrew.cooper3@citrix.com>
Signed-off-by: Jan Beulich <jbeulich@suse.com>
---
I have to admit that I wasn't even aware of this file. Tracking function
properties separately from the functions themselves can imo only ever lead
to staleness. Hence I question the existence of this file.

--- a/docs/misra/function-macro-properties.json
+++ b/docs/misra/function-macro-properties.json
@@ -496,15 +496,6 @@
       },
       {
          "type": "function",
-         "value": "^.*efi_boot_mem_unused.*$",
-         "properties":{
-            "pointee_write": "1..=always",
-            "pointee_read": "1..=never",
-            "taken": ""
-         }
-      },
-      {
-         "type": "function",
          "value": "^collect_time_info.*$",
          "properties":{
             "pointee_write": "2=always",


