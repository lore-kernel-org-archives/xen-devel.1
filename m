Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 380EC606A31F
	for <xen-devel@archiver.kernel.org>; Thu, 31 Dec 2026 16:46:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iwlVYoBC
Received: from list by lists.xenproject.org with outflank-mailman.1553760.1725009 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xjJIH-0006fA-H1; Thu, 31 Dec 2026 16:46:25 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1553760.1725009; Thu, 31 Dec 2026 16:46:25 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xjJIH-0006f3-EP; Thu, 31 Dec 2026 16:46:25 +0000
Received: by outflank-mailman (input) for mailman id 1553760;
 Thu, 31 Dec 2026 16:46:24 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xjJIF-0006ew-Vd
 for xen-devel@lists.xenproject.org; Thu, 31 Dec 2026 16:46:23 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xjJIF-00CIuQ-8k
 for xen-devel@lists.xenproject.org; Thu, 31 Dec 2026 17:46:23 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b3686cc-2eae-0a2a0a5409dd-0a2a450cd058-20
 for <xen-devel@lists.xenproject.org>; Thu, 31 Dec 2026 17:46:23 +0100
Received: from [209.85.167.46] (helo=mail-lf1-f46.google.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b3686de-f479-0a2a450c0019-d155a72ec947-3
 for <xen-devel@lists.xenproject.org>; Thu, 31 Dec 2026 17:46:23 +0100
Received: by mail-lf1-f46.google.com with SMTP id
 2adb3069b0e04-5c5c670079bso4731320e87.3
 for <xen-devel@lists.xenproject.org>; Thu, 31 Dec 2026 08:46:23 -0800 (PST)
Received: from [192.168.1.6] (user-109-243-65-71.play-internet.pl.
 [109.243.65.71]) by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c5ae8cf7b0sm5185218e87.77.2026.12.31.08.46.21
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 31 Dec 2026 08:46:22 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1798735582; x=1799340382; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZvI8FdjrorURvcTF5jMxWcaM6O2JuGQyoHDE6+Eu/KM=;
        b=iwlVYoBCvh3bdqyU59yD5fBUSYSOddN+RMzgul3yk/zlGn7ymHINgwAYNRN/vgd1TX
         fW2317/EdNx1m56LSqxMSdKu9ObvXRrXJnwI+7/neQLuyFqsDpip+/cHwK9MqL+hNQNs
         g+L/G1UgKbqQbwxtboD37ONADwlSqxv3Tn+csdCaUjS3TeMWDkH+TuamFNzVQ7Qek+CB
         8YFffT5DYhW+2+iKSHtiUogJ8SFtxALdNKjndADn420G5pvAbmVDZuFYSElKto2ZpZkn
         /93YzxQ7vGDq3b8xLe0J2xOauE+tIp7w94QyyVmdPHfVyd7XcrOrc2PcRnMkHAdTd6W8
         jKtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798735582; x=1799340382;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZvI8FdjrorURvcTF5jMxWcaM6O2JuGQyoHDE6+Eu/KM=;
        b=OqS2QyYeCCOUA29FRzAZ7Ii+xlFqLjm7mRmmR/BGAGrNPK6xBcHOBn4QYn2s5cYIbl
         pOe+Gb6D7L/Wp0XCS3j41ca3S3Bi/bgjf+XiQbsJ26S6VBbm8jjZGn8GWHxJjoSz52Gm
         DzEr2uejHe/CutFmmGuglKaOVnomsrG63gtbx5PspZiAWjDBFVHRSNVQMoHJuYBdiqh2
         NWuPd1TQhP0CwRxPHRTEyAct54agRRqwpW74NOrMNRiUHB70u4yhyFmXjoM0TPKPn6hq
         vDR2eHEx9UzEzDoEJmwgatL8Bo4vQjTzCpBVtu8w7PcX6evn6x4ij/UOp9MOLpX7qhT6
         n1og==
X-Gm-Message-State: AB4q+uEI+3BlfOTdWX/YSW/c4AdMDHWWjrPDmiouS9/Mk3SqXblDkbOE
	glU+nm2Az4MzUOtFt6kGBBVMMl1X16HjYDccAHLdWJXVyNb08to7s5R6
X-Gm-Gg: AZFdTZdqrr0OPMyWvDaQHoseZl4XZAj7Go39+JXeYHQnAuSccRJrftWiJCdt75prRlx
	ZhgqXyypS5UPu3Bh4HK/xq7AJS0uPBIjF8LzxNE61W0K1ZoJPZamtm2Q9vBw3zURXdGqerWUb9j
	Exzq6yu9bb9cKKmOAGbiKCGgCkTMXWUkpn9UWjVWPDtnHYLUvHliWF1GmiCcDnsjsJpTnWM9Ewa
	qkHGzENXfD+m/QtV63J/3TAybJa9GOYA1s2/0lqaIJ5Jd5y2SAsEDNf7WLfJMkLZVaKCceFv44/
	fT9KIcopAr9d0gfVGwqR0qI+MwCIQJ7O+xGe1ikLh0AEEkdUrdjmCSj9L2UwgnuX9PEUPhfzHov
	DnEwbNPkRFOKE16KlNn4Oz4P4qVF7EyRJKZ0HCU04pq7vl3Xukl1R3xKlJ1NyhHeIyAxZGqari+
	mYy/rO1R5q+T2a2WxwnjFnuLlbBrRKBKBTUSWKQE10h0otuYm38+GEFgsMxDaFlVDiMTwtT7i/y
	p0dvXAHZemvRdaPh/UuPCGphGnV/p0EO8R65gFoa3zu6vNyAYe8FUewiKc3+5XSgHVBUdR5ctM+
	QmknOKULZtuBl4oOctm8glsuiGE0g5Iv+Ul29e3GO5DSG1NNF5o/hW643vU1I7DRAUl2FXvOWOA
	VMkvgDeGixXUEFVeNf4zEeYluwePG5QoqxCfGCGhl3JD+bA==
X-Received: by 2002:a05:6512:a359:b0:5c7:73bb:cf09 with SMTP id 2adb3069b0e04-5c773bbd06amr284751e87.3.1798735582303;
        Thu, 31 Dec 2026 08:46:22 -0800 (PST)
Message-ID: <686da14a-8aa0-475c-ae8a-d2427aefa61c@gmail.com>
Date: Thu, 31 Dec 2026 17:46:20 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 11/39] xen/riscv: extend exception tables with type and
 data fields
