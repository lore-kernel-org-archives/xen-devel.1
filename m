Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F48F60726D8
	for <xen-devel@archiver.kernel.org>; Mon, 21 Dec 2026 18:38:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=bernhard.kaindl.dev header.i=@bernhard.kaindl.dev header.a=rsa-sha256 header.s=mailo header.b=jtDbZixe
Received: from list by lists.xenproject.org with outflank-mailman.1544432.1719713 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfiGa-0001Wy-ER; Mon, 21 Dec 2026 18:37:48 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1544432.1719713; Mon, 21 Dec 2026 18:37:48 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfiGa-0001Wr-Aa; Mon, 21 Dec 2026 18:37:48 +0000
Received: by outflank-mailman (input) for mailman id 1544432;
 Mon, 21 Dec 2026 18:37:46 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <xen-devel@bernhard.kaindl.dev>) id 1xfiGY-0001WY-Kv
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 18:37:46 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfiGY-00A2Qf-1p
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 19:37:46 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <xen-devel@bernhard.kaindl.dev>)
 id 6b2971e3-8faa-0a2a0a5109dd-0a2a4509c090-14
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 19:37:45 +0100
Received: from [213.182.54.11] (helo=mailo.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <xen-devel@bernhard.kaindl.dev>)
 id 6b2971f9-be1a-0a2a45090019-d5b6360be2ac-3
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 19:37:45 +0100
Received: by be1-2.in.mailobj.net [192.168.91.12] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Mon, 21 Dec 2026 19:37:41 +0100 (CET)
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
	s=mailo; t=1797878262;
	bh=7ni7+qK7AbPxeI+qPx7X3UI3kxFXWyTTPDLT5RbDFNQ=;
	h=X-EA-Auth:Message-ID:Date:MIME-Version:Subject:To:Cc:References:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	b=jtDbZixemUVBhXSoZTJTm5ukCFi8T+Jij3C8jfhqLF2ydH5S1tGBR9iq+4L89zGeF
	 bfyoBwHwJvIyh1anDzgZaav4XerzJ85E++rOUwd1UNM/XYEDP9slTwzLcvRS7xnkCF
	 B6acLdsbaCiFO0IzkVZIRKEtJmG5xyGm8xd9ViL4=
X-EA-Auth: 9MCsc1Lz2CrfZCbHQGWJtwIveGBJnAkCzXgHYAtvUtiqy8EI38Dq1qrA3LDqs8ipsfw6IO+OsqK83SebFyu4Y6uaOm5RGKP5VR3PvQJXSbj4f6X6baz+tw==
Message-ID: <253d2cdf-2797-4d37-8612-a4b1aa246aa6@bernhard.kaindl.dev>
Date: Mon, 21 Dec 2026 19:37:36 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 4/8] docs: Switch to the PyData theme with light and dark
 mode
To: Stefano Stabellini <sstabellini@kernel.org>
Cc: xen-devel@lists.xenproject.org,
 Baptiste Le Duc <baptiste.le-duc@vates.tech>,
 Bernhard Kaindl <bernhard.kaindl@citrix.com>,
 Bernhard Kaindl <xen-devel@bernhard.kaindl.dev>
References: <20261216-claims-docs-v8-v1-0-1bd2471c83f7@bernhard.kaindl.dev>
 <20261216-claims-docs-v8-v1-4-1bd2471c83f7@bernhard.kaindl.dev>
 <d2fd1950-f60f-bbb3-91df-e7739964f8ca@kernel.org>
Content-Language: en-US
From: Bernhard Kaindl <xen-devel@bernhard.kaindl.dev>
In-Reply-To: <d2fd1950-f60f-bbb3-91df-e7739964f8ca@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-bad1c0/1797878265-3A6DA034-AB8E1162/0/0
X-purgate-type: clean
X-purgate-size: 434
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Stefano,

Thank you for your review of v1!
I addressed all your v1 review comments with v2, just one explanation 
here is needed:

On 17/12/2026 03:04, Stefano Stabellini wrote:
>> +            out = os.path.join(app.outdir, "_static", version_switcher_json)
> nothign seems to read this file, can it be dropped?
No, it is read by the installed theme, which is why you can't see it  in 
the patch.
cu, Bernhard



