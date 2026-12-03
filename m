Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21B12606A32D
	for <xen-devel@archiver.kernel.org>; Thu,  3 Dec 2026 02:30:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U/3sjotN
Received: from list by lists.xenproject.org with outflank-mailman.1511497.1703925 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYwac-0000td-01; Thu, 03 Dec 2026 02:30:30 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1511497.1703925; Thu, 03 Dec 2026 02:30:29 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYwab-0000tW-RF; Thu, 03 Dec 2026 02:30:29 +0000
Received: by outflank-mailman (input) for mailman id 1511497;
 Thu, 03 Dec 2026 02:30:28 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xYwaa-0000sL-Ru
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 02:30:28 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYwaa-00D9Vs-8L
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 03:30:28 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b10d40a-8faa-0a2a0a5109dd-0a2a4503830a-40
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 03:30:28 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b10d442-fae8-0a2a45030019-ac6904fee078-3
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 03:30:27 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 497F1609E9;
 Thu,  3 Dec 2026 02:30:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 75FB81F000C1;
 Thu,  3 Dec 2026 02:30:24 +0000 (UTC)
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
	s=k20260515; t=1796265026;
	bh=CpBd005uyXzq8Dp3lx4odUwKcat0jHZVhNEdxC0MRvk=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=U/3sjotNDHEHG/CEdDEPd4B3owmgz75ISjbVI9jnW65Fsyem+doSShI8RiGk8FTr5
	 M0G8qWbiMx9FUJOAtZQLdZ/TkksDyPVDmPId7K9EURveXsEaUIe6Ox/NqnnO9FIJRs
	 5cp7EbkkHfJ2fDFD3COSY9SOkqSswN8ma443k9zS9cAJUiBJGVtEF5TuBjPCuDeQ0z
	 JlzH4AlDKxMI7ctfxdQy2ENLXU6mLmu877maT5nNDH/C7EB24FPKAwe8Pl7kUlUYI8
	 Q2inoSce52vmh3MqZo9U9tcJC/6k6ljZM1xEBB/wYBjVv1BFaG0mzbLhZQ5yjD3PQf
	 ktWgU0hiwivlg==
Date: Wed, 2 Dec 2026 18:30:23 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Denis Mukhin <dmukhin@ford.com>
cc: xen-devel@lists.xenproject.org, andrew.cooper3@citrix.com, 
    anthony.perard@vates.tech, jbeulich@suse.com, julien@xen.org, 
    michal.orzel@amd.com, roger@xenproject.org, sstabellini@kernel.org, 
    dmukhin@xen.org, 
    =?UTF-8?Q?Marek_Marczykowski-G=C3=B3recki?= <marmarek@invisiblethingslab.com>
Subject: Re: [PATCH v1 11/13] CI: add test jobs on AMD Zen5
In-Reply-To: <20261105013701.719658-12-dmukhin@ford.com>
Message-ID: <b2bfbd52-307e-14bc-059e-1fcf622466b0@kernel.org>
References: <20261105013701.719658-1-dmukhin@ford.com> <20261105013701.719658-12-dmukhin@ford.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="8323329-1151913880-1796265025=:1012590"
X-purgate-ID: tlsNG-33051d/1796265028-6E0D14E9-A3E9455F/0/0
X-purgate-type: clean
X-purgate-size: 3588
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--8323329-1151913880-1796265025=:1012590
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8BIT

On Wed, 4 Nov 2026, dmukhin@ford.com wrote:
> From: Marek Marczykowski-Górecki <marmarek@invisiblethingslab.com>
> 
> This is Minisforum X1 Pro AI mini PC with AMD Ryzen AI 9 HX 370.
> 
> Signed-off-by: Marek Marczykowski-Górecki <marmarek@invisiblethingslab.com>
> Signed-off-by: Denis Mukhin <dmukhin@ford.com>

Acked-by: Stefano Stabellini <sstabellini@kernel.org>


