Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45B9C606A31A
	for <xen-devel@archiver.kernel.org>; Wed,  2 Dec 2026 07:00:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=WhexJxJy
Received: from list by lists.xenproject.org with outflank-mailman.1509383.1702000 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYeJe-0007GF-33; Wed, 02 Dec 2026 06:59:46 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1509383.1702000; Wed, 02 Dec 2026 06:59:46 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYeJd-0007G8-Vy; Wed, 02 Dec 2026 06:59:45 +0000
Received: by outflank-mailman (input) for mailman id 1509383;
 Wed, 02 Dec 2026 06:59:45 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xYeJc-0007G2-Tg
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 06:59:44 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYeJb-00A7uw-Fe
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 07:59:43 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b0fc1d4-bab6-0a2a0a5309dd-0a2a450ab330-28
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 07:59:43 +0100
Received: from [209.85.128.47] (helo=mail-wm1-f47.google.com)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b0fc1df-f2d2-0a2a450a0019-d155802fa8c5-3
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 07:59:43 +0100
Received: by mail-wm1-f47.google.com with SMTP id
 5b1f17b1804b1-4bb666304fdso115936045e9.0
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 22:59:43 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb905f1489sm740772435e9.0.2026.12.01.22.59.42
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 01 Dec 2026 22:59:42 -0800 (PST)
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
        d=suse.com; s=google; t=1796194782; x=1796799582; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt
         :content-language:references:cc:to:from:subject:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=iu2CmWH3YWrWh6jqffHCcwvMP8DMLAu/LGSMZKeKUhg=;
        b=WhexJxJyiaGZb0ViqMLgbhVtazEhIQ3Vsr2UIt34Kk9QxgQKE1V5K7U+HX66+jxSfX
         rSBM25hkI2EH/9IVm2bwZSXwEvBP75AvLIpTw39qK9mtWXA23+E+Ph8sqQ3GaMrlMtCE
         dsQCNOdWuHGuJ0KAFqIaRQtwArtAowmKR3aFlg86A5vcmQ59goAKHzCdJ1KpvDY/K+Mp
         iIBtiQqFB9Hs1QbSDYU1nHDW1MXDC0ACtfClMQfAx0ngEcZ2qCY4E7vvvorWA7yy5Q8d
         m/FgbUjq1I8QPP8Ig3Nx06KgWFYvEZeqkjWhQb4QufNUYwDXjThUGvrXMoVX6EXAfXGm
         Fm/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796194782; x=1796799582;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt
         :content-language:references:cc:to:from:subject:user-agent
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=iu2CmWH3YWrWh6jqffHCcwvMP8DMLAu/LGSMZKeKUhg=;
        b=d1eq+DUQE95pVnduPAnJ7XIFFM+Kj1uBQLNoCwmaY3wBSC8X7DA/Jn36MCLKkCaMwS
         VmhKpSG/K/pyfBZbxp10bCWyQXP63Q6MJp8AUcMIEoh8JYNx9dT7hZdopPt3Bx8wkTRP
         L2sdpRwpsQZgqxAIco9r7vASESldeCcXCagcZOSxutiTARQGcldVsfANiPsAkF+AWFkS
         D6rVHNDTVwl9/jkFTN/dDOKofz7/OPNlNNiZ/S1ub2lNFcAZ/KBM0NqETbS8Pv1TSbV0
         NPJSmKyOriZTauXN8y93yVKMjGR6doo4FAKKiLVXNgrxKBSWk9/A1ZfLEWfe8psri9eS
         OZ4A==
X-Forwarded-Encrypted: i=1; AL+hErHWGY/6BviTUn4jcH15TUubwGCbljCFKDgFpzDmmYKMUGmLb18TBdh59+a1UYf8/wxGKyerr5cuWZk=@lists.xenproject.org
X-Gm-Message-State: APuU4Z8ZVxtesqHVLV8YZjuJn7K/4M5foH80URFjwLvP1cqhc21lao+t
	FUW0wpni6s4R3JP8LO375Ng7BiXDbsn8kj0ZRnqjfLVzsAmtGWBhy30Grp+Zwi3Rmg==
