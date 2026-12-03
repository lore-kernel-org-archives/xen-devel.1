Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BD8F606A322
	for <xen-devel@archiver.kernel.org>; Thu,  3 Dec 2026 16:24:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=daoul25h
Received: from list by lists.xenproject.org with outflank-mailman.1512719.1704664 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZ9bF-00050r-Uc; Thu, 03 Dec 2026 16:24:01 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1512719.1704664; Thu, 03 Dec 2026 16:24:01 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZ9bF-00050k-Rz; Thu, 03 Dec 2026 16:24:01 +0000
Received: by outflank-mailman (input) for mailman id 1512719;
 Thu, 03 Dec 2026 16:24:00 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xZ9bE-00050e-QD
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 16:24:00 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZ9bD-00Gkzn-Jw
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 17:23:59 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b119799-2eae-0a2a0a5409dd-0a2a4509caf4-10
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 17:23:59 +0100
Received: from [209.85.221.45] (helo=mail-wr1-f45.google.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b11979f-be1a-0a2a45090019-d155dd2dc589-3
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 17:23:59 +0100
Received: by mail-wr1-f45.google.com with SMTP id
 ffacd0b85a97d-4c8fef0a906so22905f8f.1
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 08:23:59 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d172e41d6asm43784f8f.25.2026.12.03.08.23.58
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 03 Dec 2026 08:23:58 -0800 (PST)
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
        d=suse.com; s=google; t=1796315039; x=1796919839; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MoT9w46pd8qk9ZHUSkWV76uhE+kxqnOVCHJneqGskp0=;
        b=daoul25h48X56uOp1bc7QxwH10yirHCXqieW6OcNzki8uoC+y9vqLVKZI/DNpYiHQL
         T8MLrDChcDCLL7Ox0uAjtCS0/utGDURqKXSkaPTncNXEl2kenw7fJE7DzR4m2bbgxQvQ
         0rp8BfrgwdKwobKFHyGH1XdCawm0C4jxzNHPvtDEgcYLr1RaoI9JeeRBq4e4aeQVAQHZ
         PwZJtlNX2k8jjiz4wBpIM02Hm1ybCN2oT7Sv8NP1zw4Lh5AayLaHp/bhhVQ0md36Y8cM
         kGiGWpSxWLnJrJyOHLSM4iodjyo7R7REfwurnebcvPKURjSCnXYi1zBOLUhT8GURmpDp
         NWlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796315039; x=1796919839;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MoT9w46pd8qk9ZHUSkWV76uhE+kxqnOVCHJneqGskp0=;
        b=CvJlVGnVqtdCdNCMqsSND6UzX2zvaaqkuDusOIXpbqv3KSHxBSn7ZyJsObtxX0diT4
         J4BsxrbGN/KFdFzM1bJaauoq0pwivo0FAtLwUaXZLj6f66FsoahO6k76SMFUACuTnhgc
         jHRBto4gySARjQQh9Zw89cs5V+sFLZTL7YcB+o3VWnLDURA11bdNIK3cw0VXuN7hk+CP
         0Vc6SHWpmUM6rkoFPmKiNiOgSNRbxe96o7RTqaoqo5NWDtM23nwqWConbVxeDV7R4Pk9
         mDcN4Omo9XUzF2a3nF23VyweniBLERchySdLbSXXWKFErZ+bjhf91atVCjnCc3ZTVjpW
         Bdew==
X-Forwarded-Encrypted: i=1; AL+hErGh1zll7QpZLlfWavt9FMkWOzIO7V2I3uhCx1ZlN/BDeVX4AN6LN3sGlLCgkdMGnAuUIuvrE0zgLmU=@lists.xenproject.org
X-Gm-Message-State: APuU4Z/tRTWhdLdTxQmTW85zg5EGSzBL0BSTrePklh1J4YX8/4aOigWD
	S29zZuncdwYYDiYKJoZ5rW+IBWepU+1QJrKSDs4PA7/usOSi4ZTqTec/bgbbymi0cg==
X-Gm-Gg: AZFdTZfoxKYcY6Payb+fZa9ya/i2LpTv28rLAikO1mS2K+frlWlC+E7euQkIOjlPYds
	iiFKUhm/ifCAqMK5+5OAoMQPTxJh7ZyaJtK3NMQWA6DCHdbezj1sj8wUIDCSol5WSZ4SfxKXJEo
	I0zZTOdWYJhYE4Qb22ijB/V0IHEicXcOzPjv4L9QgPTHVlAY5lIpOYzAofM/RTwnqcxilxnmhSM
	WauXrv4sicqQaF0uz1jvSPqT79zDQVK7QsMuBQucz253iQYKcIU7fVjELsWtqAPu/s/WfqkGAOx
	bCknZ1CRjYssFBbg/7F+sqZk8ynfTJu4uH8OsPry6KgyyHRIgedqyOcFRtNkkRj32TVPEF+kaqg
	Le3AaQvQNXFU+UACaPUti1Y4QWr6cM4Rhs9oWMFil+kHHF6BywB4g5rQCJYRdIbiLsXHSiMGBKD
	U/HE78gXS2PvAP7/GRipgYdcbEj+QmbvXKQIPts6dVT7pA7d2ImXbSlXvuJhob/8oFaOOvVF+Hg
	3uZvGaXIxdRmYQQxPkAc+abkqNPAvaUUVc5wjHt+Q3RYRwOaFDcd3q3nfoCvO6/WGDx1kdvIG97
	dZS0njKNN7dAeZvTuhK8gBzGhQkIT52eWxpgk89q21p39fHjRkCM6SL8Yx6qveU/ChAVUrvApeb
	b2ceU8Z2yL6KE1f+b
X-Received: by 2002:a05:6000:1841:b0:48e:6f76:de9d with SMTP id ffacd0b85a97d-4abb4c7ac1dmr101497246f8f.46.1796315038850;
        Thu, 03 Dec 2026 08:23:58 -0800 (PST)
Message-ID: <27b0b345-7f13-4cfc-87e6-0fc169f26ad3@suse.com>
Date: Thu, 3 Dec 2026 17:23:57 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v8 02/65] x86/svm: introduce SVM_MAP_VMCB() and
 SVM_UNMAP_VMCB()
