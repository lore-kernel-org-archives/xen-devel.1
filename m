Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C321C606A31D
	for <xen-devel@archiver.kernel.org>; Tue, 15 Dec 2026 08:58:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rHzSFehA
Received: from list by lists.xenproject.org with outflank-mailman.1531550.1714016 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdOMZ-0005os-OG; Tue, 15 Dec 2026 08:58:23 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1531550.1714016; Tue, 15 Dec 2026 08:58:23 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdOMZ-0005ol-LW; Tue, 15 Dec 2026 08:58:23 +0000
Received: by outflank-mailman (input) for mailman id 1531550;
 Tue, 15 Dec 2026 08:58:22 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <xakep.amatop@gmail.com>) id 1xdOMY-0005oU-38
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 08:58:22 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdOMX-000HNh-G7
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 09:58:21 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <xakep.amatop@gmail.com>)
 id 6b21011b-2eae-0a2a0a5409dd-0a2a450cee06-48
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 09:58:21 +0100
Received: from [209.85.167.49] (helo=mail-lf1-f49.google.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <xakep.amatop@gmail.com>)
 id 6b21012d-f479-0a2a450c0019-d155a731dc18-3
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 09:58:21 +0100
Received: by mail-lf1-f49.google.com with SMTP id
 2adb3069b0e04-5c0a520df2eso287687e87.0
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 00:58:21 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:MIME-Version"
ARC-Seal: i=1; a=rsa-sha256; t=1797325101; cv=none;
        d=google.com; s=arc-20260327;
        b=PQ98XUWP87RIKk6DvNgIqO9pqRg0g4FRROPabaZoQyKX6YxcyLxTZxKaseCpLVQhmy
         WjnQcZLoUqPPjgeCNhTLDUhwrGTvYc5HbOPOQAG4bpb0FbcUd8ZmIKExOzT6hGWrtqu0
         sk+PMCBKJN8eCFnwUQ58xdIsxQAfECj3zdhFD/LJhh+sWXZs6PhCszdSvuvsFihPLqYJ
         yIvRU87XrUY/pdtHcbL8Mxk0wu2TFVNMKrFRcvqI/c6YipN8f4tiZ1Jpf4PZ2LFdhnL8
         OyzAtgE9NhWQ61wRJi9WsBq1MmXw0K+xo4Pu9KSYfzyviRHePawKXgQ3dc0K7xd2We1Y
         cwXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rsIpTOVmXbLBHdOppVHpfGaixoCugmVuqdxewi7BlYI=;
        fh=tLgg9VBiM+tH11zAo+fZK64ZkUSPl/VxpU5+Ybt/MrA=;
        b=MyCKhqPxXTwfWaIS8A/v+PcnHkqcabKnXL1wq8u4axt39LsW9os7mQ7QSPCg7XBYZm
         ehVGjTXJAouZUwXCjRJIRgzgWveJvUVzkOTAhsZaDT7p5c38yvoxWEXpx+jotHYuMOQ5
         TCKLECSYNw9R8m6y/4uzCgonH3ckp4deHFgkqOw0qQ2mgq5IOodEUPisj1ZXZj4HCSh5
         kfJKpzNmmzpWYeZzPYwz7LoL/3lffvxoXt+LEILS6M5pMuTEPyNUazXew1s2iuxW6+1p
         5Pei1hGKLtaJRbEzDhDSoGagh90Q9JpTZkic8OF6aLXzNZ0co7KIqcX4mSTSux1L/ZlJ
         H+SA==;
        darn=lists.xenproject.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797325101; x=1797929901; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rsIpTOVmXbLBHdOppVHpfGaixoCugmVuqdxewi7BlYI=;
        b=rHzSFehAvLnT9MR18g81ybQRNvb6tYe6meZObFwKQQPt31EZOwpFNyVrgDvz04S3kn
         zyrvLRQObyDj1G2yaSBH+Q4TloSun3ZCIHdzmPPtg6wWWhBiXYTVcHm8E4cCdgEpfPEe
         mMK8lvM6nMSCZuL+fh7IWw87la6Otl48OsVGwmPFfZKa2SoOaeibOJC+4pmUOMTbbnu4
         1yLwk/tMOmbQouw3HEDIODYTVCvIRBtelazuArJg4/UMI4ZRne923pzVFFKoanRDdTOL
         U7dIGn+UUmiZIhJRXi/mrkQEeZ8LENRhZr2/0zha07MRC6z00CIQHe10tu5cFpmEAXnf
         Bnww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797325101; x=1797929901;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rsIpTOVmXbLBHdOppVHpfGaixoCugmVuqdxewi7BlYI=;
        b=ZPopFWhm/TagMpFv8gq+MPoeKENayk6BbVI5HD3/SHHcTO6AED2gvMAbxMC6cyVqOe
         VmpeX4yfD4XIelOVEfROE2nDa0aypFK01U3dj0/GJqa/3y6Fz7ckNXFQbLkcqxnTQXPX
         lFDpeq1qSuarNrTFe5+Um54srvp3f0bCdO7Rx77cPFF2kMXYtVXx0Y8PmioHudtHJUJA
         2Od+twOQ5VgJ6c0dq3npS1zwNCb1Ap3n+SxmPLekIYqzrJGMJQv27zYl+Rfd1OtOZNG0
         Pp7e5YmpFBeQXPd86ZyCp79/z5smYIXqYGWHNcJEFwsLAECwSqqVk+uj83JqwPAYIusR
         hC7g==
