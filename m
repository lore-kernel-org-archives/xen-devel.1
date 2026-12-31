Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0C81606A31F
	for <xen-devel@archiver.kernel.org>; Thu, 31 Dec 2026 15:43:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=eg3Pyv75
Received: from list by lists.xenproject.org with outflank-mailman.1553700.1724946 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xjIJN-0003Mc-BA; Thu, 31 Dec 2026 15:43:29 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1553700.1724946; Thu, 31 Dec 2026 15:43:29 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xjIJN-0003MR-44; Thu, 31 Dec 2026 15:43:29 +0000
Received: by outflank-mailman (input) for mailman id 1553700;
 Thu, 31 Dec 2026 15:43:28 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2ccc52e560005f1c@swg.vates.tech>)
 id 1xjIJM-0003KF-4M
 for xen-devel@lists.xenproject.org; Thu, 31 Dec 2026 15:43:28 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xjIJL-00E3YJ-Ha
 for xen-devel@lists.xenproject.org; Thu, 31 Dec 2026 16:43:27 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2ccc52e560005f1c@swg.vates.tech>)
 id 6b3677fd-2eae-0a2a0a5409dd-0a2a450cdec4-16
 for <xen-devel@lists.xenproject.org>; Thu, 31 Dec 2026 16:43:27 +0100
Received: from [185.255.28.18] (helo=prod-mta-13.swg-srv.net)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2ccc52e560005f1c@swg.vates.tech>)
 id 6b36781e-f479-0a2a450c0019-b9ff1c129407-4
 for <xen-devel@lists.xenproject.org>; Thu, 31 Dec 2026 16:43:27 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a2ccc52e560005f1c.007 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Thu, 31 Dec 2026 15:43:24 +0000
Received: from [100.68.94.6] (areims-651-1-80-194.w90-18.abo.wanadoo.fr
 [90.18.187.194]) (Authenticated sender: baptiste.le-duc)
 by mail2.vates.fr (Postfix) with ESMTPSA id 78EAB92003E;
 Thu, 31 Dec 2026 15:43:23 +0000 (UTC)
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
 q=dns/txt; s=selector1; bh=45k14zYbLi5uEG1/H+1pOA02OC0jgZ3vREOyKgMO+yY=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:content-transfer-encoding:in-reply-to:references:feedback-id;
 b=eg3Pyv75h/JbUSIu7AMqky1r0VZvkjW7IR8RSWJypS5mUZTegIde45yDTT9JWEvkWT0vD4BUC
 fjcMFubfyVKm8r6Cgl6GIl92z+PUeA1ucjF74gQQhJS6GvpsGoS4WDmZ76HRUE2RI4vYXMwtVdd
 VnyK4ZvdNcNE4apYCrqmF+lhB/wyCHlxGWfvAnbBKtoXSnXWHxJHw8RvN49SkTI6zge2DvJaAEb
 DCAQPi92248u55LtgVuguE95/G0iqWKnOucZGSYKIq1RI3ryCrHYskrKjy7f15aCk76mMwIxPC4
 nsfRp/ve2zzXS2u/dyWGnSjGhYtC1mg/+Ofy1umebVtQ==
X-Zone-Loop: 853caceac5cf96191bf852c454f12579718d5288b41f
x-campaign-type: default
x-transaction-id: 5ceb6230-9a87-4e4c-96e8-4fcfb4cd8eac
x-swg-uid: 01-63ff66c4-c438-4102-b680-9ae0e13a0bb4
X-Mailer: Sweego
Message-ID:
 <1798731804.8631fc262581453bbf619ec5b2062170.1a2ccc52e560005f1c@vates.tech>
