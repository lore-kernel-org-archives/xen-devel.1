Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 076B8606A31A
	for <xen-devel@archiver.kernel.org>; Thu, 24 Dec 2026 11:23:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=cEYHda3J
Received: from list by lists.xenproject.org with outflank-mailman.1547872.1722297 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgguY-0008Q0-H1; Thu, 24 Dec 2026 11:23:06 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1547872.1722297; Thu, 24 Dec 2026 11:23:06 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgguY-0008Pt-EP; Thu, 24 Dec 2026 11:23:06 +0000
Received: by outflank-mailman (input) for mailman id 1547872;
 Thu, 24 Dec 2026 11:23:04 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2a7ca4302000a7cb@swg.vates.tech>)
 id 1xgguW-0008Pn-9m
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 11:23:04 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgguV-00Dd0Y-6R
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 12:23:03 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2a7ca4302000a7cb@swg.vates.tech>)
 id 6b2d0081-2eae-0a2a0a5409dd-0a2a4502849e-22
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 12:23:02 +0100
Received: from [185.255.28.18] (helo=prod-mta-13.swg-srv.net)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2a7ca4302000a7cb@swg.vates.tech>)
 id 6b2d0096-4900-0a2a45020019-b9ff1c129351-3
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 12:23:02 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a2a7ca4302000a7cb.001 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Thu, 24 Dec 2026 11:23:00 +0000
Received: from [172.20.10.2] (92-184-104-232.mobile.fr.orangecustomers.net
 [92.184.104.232]) (Authenticated sender: baptiste.le-duc)
 by mail2.vates.fr (Postfix) with ESMTPSA id E46DD920043
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 11:22:57 +0000 (UTC)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=vates.tech header.i="@vates.tech" header.h="From:Subject:Date:Message-ID:To:MIME-Version:Content-Type:Content-Transfer-Encoding:In-Reply-To:References:Feedback-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vates.tech;
 q=dns/txt; s=selector1; bh=XOSUOdiFjIxh0DpW5GBJ8eROfOmO0P4PmIN5B4s3CPA=;
 h=from:subject:date:message-id:to:mime-version:content-type:content-transfer-encoding:in-reply-to:references:feedback-id;
 b=cEYHda3JSZgBxA7z7cnKaaIPr6wCFZ3qy8jAbGolEOyQpPC6BQFh2TJcRBT9WT7VPUHIYdDXm
 CscH31G/LZaQlyce0VfctchE9WKBPNEc+8q99WUQ2eAN4cO+eAQ8TQkUq1/l7OeKFLhdsPARNPJ
 E6etXgMNSLG6ohwfRFpU+QsUUAHthDkxMUPGrPhteOW46Wi3PRbWYvq6VO2RqUUANrOlg+zddup
 9NyWZPVWydsY+zqnT9aMsKzDTc+JI27JSn5R8WzFPLwzAkoHQKG4smYSF5yoC/AmbO0fXCQSGce
 +uW6FuGQkyQ0bbZiDotQfg1bWhddVvqg7aJ1wpO1rvhg==
X-Zone-Loop: 4f3361fa6568fb950421099c095bf5348a6d379fc44b
x-campaign-type: default
x-transaction-id: 6ef1db61-5dc0-4d02-b350-5e72f8c54b29
x-swg-uid: 01-508ad580-aa51-4728-9795-5916eaa3a18c
X-Mailer: Sweego
Message-ID:
 <1798111380.8631fc262581453bbf619ec5b2062170.1a2a7ca4302000a7cb@vates.tech>
