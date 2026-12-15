Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DFC9606A31D
	for <xen-devel@archiver.kernel.org>; Tue, 15 Dec 2026 15:09:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=d8N8Mrt0
Received: from list by lists.xenproject.org with outflank-mailman.1532761.1714986 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdU9P-0000sf-09; Tue, 15 Dec 2026 15:09:11 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1532761.1714986; Tue, 15 Dec 2026 15:09:10 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdU9O-0000sY-TN; Tue, 15 Dec 2026 15:09:10 +0000
Received: by outflank-mailman (input) for mailman id 1532761;
 Tue, 15 Dec 2026 15:09:09 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <uugzozefng@proton.me>) id 1xdU9M-0000ps-VF
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 15:09:09 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdU9M-0040Ww-C4
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 16:09:08 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <uugzozefng@proton.me>)
 id 6b215809-e002-0a2a0a5209dd-0a2a4506d2f8-38
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 16:09:08 +0100
Received: from [109.224.244.26] (helo=mail-24426.protonmail.ch)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <uugzozefng@proton.me>)
 id 6b215813-195a-0a2a45060019-6de0f41aaff1-3
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 16:09:08 +0100
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=protonmail2 header.d=proton.me header.i="@proton.me" header.h="Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:Feedback-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797347337; x=1797606537;
	bh=GAaetEQVj2v3YCE3F1bnlteUPCTUOviq4pkD05dfXQg=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=d8N8Mrt0Mc2sEzxVQr09+A/ieIwYBp4/XQRvRaOP6O1HKq1Rojx5W4VkeJN/V56hE
	 dIGAHnEmwAICVzW0vnK9rspgtl1psJgCXU3OgYYZw8NaEhsxoKNx8/vgbHshMWZ/4N
	 oJjOBwaPQgsN3Cq8amu37qvV0iIjM8hANCbfHxj1cO4Mnh9xRh/et5FBofT6Bd4Nqz
	 X0mQ4lxdPpy42BKPXDaIsz9clvXcMNW+8WJ9P9tuj7CH30VbdOA0NVU9UTYcUUqUha
	 vwIWXs6PB4YbDQj6RjDBjxLLOjBNdPWcfZqXWAuNsBj8qoFBadnAnIzlgLOx+Tx/Xw
	 QsLzljeUE5hCA==
Date: Tue, 15 Dec 2026 15:08:52 +0000
To: Stefano Stabellini <sstabellini@kernel.org>
From: faycalbaklouti <uugzozefng@proton.me>
Cc: Jan Beulich <jan@xenproject.org>, Jan Beulich <jbeulich@suse.com>, Andrew Cooper <andrew.cooper3@citrix.com>, =?utf-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>, Teddy Astie <teddy.astie@vates.tech>, xen-devel@lists.xenproject.org
Subject: Re: [RFC PATCH 0/2] VT-d: walk all fault registers and stop RMRR scope walks at the end
Message-ID: <179734732262.2664677.18154107770427439827@proton.me>
In-Reply-To: <e37cccf5-1c22-55db-4d42-24dc845cdadf@kernel.org>
References: <179711021235.3735659.5086459426218107048@proton.me> <c822ed52-ed27-4331-9a6f-3371bd00fd97@suse.com> <179726911339.1694759.7032500333333801747@proton.me> <e37cccf5-1c22-55db-4d42-24dc845cdadf@kernel.org>
Feedback-ID: 238960084:user:proton
X-Pm-Message-ID: af10df7016a70cff906274ee0068a6ca894ef124
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-purgate-ID: tlsNG-16d1c6/1797347348-FD00977B-8609CC4B/0/0
X-purgate-type: clean
X-purgate-size: 565
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 14 Dec 2026, Stefano Stabellini wrote:
> - Bug reports without a patch, ideally with a short description and a
>   reproducer. These are very welcome and straightforward.

That's clear, thank you. When I report a bug to the Xen lists
from now on, I'll send a description and a reproducer, and no patch.
I won't send 2/2, and I won't resend the RFC patches that are
already on xen-devel.

Models used: draft by Claude Opus 5.5, text by Claude Fable 5.2, review by =
GPT 6.3 Astra, Gemini 4 Neon and Claude Opus 5.5.
Written with AI assistance.