X-Forwarded-Encrypted: i=1; AL+hErEjNjxgpYjsI1NcJjB8kQ7aDz7lBHD5L7klsdjxNbKgsgdk9gzu/+4FtkYMQQc8RWA0e6AgQNcqUWA=@lists.xenproject.org
X-Gm-Message-State: AB4q+uHkoJ73KjjAuuiCnw1zVcRlJvH1a4aDfjk+9QYPCf7A7MnriOA7
	LwP63q/zMutLFEw2qri0nlzvxHwVcIV0Sskt/YRTsN0lB68OxZHSnb7M6Iq27rxf4aD/J17pYz+
	1Hex5l/BQgdSkqs+YaOUwTZAjV2WCyM8=
X-Gm-Gg: AZFdTZcS8S54t+2jjGMyHTPd/X/mmXkDSO2evN2MVGu4xYS9SRjEjfrnyet/rOCwdoH
	XXRImVRs4UyZYMLTy+JsKm3B8L/PTzkionLy25xj4cgIZxDorDxxmLIL5QbdG5yLpLgHeWte9iC
	+C9jxvJRceZrHjIebrBnqTTS1V/I1UPw87AmDxKEcbe6Pv+XBsK0rq0EjYmmIqJEwE56huCb8IY
	ahTvqJOZAzZG3J/gnWFyGdLmY/i3mh5tpZQPPVFUeClF4oasfXjB9YJUSeCUQfpKDd96pwmyhca
	bXrG1Nsac5jv/XPATqCWh2XgO2rNL4qD4uaujjAwbR6FEnbc6wHEMqXlmxFWGziWQVnPKbcJVLO
	tIosdt51X90aP31LrWzr3qUNX0dKZrGKfArETccJi1N/tR80UGOJTV1VvzS7AwY5xavTi39X3Wa
	E=
X-Received: by 2002:ac2:5b11:0:b0:5c5:3c6f:72c6 with SMTP id
 2adb3069b0e04-5c53c6f74bcmr529742e87.66.1797325100641; Tue, 15 Dec 2026
 00:58:20 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261120160804.230032-1-mykola_kvach@epam.com>
 <23166d22-4d96-41c0-8da5-789fdc8b3cd7@suse.com> <CAGeoDV9wpYtgQJvL_ajGT8eZCzCt_BVm+niCXkps2WtdqoaCaw@mail.gmail.com>
 <237340f5-a75f-48d6-baf8-daebd8083968@suse.com>
In-Reply-To: <237340f5-a75f-48d6-baf8-daebd8083968@suse.com>
From: Mykola Kvach <xakep.amatop@gmail.com>
Date: Tue, 15 Dec 2026 10:58:08 +0200
X-Gm-Features: Aa3M54pHfjkPsNC4eaLVGT2vGZnS-cIE6V3zg1HPKNvHzzCHfuFDiB20ehYWOMc
Message-ID: <CAGeoDV8J6dxwOP9ZzAZ2FVUR_S26jcpDDU72EMmtCcNRQs_Mpw@mail.gmail.com>
Subject: Re: [PATCH v2] xen: handle domain_shutdown() return values
To: Jan Beulich <jbeulich@suse.com>
Cc: Mykola Kvach <Mykola_Kvach@epam.com>, Stefano Stabellini <sstabellini@kernel.org>, 
	Julien Grall <julien@xen.org>, Bertrand Marquis <bertrand.marquis@arm.com>, 
	Michal Orzel <michal.orzel@amd.com>, Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>, 
	Andrew Cooper <andrew.cooper3@citrix.com>, Anthony PERARD <anthony.perard@vates.tech>, 
	=?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>, 
	Teddy Astie <teddy.astie@vates.tech>, Dario Faggioli <dfaggioli@suse.com>, 
	Juergen Gross <jgross@suse.com>, George Dunlap <gwd@xenproject.org>, 
	"xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-purgate-ID: tlsNG-d25034/1797325101-5290EA5B-26CE7CC2/0/0
X-purgate-type: clean
X-purgate-size: 4126
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi all,

Gentle ping.

