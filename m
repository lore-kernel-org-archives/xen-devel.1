Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD6A5606A31A
	for <xen-devel@archiver.kernel.org>; Tue, 22 Dec 2026 12:54:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bi0IxwI6
Received: from list by lists.xenproject.org with outflank-mailman.1545108.1720241 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfzNd-0001GO-Pq; Tue, 22 Dec 2026 12:54:13 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1545108.1720241; Tue, 22 Dec 2026 12:54:13 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfzNd-0001GH-MU; Tue, 22 Dec 2026 12:54:13 +0000
Received: by outflank-mailman (input) for mailman id 1545108;
 Tue, 22 Dec 2026 12:54:11 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xfzNb-0001GB-QH
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 12:54:11 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfzNb-003prW-6k
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 13:54:11 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2a72e8-bab6-0a2a0a5309dd-0a2a4504ac40-28
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 13:54:11 +0100
Received: from [209.85.221.48] (helo=mail-wr1-f48.google.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2a72f3-b57f-0a2a45040019-d155dd30f13f-3
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 13:54:11 +0100
Received: by mail-wr1-f48.google.com with SMTP id
 ffacd0b85a97d-4ef78b685b8so563445f8f.3
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 04:54:11 -0800 (PST)
Received: from [192.168.1.6] (user-109-243-65-71.play-internet.pl.
 [109.243.65.71]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f1379f6f89sm1546517f8f.52.2026.12.22.04.54.09
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 22 Dec 2026 04:54:10 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1797944050; x=1798548850; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=thQ3H/s9P12hmnN1lw8rbXeyLjwFC9SijqTR0T/QNr4=;
        b=Bi0IxwI6lEjSoAi7lGzS5VBLfRaUdH0t+AfnmzEcRBDOpQZNINy5CnhkWXtOUjYBxg
         MGQE1xA+XaDjuvcMRznJdC9Z946roj3P41IvTa9Rb0lgDWbDoR7YoEfuUA4eWsSyU2zp
         u3npO6GyHq/9dArcmiTD6/Z/+dzzHZxVctsI9yuE1aCdIXPt2sf9PSCznbfX3tuE540H
         c2EdN09mK0MszZvqSteCp6r/61UmFayxute19i3j/RkjpSLXhr8Q1S34zrHwe/gH5cQa
         bZ9d8TvFf9RdVALCjnp8Yf6pHNPhofzwwd379sgK3ZRqSZka1cepzEu5B4Cj09fzHK7u
         IICQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797944050; x=1798548850;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=thQ3H/s9P12hmnN1lw8rbXeyLjwFC9SijqTR0T/QNr4=;
        b=ILSqW4BWthAhazU+3QPwGH3wbSrd4fYwbxY09TeEuorrXOXK3pN1HZoWKfkMW8LLQb
         w/FVgkd5p2k44Bhe9apu8W+fwfA96RjvL65+9kHs92cN/mEuaGOZiKvuES3kBJ405L89
         239NelHqUgbq51Q5NvfCGhpmVhFH4xMKUotK1pRVuVRcU+1bBn8r26nz2LclD5oV1DJ8
         9G7OSOCxIbkEnRAv0TFb0NwPBIJE925nxTwlrjfIoZI3M+N1jf3lsLtf/8X7y4UXnhnV
         1gY/su90xKcwkT9y1/ioOlbGmjB4rMZ54zO2ZqZz1VX5fCcrlkAjugJO9HbPYSe66im0
         Nwag==
X-Forwarded-Encrypted: i=1; AL+hErEWWuYAn8xal4HHAbx39Z5Qu4Z3SNAtcyRro5Pun7WUTKL3u9g8Sm6kUEYam8QH/OiYNRwNEedzSuo=@lists.xenproject.org
X-Gm-Message-State: AB4q+uEN3HnawNeW/alg/Aoc9i2JY7JJ5+F5QCMQ4a7FLrJ4udYHUddT
	yBKMwn/ROte5vZRN4v1Oglf06o62piJrCs6k6uwJADOPuAvVWYpQQbmK
X-Gm-Gg: AZFdTZe9h8hGKw/T5XMfJnRSE7eAm1PQU1GgtDkm5CWEMgFmyOhLunINyzZEziqGPH+
	PWiPwIW+Fq0Y7600b4FmNacHm3LIJR2B1yonM/26B+PPWTuM2C1ccCaJgVOU++i7Mi2CewXVk/p
	nYet/UYGhJGadusoXHON4dR2e8Z2psH1//JryNjlXj3G4H1EztidrOT7N01GKgokAj/0HbMU9ZA
	cFAzyVXDXnCfKAClLbL3+yvXp2s8fqEB76iaIPzi+dBK1eHjMFGq6bt1o43ETkFG6qpMfbbnVjj
	ZRiXBs+boOFzxll6NU2Za8+c+oIKi4WSi3FYNmGeTZSpyjtiI5o8l3F2KGGCoMMUtqh4ZbwxQ0D
	hYHXfnDspcsaZuyyICStinUKi4PexUL+IKF51UvvAmM5yZEE3WK/5fmoBtBg+nLqUvUv59D8PKV
	d96U+16DkiWBXOZ0o+c6P6E06cqQYPpJrNsN2E4o/N638X1TtSHVc+G+0RdPQqQ6RfydBr6v6la
	ggWOF/tv64KQgRMbDf5Z1q9z5Yr2S6qHn7iimo9jvB08w1+gCYOEWxjiwN8AYRcWCTtcBenhquq
	1fws4IXblW3V//a4N0seDWNI43PLb0NHlU0JQ53lweQ8xDbHw74VcaiNNG6NAqqzYS2SNEqaLm3
	VbGUO98Z0VKsixl+TC82Yf7s=
X-Received: by 2002:a5d:6f0d:0:b0:4ef:e29:3974 with SMTP id ffacd0b85a97d-4effb7a5b5cmr3337155f8f.3.1797944050584;
        Tue, 22 Dec 2026 04:54:10 -0800 (PST)
Message-ID: <3c670f5c-781a-4e0a-8d1b-853bac1b4c03@gmail.com>
Date: Tue, 22 Dec 2026 13:54:09 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 28/42] xen/riscv: introduce IMSIC h/w interrupt file
 attaching to vcpu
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
 <76f940e802db7ac8c4b02c3891678c3e5acb6971.1794562488.git.oleksii.kurochko@gmail.com>
 <4793d889-fbce-4aea-8d5d-2dd08c306ee5@aol.com>
Content-Language: en-US
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
In-Reply-To: <4793d889-fbce-4aea-8d5d-2dd08c306ee5@aol.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-ebf023/1797944051-530CDB50-61FBC95A/0/0
X-purgate-type: clean
X-purgate-size: 4028
X-Spam-Status: No, score=-8.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/21/26 12:23 PM, Jan Beulich wrote:
> On 13.11.2026 16:48, Oleksii Kurochko wrote:
>> @@ -435,6 +479,77 @@ int cf_check vcpu_imsic_init(struct vcpu *v)
>>       return 0;
>>   }
>>   
>> +/*
>> + * Arguments of the imsic_vsfile_local_*() helpers, which work on a guest
>> + * interrupt file of the pCPU they run on.
>> + */
>> +struct imsic_vsfile_data {
>> +    /* Guest interrupt file to work on, i.e. the hstatus.VGEIN selecting it. */
>> +    unsigned int hgei;
>> +    /* Number of 64-bit EIx groups to cover, see imsic_cfg.nr_eix. */
>> +    unsigned int nr_eix;
>> +};
>> +
>> +/* The state of this hart imsic_vsfile_select() changes. */
>> +struct imsic_vsfile_ctx {
>> +    unsigned long hstatus;
>> +    unsigned long vsiselect;
>> +};
>> +
>> +/*
>> + * vsiselect/vsireg only reach the guest interrupt file selected by
>> + * hstatus.VGEIN, so point VGEIN at file @hgei of this hart for the accesses
>> + * which follow. hstatus and vsiselect hold the state of the vCPU running on
>> + * this pCPU: save them into @ctx, for imsic_vsfile_deselect() to restore.
>> + */
>> +static void imsic_vsfile_select(unsigned int hgei,
>> +                                struct imsic_vsfile_ctx *ctx)
>> +{
>> +    unsigned long hstatus;
>> +
>> +    ctx->vsiselect = csr_read(CSR_VSISELECT);
>> +    ctx->hstatus = csr_read(CSR_HSTATUS);
>> +
>> +    hstatus = ctx->hstatus & ~HSTATUS_VGEIN;
>> +    hstatus |= MASK_INSR(hgei, HSTATUS_VGEIN);
>> +    csr_write(CSR_HSTATUS, hstatus);
>> +}
>> +
>> +static void imsic_vsfile_deselect(const struct imsic_vsfile_ctx *ctx)
>> +{
>> +    csr_write(CSR_HSTATUS, ctx->hstatus);
>> +    csr_write(CSR_VSISELECT, ctx->vsiselect);
>> +}
> 
> What does "deselect" mean here? Not "nothing is selected afterwards", aiui?
> Is "deselect" the right wording choice then? Else what guarantees that it's
> "nothing" which is selected, when you only restore a previously saved value?

