Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19803606A322
	for <xen-devel@archiver.kernel.org>; Thu,  3 Dec 2026 16:02:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=QQ5zrTfP
Received: from list by lists.xenproject.org with outflank-mailman.1512696.1704656 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZ9GJ-0001Ws-6P; Thu, 03 Dec 2026 16:02:23 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1512696.1704656; Thu, 03 Dec 2026 16:02:23 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZ9GJ-0001Wk-3P; Thu, 03 Dec 2026 16:02:23 +0000
Received: by outflank-mailman (input) for mailman id 1512696;
 Thu, 03 Dec 2026 16:02:21 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xZ9GH-0001We-CN
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 16:02:21 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZ9GG-00Ggz5-OM
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 17:02:20 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b11928a-bab6-0a2a0a5309dd-0a2a4504e288-6
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 17:02:20 +0100
Received: from [209.85.128.50] (helo=mail-wm1-f50.google.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b11928c-b57f-0a2a45040019-d1558032e97f-3
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 17:02:20 +0100
Received: by mail-wm1-f50.google.com with SMTP id
 5b1f17b1804b1-4bb6ba3b244so147889595e9.3
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 08:02:20 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe0070470sm88540565e9.14.2026.12.03.08.02.19
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 03 Dec 2026 08:02:19 -0800 (PST)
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
        d=suse.com; s=google; t=1796313740; x=1796918540; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FdQxQ2hRUrDWL3UHge6LloYrqtfKDVAbFOyf9urbyvA=;
        b=QQ5zrTfPgkVut9chUy0y+0ukJ2pJs01lJF/W5MUGB2t/L7OpnXdic4a0Fgh/kCddKF
         6Qys5AP2hMhgycVOomo31paDSbrAS2BwoP5hyMQve502VisbTCpNnZ3r8ITjnGRsrc93
         Gn7m8mYjTuD7sd1vAQH+8gGFB3Qb2zoCb+57nYM94Vv9ubT8xtkPlb0a4I4uAMYpP9AW
         YaiIX5DWXsHsce9FHHmsAQ1HvBKwomfrfINrNKd+pVy/C+TP6muVjb9OlPeXs7aMZBKt
         0gJ7UfaG/OBsoGnGTZXLunqFLXZzn7usxIq7BlABKkg4maOhjk2QDoOpN+NA28nhpNBV
         by9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796313740; x=1796918540;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FdQxQ2hRUrDWL3UHge6LloYrqtfKDVAbFOyf9urbyvA=;
        b=sBNQtWmlbXb4KR7sMB2MhagFfCoHkhAtBzrHOO8Ffgjnyvq9Nue+Kqr1v8L/gL9pRf
         6s0gVaRM/WtMC+4MYteGvqZEETroY65rzaO2DPr+Ag0PD2RKCnMiAzOEqmfMRpVau0tw
         aqKPo4X7W9dL9qq6DxoDt1l5OVKcJ6MS3xiLEVbLsjwHAEwGbQPzs6r+Hzfk8bqL1z6Y
         J/GWf0pYnsILdMch/Y/U/Ct9t1qmiUYMLMjhsu7TTH6Cd06rh8/3jzl8K9dio6BBReU1
         8PHuK5YQLXigtgsuwt8piAdmgZs/ctlBBaGNOZotwqUqBkqqtp7nOCe4MLDcf6i76CmK
         kz4A==
X-Forwarded-Encrypted: i=1; AL+hErE+ollN6SRBbmu0VNoRBpYK4CfQUYBwF9CbWHQaOb7SBfxKaMDt8G7D6LiXdbenFS+5pkE9U5W/6HM=@lists.xenproject.org
X-Gm-Message-State: APuU4Z+MzCGooi+4Crogs6uanjXBdqjOC2hf40EF22/4Fu0MuKbtgFe+
	5YoMldK+MQQn0yuoPDf9GCBdvj64vp1Nir2p7vhvkCN6AiynRPQJOsZKosA7ML2sJA==
X-Gm-Gg: AZFdTZdpM39JIz9GByrOhMnbTtR0a8294FWVMK/zBE+Qs4E3wdqbJ4DcUeArjGeXRZV
	HTDdtHAJsZYWy69duzF6BWgIJBa4fsgnudTxUUPOnCE8FWxIEHf5F/qFGjnf0HWuxYnPTBLXAzQ
	n2yizaNuewRD4pHRlhUOSc9ZVNc/bDc4zoJ0Gt8AXslFN0ne1tr7SNYKDwbxpDnwHqsqAkMsx3W
	Nmw16jJIgJZnx7chr7a9UfjhAw/mIBYDj6Rh5uozmPevoPEeEv24M88kUfItWeG8DlDq4PCLuR9
	J+ZAs4+wDkXj8cJKMuRkKm8T/riQ+xMnHB+lMxkd6DDmJiSn081bRgeVjF80nTY2ZZOtS0Gr+xv
	mN7x546gYuRNcjji8shAC400ybU1CeStB6PJPMRt+muaEFWeUC01/UJjwGBRGb4iqEs1AkKb02v
	ibZwzPyJjjL5D+0qhller1ci8ULsyxFVLw0ceT6dMxQXO3H3MaJOvq2oz3UEOryiWMnnoeczrzy
	AwaLMyAmVqsYmYArRBJMeps7D4P2pL5QoveRm6KOGuXCiJuR0Kba00j5iP2Nb4i6j1XPPxtQ0IQ
	yokuVM5jOOWLImN61tnyc4E4345ul8RP4guzU3RtXm9IHb07XPypfU1b6unGMn4cQwgveUWIEUx
	quXTJrpD2PWFX98cu
X-Received: by 2002:a05:600c:4f4c:b0:4bb:8503:69f4 with SMTP id 5b1f17b1804b1-4bb888097a2mr1039903005e9.5.1796313739743;
        Thu, 03 Dec 2026 08:02:19 -0800 (PST)
Message-ID: <fa119f6b-24b8-408c-87fd-af6570cf7cd4@suse.com>
Date: Thu, 3 Dec 2026 17:02:18 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] x86emul: ADCX/ADOX/MOVDIRI don't permit 16-bit operand
 size
