Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26DD9606A31C
	for <xen-devel@archiver.kernel.org>; Mon, 30 Nov 2026 08:41:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Sxgx5AhP
Received: from list by lists.xenproject.org with outflank-mailman.1507447.1700444 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xXwxE-00079t-T4; Mon, 30 Nov 2026 08:41:44 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1507447.1700444; Mon, 30 Nov 2026 08:41:44 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xXwxE-00079m-Pv; Mon, 30 Nov 2026 08:41:44 +0000
Received: by outflank-mailman (input) for mailman id 1507447;
 Mon, 30 Nov 2026 08:41:44 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92) id 1xXwxD-00079c-Vm
 for xen-devel@lists.xenproject.org; Mon, 30 Nov 2026 08:41:44 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xXwxD-0089ls-Bm
 for xen-devel@lists.xenproject.org; Mon, 30 Nov 2026 09:41:43 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b0d36bc-8faa-0a2a0a5109dd-0a2a4504c994-16
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 09:41:43 +0100
Received: from [209.85.128.46] (helo=mail-wm1-f46.google.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b0d36c7-b57f-0a2a45040019-d155802ecda2-3
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 09:41:43 +0100
Received: by mail-wm1-f46.google.com with SMTP id
 5b1f17b1804b1-4bb64ef5a14so97107575e9.1
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 00:41:43 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb853b2437sm1259932875e9.13.2026.11.30.00.41.42
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 30 Nov 2026 00:41:42 -0800 (PST)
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
        d=suse.com; s=google; t=1796028103; x=1796632903; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y0ahDRFC/3Q7qR/4pncWBYL6n2VeNOiZy0IEFIGcsCs=;
        b=Sxgx5AhPH/yjsjEtwpk+MVXHbC9odivNc66nZtcwyssOh+TosOm+Q2q60U9oQbmlW6
         ItbY8A1ckyePxi0mADPPdrVc4VfZccPJUKC6dQeSStoZ89XYj9x3ekAU9ijp7KcVjQBC
         PT7aW35oFcAcBs+yF/P0umEjJc0miesGcB3i98gkYkdERsPTnKgv4ZflDPjMpIETjUrR
         0Lwm6y23YhIYnWk5EDWb6OIQ9fNBrO2VBKU5jNatLvfP0C3EpTwoLRVdaHIxFnByLwxo
         Izj8NfTiUbkC83R6l1YDB0SgMZkG2TDAJmQY1Tjf7joh4lR3OUnnDsgmYQGuWKpIP4k2
         WP7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028103; x=1796632903;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y0ahDRFC/3Q7qR/4pncWBYL6n2VeNOiZy0IEFIGcsCs=;
        b=B7uNz0otReLbyrf4xCXU6Viid+giMERG/kL9sgdISLT+uYMLmZUpofryeioYLPQRpg
         9OGl47/oS03TRAP4JlKV4DeLL2oXqksQCmBMPKSSbfjeeSX/mCM5D35mZOetfUxbcdJF
         6qRp3KuBxO5UszHE/EF06F+5lAHVHlJtjQ0oWhAvXhUXb1f+Ytj0pihTYt1frmjcxEyo
         9OBCNWqFreqXsaBnjP33GddJ1ohWeScqrxfNenL/T7qGG4lUcNFuSca19wKWmNW2PG/p
         5PQTU53CMyFJiu1CXxl6Le490xpPQELAKAHwVx5J9zdG6wXx0I0ONLPCWGvDvPtole7Y
         4Z7Q==
X-Gm-Message-State: APuU4Z9uTlgSGbK/tL+tOTr6ST/JpHA/EXjwqUsMYPHolaxIUcZm82Y6
	pUCT+ZqypDj3jcPkCDSAOMND/JS9W1u5YfFsyDoaE6WXhsiG2arGrOAYg0UEQrc8Bg==
X-Gm-Gg: AZFdTZcoSLw/JIUtuRIx+cJll78ngqLWovcplateoC6sIr7g8vfv1tyS23QlUAQg2hj
	nVFfYSDU4XepENYyKH3jFdi2x+0maHWbIpYAND2O/0s995EibQvQCZCgiHwNHKJ+UFWkZYBlLZo
	8JlXGChdmO62o/zHSxiEnhvNoMmyDvOXEevXkq8mWG2NUhNwsyit86b/uIjlYE+g/OgXt41h+7O
	NAcPS4lSrhkbvUM0/ZX0tPcyuuUT5IzNfn4fH/qcMBlPTX4bHS33J8122saneVqQA72Vmv78Smk
	aXDnbZNMS6uKKmGyh9fyogexCIRncjkp3m+Jl3BqV+VSFbeGQ9TLPKcMyFELvs+mEN6fsw7j5TW
	zvMfWOvh3AKRNQY3GYUMTVR6TCjl9KTE6g+fnD2Kae1FvrozW5n+YiLMlDKEWz2yHmowNGpJr6U
	iwSNSGi6lbuul9eHbqViZywxi2xOecx6oYm1Yh4dm332XvG/eMb14/Q5n+nmHn87EfRNdU02mHy
	xQ72TK7WGAvG7MOgDf+PYLPbc7nUmYmoVRVVLcsqS70yEf+4pOhFSzgKh/oDhyClDJaNdGRxPyF
	E5s9gyxwp6wiJvAUTolY3kTLo2C28quL3hXk6YRR+FIAsYXx3How9tUI30aV5gUrGl8ZEEWVH4e
	jbthAv7Q7ma0taTrmoA==
X-Received: by 2002:a05:600c:8b2b:b0:4bb:c0b7:6cbf with SMTP id 5b1f17b1804b1-4bbc0b76e34mr93406185e9.2.1796028102686;
        Mon, 30 Nov 2026 00:41:42 -0800 (PST)
Message-ID: <5401be30-44b0-4832-90e7-630466a06b08@suse.com>
Date: Mon, 30 Nov 2026 09:41:41 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 06/42] xen/riscv: introduce CPU_NONE
To: Oleksii Kurochko <oleksii.kurochko@gmail.com>
Cc: xen-devel@lists.xenproject.org,
 Romain Caritey <Romain.Caritey@microchip.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Connor Davis <connojdavis@gmail.com>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Julien Grall <julien@xen.org>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 Stefano Stabellini <sstabellini@kernel.org>,
 Baptiste Le Duc <baptiste.le-duc@vates.tech>
