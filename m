Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55BA1606A31D
	for <xen-devel@archiver.kernel.org>; Sat, 12 Dec 2026 09:18:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=eCh3p0nQ
Received: from list by lists.xenproject.org with outflank-mailman.1526169.1711671 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcJFV-0007mR-OJ; Sat, 12 Dec 2026 09:18:37 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1526169.1711671; Sat, 12 Dec 2026 09:18:37 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcJFV-0007mK-L9; Sat, 12 Dec 2026 09:18:37 +0000
Received: by outflank-mailman (input) for mailman id 1526169;
 Sat, 12 Dec 2026 09:18:36 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <pbonzini@redhat.com>) id 1xcJFU-0007mE-OX
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 09:18:36 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xcJFT-008bNq-9i
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 10:18:35 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <pbonzini@redhat.com>)
 id 6b1d112f-8faa-0a2a0a5109dd-0a2a45058976-24
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 10:18:34 +0100
Received: from [170.10.133.124] (helo=us-smtp-delivery-124.mimecast.com)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <pbonzini@redhat.com>)
 id 6b1d1169-4cb1-0a2a45050019-aa0a857c8eab-3
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 10:18:34 +0100
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-668-W58oi2p7MiORqIEYMyxTKA-1; Sat,
 12 Dec 2026 09:18:27 +0000
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 047EB19560B4; Sat, 12 Dec 2026 09:18:23 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb
 (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
 by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id D55A2180047A; Sat, 12 Dec 2026 09:18:15 +0000 (UTC)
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
	s=mimecast20190719; t=1797067114;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=K8frtaeVFAYavLiHfT8WZFYkzxGSfMh3wBq0HcWQnF0=;
	b=eCh3p0nQravOEFlpTkTuULic+EQcU/yoE8qqFgjl8WsytI5eRqPe6V2hEOTbdUq8ZPjXz8
	/iWHcVBVoWVlPZHgNRfF+IfNjPFLQz68eVMJ84G/Kp7iOlnrXfHWM2BtW2vjb0hYZKH8s0
	ux5WAe2Z78jt6X0YEOVBS/SvWXoYpCA=
X-MC-Rep: binary re single
X-MC-Unique: W58oi2p7MiORqIEYMyxTKA-1
X-Mimecast-MFC-AGG-ID: W58oi2p7MiORqIEYMyxTKA_1797067104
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
Subject: Re: [PATCH v13 01/26] KVM: x86: Improve synchronization in kvm_synchronize_tsc()
Date: Sat, 12 Dec 2026 10:18:13 +0100
Message-ID: <20261212091813.1346141-1-pbonzini@redhat.com>
In-Reply-To: <20261111180922.4177927-2-dwmw2@infradead.org>
References: <20261111180922.4177927-1-dwmw2@infradead.org> <20261111180922.4177927-2-dwmw2@infradead.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93
X-Mimecast-MFC-PROC-ID: 4b32gwtD0Z_kA0CRat8TduSjEoLfgXx3sYWG8sUAADk_1797067104
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true
X-purgate-ID: tlsNG-c201ff/1797067114-F7EB92A1-2526DA36/35/111497
X-purgate-type: clean
X-purgate-size: 1752
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 11 Nov 2026 10:08:57 -0800, David Woodhouse wrote:
>  	if (synchronizing &&
>  	    vcpu->arch.virtual_tsc_khz == kvm->arch.last_tsc_khz) {
> -		if (!kvm_check_tsc_unstable()) {
> +		/*
> +		 * If synchronizing, advance the reference point to "now"
> +		 * so the matching window slides forward with each vCPU.
> +		 * Extrapolate from the generation's own origin: 'elapsed'
> +		 * is measured from the most recent write, which lies on
> +		 * the generation's line only for the first matched write.

Ok, the last three lines are the ones that caught me.  Let's
move elapsed just before "u64 tsc_exp":

		u64 tsc_elapsed = nsec_to_cycles(vcpu, kvm->arch.last_tsc_nsec);
		u64 tsc_exp = kvm->arch.last_tsc_write + tsc_elapsed;

and here:

		/*
		 * If synchronizing, advance the reference point to "now"
		 * so the matching window slides forward each time a vCPU
		 * matches the current generation.  
		 */
		u64 tsc_elapsed = nsec_to_cycles(vcpu, ns - kvm->arch.cur_tsc_nsec);
		u64 tsc_now = kvm->arch.cur_tsc_write + delta;

		offset = kvm->arch.cur_tsc_offset;
		if (kvm_check_tsc_unstable())
			offset = kvm_compute_l1_tsc_offset(vcpu, host_tsc, tsc_now);
		matched = true;
		data = tsc_now;

Paolo

> +		 */
> +		u64 delta = nsec_to_cycles(vcpu, ns - kvm->arch.cur_tsc_nsec);
> +
> +		data = kvm->arch.cur_tsc_write + delta;
> +
> +		if (!kvm_check_tsc_unstable())
>  			offset = kvm->arch.cur_tsc_offset;
> -		} else {
> -			u64 delta = nsec_to_cycles(vcpu, elapsed);
> -			data += delta;
> -			offset = kvm_compute_l1_tsc_offset(vcpu, rdtsc(), data);
> -		}
> +		else
> +			offset = kvm_compute_l1_tsc_offset(vcpu, host_tsc, data);
>  		matched = true;
>  	}
>  
> -- 
> 2.43.0


