Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF580606A33F
	for <xen-devel@archiver.kernel.org>; Tue, 22 Dec 2026 16:45:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MmqRpbTD
Received: from list by lists.xenproject.org with outflank-mailman.1545338.1720427 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xg2zL-0008Nv-Qa; Tue, 22 Dec 2026 16:45:23 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1545338.1720427; Tue, 22 Dec 2026 16:45:23 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xg2zL-0008No-Ni; Tue, 22 Dec 2026 16:45:23 +0000
Received: by outflank-mailman (input) for mailman id 1545338;
 Tue, 22 Dec 2026 16:45:22 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xg2zK-0008Ni-HS
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 16:45:22 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xg2zJ-003d2S-UG
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 17:45:21 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2aa910-2eae-0a2a0a5409dd-0a2a4501aa82-30
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 17:45:21 +0100
Received: from [209.85.221.48] (helo=mail-wr1-f48.google.com)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2aa921-5bcc-0a2a45010019-d155dd30ed71-3
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 17:45:21 +0100
Received: by mail-wr1-f48.google.com with SMTP id
 ffacd0b85a97d-4efce28383aso646818f8f.1
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 08:45:21 -0800 (PST)
Received: from [192.168.1.6] (user-109-243-65-71.play-internet.pl.
 [109.243.65.71]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efe04844c1sm15101783f8f.6.2026.12.22.08.45.20
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 22 Dec 2026 08:45:20 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:Content-Type:In-Reply-To:From:Content-Language:References:Cc:To:Subject:User-Agent:MIME-Version:Date:Message-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797957921; x=1798562721; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P1T6HEMqNAQyq/85BxWjM3d/Y7R70lGlGFdtLKoxp/4=;
        b=MmqRpbTDEWfm3hUyTH+35vDzVl+9VT1g89tAX4LtKUZ2Ui5nyE8FskjgZL8+m5bOdc
         s4cD0d3CGeCLf7qbetU/sB+kyfGDFUo1+ns7bAaDXuiZePktIKr+DAAFXC3EvjA/Syu8
         PMKlHZKVu/hVc80wIC9qnIuInA87U758WRx6HKu28SSrLTgUh0Vu2rZO0GvxEgjh2Nuh
         66nJxMvpQ0a3fCHvrCRLCoZNGMh37Xm14HcE40VYwk/JtGczIKeQ19ArH4BK3XucwH0I
         YNoL/uQIcEYEa1wDd+v6QxXZsQETEYEB0RrFHmLuyyZp5dRcuscxk5elS5EpAC1hb3d/
         gZgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797957921; x=1798562721;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P1T6HEMqNAQyq/85BxWjM3d/Y7R70lGlGFdtLKoxp/4=;
        b=qeveQ2LS7CJyYPsc88H5NkRTGAFB20ov5vSuiLgwhrEKRlnXgSMtqxqS6KrDwOyyEu
         jDUgHMLsMKNsvdd0wAj9bI4DdNL2kPUNITWRmJBCVKYB6gy1MTk06itFIQjkN3gyalNT
         ZTCkfvf2nmabMfWVl3fXZglBJq1dDc/Y+q/v2zDB2dDHykwLW7VePFedScgtoGePBObC
         YYnw+i4G2k8RJfaGBAft4/IiSMerqsS0NFtDMiBZNR6XV+38fGyJrf/9xFbeThqmxlx4
         FvzMgN1wEWUXUAcYJPuqtmXB1p4Gd8BlrR1VbsJ5P91oQy7VCY64OSN1VacMhTHW2quV
         H4pg==
X-Forwarded-Encrypted: i=1; AL+hErEFlYH1crhdX/dcm9HDjDl7uLYiSQzkx6dVxBUFJLfZY4rMcL9fsbl3L798ixiS0yw8rsSkte+tM5c=@lists.xenproject.org
X-Gm-Message-State: AB4q+uFZaE5zymGNn+My6WXwxcmLwjocBp3ZAde3moJIfmDSAF43q+S2
	V8xSMBpZ75LsUjRUK4nN6Y7LLxwIQEM1XN1r4TyjoCI9rk73txcyPt1c
X-Gm-Gg: AZFdTZf18Mb2/JEoO1pt3QAQAA2ARhUHJKyNozBcObo4jswXCBQgUl0UUAZ/oAQ0cuR
	h0X/eWSuh6TmsG0S1f1RUEvKCV66iIpVJBz+YJ0Ek9e7mkQElmOp7vwtjXXYwOe/xkj41ivC8FC
	tQw8tBHBkFDQTWcOCgIYziTs1+PZg05++KudjODe+lUybtm0sIhLnMHc2mVXXL7eRtNeBGC+nfJ
	yy8QCAWNcJLt98nVYGoT+DK2YfZbl7egm0x18ErPXNqPqDpud/1X03dxipWpF2IA20/SkCMI8Zr
	VcoXevwrm/bz1HknVHUqde4dqZr7uw9dA6a8bKMTeZ5IG8y33s78y+FHKMrVBNXU0Ge0983/DJT
	EGZsdlgWQM4TII3z5YqMOU72x0M96I7bAmKZhpSgsDFvktdcYWPDpUaXBUxJ1DurcICZsPDixK1
	uS8R/wzveqnxkbWvkpk6W66zm0Y7hOkz0+6ftZbyL4pSyb3G+DaBkY/2TzB7PFrif6T6GmvI+nT
	pq95BM/nZPWcejon9QouSyuweAKawNVOwQjiWfF70Y+MhoVCS/JVtbhOQZFIZsCNxGXfTIGHnTh
	V+85yRxY1EHwoWDtqSEx8pB+ubU89WqrhB6wbQ5Q3TIMCfa4IH27iRxOwzJqK1Mp3poX53hFP6G
	vi0REqwCa1LFOS53eZVfunQKICS3O7WLGTmKy39IaRy9Q
X-Received: by 2002:a05:6000:290c:b0:4eb:67e3:f272 with SMTP id ffacd0b85a97d-4f00dc0458amr4609994f8f.36.1797957921040;
        Tue, 22 Dec 2026 08:45:21 -0800 (PST)
Message-ID: <4b8c8324-42ac-4a8f-b6dd-ad76e4b7a0d7@gmail.com>
Date: Tue, 22 Dec 2026 17:45:19 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 31/42] xen/riscv: introduce imsic_migrate_vcpu()
To: Jan Beulich <jbeulich@aol.com>
Cc: Romain Caritey <Romain.Caritey@microchip.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Baptiste Le Duc <baptiste.le-duc@vates.tech>,
 Connor Davis <connojdavis@gmail.com>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Julien Grall <julien@xen.org>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 Stefano Stabellini <sstabellini@kernel.org>, xen-devel@lists.xenproject.org