To: George Dunlap <gwd@xenproject.org>
Cc: Ross Lagerwall <ross.lagerwall@citrix.com>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 Jason Andryuk <jason.andryuk@amd.com>, Teddy Astie <teddy.astie@vates.tech>,
 xen-devel@lists.xenproject.org
References: <20261201-asi-hvm-v8-0-ccdab7ae3032@xenproject.org>
 <20261201-asi-hvm-v8-2-ccdab7ae3032@xenproject.org>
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
In-Reply-To: <20261201-asi-hvm-v8-2-ccdab7ae3032@xenproject.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-bad1c0/1796315039-BC6CA034-9C71962B/0/0
X-purgate-type: clean
X-purgate-size: 2008
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 02.12.2026 12:17, George Dunlap wrote:
> Some accessors of a vCPU's VMCB can run with that vCPU paused, from
> another vCPU's context: context save/load, the segment and CPL getters,
> PAT/TSC/intercept updates reachable from toolstack operations, vm_event,
> the 'v' debug key, and construct_vmcb() itself, which runs before the
> vCPU ever entered guest context.  svm_nested_features_on_efer_update()
> is among them: it is reachable remotely via hvm_load_cpu_ctxt() ->
> svm_update_guest_efer().
> 
> Route them through the new SVM_MAP_VMCB() and SVM_UNMAP_VMCB();
> construct_vmcb() takes the VMCB from its caller.  svm_set_tsc_offset()
> needs both VMCBs rather than just the active one, so it maps them
> individually via SVM_MAP_VMCB_ONE().  A vCPU stays in nested guest mode
> across a deschedule or a pause, so this path can run remotely with the
> L2 VMCB active; guest mode does not imply v == current.  Hot vmexit-path
> accesses all have v == current and keep dereferencing svm->vmcb
> directly.
> 
> SVM_MAP_VMCB(), SVM_MAP_VMCB_ONE() and SVM_UNMAP_VMCB() are macros over
> svm_vmcb_map(), svm_vmcb_map_one() and svm_vmcb_unmap(), so that
> SVM_UNMAP_VMCB() can clear the caller's pointer, as
> VCPU_UNMAP_XSAVE_AREA() does.
> 
> No functional change: the helpers return the VMCB's existing address.
> They prepare for moving VMCBs off the xenheap, behind a mapping for use
> in their own vCPU's context only.
> 
> Assisted-by: Claude Code:claude-fable-5, Claude Code:claude-opus-5-5
> Signed-off-by: George Dunlap <gwd@xenproject.org>

Reviewed-by: Jan Beulich <jbeulich@suse.com>
prefereably with ...

> @@ -492,7 +506,7 @@ static int cf_check svm_load_vmcb_ctxt(struct vcpu *v, struct hvm_hw_cpu *ctxt)
>  
>  static unsigned cf_check int svm_get_interrupt_shadow(struct vcpu *v)
>  {
> -    struct vmcb *vmcb = v->arch.hvm.svm.vmcb;
> +    struct vmcb *vmcb = SVM_MAP_VMCB(v);

... const also added here (which I may do while committing).

Jan

