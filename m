Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00109606A325
	for <xen-devel@archiver.kernel.org>; Sat, 12 Dec 2026 00:55:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oB2ZA/W7
Received: from list by lists.xenproject.org with outflank-mailman.1525407.1711437 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcBOR-00040d-Se; Sat, 12 Dec 2026 00:55:19 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1525407.1711437; Sat, 12 Dec 2026 00:55:19 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcBOR-00040W-Q9; Sat, 12 Dec 2026 00:55:19 +0000
Received: by outflank-mailman (input) for mailman id 1525407;
 Sat, 12 Dec 2026 00:55:18 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xcBOQ-00040Q-LH
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 00:55:18 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xcBOQ-007pte-2J
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 01:55:18 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b1c9b23-8faa-0a2a0a5109dd-0a2a45038d78-16
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 01:55:18 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b1c9b74-fae8-0a2a45030019-ac6904fec656-3
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 01:55:17 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 2F32F61159;
 Sat, 12 Dec 2026 00:55:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B8D301F00936;
 Sat, 12 Dec 2026 00:55:14 +0000 (UTC)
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
	s=k20260515; t=1797036915;
	bh=IrSs7dq93ewC38ypmxyFXJfNSjTtHDqX6ewfcAxY/mQ=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=oB2ZA/W7IZzTlGyqYC9QMKeP0KXTJDOinILMhEl3OUJnvYGZWmzOKOiQ+9e8gi4dj
	 hi6G1hTXAR6jmcWYDC9zHBiyeCgdYgXcVeyffFBQz/3NC44UOrUrD8RGq0mrlw9vJV
	 kBAEcnHzkjNYCmwbavgw9GvYEc+amJhKFsNiDc6+iEUIpYAE7AobRLZLia29Fi0eLe
	 jyk0pwnuZYC+Pdbbou1PFD9ZlmlS0d+fxSmZJBDeHYdPQ6Lxm+fhVA1sUkOQpoDfaJ
	 1tO6ZEqn9TzTHTy/lq3rsIjjNVDGqWShmRgvG2DJ43Mj4sgfELe9Dfzy93glhZCADh
	 j3/0MhI3WkWKw==
Date: Fri, 11 Dec 2026 16:55:13 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Roger Pau Monne <roger.pau@amd.com>
cc: xen-devel@lists.xenproject.org, Andrew Cooper <andrew.cooper3@citrix.com>, 
    Anthony PERARD <anthony.perard@vates.tech>, 
    Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jbeulich@suse.com>, 
    Julien Grall <julien@xen.org>, Stefano Stabellini <sstabellini@kernel.org>
Subject: Re: [PATCH 5/6] tools/fuzz: add a harness for the x86 instruction
 decoder
In-Reply-To: <20261211134732.68134-6-roger.pau@amd.com>
Message-ID: <12d31c53-24c8-8752-4944-f357a43045c8@kernel.org>
References: <20261211134732.68134-1-roger.pau@amd.com> <20261211134732.68134-6-roger.pau@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="8323329-522572138-1797036915=:3321280"
X-purgate-ID: tlsNG-33051d/1797036918-75A814E9-B7C79060/0/0
X-purgate-type: clean
X-purgate-size: 6737
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--8323329-522572138-1797036915=:3321280
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8BIT



On Fri, 11 Dec 2026, Roger Pau Monne wrote:

