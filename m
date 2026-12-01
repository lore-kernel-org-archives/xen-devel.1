Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA115606A31A
	for <xen-devel@archiver.kernel.org>; Tue,  1 Dec 2026 15:00:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=KyHROkea
Received: from list by lists.xenproject.org with outflank-mailman.1508652.1701534 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYPLB-0003hZ-Ci; Tue, 01 Dec 2026 15:00:21 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1508652.1701534; Tue, 01 Dec 2026 15:00:21 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYPLB-0003hS-A1; Tue, 01 Dec 2026 15:00:21 +0000
Received: by outflank-mailman (input) for mailman id 1508652;
 Tue, 01 Dec 2026 15:00:20 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xYPLA-0003hM-4g
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 15:00:20 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYPL9-006txT-Gz
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 16:00:19 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b0ee101-2eae-0a2a0a5409dd-0a2a4509db7e-20
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 16:00:19 +0100
Received: from [209.85.221.44] (helo=mail-wr1-f44.google.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b0ee103-be1a-0a2a45090019-d155dd2cc4cc-3
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 16:00:19 +0100
Received: by mail-wr1-f44.google.com with SMTP id
 ffacd0b85a97d-4a7b8abe209so9176797f8f.0
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 07:00:19 -0800 (PST)
Received: from ?IPV6:2003:ca:b72b:fefe:7cae:2734:b624:931a?
 (p200300cab72bfefe7cae2734b624931a.dip0.t-ipconnect.de.
 [2003:ca:b72b:fefe:7cae:2734:b624:931a])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb8538b09bsm1867215005e9.4.2026.12.01.07.00.17
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 01 Dec 2026 07:00:17 -0800 (PST)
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
        d=suse.com; s=google; t=1796137219; x=1796742019; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vJIp2b6gd6rTu1+UrYh3evLEWwXQ2NtK8p5wbXYmll4=;
        b=KyHROkeanaAvWWr1Zkcu5aQpZD2MeuijjJfMKpdwklN1s58hOtfBTOZBzPAo0IzBZO
         fT9zfuTiec4EchKcjOGTe6odxrdLEfj5R5VBEEOmmH/jdbOTlSMd8Mz2swi1Uq+deAso
         l8QarilSMsG0yB3/tT/nVpeTJPuDZVU+7hYa0ZdMogIW9gN+VU15pUe3rjnmbRyeGNjV
         1XBD8+xhZVPLuMsmVVsoIciVsCBxU6pqOBe/b9mbvMUIkVQbIhCVhyK3hm32iXkvVwBs
         VLg1czjtxDE7rNAhZ030xOvLdI+kNcx0RYZtHlLC847VCpkOg3m8dDRw0fwig2CH4gXZ
         racQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796137219; x=1796742019;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vJIp2b6gd6rTu1+UrYh3evLEWwXQ2NtK8p5wbXYmll4=;
        b=sHMlij++QBcVBiF/IkIe4c/O06Tf275ykl38AWDpj9qAPFRoC5ugam6wFBpA0PPkKI
         XV8BNePTOt2H0oH5dSVE8ijXBuMBAfXSo5b1658Z8eqmfdarIEVqeH0g3fpboYGDq7L4
         6CaSp6ndd+ybQ/OLqyAcBk252OeDHGw3Vj5X5z2JRoCC2Z/qcbqCiwotejusD9274q83
         ibz7YIg9+dKWc4yvXITTabBr2SuzZp298s2GCIeQ1meiqIzjSQpfGRZuzye/+RIClo3f
         C2nPujyi8SkUp3TUtf3Q4jmK/1riILf26eAscCqzLUtAruD3mNd+40Xxyqk9lg/89/l4
         3Cew==
X-Forwarded-Encrypted: i=1; AL+hErGLuFdb5JWw1V6ZWJ2Lyw8wFkL/G3LTzb1CMfR62kWhcVSEvlz0bcyKoIzZIAXj78SHi9QhwdDU6yk=@lists.xenproject.org
X-Gm-Message-State: APuU4Z/YOqGP5rcjztkhMLQHXkasDk4d2XZD0ZVDYt8a1UCVMOkgyh9t
	B+Xtc192ikRysK7Xk4iXBMTpu2wGGfoHkBdrKL48mtK66rzyio0Qth0dQQ7dAzWQuA==
X-Gm-Gg: AZFdTZcXR2costFDLaGDWLebInkq41Gi+sAMXmyCwGn/XW64N50DAk01ucjikUS8spO
	Gp5b+tNkowX8Q86Fn2JPC77CVVOht7LOdlxx8RgGfvV2YoMCu80ejsR6Amsr4FmbI+kk3ESIu/K
	q1dizRyTIXy/fOFZ2Cp8dr521SoIWho6YcP0oK8ATabLIa1BYIomOGuab6gJUT//YW5o9XsGQgO
	uiC2vUNTm9lPTQogDdu81/cfPvgQw4Kwqs1RJo2fO7xaUdiLRAiBdkPNWu0RZehWdfFj6Cyd00K
	qixLTXhCbQn1onVGX/r4oijuoXC/18od433JdqXeq4O8VWVB2Nlh1+NtHOlhtuXpSOsVJUmW1oC
	Bq1yCDGV12nTqH9rW51EA8pxqJT3/Y9WCV7NFBcOqKGokNaSIVQYh30Juk+LCy4V1q66ul4BhrR
	4fRbRjYhF3ClisIoa+jKL9HF3yugn+75a6VYyr4Ra6xD9jkiLo7U+XVnraNM5Coe/+X4hRLwVef
	YSJ46TkF0ip0dCtVhVSwb5ulz9CgwWWOMcDwK/PlHBMFMXgw8ad1tg/VsYHl1wc9uP5WBjN+zhB
	wrjbfDBcXUlvkvyrTIMVr694zyFm2us/n7lnPTQCBC5duT5OCQYfmepg3dBRJ8a1Fb+XA2+TAwn
	o2vQBcBMXKiGrOnPIbXVmhDYPoBPh8pre63PUj3z5dU72a7Pf5ZdrKY84Wnw5
X-Received: by 2002:a05:600c:3b88:b0:4a2:191f:7cbd with SMTP id 5b1f17b1804b1-4bb888078a8mr808256535e9.11.1796137218298;
        Tue, 01 Dec 2026 07:00:18 -0800 (PST)
Message-ID: <6c001ee4-906b-4213-a77b-44a250319a5c@suse.com>
Date: Tue, 1 Dec 2026 16:00:16 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 08/14] XSM: pass just SBDF to xsm_{,un}map_domain_irq()
To: Andrew Cooper <andrew.cooper3@citrix.com>
Cc: Daniel Smith <dpsmith@apertussolutions.com>,
 Teddy Astie <teddy.astie@vates.tech>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger@xenproject.org>,
 "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
