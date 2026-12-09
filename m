Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3D9E606A31D
	for <xen-devel@archiver.kernel.org>; Wed,  9 Dec 2026 10:15:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ndYMxZEz
Received: from list by lists.xenproject.org with outflank-mailman.1519172.1707602 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbEi3-0004PO-RL; Wed, 09 Dec 2026 10:15:39 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1519172.1707602; Wed, 09 Dec 2026 10:15:39 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbEi3-0004PH-Oh; Wed, 09 Dec 2026 10:15:39 +0000
Received: by outflank-mailman (input) for mailman id 1519172;
 Wed, 09 Dec 2026 10:15:38 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <frediano.ziglio@gmail.com>) id 1xbEi2-0004PB-Mt
 for xen-devel@lists.xenproject.org; Wed, 09 Dec 2026 10:15:38 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbEi1-001leL-Rw
 for xen-devel@lists.xenproject.org; Wed, 09 Dec 2026 11:15:37 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <frediano.ziglio@gmail.com>)
 id 6b192a45-bab6-0a2a0a5309dd-0a2a450ae1d4-24
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 11:15:37 +0100
Received: from [209.85.218.51] (helo=mail-ej1-f51.google.com)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <frediano.ziglio@gmail.com>)
 id 6b192a49-f2d2-0a2a450a0019-d155da33c485-3
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 11:15:37 +0100
Received: by mail-ej1-f51.google.com with SMTP id
 a640c23a62f3a-c55435ba668so105658766b.0
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 02:15:37 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:MIME-Version"
ARC-Seal: i=1; a=rsa-sha256; t=1796811337; cv=none;
        d=google.com; s=arc-20260327;
        b=WY/Vfojb8rfeinvLJ8e8cfp6ukDGgcJlVDpXRbg1MzxVqVIYopE6s4NqwQuGCX/lbk
         qzDtFxH9pLwgj2YTgQpPcqESIYR7NmiSZw7QLXCTx4zb8DibnLMfDiZGTNY86PhWX62v
         y9xMzBiijVaAEgzZihANEVu/te98CW1rbO2LZ40GFn/8O5F0AjJiaH+CYkzuU+nqhFxS
         Ycpz70f0KFwd6+QhTwGScYvzRMG6hBACbuztaCODw7mKjQQPjfoGElQlRGVUd2XDEtch
         CeTkn+h+MS7eE3QceVUwlTCi32AHbOYNIYKZmC+gjwEh0NQfx5BnmjbChHi+RRhtV2sd
         0UXQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=C6tYF4fLEmeTfvYquOl7l+nU8g/jIoFGsHvVzzChftI=;
        fh=6JhX0Pj9k/2EGvUvh1g+MFj47yOQjlBkZ3oNEwIEgrg=;
        b=XeAmC68el9SjgHmtmr/w0A2jQK5aeQR6kWsuCRq7s1R4ZW+bNQTgEFSActb5XgEVz2
         lP77kVvc5nZgOWG/YSS+/KQGuVkzd3wVMcRwofIqZcMFOyQLcaph2fbYK07RBlRMM+LH
         x6JaR384jrR9J5jr4lQxDxM6fzfQF6CtktAEfKARcuWhUSWXG5SfhncASpG65H6h2wz5
         Uztk7fYNusWVfO3Yw45Vh6UfzW71YkRkQiLvSpX5KVvbsklPlwzqo7/vyatJsle+51Uz
         SYa5REhuw6QwVSfTOY8FqUmMHy9BazCCfSMg63+hknhNkDjMI7IYGRECXhycJuLuJGjo
         XOag==;
        darn=lists.xenproject.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796811337; x=1797416137; darn=lists.xenproject.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C6tYF4fLEmeTfvYquOl7l+nU8g/jIoFGsHvVzzChftI=;
        b=ndYMxZEzQQkuERVjRdKYnOtaFwLifD00CEjJPVHB2bSVMvRMXS1W2VQTA+uke1gUwT
         fk/hyyc15iM2C4KkNaGCxFfYPgHFsyN6suSYvRPDOGulBwu9+ZaE38gDhV/XGI1VoZ8A
         ym6E31fqJGoxEaI1OObDXOHQU80PdN91NHlJZJoxxIjmROG9JNZ/14L4jVooWW/KLAJi
         T194axyT/EvP5xSSn7VIwMpitEdpPJOYIg9nlGlvBzArGMfK0yCexwjTnac0K8d2x+Qu
         NoORdnJO40IGRS/55ZO0MYNrSaLSxK4zw9vz97xwtcFMfBbcXBZaSmwov5An/w2m6IM3
         Hz8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796811337; x=1797416137;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=C6tYF4fLEmeTfvYquOl7l+nU8g/jIoFGsHvVzzChftI=;
        b=O9/J+G7vFN1Fc312TkOuXKUxQMI0Q9SRScJ33c/7l89h2iaiX2vIvuXA1T26QD71dk
         58mO/1FhW4UYfNw82omBPCUMW4cRHVwQrQo2GRNMscfJ/mlAglHxk+MwmLqviEy21k1J
         mua+17uX6ImKlqJDdegCuAJre9+zSCsOtGvy4j0as86Q7BOQnaEan+LS/pHTOYEwX/Oz
         324p1aTsz6tQgVVIF6x7b3M68dKPHHfFpwPWxelmgme9Ox7KrMrJYg0a4SS6RDbmvoC2
         ABwnWxKgI60utvNpCrs2IHmk2tAdMlfej6IyUedtVgefnzPf/bO0udHbmTa4UHa5CU2j
         o2Jg==