> x86_decode_insn() and the x86_insn_*() helpers decode an instruction of
> a guest without emulating it, for example to learn its length or whether
> it accesses memory.  The harness in tools/fuzz/x86_instruction_emulator
> reaches the decoder only through x86_emulate(), and needs an x86 host,
> on which it executes instructions.
> 
> Add a harness for the decoder alone, which is plain C: decode.c and
> util.c.  The input picks the execution mode, the vendor and where the
> instruction starts, and holds the instruction bytes.  The harness checks
> that the decoder fetches the instruction front to back, that a decoded
> instruction is 1 to 15 bytes long, and that its length is the number of
> bytes that were fetched.
> 
> private.h includes "x86-emulate.h" in a build outside the hypervisor.
> The one in this directory is a subset of the header of that name in
> tools/tests/x86_emulator, without what needs the host.
> 
> Signed-off-by: Roger Pau Monné <roger.pau@amd.com>
> ---
>  MAINTAINERS                                   |   1 +
>  tools/fuzz/Makefile                           |   1 +
>  tools/fuzz/x86_instruction_decoder/.gitignore |   2 +
>  tools/fuzz/x86_instruction_decoder/Makefile   |  51 ++++++
>  .../x86_instruction_decoder/fuzz-decode.c     | 148 ++++++++++++++++++
>  .../x86_instruction_decoder/x86-emulate.h     |  64 ++++++++
>  6 files changed, 267 insertions(+)
>  create mode 100644 tools/fuzz/x86_instruction_decoder/.gitignore
>  create mode 100644 tools/fuzz/x86_instruction_decoder/Makefile
>  create mode 100644 tools/fuzz/x86_instruction_decoder/fuzz-decode.c
>  create mode 100644 tools/fuzz/x86_instruction_decoder/x86-emulate.h
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 7ba67f871c..a2e402a8e3 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -644,6 +644,7 @@ F:	tools/firmware/hvmloader/
>  F:	tools/firmware/rombios/
>  F:	tools/firmware/vgabios/
>  F:	tools/fuzz/cpu-policy/
> +F:	tools/fuzz/x86_instruction_decoder/
>  F:	tools/fuzz/x86_instruction_emulator/
>  F:	tools/misc/xen-cpuid.c
>  F:	tools/tests/cpu-policy/
> diff --git a/tools/fuzz/Makefile b/tools/fuzz/Makefile
> index cd128c92a7..7253ad7402 100644
> --- a/tools/fuzz/Makefile
> +++ b/tools/fuzz/Makefile
> @@ -6,6 +6,7 @@ SUBDIRS-y += libelf
>  SUBDIRS-y += pdx
>  SUBDIRS-y += rangeset
>  SUBDIRS-y += vpci
> +SUBDIRS-y += x86_instruction_decoder
>  SUBDIRS-y += x86_instruction_emulator
>  
>  SUBDIRS-$(CONFIG_X86_64) += cpu-policy
> diff --git a/tools/fuzz/x86_instruction_decoder/.gitignore b/tools/fuzz/x86_instruction_decoder/.gitignore
> new file mode 100644
> index 0000000000..e007999a58
> --- /dev/null
> +++ b/tools/fuzz/x86_instruction_decoder/.gitignore
> @@ -0,0 +1,2 @@
> +/libfuzzer-harness
> +/x86_emulate
> diff --git a/tools/fuzz/x86_instruction_decoder/Makefile b/tools/fuzz/x86_instruction_decoder/Makefile
> new file mode 100644
> index 0000000000..59a47ef64e
> --- /dev/null
> +++ b/tools/fuzz/x86_instruction_decoder/Makefile
> @@ -0,0 +1,51 @@
> +XEN_ROOT = $(CURDIR)/../../..
> +include $(XEN_ROOT)/tools/Rules.mk
> +
> +.PHONY: x86-insn-decode-fuzz-all
> +ifeq ($(CONFIG_X86_64),y)
> +x86-insn-decode-fuzz-all: x86-insn-decode-fuzzer.a
> +else
> +x86-insn-decode-fuzz-all:
> +endif
> +
> +CFLAGS += $(CFLAGS_xeninclude) -D__XEN_TOOLS__
> +
> +# Add the decoder to the build.  private.h includes "x86-emulate.h", which is
> +# the one of this directory: it has nothing that needs an x86 host.
> +vpath x86_emulate/%.c $(XEN_ROOT)/xen/arch/x86
> +vpath x86_emulate/%.h $(XEN_ROOT)/xen/arch/x86
> +CFLAGS += -iquote $(XEN_ROOT)/xen/arch/x86 -iquote $(CURDIR)
> +
> +x86_emulate:
> +	mkdir -p $@
> +
> +OBJS := fuzz-decode.o x86_emulate/decode.o x86_emulate/util.o
> +
> +$(filter x86_emulate/%.o,$(OBJS)): x86_emulate/%.o: x86_emulate/%.c x86_emulate
> +	$(CC) $(CPPFLAGS) $(CFLAGS) $(CFLAGS_$*.o) -c -o $@ $< $(APPEND_CFLAGS)
> +
> +x86-insn-decode-fuzzer.a: $(OBJS)
> +	$(AR) rc $@ $^
> +
> +libfuzzer-harness: $(OBJS)
> +	$(CC) $(CFLAGS) $(LIB_FUZZING_ENGINE) -fsanitize=fuzzer $^ -o $@ $(APPEND_CFLAGS)
> +
> +# Common targets
> +.PHONY: all
> +all: x86-insn-decode-fuzz-all
> +
> +.PHONY: distclean
> +distclean: clean
> +
> +.PHONY: clean
> +clean:
> +	rm -f *.a *.o $(DEPS_RM)
> +	rm -f libfuzzer-harness
> +	rm -rf x86_emulate
> +
> +.PHONY: install
> +install: all
> +
> +.PHONY: uninstall
> +
> +-include $(DEPS_INCLUDE)
> diff --git a/tools/fuzz/x86_instruction_decoder/fuzz-decode.c b/tools/fuzz/x86_instruction_decoder/fuzz-decode.c
> new file mode 100644
> index 0000000000..f781d6a57c
> --- /dev/null
> +++ b/tools/fuzz/x86_instruction_decoder/fuzz-decode.c
> @@ -0,0 +1,148 @@
> +/* SPDX-License-Identifier: GPL-2.0-only */
> +/*
> + * Fuzzing harness for the instruction decoder of the x86 emulator
> + * (xen/arch/x86/x86_emulate/decode.c and util.c).
> + *
> + * Xen decodes an instruction of a guest before it emulates it, and in some
> + * places only decodes it, to learn its length or whether it accesses memory
> + * (x86_decode_insn() and the x86_insn_*() functions).  The instruction bytes
> + * are the guest's.  The execution mode and the CPU vendor are Xen's.
> + *
> + * The first byte of the input picks the mode, the vendor and where the
> + * instruction starts.  The rest is the instruction: the decoder gets its
> + * bytes through a fetch callback, which refuses a fetch past the end of the
> + * input.
> + *
> + * Unlike the harness in tools/fuzz/x86_instruction_emulator, this one builds
> + * only the decoder, which is plain C.  The emulator itself (x86_emulate.c)
> + * computes flags and runs FPU and SIMD instructions on the host, so it needs
> + * an x86 host.
> + *
> + * Copyright (C) 2026 Advanced Micro Devices, Inc.
> + */
> +#include "x86-emulate.h"
> +
> +int LLVMFuzzerTestOneInput(const uint8_t *data, size_t size);
> +
> +/* The longest instruction that an x86 processor accepts. */
> +#define MAX_INSN_LENGTH 15

This duplicates MAX_INST_LEN which should be already visible


> +struct fetcher {
> +    const uint8_t *insn;
> +    size_t size;
> +    unsigned long start; /* where the instruction starts */
> +    size_t end;          /* how many bytes the decoder fetched so far */
> +};
> +

--8323329-522572138-1797036915=:3321280--

