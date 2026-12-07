Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91ED4606A31F
	for <xen-devel@archiver.kernel.org>; Mon,  7 Dec 2026 07:48:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Vrk8lOl8
Received: from list by lists.xenproject.org with outflank-mailman.1517067.1705851 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaTRf-0005YO-EO; Mon, 07 Dec 2026 07:47:35 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1517067.1705851; Mon, 07 Dec 2026 07:47:35 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaTRf-0005YH-Aq; Mon, 07 Dec 2026 07:47:35 +0000
Received: by outflank-mailman (input) for mailman id 1517067;
 Mon, 07 Dec 2026 07:47:34 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xaTRe-0005YB-AW
 for xen-devel@lists.xenproject.org; Mon, 07 Dec 2026 07:47:34 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xaTRd-007q8S-GJ
 for xen-devel@lists.xenproject.org; Mon, 07 Dec 2026 08:47:33 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b166491-2eae-0a2a0a5409dd-0a2a450bb136-14
 for <xen-devel@lists.xenproject.org>; Mon, 07 Dec 2026 08:47:33 +0100
Received: from [209.85.128.50] (helo=mail-wm1-f50.google.com)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b166495-b7e8-0a2a450b0019-d1558032c53d-3
 for <xen-devel@lists.xenproject.org>; Mon, 07 Dec 2026 08:47:33 +0100
Received: by mail-wm1-f50.google.com with SMTP id
 5b1f17b1804b1-4bb5b8ef642so31425265e9.1
 for <xen-devel@lists.xenproject.org>; Sun, 06 Dec 2026 23:47:33 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbea09a089sm514130675e9.1.2026.12.06.23.47.32
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sun, 06 Dec 2026 23:47:32 -0800 (PST)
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
        d=suse.com; s=google; t=1796629653; x=1797234453; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=im8RGpjhFJv4eloJBLWk+c5NzGrJ16s+CLA1KzCImYM=;
        b=Vrk8lOl8y6lM4RweKJhP93RNLhsyBIDsa8G1BHAu2WPHVCrmG7mgtb7hKAIBXtMGkq
         yD+Lo4oz9ISbUbrMNWLQtXyG77HuRSzhEgFZy8+xGB7f1rH/0fl89t2dYKdlaI0VhCCw
         LT6qieHsxJeBGQCk/HhtobUkl2UeLkVT2f41+0Y6S8XgWiykUQ9IFsSe9AeAXHT0JFnu
         DNr1aWxjOyF91Ld6iuxJsramhdN+9n5BBk3STc8gyTMIOTzHxfD7MOrUVlz+o40N/F2v
         BlLr/Sr5TRkXf9jxacUMZUVpxPShLaMln29GRiZZhVDsEeRCMQEG5VFDKeaCj/6JrGAA
         /q9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796629653; x=1797234453;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=im8RGpjhFJv4eloJBLWk+c5NzGrJ16s+CLA1KzCImYM=;
        b=CbaeWiKiHTwkOGU8yvuuVB+t9bkSu6ezaMwJ41iNFYfMXsju9h37HdC0WZvsmu2vNJ
         J1Sqkke2EIqOsqbR9awxNzGA93YDeJa1hfUB/Vw/PRrsVORADyAV7c7zbBOpcTZ9clyl
         k83ChfILXJxwI4eYPo1yqcRXX4j6iIv5f0VZkR2viiiHYDrcAI3ugf5ydYAm9GbRe/nS
         61ChiHSDktfrH9FFkrjMgHwA/Cbe93XrGdadk6DrbKRV/s2AEq+XBHsJHU/2q5DDDl9b
         uE+wR0hy3K40XFtbJc/LXFjPVSIT8fubBxF9Gynmz8D9P+tYMiTKfOTqMEJwtjk0I4hu
         MpVQ==
X-Forwarded-Encrypted: i=1; AL+hErGEYuHNMnoyXYOTfcOnlorJRRFYWwn+MgBBWqGmQ9NTsgRUAiUJtpgvz7fCzswuOaqgD78sye5l2C0=@lists.xenproject.org
X-Gm-Message-State: APuU4Z90V+vbGiP9Mhz2ViKhCjpDwj1tSwCHvRWgLenCQgQ68J1fsmAF
	7A4LhAjjrSiijY6kAPWkdOYYDX3eAwcBSICnkFyDeEkseOJUfjsNMLzu+pA2Jq89uA==
