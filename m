Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED7916073B6E
	for <xen-devel@archiver.kernel.org>; Mon, 21 Dec 2026 18:45:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=bernhard.kaindl.dev header.i=@bernhard.kaindl.dev header.a=rsa-sha256 header.s=mailo header.b=4iXrLcTf
Received: from list by lists.xenproject.org with outflank-mailman.1544443.1719722 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfiO0-0003gd-5g; Mon, 21 Dec 2026 18:45:28 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1544443.1719722; Mon, 21 Dec 2026 18:45:28 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfiO0-0003gT-0p; Mon, 21 Dec 2026 18:45:28 +0000
Received: by outflank-mailman (input) for mailman id 1544443;
 Mon, 21 Dec 2026 18:45:27 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <xen-devel@bernhard.kaindl.dev>) id 1xfiNy-0003gN-Uy
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 18:45:26 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfiNx-002gVJ-HO
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 19:45:25 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <xen-devel@bernhard.kaindl.dev>)
 id 6b2973ac-bab6-0a2a0a5309dd-0a2a4501decc-26
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 19:45:25 +0100
Received: from [213.182.54.15] (helo=mailo.com)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <xen-devel@bernhard.kaindl.dev>)
 id 6b2973c5-5bcc-0a2a45010019-d5b6360fdd84-3
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 19:45:25 +0100
Received: by be1-6.in.mailobj.net [192.168.91.16] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Mon, 21 Dec 2026 19:45:23 +0100 (CET)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=mailo header.d=bernhard.kaindl.dev header.i="@bernhard.kaindl.dev" header.h="X-EA-Auth:Content-Type:Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:In-Reply-To"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bernhard.kaindl.dev;
	s=mailo; t=1797878724;
	bh=BuP0uOy9CNgzMIYdZqgSrFpeQqCs5O/bo/V7Z18jqAg=;
	h=X-EA-Auth:Content-Type:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To;
	b=4iXrLcTfgSPf6h6hWo6SqHGkQAtMYBhPrs4AR4KP8zdakR1PJDf76wHjZfqhTYpJF
	 jz89JDzk7vynuzPiyMxgse8+gKUqnTt5t/VtjjHb1NnM/VOIylK8SaMFjzURn6f5MB
	 rgc+jh3nr5or8iaIst4IgMBcTW5td6vADe6KwgJk=
X-EA-Auth: O/kMTLhpI+VN1nGZgje6AMp2w001RLgrptqn7k8QBXlrUvYxHmwlXcZkFzrG2qLzN0XaWXOrfS77cKveqoUB5IcDJH3AESoaaMfDhnncmYw9agr6Imj26A==
Content-Type: multipart/alternative;
 boundary="------------1JMUSt5dKRWY2Dy0uSXWziZK"
Message-ID: <9fbb385f-0637-46fb-bb3f-afb9bb7cad60@bernhard.kaindl.dev>
Date: Mon, 21 Dec 2026 19:45:18 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/8] docs: Include Markdown design docs in the Sphinx doc
 site
To: =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>
Cc: xen-devel@lists.xenproject.org, Julien Grall <julien@xen.org>,
 Stefano Stabellini <sstabellini@kernel.org>,
 Bernhard Kaindl <bernhard.kaindl@citrix.com>
References: <20261216-claims-docs-v8-v1-0-1bd2471c83f7@bernhard.kaindl.dev>
 <20261216-claims-docs-v8-v1-1-1bd2471c83f7@bernhard.kaindl.dev>
 <ayOtvRnwhNcGL0Kl@Mac.lan>
Content-Language: en-US
From: Bernhard Kaindl <xen-devel@bernhard.kaindl.dev>
In-Reply-To: <ayOtvRnwhNcGL0Kl@Mac.lan>
X-purgate-ID: tlsNG-d62444/1797878725-BCAE05FD-17D9EB0A/0/0
X-purgate-type: clean
X-purgate-size: 2689
X-Spam-Status: No, score=-4.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is a multi-part message in MIME format.
--------------1JMUSt5dKRWY2Dy0uSXWziZK
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 17/12/2026 10:39, Roger Pau Monné wrote:
> I'm a bit unsure whether we want to add the design documents as part
> of the hypervisor Sphinx documentation.  I don't really know the state
> of those, but I bet they are (very) outdated.  For example I don't
> know anyone working on non-cooperative migration anymore, hence
> listing that in the Sphinx documentation could be misleading.
Thanks, I see the non-cooperative migration and qemu-deprivileged docs
haven't been updated for many years so, I exclude them.

However, to not accidentally omit docs, Sphinx warns when files are not
included in the doctree. This means we've to move those orphaned files
to an excluded directory. I added this change in v2:

- Move docs on non-cooperative migration and qemu-deprivileged to orphaned
   and exclude them while parsing to postpone decisions about them.

This completes all comments I had to add for the v1 review, v2 is submitted for review.
cu, Bernhard

--------------1JMUSt5dKRWY2Dy0uSXWziZK
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: 8bit

<!DOCTYPE html>
<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
  </head>
  <body>
    <div class="moz-cite-prefix">On 17/12/2026 10:39, Roger Pau Monné
      wrote:</div>
    <blockquote type="cite" cite="mid:ayOtvRnwhNcGL0Kl@Mac.lan">
      <pre wrap="" class="moz-quote-pre">I'm a bit unsure whether we want to add the design documents as part
of the hypervisor Sphinx documentation.  I don't really know the state
of those, but I bet they are (very) outdated.  For example I don't
know anyone working on non-cooperative migration anymore, hence
listing that in the Sphinx documentation could be misleading.</pre>
    </blockquote>
    Thanks, I see the non-cooperative migration and qemu-deprivileged
    docs<br>
    haven't been updated for many years so, I exclude them.<br>
    <br>
    However, to not accidentally omit docs, Sphinx warns when files are
    not<br>
    included in the doctree. This means we've to move those orphaned
    files<br>
    to an excluded directory. I added this change in v2:
    <pre id="b">- Move docs on non-cooperative migration and qemu-deprivileged to orphaned
  and exclude them while parsing to postpone decisions about them.

This completes all comments I had to add for the v1 review, v2 is submitted for review.
cu, Bernhard</pre>
  </body>
</html>

--------------1JMUSt5dKRWY2Dy0uSXWziZK--



