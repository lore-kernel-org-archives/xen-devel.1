Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B63E606A31A
	for <xen-devel@archiver.kernel.org>; Thu, 10 Dec 2026 07:42:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=MhdU//P2
Received: from list by lists.xenproject.org with outflank-mailman.1520824.1708379 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbYnJ-0003rD-Qo; Thu, 10 Dec 2026 07:42:25 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1520824.1708379; Thu, 10 Dec 2026 07:42:25 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbYnJ-0003r6-Mp; Thu, 10 Dec 2026 07:42:25 +0000
Received: by outflank-mailman (input) for mailman id 1520824;
 Thu, 10 Dec 2026 07:42:24 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xbYnI-0003qy-2L
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 07:42:24 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbYnG-000GrZ-OV
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 08:42:22 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b1a57db-bab6-0a2a0a5309dd-0a2a450cb3c6-6
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 08:42:22 +0100
Received: from [209.85.128.48] (helo=mail-wm1-f48.google.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b1a57de-f479-0a2a450c0019-d1558030cd6a-3
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 08:42:22 +0100
Received: by mail-wm1-f48.google.com with SMTP id
 5b1f17b1804b1-4bb64ef5a14so15246605e9.1
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 23:42:22 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc22d52ecbsm2664755e9.3.2026.12.09.23.42.21
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 09 Dec 2026 23:42:21 -0800 (PST)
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
        d=suse.com; s=google; t=1796888542; x=1797493342; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2rCVdxltaxVWEBpAfTz7knRK3T4Lkkm5AOYcRkyg9Vg=;
        b=MhdU//P2TR8AYkYCAY2mX676LhEPCjkwcMEgusbgkRJ8wfGoPpuuSLakBwlj8bjNY4
         n+JCEmKJi3Pcz+zC5crPxc3Ybz2o3450NC+NL26i43JGJ+dbuFHU3Djge37YC73LwHU5
         xcHsbM7IcxjOAaAhQl/mYBky2zHQxs8HSHQKdBqlg8aGT218BQNB/S8gjzjMP+imAVi5
         VKJqmFc/FinL3b5Tx6ekYtSQ/mL5PhGFrgF/40/CdjCErF3VSxCa8A7AMbuPOd1FY5ZB
         6zhq+6UpBK+pQe4D0ubZbMdfTcDyYy1sBcYnrYpkRujLU6Ge3hi59Y7TM0F9GFgOgdgk
         rE7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796888542; x=1797493342;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2rCVdxltaxVWEBpAfTz7knRK3T4Lkkm5AOYcRkyg9Vg=;
        b=ujKAXM8pikTzWwhRvKXzk+U692RnBhW4XGhHDc/5ODhziwqnd4T7Ly9tEwMPgbytMB
         8YmMNyl/cEWeTaM5PHXHHEQjLsQhxzeSEn+IYtc6WXML1mXMUlT3gQBORwbrDx+LbQwy
         lKqsSpq/KHR7l+zsHhzZPZjWQX3zyGxEeGVc0ykOgxCFrpsIJ+LLKXoAC+f19TttAUjs
         lC1gbo72gOPh/oyPtEP1ZtmbAVTl3hV4e6GgjUPLSUA6w75Nh0QdZXqpz6KrAuXbn72E
         B3rvBDW08inGcOhA15JfRPG2LtLrAMiQ8ybwNyItX8vPmo9w6mMg/g6rVneUHrRUkuCO
         kJ7Q==
X-Forwarded-Encrypted: i=1; AL+hErFzDyypTmqqqkw0KJpzQ6UCnVqcMeEeMboEi1m1pdcw4zyPmmNrE2mLNn8/+fTYKFPQPu7UBwP7Sy4=@lists.xenproject.org
X-Gm-Message-State: APuU4Z8Zey+gNO/1cDUjVSrQIcaaMxftkQwr353br9z2jvWjxIa9bbmY
	MFfRFm+emnUuPPE5aHF1XhPKJIhAM8FviU4Fs2iGzxu7J+xo1TxwFyDGdjt/Lze1sw==
X-Gm-Gg: AZFdTZcyt7eJqmVdNSUjvSBaRVj1X32eJwtRY7rnRKYAqaLDbC1GDxFr2zZts1vwkeu
	mqwzBJdiTqdh+qT6Qf0lVkNsKeHuuMmgfQ+TBKKa05CwpNQbECZ43Gtdw0CVIxxXjc4NgFkk7sc
	B/umtUsgQ1itlmKZQ1FBEPJekIumLM8wsVeFgXf2EM80pahCmRWcFpX4Hb69HdTT6jVjCu12uNc
	DSMEW2TY8F8jKqypgBInHwZF+jfEFGM73rv4oN1GileN6gvOfuvv0iFiodzuN/2BZQ+I+3KOokE
	ZTUbaKYikBt9gME1bsEZJ4lz2+FaD3RnEubr5lkMscWXDbUek66oJiFQu+D0Re7AxyfFL+IIZnv
	rO0Fn8b7SxECLm5uC6xCetG+EEV64+DxeUljq+ITfTOpi4rmqF/H5Xk1XJx2lfqBUayt5PXJ+TE
	4NfrgLLHHLLX07NdpWEWG6/NHsRFdrGs5l95WXoBjYtcWY/vl5s9HE68YJBLsX9YKe0y0zcG3qV
	tKmAF7WnqgIIa6jJH3lObQAvEqOBYv44Mb+71M1RfOpTJ0phEU/8eMeofmyMwGmvvXkxUF7Y65C
	E+ppTpc6fOGB2NMELSElQ/oKQ1mH0uK/whSNYoDEqm/AMStvuv962UXZNv0RTiqgefhXzNhIUs4
	iPKmU9FJLYq/iWeES+Q==
X-Received: by 2002:a05:600c:1986:b0:4bb:81b2:c801 with SMTP id 5b1f17b1804b1-4bc0ed26b08mr92522375e9.20.1796888542055;
        Wed, 09 Dec 2026 23:42:22 -0800 (PST)
Message-ID: <407c6d45-cf72-4e3b-a471-a3e106b83e26@suse.com>
Date: Thu, 10 Dec 2026 08:42:21 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] xen/amd/iommu: record the IOMMU and device flags for
 alias DeviceIDs