x-swg-bid: 1798731804.8631fc262581453bbf619ec5b2062170.1a2ccc52e560005f1c
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v5 16/39] xen/riscv: add guest instruction read helper
From: Baptiste Le Duc <baptiste.le-duc@vates.tech>
To: Oleksii Kurochko <oleksii.kurochko@gmail.com>
Cc: xen-devel@lists.xenproject.org, 
 Alistair Francis <alistair.francis@wdc.com>, 
 Baptiste Le Duc <baptiste.le-duc@vates.tech>, 
 Connor Davis <connojdavis@gmail.com>, 
 Andrew Cooper <andrew.cooper3@citrix.com>, 
 Anthony PERARD <anthony.perard@vates.tech>, 
 Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jan@xenproject.org>, 
 Julien Grall <julien@xen.org>, 
 =?utf-8?q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>, 
 Stefano Stabellini <sstabellini@kernel.org>
In-Reply-To: <1891821f70292cad88882bab4d4dbe1cef4d06c6.1798106449.git.oleksii.kurochko@gmail.com>
References: <cover.1798106449.git.oleksii.kurochko@gmail.com>
 <1891821f70292cad88882bab4d4dbe1cef4d06c6.1798106449.git.oleksii.kurochko@gmail.com>
Date: Thu, 31 Dec 2026 16:43:14 +0100
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798731797; l=2046;
 i=baptiste.le-duc@vates.tech; s=20260810; h=from:subject:message-id;
 bh=nuDsGyiwIuBxbo+MJNX8eVOpAE3QhaPhEfBC0sFK83s=;
 b=p7FCvcTEuwJICa3k60n/RiSYTKt1kQFHvkT5gkCwor56ZpMHNdMQm6bq/RQqnFDzEP9F22tU5
 JNXAEo6+18ICspMVFv5IKq2ZKAKaqNOTT2ptOX8FAhBRbiojm3Qe1l5
X-Developer-Key: i=baptiste.le-duc@vates.tech; a=ed25519;
 pk=N+BbdvMXRzrCuX/ieh4RWodiAKcLNvI+KjflcZ0oXCo=
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1798731803675
X-purgate-ID: tlsNG-d25034/1798731807-51936A5B-87187F5F/0/0
X-purgate-type: clean
X-purgate-size: 2046
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> [ ... 28 lines skipped ... ]
> Changes in v5:
>  - Report an access fault taken while reading an instruction as an
>    instruction access fault, as is already done for a page fault.
>  - Leave only the hlvx.hu accesses in asm(), each done by the new
>    read_guest_insn_parcel(), and check for a compressed encoding with
>    INSN_IS_16BIT() and combine the two parcels in C.
Great.
> [ ... 137 lines skipped ... ]
> diff --git a/xen/arch/riscv/include/asm/guest_access.h b/xen/arch/riscv/include/asm/guest_access.h
> index e94aa838a3..ea9c7906e8 100644
> --- a/xen/arch/riscv/include/asm/guest_access.h
> +++ b/xen/arch/riscv/include/asm/guest_access.h
> @@ -5,6 +5,7 @@
>  #include <xen/types.h>
>  
>  struct domain;
> +struct trap_info;
>  
>  unsigned long raw_copy_to_guest(void *to, const void *from, unsigned len);
>  unsigned long raw_copy_from_guest(void *to, const void *from, unsigned len);
> @@ -25,6 +26,34 @@ unsigned long raw_clear_guest(void *to, unsigned int len);
>  unsigned long copy_to_guest_phys(struct domain *d, paddr_t gpa, void *buf,
>                                   unsigned long len);
>  
> +/*
> + * Read an instruction from guest memory
> + *
> + * @guest_addr: Guest address to read
> + * @xlen: Effective XLEN of the guest, 32 or 64. The addresses read are taken
> + *        modulo 2^XLEN, as by the guest's own fetch.
> + * @trap: Output pointer to trap details if something went wrong during read.
> + *        It must be zero-initialised by the caller: it is written only when
> + *        an access faults, so trap->scause == 0 on return is what tells the
> + *        caller that the read succeeded.

That seems a bit odd: as mentionned previously caller forgetting to zero
@trap would get a bogus failure, and the second parcel wouldn't be read.
I'd prefer to have read_guest_insn() take an unsigned long *insn and
return 0 in case of success and 1 otherwise, with @trap only being
meaningful on failure.

-- 
Baptiste Le Duc <baptiste.le-duc@vates.tech>

