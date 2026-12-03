Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5899E606A322
	for <xen-devel@archiver.kernel.org>; Thu,  3 Dec 2026 07:50:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=flEtiH2H
Received: from list by lists.xenproject.org with outflank-mailman.1511696.1704091 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZ1aN-0006jX-Nm; Thu, 03 Dec 2026 07:50:35 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1511696.1704091; Thu, 03 Dec 2026 07:50:35 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZ1aN-0006jQ-LC; Thu, 03 Dec 2026 07:50:35 +0000
Received: by outflank-mailman (input) for mailman id 1511696;
 Thu, 03 Dec 2026 07:50:34 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xZ1aM-0006jD-8D
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 07:50:34 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZ1aL-00F0yR-99
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 08:50:33 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b111f42-8faa-0a2a0a5109dd-0a2a4509c69c-38
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 08:50:33 +0100
Received: from [209.85.128.45] (helo=mail-wm1-f45.google.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b111f48-be1a-0a2a45090019-d155802dbd06-3
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 08:50:33 +0100
Received: by mail-wm1-f45.google.com with SMTP id
 5b1f17b1804b1-4bb702a7548so126474875e9.1
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 23:50:32 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe00792dasm54561205e9.5.2026.12.02.23.50.32
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 02 Dec 2026 23:50:32 -0800 (PST)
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
        d=suse.com; s=google; t=1796284232; x=1796889032; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kybvMAdg2c6G+6Lae6QWqdy5L5uJdEwqx7MMlkdBomQ=;
        b=flEtiH2H4ZFPOug8bj/aLKXytAViUNdUHtZHree8/rxmusfnh9XJk2g2WhWorpOz8S
         lCGl6+P2LNqoNEMXzpX3YyXowlylAdyP/FViqeDRkB+0mSJkGtCYY5Ugg/OLZmLZzCOL
         PYMSjOLbn3DvJ800YyEg9dFBt0seNWMDSkzJ8gDVsSAePZuatp/UGkD7vpS0wwh+EKyR
         M743xXovJyVxVkF7bsK1k6npKZjxFd2Apri/27ja/RPVUhLMLLCeauCAvHBZXyBA3stG
         Iha2+vCdxw9Y8YVGQAmblaps7V25MLF6zUObbwb+2KhSvu92NaRv2qnpz5BoqsqwnwXA
         fTvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796284232; x=1796889032;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kybvMAdg2c6G+6Lae6QWqdy5L5uJdEwqx7MMlkdBomQ=;
        b=WSslmz5Rxyv6eESUXHBE1C+zeCW20041pP4y9GHiYUbh8fjHp40R4b7PpHGSwyTpPo
         O6eOV9/gm3q1bm5+0z5QDCx46vtEv8ZN/yfoOm5xoOa4rQBBtLsK97V/8TN+xhp92ecs
         B5FitiB/EYPdZahccjbJb1eRgJ/3YCOsCK7hb8ycmrHXG8VauO30GOkDAsPkez0pCEmj
         HOOihYINURtYq/0QxdxH1dzSjKkzoqwF9EO67pkUEnbTq4jL1lI809f1Qm06+Kwbkx2j
         XwVLeVlvOUmqmXhUnnRO+GKJ7bKeWI9corLSPkJCGl8BdbyCGBPt1eIercUENAeXN9Fz
         RQgA==
X-Forwarded-Encrypted: i=1; AL+hErGYXUMRnHGj2dUglTpdCw0kC4vPuMo5V6/3nMfmCF3bBVqTOqpnxS0SVt1dcg0ZAMmx00/EGdRfIJE=@lists.xenproject.org
X-Gm-Message-State: APuU4Z+ueDXgZOKCe8+YeO0rsKqhRj+tJTlRlI9AFzv5fQZ9scF3soY8
	WEYx+Op0/BkWFFrnAZoqaiW5H8yI1kXiqnWXeu/BOG+OuyK8LBvWBvTWQ4nhFq7EnQ==
X-Gm-Gg: AZFdTZflwz86QZhousCXpQcxrbSHx5D4whvbMLSH8fBxVr2JCXp1KkK00rNWMJpUTBE
	dt9TFK+2m4nCk+p9Wab9te/731iClejWmnY8xU1D6y1/IPjMf3zOocXlAYvrQsDyxPsI9YA7IgI
	vMo3FtQ6MU9Af8PZwbljHG/u63ier1H1qXE//bA5JALaA3qojqmh5OWtDOOv/F87O6b0urDMcH2
	iDuNFGafOZLR6qloXl6MFi/ysji5xHDIo0829JJtpPbo+/1GESQ/vD0fCDVPJYzHx8mMDFTZ5xG
	mf7aYg3W48NdXdsPtt3glEX7Zcyv4Dxb1fr97kOssspZA1MCK4mLK8KxHo/H6AGy7MePt7CiaUN
	YuzSFL7b067+s753svcAY9+CxPgeZ0pqjf2hbd6b931k2aDo6FrejLNJ2ERqQrGrXLbYmYSYIMj
	dLigZefhD9nxne5QO6fRLu0c4Vgoh2juYp0FfdUU4fIUArN5UokN3qwRHjUZov/ki5k/CerDzbV
	RPkom0/CdUXoal/nb+UmQTNdXiOh0lgm6YBEjK7w9Caq1SO3+s4gfxpaEFZJS2+ARoPx7WNIaeV
	2r/2DEW+Pw/y002KUHamMwBZ+qMhPFDwLMA4ybMlqTAG8bUktwojSBENMPe9j/f5wmQdTrcKJyp
	zJSpYXvdlBe+pKOYQ
X-Received: by 2002:a05:600c:8709:b0:4bb:d24b:91da with SMTP id 5b1f17b1804b1-4bbd24b94dbmr125983775e9.33.1796284232512;
        Wed, 02 Dec 2026 23:50:32 -0800 (PST)
Message-ID: <f832eb93-d6d5-47d3-acdb-c0cc683e9b3c@suse.com>
Date: Thu, 3 Dec 2026 08:50:31 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 2/5] vpci: use a local variable for the BAR rangeset
To: Mykyta Poturai <Mykyta_Poturai@epam.com>
Cc: =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 Stewart Hildebrand <stewart.hildebrand@amd.com>,
 Jason Andryuk <jason.andryuk@amd.com>,
 "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>,
 Xen-devel <xen-devel-bounces@lists.xenproject.org>
