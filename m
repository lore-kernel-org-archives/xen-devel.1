Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B59A2606A31F
	for <xen-devel@archiver.kernel.org>; Thu, 31 Dec 2026 14:12:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=O/5jZJ5I
Received: from list by lists.xenproject.org with outflank-mailman.1553652.1724909 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xjGsa-0007IJ-8U; Thu, 31 Dec 2026 14:11:44 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1553652.1724909; Thu, 31 Dec 2026 14:11:44 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xjGsa-0007IC-5Y; Thu, 31 Dec 2026 14:11:44 +0000
Received: by outflank-mailman (input) for mailman id 1553652;
 Thu, 31 Dec 2026 14:11:42 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2cc712715000f201@swg.vates.tech>)
 id 1xjGsY-0007I6-MI
 for xen-devel@lists.xenproject.org; Thu, 31 Dec 2026 14:11:42 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xjGsY-00F5my-2o
 for xen-devel@lists.xenproject.org; Thu, 31 Dec 2026 15:11:42 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2cc712715000f201@swg.vates.tech>)
 id 6b366251-02d0-0a2a0a5309dd-0a2a4507e516-48
 for <xen-devel@lists.xenproject.org>; Thu, 31 Dec 2026 15:11:42 +0100
Received: from [185.255.28.18] (helo=prod-mta-13.swg-srv.net)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2cc712715000f201@swg.vates.tech>)
 id 6b36629c-b4ea-0a2a45070019-b9ff1c12b57f-3
 for <xen-devel@lists.xenproject.org>; Thu, 31 Dec 2026 15:11:41 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a2cc712715000f201.007 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Thu, 31 Dec 2026 14:11:37 +0000
Received: from [100.68.94.6] (areims-651-1-80-194.w90-18.abo.wanadoo.fr
 [90.18.187.194]) (Authenticated sender: baptiste.le-duc)
 by mail2.vates.fr (Postfix) with ESMTPSA id 828F192003E;
 Thu, 31 Dec 2026 14:11:36 +0000 (UTC)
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
 q=dns/txt; s=selector1; bh=9JcKsQqlVYrc/C1sk8iBjZapg6BAU0d8fDJXxma1c6g=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:content-transfer-encoding:in-reply-to:references:feedback-id;
 b=O/5jZJ5IAJ+8PymJKzsqaQV+qjN6N6pELwbZoTrYwrFR4DjzGaAAxVKyqhU/jGD+NRz/zrum9
 ZMT72Dfp7eUR5g0E3muDotCOpWq+KajKARkvusT42Q/g+U4khK9nNlzkwJZnJK2+vY+v1bzteuh
 ouDe4tHIdFgAUXf+ZEcd640eWxKZiU+D9Svc9huESEPa6/VWp0k8B45dQtImyZZdsciSSyCR2cB
 PdvDGFiEHA8gjl9c3C7J6rjC+p8eVnYt6H7T1RYusbIJIrjAasLMqU55Ow/WDU3mZcJDqQGNKCi
 ham8SS89FMC4phlcPK6/HOLDORRQIdq5Jclzr1lcv4sQ==
X-Zone-Loop: 8100104e5ce291a7eacbd3cf57d69505d8063cda3e3d
x-campaign-type: default
x-transaction-id: 0f436b3a-e2cd-4ed6-87c2-850f9cc73093
x-swg-uid: 01-7103694b-81b1-4df3-b001-3a5eeda529b6
X-Mailer: Sweego
Message-ID:
 <1798726297.8631fc262581453bbf619ec5b2062170.1a2cc712715000f201@vates.tech>
x-swg-bid: 1798726297.8631fc262581453bbf619ec5b2062170.1a2cc712715000f201
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v5 12/39] xen/riscv: add guest page fault handling stub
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
In-Reply-To: <78c0f7990d3760eb7d60f8dcb9babeafe8e3e703.1798106449.git.oleksii.kurochko@gmail.com>
References: <cover.1798106449.git.oleksii.kurochko@gmail.com>
 <78c0f7990d3760eb7d60f8dcb9babeafe8e3e703.1798106449.git.oleksii.kurochko@gmail.com>
Date: Thu, 31 Dec 2026 15:11:27 +0100
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798726291; l=1955;
 i=baptiste.le-duc@vates.tech; s=20260810; h=from:subject:message-id;
 bh=6ndq9j0p94IUNY8LmJsEwqiltaHitugq0j7oofaCwv8=;
 b=C0+Atw75CLhyr1ZjWEZCKsBge30/9POSBRMCGg6qlerzig7nvPBDmYjwx2D9fUok3IBD9N7QM
 M/YXPpomREpDM1j4+6bRgB5YvvTP5SCRCOFziKavMJDa7aHR1beWtAX
X-Developer-Key: i=baptiste.le-duc@vates.tech; a=ed25519;
 pk=N+BbdvMXRzrCuX/ieh4RWodiAKcLNvI+KjflcZ0oXCo=
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1798726296727
X-purgate-ID: tlsNG-ef75cf/1798726302-346CAAE4-FB966C40/0/0
X-purgate-type: clean
X-purgate-size: 1955
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> [ ... 221 lines skipped ... ]
> +void handle_guest_page_fault(struct cpu_user_regs *regs, unsigned long cause)
> +{
> +    struct guest_fault gf = {
> +        .regs = regs,
> +        .cause = cause,
> +        .gpa = INVALID_PADDR,
> +    };
> +    int rc;
> +
> +    gf.htinst = csr_read(CSR_HTINST);
> +    gf.htval = csr_read(CSR_HTVAL);
> +    gf.stval = csr_read(CSR_STVAL);
> +
> +    /*
> +     * htinst reports one of the special pseudoinstruction values when both:
> +     *   (a) the fault is caused by an implicit memory access for VS-stage
> +     *       address translation
> +     *   (b) htval holds a nonzero value: the guest physical address of that
> +     *       VS-stage PTE, not of the guest's original access, which is
> +     *       unknown as VS-stage translation didn't complete.

While reading that, I found that htinst_is_pseudo() doesn't check that
htval holds a nonzero value to determine if it's a pseudoinstruction or
not. Is it expected? If yes, it looks weird when reading the comment (and
the commit message).

> [ ... 34 lines skipped ... ]
> +    case CAUSE_FETCH_GUEST_PAGE_FAULT:
> +        /*
> +         * Guest is trying to reach unmapped/unpopulated, or G-stage PTE
> +         * doesn't allow execution (X=0). Generate fetch fault in this case.
> +         */

Just for my own understanding: here the faulting access is the
instruction fetch itself, whose GPA fails G-stage translation, right?
And htinst isn't a pseudoinstruction because it isn't an implicit memory
access for VS-stage translation?

If so, I think it could be worth rewording the comment to something like:

        /*
         * The guest is trying to fetch an instruction from a GPA which is
         * either not mapped in G-stage, or mapped without execute
         * permission (X=0). Inject an instruction access fault.
         */

-- 
Baptiste Le Duc <baptiste.le-duc@vates.tech>

