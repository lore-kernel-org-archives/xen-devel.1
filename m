Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71703606A322
	for <xen-devel@archiver.kernel.org>; Thu,  3 Dec 2026 13:55:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=XhiPQCcg
Received: from list by lists.xenproject.org with outflank-mailman.1512506.1704583 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZ7Hc-0000Xn-3R; Thu, 03 Dec 2026 13:55:36 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1512506.1704583; Thu, 03 Dec 2026 13:55:36 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZ7Hc-0000Xg-0o; Thu, 03 Dec 2026 13:55:36 +0000
Received: by outflank-mailman (input) for mailman id 1512506;
 Thu, 03 Dec 2026 13:55:34 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xZ7Ha-0000Xa-Cu
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 13:55:34 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZ7HZ-00CM6O-In
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 14:55:33 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b1174bc-e002-0a2a0a5209dd-0a2a45098586-44
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 14:55:33 +0100
Received: from [209.85.128.47] (helo=mail-wm1-f47.google.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b1174d5-be1a-0a2a45090019-d155802fdde6-3
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 14:55:33 +0100
Received: by mail-wm1-f47.google.com with SMTP id
 5b1f17b1804b1-4bb61185057so90555325e9.1
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 05:55:33 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb906e4ce6sm784656165e9.4.2026.12.03.05.55.31
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 03 Dec 2026 05:55:32 -0800 (PST)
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
        d=suse.com; s=google; t=1796306133; x=1796910933; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/whNoRi67UVt7Zk/9xE7N6p8Z3pn2tLVHkd66hccwAU=;
        b=XhiPQCcggPRltuKOXTj8qG+b3VpXg1cnpdgk/QCeznd5JNRNXgNRnyjC/lseiOjHCL
         LMsMD7T3Ion5NJ060owp2Xi6C6zjLR5Q/4Hu85+6Sy2SGyTmczZ7iwe3j3ho4VkadZQl
         JdhKtvAj/F+HkTtGNdxBko1cgmQoCorZgIRh5Idby8Ewf/VEBsPKsbNDq+HwtkRYDO62
         cvoT+L6KlzrQn+WZ4hUABZi4WxVPf5/Jfp8VbD9ZeoZsAWJxeZoPsYm4gEKs3sWsLFqk
         EtkK06ndFL2nczEO/4l4ME8oJ3DTKZ//+ouTa3tuYyEo0lAoEyv+PcmZnEZ4ZZUx1XNq
         WYuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796306133; x=1796910933;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/whNoRi67UVt7Zk/9xE7N6p8Z3pn2tLVHkd66hccwAU=;
        b=jnkKK9u+DiuFQ0qCnYYFjtKPNLXE7VZK84kXYNXm7EBYLzGCu8eN262juAT0WeLRc3
         SvsEmAkEXRDVzNU7J7aq9viEgXfK90nly2q1AmMbovJWjamQbzzQ9k+tUnxNWrRg7LFY
         FSsWomfJftb7GqUPajBQMFZeTWt52nMZ1DZ98xcDwcBQZo9GJplnK+D0sZFIt8j4iAGc
         uoXJ0fq0mDLTMdcanKEKij2aciIg6Y+wAqEWmL7dic8roBucwmJT+kyflG621aeGF6CA
         98/n3c10ah6/2BSAKdTYrW4y07K8+T5U9hexmbKoQk5KsOSsfGn/Rp8CZYJKcXYmP6ru
         SZig==
X-Forwarded-Encrypted: i=1; AL+hErFU7joHrdQb/KLZ00gIjJFolXrwAN/P0culWKEBi4PhyrQhdHOknfXeX/49pe0zb5rQAf0LMJEDn2I=@lists.xenproject.org
X-Gm-Message-State: APuU4Z8h6VcijkGsVG5x6wPeCPqTlRC57fYnjVh4Tnm/ferTGuKxvX6H
	iREm47ouYxqcPeOTkNmKVaY7Qdzt6CsbcEg0y+4eWYZ+1+TgX3ggKwGZXkh/lH/P5A==
X-Gm-Gg: AZFdTZfCGKGXNZEzg1Gcw7E8ulHcy3sxSYvukoCh4W9r6hzvxd5UINl9LBe7cTZwY5c
	zzk/YEdhLbtLW82qb7q0KQm3ckusEtIwVY4pWMaAX8YfFuzuZFViGKMD8isUoD7gjHXul0iXfec
	PULRrmaF7lZMcpAmt4q4bBJHflxIbnNMhtNnf8zA5GvxJbLs8d/WjxeUE1dbs2fNTz8TlhvD4tk
	3yGHArKL2QsZMymN3oPA+75mCA75RK6AY6dnrVjK20mfOvm6v2zlSp6EBiCWqIG9nuuI2CMACQI
	ne37BFAumVyCxyai3fETjRGUFoCRctoKzr6UuI0iWd2+yvnDvE90498//HdhG3Bw5k+pRWDkrNc
	wV/Ej9YvkYpy6U1nQEsRYTI/UhMq26cIaqGoUZRrgWjx4AUFRoNA0qRpg1jK+PBIpzpCdBntKXP
	dg6dsEdZknhrKvC/fcX0DwUX/URCF3a/EjexoJInfW6zExJdm4p8Z1ppyVuiGXyC1M4xQtoro73
	RaCjdT8lBQ4PpfZweWjNs5lklHftyC/lT7P2gH389cG3jZO17rpyXed8zPodXGM9eW9vNtjYRgW
	bC5NHMKfLoT9GiDhw14v8gYHmTRf40xfn20g70zVecrcEN7JiDZtX/kw8XkS30b7xn3b5HbFpDb
	dHc1OvwIgUtvQmQKX
X-Received: by 2002:a05:600c:a09:b0:4a2:1a:a129 with SMTP id 5b1f17b1804b1-4bb88829115mr906473605e9.35.1796306132890;
        Thu, 03 Dec 2026 05:55:32 -0800 (PST)
Message-ID: <77540709-25b6-476f-ae7d-6aea50edbc61@suse.com>
Date: Thu, 3 Dec 2026 14:55:31 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 5/7] x86/p2m: invalidate EPT caches after flushing a
 nested p2m