> ---
>  automation/gitlab-ci/test.yaml | 74 ++++++++++++++++++++++++++++++++++
>  1 file changed, 74 insertions(+)
> 
> diff --git a/automation/gitlab-ci/test.yaml b/automation/gitlab-ci/test.yaml
> index bf12b9123f1e..05dbd0d3e07c 100644
> --- a/automation/gitlab-ci/test.yaml
> +++ b/automation/gitlab-ci/test.yaml
> @@ -264,6 +264,18 @@
>    tags:
>      - qubes-hw11
>  
> +.zen5-x86_64:
> +  # it's really similar to the above
> +  extends: .adl-x86_64
> +  variables:
> +    PCIDEV: "c3:00.0"
> +    PCIDEV_INTR: "MSI-X"
> +    XEN_CONSOLE: "console=com1 com1=115200,8n1,pci,msi"
> +    SUT_ADDR: test-21.testnet
> +    XTF_TARGET: qubes-hw21
> +  tags:
> +    - qubes-hw21
> +
>  # Test jobs
>  build-each-commit-gcc:
>    extends: .test-jobs-common
> @@ -653,6 +665,68 @@ zen3p-hvm64-interrupt-latency:
>      SELECTED_XTF_ONLY: test-hvm64-interrupt-latency
>      TEST_TIMEOUT_OVERRIDE: 600
>  
> +zen5-smoke-x86_64-gcc-debug:
> +  extends: .zen5-x86_64
> +  script:
> +    - ./automation/scripts/qubes-x86_64.sh dom0pv 2>&1 | tee ${LOGFILE}
> +  needs:
> +    - *x86_64-test-needs
> +    - alpine-3.24-x86_64-gcc-debug
> +
> +zen5-smoke-x86_64-dom0pvh-gcc-debug:
> +  extends: .zen5-x86_64
> +  script:
> +    - ./automation/scripts/qubes-x86_64.sh dom0pvh 2>&1 | tee ${LOGFILE}
> +  needs:
> +    - *x86_64-test-needs
> +    - alpine-3.24-x86_64-gcc-debug
> +
> +zen5-smoke-x86_64-dom0pvh-hvm-gcc-debug:
> +  extends: .zen5-x86_64
> +  script:
> +    - ./automation/scripts/qubes-x86_64.sh dom0pvh-hvm 2>&1 | tee ${LOGFILE}
> +  needs:
> +    - *x86_64-test-needs
> +    - alpine-3.24-x86_64-gcc-debug
> +
> +zen5-pci-hvm-x86_64-gcc-debug:
> +  extends: .zen5-x86_64
> +  script:
> +    - ./automation/scripts/qubes-x86_64.sh pci-hvm 2>&1 | tee ${LOGFILE}
> +  needs:
> +    - *x86_64-test-needs
> +    - alpine-3.24-x86_64-gcc-debug
> +
> +zen5-pvshim-x86_64-gcc-debug:
> +  extends: .zen5-x86_64
> +  script:
> +    - ./automation/scripts/qubes-x86_64.sh pvshim 2>&1 | tee ${LOGFILE}
> +  needs:
> +    - *x86_64-test-needs
> +    - alpine-3.24-x86_64-gcc-debug
> +
> +zen5-tools-tests-pv-x86_64-gcc-debug:
> +  extends: .zen5-x86_64
> +  script:
> +    - ./automation/scripts/qubes-x86_64.sh tools-tests-pv 2>&1 | tee ${LOGFILE}
> +  artifacts:
> +    reports:
> +      junit: tests-junit.xml
> +  needs:
> +    - *x86_64-test-needs
> +    - alpine-3.24-x86_64-gcc-debug
> +
> +zen5-tools-tests-pvh-x86_64-gcc-debug:
> +  extends: .zen5-x86_64
> +  script:
> +    - ./automation/scripts/qubes-x86_64.sh tools-tests-pvh 2>&1 | tee ${LOGFILE}
> +  artifacts:
> +    reports:
> +      junit: tests-junit.xml
> +  needs:
> +    - *x86_64-test-needs
> +    - alpine-3.24-x86_64-gcc-debug
> +
>  qemu-smoke-dom0-arm64-gcc:
>    extends: .qemu-arm64
>    script:
> -- 
> 2.55.0
> 
--8323329-1151913880-1796265025=:1012590--