References: <cover.1795603723.git.mykyta_poturai@epam.com>
 <120db6e2975ba145cebfee8ac71d7e0c678ca621.1795603723.git.mykyta_poturai@epam.com>
 <fcbf4390-f373-4678-9591-442174879b2d@suse.com>
 <DNAWWVPWDERF.2VK9TUGW64NTG@epam.com>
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
In-Reply-To: <DNAWWVPWDERF.2VK9TUGW64NTG@epam.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-bad1c0/1796284233-BF0DD034-488272C3/0/0
X-purgate-type: clean
X-purgate-size: 1240
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 03.12.2026 08:17, Mykyta Poturai wrote:
> On Wed Nov 25, 2026 at 1:39 PM EET, Jan Beulich wrote:
>> On 25.11.2026 12:23, Mykyta Poturai wrote:
>>> From: Mykyta Poturai <Mykyta_Poturai@epam.com>
>>>
>>> In the BAR (un)mapping paths latch the rangeset of the BAR being
>>> processed into a local variable, instead of dereferencing struct
>>> vpci_bar on every use. Preparatory work for moving the rangesets out
>>> of struct vpci_bar.
>>>
>>> No functional change.
>>>
>>> Signed-off-by: Stewart Hildebrand <stewart.hildebrand@amd.com>
>>> Signed-off-by: Mykyta Poturai <mykyta_poturai@epam.com>
>>> Reviewed-by: Jason Andryuk <jason.andryuk@amd.com>
>>> ---
>>> v4->v5:
>>> * change SOB order
>>
>> And now From: and first S-o-b: don't match. Who's the original author?
> 
> I got confused by Jason's comment on v4. The history is a bit odd here:
> the original author is Stewart, but I did the mechanical split, so I
> ended up in From:. Should I keep From: as is and do S-o-b me / Stewart /
> me, or would it be better to just change From: to Stewart?

Whoever is the original author should be named in From:, according to my
understanding. That's how From: generally ens up matching the first S-o-b.

Jan

