Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73E26606A31F
	for <xen-devel@archiver.kernel.org>; Fri,  1 Jan 2027 11:39:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L60EIY72
Received: from list by lists.xenproject.org with outflank-mailman.1554272.1725061 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xjayQ-0004zW-V5; Fri, 01 Jan 2027 11:39:06 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1554272.1725061; Fri, 01 Jan 2027 11:39:06 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xjayQ-0004zL-Pw; Fri, 01 Jan 2027 11:39:06 +0000
Received: by outflank-mailman (input) for mailman id 1554272;
 Fri, 01 Jan 2027 11:39:05 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xjayP-0004zF-2D
 for xen-devel@lists.xenproject.org; Fri, 01 Jan 2027 11:39:05 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xjayN-00Bgi0-PZ
 for xen-devel@lists.xenproject.org; Fri, 01 Jan 2027 12:39:03 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b37903b-8faa-0a2a0a5109dd-0a2a450cd11e-20
 for <xen-devel@lists.xenproject.org>; Fri, 01 Jan 2027 12:39:03 +0100
Received: from [209.85.218.44] (helo=mail-ej1-f44.google.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b379057-f479-0a2a450c0019-d155da2ccdf1-3
 for <xen-devel@lists.xenproject.org>; Fri, 01 Jan 2027 12:39:03 +0100
Received: by mail-ej1-f44.google.com with SMTP id
 a640c23a62f3a-c599d98db65so1050826566b.1
 for <xen-devel@lists.xenproject.org>; Fri, 01 Jan 2027 03:39:03 -0800 (PST)
Received: from [192.168.1.6] (user-109-243-65-71.play-internet.pl.
 [109.243.65.71]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a65ec4fsm1183079766b.74.2027.01.01.03.39.01
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 01 Jan 2027 03:39:02 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1798803543; x=1799408343; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w61zGKOtKLB6sdKmq4hP9klq5737TOGyvgn5yhlrE5k=;
        b=L60EIY72VwdcbRnmX9uXdPDi3f7g8LdT9SaA6HWimklGuPH5jBvKqs7gTXMjD+ldHg
         1ipDed6xuZi8Rdcm+amfz4JfHBk+R2mCs20rlRkybt2VeXyjBAnHGvF+pc5Aou6Dw27u
         kfFCB7YDxzAwNuw6bGygPe3HbURGAVNqJh2HmqPN8cKTrS2LO5inP26CNAP2VrqmZ6jl
         4gsF4JZCiupbpIN8IpuRlKYcllhQ3OCJTbp+jeb5WLA8XG8InpaQv5eg2x4lZIArTWHQ
         p1KVw96Z/CLhXSmmlZ9jbck6kDw0GeBTppFUG5g12njyNHpPsGzTVAIjtPyy1xoR88Wf
         Jcrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798803543; x=1799408343;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w61zGKOtKLB6sdKmq4hP9klq5737TOGyvgn5yhlrE5k=;
        b=U12ZyHfQU60+dqDRXj8wmQn9GYSs3P/5BpMCEtKZYaLssCtJwjOmisa5sf5wdaJeud
         NRB7D6cGgkGYvfIrPjKViJWijAUPw7n+IazMSLBhcJ1fNAVhVFh7zdz6uQFlA3fO76/O
         qRwqs/R9Hf3o6huxAx9iaapGIOOHOLlwJepOlqWtYyzWJv/FEKZ56EbymoZ0OxJB2EDk
         92XRXyjZ00E9qe/EhJqbwwR57kmAExWU4Sq2Nn0oh7ktxQIxpNriOihnGILQSSl5SlX/
         +AO+DkS43t8C1xICWMjrdmgxrgzX/YLUm6gER3yxcEK1khEfxf3hA/6eIcgeFnf2NQ+w
         KvGw==
X-Forwarded-Encrypted: i=1; AL+hErFxn4fRPrcDptT3kKVlPKYb00JxBhPRX7zc0iMmxkilqfAgjaS0TcUWWzGZUkrIyRGZYCV01EoHzSE=@lists.xenproject.org
X-Gm-Message-State: AB4q+uF2ELgWc4Atxn30sr+2lZz/WdMHcB3seXNg4TyMTIqQVCpq2mWj
	siKQu0JfU3iH+91a29NvoMR2CgNxrWooiWL3X+N0FLSmSrPf78TE8t2W
X-Gm-Gg: AZFdTZf1xVEjc1H5/NVADQSfJp3y/kuoG3+9YY5p7KCzLRemGD4QVpCXiwxaIVA4pxl
	5jrboj26uUGQSS9kypQ5XlaC4iBRji4sLChX084E4aXh5LLAeSAzQLo/kYvOhXq4uy9WzkTxwl1
	f3/cj4cX/w9R+zwQsLoiZsOYzSreAm0/VaMulyakVOTfCKy9hs40/+Tr98BJr2iVsR1dP4xLwpb
	t4AA7xeYzDFqlCw2CvFqU+B1i9Fa3EWPnG9INa4p/pfVpOW7GzVE017mQQEZrVjjgjG9fWOL4LQ
	xxXlyly3sq9+f54iVxDbYmAosNjwKlBJ1EtBZJIwKuPldTwiqaOacSZIFtiQo8oqiTduJVZ7A5u
	q/Y+q3CnM3/6YceiE8Qc73EHb0oFsqvbyGQXp60boRdg5Sg8N4Zsbuqr8FYQjscwgQrcBkNWTLr
	uK9f2VC9mzc7JqgmiU2Mdupf2qMdgU67kR5KGgOz1ySNUFvKzulQZffYZ9EGYq7a9Ka5Yhn8GKX
	JRsIcXVHbX84WRA2U5zI7n/ju4igQN5mMqSPjmoZBIeqGJ4hGuU6Avygf3lMl+LCJzaR2VEc4RP
	mkRqGesior5El24HKzN9DgY3tABmSSWnuOOE9RjwRqs8Bv6KVsCJhuVY87Fjggst1GmqDIy9Fmt
	4q6iVKJG6lWxa1ETGHBZL7Q==
X-Received: by 2002:a17:907:3e0b:b0:c59:8939:43e4 with SMTP id a640c23a62f3a-c59ea811697mr1880348566b.19.1798803543139;
        Fri, 01 Jan 2027 03:39:03 -0800 (PST)
Message-ID: <3c75432c-0af1-41eb-9bb6-ddd1dfd7fa7d@gmail.com>
Date: Fri, 1 Jan 2027 12:39:01 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [XTF][PATCH v2 0/8] Add minimal RISC-V support
To: Baptiste Le Duc <baptiste.le-duc@vates.tech>,
 xen-devel@lists.xenproject.org
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jan@xenproject.org>,
 Julien Grall <julien@xen.org>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger.pau@amd.com>, Stefano Stabellini <sstabellini@kernel.org>,
 Alistair Francis <alistair.francis@wdc.com>,
 Connor Davis <connojdavis@gmail.com>, Hiago De Franco
 <hfranco@baylibre.com>, Michal Orzel <michal.orzel@arm.com>
References: <1798454137.8631fc262581453bbf619ec5b2062170.1a2bc3851060005ffa@vates.tech>
Content-Language: en-US
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
In-Reply-To: <1798454137.8631fc262581453bbf619ec5b2062170.1a2bc3851060005ffa@vates.tech>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-d25034/1798803543-77AD4A5B-3246D8AE/0/0
X-purgate-type: clean
X-purgate-size: 674
X-Spam-Status: No, score=-4.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/28/26 11:35 AM, Baptiste Le Duc wrote:
> XTF only builds for x86, so it can't be used to test Xen on RISC-V. This
> series makes the build system compatible with multiple architectures and
> adds enough RISC-V support to build a test image that Xen can boot as an
> RV64 guest.
> 
I am okay if XTF patch series will go first (before Xen will be ready to 
run it) but could you please add in cover letter information where to 
take Xen which could run RISC-V XTF guest? It isn't really needed for me 
as I know where I can take the patches and on top of which branch I have 
to apply them, but it is likely not true for everyone.

Thanks.

~ Oleksii