X-Forwarded-Encrypted: i=1; AL+hErELHA1kBbuoW62Kh85W/9MP/qbyrbn1w5Y7B7ldheeqUcM2qOx8HwBFAS71CjUWhRltPzD8MaRxEOY=@lists.xenproject.org
X-Gm-Message-State: AB4q+uGAP+KBUVzLKdbtD627AsAimHWxfVLXFMasDNpRHXgXU7MADasH
	sWTnPn81zJCykWfLjSuN9W+UzmHEVTWIZwPGLOFa+QoaNJ3+Ba1+6ZcTg9FV8j9no6dVtV5pid2
	0Ngl1WEocdUkh9ahSBr8CsLNqbXtNSro=
X-Gm-Gg: AZFdTZeRa/36I/EZUEdb5Ie7USm2qkyx6hlFffTV6PklwlAIhOJ18kzYGsdcCcsok0T
	Ctbc/KuS7/5Q372DzCI0OLB6cskggIkYCTJPuE4zCj1vEeNLNBra70YVuBwWPOLSZxUgn6StVrv
	bCT/5HCTI4pvlR+zyWtJeiONTf70GAiHd5p1OXTbHA2z0Bg4cvWLJkqMgSV3m/cwYMXiT66qPqE
	TZlxh+NGB7XzIECSTp3PAoWlaWvUJt6LTim9Ud9PbQWjO/Sg+kUT1YJEPzw+0yOqxqogvifBvmx
	msb3GcbZv1olGf9/wqKiej1MP27Nf0kr1ksnV/b3ZI/TwEr8cxtRfoykdS768LL1PuKVFb42X6q
	AkYRBLGKir3/DVfUhvv892VYwVcWtss+wjDsxTWXbK+VQ4Op9Ft0mkP6r5jkVg1lcPBfW
X-Received: by 2002:a17:906:c155:b0:c55:4ffb:cd96 with SMTP id
 a640c23a62f3a-c559645708bmr158617566b.10.1796811336715; Wed, 09 Dec 2026
 02:15:36 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207102135.30148-1-freddy77@gmail.com> <20261207102135.30148-2-freddy77@gmail.com>
 <7b9449bd-6ff8-4fab-81f1-4fd9fc33ffe9@suse.com> <CAHt6W4fBe1UKFN3m74AKmEDr1tW-r_ELhdBt-RyAHm1Ht+Uhqw@mail.gmail.com>
 <f98d43e9-905d-486a-9b69-b32a0f725da8@suse.com>
In-Reply-To: <f98d43e9-905d-486a-9b69-b32a0f725da8@suse.com>
From: Frediano Ziglio <frediano.ziglio@gmail.com>
Date: Wed, 9 Dec 2026 10:15:25 +0000
X-Gm-Features: Aa3M54oLn4egh9brD_o0NO4yubdY7xfnoElXyu8s0rrrJAJhN5tuwaKLyY49Jq0
Message-ID: <CAHt6W4c+E3aNWi6afZXiQsZYZ2SWDRy=3r_zp2R0QNPmKvvKbQ@mail.gmail.com>
Subject: Re: [PATCH v11 1/2] Do not attempt to workaround older binutils
To: Jan Beulich <jbeulich@suse.com>
Cc: Frediano Ziglio <frediano.ziglio@cloud.com>, Andrew Cooper <andrew.cooper3@citrix.com>, 
	Anthony PERARD <anthony.perard@vates.tech>, Michal Orzel <michal.orzel@amd.com>, 
	Julien Grall <julien@xen.org>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>, 
	Stefano Stabellini <sstabellini@kernel.org>, Demi Marie Obenour <demiobenour@gmail.com>, 
	=?UTF-8?Q?Marek_Marczykowski=2DG=C3=B3recki?= <marmarek@invisiblethingslab.com>, 
	Stewart Hildebrand <stewart.hildebrand@amd.com>, Oleksii Kurochko <oleksii.kurochko@gmail.com>, 
	xen-devel@lists.xenproject.org
