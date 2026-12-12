Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FF73606A31A
	for <xen-devel@archiver.kernel.org>; Sat, 12 Dec 2026 09:23:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YE+CrGOr
Received: from list by lists.xenproject.org with outflank-mailman.1526176.1711680 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcJJn-0000xa-7W; Sat, 12 Dec 2026 09:23:03 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1526176.1711680; Sat, 12 Dec 2026 09:23:03 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcJJn-0000xT-4A; Sat, 12 Dec 2026 09:23:03 +0000
Received: by outflank-mailman (input) for mailman id 1526176;
 Sat, 12 Dec 2026 09:23:01 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <pbonzini@redhat.com>) id 1xcJJl-0000xN-Rs
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 09:23:01 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xcJJl-000t9w-4A
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 10:23:01 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <pbonzini@redhat.com>)
 id 6b1d1260-bab6-0a2a0a5309dd-0a2a45018a94-16
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 10:23:00 +0100
Received: from [170.10.129.124] (helo=us-smtp-delivery-124.mimecast.com)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <pbonzini@redhat.com>)
 id 6b1d1273-5bcc-0a2a45010019-aa0a817c8e59-3
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 10:23:00 +0100
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-567-8POl7a-ROUO-Srjv7WyBjA-1; Sat,
 12 Dec 2026 09:22:55 +0000
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id A7ED7195608F; Sat, 12 Dec 2026 09:22:51 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb
 (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id B3AFE1956086; Sat, 12 Dec 2026 09:22:44 +0000 (UTC)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=mimecast20190719 header.d=redhat.com header.i="@redhat.com" header.h="From:Subject:Date:Message-ID:To:Cc:MIME-Version:content-type:Content-Transfer-Encoding:In-Reply-To:References"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797067380;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=CD+kZZCc+eP8ujGkLr6nNB64bUZ5XpnIFSjTX5M1ioc=;
	b=YE+CrGOrdVK9PBYkg7mIp4cdCDt1Kco45+JT1BDa52m7NxulNdqERxOKCHuxj0Iuu1kff2
	YZPoDybECMqxQI2fL5X+NHMjpJyc6i2uv5BU3jjGVc1YenCZGgrIhaw2qLb7Jty8VD4Oww
	k9C0VofNQL6mblmLAjb9DtJLu4emS6s=
X-MC-Rep: binary re single
X-MC-Unique: 8POl7a-ROUO-Srjv7WyBjA-1
X-Mimecast-MFC-AGG-ID: 8POl7a-ROUO-Srjv7WyBjA_1797067372
From: Paolo Bonzini <pbonzini@redhat.com>
To: David Woodhouse <dwmw2@infradead.org>
Cc: kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-doc@vger.kernel.org,
	xen-devel@lists.xenproject.org,
	x86@kernel.org,
	Sean Christopherson <seanjc@google.com>,
	Paul Durrant <paul@xen.org>,
	Vitaly Kuznetsov <vkuznets@redhat.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H . Peter Anvin" <hpa@zytor.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Juergen Gross <jgross@suse.com>,
	Boris Ostrovsky <boris.ostrovsky@oracle.com>,
	Jonathan Cameron <jic23@kernel.org>,
	Sascha Bischoff <Sascha.Bischoff@arm.com>,
	Marc Zyngier <maz@kernel.org>,
	Joey Gouly <joey.gouly@arm.com>,
	Jack Allister <jalliste@amazon.com>,
	Dongli Zhang <dongli.zhang@oracle.com>,
	joe.jin@oracle.com,
	David Woodhouse <dwmw@amazon.co.uk>
Subject: Re: [PATCH v13 02/26] KVM: x86: Kill last_tsc_{nsec,write,offset} fields
Date: Sat, 12 Dec 2026 10:22:43 +0100
Message-ID: <20261212092243.1348055-1-pbonzini@redhat.com>
In-Reply-To: <20261111180922.4177927-3-dwmw2@infradead.org>
References: <20261111180922.4177927-1-dwmw2@infradead.org> <20261111180922.4177927-3-dwmw2@infradead.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
X-Mimecast-MFC-PROC-ID: 9fjgb6Uamkx1fIWieB_StG38DexIKaLLF2ORIYiai6Q_1797067372
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true
X-purgate-ID: tlsNG-d62444/1797067380-4E7445FD-66C2A4DA/35/111497
X-purgate-type: clean
X-purgate-size: 1195
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

>  	}
>  
>  	offset = kvm_compute_l1_tsc_offset(vcpu, host_tsc, data);
> -	elapsed = ns - kvm->arch.last_tsc_nsec;
> +	elapsed = ns - kvm->arch.cur_tsc_nsec;

This patch would then be partially undoing the change in the previous one,
but by moving here

	u64 tsc_elapsed = nsec_to_cycles(vcpu, ns - kvm->arch.cur_tsc_nsec);
	u64 tsc_exp = kvm->arch.cur_tsc_write + tsc_elapsed;

you share code between the "detect synchronization" and "synchronize"
branches which all but makes sense.  And...

> -		 * If synchronizing, advance the reference point to "now"
> -		 * so the matching window slides forward with each vCPU.
> -		 * Extrapolate from the generation's own origin: 'elapsed'
> -		 * is measured from the most recent write, which lies on
> -		 * the generation's line only for the first matched write.
> +		 * If synchronizing, extrapolate the generation's value to
> +		 * "now": the matching window slides forward with wall time,
> +		 * anchored on the generation's origin alone (a matched
> +		 * write no longer updates any stored reference point).

... this comment does not need changes compared to the wording I gave
in the previous review.

Paolo


