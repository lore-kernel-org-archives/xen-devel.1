Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B417606A31A
	for <xen-devel@archiver.kernel.org>; Wed, 23 Dec 2026 01:36:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jlIQ+G5o
Received: from list by lists.xenproject.org with outflank-mailman.1545865.1720964 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgBGr-0005DO-ES; Wed, 23 Dec 2026 01:36:01 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1545865.1720964; Wed, 23 Dec 2026 01:36:01 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgBGr-0005DH-BF; Wed, 23 Dec 2026 01:36:01 +0000
Received: by outflank-mailman (input) for mailman id 1545865;
 Wed, 23 Dec 2026 01:35:59 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xgBGp-0005Cr-EW
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 01:35:59 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgBGo-005ZHw-QQ
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 02:35:58 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2b2534-2eae-0a2a0a5409dd-0a2a4507e16a-24
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 02:35:58 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2b257d-b4ea-0a2a45070019-ac6904fea0fa-3
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 02:35:58 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 832B9601CA;
 Wed, 23 Dec 2026 01:35:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC8591F000DA;
 Wed, 23 Dec 2026 01:35:55 +0000 (UTC)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=k20260515 header.d=kernel.org header.i="@kernel.org" header.h="Date:From:To:cc:Subject:In-Reply-To:References"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797989757;
	bh=5OhmjcRQBWEpsOwrvWaEwbAtvNpjocVhLtCmyog9D30=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=jlIQ+G5oUIds904nX+eeHDMCTE3UgfEV0RmlccdCGtUNINXpZ17BUXDhouMlMzm+P
	 4ddVQSHF66RXY6cYigxUB5LvSLZj0RwhdkLDmVkI8HRABcXb77emiz7DUfNZzN9l24
	 QiW4g9onYSJj4wIU2w2aNe+11xxwGJLRWs0DmWXE+6mekMXMvXTOnP3nbbnBgzp1jo
	 cvUkedkQN2c4pP/U4Q3bnli+SmDvXeDKlB2cq/AZROiFnr1QP/3jeY3as58SdDkvFg
	 DjBzBQ00stdJUK7ig88K3kUweuJlQXWwc1XGaJdkeLeck1n0vfpCihlBvHyIwKExo8
	 MOUOqOOkvgoAg==
Date: Tue, 22 Dec 2026 17:35:54 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Bernhard Kaindl <xen-devel@bernhard.kaindl.dev>
cc: xen-devel@lists.xenproject.org, 
    Stefano Stabellini <sstabellini@kernel.org>, 
    Andrew Cooper <andrew.cooper3@citrix.com>, 
    Anthony PERARD <anthony.perard@vates.tech>, 
    Baptiste Le Duc <baptiste.le-duc@vates.tech>, 
    Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jan@xenproject.org>, 
    Julien Grall <julien@xen.org>, 
    =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>, 
    "Daniel P. Smith" <dpsmith@apertussolutions.com>
Subject: Re: [PATCH v2 4/7] docs: Switch to the PyData theme with light and
 dark mode
In-Reply-To: <20261221-claims-docs-v8-v2-4-e941685ace3d@bernhard.kaindl.dev>
Message-ID: <19a5e7d4-54a4-e3df-7ae8-47266bdf7464@kernel.org>
References: <20261221-claims-docs-v8-v2-0-e941685ace3d@bernhard.kaindl.dev> <20261221-claims-docs-v8-v2-4-e941685ace3d@bernhard.kaindl.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-ef75cf/1797989758-352CCAE4-B900C532/0/0
X-purgate-type: clean
X-purgate-size: 1353
X-Spam-Status: No, score=-21.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 21 Dec 2026, Bernhard Kaindl wrote:
> Switch to the PyData Sphinx theme with light and dark mode and
> default to the system's bright or dark mode setting with some
> customisations(see https://pydata-sphinx-theme.readthedocs.io):
> 
> - docs/conf.py: Populate the buttons for xenproject.org as well
>   as the git repo mirrors on gitlab.com and github.com to visit
>   the documentation source for updating the documentation.
> 
> - docs/_static/rtd-versions.js: Populate the version switcher of
>   the Theme when hosted on Read the Docs. It reads the documentation
>   versions and updates the Theme's dropdown menu with the hosted
>   documentation branches (for different Xen versions).
> 
> - docs/_static/pydata-custom.*: tuning for a slimmer menu bar,
>   styling of the git version hash when built from a git checkout
> 
> Signed-off-by: Bernhard Kaindl <xen-devel@bernhard.kaindl.dev>
> ---
> v2:
> - For tagged commits, in the Theme's header and version switcher,
>   show the Xen version for RELEASE-* tags and the first tag otherwise.
> - Use the remote-tracking branch name instead of the local branch name.
> ---
>  docs/_static/pydata-custom.css     |  32 +++++
>  docs/_static/rtd-versions.js       |  79 +++++++++++
>  docs/_static/version-switcher.json |   1 +

nothing seems to read this file?


