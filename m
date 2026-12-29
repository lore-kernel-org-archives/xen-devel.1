Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FE0B606A31F
	for <xen-devel@archiver.kernel.org>; Tue, 29 Dec 2026 17:28:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=OC0nBwAM
Received: from list by lists.xenproject.org with outflank-mailman.1552243.1723926 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xiazm-0005Qf-CX; Tue, 29 Dec 2026 17:28:22 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1552243.1723926; Tue, 29 Dec 2026 17:28:22 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xiazm-0005QY-96; Tue, 29 Dec 2026 17:28:22 +0000
Received: by outflank-mailman (input) for mailman id 1552243;
 Tue, 29 Dec 2026 17:28:20 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2c2d871f5000ce5a@swg.vates.tech>)
 id 1xiazk-0005QS-SG
 for xen-devel@lists.xenproject.org; Tue, 29 Dec 2026 17:28:20 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xiazk-00BFvp-7i
 for xen-devel@lists.xenproject.org; Tue, 29 Dec 2026 18:28:20 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2c2d871f5000ce5a@swg.vates.tech>)
 id 6b33ed7c-e002-0a2a0a5209dd-0a2a4501960c-42
 for <xen-devel@lists.xenproject.org>; Tue, 29 Dec 2026 18:28:20 +0100
Received: from [185.255.28.34] (helo=prod-mta-13-01.swg-srv.net)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2c2d871f5000ce5a@swg.vates.tech>)
 id 6b33edb3-5bcc-0a2a45010019-b9ff1c2286c7-3
 for <xen-devel@lists.xenproject.org>; Tue, 29 Dec 2026 18:28:20 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-01.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a2c2d871f5000ce5a.007 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Tue, 29 Dec 2026 17:28:14 +0000
Received: from [192.168.1.72] (areims-651-1-80-194.w90-18.abo.wanadoo.fr
 [90.18.187.194]) (Authenticated sender: baptiste.le-duc)
 by mail2.vates.fr (Postfix) with ESMTPSA id 78F3A92003E;
 Tue, 29 Dec 2026 17:28:13 +0000 (UTC)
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
 q=dns/txt; s=selector1; bh=wQBuYKmJyPqZVlp6a32/UKeDNJXO55o3oJbNiIyjeFU=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:content-transfer-encoding:in-reply-to:references:feedback-id;
 b=OC0nBwAMkPGx8Q24j2WGbWsXi+ULEad4Zg2qQpU5QYY/wxVcXXlL36f5/U5A+qJa6yJB9IHTR
 B9SVbpXy+1voCTIERGzTGXXwFGGYphL156tamT8atPMCb2X9wrx2M36Kj/tiCcdbnENu4VWZt3r
 TuBr/OOB+9suokIR9uluK2IDUfuo1yOcze3uLD44ouNAAUM0ICWmWIKP8sdTHANK1MvHvK4JlKC
 k1iAwZ4O5YfYyFvnFwXGyxU9+AEKWdXKRudGJnQwYknvC/8jHD2HhUfnWMqJGnyRLpnENx+JE9O
 6iJekRWYTzWaXNO0VwbfixtptbqCMTruL9Plc3BFbtbA==
X-Zone-Loop: 4596d1e1d110ecf14360e6763b88b54c9597592d40d6
x-campaign-type: default
x-transaction-id: dad6fcea-e994-47f0-ae0f-2230cfcc0d88
x-swg-uid: 01-5d46504a-9758-4bca-b5a4-0ee61dd924a2
X-Mailer: Sweego
Message-ID:
 <1798565294.8631fc262581453bbf619ec5b2062170.1a2c2d871f5000ce5a@vates.tech>
x-swg-bid: 1798565294.8631fc262581453bbf619ec5b2062170.1a2c2d871f5000ce5a
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v5 08/39] xen/riscv: implement vCPU context switching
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
In-Reply-To: <279e6dfefc79b2fc7dcef387c4465524f1b209cb.1798106449.git.oleksii.kurochko@gmail.com>
References: <cover.1798106449.git.oleksii.kurochko@gmail.com>
 <279e6dfefc79b2fc7dcef387c4465524f1b209cb.1798106449.git.oleksii.kurochko@gmail.com>
Date: Tue, 29 Dec 2026 18:28:04 +0100
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798565288; l=805;
 i=baptiste.le-duc@vates.tech; s=20260810; h=from:subject:message-id;
 bh=gqSM99UL+HPT6cJhcN9E207528EscbuKLRJenLVmSF8=;
 b=OrZx9+SV6bmJHagNGh0jgVmPdBuiEC6FksrCkdOfnExddP4dP6+YAMHYFQJby5uZFo6Ym1pSu
 BMczPUdRhvNDeRerWooGhZH8Z8ykyrv3K5JxQEg1idREKJdb+8AB8lN
X-Developer-Key: i=baptiste.le-duc@vates.tech; a=ed25519;
 pk=N+BbdvMXRzrCuX/ieh4RWodiAKcLNvI+KjflcZ0oXCo=
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1798565293697
X-purgate-ID: tlsNG-d62444/1798565300-BCCE35FD-6097B719/0/0
X-purgate-type: clean
X-purgate-size: 805
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 24 Dec 2026 17:12:42 +0100, Oleksii Kurochko <oleksii.kurochko@gmail.com> wrote:
> Implement context_switch() and the helpers it needs: save/restore of
> H/VS CSRs, virtual timer and P2M context, and __context_switch() in
> assembly, which switches Xen's own callee-saved state (and thereby the
> stack) from prev to next. The virtual interrupt controller state isn't
> switched here.
> 
> scounteren and senvcfg have no VS copy, so a guest accesses these
> S-level CSRs themselves. Switch them too, so that a guest neither runs
> with nor reads back the values another one has written. A new vCPU
> starts with both at 0, as struct vcpu is allocated zeroed.
> 
> [...]

Reviewed-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>

-- 
Baptiste Le Duc <baptiste.le-duc@vates.tech>

