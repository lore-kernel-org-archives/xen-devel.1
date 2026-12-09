Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05FB2606A31D
	for <xen-devel@archiver.kernel.org>; Wed,  9 Dec 2026 13:02:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Y/3sJPfE
Received: from list by lists.xenproject.org with outflank-mailman.1519420.1707801 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbHJ1-0007P1-PJ; Wed, 09 Dec 2026 13:01:59 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1519420.1707801; Wed, 09 Dec 2026 13:01:59 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbHJ1-0007Ou-Lo; Wed, 09 Dec 2026 13:01:59 +0000
Received: by outflank-mailman (input) for mailman id 1519420;
 Wed, 09 Dec 2026 13:01:57 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92) id 1xbHIz-0007Of-Ll
 for xen-devel@lists.xenproject.org; Wed, 09 Dec 2026 13:01:57 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbHIz-00HNen-1m
 for xen-devel@lists.xenproject.org; Wed, 09 Dec 2026 14:01:57 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b19513f-2eae-0a2a0a5409dd-0a2a4504e656-18
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 14:01:57 +0100
Received: from [209.85.208.43] (helo=mail-ed1-f43.google.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b195144-b57f-0a2a45040019-d155d02be042-3
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 14:01:56 +0100
Received: by mail-ed1-f43.google.com with SMTP id
 4fb4d7f45d1cf-6b8a2518f7cso1071550a12.2
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 05:01:56 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e0298aa4cfsm6339869f8f.44.2026.12.09.05.01.55
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 09 Dec 2026 05:01:56 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=google header.d=suse.com header.i="@suse.com" header.h="Content-Transfer-Encoding:Content-Type:In-Reply-To:Autocrypt:From:Content-Language:References:Cc:To:Subject:User-Agent:MIME-Version:Date:Message-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796821316; x=1797426116; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kfcvvtzOolAwQDEtcyjlgiMpNs0MntgVKAh4e+Gft48=;
        b=Y/3sJPfEjfvU/Jymzuok8komjaagJME7moxeygdmVihciR3u0IXrHiV6+Iz0C4iDkd
         WhSplCBColV/VXjn+JQIU8enq807A3QJuPhlPm1NTE0FNu/l2IbgfHVmyR8az0e8V9np
         0dQGdWHxvtiiT9PY294SxJvNTQnN7cG1AnUb6YNPYvSWzLQC+4p7XqcR+/eeFONhw6QU
         zyAJ7YJg53evgddBaHSqb66RUSmdtxKMwJ06UwKYqqn1Y92qrNiNd/iGRdtPKqE1MrlS
         RlQxuvW6iXMTtMpkJEwIVr/bttPTf9FKZFm0MABlMNv7R6a38ZrD6NjOSr7O7Y/U6jtw
         vTkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796821316; x=1797426116;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kfcvvtzOolAwQDEtcyjlgiMpNs0MntgVKAh4e+Gft48=;
        b=WL0ArFipWqMgvvC8IN32OiakYbWydRav3E1mzCvRxPNWogi6x+O354ONfMI0Lrjdi2
         /WPkfVLGjz+bqh76ANSTsJMqGFXBGN81VUs9SRm1v23/alLsCaFO3wMyDOsio113w1sm
         DxEIlSCD8+qMR5CzIzYiS+swaLRiPHSC0J3kCQHc1zJ6lhLlkpjYRDPUAogcH+JiPcom
         k1pg9YQRQ0eKR491pVXHYfPy6lBMY5ocyl3fZUOFWC6//8U1M039Rsxyiyyy8y97gzOC
         yBm88g2nJL+d5B7FOOiQitpI50TDsG4vO4HLaBIzawLVp86F8zDB4jBzPNNj4HTR3c4c
         H1og==
X-Forwarded-Encrypted: i=1; AL+hErHiEEpCBUTof+g2sl8KP2Z0rRH/DOulyFECn2E6FURE5kOBmdcfIEuxf013QUOO1sczxzqZQS+s8Tc=@lists.xenproject.org
X-Gm-Message-State: AB4q+uEmftB8AhGFd0RO83IVNjAmnD6xUnPG05swcAutGVythZK3cwkv
	Ol5On62J/XdFbA/G7kI1NR6DrnZKkY4wbifsnDIGK95roftdxwDiotkCu45AZiTkpw==
X-Gm-Gg: AZFdTZdXDi1uvSu6JcVa15w9i8pxnRDmtw0o/Wh+EyJ108e6e/1KHGJui0QDZQUa44N
	SyziwEzn2cUwnsyoG/f9n6Oydd9HWWMdCz6352R8+KU4A3FthZbGgIEUueI6JnSJyIxHq4XJIxg
	GKwMEGX6k+Q6lyu2+Bsmm5M2wncLqes2uuow/Y0dV5/doimZTWq4uSevHvxBvyPyiZOKWMMooPX
	Y+0fVg6TzcjA9hBjxNoPLaLIL+f1+vhS7kzxZYhADiSRda5MSe/jydaRLJucend1cuA6OYLpAQH
	Bm7CT0XawEv5yr65t6XIUAc8Xj6uExSPJp7AZnNHpJSHe6jPuF7rW4G4DDG8DFvDgT6fVz75WYo
	+AsOhuwkgqA29BbdTka1s7knuxv1LUZrLOnmavmEgTtBdp5trMjbls6PWvyHndHNxFuaSAzyy2r
	18+DklDGoslhckmG+FIzwTpOIoq8bNHNrNl3AuM9zNyQl6mjKwS2K090ad1Q96uxM/7B+kezJLr
	o+x7Hongp+uZk0W2ag8I+B3VVhIII6E3KsiBgmrvpyyDyBwKITBxDYJfXX9u+XqaMlwaa/lLq/2
	q5At7chwmR9TONXIFkh9/FhnEN54bepTEH8fTbUqW9ILUjuZ8AxS0RYyG63M546iWMmRIFVccmj
	jsZy8IvneO0vvZDU=
X-Received: by 2002:aa7:c1cb:0:b0:6bb:a807:c6a6 with SMTP id 4fb4d7f45d1cf-6be65fa7b87mr1134777a12.24.1796821316400;
        Wed, 09 Dec 2026 05:01:56 -0800 (PST)
Message-ID: <cca64d26-b519-4492-9b9e-5c9ea28ed1cd@suse.com>
Date: Wed, 9 Dec 2026 14:01:55 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] xen/riscv: drop unused GPR accessor macros from
 riscv_encoding.h