Content-Type: text/plain; charset="UTF-8"
X-purgate-ID: tlsNG-4011c0/1796811337-504CFCFC-8746443A/0/0
X-purgate-type: clean
X-purgate-size: 3741
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 7 Dec 2026 at 10:50, Jan Beulich <jbeulich@suse.com> wrote:
>
> On 07.12.2026 11:39, Frediano Ziglio wrote:
> > On Mon, 7 Dec 2026 at 10:32, Jan Beulich <jbeulich@suse.com> wrote:
> >>
> >> On 07.12.2026 11:21, Frediano Ziglio wrote:
> >>> From: Frediano Ziglio <frediano.ziglio@cloud.com>
> >>>
> >>> Older binutils versions do not handle correctly PE files.
> >>> It looks like they could work if they don't produce debug information
> >>> but they mess the PE file in other way like putting invalid
> >>> flags in sections.
> >>> For instance they set IMAGE_SCN_LNK_NRELOC_OVFL flag which should be
> >>> set only if the number of relocations are more than 64K and not on
> >>> executable (while xen.efi is an executable).
> >>
> >> I think this is a misleading description. Yes, that flag may end up
> >> being set by older ld. But that wasn't intentional, it was the
> >> alignment field spilling into the next bit(s). I think it also wants
> >> describing this way then.
> >
> > It looks like you understand the underlying reason better than me.
> > Can you suggest a better description?
>
> "For instance they may end up setting the IMAGE_SCN_LNK_NRELOC_OVFL flag
>  inadvertently for sections with big alignment. That flag as well as
>  the alignment field should never be set on executables in the first
>  place (while xen.efi is an executable)."
>
> >> And then - how is that bug fix tied to the one addressing the relocs
> >> issue? Did that happen to be in the same binutils release? If not,
> >> you're now kind of inferring one from the other?
> >>
> >
> > This is addressing another issue, not related to the other series.
> > Yes, the IMAGE_SCN_LNK_NRELOC_OVFL is related to relocations, but
> > that's quite different.
>
> Yet your change mixes both, without even properly separating the two
> aspects in the description.
>

It's not clear what you mean. The descriptions look fine to me. If you
have suggestions on how to improve them, propose a change.

> >>> --- a/xen/arch/x86/arch.mk
> >>> +++ b/xen/arch/x86/arch.mk
> >>> @@ -95,13 +95,6 @@ EFI_LDFLAGS := $(patsubst -m%,-mi386pep,$(LDFLAGS)) --subsystem=10 --enable-long
> >>>  LD_PE_check_cmd = $(call ld-option,$(EFI_LDFLAGS) --image-base=0x100000000 -o $(efi-check).efi $(efi-check).o)
> >>>  XEN_BUILD_PE := $(LD_PE_check_cmd)
> >>>
> >>> -# If the above failed, it may be merely because of the linker not dealing well
> >>> -# with debug info. Try again with stripping it.
> >>> -ifeq ($(CONFIG_DEBUG_INFO)-$(XEN_BUILD_PE),y-n)
> >>> -EFI_LDFLAGS += --strip-debug
> >>> -XEN_BUILD_PE := $(LD_PE_check_cmd)
> >>> -endif
> >>
> >> Shouldn't this change be accompanied by an update to
> >> docs/misc/efi.pandoc, to put down what the minimum binutils version
> >> now is? And how would people using a version in [2.25, 2.xy) deal
> >> with the resulting build problem? Are you meaning to have them turn
> >> debug info off globally, i.e. also affecting xen-syms?
> >
> > It's in the commit 2/2 which seems to be blocked as marked a SPAM.
>
> Patch 2 edits that file, but the binutils version number named there
> remains unadjusted.
>

Do you mean bump the version in the file:

  For x86, building xen.efi requires gcc 4.5.x or above (4.6.x or newer
  recommended, as 4.5.x was probably never really tested for this purpose) and
  binutils 2.22 or newer.  Additionally, the binutils build must be
configured to

that is replacing the 2.22 with something higher ?
People using broken versions should update.

> You also didn't answer my last question above at all.

Which one? I think the 2/2 patch (which keeps being rejected) contains
the answer.

>
> Jan

Frediano