References: <ef09b072-c935-459e-bf8b-81c96ff9cc46@suse.com>
 <f72a1f61-b258-4f7d-b61a-6ba04cb11207@suse.com>
 <a7790622-5daf-483e-8f04-ea2bbc27dff8@citrix.com>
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
In-Reply-To: <a7790622-5daf-483e-8f04-ea2bbc27dff8@citrix.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-bad1c0/1796137219-FD06B034-90F8896A/0/0
X-purgate-type: clean
X-purgate-size: 1980
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 01.12.2026 13:56, Andrew Cooper wrote:
> On 17/08/2026 9:54 am, Jan Beulich wrote:
>> @@ -1091,32 +1088,15 @@ static int cf_check flask_map_domain_irq
>>      return rc;
>>  }
>>  
>> -static int flask_unmap_domain_msi (
>> -    struct domain *d, int irq, const void *data, uint32_t *sid,
>> -    struct avc_audit_data *ad)
>> -{
>> -#ifdef CONFIG_HAS_PCI_MSI
>> -    const struct pci_dev *pdev = data;
>> -    uint32_t machine_bdf = (pdev->seg << 16) | (pdev->bus << 8) | pdev->devfn;
>> -
>> -    AVC_AUDIT_DATA_INIT(ad, DEV);
>> -    ad->device = machine_bdf;
>> -
>> -    return security_device_sid(machine_bdf, sid);
>> -#else
>> -    return -EINVAL;
>> -#endif
>> -}
>> -
>>  static int cf_check flask_unmap_domain_irq(
>> -    struct domain *d, int irq, const void *data)
>> +    struct domain *d, int irq, const pci_sbdf_t *sbdf)
>>  {
>>      uint32_t sid;
>>      int rc = -EPERM;
>>      struct avc_audit_data ad;
>>  
>> -    if ( irq >= nr_static_irqs && data )
>> -        rc = flask_unmap_domain_msi(d, irq, data, &sid, &ad);
>> +    if ( irq >= nr_static_irqs && sbdf )
>> +        rc = flask_map_domain_msi(d, irq, *sbdf, &sid, &ad);
>>      else
>>          rc = get_irq_sid(irq, &sid, &ad);
>>  
>>
> 
> From AI review:
> 
> - d068e967e8 (XSM: pass just SBDF), xen/arch/x86/irq.c in
> unmap_domain_pirq(): the argument changed from msi_desc ? msi_desc->dev
> : NULL to msi_desc ? &msi_desc->dev->sbdf : NULL. If msi_desc is set but
> msi_desc->dev is NULL, Flask used to fall back to get_irq_sid(). Now it
> gets a bogus non-NULL pointer. HPET and VT-d IOMMU interrupts have no
> dev, though it looks unlikely they can reach this path. msi_desc &&
> msi_desc->dev ? ... : NULL would keep the old behaviour.
While it noticed the HPET and IOMMU cases as special, it somehow didn't
manage to realize that we'd never expose HPET or IOMMU IRQs to guests.
Hence afaict there's no change in behavior here.

Jan

