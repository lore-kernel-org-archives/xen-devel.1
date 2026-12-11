Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 533D9606A31A
	for <xen-devel@archiver.kernel.org>; Fri, 11 Dec 2026 15:20:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=nVM2nhqN
Received: from list by lists.xenproject.org with outflank-mailman.1524216.1710760 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xc2PT-0002WW-Gn; Fri, 11 Dec 2026 15:19:47 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1524216.1710760; Fri, 11 Dec 2026 15:19:47 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xc2PT-0002WP-Dg; Fri, 11 Dec 2026 15:19:47 +0000
Received: by outflank-mailman (input) for mailman id 1524216;
 Fri, 11 Dec 2026 15:19:46 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a265b04e780002dc8@swg.vates.tech>)
 id 1xc2PS-0002WG-7S
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 15:19:46 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xc2PR-005YZY-J5
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 16:19:45 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a265b04e780002dc8@swg.vates.tech>)
 id 6b1c1479-e002-0a2a0a5209dd-0a2a450bd200-48
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 16:19:45 +0100
Received: from [185.255.28.35] (helo=prod-mta-13-02.swg-srv.net)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a265b04e780002dc8@swg.vates.tech>)
 id 6b1c1491-b7e8-0a2a450b0019-b9ff1c238243-3
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 16:19:45 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-02.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a265b04e780002dc8.008 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Fri, 11 Dec 2026 15:19:42 +0000
Received: from [100.68.94.6] (areims-651-1-80-194.w90-18.abo.wanadoo.fr
 [90.18.187.194]) (Authenticated sender: baptiste.le-duc)
 by mail2.vates.fr (Postfix) with ESMTPSA id 133F583590;
 Fri, 11 Dec 2026 16:19:42 +0100 (CET)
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
 q=dns/txt; s=selector1; bh=jZuGuSTRmIlcPEONQrypkewj0jF8dSIbHgHmThSGvNE=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:content-transfer-encoding:in-reply-to:references:feedback-id;
 b=nVM2nhqNQq7xImxt9T5nO/M0wzIq1wTTXT3dsl60Tm6Yoz3TINoh+CmdYPnsuwpmMbWWaeT54
 vcJuUtMjq6bQuGl+PfGVS7yW/j2DhFiXYqpferho4qNaFYzQCIf4nTQghHvv8ijMmdnFK1izjDm
 fN4CvQiWhE+ZwhnRdKPdgrfPHgcniX++/9INgwH7vkpovIfTqYJ0dQaNPKwHgvpNRMCAq6qULHf
 uwdTpE/gytHSYMCDXMj+EfR7t/pgJ2pvqVOEW7s1XzjoppE2hjG5GB6ie5oLlOZiERlx2lA+pCm
 FiqQLzWKtvDEkN6GlOMyrxJs6yJ5WQFiAeRyyiUhgXBA==
X-Zone-Loop: 6a2982f63aea6369aa12344579c696a6bcf914e2e9ac
x-campaign-type: default
x-transaction-id: 92af97f9-ac43-444e-b422-4bf0a69304de
x-swg-uid: 01-d3a4dad9-b5c7-4f41-b05b-aa6823e955f2
X-Mailer: Sweego
Message-ID:
 <1797002383.8631fc262581453bbf619ec5b2062170.1a265b04e780002dc8@vates.tech>
x-swg-bid: 1797002383.8631fc262581453bbf619ec5b2062170.1a265b04e780002dc8
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 1/2] xen/riscv: panic if hstateen0 isn't accessible
From: Baptiste Le Duc <baptiste.le-duc@vates.tech>
To: Carlo Caione <ccaione@baylibre.com>
Cc: xen-devel@lists.xenproject.org, 
 Alistair Francis <alistair.francis@wdc.com>, 
 Baptiste Le Duc <baptiste.le-duc@vates.tech>, 
 Connor Davis <connojdavis@gmail.com>, 
 Oleksii Kurochko <oleksii.kurochko@gmail.com>, 
 Andrew Cooper <andrew.cooper3@citrix.com>, 
 Anthony PERARD <anthony.perard@vates.tech>, 
 Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jbeulich@suse.com>, 
 Julien Grall <julien@xen.org>, 
 =?utf-8?q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>, 
 Stefano Stabellini <sstabellini@kernel.org>, 
 =?utf-8?q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>
In-Reply-To: <20261211-riscv-guest-stateen-v3-1-d75649d5b54d@baylibre.com>
References: <20261211-riscv-guest-stateen-v3-0-d75649d5b54d@baylibre.com>
 <20261211-riscv-guest-stateen-v3-1-d75649d5b54d@baylibre.com>
Date: Fri, 11 Dec 2026 16:19:35 +0100
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797002376; l=658;
 i=baptiste.le-duc@vates.tech; s=20260810; h=from:subject:message-id;
 bh=YcXvMv2Kdx7/m92EgWKIEBMbxoCO1xO/REefCcT7UWE=;
 b=0DduYYcvX4WGIRRLGTfjg3PZHMnc41qvQXyYE3vviESasbEBCmTnd91738pVfJzqpFUwXqX26
 U71CuJNrgOiBRH7wkMX5+sXkbTxOXNw+4kBsDg8QBFlzMy9gaCrtN9h
X-Developer-Key: i=baptiste.le-duc@vates.tech; a=ed25519;
 pk=N+BbdvMXRzrCuX/ieh4RWodiAKcLNvI+KjflcZ0oXCo=
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1797002382291
X-purgate-ID: tlsNG-42698a/1797002385-A82F49EA-F5222941/0/0
X-purgate-type: clean
X-purgate-size: 658
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 11 Dec 2026 13:07:55 +0100, Carlo Caione <ccaione@baylibre.com> wrote:
> "riscv,isa" describes the hardware, not what M-mode has delegated. If
> firmware leaves mstateen0.SE0 clear, any access to hstateen0 from
> HS-mode raises an illegal instruction exception, and Xen crashes during
> boot in init_csr_masks(), the first place to touch the register, with
> no hint at the cause.
> 
> Xen can't work around it either: the other hstateen0 bits keep applying
> to guests, with a value Xen can neither read nor set.
> 
> [...]

Reviewed-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>

-- 
Baptiste Le Duc <baptiste.le-duc@vates.tech>

