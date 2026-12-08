Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C661606A32F
	for <xen-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:48:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=V5rqQNkg
Received: from list by lists.xenproject.org with outflank-mailman.1518617.1707361 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaxQq-0001Rn-0m; Tue, 08 Dec 2026 15:48:44 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1518617.1707361; Tue, 08 Dec 2026 15:48:43 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaxQp-0001Rf-Td; Tue, 08 Dec 2026 15:48:43 +0000
Received: by outflank-mailman (input) for mailman id 1518617;
 Tue, 08 Dec 2026 15:48:41 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92) id 1xaxQn-0001RZ-Sh
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 15:48:41 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xaxQm-006D9P-PP
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 16:48:40 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a25657b6dd000ad91@swg.vates.tech>)
 id 6b1826ca-e002-0a2a0a5209dd-0a2a4508c2a6-34
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 16:48:40 +0100
Received: from [185.255.28.34] (helo=prod-mta-13-01.swg-srv.net)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a25657b6dd000ad91@swg.vates.tech>)
 id 6b1826d8-f659-0a2a45080019-b9ff1c2296df-3
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 16:48:40 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-01.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a25657b6dd000ad91.007 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Tue, 08 Dec 2026 15:48:38 +0000
Received: from [100.68.94.6] (areims-651-1-80-194.w90-18.abo.wanadoo.fr
 [90.18.187.194]) (Authenticated sender: baptiste.le-duc)
 by mail2.vates.fr (Postfix) with ESMTPSA id BCB4E82024;
 Tue,  8 Dec 2026 16:48:37 +0100 (CET)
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
 q=dns/txt; s=selector1; bh=QAoODzD9njU0AhykgvLgR+6W4WnmgYs2K2dZ92irGcU=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:content-transfer-encoding:in-reply-to:references:feedback-id;
 b=V5rqQNkgJMqHSE/HaVsJA6fuae8jdlEq+YFv70jYRrZ2QzyaUm3zCEtLiFnmOaV2Fn/JqN4Fg
 kGwIVkP2qxKo52mOmtjfmT6ZGsUVUO+VWvbmJRIQLOfemFFncnttacTUf/3+BpflUn1IYFvkcf/
 OG2Xc4lvB2PncHdf1PMwJTuknUOEKF72m9irtX0wECaIm53E6JnT2vmhXTH0xhMWVrMwVrCL00j
 BBH5QD5IxcHd1KffaHcHoTwLGL9J/p2MCigJllgSFiY6cMJBQ51oUZTkUTbgeaoOFMt0SfCvYQ8
 V0mPXO0TZMxPczo6S8AzlT8jU6C9YG8VVHTI6OcMwVbA==
X-Zone-Loop: 6c28b77cc427ed1f4d9259b4bfb2a7c727bc6e168292
x-campaign-type: default
x-transaction-id: fd1c8934-246f-4961-b918-3be246f973a0
x-swg-uid: 01-12ec6029-1596-4971-890b-164c2c1cf992
X-Mailer: Sweego
Message-ID:
 <1796744918.8631fc262581453bbf619ec5b2062170.1a25657b6dd000ad91@vates.tech>
x-swg-bid: 1796744918.8631fc262581453bbf619ec5b2062170.1a25657b6dd000ad91
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2] xen/riscv: look up exception table entries by
 faulting address
From: Baptiste Le Duc <baptiste.le-duc@vates.tech>
To: Oleksii Kurochko <oleksii.kurochko@gmail.com>
Cc: xen-devel@lists.xenproject.org, Bruno Verachten <gounthar@gmail.com>, 
 Alistair Francis <alistair.francis@wdc.com>, 
 Baptiste Le Duc <baptiste.le-duc@vates.tech>, 
 Connor Davis <connojdavis@gmail.com>, 
 Andrew Cooper <andrew.cooper3@citrix.com>, 
 Anthony PERARD <anthony.perard@vates.tech>, 
 Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jbeulich@suse.com>, 
 Julien Grall <julien@xen.org>, 
 =?utf-8?q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>, 
 Stefano Stabellini <sstabellini@kernel.org>
In-Reply-To: <20261208153516.392508-1-oleksii.kurochko@gmail.com>
References: <20261208153516.392508-1-oleksii.kurochko@gmail.com>
Date: Tue, 08 Dec 2026 16:48:31 +0100
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796744912; l=639;
 i=baptiste.le-duc@vates.tech; s=20260810; h=from:subject:message-id;
 bh=27wqRCDbJt2QE0pR86pX7IB/lFc0hw9NfMXzMlik/Kc=;
 b=S9uao8aV8yC0hqEuPnENwFfELP5gre//NXTmxrX5C1DAXtwaXUc+WU3z4ysCyApl34nM72aWW
 Jz5JphFdFU7BxQeNKDDuN9pTaEDalHneSaxQ7f66n2uErjZmOVuKuPm
X-Developer-Key: i=baptiste.le-duc@vates.tech; a=ed25519;
 pk=N+BbdvMXRzrCuX/ieh4RWodiAKcLNvI+KjflcZ0oXCo=
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1796744917972
X-purgate-ID: tlsNG-c1860d/1796744920-DF8D587B-4003FB64/10/73395122804
X-purgate-type: spam
X-purgate-size: 639
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 08 Dec 2026 16:35:16 +0100, Oleksii Kurochko <oleksii.kurochko@gmail.com> wrote:
> fixup_exception() searched the exception table with a key built on its
> own stack: key.insn = pc - &key.insn, the distance from the key.insn
> field to pc. key.insn is an int32_t, so this only works while the stack
> is within 2 GiB of Xen's text. Today that holds, as Xen runs on
> cpu0_boot_stack, which is part of the Xen image, and the existing users
> (csr_read_safe() and the A/D update probe) run at boot.
> 
> [...]

Reviewed-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>

-- 
Baptiste Le Duc <baptiste.le-duc@vates.tech>