To: Oleksii Kurochko <oleksii.kurochko@gmail.com>
Cc: Baptiste Le Duc <baptiste.le-duc@vates.tech>,
 Alistair Francis <alistair.francis@wdc.com>,
 Connor Davis <connojdavis@gmail.com>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Julien Grall <julien@xen.org>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 Stefano Stabellini <sstabellini@kernel.org>, xen-devel@lists.xenproject.org
References: <20261209114840.95280-1-oleksii.kurochko@gmail.com>
Content-Language: en-US
From: Jan Beulich <jbeulich@suse.com>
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
In-Reply-To: <20261209114840.95280-1-oleksii.kurochko@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-ebf023/1796821316-C38C1B50-4107B45B/10/73395122804
X-purgate-type: spam
X-purgate-size: 1080
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 09.12.2026 12:48, Oleksii Kurochko wrote:
> REG_PTR() and the GET_RS1(), GET_RS2(), GET_RS1S(), GET_RS2S(),
> GET_RS2C(), GET_SP() and SET_RD() accessors built on top of it came in
> with the rest of <asm/riscv_encoding.h> in commit aa492912a64c
> ("xen/riscv: add <asm/riscv_encoding.h header"), but have never had a
> user.
> 
> They locate a saved GPR by adding a byte offset to the start of struct
> cpu_user_regs, i.e. they silently rely on x0..x31 sitting at offset 0
> of that structure. Rather than keep that assumption in sync with the
> structure's layout for macros nobody uses, drop them, together with
> REG_OFFSET(), REG_MASK, SHIFT_RIGHT(), LOG_REGBYTES and REGBYTES, which
> only served to implement REG_PTR().
> 
> No functional change.
> 
> Reported-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>

As long as you're certain you're not going to miss them when adding (more)
emulation:
Acked-by: Jan Beulich <jbeulich@suse.com>

Jan

