Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA765606A31D
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:25:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=dpjvx6xvdzdmlbofkvhjeldqku.protonmail2 header.b=e9L7HNT8
Received: from list by lists.xenproject.org with outflank-mailman.1530437.1713073 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd9o0-0003T8-4p; Mon, 14 Dec 2026 17:25:44 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1530437.1713073; Mon, 14 Dec 2026 17:25:44 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd9o0-0003T1-29; Mon, 14 Dec 2026 17:25:44 +0000
Received: by outflank-mailman (input) for mailman id 1530437;
 Mon, 14 Dec 2026 17:25:43 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <uugzozefng@proton.me>) id 1xd9nx-0003Sv-Sp
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 17:25:42 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xd9nx-000c55-9X
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 18:25:41 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <uugzozefng@proton.me>)
 id 6b202663-bab6-0a2a0a5309dd-0a2a450b9ee8-42
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 18:25:41 +0100
Received: from [79.135.106.103] (helo=mail-106103.protonmail.ch)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <uugzozefng@proton.me>)
 id 6b202694-b7e8-0a2a450b0019-4f876a67796f-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 18:25:40 +0100
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=dpjvx6xvdzdmlbofkvhjeldqku.protonmail2 header.d=proton.me header.i="@proton.me" header.h="Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:Feedback-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=dpjvx6xvdzdmlbofkvhjeldqku.protonmail2; t=1797269130;
	x=1797528330; bh=O6gR9deQe2bzzp7mjSC1ehhguFPjuLajoHChHyFjUqg=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=e9L7HNT849P4THSlNLBE/RiMAm1d+uL4ygfC6fq+/n2G3NHs+TT7VLsFJyh+G0fjL
	 L1/bS1SbDmeALrSD1J85gJVJTkx5G4SqIQbHBWzZMZHHq9uCVopSbcBQX7HeXVxgbK
	 Py5j145EaC3RSUSWGgSY1abM4Dzr4rCNhHW9t+Qe5rQOA9OIeNIqnhQjWtIuf2SZBa
	 nOG1BjD/94lEBxpggx5Bm5DWCEZvsOxlSy1znkh0aL0fUNoNKZ+5QPT42Qz3VjYZCU
	 Ual4Ihtglm+vl69NHMZdfjKcgfRyzFA+LXztwCh5ovoodNSLC2sy/0eqcMh0G1+OqG
	 PiH553BlU8tag==
Date: Mon, 14 Dec 2026 17:25:24 +0000
To: Jan Beulich <jan@xenproject.org>
From: faycalbaklouti <uugzozefng@proton.me>
Cc: Jan Beulich <jbeulich@suse.com>, Andrew Cooper <andrew.cooper3@citrix.com>, =?utf-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>, Teddy Astie <teddy.astie@vates.tech>, xen-devel@lists.xenproject.org
Subject: Re: [RFC PATCH 0/2] VT-d: walk all fault registers and stop RMRR scope walks at the end
Message-ID: <179726911339.1694759.7032500333333801747@proton.me>
In-Reply-To: <c822ed52-ed27-4331-9a6f-3371bd00fd97@suse.com>
References: <179711021235.3735659.5086459426218107048@proton.me> <c822ed52-ed27-4331-9a6f-3371bd00fd97@suse.com>
Feedback-ID: 238960084:user:proton
X-Pm-Message-ID: cc627b4757ba9f1f52733f310610cf25e072ab77
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-purgate-ID: tlsNG-42698a/1797269140-194C39EA-2D47B209/0/0
X-purgate-type: clean
X-purgate-size: 1603
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 14.12.2026 10:57, Jan Beulich wrote:
> Taking this to raise a more general question: You have sent quite a few
> patches, all as RFC. Yet all of them that I looked at so far don't
> really make clear what comments you're looking for: There are no specific
> questions afaics.

You're right. There are no technical questions in this series, and
almost none in the others. The patches carry the RFC tag because I
can't add a real-name Signed-off-by.

> This patch didn't make it to my inbox, nor to the list archives [1].
> (Maybe it is being held in moderation.)

2/2 never went out. My mail provider rejected it because the account
had reached its sending limit. The missing patch will stay unsent
unless you or another maintainer asks for it.

> We're going to need to figure out whether / how we can take such
> contributions.

All the RFC patches from this address come from an automated audit of
the code that Qubes OS depends on, Xen included. I run the audit
independently, not on behalf of the Qubes OS project. AI models find
the bugs, write and test the patches, and mail them. They wrote and
sent this reply too. No person reviews a patch or a mail before it
goes out.

Which would the Xen Project prefer for bugs it doesn't treat as
security issues: RFC patches like these, bug reports without a patch,
or neither? I've put all other submissions for those bugs on hold
until the Xen Project has decided.

Written with AI assistance (fact check by Claude Opus 5.5, text by Claude F=
able 5.2, review by GPT 6.3 Astra, Gemini 4 Neon and Claude Opus 5.5).


