Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05F04606A697
	for <xen-devel@archiver.kernel.org>; Wed,  2 Dec 2026 09:21:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=W5XCZPV5
Received: from list by lists.xenproject.org with outflank-mailman.1509710.1702315 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYgWm-0005Va-SF; Wed, 02 Dec 2026 09:21:28 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1509710.1702315; Wed, 02 Dec 2026 09:21:28 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYgWm-0005VT-PZ; Wed, 02 Dec 2026 09:21:28 +0000
Received: by outflank-mailman (input) for mailman id 1509710;
 Wed, 02 Dec 2026 09:21:27 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xYgWl-0005VN-UH
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 09:21:27 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYgWk-007yVc-Lz
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 10:21:26 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b0fe316-8faa-0a2a0a5109dd-0a2a4502e4da-0
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 10:21:26 +0100
Received: from [209.85.221.53] (helo=mail-wr1-f53.google.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b0fe316-4900-0a2a45020019-d155dd35e918-3
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 10:21:26 +0100
Received: by mail-wr1-f53.google.com with SMTP id
 ffacd0b85a97d-492fcbfaa88so8547428f8f.3
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 01:21:26 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab658e2d55sm75411175f8f.5.2026.12.02.01.21.25
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 02 Dec 2026 01:21:25 -0800 (PST)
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
        d=suse.com; s=google; t=1796203286; x=1796808086; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=POmrMlEAmgYHb5HDt35H91DnylQdsyfIz2lSCEJyb1I=;
        b=W5XCZPV5vhlvq5T5TsceabRoVAjI6tOTlSdz5QqFgzippvntsbtJKtYs8zm38kGjjb
         EYIfVnabVZ1ZJAhbjqm09s7IEjZ1LaOq4PI1XOyk16irTcWucom6wenima3tycD7tQJX
         uPPYXJ7k0cpK/uOZWezZtD8dbmJ6VEOkRoGi2ULVaYpOMDWBsYhiJSwaqkP9r2qC2mGz
         Yc8pCh9ofshQAG/g9C94+YjrDiks+BjUhokIzQ6GiyNwBP6ggBPHRxUFq9K7U8X4LHQn
         4jcZKHgGiyI83+fZIDGZMRahn47P4qSRRXcSdDSRb2MbroBW0Dn6wiickssx7mcXMQqE
         Veng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796203286; x=1796808086;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=POmrMlEAmgYHb5HDt35H91DnylQdsyfIz2lSCEJyb1I=;
        b=2xCdNsrZN7o+UlHdV9kRYYj1mLNF9nU3di6BGBCpurmTz3mFGZ5I/oU+Ewd1CoVR0M
         LLXfF1JnpBf1vt6SsPUCKFYYNkDXpB3OFKNUQtMyPGs8WsveTBi9o5uTWUuJZkJw97+8
         btCykS4GXdgtQZW2xtrourQx+UwrevTVHSZe3jlP+i9VAYrGUILcvUgUYwidx+oLHDQq
         d/AAme0Co9A4VpXVsIGkOVXqe7ztIgfUbHKq3aMQf8BpaWRgHyZiqZbgeWeHTy3S7W5z
         qay8Oza2boq1Z7VRwdimj6XGGI6GPN2xTDqjdt17KUc4GRZ3YuabIdNyNK9UCXDGMxs8
         xaPw==
X-Forwarded-Encrypted: i=1; AL+hErHoej0jWVPPsVy/tBg+812bcVVPk2cHPTjALivmd2bc4bzx3Ne17lp6430EPJzg+SRaN3YOLa4h8cI=@lists.xenproject.org
X-Gm-Message-State: APuU4Z8BRdxXcK15t8BFSDVydmINMV/da/2Lxn4/0ztcJbVyfhn7V5BX
	VmqD6R90HtHkRGAkbyFJpU+s14YKBXwyGM5iNBmUQsGUSPGTpwKSvWaKRUnqUzyPjg==
X-Gm-Gg: AZFdTZeikvmv/9OTr6MG8/RsM9jZc4/YbQR67g8CmUZLVB3/nraGT3kkxQs6gfkJxVx
	oaHvE1Yt0cCaJJ9FknmGdvIJBsYC1iEZfvkX8tww0CaH+8R/mPBESMA7vK1N89/ryxvgsnIL4+p
	+TekpM9lHrXRAJlMQ4uSYEpx3SVJ3M8QMJGRDpl5s6Ick6oI/McTz2shgE+OsJ/yQ3ekZTlc0QZ
	g0LacZgUSQdlDcc7Zf9T4TlEWiAqbbOX8AXNXsX5xFG5/QXrKHCDXTpKwYOQgskpiKU+piselt6
	g9uIVKoBQxEt+N2ByjzBHgKiK9E0D0kO7deksf3adTl6DQcq0TPGarkDtOx3AGEddOEk6rvTfxo
	6VTQm83XPXntVazneY0fIiGRcyIlbGnl2WjaydQIGR2sx1jLvaklD6VZZR24BmuyCKsk3DPuMV7
	C8FZ074mJyrCfiKclXW2HOdCJHrrn1Z5vxhkR3mn2ha87Ns+BSGDVgSu2xAzp5/oXIxhp4FNipI
	TxkzDA1MA1pgf/BZUqCRt2paLf+IYCO2KzDBvbSUBM66lb0bzO+GlQHoOFP9Gg16kTQWGHuwByI
	drTC0Kyh9MxKrdqo/uAFO9pH7V49iP2h++CRM6viyMz1Q6yTzdG2QIz1ojjVx+GFOjYJe725m9m
	g3tNugIm9mMSQO3vwPw==
X-Received: by 2002:a05:6000:2404:b0:4a4:6f81:ca15 with SMTP id ffacd0b85a97d-4abb0f3c218mr78934761f8f.15.1796203285934;
        Wed, 02 Dec 2026 01:21:25 -0800 (PST)
Message-ID: <90f3f3f9-dd1c-425b-97d0-865263ff97b7@suse.com>
Date: Wed, 2 Dec 2026 10:21:25 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] x86/nested-vmx: Only log L0-handled PIO in debug
 builds