Indeed it isn't: whatever was selected before, i.e. the file of the vCPU 
running on this pCPU if it has one, is selected again.

Also, I have in mind the following pairs:
A. imsic_vsfile_select() / imsic_vsfile_restore_selection()
B. imsic_vsfile_switch() / imsic_vsfile_switch_back()
C. imsic_vsfile_access_begin() / imsic_vsfile_access_end()

Option (C) looks good to me. What do you think? Any better suggestion?

> 
>> @@ -736,3 +851,109 @@ int __init vimsic_make_domu_dt_node(struct kernel_info *kinfo,
>>   
>>       return fdt_end_node(fdt);
>>   }
>> +
>> +/*
>> + * Take a h/w guest interrupt file on the pCPU @v runs on and make it the
>> + * vCPU's one.
>> + *
>> + * hstatus.VGEIN is deliberately left alone: it must only point at a file
>> + * which already holds the vCPU's interrupt state, and the file taken here is
>> + * zeroed, which is all the state only a vCPU which hasn't run yet has. Hence
>> + * it is up to the caller to set hstatus.VGEIN at the right moment, see
>> + * imsic_vsfile_set_vgein().
>> + *
>> + * Returns the id of the file, or 0, with the domain crashed, if none could be
>> + * taken.
>> + */
>> +static unsigned int imsic_vsfile_acquire(struct vcpu *v)
>> +{
>> +    unsigned int cpu = v->processor;
>> +    struct imsic_vsfile_data vsfile_data = { .nr_eix = imsic_cfg.nr_eix };
>> +    unsigned int vsfile_id;
>> +    int rc;
>> +
>> +    /* @v gets a file of the pCPU it runs on, which clears it below. */
>> +    ASSERT(cpu == smp_processor_id());
> 
> Is it the pCPU which clear the file (without us explicitly telling it to), or
> is it rather the code below which does the clearing? (Asking because the
> comment is a little odd for me to read.)

It's the code below: imsic_vsfile_local_clear() reaches the file through 
the CSRs, i.e. only a file of the pCPU executing it, whereas 
vgein_assign() takes one of v->processor. I'll reword the comment to:

/* @v's file is cleared below through the CSRs of this pCPU. */

Is it clearer now?

~ Oleksii

