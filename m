Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32178606A31A
	for <xen-devel@archiver.kernel.org>; Wed,  2 Dec 2026 07:20:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=SrHw0ghM
Received: from list by lists.xenproject.org with outflank-mailman.1509410.1702028 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYedO-00041P-3z; Wed, 02 Dec 2026 07:20:10 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1509410.1702028; Wed, 02 Dec 2026 07:20:10 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYedO-00041I-16; Wed, 02 Dec 2026 07:20:10 +0000
Received: by outflank-mailman (input) for mailman id 1509410;
 Wed, 02 Dec 2026 07:20:08 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xYedM-00041A-0e
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 07:20:08 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYedK-00ACnL-W6
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 08:20:07 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b0fc68e-bab6-0a2a0a5309dd-0a2a4504a682-42
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 08:20:06 +0100
Received: from [209.85.221.49] (helo=mail-wr1-f49.google.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b0fc6a6-b57f-0a2a45040019-d155dd31b54f-3
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 08:20:06 +0100
Received: by mail-wr1-f49.google.com with SMTP id
 ffacd0b85a97d-4c84abcb549so1910690f8f.1
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 23:20:06 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6a67f281sm72344808f8f.22.2026.12.01.23.20.05
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 01 Dec 2026 23:20:06 -0800 (PST)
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
        d=suse.com; s=google; t=1796196006; x=1796800806; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4igsdgDdPdcBUdGYxdiZp6DCmphq57r7dSqpJzZKeZA=;
        b=SrHw0ghMjZpzyIZteX50GtRuXRQS+GzxyeCTjsyoCVMQ89zUp9woXuTkuvJrO3SuiE
         d4ZKIPrsT5alImsPyiK8tQBkWk61+DQI5XyuwUIzoGrG9u6ZPaAhs6r9DOA95sp2znOl
         /X4ZfdLgBka4xy4jFJpFA2S+raFN3nmN/whFUdeWe/TkzNXQ+QsdFhs5G2mkkFB+tpYD
         XEi3747wzR8js6aYms0cCLM9i22GTDpTQPWEkQgYH1LefVyCuqBStmnKFqyZnAS8IUdo
         /KPDTbeTK5Eq4ed59ALgTnAM2+FqUuia1MoPSm8HdXt52WfT27aXClYQEcmsULiZj5PC
         AUww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796196006; x=1796800806;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4igsdgDdPdcBUdGYxdiZp6DCmphq57r7dSqpJzZKeZA=;
        b=amhzCVs3hsPkXocbQiZL8tiVmltTwFuvyLwNrPQTpxub14BTtdRH447AGGPXsmCkKE
         KAlrINXRKYSK4uvZWqyXwK/GDfbzci4FMaKiCSMruCugMPh8nzNj3Btno/2GqY6TOblk
         K21D9aWJXsM3Mkanw3C/1EtFR6l37aHZgHCMbU99z0i5hJeC37Hg7z19TggHg/p+OZid
         ckO+O6jEqhA7tb2NoEL3OJrRgeJUa4gXtVvRMW/fMIpYeleBDZzlvTjhToI0QqURze0V
         cwQnY/WjpusFvcW00+GGMAuWJohWl7/vMomji1nt7yeIiizr/JFqYlcxSUK/jtafsSJ9
         hbMQ==
X-Forwarded-Encrypted: i=1; AL+hErHK3XUiVerQfohv7PkFiDckuNDFs036+F/9Cka6gIcuTII/r0AM8HxgrvvlrAo6G00zzriLL524MCM=@lists.xenproject.org
X-Gm-Message-State: APuU4Z+DgmGERT2lT20tShZT5YuOZl7A2/6GTRgE2RZdiqdXZPNf8lcS
	rZrP3ksXNSZN3uE6Ef6rYj4ewZFumk/xZzpItOn9xqq29J41ELh6SccxfQFwGyCAzA==
X-Gm-Gg: AZFdTZfKlIqy/0fB1Klapzovio82PPcFptZDn57pPodErCicgnUou+cTubtQnX7ZgoZ
	ORTydN0GFl/RYcg9rp0g6YHJTBWL5W0YvSTqoeAJgFUGi2EpFUGigZfTl+IJZSAg1cp15I+efTU
	zU4J1ZLZsYccbgryLE2UEc6d7cEDgKJznE71grD1GNDznnY4xOeqZFctW1XN+8CTIk2DZb2JCrW
	o5PrFv/rawoK4+DYPJhV0Xw23SeR/d2nS5cm3Ua1y6xTu0CwmMhaDIzGKXbPZPUOUDHUd33GR7C
	7xz5fqnr/QjgfTbWTw1aBg+mRvxmJtrK0wyfw1zXNGtjT5ssLH7V02XzNEJwDSOpU2ZYYmzF9dO
	AJysWRureBi0gemA/Qpp/ymKGnFweHIMAtpKwxwpzDTT/u+BYseofyn6I0lx377Qkt0F8tJZJPn
	9zngS7DNqxDXAZqh4yJlQFuiK5vaMpQj719ZtASCXgurzSAc8cUeFOwCMIa3yqb45WI7054v9WD
	O0YBejnsXFRR4lP52KLX0mzNTBG99wCDxW5fc1zx7uoVK4mxC4+ANmBuzKptOQSdb6rWLDxXT/1
	xYYMoj6Xl9Dc4fAAWoWUUUz4nDzWTH8uCAvlUS3lriRufuOv8Lg++lGQ6sbZzgYl13Qzi8bt9XQ
	zAwIZnCjZvj76oRYRkb0VnBpAy9d2g8c2uqFi
X-Received: by 2002:a05:6000:4812:b0:4a9:1b17:4f34 with SMTP id ffacd0b85a97d-4abb57f7036mr70342559f8f.50.1796196006348;
        Tue, 01 Dec 2026 23:20:06 -0800 (PST)
Message-ID: <237340f5-a75f-48d6-baf8-daebd8083968@suse.com>
Date: Wed, 2 Dec 2026 08:20:05 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] xen: handle domain_shutdown() return values
To: Mykola Kvach <xakep.amatop@gmail.com>
Cc: Mykola Kvach <Mykola_Kvach@epam.com>,
 Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>,
 Bertrand Marquis <bertrand.marquis@arm.com>,
 Michal Orzel <michal.orzel@amd.com>,
 Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 Teddy Astie <teddy.astie@vates.tech>, Dario Faggioli <dfaggioli@suse.com>,
 Juergen Gross <jgross@suse.com>, George Dunlap <gwd@xenproject.org>,
 "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
