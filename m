Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C055A606A31D
	for <xen-devel@archiver.kernel.org>; Wed, 16 Dec 2026 01:36:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b5bjM/jQ
Received: from list by lists.xenproject.org with outflank-mailman.1533612.1715478 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xddvf-00038I-Tl; Wed, 16 Dec 2026 01:35:39 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1533612.1715478; Wed, 16 Dec 2026 01:35:39 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xddvf-00038B-QU; Wed, 16 Dec 2026 01:35:39 +0000
Received: by outflank-mailman (input) for mailman id 1533612;
 Wed, 16 Dec 2026 01:35:38 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xddvd-000385-R6
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 01:35:38 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xddvd-002VMr-7t
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 02:35:37 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b21ea83-8faa-0a2a0a5109dd-0a2a450694f2-28
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 02:35:37 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b21eae7-195a-0a2a45060019-ac6904fe9d0a-3
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 02:35:36 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 419EF60052;
 Wed, 16 Dec 2026 01:35:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E19231F00936;
 Wed, 16 Dec 2026 01:35:32 +0000 (UTC)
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
	s=k20260515; t=1797384935;
	bh=AtPNfwfi7sV2uqq+z/oDohQiHy/X6lDo9D/yRivabq8=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=b5bjM/jQ23RTu/rd/gm726j0S5Vd1/+oXJ1DAye5utd2AJh9yWdayGJ8HkG8oDjbd
	 x76kxILQ26xZGSONEdAb9AXCVZS136R3sN+1QpLdblyhzctoQNyAsbeJlzoem0kuLl
	 QQ80HKhvxiVRd+Kq6ZtdHqwqqMGhmh/BCaEP97Spjs+JgAq3MJUlDCAep8ZCgYqwh/
	 W6lGn+mDvPfk+F5KjQ7cBfvZzoWoGMtZsEl9Ldi4XXqJBqzd3d9TTa4HKcbQn3AGsa
	 0/Mm7Kdh02qaxXmZ49Qf0MkTEwzy8JImUSuB95hnORtzPLtHyQik/qUByuqYJlQX9t
	 NBGWd+afvgi+Q==
Date: Tue, 15 Dec 2026 17:35:32 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Mykola Kvach <xakep.amatop@gmail.com>
cc: Jan Beulich <jbeulich@suse.com>, Mykola Kvach <Mykola_Kvach@epam.com>, 
    Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>, 
    Bertrand Marquis <bertrand.marquis@arm.com>, 
    Michal Orzel <michal.orzel@amd.com>, 
    Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>, 
    Andrew Cooper <andrew.cooper3@citrix.com>, 
    Anthony PERARD <anthony.perard@vates.tech>, 
    =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>, 
    Teddy Astie <teddy.astie@vates.tech>, Dario Faggioli <dfaggioli@suse.com>, 
    Juergen Gross <jgross@suse.com>, George Dunlap <gwd@xenproject.org>, 
    "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
Subject: Re: [PATCH v2] xen: handle domain_shutdown() return values
In-Reply-To: <CAGeoDV8J6dxwOP9ZzAZ2FVUR_S26jcpDDU72EMmtCcNRQs_Mpw@mail.gmail.com>
Message-ID: <bbb7d38a-7415-9187-87e2-4723c1eddccf@kernel.org>
References: <20261120160804.230032-1-mykola_kvach@epam.com> <23166d22-4d96-41c0-8da5-789fdc8b3cd7@suse.com> <CAGeoDV9wpYtgQJvL_ajGT8eZCzCt_BVm+niCXkps2WtdqoaCaw@mail.gmail.com> <237340f5-a75f-48d6-baf8-daebd8083968@suse.com>
 <CAGeoDV8J6dxwOP9ZzAZ2FVUR_S26jcpDDU72EMmtCcNRQs_Mpw@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="8323329-675967023-1797384934=:2370451"
X-purgate-ID: tlsNG-16d1c6/1797384937-F627077B-3EC4705E/0/0
X-purgate-type: clean
X-purgate-size: 5103
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--8323329-675967023-1797384934=:2370451
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8BIT

On Tue, 15 Dec 2026, Mykola Kvach wrote:
> Hi all,
> 
> Gentle ping.
> 
> On Wed, Dec 2, 2026 at 9:20 AM Jan Beulich <jbeulich@suse.com> wrote:
> >
> > On 01.12.2026 21:21, Mykola Kvach wrote:
> > > On Mon, Nov 23, 2026 at 10:19 AM Jan Beulich <jbeulich@suse.com> wrote:
> > >> On 20.11.2026 17:08, Mykola Kvach wrote:
> > >>> --- a/xen/arch/x86/compat.c
> > >>> +++ b/xen/arch/x86/compat.c
> > >>> @@ -39,14 +39,11 @@ long do_sched_op_compat(int cmd, unsigned long arg)
> > >>>      case SCHEDOP_shutdown:
> > >>>          TRACE_TIME(TRC_SCHED_SHUTDOWN,
> > >>>                     current->domain->domain_id, current->vcpu_id, arg);
> > >>> -        domain_shutdown(current->domain, (u8)arg);
> > >>> -        break;
> > >>> +        return domain_shutdown(current->domain, (u8)arg);
> > >>>
> > >>>      default:
> > >>>          return -ENOSYS;
> > >>>      }
> > >>> -
> > >>> -    return 0;
> > >>>  }
> > >>
> > >> I'm not quite sure whether we ought to alter the behavior of this (very)
> > >> legacy hypercall. The case you mention in the description (shim) post-
> > >> dates this hypercall's replacement by many years.