x-swg-bid: 1798111380.8631fc262581453bbf619ec5b2062170.1a2a7ca4302000a7cb
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
Date: Thu, 24 Dec 2026 12:22:54 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Betterbird (Linux)
Subject: Re: [PATCH] riscv/irq: Avoid double CSR write in local_irq_save()
To: xen-devel@lists.xenproject.org
References: <20261223161115.167989-1-andrew.cooper3@citrix.com>
From: Baptiste Le Duc <baptiste.le-duc@vates.tech>
Content-Language: en-US
Autocrypt: addr=baptiste.le-duc@vates.tech; keydata=
 xsBNBGoPSX8BCADSuTikqW3FD4mscQugY1thRaKlIhcJ2G9YCWYXAlp+xosvTlzfIftOZZim
 750MLvyKtLPkQzB6TZtFZBiexSraaF/MdDKRTT5DcVa3r7ZnHgqMclWlPa4ioysS4yFcJanL
 cyNOT7HUFvIdirMMqiViedfYtS0GORPBBPVISD6ClMz3ecHIxqllfq9CHYQn4amKEfHmh6tm
 Rufo4Gjl6x8cUFZZlRQf+aCmUzdSPA0P5u3sueYH1uEz4w/jbD53MlKqzCvxUeOsfS2swTQA
 6mS9jIgOjNadpUTOzKfDHMgFirtG+HFpm45Nwp6KQizxgDVOfTnOfVHm5Gwqm3ETl9y5ABEB
 AAHNPEJhcHRpc3RlIExlIER1YyAoVmF0ZXMgWXViaWtleSkgPGJhcHRpc3RlLmxlLWR1Y0B2
 YXRlcy50ZWNoPsLAjgQTAQoAOBYhBGiSJ6HgW88MgT/gfu2Cu2XL9M6QBQJqD0l/AhsDBQsJ
 CAcCBhUKCQgLAgQWAgMBAh4BAheAAAoJEO2Cu2XL9M6QuMcH/ihiy/Nrxp919AmY0ENnc0NK
 r/2LDvW/hrX4FfbpxAmrGmQ7MU1aQTk0JDbfcsG8OYH6wO5sqnXb1gz50YrEdpfVSbHz5YTZ
 EhDIxE4g7NrvJZh3Qc0m0CAyjYTNHen7J6olVaCMjrOH7uRHUYZ7Pl3am9mZosfLmez/aWJO
 a6ihQxBXHI75brlk1teIURkep2kP7P0Flmfl4cA//saREoTF7GXCtjOSQk/xg8PP0Sswqp5G
 TdJptn3FQn6lAzfz0eFSYqkaoX2c2k1MDa7o+UX9cfGPL8ybMKnYkasLxck6eOWGJWf+YTrm
 ga/r0kBaftmqNDgt5nI2jNTDwZcT9g3OwE0Eag9JfwEIAM6IWbuBSvz+erv27oGDDpo8M6Fp
 dGUvft7v+WceHUfxiXpYFx9qgIU6XGy6y+3lJMAvNcltS8DuhioqMlfKRSYGKZlpliY65dNP
 557IuM4ctVJ+I9CVclvv9eahARQKgF5auLJAAlvGSmU+ufNvlwTUmLIRcrPviTmB6X5jJYc+
 fiNeyI0HcsgcN21C0r62tUCypuZ+vgEJXw2bx1V8mVGZKxdGJPh58QF6kRK+xmd4kEComLGV
 BeM6BcVOtEjDcGNC0tLhXb0p9g1Ys55iA8sd6s4WacyolW2J6rwmcOkjiWexWw1caYgIWAV1
 004M3gwUaOz0dGq2i7HQ0AiVfVkAEQEAAcLAdgQYAQoAIBYhBGiSJ6HgW88MgT/gfu2Cu2XL
 9M6QBQJqD0l/AhsMAAoJEO2Cu2XL9M6QovYH/RjstyL5o/V5K74ylBtz0j5t3pLX5JKbwApi
 656rGgDdqElImyvvZppNMl/mgHNzvxmfFAhJXnSX9f1fqVEQKOGEhLUastnl/ssBiE5x7btM
 V0GAffxXbXJZbVv4b/DI+gVrOPc2YXlVwruapvTZNtD3hqPrkjrmq5WTtGR2loIVSe62hmh0
 BGD2Fy79b/hYWyBqhayPBEjwGW75u4/yn+Yqy1PgG3hIcvg7GSuT3akhHZSB2Mbguzcoyf9Q
 DJl6t33JxPRkkNrEdkPPmRlQCTSiUkVjKqMDF3jlINWsJ5t4jKFsNF91ksdw7aQgiX+tQIpE
 ugMC1NuNi5dDGip66bw=
In-Reply-To: <20261223161115.167989-1-andrew.cooper3@citrix.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1798111379378
X-purgate-ID: tlsNG-720697/1798111382-F03BB6C6-491861B9/0/0
X-purgate-type: clean
X-purgate-size: 1615
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Reviewed-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>

On 12/23/26 5:13 PM, Andrew Cooper wrote:
> The C:
> 
>      unsigned long foo(void)
>      {
>          unsigned long fl;
>          local_irq_save(fl);
>          return fl;
>      }
> 
> compiles to:
> 
>      ffffffffc00029c0 <foo>:
>      ffffffffc00029c0:       10017573                csrrc   a0,sstatus,2
>      ffffffffc00029c4:       10017073                csrc    sstatus,2
>      ffffffffc00029c8:       8082                    ret
> 
> CSRRC already reads and clears SIE in CSR_STATUS.  There's no need to clear
> SIE a second time.
> 
> Fixes: 137c08aa07d5 ("xen/riscv: introduce system.h")
> Signed-off-by: Andrew Cooper <andrew.cooper3@citrix.com>
> ---
> CC: Oleksii Kurochko <oleksii.kurochko@gmail.com>
> CC: Baptiste Le Duc <baptiste.le-duc@vates.tech>
> ---
>   xen/arch/riscv/include/asm/system.h | 1 -
>   1 file changed, 1 deletion(-)
> 
> diff --git a/xen/arch/riscv/include/asm/system.h b/xen/arch/riscv/include/asm/system.h
> index cb382487751c..83e22ab30423 100644
> --- a/xen/arch/riscv/include/asm/system.h
> +++ b/xen/arch/riscv/include/asm/system.h
> @@ -59,7 +59,6 @@ static inline void local_irq_disable(void)
>   #define local_irq_save(x)                           \
>   ({                                                  \
>       x = csr_read_clear(CSR_SSTATUS, SSTATUS_SIE);   \
> -    local_irq_disable();                            \
>   })
>   
>   static inline void local_irq_restore(unsigned long flags)
> 
> base-commit: 6dbe0f67f1cb1df41c233e52881898d27c87eb39