References: <cover.1794562488.git.oleksii.kurochko@gmail.com>
 <a51aa4f8b8dc9b4b3d70440b546ee802510dda00.1794562488.git.oleksii.kurochko@gmail.com>
 <1795795698.8631fc262581453bbf619ec5b2062170.1a21dc3c11d0004767@vates.tech>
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
In-Reply-To: <1795795698.8631fc262581453bbf619ec5b2062170.1a21dc3c11d0004767@vates.tech>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-ebf023/1796028103-530CDB50-9FFC18FA/10/73395122804
X-purgate-type: spam
X-purgate-size: 1052
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 27.11.2026 17:08, Baptiste Le Duc wrote:
> On Fri, 13 Nov 2026 16:48:27 +0100, Oleksii Kurochko <oleksii.kurochko@gmail.com> wrote:
>> Introduce CPU_NONE, a CPU number which doesn't identify any physical
>> CPU, to be used wherever a pCPU has to be recorded but there may be
>> none.
>>
>> NR_CPUS has been used for that so far: hartid_to_cpuid() returns it for
>> a hart Xen doesn't know, pcpu_info[] uses it for an entry whose
>> processor_id isn't valid yet, and vsfile_cpu in struct vimsic_state,
>> which records the pCPU whose h/w guest interrupt file backs the vCPU's
>> IMSIC VS-file, uses it to mean that no h/w guest interrupt file is
>> attached. NR_CPUS is however the number of possible CPUs, i.e. an upper
>> bound, and a comparison against it reads like a range check rather than
>> like a test for "no pCPU". Use CPU_NONE in all these places instead,
>> which states that meaning explicitly.
>>
>> [...]
> 
> Reviewed-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>

Acked-by: Jan Beulich <jbeulich@suse.com>