X-Gm-Gg: AZFdTZeHkqMFStYs8CpSReE1SlvJCK+cUh9ljgokIxT5Mug66BHhB14ZGAxfLyQyXWx
	wqQmKd2R4mQ5tz2GjInrqOhVr4jO36fV0f6tB629PBCvBbSsMpHlTwsKQDywSEpXR0SsMkMWAz6
	smjICq9GjiEYq5f9RIrPJuWJ73UXZkz49b6yGohXmr+XhZnRBlZ4RTmI4oyT3UWsMiIfqdtc2bH
	3xm5MpOf5d10l5ALXg1j1v55RBJu7SmMJ59/hLXsEve13zE8EyXUgi21c5iFuNly79V6PNbTcaq
	5OzX4N/fbt8kCBXEW2GI20zHK9qc4O9EEzvIrZX0nFv8axWk3ED6MA9r+D5PiTJ8PeQwNIG9PBY
	fk0tcBa4a+dS6imIoTvrA3Z6nt8lIjE5CRajcp9fm0pp7nDGBVG+YMKeaO96Hbb1N4pjvc6IJrq
	v/ENQEWtT5EvUc9O3bQDl+wVefF0myFzkpjNIE1rTaTdCUWwcT+PVt1eYbNSsQ/hsYd/XKp2C2V
	1JmeoXYCPsTOfCQHGtaN6lql+PBvUCQV3sPPlcbUtq3vAaJ1chvQBXiFcELGn8XdeIMDxxo+zpE
	WM1teOUsYYBhJDPXI9LAg6pyh3sgmDvnQL0k6y669Tko0p27hVh12ihIibnLXjEzx1DF07sRogL
	QkJC82GWmUjIv5yNm
X-Received: by 2002:a05:600c:a085:b0:4bb:87f4:3674 with SMTP id 5b1f17b1804b1-4bbeb8ad65amr181767975e9.15.1796629652754;
        Sun, 06 Dec 2026 23:47:32 -0800 (PST)
Message-ID: <70b685eb-141c-4893-ae46-80e004f0de7d@suse.com>
Date: Mon, 7 Dec 2026 08:47:34 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] x86/nested-vmx: Report capabilities required by Hyper-V
 as L1
To: chunjie.zhu@citrix.com
Cc: andrew.cooper3@citrix.com, paul@xen.org, roger@xenproject.org,
 teddy.astie@vates.tech, xen-devel@lists.xenproject.org
References: <20261130083556.25391-1-chunjie.zhu@citrix.com>
 <97b8a006-e5b0-4b4b-9cbc-b806132cc6e6@suse.com>
 <20261207041657.320276-1-chunjie.zhu@citrix.com>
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
In-Reply-To: <20261207041657.320276-1-chunjie.zhu@citrix.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-42698a/1796629653-1B6D29EA-5FFC49AD/0/0
X-purgate-type: clean
X-purgate-size: 1142
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 07.12.2026 05:16, chunjie.zhu@citrix.com wrote:
> From: Chunjie Zhu <chunjie.zhu@citrix.com>
> On 30.11.2026 09:46, Jan Beulich wrote:
>>>     * Viridian: do not offer APIC register virtualisation or APIC
> 
>>>       virtualisation to a nested VMX guest.
> 
>>
> 
>> Why would this be?
> 
> 
> 
> nvmx and viridian give L1 inconsistent information.
> 
> 
> 
> nvmx_msr_read_intercept() does not offer APIC_REGISTER_VIRT or
> 
> VIRTUAL_INTR_DELIVERY to L1, see secondary controls 1-settings, in
> 
> nvmx_update_secondary_exec_control and nvmx_msr_read_intercept.
> 
> 
> 
> But the Viridian leaves are computed from the host's
> 
> cpu_has_vmx_apic_reg_virt, so on APICv capable hardware we would tell
> 
> Hyper-V that it doesn't need MSR based APIC access, and that
> 
> APIC overlay is in use, when the virtual VMX it sees has no such
> 
> support.  The patch makes the leaves match what nested VMX really
> 
> provides.

I don't follow you here, I'm afraid: What CPUID data L2 gets to see is
L1's responsibility. What Xen provides to L1 is (necessarily) computed
from host's cpu_has_*.

Jan