On Wed, Dec 2, 2026 at 9:20=E2=80=AFAM Jan Beulich <jbeulich@suse.com> wrot=
e:
>
> On 01.12.2026 21:21, Mykola Kvach wrote:
> > On Mon, Nov 23, 2026 at 10:19=E2=80=AFAM Jan Beulich <jbeulich@suse.com=
> wrote:
> >> On 20.11.2026 17:08, Mykola Kvach wrote:
> >>> --- a/xen/arch/x86/compat.c
> >>> +++ b/xen/arch/x86/compat.c
> >>> @@ -39,14 +39,11 @@ long do_sched_op_compat(int cmd, unsigned long ar=
g)
> >>>      case SCHEDOP_shutdown:
> >>>          TRACE_TIME(TRC_SCHED_SHUTDOWN,
> >>>                     current->domain->domain_id, current->vcpu_id, arg=
);
> >>> -        domain_shutdown(current->domain, (u8)arg);
> >>> -        break;
> >>> +        return domain_shutdown(current->domain, (u8)arg);
> >>>
> >>>      default:
> >>>          return -ENOSYS;
> >>>      }
> >>> -
> >>> -    return 0;
> >>>  }
> >>
> >> I'm not quite sure whether we ought to alter the behavior of this (ver=
y)
> >> legacy hypercall. The case you mention in the description (shim) post-
> >> dates this hypercall's replacement by many years.
> >
> > I tested a cancelled suspend through the legacy hypercall with PV32
> > and PV64 test guests. Without the shim, both saw 1. With the shim,
> > they saw 0 before v2 and 1 with v2. I haven't found a released guest
> > that relies on this, so the change is only for consistency: the newer
> > sched_op already returns this value in shim mode.
> >
> > If you prefer, I can drop this hunk, or limit it to passing through
> > the result for SHUTDOWN_suspend.
>
> Well, personally I'd prefer (as said) that this hypercall wouldn't be
> altered in behavior. Yet both here and ...
>
> >>> @@ -1750,12 +1754,16 @@ void hvm_triple_fault(void)
> >>>      struct vcpu *v =3D current;
> >>>      struct domain *d =3D v->domain;
> >>>      u8 reason =3D d->arch.hvm.params[HVM_PARAM_TRIPLE_FAULT_REASON];
> >>> +    int rc;
> >>>
> >>>      gprintk(XENLOG_ERR,
> >>>              "Triple fault - invoking HVM shutdown action %d\n",
> >>>              reason);
> >>>      vcpu_show_execution_state(v);
> >>> -    domain_shutdown(d, reason);
> >>> +    rc =3D domain_shutdown(d, reason);
> >>> +    if ( unlikely(rc < 0) )
> >>> +        gprintk(XENLOG_ERR, "Failed to shut down after triple fault:=
 %d\n",
> >>> +                rc);
> >>>  }
> >>
> >> Here and ...
> >>
> >>> --- a/xen/common/sched/core.c
> >>> +++ b/xen/common/sched/core.c
> >>> @@ -1588,6 +1588,7 @@ static void cf_check domain_watchdog_timeout(vo=
id *data)
> >>>       */
> >>>      struct domain *d =3D _p((unsigned long)data & PAGE_MASK);
> >>>      unsigned int id =3D (unsigned long)data & ~PAGE_MASK;
> >>> +    int rc;
> >>>
> >>>      BUILD_BUG_ON(alignof(*d) < PAGE_SIZE);
> >>>
> >>> @@ -1595,7 +1596,10 @@ static void cf_check domain_watchdog_timeout(v=
oid *data)
> >>>          return;
> >>>
> >>>      printk("Watchdog timer %u fired for %pd\n", id, d);
> >>> -    domain_shutdown(d, SHUTDOWN_watchdog);
> >>> +    rc =3D domain_shutdown(d, SHUTDOWN_watchdog);
> >>> +    if ( unlikely(rc) )
> >>> +        printk(XENLOG_G_ERR "Watchdog timer %u failed to shut down %=
pd: %d\n",
> >>> +               id, d, rc);
> >>>  }
> >>
> >> ... here I wonder whether we shouldn't go farther than merely logging =
a
> >> message. If the domain can't be "shut down", maybe it should be crashe=
d?
> >
> > domain_shutdown() can only fail in PV shim mode, where it forwards the
> > request to L0. domain_crash() calls domain_shutdown() with
> > SHUTDOWN_crash, which uses the same forwarding. So it would be a retry,
> > not a separate fallback.
> >
> > For the watchdog, I agree that a failed shutdown can leave the guest
> > running. But a crash would make xl use on_crash instead of
> > on_watchdog.
> >
> > So I'd keep the log. If you still prefer a crash here, I'll add it.
>
> ... here other REST maintainers will want to voice an opinion, I think.

Could the other REST maintainers please share their thoughts
on the points raised by Jan before I prepare v3?

Best regards,
Mykola