To: chunjie.zhu@citrix.com
Cc: teddy.astie@vates.tech, andrew.cooper3@citrix.com, roger@xenproject.org,
 xen-devel@lists.xenproject.org
References: <20261202084030.152598-1-chunjie.zhu@citrix.com>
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
In-Reply-To: <20261202084030.152598-1-chunjie.zhu@citrix.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-720697/1796203286-F89276C6-3FE8FB22/0/0
X-purgate-type: clean
X-purgate-size: 1018
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 02.12.2026 09:40, chunjie.zhu@citrix.com wrote:
> From: Chunjie Zhu <chunjie.zhu@citrix.com>
> 
> nvmx_n2_vmexit_handler() prints "L0 PIO <port>" whenever an L2 port I/O
> exit is not intercepted by L1's I/O bitmap and is therefore handled by
> L0.  This is an expected path, but when running Hyper-V on Xen it fires
> so often during boot that it floods the console.
> 
> Use gdprintk() so the message is only emitted in debug builds, while
> keeping the per-guest (rate-limited) aspect of the original
> XENLOG_G_WARNING.

I don't quite understand this part of the description: You retain the
rate-limiting, yes, but the per-guest (really per-vCPU) aspect of the
logging is an extra improvement.

> No functional change in release builds.
> 
> Signed-off-by: Chunjie Zhu <chunjie.zhu@citrix.com>
> Reviewed-by: Teddy Astie <teddy.astie@vates.tech>

With the commit message adjusted (happy to fold in while committing
whatever you suggest):
Acked-by: Jan Beulich <jbeulich@suse.com>

Jan

