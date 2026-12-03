Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21D99606A322
	for <xen-devel@archiver.kernel.org>; Thu,  3 Dec 2026 16:47:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=bKn7MUqX
Received: from list by lists.xenproject.org with outflank-mailman.1512742.1704674 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZ9y2-0000OR-LX; Thu, 03 Dec 2026 16:47:34 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1512742.1704674; Thu, 03 Dec 2026 16:47:34 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZ9y2-0000OK-If; Thu, 03 Dec 2026 16:47:34 +0000
Received: by outflank-mailman (input) for mailman id 1512742;
 Thu, 03 Dec 2026 16:47:33 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xZ9y1-0000N9-0P
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 16:47:33 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZ9y0-00CpXT-1y
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 17:47:32 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b119d0c-e002-0a2a0a5209dd-0a2a45069fae-30
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 17:47:31 +0100
Received: from [209.85.128.49] (helo=mail-wm1-f49.google.com)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b119d23-195a-0a2a45060019-d1558031edae-3
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 17:47:31 +0100
Received: by mail-wm1-f49.google.com with SMTP id
 5b1f17b1804b1-4bb85e07aadso175651305e9.1
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 08:47:31 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe00792dasm90196875e9.5.2026.12.03.08.47.30
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 03 Dec 2026 08:47:31 -0800 (PST)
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
        d=suse.com; s=google; t=1796316451; x=1796921251; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BMksC8y17FVsvt4fszhRmzuh0VF9y3Yf4x0Mvj7tSfE=;
        b=bKn7MUqXfabqTYu4NRNDq9LCfqESFhj5YNbECXOX3YPtF/jakw+k5QCtX6LLxeX4aM
         0I/DFWTp1OOOlKHhnCK13+vNGX3+jaezSnYY6iAd2PYOfBu1LAlUw8p38Dn4RaFgNMaB
         HVd5nXRUQ1/QjEkYHk8weU25ouYre0GTw5ffGgrfIrVFCAalmyWd1iC9O+e4xz9L3IKf
         Nprah1wQB2qBpbkY6alq9VEBGxlfG2Z+chm+UmSMYORyUHI29sRPMUCBB0f5Mayh6x7l
         MfawWMWZr30w42YN1YyWr/k9ZAsAgGflztrk86FYohpf2/G/mYcNeUjA411sHVpw12w+
         VnDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796316451; x=1796921251;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BMksC8y17FVsvt4fszhRmzuh0VF9y3Yf4x0Mvj7tSfE=;
        b=W+b+Q/eUq4+pMUsyxFXBshySp2bFskwHJboJT5aKyDZPPCpo/C/HMiPz9NvvQ+EdUA
         xgzP6vNN9InJtLAR4XjKDUWCsREaO22zzvdJnuLkgFg+Swl+p1lM6+9H/BPgx6i0O1zR
         b7xyyMPxcSCDljwwBn6duXd4cX7dsel7P1jTKUlyvKneGFZb/HSLokYPBBQCuS+sxbDx
         IPlzMP7vhBOvelkNVTbZvIPPKN2WoOS81MTX7RSinfQ6y1YUnJO8M2XGHCIv21gYL/k6
         lW0l40Gv7sXLCr2oRduYNoA9EeeCRUil3FSqnKeLHaqYddA7aTkOKjQZS7yeRmY/0ho+
         mH5g==
X-Forwarded-Encrypted: i=1; AL+hErGTs/mWERPAQtYT4Kt3743vtSgFm26SFFW6fD2eTf1myj8Gow3Uliel9RNXq8nhKFXrpMepU/K9Na8=@lists.xenproject.org
X-Gm-Message-State: APuU4Z9ruluUxjuqJXKzqKPWZrVV9DUemkYBme+02jwNXPnRR/aSxATM
	nbGYX+xIMeRyKXBfq0wlSfQFPE2S99Uh1VjiAY8j/d4x86Yv8v279e0VJHu+GiXmbg==
