Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AFAB606A31F
	for <xen-devel@archiver.kernel.org>; Thu, 31 Dec 2026 15:43:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=ncEYItr+
Received: from list by lists.xenproject.org with outflank-mailman.1553699.1724939 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xjIJM-0003KX-Vn; Thu, 31 Dec 2026 15:43:28 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1553699.1724939; Thu, 31 Dec 2026 15:43:28 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xjIJM-0003KQ-TC; Thu, 31 Dec 2026 15:43:28 +0000
Received: by outflank-mailman (input) for mailman id 1553699;
 Thu, 31 Dec 2026 15:43:27 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2ccc52cb40005f1c@swg.vates.tech>)
 id 1xjIJL-0003KE-Tn
 for xen-devel@lists.xenproject.org; Thu, 31 Dec 2026 15:43:27 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xjIJL-00E3YJ-AX
 for xen-devel@lists.xenproject.org; Thu, 31 Dec 2026 16:43:27 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2ccc52cb40005f1c@swg.vates.tech>)
 id 6b3677fd-2eae-0a2a0a5409dd-0a2a450cdec4-14
 for <xen-devel@lists.xenproject.org>; Thu, 31 Dec 2026 16:43:27 +0100
Received: from [185.255.28.18] (helo=prod-mta-13.swg-srv.net)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2ccc52cb40005f1c@swg.vates.tech>)
 id 6b36781e-f479-0a2a450c0019-b9ff1c129407-3
 for <xen-devel@lists.xenproject.org>; Thu, 31 Dec 2026 16:43:27 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a2ccc52cb40005f1c.007 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Thu, 31 Dec 2026 15:43:23 +0000
Received: from [100.68.94.6] (areims-651-1-80-194.w90-18.abo.wanadoo.fr
 [90.18.187.194]) (Authenticated sender: baptiste.le-duc)
 by mail2.vates.fr (Postfix) with ESMTPSA id F1FBE920043;
 Thu, 31 Dec 2026 15:43:22 +0000 (UTC)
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
 q=dns/txt; s=selector1; bh=OAvJyBqFyaeTUJ/y6XGdPSDG1mANVZCAVCTMsFpQxZY=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:content-transfer-encoding:in-reply-to:references:feedback-id;
 b=ncEYItr+nge9yGuVweSnx87SW6hESi4KRfR8NbCpUsbpCiUzLRXaNprkRcFIkJop2FrLy6/rr
 2KkA2GlRciOgF7OP08K4zAfAy/79ZdRMd8aOYHkDV/m3QZdGB+k/VCkAJEPw+t6T2lWQUwV4o3S
 fW1PmkYXYoJa/yVZQ4aiuvoVcZGIVhY8SXnBEXkzWEbNek381P02gM2hU3iv8jKgogInTpXji//
 K85P7C5RgzZwlP44wovQ5Pq4FGeIa3T/0pX0S5otS3eNadPokqXT6lKXY10U7D9tgDYFi3doTr3
 e/2a/81nw5FV7HfuAlrb8Ag465Y6xGeBsU0UEBjzvx9g==
X-Zone-Loop: 37257629067d7563a801f070070bdb89db8cc692f5cb
x-campaign-type: default
x-transaction-id: 3baff99d-b97e-480f-a0b9-93617a42ede9
x-swg-uid: 01-b0358b1c-fac8-4ab1-bf69-c8d7242af058
X-Mailer: Sweego
Message-ID:
 <1798731803.8631fc262581453bbf619ec5b2062170.1a2ccc52cb40005f1c@vates.tech>
x-swg-bid: 1798731803.8631fc262581453bbf619ec5b2062170.1a2ccc52cb40005f1c
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v5 11/39] xen/riscv: extend exception tables with type
 and data fields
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
In-Reply-To: <011ef2953423844965b8d83b36ce95c3370e3bff.1798106449.git.oleksii.kurochko@gmail.com>
References: <cover.1798106449.git.oleksii.kurochko@gmail.com>
 <011ef2953423844965b8d83b36ce95c3370e3bff.1798106449.git.oleksii.kurochko@gmail.com>
Date: Thu, 31 Dec 2026 16:43:14 +0100
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798731797; l=600;
 i=baptiste.le-duc@vates.tech; s=20260810; h=from:subject:message-id;
 bh=/6NNCWvLJZdHQFRLU5jjafFhjGm2tBxWd3rTOD8S/tw=;
 b=UNPI8YOIVg/K4mi2yz6/XRdSKmSNCk0jr4DOK1QYTCL+1/rCFQ9kmSrPMYX6AHrNETKIcGySN
 cpn++Q0BTGGBCZXhkpPCJfGjqPq+IKrp50/97EdlYcOZp6undjuZ3FG
X-Developer-Key: i=baptiste.le-duc@vates.tech; a=ed25519;
 pk=N+BbdvMXRzrCuX/ieh4RWodiAKcLNvI+KjflcZ0oXCo=
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1798731803201
X-purgate-ID: tlsNG-d25034/1798731807-004CFA5B-BDD26BDD/0/0
X-purgate-type: clean
X-purgate-size: 600
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> [ ... 364 lines skipped ... ]
> --- a/xen/arch/riscv/include/asm/processor.h
> +++ b/xen/arch/riscv/include/asm/processor.h
> @@ -12,7 +12,19 @@
>  
>  #ifndef __ASSEMBLER__
>  
> -/* On stack VCPU state */
> +/*
> + * On stack VCPU state.
Nit: as you're already touching this comment, "On stack VCPU state"
isn't quite right: the frame holds Xen's own registers when the trap was
taken in Xen context like hlvx instruction, which is precisely the case
the exception table is for. Maybe "On stack register state" would be
better?

-- 
Baptiste Le Duc <baptiste.le-duc@vates.tech>

