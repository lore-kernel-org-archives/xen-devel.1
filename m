Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F787606A31A
	for <xen-devel@archiver.kernel.org>; Fri, 11 Dec 2026 15:16:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=pvR4IMHE
Received: from list by lists.xenproject.org with outflank-mailman.1524208.1710751 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xc2MA-0001jM-3O; Fri, 11 Dec 2026 15:16:22 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1524208.1710751; Fri, 11 Dec 2026 15:16:22 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xc2MA-0001jF-0l; Fri, 11 Dec 2026 15:16:22 +0000
Received: by outflank-mailman (input) for mailman id 1524208;
 Fri, 11 Dec 2026 15:16:20 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a265ad30fc0002dc8@swg.vates.tech>)
 id 1xc2M8-0001j9-Dj
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 15:16:20 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xc2M7-009bZ6-Qe
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 16:16:19 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a265ad30fc0002dc8@swg.vates.tech>)
 id 6b1c13be-8faa-0a2a0a5109dd-0a2a4506ad4a-16
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 16:16:19 +0100
Received: from [185.255.28.18] (helo=prod-mta-13.swg-srv.net)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a265ad30fc0002dc8@swg.vates.tech>)
 id 6b1c13c3-195a-0a2a45060019-b9ff1c128b91-3
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 16:16:19 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a265ad30fc0002dc8.001 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Fri, 11 Dec 2026 15:16:18 +0000
Received: from [192.168.1.72] (areims-651-1-80-194.w90-18.abo.wanadoo.fr
 [90.18.187.194]) (Authenticated sender: baptiste.le-duc)
 by mail2.vates.fr (Postfix) with ESMTPSA id 1835381EAA
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 16:16:18 +0100 (CET)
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
 q=dns/txt; s=selector1; bh=wm+bEu4VYuDwMBJata3QYus23PlnCJw1rPeoL6Pr+t8=;
 h=from:subject:date:message-id:to:mime-version:content-type:content-transfer-encoding:in-reply-to:references:feedback-id;
 b=pvR4IMHEIu4WVe9384/QFmySZR6lMQDd1I5ba8Sw03PnF+HPn9WvoOMy5JVAHJkj2SL5GHsgR
 ndxNNUKPMWWQXIn3Nlyhlpa59vTeswCHMnnCNFdOiYIkqFhJT1QUJPU/ov4HalvN1akbXBtUBlM
 94QRDGGNr299vJm5eVFhj9dExIF6QitawqjApItlsxIcHC16RXr3dIKllhDbsR3+SAACnBFNNfo
 yKDg10cpolycxmWn5HkIDBwC+qXa+xAYuRxocTYK3TffiHfz48che7hRAcYfpuB/8GFj2o0B+IV
 gXzaZO+qEsJHSJGyrnnrQMP4QypcRa/DQsxsbZnxV5PA==
X-Zone-Loop: 90c4264154d7dc713eaf0579003a21b92ffa86d5aae7
x-campaign-type: default
x-transaction-id: d60eaa0d-0352-4962-bc99-6fb58d62ff62
x-swg-uid: 01-9b5b16cc-6165-4f50-8cd3-56832c6a033b
X-Mailer: Sweego
Message-ID:
 <1797002178.8631fc262581453bbf619ec5b2062170.1a265ad30fc0002dc8@vates.tech>
x-swg-bid: 1797002178.8631fc262581453bbf619ec5b2062170.1a265ad30fc0002dc8
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
Date: Fri, 11 Dec 2026 16:16:17 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Betterbird (Linux)
Subject: Re: [PATCH] xen/riscv: don't expose Smaia to guests
To: xen-devel@lists.xenproject.org
References: <20261210-riscv-guest-no-smaia-v1-1-cd53648b12e9@baylibre.com>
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
In-Reply-To: <20261210-riscv-guest-no-smaia-v1-1-cd53648b12e9@baylibre.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1797002178135
X-purgate-ID: tlsNG-16d1c6/1797002179-F6C7777B-C7C81C2F/0/0
X-purgate-type: clean
X-purgate-size: 1432
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Reviewed-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>

On 12/10/26 11:04 AM, Carlo Caione wrote:
> Smaia is the machine-level part of AIA: all it adds over Ssaia are
> M-mode CSRs and interrupt files, none of which a guest, running in
> VS/VU-mode, can access. Yet it is listed in the "riscv,isa" handed to
> guests whenever the host implements it.
> 
> Fixes: 282bbc3cabf9 ("xen/riscv: introduce guest riscv,isa string")
> Signed-off-by: Carlo Caione <ccaione@baylibre.com>
> ---
>   xen/arch/riscv/cpufeature.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/xen/arch/riscv/cpufeature.c b/xen/arch/riscv/cpufeature.c
> index b1c614867c..7b8d048f62 100644
> --- a/xen/arch/riscv/cpufeature.c
> +++ b/xen/arch/riscv/cpufeature.c
> @@ -196,7 +196,7 @@ static const struct riscv_isa_ext_entry __initconstrel riscv_isa_ext[] = {
>       RISCV_ISA_EXT_ENTRY(zba,            ANY),
>       RISCV_ISA_EXT_ENTRY(zbb,            ANY),
>       RISCV_ISA_EXT_ENTRY(zbs,            ANY),
> -    RISCV_ISA_EXT_ENTRY(smaia,          ANY),
> +    RISCV_ISA_EXT_ENTRY(smaia,          NONE),
>       RISCV_ISA_EXT_ENTRY(smstateen,      ANY),
>       RISCV_ISA_EXT_ENTRY(ssaia,          ANY),
>       RISCV_ISA_EXT_ENTRY(sstc,           NONE),
> 
> ---
> base-commit: 0bb2cc5cde1d0d037e7a22d6a0f860b46fddd2de
> change-id: 20261210-riscv-guest-no-smaia-55c2f039a834
> 
> Best regards,