I'd keep the hunk. Without the shim nothing changes. With the shim, the
guest now gets 1 on a cancelled suspend, which is the correct behavior.


> > > I tested a cancelled suspend through the legacy hypercall with PV32
> > > and PV64 test guests. Without the shim, both saw 1. With the shim,
> > > they saw 0 before v2 and 1 with v2. I haven't found a released guest
> > > that relies on this, so the change is only for consistency: the newer
> > > sched_op already returns this value in shim mode.
> > >
> > > If you prefer, I can drop this hunk, or limit it to passing through
> > > the result for SHUTDOWN_suspend.
> >
> > Well, personally I'd prefer (as said) that this hypercall wouldn't be
> > altered in behavior. Yet both here and ...
> >
> > >>> @@ -1750,12 +1754,16 @@ void hvm_triple_fault(void)
> > >>>      struct vcpu *v = current;
> > >>>      struct domain *d = v->domain;
> > >>>      u8 reason = d->arch.hvm.params[HVM_PARAM_TRIPLE_FAULT_REASON];
> > >>> +    int rc;
> > >>>
> > >>>      gprintk(XENLOG_ERR,
> > >>>              "Triple fault - invoking HVM shutdown action %d\n",
> > >>>              reason);
> > >>>      vcpu_show_execution_state(v);
> > >>> -    domain_shutdown(d, reason);
> > >>> +    rc = domain_shutdown(d, reason);
> > >>> +    if ( unlikely(rc < 0) )
> > >>> +        gprintk(XENLOG_ERR, "Failed to shut down after triple fault: %d\n",
> > >>> +                rc);

This can't fail in practice: only the pv_shim path returns non-zero, and
the shim runs a single PV guest. The same goes for hvm_vcpu_down(). I'd
use ASSERT(!rc) in both, as for the PSCI handlers. I would even drop the
"rc < 0" reasoning from the commit message.


> > >>>  }
> > >>
> > >> Here and ...
> > >>
> > >>> --- a/xen/common/sched/core.c
> > >>> +++ b/xen/common/sched/core.c
> > >>> @@ -1588,6 +1588,7 @@ static void cf_check domain_watchdog_timeout(void *data)
> > >>>       */
> > >>>      struct domain *d = _p((unsigned long)data & PAGE_MASK);
> > >>>      unsigned int id = (unsigned long)data & ~PAGE_MASK;
> > >>> +    int rc;
> > >>>
> > >>>      BUILD_BUG_ON(alignof(*d) < PAGE_SIZE);
> > >>>
> > >>> @@ -1595,7 +1596,10 @@ static void cf_check domain_watchdog_timeout(void *data)
> > >>>          return;
> > >>>
> > >>>      printk("Watchdog timer %u fired for %pd\n", id, d);
> > >>> -    domain_shutdown(d, SHUTDOWN_watchdog);
> > >>> +    rc = domain_shutdown(d, SHUTDOWN_watchdog);
> > >>> +    if ( unlikely(rc) )
> > >>> +        printk(XENLOG_G_ERR "Watchdog timer %u failed to shut down %pd: %d\n",
> > >>> +               id, d, rc);
> > >>>  }
> > >>
> > >> ... here I wonder whether we shouldn't go farther than merely logging a
> > >> message. If the domain can't be "shut down", maybe it should be crashed?
> > >
> > > domain_shutdown() can only fail in PV shim mode, where it forwards the
> > > request to L0. domain_crash() calls domain_shutdown() with
> > > SHUTDOWN_crash, which uses the same forwarding. So it would be a retry,
> > > not a separate fallback.
> > >
> > > For the watchdog, I agree that a failed shutdown can leave the guest
> > > running. But a crash would make xl use on_crash instead of
> > > on_watchdog.
> > >
> > > So I'd keep the log. If you still prefer a crash here, I'll add it.

I'd keep the log and avoid crashing the domain.



> > ... here other REST maintainers will want to voice an opinion, I think.
> 
> Could the other REST maintainers please share their thoughts
> on the points raised by Jan before I prepare v3?
> 
> Best regards,
> Mykola
> 
--8323329-675967023-1797384934=:2370451--