X-Gm-Gg: AZFdTZf+Bi0nEyvmKbIfhmgsaY+IwHpdpp7AS+JXWt9vXomBh9vuytIAOn5+ymtTC2g
	GcjLnjOuVksWTxmWsTCqkUosFCoGq/UTkGxj/JKZy3NZGAqq53nmL9P3/fTMP27xRueFtKr0nog
	WkhEqUr0zfH3YqSMw2qoXu4iZW3EVegoyfxfcBC4C6M1+OV3quIvxipN6EVonMyKtGSBEsQeXP7
	OOwM4RWmmiYcQLTvA/+56HJqz7KwRgnDLIlpPkyjsoEcOGTSJH561+niA4cXfIdAhV1LYW3nSEc
	jHg0j14pt0U577Q4Gw9izz0d8bnQkaifRDq9V4Piw71RX/MO5tjxlcn7QI0S6Whni2xz/cEVBu8
	z/FEsmyKwzPTB5W4h2Hc/vDMDnwKREI/+oxd+YTxqbhqXxT4foUJ+FrTLmJk158xued5n35uTet
	+qiK3WT3w3N5KUvFtFIOdIpFTtnL3tMOa9IApa/OkRMDa2jDQ9kBQeSjYp+b/JeKeg0DMe7PH9L
	mfG1e9nlgJ3qVegR37N93nUGuMomA//kZGp0+CNrlPcvcnaSx6VT33TKJgRBdYulitM4ZSu3nAO
	9kXIqYJxbBMpxQL6o04BbYr+YRtAZrA7GWpifzQXSl86FFeid7fZbSk4jgIEANuEl6f6NKvUfsx
	pw2vSAy6uPdjRCQTniqz9bKZk6dJGMTsyHBup
X-Received: by 2002:a05:600c:4e94:b0:4bb:b796:66f5 with SMTP id 5b1f17b1804b1-4bbb79667d8mr323508575e9.6.1796194782630;
        Tue, 01 Dec 2026 22:59:42 -0800 (PST)
Message-ID: <680a260f-4067-4d1e-82c6-bd826073b2f7@suse.com>
Date: Wed, 2 Dec 2026 07:59:41 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Ping: [PATCH v2 09/14] XSM: fold xsm_{,un}map_domain_irq() hooks
From: Jan Beulich <jbeulich@suse.com>
To: Daniel Smith <dpsmith@apertussolutions.com>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Teddy Astie <teddy.astie@vates.tech>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger@xenproject.org>,
 "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
References: <ef09b072-c935-459e-bf8b-81c96ff9cc46@suse.com>
 <9fa10fe2-8bd6-4652-b3ff-0aa49005e411@suse.com>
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
In-Reply-To: <9fa10fe2-8bd6-4652-b3ff-0aa49005e411@suse.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-4011c0/1796194783-52ADCCFC-E0F1126A/0/0
X-purgate-type: clean
X-purgate-size: 780
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Daniel,

On 17.08.2026 10:55, Jan Beulich wrote:
> Like other resource management hooks they are (now) mainly different in
> "add resource" vs "remove resource". Hence like in other cases a single
> hook can easily serve both purposes, with minor tweaking of
> flask_map_domain_irq(). While adjusting that function, also defer the
> setting of local variables only needed in the "map" case.
> 
> Rename hook and functions to fit xsm_{io{mem,port},pirq}_mapping().
> 
> Signed-off-by: Jan Beulich <jbeulich@suse.com>

now that patches up to 08 have gone in, may I (again) ask for an ack on
the ones remaining in this series (from the one here onwards)? Else I
think I will need to engage the "In unusual circumstances, ..." rule
set forth in ./MAINTAINERS.

Jan

