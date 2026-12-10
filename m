Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12600606A31A
	for <xen-devel@archiver.kernel.org>; Thu, 10 Dec 2026 18:01:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x/YPwVI+
Received: from list by lists.xenproject.org with outflank-mailman.1522610.1709737 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbiS8-000552-IA; Thu, 10 Dec 2026 18:01:12 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1522610.1709737; Thu, 10 Dec 2026 18:01:12 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbiS8-00054v-FY; Thu, 10 Dec 2026 18:01:12 +0000
Received: by outflank-mailman (input) for mailman id 1522610;
 Thu, 10 Dec 2026 18:01:11 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <dpsmith.dev@gmail.com>) id 1xbiS7-00054p-KN
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 18:01:11 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbiS5-00DtWn-VW
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 19:01:09 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <dpsmith.dev@gmail.com>)
 id 6b1ae8dd-e002-0a2a0a5209dd-0a2a450992b6-40
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 19:01:09 +0100
Received: from [209.85.222.170] (helo=mail-qk1-f170.google.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <dpsmith.dev@gmail.com>)
 id 6b1ae8e4-be1a-0a2a45090019-d155deaaa4a0-3
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 19:01:09 +0100
Received: by mail-qk1-f170.google.com with SMTP id
 af79cd13be357-94ac21de8efso7807885a.0
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 10:01:09 -0800 (PST)
Received: from [192.168.8.161] (static-98-117-59-134.bltmmd.fios.verizon.net.
 [98.117.59.134]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94ae5113766sm18002385a.43.2026.12.10.10.01.07
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 10 Dec 2026 10:01:07 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:Content-Type:In-Reply-To:From:Content-Language:References:To:Subject:User-Agent:MIME-Version:Date:Message-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796925668; x=1797530468; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DhvQiZBhpnFI3qkk4N5QKiE2lXqRvw+nTXcqJ847weo=;
        b=x/YPwVI+rmKblir/mheXulXkKf6T39y1jxcJwBHdNo3g0FLd16dwWqmxsKpb65WpDC
         +aV0cY9Lj++Zfr+wrACh+TYs77dNxb/kYoGlsYu46AVt773v7c3wN2nKl2boGdYfnfqW
         O2mmUtGbB9M+Ba25v+mGjQ9rmSUdhJJCdhauBb9Pnc8WG7j9Wkv540HxFv6RxhkXtNwW
         uWfNJMacnttAq64JA9/JBPGVI7EA7XWxfGyc6XtPnT248VLxTBhjIloEZyXZw8sDLMY9
         r1p0461AyCoCOWZ3PkqXanaljl1y26EuNezJ4HCW6nnyVV9pKnTRQqbc8JYm+JlESH4V
         yjsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796925668; x=1797530468;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DhvQiZBhpnFI3qkk4N5QKiE2lXqRvw+nTXcqJ847weo=;
        b=ySQIKpjBW8s5xo8PWnZev7MRreQ2+krAGjnW1m2995e0EnLVJU9tekN5thAfahHLh3
         KRyNpiKG6kgDojAZkVfg5QI7Af22zqmtBh+y7fYtQXb2mvJwNOfVeaS1doEHsDjJGpzQ
         zEz3sOVqrms4AsTBQtGYy2CE0mbzll3nNBZ2RTcg/y3Kw4cawBDyNKj7Bu/M5FPJ2QNh
         cQmdD8Npv3c1+92XN3okmX/eaPxO7fico6yHje4FzXBWq9z9iCJ4WzrUVXiuKDJIPQRk
         pzcEAcamkilIb9ra8L0Ywhc+s+yxwV6ep8ISb/D2POpUDlnbB6FtH9dYtuI8Gb4g4kIO
         s6+Q==
X-Forwarded-Encrypted: i=1; AL+hErETiiO4M5PO9pj+Tw1cSe9Ls3Qmz82KR0TGRx0yGkRZQRPeBH2mx9IT5WPmjUgrVRrRpPU+Sl33Oas=@lists.xenproject.org
X-Gm-Message-State: APuU4Z+9ruhYYdC/4rD1gPtwn+DsosKztoNtOyLEkzAa3M7VlMrjX16+
	MA3Nlqp9cKQxDjUJB4no+PvMfg9o+KssbZihGTfSaqu0SgOPy+ZyzfqL
X-Gm-Gg: AZFdTZckJpidefzhbSXc/wGLMTbg1ScSOA1Mqo/gYSKcFgpwRgBxV2UQPRzrdlwyIYx
	+KFvoFVrmKpGK4n8hzIfzzoHF+TQBhhqrZ6Ub0jnz1Mkc9GNZLF38depWmz4OOqLMusZhQU9bFu
	ojG20/7aaXXsJTV8Ljd/065AXjJ/y7Nh9ov0OUahrtGiYTQ8Dx/HGnniCtyIiGojim+UUsfCPJc
	CHC0e5XfVP91UIKwtpEl6eHD5MKfT0u7gKLiN3S+bewqnP5v3lH5KXJKRSIzouzB6jv+LXF+jyM
	W3S/oKOgZEKPllkw21g0/QtGpoZggmcmkFMk0mvZTgTsI90cSpV5zBgJ/EhmwwEXCIis9AEkiZx
	nkVEGlDwYFknSiTYVyJt95T0W72zEulnbUbjR0Z6KJKmJQShVAJT0rJAo3zx8QWZYRoZsUD1cs5
	Dey6DKHRqlOJfJN35gW7uExXrIyGlyGHTXqiZlVJ4aLlyUv4M5dvR1yfYX2iDNGLueZqL3NXN9g
	sFB9Oh6qmTi6iATdzagSGqwxfWCjEO48pAR0WVCZ15mBZRAfKcw0d2EK7FsVXANJGBM0Cq0VAB+
	6F5KICs5lskfq8Rz5fd4eufigX7JZt1qhPvCWbnwTnAmioj1XPI3OopCqGtri6jU4842Fpzm1JE
	qhqCRSh8BGigfDkugtXRVKagd4WZaHg==
X-Received: by 2002:a05:620a:269b:b0:949:3cfa:8592 with SMTP id af79cd13be357-94ad2e001cdmr631436985a.17.1796925667891;
        Thu, 10 Dec 2026 10:01:07 -0800 (PST)
Message-ID: <60b2261b-abe9-4d01-8e22-639ebe14aead@gmail.com>
Date: Thu, 10 Dec 2026 13:01:08 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: Xen 4.22.1: CONFIG_LIVEPATCH=n with CONFIG_XSM=y crash
To: Andrew Cooper <andrew.cooper3@citrix.com>,
 Teddy Astie <teddy.astie@vates.tech>,
 James Dingwall <james-xen@dingwall.me.uk>, xen-devel@lists.xenproject.org
References: <axHLiID9QfpHFKlS@dingwall.me.uk>
 <1796333333.8631fc262581453bbf619ec5b2062170.1a23dcf6b21000c7df@vates.tech>
 <24694473-dbab-4bc2-b7b6-c0452b1cb791@citrix.com>
Content-Language: en-US
From: "dpsmith.dev" <dpsmith.dev@gmail.com>
In-Reply-To: <24694473-dbab-4bc2-b7b6-c0452b1cb791@citrix.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-bad1c0/1796925669-BDCC7034-2A26FDBD/0/0
X-purgate-type: clean
X-purgate-size: 1304
X-Spam-Status: No, score=-4.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/26 4:50 PM, Andrew Cooper wrote:
> 
> 
> To explain this for more than the 5s I did to Teddy, I agree with
> Teddy's analysis that the "g" is probably the cause of this bug, with
> the compiler deciding to manifest it as "r".
> 
> The reason why the constraint is here is to tell the compiler that this
> asm block references func.  This matters for optimisation when trying to
> figure out whether func ends up ultimately referenced or not.
> 
> But in this case I'm pretty sure it provides no information beyond the
> [addr] "i" (&(func)) constraint, because that is a captured pointer
> which means func must be considered referenced too.  Hence why I think
> it's safe to delete the constraint.
> 
> I am intrigued as to why your compiler tried to manifest the "g"
> constraint in a register, but it is a valid transformation of the asm()
> statement as given.
Just stumbled onto this looking for another thread, as I wasn't copied. 
I ran into this with 4.21 and implemented a quick fix. AI analysis 
claims this was an issue specifically for GCC15, which seems plausible 
as I was in the middle of upreving OpenXT to build on new distros and 
was not the only GCC15 issue I ran into.

Will there be a bug fix coming that can be back-ported to 4.12?

V/r,
DPS

