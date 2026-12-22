Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4990606A6B4
	for <xen-devel@archiver.kernel.org>; Tue, 22 Dec 2026 15:48:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YCciSxS1
Received: from list by lists.xenproject.org with outflank-mailman.1545297.1720394 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xg268-00074f-C7; Tue, 22 Dec 2026 15:48:20 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1545297.1720394; Tue, 22 Dec 2026 15:48:20 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xg268-00074Y-90; Tue, 22 Dec 2026 15:48:20 +0000
Received: by outflank-mailman (input) for mailman id 1545297;
 Tue, 22 Dec 2026 15:48:19 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xg267-00074S-FY
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 15:48:19 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xg266-009aob-6M
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 16:48:18 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2a9bb5-2eae-0a2a0a5409dd-0a2a4508deee-32
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 16:48:18 +0100
Received: from [209.85.128.41] (helo=mail-wm1-f41.google.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2a9bc1-f659-0a2a45080019-d1558029dd0d-3
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 16:48:18 +0100
Received: by mail-wm1-f41.google.com with SMTP id
 5b1f17b1804b1-4bdc09f8e68so8832265e9.1
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 07:48:18 -0800 (PST)
Received: from [192.168.1.6] (user-109-243-65-71.play-internet.pl.
 [109.243.65.71]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae4f6307sm311707675e9.13.2026.12.22.07.48.16
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 22 Dec 2026 07:48:17 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1797954497; x=1798559297; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JzC9MiUncknLWdhgAQjrfVKBg588uqwRirjVBfS0ZMc=;
        b=YCciSxS1RbXsrPPd+ejxQxUljcuTk2OGjo/Hz8lU913UAy17j5uaHkgc8QVdznd1lZ
         KpbQBVsvmQD4v5VlzIKMhcqcn2STjOb08SeGGkRVnB+0e1GVZyA5gxvvHfoLNtED84Di
         eYdCbvN2EArCGU/0eM5H9gXqQ1zNwO+rL7XT6oVz5t1D38QkdzyH2inhmoU1AhGO9DJo
         /hImQRhQs/ROLreQZA07aTU7zKRYy0v7lF4NHQ7180lHtxm8BHzrQEhjpl/mIgoF7XPw
         pLFn3LMElLkrVQML5py+1TcXXm5rlg9jkvVcXK87bXt23RnIntNPOKv2/fyb8AxMZwI+
         ZoDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797954497; x=1798559297;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JzC9MiUncknLWdhgAQjrfVKBg588uqwRirjVBfS0ZMc=;
        b=GMTwquWO6l7Vr3RS4ow7F3BLN6O8GWI0SvDgCa6Ki/3/TI2PXSJn4I10LGS6oKPaUF
         9CslTHVhiIq3250uYybOQeiRyNSGrrybOXwm6OriopboQVcW2teCq+coBKSAQ7IFFL16
         HPFiYH+UTYMkORS+OBu6tKp7dz292DAgso2jYOdxG8h6FQ+P3u5J/T30hWRSsvZ+/uxI
         c88CV5QM3J5QQp6gpMYlA6V8ZQOobh9uCLXdCJyIR7KAP5elWvR82Ft+nZospFXx1LdV
         lodaIYS86YZmcYA4Qq+tOghpv/ToItQI3QkXrLEG00e335B23JUEMTC/O1bzYrE/WMKk
         k+3A==
X-Forwarded-Encrypted: i=1; AL+hErHi9Q48T11CFH9bf7fWlSRYMRhyya+UPhN+SlkACBLonSbE2ZfQ2mTGli6RvuMx1ztpxpaXr+wbT1w=@lists.xenproject.org
X-Gm-Message-State: AB4q+uFoaNwh1FioigsPzgzxk6yI/8pRbOGDf2bnGiRn62Lt6lTuL7L1
	WGeen+LtvjazbJFf0AdUfYOZuaLuLs0VA/vhWbt5bR0cbvklNpqnm4gL
X-Gm-Gg: AZFdTZc0uD6Qtpk7JZ/+jsIfrzWmT79tvvvB4SWMwxEKPC2a/MOgrjWwp5Epqcsjuo5
	16CyZc3inDAdHDeu8OqRgP5M7IeN6KRVYR1h6CnVM4r/tEDVvvix/1EHQ+scY86S9lbLBYpxnq4
	w7VVMuhF6Vcj2U9GjcnP2ZW8z3Oll+TTN4reVL53jkuW1M1NjOz2CZEb0q9jzVYFJzHOffLVgdl
	BL+kc1OSye5EbuXnbphIHTG0gOvAcXSWEDaSakHm7lEEdjcsL64WD8Gy1yqUCJWLMbrblWoA6pR
	LJ6Lqn/FOwg5fgWDs9fAeK2jMNhV2Q5zhE1oNkHtbDl7cN0kpvXr9dg+FyjA0Jf7nqfjVU37kmd
	FMxqFAeAu1G864co8HLW3nrM/orAVPrWAI9X33TNDafTAhum98L/QepzWjaZfKQBDsfaiD9xazZ
	Fe1NatpyZRtWJtnaIU/FUJcUXRTWMZIzOyf4dlcLkyTjj2A5Rh0VBoJeU0LoMWxg8bNKmSfUL8H
	QqX0RvgAsQrix2Sz6npVhALYknTZXQ195DflKtKyJPnW1aLiBArhfK/8MomT1/BLLK5FDxnl4+U
	nRXOuIPITdKLrC+bsy5jk4yzSBZzka/Tr0oFhSwoMdzPVV+MdZtu5L/wZWBQ4t0c6pdTi6wKi5j
	BH7DLHlh5soXJssV6ab49X+5tukC5C+NRUcT+g5u/MeYb
X-Received: by 2002:a05:600c:4e86:b0:4bb:741d:ea0 with SMTP id 5b1f17b1804b1-4bdcf8aa528mr50381545e9.17.1797954497294;
        Tue, 22 Dec 2026 07:48:17 -0800 (PST)
Message-ID: <62df9b00-dcfd-47d8-ae80-8568f594cd90@gmail.com>
Date: Tue, 22 Dec 2026 16:48:16 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 21/42] xen/riscv: add guest load emulation for trapped
 MMIO accesses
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
 <21be4f2eb080dde50e18c4d1c948570bdd01e27a.1794562488.git.oleksii.kurochko@gmail.com>
 <e96c54f3-4ef2-4942-9789-cbcefbe8b073@aol.com>
Content-Language: en-US
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
In-Reply-To: <e96c54f3-4ef2-4942-9789-cbcefbe8b073@aol.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-c1860d/1797954498-D715E87B-72976C45/0/0
X-purgate-type: clean
X-purgate-size: 1827
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/21/26 11:55 AM, Jan Beulich wrote:
> On 13.11.2026 16:48, Oleksii Kurochko wrote:
>> Implement emulate_load() on top of the decoding interface introduced by
>> the previous patch: fetch the trapped instruction, decode it, dispatch
>> the access to a registered MMIO handler via do_mmio(), write the result
>> back into the destination register and step over the instruction.
>>
>> Xen dispatches MMIO synchronously to an in-hypervisor handler, so unlike
>> KVM RISC-V there is no userspace exit/return step and no equivalent of
>> the kvm_io_bus_read() / KVM_EXIT_MMIO / kvm_riscv_vcpu_mmio_return()
>> split; the result is consumed in place.
>>
>> Sign and zero extension are done here rather than in the handlers: a
>> shift pair drops whatever lies above the access width in the value read
>> and, for a signed load, sign-extends it, so a handler need only report
>> the value it read.
>>
>> At the moment vINTC is the only backend registered with the MMIO
>> dispatch, so in practice this only covers vINTC traps. An access which
>> no handler claims currently crashes the domain; injecting an access
>> fault into the guest instead is left for later.
>>
>> Signed-off-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>
> Acked-by: Jan Beulich <jan@xenproject.org>

Thanks. v5 will differ though: as suggested by Baptiste [1], an access 
the device rejects (-EIO) gets an access fault injected into the guest 
rather than crashing the domain, and the guest's XLEN is now obtained 
once, ahead of fetching the instruction, and passed to insn_fetch() as 
well. I'll therefore not carry the ack over unless you tell me it still 
stands.

[1] https://lore.kernel.org/xen-devel/b8653b55- 
a553-4555-81a9-386cf0b666ac@gmail.com/T/#m8157e32e78bb81eaf36014e0e32e4164867ae26f

~ oleksii

