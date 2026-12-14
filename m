Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63567606A33A
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 14:16:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=fUwZqZFB
Received: from list by lists.xenproject.org with outflank-mailman.1530071.1712822 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd6qi-0005UD-3i; Mon, 14 Dec 2026 14:16:20 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1530071.1712822; Mon, 14 Dec 2026 14:16:20 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd6qi-0005U6-0V; Mon, 14 Dec 2026 14:16:20 +0000
Received: by outflank-mailman (input) for mailman id 1530071;
 Mon, 14 Dec 2026 14:16:19 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a274e948fa000a182@swg.vates.tech>)
 id 1xd6qg-0005U0-O0
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 14:16:19 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xd6qf-00FdiO-5K
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 15:16:17 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a274e948fa000a182@swg.vates.tech>)
 id 6b1ffa26-bab6-0a2a0a5309dd-0a2a450cab30-36
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 15:16:17 +0100
Received: from [185.255.28.34] (helo=prod-mta-13-01.swg-srv.net)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a274e948fa000a182@swg.vates.tech>)
 id 6b1ffa30-f479-0a2a450c0019-b9ff1c22a44f-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 15:16:16 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-01.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a274e948fa000a182.006 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Mon, 14 Dec 2026 14:16:15 +0000
Received: from [192.168.1.37] (lfbn-lyo-1-344-32.w2-7.abo.wanadoo.fr
 [2.7.177.32]) (Authenticated sender: baptiste.le-duc)
 by mail2.vates.fr (Postfix) with ESMTPSA id 874F882B57;
 Mon, 14 Dec 2026 15:16:14 +0100 (CET)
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
 q=dns/txt; s=selector1; bh=0A25yAgfw6c1x7heO4LWuMqhiZJ2wS7SC7p6CQuC59k=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:content-transfer-encoding:in-reply-to:references:feedback-id;
 b=fUwZqZFBvyYpEaNgFTVoiVuvkGCdo+oCLZx4sdQUQwix5/ntSuDB5dCFUEF/YURPUQ8D0Whyv
 eVRBQGoFdc5A3Icnml70/FOpv5vyHnFxHU9NWgXgtARV9u07IiVxkAOtCmpe/RnXd+KMZn7GFFT
 KP69t7pjmUmsQE5bc6r3P88VwrZyj9c1iA0clvNCD/DtqR3FuOHhKtU7NABtdaLrtmN+JV+Nkn8
 jGfzyRVfHQaWk86vL9CKZqz33AfAAYxwj8gmjtTYJa5Aq3Ji1n836bIpjeRf9d41TKqnn+MxUiA
 3ByasefOFx9qCqVb3zsw0SKLD5oQGW3rYlnovjuJIGQw==
X-Zone-Loop: f4c2c4f179ae837543df87c79a02193bf3534e31f2ee
x-campaign-type: default
x-transaction-id: 1fab245e-2526-412a-af15-a4947879060e
x-swg-uid: 01-93b000b9-a5a5-4dad-be76-47250e519d67
X-Mailer: Sweego
Message-ID:
 <1797257775.8631fc262581453bbf619ec5b2062170.1a274e948fa000a182@vates.tech>
x-swg-bid: 1797257775.8631fc262581453bbf619ec5b2062170.1a274e948fa000a182
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v4 20/42] xen/riscv: add helpers for decoding a trapped
 load or store
From: Baptiste Le Duc <baptiste.le-duc@vates.tech>
To: Oleksii Kurochko <oleksii.kurochko@gmail.com>
Cc: xen-devel@lists.xenproject.org, 
 Romain Caritey <Romain.Caritey@microchip.com>, 
 Alistair Francis <alistair.francis@wdc.com>, 
 Baptiste Le Duc <baptiste.le-duc@vates.tech>, 
 Connor Davis <connojdavis@gmail.com>, 
 Andrew Cooper <andrew.cooper3@citrix.com>, 
 Anthony PERARD <anthony.perard@vates.tech>, 
 Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jbeulich@suse.com>, 
 Julien Grall <julien@xen.org>, 
 =?utf-8?q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>, 
 Stefano Stabellini <sstabellini@kernel.org>
In-Reply-To: <6cf77156985468c82e060c0788be83da2e24714f.1794562488.git.oleksii.kurochko@gmail.com>
References: <cover.1794562488.git.oleksii.kurochko@gmail.com>
 <6cf77156985468c82e060c0788be83da2e24714f.1794562488.git.oleksii.kurochko@gmail.com>
Date: Mon, 14 Dec 2026 15:16:07 +0100
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797257769; l=663;
 i=baptiste.le-duc@vates.tech; s=20260810; h=from:subject:message-id;
 bh=Ar3VMqJdmQ+2ZrNoC4JBr+09o5RAn+MiLJo7aTB0/us=;
 b=/Jl7KSys4FPhJ+w0fgoxLanY20Y8mwiA5Dx/z8FDSWYJOGYakuwu63/wRRhdOtlJ5eMFAoLDg
 On0gWUhWLb1COiCz1hdWNnBLlEGqF6jVF/mzAcDmEbU1+PLLuHHqY/I
X-Developer-Key: i=baptiste.le-duc@vates.tech; a=ed25519;
 pk=N+BbdvMXRzrCuX/ieh4RWodiAKcLNvI+KjflcZ0oXCo=
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1797257774759
X-purgate-ID: tlsNG-d25034/1797257777-766DEA5B-41E2F25A/0/0
X-purgate-type: clean
X-purgate-size: 663
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 13 Nov 2026 16:48:41 +0100, Oleksii Kurochko <oleksii.kurochko@gmail.com> wrote:
> emulate_load() and emulate_store() will both need to obtain the
> instruction which caused a guest MMIO trap, decode it, and locate the
> register operand it names. Add what the two share, ahead of either of
> them being implemented: struct decoded_insn, insn_fetch_faulted(),
> decode_ldst_insn(), guest_xlen(), guest_gpr() and advance_pc(), together
> with the XLEN_FIELD_*, INSN_OPCODE_* and RV_RD()/RV_RS2() definitions
> they need.
> 
> [...]

Reviewed-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>

-- 
Baptiste Le Duc <baptiste.le-duc@vates.tech>