To: chunjie.zhu@citrix.com
Cc: andrew.cooper3@citrix.com, anthony.perard@vates.tech,
 michal.orzel@amd.com, julien@xen.org, roger@xenproject.org,
 sstabellini@kernel.org, dpsmith@apertussolutions.com,
 Stephen.Cheng@citrix.com, xen-devel@lists.xenproject.org
References: <cover.1793254779.git.chunjie.zhu@citrix.com>
 <dd3d1b759658f8f084d4e0e694fc25c70904420d.1793254779.git.chunjie.zhu@citrix.com>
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
In-Reply-To: <dd3d1b759658f8f084d4e0e694fc25c70904420d.1793254779.git.chunjie.zhu@citrix.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-bad1c0/1796306133-BEAD8034-AF2EE22C/0/0
X-purgate-type: clean
X-purgate-size: 939
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 29.10.2026 07:26, chunjie.zhu@citrix.com wrote:
> --- a/xen/arch/x86/mm/p2m.c
> +++ b/xen/arch/x86/mm/p2m.c
> @@ -1425,6 +1425,17 @@ p2m_flush_table_locked(struct p2m_domain *p2m)
>              d->arch.paging.free_page(d, pg);
>      }
>      page_list_add(top, &p2m->pages);
> +
> +    /*
> +     * The root page is kept (so the EP4TA is unchanged) and the other tables
> +     * are freed for reuse, but INVVPID/ASID flushes don't cover the EPT
> +     * paging-structure caches or guest-physical mappings, which are tagged by
> +     * EP4TA.  Without an INVEPT, a walk can follow a cached pointer into a
> +     * freed (possibly reused or scrubbed) table.  vmx_vmenter_helper() does
> +     * the INVEPT on every pCPU's next VM entry.
> +     */
> +    if ( cpu_has_vmx && nestedhvm_enabled(d) )
> +        cpumask_setall(p2m_get_hostp2m(d)->ept.invalidate);

Cases like this one want using_vmx() used.

Jan

