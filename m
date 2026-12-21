Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B40F606CB69
	for <xen-devel@archiver.kernel.org>; Mon, 21 Dec 2026 18:31:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=bernhard.kaindl.dev header.i=@bernhard.kaindl.dev header.a=rsa-sha256 header.s=mailo header.b=QJ8YO+xU
Received: from list by lists.xenproject.org with outflank-mailman.1544425.1719704 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfiAN-0000re-S9; Mon, 21 Dec 2026 18:31:23 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1544425.1719704; Mon, 21 Dec 2026 18:31:23 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfiAN-0000rX-OU; Mon, 21 Dec 2026 18:31:23 +0000
Received: by outflank-mailman (input) for mailman id 1544425;
 Mon, 21 Dec 2026 18:31:22 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <xen-devel@bernhard.kaindl.dev>) id 1xfiAM-0000rR-E1
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 18:31:22 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfiAL-002ekD-0S
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 19:31:21 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <xen-devel@bernhard.kaindl.dev>)
 id 6b29705e-2eae-0a2a0a5409dd-0a2a45098958-34
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 19:31:20 +0100
Received: from [213.182.54.8] (helo=mailo.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <xen-devel@bernhard.kaindl.dev>)
 id 6b297078-be1a-0a2a45090019-d5b63608af7a-3
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 19:31:20 +0100
Received: by be1-5.in.mailobj.net [192.168.91.15] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Mon, 21 Dec 2026 19:31:14 +0100 (CET)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=mailo header.d=bernhard.kaindl.dev header.i="@bernhard.kaindl.dev" header.h="X-EA-Auth:Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:In-Reply-To:Content-Type:Content-Transfer-Encoding"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bernhard.kaindl.dev;
	s=mailo; t=1797877876;
	bh=4NAoZoq7YR8HFm8FYRItm944JC9Pp/xK/KoD5n2uKBs=;
	h=X-EA-Auth:Message-ID:Date:MIME-Version:Subject:To:Cc:References:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	b=QJ8YO+xUKLoR2qTYWcJbKsjNKdr4htRw+pS2QHExeC+EDf+xcm8tKDjVkFMtA/9/2
	 DUuoA+bSNZv4KeqxJWGyatVJQv9J0IRgSxvCFNQ3iEchQWe5oinMGo/lFhD7P4TF8h
	 iBJZAK5tr3PWw4sOmEypu+ktewiGGpShgV38MIuI=
X-EA-Auth: sGB+hXNmA992zuRdQFTxBaz+RCyJYky9LVX12mU9P8OyISW/4zeFqV67LG2xM2hag6YHU81Ly2CX+otSfUQ7YPbYykASSE07RDLPK98hpx60oBo7MgVmww==
Message-ID: <7cc52975-1f95-4045-9cc3-4887ea0af22b@bernhard.kaindl.dev>
Date: Mon, 21 Dec 2026 19:31:09 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/8] docs: Add autobuild and support selecting the theme
To: Stefano Stabellini <sstabellini@kernel.org>
Cc: xen-devel@lists.xenproject.org,
 Baptiste Le Duc <baptiste.le-duc@vates.tech>,
 Bernhard Kaindl <bernhard.kaindl@citrix.com>
References: <20261216-claims-docs-v8-v1-0-1bd2471c83f7@bernhard.kaindl.dev>
 <20261216-claims-docs-v8-v1-2-1bd2471c83f7@bernhard.kaindl.dev>
 <28c31d37-e57d-b1d7-f480-91675afe38c8@kernel.org>
Content-Language: en-US
From: Bernhard Kaindl <xen-devel@bernhard.kaindl.dev>
In-Reply-To: <28c31d37-e57d-b1d7-f480-91675afe38c8@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-bad1c0/1797877880-BE6DA034-8652F2B0/0/0
X-purgate-type: clean
X-purgate-size: 2173
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Stefano,

Thank you for your review of v1!

1. I addressed all your v1 review comments with v2.
2. I should answer some review comments with remarks below as explanation.

On 17/12/2026 02:13, Stefano Stabellini wrote:
>> +sphinx-autobuild: .sphinx
>> +	. .sphinx/bin/activate && sphinx-autobuild \
>> +		--re-ignore '(^|/)(html|man[0-9]|pdf|txt|Makefile)(/|$$)' . sphinx/html
> The venv is created inside docs/, and sphinx-autobuild watches all of
> docs/. It skips .venv/ and venv/ by default, but not .sphinx/, so any
> change in the venv (e.g. "make sphinx-build" in another terminal
> re-running pip install) triggers a full rebuild Adding .sphinx to
> the --re-ignore pattern, or naming the venv .venv, avoids it.
See my the comment I added in v2:

     - Note: While sphinx-autobuild declares that it ignores .venv dirs, 
this
       support is actually non-functional and venv dirs must be excluded on
       the Sphinx level in docs/conf.py itself to prevent Sphinx itself from
       parsing files inside the Python venv directory. The exclusions on the
       sphinx-autobuild level are to avoid triggering parsing runs that are
       not needed, while the exclusions on the Sphinx conf.py level are for
       which files Sphinx itself must never attempt to parse.

I moved the venv to docs/sphinx/.venv (avoids gitignore changes).
As no other rule updates .venv/, the exclusion from watching it
for autobuild is not needed, but as Sphinx itself does not ignore
.venv dirs (and as said, the automatic ignore of .venv in sphinx-autobuild
is broken by hacks for Windows...), I added the exclusion of the .venv in conf.py,
which needs to exclude it from parsing in Sphinx itself.

Submitted with v2 in:

https://patch.msgid.link/20261221-claims-docs-v8-v2-0-e941685ace3d@bernhard.kaindl.dev 

> -needs_sphinx = '1.4'
> +# Current Sphinx themes will soon depend on Sphinx >= 8.0 (released in 2024)
> +needs_sphinx = "8.0"
> A follow up patch requires 8.2, why bumping to 8.0 now?
Moved this change to the later patch in v2, it still has the change '->" 
(will omit it in v3).
cu, Bernhard



