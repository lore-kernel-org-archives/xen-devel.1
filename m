Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E8F9606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 10 Dec 2026 08:25:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=OEqsuL2s
Received: from list by lists.xenproject.org with outflank-mailman.1520934.1708468 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbZSI-0006Az-IB; Thu, 10 Dec 2026 08:24:46 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1520934.1708468; Thu, 10 Dec 2026 08:24:46 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbZSI-0006As-FC; Thu, 10 Dec 2026 08:24:46 +0000
Received: by outflank-mailman (input) for mailman id 1520934;
 Thu, 10 Dec 2026 08:24:45 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xbZSH-0006Am-FA
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 08:24:45 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbZSG-004kaV-Gx
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 09:24:44 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b1a61cc-8faa-0a2a0a5109dd-0a2a4501859a-2
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 09:24:44 +0100
Received: from [209.85.128.51] (helo=mail-wm1-f51.google.com)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b1a61cc-5bcc-0a2a45010019-d1558033e50a-3
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 09:24:44 +0100
Received: by mail-wm1-f51.google.com with SMTP id
 5b1f17b1804b1-4bc1c1fd5bfso3218215e9.1
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 00:24:44 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc1b4551dasm44987675e9.1.2026.12.10.00.24.43
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 10 Dec 2026 00:24:43 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=google header.d=suse.com header.i="@suse.com" header.h="Content-Transfer-Encoding:Content-Type:Autocrypt:Subject:From:Cc:To:Content-Language:User-Agent:MIME-Version:Date:Message-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796891084; x=1797495884; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:autocrypt:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=cJyI9QJ9KNrrbYgCwQJw5eeLLYL5lICfZXM9pIbsPck=;
        b=OEqsuL2s6MAmnEu3oey/B6Pf5cW7XARQAfwxXXNnQVmdl6kogYk/EcGecHDRXlnoNl
         hwnZJDN6rv0+/p5RinBCJlP3UpcBWQeCY0U0WvdG4gjM7cfRjmsEGLUewtwtrlkxUOJ0
         MYSqfDmoQqyRGE5PPPP4+yqazrjkTG3op3Llw9Vzl0hWj4picr/eUSO587/iXdvq5yCc
         IeCLhDnyohWKJSkgDDw9NbmRiMF0sVPLfk6Krt5yBeIgcCkjIgYIZ3l78Wb9U4e8ONWe
         fjosFhh90rzGfKHkaO5K9zqn5fBaVgbzEPGoBFucHLKRl2j8mDqtd/VLxCL+0I2Em0/r
         zoMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796891084; x=1797495884;
        h=content-transfer-encoding:content-type:autocrypt:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cJyI9QJ9KNrrbYgCwQJw5eeLLYL5lICfZXM9pIbsPck=;
        b=ILCIdd5wt07kiHzV9SHJh5dKJvpHYAnM6T2lY7PWX0JrefMQwsXZYqHZVv1d5tDpB7
         TE8dBKGa7MAF7lx4ABX4jLMey1I0sHCrOW9SZAHIDLx9LmtSZg91rQOtx7nM6UXMsoIH
         YyS6MPvLauP3gbn8RQSYta99uagf0JkI43RkNfSe70VC3iXOppJmTr9N6k0gqPPOgShm
         hih3mu3/r9D+19Ygsje5+1F6EqX221cOls6pRz2cJCAl+Fcu1dxP5kVX7P7UA1TxvU7L
         UWjvnCGVz6FACGByEPeNhBxPdQ9CutDp2senQznrVg2EEtkHmOTSJNxwZbBlWH1zrHIj
         Z8VQ==
X-Gm-Message-State: APuU4Z8tB24KqelEDuVQ0xftUWxGFktxHu1qSisMN8f3+trwYHM9Spsl
	hfuWgQw7rPGFWdqz1zYF+yE09bbfXoHTL5t1uh8aGDZxyqgu/lAApGj9quhXhQKr00SoQLbFHKo
	tHuBvGw==
X-Gm-Gg: AZFdTZe51q3RGErgCUFk86CAMEzMbKec8jPXLXB/pUW5q9XncRB4CTTrKq0Mr1Z30Dt
	lYF7DWLNNGOp0xet+lI8TloENPF75M7qrshbPdFAMlU7I2wT0AIJiULfTKbrhwqVASVmEI77Jrs
	EGhuXS+iR95y/5tgaIFtvY5x1AFI/oXMq2nU5Dp1Z9C0E21038CvLvqYzbbv1WzFfX95Ejmbkg3
	6rF5xnNCYqJX7nBCljjxmWNcFGRgbIg3r42JUT830AebOsjwti0yPvTudHzQQ92ApChUjLSDU67
	igYN9v2UvmpXiT2m3NlGRxuojAGQoCztl9Pi5rf2swmN90CtXV3f/q7KdOmcRxRPtog7izFFr3V
	kl2iGfwifIhAlQLZiqO6AQaiWIbY+L7At4v0yySvK9QtS7RvYA5XGB6w4XJ1AT9uDbot91gnDsU
	/vxK6u44xGVoz+1mMiIzoAehJ3IM5Q1bVPI83xcDhmRUpdEDSO255SHuzXipeaD1wJezcvKd3RC
	cgJmOZ9/64uCmuLiG9109w+fKeQS52omwkg6LJvHl8G2eH9EBvwXqyurXe9XYxvr4l7OgtX4LQ7
	quOZD6UuPDlhtUFUklTAESqHmQXqZ15rtZIuRTXmHA6rroaHo4+1Li9l9jKclEiadJn6LjMFEs5
	XhwRT8GPUmJRUgB9n
