Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B922C606A339
	for <xen-devel@archiver.kernel.org>; Thu,  3 Dec 2026 08:39:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=lRhtwfOg
Received: from list by lists.xenproject.org with outflank-mailman.1511845.1704218 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZ2L6-0004WT-Pk; Thu, 03 Dec 2026 08:38:52 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1511845.1704218; Thu, 03 Dec 2026 08:38:52 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZ2L6-0004WM-MU; Thu, 03 Dec 2026 08:38:52 +0000
Received: by outflank-mailman (input) for mailman id 1511845;
 Thu, 03 Dec 2026 08:38:52 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <mjt@tls.msk.ru>) id 1xZ2L5-0004W0-VO
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 08:38:51 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZ2L4-0011LT-R2
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 09:38:50 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <mjt@tls.msk.ru>)
 id 6b112a8e-e002-0a2a0a5209dd-0a2a4501c2c0-20
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 09:38:50 +0100
Received: from [212.248.84.144] (helo=isrv.corpit.ru)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <mjt@tls.msk.ru>)
 id 6b112a9a-5bcc-0a2a45010019-d4f85490a7df-3
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 09:38:50 +0100
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id 773401EC4A8;
 Thu, 03 Dec 2026 11:38:49 +0300 (MSK)
Received: from [192.168.177.130] (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id 25BA246EAF4;
 Thu, 03 Dec 2026 11:38:49 +0300 (MSK)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=202602 header.d=tls.msk.ru header.i="@tls.msk.ru" header.h="Date:Subject:To:Cc:References:From:In-Reply-To"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
	t=1796287129; bh=XlyuUAdU+VzVa0Z3yRryFSIo1ds2gLzUgxNNfaklRPc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=lRhtwfOgy3hxQDhU2943ghOyYL4EFQ0jWE4a4m60IpgorDd1tcm94pvGdclLKj2Lj
	 3UMZShWTyywdkNfJf7hmd1ygAn3gQ6Vaz1ts+V21XDVzDFsbQQmFWBuaBYJSTSlTMx
	 ul4m/J4ZTXHj9ILPuNCi0bhi5rEi3hEJg303fBN7Mu2CaWeSZAcS4cfxX7eqoaLzoa
	 mftjePm9X4374H/S6Gdvhurcri6FA7vrUemp2gRsd58LehVE7XbTr4yRaTrjtKHdA1
	 bcw97gHDWgDPL1WOf3uwq/hw96imscsRoeISOm/ZDkzfBqyjoxX+scmW149PK5cAm+
	 0rT5uIBa0u3OA==
Message-ID: <f1fd888b-63e2-482c-bb3a-afe01aa2466c@tls.msk.ru>
Date: Thu, 3 Dec 2026 11:38:49 +0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PULL 00/21] xen queue
To: David Woodhouse <dwmw2@infradead.org>, qemu-devel@nongnu.org
Cc: xen-devel@lists.xenproject.org, kvm@vger.kernel.org,
 Paolo Bonzini <pbonzini@redhat.com>, Peter Maydell
 <peter.maydell@linaro.org>, Paul Durrant <paul@xen.org>,
 Stefano Stabellini <sstabellini@kernel.org>,
 Anthony PERARD <anthony@xenproject.org>,
 "Edgar E . Iglesias" <edgar.iglesias@gmail.com>,
 "Michael S . Tsirkin" <mst@redhat.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Marcelo Tosatti <mtosatti@redhat.com>,
 =?UTF-8?Q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>,
 Jason Wang <jasowangio@gmail.com>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 =?UTF-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>,
 Hui Peng <benquike@gmail.com>, Mark Syms <mark.syms@citrix.com>,
 Feifan Qian <bea1e@proton.me>, QEMU Stable <qemu-stable@nongnu.org>
References: <20261130143619.219423-1-dwmw2@infradead.org>
 <dacba9ce-4692-4393-9414-ae8f5f8b204e@tls.msk.ru>
 <948daf87c6bf1373ccbd7a6f93fe4f035c33806a.camel@infradead.org>
Content-Language: en-US, ru-RU
From: Michael Tokarev <mjt@tls.msk.ru>
In-Reply-To: <948daf87c6bf1373ccbd7a6f93fe4f035c33806a.camel@infradead.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-d62444/1796287130-4FF485FD-E052CAAD/0/0
X-purgate-type: clean
X-purgate-size: 452
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/26 03:19, David Woodhouse wrote:
> On Thu, 2026-12-03 at 00:47 +0300, Michael Tokarev wrote:
..
>> The rest seems to be something which should be in current stable series.
..
> The other three of the ones you mentioned are fixing real bugs.

How about the rest of this pull request, am I right all other changes
should go to the stable series?  So it becomes - *all* changes except
of this single 'Hold port_lock'.

Thanks!

/mjt