To: Stefano Stabellini <sstabellini@kernel.org>
Cc: Stefano Stabellini <stefano.stabellini@amd.com>,
 andrew.cooper3@citrix.com, roger@xenproject.org, jason.andryuk@amd.com,
 teddy.astie@vates.tech, xen-devel@lists.xenproject.org
References: <20261026235926.2105578-1-stefano.stabellini@amd.com>
 <20261027201425.2405102-1-stefano.stabellini@amd.com>
 <62c63672-91e6-46b5-923a-01fdb404f6d6@suse.com>
 <b9f066f7-b317-2dfa-582c-75604aa6d643@kernel.org>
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
In-Reply-To: <b9f066f7-b317-2dfa-582c-75604aa6d643@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-d25034/1796888542-024DFA5B-B64AE707/0/0
X-purgate-type: clean
X-purgate-size: 3128
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 10.12.2026 03:45, Stefano Stabellini wrote:
> On Thu, 3 Dec 2026, Jan Beulich wrote:
>> On 27.10.2026 21:14, Stefano Stabellini wrote:
>>> add_ivrs_mapping_entry() marks an alias DeviceID valid and may give it
>>> an interrupt remapping table, but records the IOMMU and the IVHD device
>>> flags only for the device using the alias.  If no IVHD entry names the
>>> alias DeviceID itself, amd_iommu_setup_device_table() passes a NULL
>>> IOMMU to amd_iommu_set_intremap_table(), which dereferences it at boot,
>>> and the alias's DTE, the one applying to requests using the alias, is
>>> set up without the device's pass-through and SysMgt settings.
>>>
>>> Give the alias the IOMMU and the device flags too, as was done before
>>> the interrupt remapping rework, and as Linux does.
>>>
>>> Fixes: a3713b97e8e1 ("AMD IOMMU: Rework of interrupt remapping")
>>> Signed-off-by: Stefano Stabellini <stefano.stabellini@amd.com>
>>> ---
>>> On v2, Jan asked about:
>>>
>>> - amd_iommu_alloc_intremap_table(): not reached for the alias, which
>>>   already has a table when interrupt remapping is on.  When it's off,
>>>   amd_iommu_set_intremap_table() doesn't use the IOMMU.
>>>
>>> - find_iommu_for_device(): before, an unnamed alias crashed at boot
>>>   with interrupt remapping on.  With it off, a device at the alias
>>>   failed to be added (-ENODEV), or got function 0's entry copied over
>>>   the alias's, losing its unity maps.  It now returns the alias's
>>>   IOMMU, and an IVMD naming the alias is applied instead of ignored.
>>>
>>> - amd_iommu_get_reserved_device_memory(): the alias is no longer
>>>   skipped.  For XENMEM_RDM_ALL its ranges are reported once under it,
>>>   not once per device using it.
>>>
>>> - Earlier vs later entries: later entries still win, so an alias entry
>>>   can now override the device flags of an earlier entry for the alias
>>>   itself.  The alias's IOMMU is asserted to match, as suggested.
>>>
>>> - Other fields: device_flags is now set for the alias.  The rest are
>>>   either the alias's own or already recorded for it; block_ats is
>>>   never set by alias entries, so using the alias's is OK.
>>
>> I don't understand this last part: I think it is a problem that block_ats
>> is never set for aliases. Taking amd_iommu_setup_domain_device() as
>> example, its (2nd) use of get_dma_requestor_id() may yield the alias ID.
>> Then the subsequent use_ats() may return true when the real BDF entry
>> hase .block_ats set.
> 
> I don't think that can happen.  block_ats is only ever set from
> ext_flags in add_ivrs_mapping_entry(), and only the two extended-entry
> parsers pass a non-zero ext_flags - both with alias_id == bdf, so the
> same call also marks ivrs_mappings[bdf] valid.  get_dma_requestor_id()
> returns bdf when bdf and its requestor ID are both valid, so for it to
> return the alias ID instead, no extended entry can have named bdf, and
> .block_ats is false there.

Oh, good point. With that bullet point extended slightly to mention this
aspect:
Reviewed-by: Jan Beulich <jbeulich@suse.com>

Jan

