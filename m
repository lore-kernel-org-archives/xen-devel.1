Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99E11606A31A
	for <xen-devel@archiver.kernel.org>; Fri, 11 Dec 2026 10:22:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xenproject.org header.i=@xenproject.org header.a=rsa-sha256 header.s=20200302mail header.b=aOrTTI2x
Received: from list by lists.xenproject.org with outflank-mailman.1523648.1710346 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbxlh-0007iC-1o; Fri, 11 Dec 2026 10:22:25 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1523648.1710346; Fri, 11 Dec 2026 10:22:25 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbxlg-0007i5-UV; Fri, 11 Dec 2026 10:22:24 +0000
Received: by outflank-mailman (input) for mailman id 1523648;
 Fri, 11 Dec 2026 10:22:24 +0000
Received: from mail.xenproject.org ([104.130.215.37])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <roger@xenproject.org>) id 1xbxlg-0007hy-5J
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 10:22:24 +0000
Received: from xenbits.xenproject.org ([104.239.192.120])
 by mail.xenproject.org with esmtp (Exim 4.98.2)
 (envelope-from <roger@xenproject.org>) id 1xbxlf-00000007hrG-2OvL;
 Fri, 11 Dec 2026 10:22:23 +0000
Received: from 224.pool85-54-217.dynamic.orange.es ([85.54.217.224]
 helo=localhost) by xenbits.xenproject.org with esmtpsa (TLS1.3) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.98.2)
 (envelope-from <roger@xenproject.org>) id 1xbxlf-00000003iNp-15g3;
 Fri, 11 Dec 2026 10:22:23 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=xenproject.org; s=20200302mail; h=In-Reply-To:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date;
	bh=WbnbpodUJ0Tf+W4aA411TW2+Yy+yVORZRMo+Yf12qBY=; b=aOrTTI2xKzYufNYZhJ4A7ruZ9k
	UwMDHWm6W2DUovnGjEdBhcdF84qm20pCkt0UA5DlnddRiIxQJXGpu6hWgNp2UBlb5+kPHlghiANf4
	XCA9u+EdS1Aejz+eGkaVFBiOo8XBILR2zm8rHXTXNOuRNv08AVjuZoAal4Xdp3phOLGU=;
Date: Fri, 11 Dec 2026 11:22:16 +0100
From: Roger Pau =?utf-8?B?TW9ubsOp?= <roger@xenproject.org>
To: faycalbaklouti <uugzozefng@proton.me>
Cc: Jens Axboe <axboe@kernel.dk>, Jiri Kosina <jikos@kernel.org>,
	xen-devel@lists.xenproject.org, linux-block@vger.kernel.org
Subject: Re: [RFC PATCH 1/2] xen-blkback: make the halted-ring wait freezable
Message-ID: <axvO2BEsWzTcaOfb@Mac.lan>
References: <179697602708.1478284.7239849330416841768@proton.me>
 <179697602708.1478284.8174483922264450108@proton.me>
 <axu6PdEqHoXHDX8a@Mac.lan>
 <179698241464.1622666.104092949738764528@proton.me>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <179698241464.1622666.104092949738764528@proton.me>
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 09:47:02AM +0000, faycalbaklouti wrote:
> On Fri, Dec 11, 2026 at 09:54:21AM +0100, Roger Pau Monné wrote:
> > I got no cover letter I'm afraid.  Regardless, I don't think we can
> > take a patch without a SoB.
> 
> My mail provider keeps holding the cover letter back, sorry. Its main
> point is the one you raise: I'm an anonymous reporter and can't give a
> Signed-off-by, since the kernel needs a known identity. If the patches
> look useful to someone, please take them over under your own name.

I'm not a lawyer, but I'm afraid I don't feel comfortable taking your
patches under my name.  If someone else thinks they can to that please
go ahead.

Thanks, Roger.