X-Gm-Gg: AZFdTZdmOoV7Kb6DS4Zde0wEt2GR7Tm5MZyo1V4Jnc+oms9eTtwP0n/bZ9Dt2EWVK1N
	WcCyImb0qKkunVytg6cq5I8omLqmz3CILMYsflXag4mgVsQgA/SF7CO+jlyD3weQF+81tSPTRBq
	zXXszfLomJtScV+wCTivSNrZ5eAWS91Wz3y+8QzbtIIaMRF8/X/dfWEH78jr8tD4s6XU8tJBE3+
	j9F7iteJ2U2ihvBmji/D0Lwz2WZB4opyp1fckdfQnoqCmyH63u3W8uXkKn9ngE40fTpvycWTdKV
	eXqBxUVs7mOQhkhWvrumr2pJ2x8GIvPC316r9xgG79L6/B/ig2xCcqlnUp6ridR8x6wY3DxdX9Q
	Z09R84KkMUIzoEwiLJrsC9Ayh7THruMM6w8s98iMIP8VywiP7S/qtdPgMgEN4sI52+VTEwm0xGZ
	BgLOMHsVUtLsB7NZvPzFe01lRRCV4dgHU8T7bFT0HFxFBACqunQfuKv1OPmBkA11Zb7D46qz9bG
	r2nYhfe+YnJMCUmvRIkQzcAIbz3EDHu86JP9Yquqr3+relZA7l8mtI0r1SYcPPwMWqmQXi/Sl6M
	LgkMI0Pj+2jWB3/sRWESTiKh19+RbZ7Wc2/kqUtj9seipokh8RCwlzGfiYPBYbqQiL/HqGy6YCt
	qAJnIYMdF3llMAH/i
X-Received: by 2002:a05:600c:3f0a:b0:4a5:75d2:c104 with SMTP id 5b1f17b1804b1-4bb8880cde7mr872623185e9.22.1796316451324;
        Thu, 03 Dec 2026 08:47:31 -0800 (PST)
Message-ID: <1ce4fc4a-0eed-47f1-804f-11034dc6ce08@suse.com>
Date: Thu, 3 Dec 2026 17:47:30 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v8 03/65] x86/svm: restore guest debug registers in
 svm_do_resume()
To: George Dunlap <gwd@xenproject.org>
Cc: Ross Lagerwall <ross.lagerwall@citrix.com>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 Jason Andryuk <jason.andryuk@amd.com>, Teddy Astie <teddy.astie@vates.tech>,
 xen-devel@lists.xenproject.org
References: <20261201-asi-hvm-v8-0-ccdab7ae3032@xenproject.org>
 <20261201-asi-hvm-v8-3-ccdab7ae3032@xenproject.org>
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
In-Reply-To: <20261201-asi-hvm-v8-3-ccdab7ae3032@xenproject.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-16d1c6/1796316451-FDA0C77B-B2FFBBA6/0/0
X-purgate-type: clean
X-purgate-size: 1174
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 02.12.2026 12:17, George Dunlap wrote:
> svm_ctxt_switch_to() restores the guest's debug registers when its DR7
> enables any of them, which also updates the VMCB.  Do it in
> svm_do_resume() instead, which follows it whenever the vCPU is
> scheduled in.
> 
> svm_do_resume() also runs when a vCPU keeps running on its pCPU
> (continue_running()), without svm_ctxt_switch_to().  Where the guest's
> debug registers are already loaded, the restore does nothing:
> flag_dr_dirty records that they are, and only svm_save_dr() clears it,
> from svm_ctxt_switch_from().
> 
> This prepares for moving VMCBs off the xenheap and behind the vCPU
> state window: svm_ctxt_switch_to() runs before write_ptbase(), where
> the incoming vCPU's VMCB need not be mapped.
> 
> Not yet run with a guest using debug registers.

Patch looks okay to me, but what is this doing in the commit message?
Aiui this is to indicate that the change wasn't actually tested with
debug registers used by a guest. That's okay as a post-commit-message
remark, but doesn't belong in the description imo. Hence I wonder
whether instead something else may have been meant here.

Jan

