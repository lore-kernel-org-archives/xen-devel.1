Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CBDA606A326
	for <xen-devel@archiver.kernel.org>; Tue, 15 Dec 2026 07:44:35 +0000 (UTC)
Received: from list by lists.xenproject.org with outflank-mailman.1531437.1713895 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdNCw-00057J-JC; Tue, 15 Dec 2026 07:44:22 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1531437.1713895; Tue, 15 Dec 2026 07:44:22 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdNCw-00057C-G1; Tue, 15 Dec 2026 07:44:22 +0000
Received: by outflank-mailman (input) for mailman id 1531437;
 Tue, 15 Dec 2026 07:44:21 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <nicola.vetrini@bugseng.com>) id 1xdNCv-00056f-6T
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 07:44:21 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdNCu-005A4M-JL
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 08:44:20 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <nicola.vetrini@bugseng.com>)
 id 6b20efc9-2eae-0a2a0a5409dd-0a2a4503cb04-24
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 08:44:20 +0100
Received: from [162.55.131.47] (helo=support.bugseng.com)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <nicola.vetrini@bugseng.com>)
 id 6b20efd4-fae8-0a2a45030019-a237832fe536-3
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 08:44:20 +0100
Received: from support.bugseng.com (support.bugseng.com [162.55.131.47])
 (Authenticated sender: nicola)
 by support.bugseng.com (Postfix) with ESMTPA id 2FD024EE0151;
 Tue, 15 Dec 2026 08:44:20 +0100 (CET)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; none
Authentication-Results: bugseng.com; arc=none smtp.remote-ip=162.55.131.47
ARC-Seal: i=1; d=bugseng.com; s=openarc; a=rsa-sha256; cv=none; t=1797320660;
	b=wriD400vXwmPbFQowqH7c+A391aith5zgkpeQG6wAf5BOtzeFOQgv1NzzepI1Z5m2UhN
	 lHheIUAKEgy2N0wD/U3xShjOceC9GIfOi0wVk7V727GbPXizd8vINIQQbo+NXeoGtGH5+
	 12IMwucohucSYYWhKx0cJOjBSl2ScArtieF74DXI//ndbWeltEArrn8XOcBEyXeu5J7Cf
	 RsjA3Uka/GtKhoRcfW8A3hc6wrwziJRtDIyMPlwQsrE6VenIh3vQapHT9l7sj5Ljj6LH0
	 guRMNursAYj4I+OFD5W46EM0wve6HciJEOx31Vg84qkpIXOkysMvMztpGvldFzzCUYyg9
	 c+e+4PMpDOUOreRdWvJ4Cbs6ZjrCeLzVHsH+K9mttjjkoDNX9ReuDvaLwC4gxVFUcj9CL
	 PQW2JGptC4irWwlcSL8al/3OoyoFlM1k5ODE3e/1E4GH/m6Rc8YHI7cYcck2aH+W0jsRD
	 pTvfBVf0xRN8e8Ys0180HHrMiTqs597asBZ35IdF3dmNOCwmz3U4IpqJYvc6X96bf0Ran
	 jOkgBSmVhD13nBbmQE+e+AJiZV/mZczhORZwMFAmrGdpW8GPZ/3ZqZfMLj0W+TPIYDktO
	 fQTbpgpC8MEnhK2oGdlkzYSvKPEZeKXmM/0+UzA8cJGNNeHsH4wmf578s2c/Yq8=