To: Andrew Cooper <andrew.cooper3@citrix.com>
Cc: Teddy Astie <teddy.astie@vates.tech>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
References: <5c4eaae9-52b8-4463-bef3-418f7f7899e0@suse.com>
 <e31b4f44-8913-4aac-9b68-6b5b45b9c18e@citrix.com>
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
In-Reply-To: <e31b4f44-8913-4aac-9b68-6b5b45b9c18e@citrix.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-ebf023/1796313740-C0CDFB50-167B3628/0/0
X-purgate-type: clean
X-purgate-size: 1689
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 03.12.2026 15:28, Andrew Cooper wrote:
> On 03/12/2026 1:49 pm, Jan Beulich wrote:
>> They use NP encodings, which means the 0x66 prefix doesn't affect operand
>> size.
>>
>> Fixes: 5ad98e3c7fa9 ("x86emul: support ADCX/ADOX")
>> Fixes: a9ecb9e780e2 ("x86emul: support MOVDIR{I,64B} insns")
>> Reported-by: Roger Pau Monné <roger.pau@amd.com>
>> Signed-off-by: Jan Beulich <jbeulich@suse.com>
> 
> Acked-by: Andrew Cooper <andrew.cooper3@citrix.com>

Thanks.

>> --- a/xen/arch/x86/x86_emulate/decode.c
>> +++ b/xen/arch/x86/x86_emulate/decode.c
>> @@ -920,9 +920,6 @@ decode_0f38(struct x86_emulate_state *s,
>>      case 0xf7 ... 0xf8:
>>      case 0xfa ... 0xff:
>>          s->op_bytes = 0;
>> -        /* fall through */
>> -    case 0xf6: /* adcx / adox */
>> -    case 0xf9: /* movdiri */
>>          ctxt->opcode |= MASK_INSR(s->vex.pfx, X86EMUL_OPC_PFX_MASK);
>>          break;
>>  
>> @@ -957,6 +954,13 @@ decode_0f38(struct x86_emulate_state *s,
>>              ctxt->opcode |= MASK_INSR(s->vex.pfx, X86EMUL_OPC_PFX_MASK);
>>          break;
>>  
>> +    case 0xf6: /* adcx / adox */
>> +    case 0xf9: /* movdiri */
>> +        if ( s->op_bytes == 2 )
>> +            s->op_bytes = 4;
>> +        ctxt->opcode |= MASK_INSR(s->vex.pfx, X86EMUL_OPC_PFX_MASK);
>> +        break;
>> +
>>      case X86EMUL_OPC_VEX_66(0, 0xe0) ...
>>           X86EMUL_OPC_VEX_66(0, 0xef): /* cmp<cc>xadd */
>>      case X86EMUL_OPC_VEX(0, 0xf2):    /* andn */
> 
> I fear we might want a more structured solution to this problem.  Simply
> reverting the op_bytes value feels fragile.

Right, just need to think of how such could look like.

Jan