References: <cover.1794562488.git.oleksii.kurochko@gmail.com>
 <9fc0a0e78859f22b93b2ed222c684425733676fd.1794562488.git.oleksii.kurochko@gmail.com>
 <b2609f1c-d424-4a4c-a0fb-390946a6283b@aol.com>
Content-Language: en-US
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
In-Reply-To: <b2609f1c-d424-4a4c-a0fb-390946a6283b@aol.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-d62444/1797957921-CB54D5FD-572792D6/0/0
X-purgate-type: clean
X-purgate-size: 1649
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/22/26 4:09 PM, Jan Beulich wrote:
> On 13.11.2026 16:48, Oleksii Kurochko wrote:
>> --- a/xen/arch/riscv/imsic.c
>> +++ b/xen/arch/riscv/imsic.c
>> @@ -1070,3 +1070,40 @@ void imsic_vsfile_attach(struct vcpu *v)
>>        */
>>       imsic_vsfile_set_vgein(v, hgei);
>>   }
>> +
>> +/*
>> + * Whether the h/w guest interrupt file of @v, the vCPU running on this pCPU,
>> + * belongs to another pCPU, i.e. has to be moved here by imsic_migrate_vcpu().
>> + * A vCPU without a h/w file has none to move.
>> + *
>> + * No lock is needed: vsfile_cpu of a running vCPU is changed only by the vCPU
>> + * itself, when it acquires a file in imsic_vsfile_attach().
>> + *
>> + * TODO: a s/w file, once supported, has to be moved too.
>> + */
>> +static bool imsic_vsfile_needs_move(const struct vcpu *v)
>> +{
>> +    unsigned int cpu = ACCESS_ONCE(v->arch.vimsic_state->vsfile_cpu);
>> +
>> +    ASSERT(v == current);
> Both here and ...
> 
>> +    return cpu != CPU_NONE && cpu != smp_processor_id();
>> +}
>> +
>> +/*
>> + * Make the h/w guest interrupt file of @v belong to the pCPU @v runs on.
>> + *
>> + * Has to be called by @v itself (see the ASSERT() below), right before it
>> + * enters the guest: as long as @v runs on this pCPU, it can neither run on
>> + * nor be moved to another one, so its file can't be in use elsewhere while
>> + * it is moved.
>> + */
>> +void imsic_migrate_vcpu(struct vcpu *v)
>> +{
>> +    ASSERT(v == current);
> ... here: Why are the parameters named "v" (and not "curr") then?

No good reason: they're always current, so I'll rename them to curr.

~ Oleksii