ARC-Message-Signature: i=1; d=bugseng.com; s=openarc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797320660;
	h=MIME-Version:Date:From:To:Cc:Subject:In-Reply-To:References:
	 Message-ID:X-Sender:Organization:Content-Type:
	 Content-Transfer-Encoding;
	bh=3TwUUjGQbF1pejP/+N5U3ZcntsOA4fnPVsCxqsDjr2Q=;
	b=GfbMjtkFWA+SkE3WRprkXbzMQlvDjnBqMQGs4Xk5PinSbo9hSZfN8LNicvXAZuxqzCs1
	 4GkPl6GnlUFgZrosDYoY88weT+FGTRloqTfSJbj4ix3weBSaQ5SpUa+8jnVEFXOSe3kBX
	 GG5QiX6uq3mMfcfabEwVxSRVQ1BZpaG0tjcGG7iPbxF4w/dbPMC3jIlkZ+EqpGniJKYx8
	 s8uRcI3otbzEi7UBkEBxSbhyMnD+AhmzSL48CyIPb52jDwwfkD9fP3tsBcnNNCRXAQkJs
	 t4H0YmxgtW7rbsor1RwChRc1ueRfiKq4JYkCjoTK+cfxA+dPYbVWp1uiAJeOkOogxGv2i
	 WszdM71mzqdU6Pg/Oafj/WTTMVOf1s2xnrfVHZ2Mmb8QllcEEDxzZBK4J9eN319AnhwKr
	 z4cPe19Kw+ut9NjEVhMnRsMPTbuEP58vTrwFCbHNZ5PikJabwgtp0B/VC5r0soR+wvN4o
	 8Mqdiiq//46iu3a8TUNQ4Dz34rmFrSrZlfYzuY6WODggU0QsVz9GGpiUehSfyb0mxVO9e
	 6nwKME5Xf71qT8zvpistIoe7EmLyv51bnhCstCpDMo42UFVfYR9yOARQVK8wVXlOH22FE
	 dZTwanTCFVMy2xvwW+Q5a6GhmSNFHkHFuaGAe1wQUGVPKxQ2v2cvm2E8ZDCY9OA=
ARC-Authentication-Results: i=1; bugseng.com; arc=none smtp.remote-ip=162.55.131.47
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 08:44:20 +0100
From: Nicola Vetrini <nicola.vetrini@bugseng.com>
To: Dmytro Prokopchuk1 <dmytro_prokopchuk1@epam.com>
Cc: xen-devel@lists.xenproject.org, Doug Goldstein <cardoe@cardoe.com>,
 Stefano Stabellini <sstabellini@kernel.org>, Baptiste Le Duc
 <baptiste.le-duc@vates.tech>
Subject: Re: [PATCH 01/21] automation: use the ECLAIR version 3.15.0
In-Reply-To: <8e777e0a47de1b98e7e6ac3f9373174d2bab81c2.1797276215.git.dmytro_prokopchuk1@epam.com>
References: <cover.1797276215.git.dmytro_prokopchuk1@epam.com>
 <8e777e0a47de1b98e7e6ac3f9373174d2bab81c2.1797276215.git.dmytro_prokopchuk1@epam.com>
Message-ID: <41e3d88b3b6d4e1e0c698c4b670242bc@bugseng.com>
X-Sender: nicola.vetrini@bugseng.com
Organization: BUGSENG s.r.l.
Content-Type: text/plain; charset=US-ASCII;
 format=flowed
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-33051d/1797320660-6E4CF4E9-E9A73F73/0/0
X-purgate-type: clean
X-purgate-size: 1561
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-14 21:04, Dmytro Prokopchuk1 wrote:
> Run the analysis jobs in the eclair:3.15.0 container which
> has installed the ECLAIR version 3.15.0.
> 
> Signed-off-by: Dmytro Prokopchuk <dmytro_prokopchuk1@epam.com>
> ---
>  automation/gitlab-ci/analyze.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/automation/gitlab-ci/analyze.yaml 
> b/automation/gitlab-ci/analyze.yaml
> index 2f782c38c8..72ba3dbe4f 100644
> --- a/automation/gitlab-ci/analyze.yaml
> +++ b/automation/gitlab-ci/analyze.yaml
> @@ -1,5 +1,6 @@
>  .eclair-analysis:
>    stage: analyze
> +  image: eclair:3.15.0
>    tags:
>      - eclair-analysis
>    variables:

Hi Dmytro,

aside from what Stefano said, I have some notes about this patch:

- Is this image the one already present on the runner(s)? That image was 
created some months ago, and while I believe its content is correct, I 
did not run extensive testing on it. It also contains some unnecessary 
stuff related to code coverage which is not strictly needed, if I 
remember correctly.
- I would propose to upstream the definition of the Dockerfile to 
generate the image, so that downstreams may benefit from it and it is 
better documented.
- Would you be open to update to the latest ECLAIR release 16.0.0 
instead? That could have, aside from more bugs fixed, some nice features 
that Xen developers may benefit from having.

-- 
Nicola Vetrini, B.Sc.
Software Engineer
BUGSENG (https://bugseng.com)
LinkedIn: https://www.linkedin.com/in/nicola-vetrini-a42471253

