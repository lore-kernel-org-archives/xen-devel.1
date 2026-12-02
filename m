Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42A83606A68A
	for <xen-devel@archiver.kernel.org>; Wed,  2 Dec 2026 16:52:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=c4GJVJ8Z
Received: from list by lists.xenproject.org with outflank-mailman.1510807.1703415 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYnZH-0003Us-MU; Wed, 02 Dec 2026 16:52:31 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1510807.1703415; Wed, 02 Dec 2026 16:52:31 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYnZH-0003Uk-JP; Wed, 02 Dec 2026 16:52:31 +0000
Received: by outflank-mailman (input) for mailman id 1510807;
 Wed, 02 Dec 2026 16:52:30 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a237abfce90006ba9@swg.vates.tech>)
 id 1xYnZG-0003Ub-9I
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 16:52:30 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYnZF-00AzLD-Il
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 17:52:29 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a237abfce90006ba9@swg.vates.tech>)
 id 6b104ca3-8faa-0a2a0a5109dd-0a2a4507b28e-34
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 17:52:29 +0100
Received: from [185.255.28.35] (helo=prod-mta-13-02.swg-srv.net)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a237abfce90006ba9@swg.vates.tech>)
 id 6b104ccd-b4ea-0a2a45070019-b9ff1c23a405-3
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 17:52:29 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-02.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a237abfce90006ba9.005 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Wed, 02 Dec 2026 16:52:28 +0000
Received: from [192.168.1.37] (lfbn-lyo-1-344-32.w2-7.abo.wanadoo.fr
 [2.7.177.32]) (Authenticated sender: baptiste.le-duc)
 by mail2.vates.fr (Postfix) with ESMTPSA id 2DB8C81EA0;
 Wed,  2 Dec 2026 17:52:27 +0100 (CET)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=vates.tech header.i="@vates.tech" header.h="From:Subject:Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:In-Reply-To:References:Feedback-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vates.tech;
 q=dns/txt; s=selector1; bh=F2oedafAud0noklTq9iqivR0ZE+Z845SY8H5+5eqLo8=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:content-transfer-encoding:in-reply-to:references:feedback-id;
 b=c4GJVJ8ZCCxy+dUsVKn7KIxgrAtrLwXOD4fe0ypFidJOid4eNvrQrpXAWRaphC9cMnUoHTswa
 ozZSTHrOXCqtzPS8hVtQIne8muBcH2QVDh/a1nnAonx5Fgfzwq5M1zvzqn5rM3M5D6QdZiALjm8
 VJsM5QF28+X1YSTarl4t7/mOvXnY/bI6Ci7Hb+ykTQ9SfyiujS6ZLG/tiA3AYtCmbywpwpvIoBI
 MmyZ3+GIpB0U3LzVgGSa59aTDlhy6J8ejQ2Q0ilKt8JLu8naM1L8Nl6cVYF/tLgKJiiaF9PVjTI
 bRvufy+h0JcHKNCvi6quzUIt7MqtAvLuyf0iGBvKzDgw==
X-Zone-Loop: a5c6a048e93f5012c9d18d6a734fc22523e07211d946
x-campaign-type: default
x-transaction-id: e35e90dd-2045-49c9-9781-392535d82b8d
x-swg-uid: 01-224cddcc-0504-4277-9991-4debdf9e4257
X-Mailer: Sweego
Message-ID:
 <1796230348.8631fc262581453bbf619ec5b2062170.1a237abfce90006ba9@vates.tech>
x-swg-bid: 1796230348.8631fc262581453bbf619ec5b2062170.1a237abfce90006ba9
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
Date: Wed, 2 Dec 2026 17:52:26 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] xen/riscv: remove duplicate fdt-kernel.h include
To: Hiago De Franco <hfranco@baylibre.com>, xen-devel@lists.xenproject.org
Cc: Alistair Francis <alistair.francis@wdc.com>,
 Connor Davis <connojdavis@gmail.com>,
 Oleksii Kurochko <oleksii.kurochko@gmail.com>,
 Andrew Cooper <andrew.cooper3@citrix.com>
References: <20261202-riscv-drop-dup-include-v1-1-1f422aa178a7@baylibre.com>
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
In-Reply-To: <20261202-riscv-drop-dup-include-v1-1-1f422aa178a7@baylibre.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1796230347307
X-purgate-ID: tlsNG-ef75cf/1796230349-356C2AE4-99F07906/0/0
X-purgate-type: clean
X-purgate-size: 1261
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_MUA_MOZILLA,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


Thanks for taking care of that!

On 12/2/26 3:48 PM, Hiago De Franco wrote:
> domain-build.c includes <xen/fdt-kernel.h> twice. Drop the second one.
> 
> No functional change.
> 
> Fixes: 913cf380cf ("xen/riscv: implement make_timer_node()")
> Signed-off-by: Hiago De Franco <hfranco@baylibre.com>
> ---
> Drop the redundant include of <xen/fdt-kernel.h> from domain-build.c. No
> functional change.
Don't think this explanation is really needed as the patch message is
already crystal clear.
> ---
>   xen/arch/riscv/domain-build.c | 1 -
>   1 file changed, 1 deletion(-)
> 
> diff --git a/xen/arch/riscv/domain-build.c b/xen/arch/riscv/domain-build.c
> index 1e3abe259ccdd7dfc2485cb231864249f568a207..4c8e505df0a0fe89c6073951d9833d81a102a367 100644
> --- a/xen/arch/riscv/domain-build.c
> +++ b/xen/arch/riscv/domain-build.c
> @@ -3,7 +3,6 @@
>   #include <xen/fdt-domain-build.h>
>   #include <xen/fdt-kernel.h>
>   #include <xen/init.h>
> -#include <xen/fdt-kernel.h>
>   #include <xen/libfdt/libfdt.h>
>   #include <xen/sched.h>
>   
> 
> ---
> base-commit: 0f5037b465b647428b66ba2d413f44315d5b97d0
> change-id: 20261202-riscv-drop-dup-include-cd53bdf2d53c
> 
Reviewed-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>