To: Baptiste Le Duc <baptiste.le-duc@vates.tech>
Cc: xen-devel@lists.xenproject.org,
 Alistair Francis <alistair.francis@wdc.com>,
 Connor Davis <connojdavis@gmail.com>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jan@xenproject.org>,
 Julien Grall <julien@xen.org>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger.pau@amd.com>, Stefano Stabellini <sstabellini@kernel.org>
References: <cover.1798106449.git.oleksii.kurochko@gmail.com>
 <011ef2953423844965b8d83b36ce95c3370e3bff.1798106449.git.oleksii.kurochko@gmail.com>
 <1798731803.8631fc262581453bbf619ec5b2062170.1a2ccc52cb40005f1c@vates.tech>
Content-Language: en-US
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
In-Reply-To: <1798731803.8631fc262581453bbf619ec5b2062170.1a2ccc52cb40005f1c@vates.tech>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-d25034/1798735583-00CCBA5B-70D8B40D/0/0
X-purgate-type: clean
X-purgate-size: 644
X-Spam-Status: No, score=-9.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/31/26 4:43 PM, Baptiste Le Duc wrote:
>> [ ... 364 lines skipped ... ]
>> --- a/xen/arch/riscv/include/asm/processor.h
>> +++ b/xen/arch/riscv/include/asm/processor.h
>> @@ -12,7 +12,19 @@
>>   
>>   #ifndef __ASSEMBLER__
>>   
>> -/* On stack VCPU state */
>> +/*
>> + * On stack VCPU state.
> Nit: as you're already touching this comment, "On stack VCPU state"
> isn't quite right: the frame holds Xen's own registers when the trap was
> taken in Xen context like hlvx instruction, which is precisely the case
> the exception table is for. Maybe "On stack register state" would be
> better?
> 

Ack.

~ Oleksii