X-Received: by 2002:a05:600c:3acb:b0:4bb:fb6e:bb1a with SMTP id 5b1f17b1804b1-4bc0ed3419emr94393375e9.24.1796891083864;
        Thu, 10 Dec 2026 00:24:43 -0800 (PST)
Message-ID: <309ee21b-3d17-4a7c-8499-4e13341ec438@suse.com>
Date: Thu, 10 Dec 2026 09:24:42 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>, Julien Grall <julien@xen.org>,
 Stefano Stabellini <sstabellini@kernel.org>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger.pau@amd.com>
From: Jan Beulich <jbeulich@suse.com>
Subject: [PATCH] update my email address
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-d62444/1796891084-4E35A5FD-2AB52664/0/0
X-purgate-type: clean
X-purgate-size: 2576
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SUSE is having me leave, so that email address is going to go out of use.

Signed-off-by: Jan Beulich <jbeulich@suse.com>

--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -213,7 +213,7 @@
 F:	tools/9pfsd/
 
 ACPI
-M:	Jan Beulich <jbeulich@suse.com>
+M:	Jan Beulich <jan@xenproject.org>
 S:	Supported
 F:	xen/arch/x86/acpi/
 F:	xen/drivers/acpi/
@@ -221,7 +221,7 @@
 F:	tools/libacpi/
 
 AMD IOMMU
-M:	Jan Beulich <jbeulich@suse.com>
+M:	Jan Beulich <jan@xenproject.org>
 M:	Andrew Cooper <andrew.cooper3@citrix.com>
 M:	Roger Pau Monné <roger@xenproject.org>
 R:	Jason Andryuk <jason.andryuk@amd.com>
@@ -230,7 +230,7 @@
 F:	xen/drivers/passthrough/amd/
 
 AMD SVM
-M:	Jan Beulich <jbeulich@suse.com>
+M:	Jan Beulich <jan@xenproject.org>
 M:	Andrew Cooper <andrew.cooper3@citrix.com>
 M:	Roger Pau Monné <roger@xenproject.org>
 R:	Jason Andryuk <jason.andryuk@amd.com>
@@ -329,7 +329,7 @@
 EFI
 M:	Daniel P. Smith <dpsmith@apertussolutions.com>
 M:	Marek Marczykowski-Górecki <marmarek@invisiblethingslab.com>
-R:	Jan Beulich <jbeulich@suse.com>
+R:	Jan Beulich <jan@xenproject.org>
 S:	Supported
 F:	xen/arch/x86/efi/
 F:	xen/arch/x86/include/asm/efi*.h
@@ -395,7 +395,7 @@
 F:	xen/arch/x86/tboot.c
 
 IOMMU VENDOR INDEPENDENT CODE
-M:	Jan Beulich <jbeulich@suse.com>
+M:	Jan Beulich <jan@xenproject.org>
 R:	Roger Pau Monné <roger@xenproject.com>
 S:	Supported
 F:	xen/drivers/passthrough/
@@ -483,7 +483,7 @@
 T:	git https://xenbits.xenproject.org/git-http/ovmf.git
 
 POWER MANAGEMENT
-M:	Jan Beulich <jbeulich@suse.com>
+M:	Jan Beulich <jan@xenproject.org>
 S:	Supported
 F:	xen/arch/x86/acpi/
 X:	xen/arch/x86/acpi/boot.c
@@ -627,7 +627,7 @@
 F:	docs/misc/vtpm-platforms.txt
 
 X86 ARCHITECTURE
-M:	Jan Beulich <jbeulich@suse.com>
+M:	Jan Beulich <jan@xenproject.org>
 M:	Andrew Cooper <andrew.cooper3@citrix.com>
 M:	Roger Pau Monné <roger@xenproject.org>
 R:	Teddy Astie <teddy.astie@vates.tech>
@@ -659,7 +659,7 @@
 F:	tools/tests/mem-sharing/
 
 X86 SHADOW PAGETABLES
-M:	Jan Beulich <jbeulich@suse.com>
+M:	Jan Beulich <jan@xenproject.org>
 M:	Andrew Cooper <andrew.cooper3@citrix.com>
 R:	Tim Deegan <tim@xen.org>
 S:	Maintained
@@ -713,7 +713,7 @@
 M:	Andrew Cooper <andrew.cooper3@citrix.com>
 M:	Anthony PERARD <anthony.perard@vates.tech>
 M:	Michal Orzel <michal.orzel@amd.com>
-M:	Jan Beulich <jbeulich@suse.com>
+M:	Jan Beulich <jan@xenproject.org>
 M:	Julien Grall <julien@xen.org>
 M:	Roger Pau Monné <roger@xenproject.org>
 M:	Stefano Stabellini <sstabellini@kernel.org>