References: <20261120160804.230032-1-mykola_kvach@epam.com>
 <23166d22-4d96-41c0-8da5-789fdc8b3cd7@suse.com>
 <CAGeoDV9wpYtgQJvL_ajGT8eZCzCt_BVm+niCXkps2WtdqoaCaw@mail.gmail.com>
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
In-Reply-To: <CAGeoDV9wpYtgQJvL_ajGT8eZCzCt_BVm+niCXkps2WtdqoaCaw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-ebf023/1796196006-53EC6B50-41017D16/0/0
X-purgate-type: clean
X-purgate-size: 3658
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 01.12.2026 21:21, Mykola Kvach wrote:
> On Mon, Nov 23, 2026 at 10:19 AM Jan Beulich <jbeulich@suse.com> wrote:
>> On 20.11.2026 17:08, Mykola Kvach wrote:
>>> --- a/xen/arch/x86/compat.c
>>> +++ b/xen/arch/x86/compat.c
>>> @@ -39,14 +39,11 @@ long do_sched_op_compat(int cmd, unsigned long arg)
>>>      case SCHEDOP_shutdown:
>>>          TRACE_TIME(TRC_SCHED_SHUTDOWN,
>>>                     current->domain->domain_id, current->vcpu_id, arg);
>>> -        domain_shutdown(current->domain, (u8)arg);
>>> -        break;
>>> +        return domain_shutdown(current->domain, (u8)arg);
>>>
>>>      default:
>>>          return -ENOSYS;
>>>      }
>>> -
>>> -    return 0;
>>>  }
>>
>> I'm not quite sure whether we ought to alter the behavior of this (very)
>> legacy hypercall. The case you mention in the description (shim) post-
>> dates this hypercall's replacement by many years.
> 
> I tested a cancelled suspend through the legacy hypercall with PV32
> and PV64 test guests. Without the shim, both saw 1. With the shim,
> they saw 0 before v2 and 1 with v2. I haven't found a released guest
> that relies on this, so the change is only for consistency: the newer
> sched_op already returns this value in shim mode.
> 
> If you prefer, I can drop this hunk, or limit it to passing through
> the result for SHUTDOWN_suspend.

Well, personally I'd prefer (as said) that this hypercall wouldn't be
altered in behavior. Yet both here and ...

>>> @@ -1750,12 +1754,16 @@ void hvm_triple_fault(void)
>>>      struct vcpu *v = current;
>>>      struct domain *d = v->domain;
>>>      u8 reason = d->arch.hvm.params[HVM_PARAM_TRIPLE_FAULT_REASON];
>>> +    int rc;
>>>
>>>      gprintk(XENLOG_ERR,
>>>              "Triple fault - invoking HVM shutdown action %d\n",
>>>              reason);
>>>      vcpu_show_execution_state(v);
>>> -    domain_shutdown(d, reason);
>>> +    rc = domain_shutdown(d, reason);
>>> +    if ( unlikely(rc < 0) )
>>> +        gprintk(XENLOG_ERR, "Failed to shut down after triple fault: %d\n",
>>> +                rc);
>>>  }
>>
>> Here and ...
>>
>>> --- a/xen/common/sched/core.c
>>> +++ b/xen/common/sched/core.c
>>> @@ -1588,6 +1588,7 @@ static void cf_check domain_watchdog_timeout(void *data)
>>>       */
>>>      struct domain *d = _p((unsigned long)data & PAGE_MASK);
>>>      unsigned int id = (unsigned long)data & ~PAGE_MASK;
>>> +    int rc;
>>>
>>>      BUILD_BUG_ON(alignof(*d) < PAGE_SIZE);
>>>
>>> @@ -1595,7 +1596,10 @@ static void cf_check domain_watchdog_timeout(void *data)
>>>          return;
>>>
>>>      printk("Watchdog timer %u fired for %pd\n", id, d);
>>> -    domain_shutdown(d, SHUTDOWN_watchdog);
>>> +    rc = domain_shutdown(d, SHUTDOWN_watchdog);
>>> +    if ( unlikely(rc) )
>>> +        printk(XENLOG_G_ERR "Watchdog timer %u failed to shut down %pd: %d\n",
>>> +               id, d, rc);
>>>  }
>>
>> ... here I wonder whether we shouldn't go farther than merely logging a
>> message. If the domain can't be "shut down", maybe it should be crashed?
> 
> domain_shutdown() can only fail in PV shim mode, where it forwards the
> request to L0. domain_crash() calls domain_shutdown() with
> SHUTDOWN_crash, which uses the same forwarding. So it would be a retry,
> not a separate fallback.
> 
> For the watchdog, I agree that a failed shutdown can leave the guest
> running. But a crash would make xl use on_crash instead of
> on_watchdog.
> 
> So I'd keep the log. If you still prefer a crash here, I'll add it.

... here other REST maintainers will want to voice an opinion, I think.

Jan

