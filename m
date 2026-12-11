Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 715E7606A331
	for <xen-devel@archiver.kernel.org>; Fri, 11 Dec 2026 02:34:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o0HKycn+
Received: from list by lists.xenproject.org with outflank-mailman.1523171.1710093 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbqST-0000nb-0Y; Fri, 11 Dec 2026 02:34:05 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1523171.1710093; Fri, 11 Dec 2026 02:34:04 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbqSS-0000nT-TY; Fri, 11 Dec 2026 02:34:04 +0000
Received: by outflank-mailman (input) for mailman id 1523171;
 Fri, 11 Dec 2026 02:34:03 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xbqSR-0000nL-Cf
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 02:34:03 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbqSQ-004riS-Pa
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 03:34:02 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b1b60ab-e002-0a2a0a5209dd-0a2a4501b75a-28
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 03:34:02 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b1b6119-5bcc-0a2a45010019-ac6904fee4d6-3
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 03:34:02 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 6B05C60A79;
 Fri, 11 Dec 2026 02:34:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B51081F0092B;
 Fri, 11 Dec 2026 02:33:57 +0000 (UTC)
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
	s=k20260515; t=1796956440;
	bh=WaewOBOSqxkDeEEPXBtWh87StFW+aPND/2vtmFk+cpg=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=o0HKycn++wxRGvfCle9uE8pBPOSzPomuXaEM5J0NQtHC6v43ZLcKDQ1RKFE6/Hiwc
	 z2vCgoADgNq7nA8X4ZA/VgEkjrXQu+4L3cbEWbmy9sMqdgvLtYKpw04758A7dBKo26
	 /G4TGxCrGKMdItJ8Pi3MIYpFGgL8XagLlA13601Vts63yzP4On+lkd7ABQvx+kT9o7
	 rtYIsmJvMjcF9w//1dU06xly9N6pFlE+/d7aPEN1xH44CtUusPEMzVvP8516ECAcwI
	 x47Jo5LhfI9CBv+MqF0fPltq6xHQOFXtV5q1lCQXo6BSXzBZBtMeTJIrhCGoTt/3ko
	 YQJJJu+YPeCBA==
Date: Thu, 10 Dec 2026 18:33:56 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Oleksii Moisieiev <Oleksii_Moisieiev@epam.com>
cc: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, 
    Andrew Cooper <andrew.cooper3@citrix.com>, 
    Anthony PERARD <anthony.perard@vates.tech>, 
    Bertrand Marquis <bertrand.marquis@arm.com>, 
    George Dunlap <gwd@xenproject.org>, Jan Beulich <jbeulich@suse.com>, 
    Juergen Gross <jgross@suse.com>, Julien Grall <julien@xen.org>, 
    "michal.orzel | Guest" <michal.orzel@amd.com>, 
    Nick Rosbrook <enr0n@ubuntu.com>, 
    =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>, 
    Stefano Stabellini <sstabellini@kernel.org>, 
    Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>, 
    Grygorii Strashko <grygorii_strashko@epam.com>
Subject: Re: [PATCH v17 4/6] xen/arm: scmi: introduce SCI SCMI SMC multi-agent
 driver
In-Reply-To: <da058dbdf2b76d38c189b0c6f000adf03893a89d.1796919361.git.oleksii_moisieiev@epam.com>
Message-ID: <b30159f3-851c-00a5-6362-1ee3bced744b@kernel.org>
References: <cover.1796919361.git.oleksii_moisieiev@epam.com> <da058dbdf2b76d38c189b0c6f000adf03893a89d.1796919361.git.oleksii_moisieiev@epam.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-d62444/1796956442-4F34265D-37389C86/0/0
X-purgate-type: clean
X-purgate-size: 84050
X-Spam-Status: No, score=-21.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 10 Dec 2026, Oleksii Moisieiev wrote:
> Add an SCI mediator for Arm EL3 firmware, such as Trusted Firmware-A
> (TF-A), that provides a separate SCMI SMC shared-memory channel for each
> agent. Xen keeps a trusted management agent and assigns secondary agents
> exclusively to domains, as shown below.
> 
>   +-----------------------------------------+
>   |                                         |
>   | EL3 TF-A SCMI                           |
>   +-------+--+-------+--+-------+--+-------++
>   |shmem1 |  |shmem0 |  |shmem2 |  |shmemX |
>   +-----+-+  +---+---+  +--+----+  +---+---+
> smc-id1 |        |         |           |
> agent1  |        |         |           |
>   +-----v--------+---------+-----------+----+
>   |              |         |           |    |
>   |              |   Xen   |           |    |
>   +--------------+---------+-----------+----+
>          smc-id0 |  smc-id2|    smc-idX|
>          agent0  |  agent2 |    agentX |
>                  |         |           |
>             +----v---+  +--v-----+  +--v-----+
>             |        |  |        |  |        |
>             | Dom0   |  | Dom1   |  | DomX   |
>             |        |  |        |  |        |
>             |        |  |        |  |        |
>             +--------+  +--------+  +--------+
> 
> Each channel consists of an arm,smc-id doorbell and a shared-memory buffer
> whose address and nonzero size are Xen page aligned. Xen maps shared
> memory as Device memory. Guests exchange messages directly through their
> assigned buffer; Xen checks the SMC function ID before forwarding the
> call synchronously to EL3.
> 
> Require BASE_SET_DEVICE_PERMISSIONS support. Query its availability using
> Base PROTOCOL_MESSAGE_ATTRIBUTES before registering the mediator and fail
> initialization if the command is unavailable. Firmware must enforce the
> permissions configured by Xen and prevent untrusted agents from changing
> other agents' permissions.
> 
> Keep BASE_RESET_AGENT_CONFIGURATION optional. Request an agent reset
> through the management channel when relinquishing a domain's resources.
> Warn if reset fails, explaining that device state and permissions may
> persist and agent reuse may be unsafe. Teardown continues on any reset
> error, so a failing reset cannot make domain destruction fail forever.
> 
> Bind only to the arm,scmi-smc management node inside a xen,sci-compatible
> node beneath /chosen. Other SCMI nodes, including the host /firmware/scmi,
> are ignored by the mediator. Describe secondary agents as xen,scmi-agent
> children of its agents node, with #address-cells = <1> and
> phandle. At least one enabled secondary agent is required.
> 
> The optional single-cell reg property specifies an agent ID in 0..254.
> ID 0 is accepted: SCMI reserves it for the platform, but the TF-A
> scmi-msg server numbers agents by channel from 0 and gives ID 0 to an
> OSPM channel, such as the one used by Dom0. Each agent's doorbell and
> shared memory must differ from those of the management channel and of
> the other agents.
> Use a matching hexadecimal unit address for an explicit ID and retain a
> node label for domain phandle references. For example:
> 
> / {
>     #address-cells = <2>;
>     #size-cells = <2>;
> 
>     scmi_shm_0: sram@47ff0000 {
>         compatible = "arm,scmi-shmem";
>         reg = <0x0 0x47ff0000 0x0 0x1000>;
>     };
> 
>     firmware {
>         scmi: scmi {
>             compatible = "arm,scmi-smc";
>             arm,smc-id = <0x82000002>; /* Host OSPM agent smc-id */
>             #address-cells = <1>;
>             #size-cells = <0>;
>             shmem = <&scmi_shm_0>; /* Host OSPM agent shmem */
>         };
>     };
> 
>     chosen {
>         #address-cells = <2>;
>         #size-cells = <2>;
>         ranges;
> 
>         xen {
>             #address-cells = <2>;
>             #size-cells = <2>;
>             ranges;
> 
>             xen_scmi_config {
>                 compatible = "xen,sci";
>                 #address-cells = <2>;
>                 #size-cells = <2>;
>                 ranges;
>                 xen,dom0-sci-agent = <&scmi_agent_dom0>;
> 
>                 /* Xen management channel */
>                 scmi_shm_1: sram@47ff1000 {
>                     compatible = "arm,scmi-shmem";
>                     reg = <0x0 0x47ff1000 0x0 0x1000>;
>                 };
> 
>                 scmi_shm_2: sram@47ff2000 {
>                     compatible = "arm,scmi-shmem";
>                     reg = <0x0 0x47ff2000 0x0 0x1000>;
>                 };
> 
>                 scmi_shm_3: sram@47ff3000 {
>                     compatible = "arm,scmi-shmem";
>                     reg = <0x0 0x47ff3000 0x0 0x1000>;
>                 };
> 
>                 scmi_xen: scmi {
>                     compatible = "arm,scmi-smc";
>                     arm,smc-id = <0x82000003>; /* Xen management smc-id */
>                     #address-cells = <1>;
>                     #size-cells = <0>;
>                     #access-controller-cells = <1>;
>                     shmem = <&scmi_shm_1>; /* Xen management agent shmem */
>                 };
> 
>                 agents {
>                     #address-cells = <1>;
>                     #size-cells = <0>;
> 
>                     scmi_agent_dom0: agent@0 {
>                         compatible = "xen,scmi-agent";
>                         reg = <0>;
>                         arm,smc-id = <0x82000002>;
>                         shmem = <&scmi_shm_0>;
>                     };
> 
>                     scmi_agent_domu: agent@2 {
>                         compatible = "xen,scmi-agent";
>                         reg = <2>;
>                         arm,smc-id = <0x82000004>;
>                         shmem = <&scmi_shm_2>;
>                     };
> 
>                     scmi_agent_domu3: agent@3 {
>                         compatible = "xen,scmi-agent";
>                         reg = <3>;
>                         arm,smc-id = <0x82000005>;
>                         shmem = <&scmi_shm_3>;
>                     };
>                 };
>             };
>         };
>     };
> };
> 
> To discover the secondary ID from firmware, replace only
> scmi_agent_domu: agent@2 with the following node. Omit reg and the unit
> address, but keep the label so the domain phandle still resolves:
> 
> scmi_agent_domu: agent-domu {
>     compatible = "xen,scmi-agent";
>     arm,smc-id = <0x82000004>;
>     shmem = <&scmi_shm_2>;
> };
> 
> Xen always discovers its own management agent ID. For secondary agents
> without reg, send BASE_DISCOVER_AGENT on the channel described by that
> node's arm,smc-id and shmem. Validate the response before inserting the
> channel, rejecting invalid IDs, duplicates and clashes with the management
> agent. Supplying reg skips mapping and probing that secondary channel.
> Discovery failure aborts initialization rather than guessing an ID from
> the node name, phandle or SMC function ID.
> 
> Dom0 selects an enabled secondary agent using xen,dom0-sci-agent in the
> xen,sci node, as shown above. An absent property disables SCMI for Dom0;
> an invalid reference warns and disables it. When enabled, Xen copies the
> host /firmware/scmi description to Dom0 unmodified. Its doorbell and
> shared memory must match the selected agent's channel.
> 
> A dom0less guest selects an agent with xen,sci-agent in its xen,domain
> node. Add this domain configuration to /chosen, alongside the Xen SCMI
> configuration above:
> 
> / {
>     chosen {
>         domU1 {
>             compatible = "xen,domain";
>             xen,sci_type = "scmi_smc_multiagent";
>             xen,sci-agent = <&scmi_agent_domu>;
>             /* Other domain and boot-module properties go here. */
>         };
>     };
> };
> 
> Both selectors contain phandles to agent nodes, not numeric agent IDs.
> SCI initialization completes discovery before boot-domain construction.
> The optional SCI get_agent_id callback, dispatched by sci_get_agent_id(),
> resolves either phandle to the configured or discovered ID saved with the
> channel. It does not issue another discovery request. Existing channel
> acquisition enforces exclusive ownership; invalid dom0less references
> fail domain construction.
> 
> Toolstack-created guests continue to select a numeric agent_id through
> arm_sci, for example:
> 
>     arm_sci = "type=scmi_smc_multiagent,agent_id=2"
>     iomem = [ "47ff2,1@22001" ]
> 
> The guest's partial DT must describe the corresponding doorbell and guest
> shared-memory address. Dom0less guests map the same channel through
> xen,reg in their partial DT.
> 
> Use Xen's management SCMI node as an access-controller provider. Devices
> reference scmi_xen, which declares #access-controller-cells = <1>:
> 
>     &i2c1 {
>         access-controllers = <&scmi_xen 0>;
>     };
> 
> Dom0 and dom0less device assignment paths invoke sci_assign_dt_device(). For
> toolstack-created domains, include all passed-through SCMI-managed devices
> in xl.cfg's dtdev list, including devices without IOMMU protection.
> 
> Keep Xen's shared-memory descriptions under xen_scmi_config and leave the
> host OSPM node and /firmware/scmi unchanged. These descriptions do not
> reserve RAM. If buffers occupy system RAM, the platform must reserve the
> whole firmware-owned range separately in /reserved-memory before Xen
> boots. SRAM outside system RAM does not need a RAM reservation.
> 
> Factor out the SCMI protocol definitions and shared-memory transport,
> record the feature in MAINTAINERS and SUPPORT.md, and document the
> pre-existing scmi-smc-passthrough command-line option. Full host and guest
> configuration examples are in the binding and hypervisor guide.
> 
> [0] https://developer.arm.com/documentation/den0056
> [1] https://web.git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/tree/Documentation/devicetree/bindings/firmware/arm,scmi.yaml
> [2] https://web.git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/tree/Documentation/devicetree/bindings/access-controllers/access-controllers.yaml
> 
> Signed-off-by: Grygorii Strashko <grygorii_strashko@epam.com>
> Signed-off-by: Oleksii Moisieiev <oleksii_moisieiev@epam.com>
> ---
> 
> Changes in v17:
> - free the channel when the SMC itself fails after the message was put
>   into shared memory, so later calls do not fail with -EBUSY
> - check that an access-controllers entry for the SCMI node has exactly
>   one cell before using it
> - reject secondary agents sharing a doorbell or shared memory with the
>   management channel or another agent, checked before discovery sends an
>   SMC on that channel, and document it in the binding
> - print an error naming the node when a secondary agent ID is out of range
> - keep accepting agent ID 0 and explain why next to the check and in the
>   binding: SCMI reserves it for the platform, but the TF-A scmi-msg
>   server numbers agents by channel from 0 and gives ID 0 to an OSPM
>   channel, e.g. the Dom0 channel on R-Car Gen4
> - revoke the hardware domain's access to a guest channel's shared memory
>   when the guest is destroyed, only if Xen granted it
> - make scmi_domain_sanitise_config() static
> - never fail scmi_relinquish_resources(): warn on any reset error,
>   including a missing management channel, as domain_kill() would
>   otherwise retry forever, and update the binding text
> - implement the new deassign_dt_device callback, which denies access with
>   BASE_SET_DEVICE_PERMISSIONS, so SCI can revoke a grant when a DT device
>   is deassigned or the IOMMU part of its assignment fails
> - add the missing newline to the device assignment error message
> - Volodymyr's R-b for v16 not added, as the changes above need review


Also here there are a few minor issues:

- sci_domain_sanitise_config() should refuse the multi-agent type when
  no mediator is registered
- scmi_probe() should return -EEXIST for a second management node
- agent name print with %.*s must be NUL terminated
- minor in-code comment and commit message improvements

I made the changes directly, if you are OK with it I can commit the
whole series.

---
xen/arm: scmi: introduce SCI SCMI SMC multi-agent driver

From: Oleksii Moisieiev <Oleksii_Moisieiev@epam.com>

Add an SCI mediator for Arm EL3 firmware, such as Trusted Firmware-A
(TF-A), that provides a separate SCMI SMC shared-memory channel for each
agent. Xen keeps a trusted management agent and assigns secondary agents
exclusively to domains, as shown below.

  +-----------------------------------------+
  |                                         |
  | EL3 TF-A SCMI                           |
  +-------+--+-------+--+-------+--+-------++
  |shmem1 |  |shmem0 |  |shmem2 |  |shmemX |
  +-----+-+  +---+---+  +--+----+  +---+---+
smc-id1 |        |         |           |
agent1  |        |         |           |
  +-----v--------+---------+-----------+----+
  |              |         |           |    |
  |              |   Xen   |           |    |
  +--------------+---------+-----------+----+
         smc-id0 |  smc-id2|    smc-idX|
         agent0  |  agent2 |    agentX |
                 |         |           |
            +----v---+  +--v-----+  +--v-----+
            |        |  |        |  |        |
            | Dom0   |  | Dom1   |  | DomX   |
            |        |  |        |  |        |
            |        |  |        |  |        |
            +--------+  +--------+  +--------+

Each channel consists of an arm,smc-id doorbell and a shared-memory buffer
whose address and nonzero size are Xen page aligned. Xen maps shared
memory as Device memory. Guests exchange messages directly through their
assigned buffer; Xen checks the SMC function ID before forwarding the
call synchronously to EL3.

Require BASE_SET_DEVICE_PERMISSIONS support. Query its availability using
Base PROTOCOL_MESSAGE_ATTRIBUTES before registering the mediator and fail
initialization if the command is unavailable. Firmware must enforce the
permissions configured by Xen and prevent untrusted agents from changing
other agents' permissions.

Keep BASE_RESET_AGENT_CONFIGURATION optional. Request an agent reset
through the management channel when relinquishing a domain's resources.
Warn if reset fails, explaining that device state and permissions may
persist and agent reuse may be unsafe. Teardown continues on any reset
error, so a failing reset cannot make domain destruction fail forever.

Bind only to the arm,scmi-smc management node inside a xen,sci-compatible
node beneath /chosen. Other SCMI nodes, including the host /firmware/scmi,
are ignored by the mediator. Describe secondary agents as xen,scmi-agent
children of its agents node, which has #address-cells = <1> and
#size-cells = <0>; domains reference the agent nodes by phandle. At least
one enabled secondary agent is required. Only one management node is
supported; a second one is rejected without touching the first.

The optional single-cell reg property specifies an agent ID in 0..254.
ID 0 is accepted: SCMI reserves it for the platform, but the TF-A
scmi-msg server numbers agents by channel from 0 and gives ID 0 to an
OSPM channel, such as the one used by Dom0. Each agent's doorbell and
shared memory must differ from those of the management channel and of
the other agents.
Use a matching hexadecimal unit address for an explicit ID and retain a
node label for domain phandle references. For example:

/ {
    #address-cells = <2>;
    #size-cells = <2>;

    scmi_shm_0: sram@47ff0000 {
        compatible = "arm,scmi-shmem";
        reg = <0x0 0x47ff0000 0x0 0x1000>;
    };

    firmware {
        scmi: scmi {
            compatible = "arm,scmi-smc";
            arm,smc-id = <0x82000002>; /* Host OSPM agent smc-id */
            #address-cells = <1>;
            #size-cells = <0>;
            shmem = <&scmi_shm_0>; /* Host OSPM agent shmem */
        };
    };

    chosen {
        #address-cells = <2>;
        #size-cells = <2>;
        ranges;

        xen {
            #address-cells = <2>;
            #size-cells = <2>;
            ranges;

            xen_scmi_config {
                compatible = "xen,sci";
                #address-cells = <2>;
                #size-cells = <2>;
                ranges;
                xen,dom0-sci-agent = <&scmi_agent_dom0>;

                /* Xen management channel */
                scmi_shm_1: sram@47ff1000 {
                    compatible = "arm,scmi-shmem";
                    reg = <0x0 0x47ff1000 0x0 0x1000>;
                };

                scmi_shm_2: sram@47ff2000 {
                    compatible = "arm,scmi-shmem";
                    reg = <0x0 0x47ff2000 0x0 0x1000>;
                };

                scmi_shm_3: sram@47ff3000 {
                    compatible = "arm,scmi-shmem";
                    reg = <0x0 0x47ff3000 0x0 0x1000>;
                };

                scmi_xen: scmi {
                    compatible = "arm,scmi-smc";
                    arm,smc-id = <0x82000003>; /* Xen management smc-id */
                    #address-cells = <1>;
                    #size-cells = <0>;
                    #access-controller-cells = <1>;
                    shmem = <&scmi_shm_1>; /* Xen management agent shmem */
                };

                agents {
                    #address-cells = <1>;
                    #size-cells = <0>;

                    scmi_agent_dom0: agent@0 {
                        compatible = "xen,scmi-agent";
                        reg = <0>;
                        arm,smc-id = <0x82000002>;
                        shmem = <&scmi_shm_0>;
                    };

                    scmi_agent_domu: agent@2 {
                        compatible = "xen,scmi-agent";
                        reg = <2>;
                        arm,smc-id = <0x82000004>;
                        shmem = <&scmi_shm_2>;
                    };

                    scmi_agent_domu3: agent@3 {
                        compatible = "xen,scmi-agent";
                        reg = <3>;
                        arm,smc-id = <0x82000005>;
                        shmem = <&scmi_shm_3>;
                    };
                };
            };
        };
    };
};

To discover the secondary ID from firmware, replace only
scmi_agent_domu: agent@2 with the following node. Omit reg and the unit
address, but keep the label so the domain phandle still resolves:

scmi_agent_domu: agent-domu {
    compatible = "xen,scmi-agent";
    arm,smc-id = <0x82000004>;
    shmem = <&scmi_shm_2>;
};

Xen always discovers its own management agent ID. For secondary agents
without reg, send BASE_DISCOVER_AGENT on the channel described by that
node's arm,smc-id and shmem. Validate the response before inserting the
channel, rejecting invalid IDs, duplicates and clashes with the management
agent. Supplying reg skips mapping and probing that secondary channel.
Discovery failure aborts initialization rather than guessing an ID from
the node name, phandle or SMC function ID.

Dom0 selects an enabled secondary agent using xen,dom0-sci-agent in the
xen,sci node, as shown above. An absent property disables SCMI for Dom0;
an invalid reference warns and disables it. When enabled, Xen copies the
host /firmware/scmi description to Dom0 unmodified. Its doorbell and
shared memory must match the selected agent's channel.

A dom0less guest selects an agent with xen,sci-agent in its xen,domain
node. Add this domain configuration to /chosen, alongside the Xen SCMI
configuration above:

/ {
    chosen {
        domU1 {
            compatible = "xen,domain";
            xen,sci_type = "scmi_smc_multiagent";
            xen,sci-agent = <&scmi_agent_domu>;
            /* Other domain and boot-module properties go here. */
        };
    };
};

Both selectors contain phandles to agent nodes, not numeric agent IDs.
SCI initialization completes discovery before boot-domain construction.
The optional SCI get_agent_id callback, dispatched by sci_get_agent_id(),
resolves either phandle to the configured or discovered ID saved with the
channel. It does not issue another discovery request. Existing channel
acquisition enforces exclusive ownership; invalid dom0less references
fail domain construction.

Toolstack-created guests continue to select a numeric agent_id through
arm_sci, for example:

    arm_sci = "type=scmi_smc_multiagent,agent_id=2"
    iomem = [ "47ff2,1@22001" ]

The guest's partial DT must describe the corresponding doorbell and guest
shared-memory address. Dom0less guests map the same channel through
xen,reg in their partial DT.

Use Xen's management SCMI node as an access-controller provider. Devices
reference scmi_xen, which declares #access-controller-cells = <1>:

    &i2c1 {
        access-controllers = <&scmi_xen 0>;
    };

Dom0 and dom0less device assignment paths invoke sci_assign_dt_device(). For
toolstack-created domains, include all passed-through SCMI-managed devices
in xl.cfg's dtdev list, including devices without IOMMU protection.

Keep Xen's shared-memory descriptions under xen_scmi_config and leave the
host OSPM node and /firmware/scmi unchanged. These descriptions do not
reserve RAM. If buffers occupy system RAM, the platform must reserve the
whole firmware-owned range separately in /reserved-memory before Xen
boots. SRAM outside system RAM does not need a RAM reservation.

Refuse to create a domain requesting the multi-agent type when the
mediator is not initialized, instead of creating it without SCMI.

Factor out the SCMI protocol definitions and shared-memory transport,
and record the feature in MAINTAINERS and SUPPORT.md. Full host and guest
configuration examples are in the binding and hypervisor guide.

[0] https://developer.arm.com/documentation/den0056
[1] https://web.git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/tree/Documentation/devicetree/bindings/firmware/arm,scmi.yaml
[2] https://web.git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/tree/Documentation/devicetree/bindings/access-controllers/access-controllers.yaml

Signed-off-by: Grygorii Strashko <grygorii_strashko@epam.com>
Signed-off-by: Oleksii Moisieiev <oleksii_moisieiev@epam.com>
[stefano: refuse multi-agent domains without a mediator, reject a second
 management node, bound the agent name print, fix comments and commit
 message]
Signed-off-by: Stefano Stabellini <stefano.stabellini@amd.com>
Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>
Link: https://lore.kernel.org/r/da058dbdf2b76d38c189b0c6f000adf03893a89d.1796919361.git.oleksii_moisieiev@epam.com
---
 MAINTAINERS                                 |   1 +
 SUPPORT.md                                  |  11 +
 docs/misc/arm/device-tree/booting.txt       | 219 +++++
 xen/arch/arm/dom0less-build.c               |  17 +
 xen/arch/arm/domain_build.c                 |  40 +
 xen/arch/arm/firmware/Kconfig               |  12 +
 xen/arch/arm/firmware/Makefile              |   1 +
 xen/arch/arm/firmware/sci.c                 |  16 +-
 xen/arch/arm/firmware/scmi-proto.h          | 184 ++++
 xen/arch/arm/firmware/scmi-shmem.c          | 129 +++
 xen/arch/arm/firmware/scmi-shmem.h          |  45 +
 xen/arch/arm/firmware/scmi-smc-multiagent.c | 985 ++++++++++++++++++++
 xen/arch/arm/include/asm/firmware/sci.h     |  17 +
 xen/include/public/arch-arm.h               |   5 +-
 14 files changed, 1680 insertions(+), 2 deletions(-)
 create mode 100644 xen/arch/arm/firmware/scmi-proto.h
 create mode 100644 xen/arch/arm/firmware/scmi-shmem.c
 create mode 100644 xen/arch/arm/firmware/scmi-shmem.h
 create mode 100644 xen/arch/arm/firmware/scmi-smc-multiagent.c

diff --git a/MAINTAINERS b/MAINTAINERS
index 1def82242c38..8ba0b0e3371c 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -546,6 +546,7 @@ SCI MEDIATORS
 R:	Oleksii Moisieiev <oleksii_moisieiev@epam.com>
 S:	Supported
 F:	xen/arch/arm/firmware/sci.c
+F:	xen/arch/arm/firmware/scmi-*.[ch]
 F:	xen/arch/arm/include/asm/firmware/sci.h
 
 SEABIOS UPSTREAM
diff --git a/SUPPORT.md b/SUPPORT.md
index ae2dbecac3bf..b090533912fa 100644
--- a/SUPPORT.md
+++ b/SUPPORT.md
@@ -972,6 +972,17 @@ by hwdom. Some platforms use SCMI for access to system-level resources.
 
     Status: Supported
 
+### Arm: SCMI SMC multi-agent support
+
+Enable support for the multi-agent configuration of the EL3 Firmware, which
+allows Xen to provide an SCMI interface to the Domains.
+Xen manages access permissions to the HW resources and provides an SCMI interface
+to the Domains. Each Domain is represented as a separate Agent, which can
+communicate with EL3 Firmware using a dedicated shared memory region, and
+notifications are passed through by Xen.
+
+    Status, ARM64: Tech Preview
+
 ### ARM: Guest PSCI support
 
 Emulated PSCI interface exposed to guests. We support all mandatory
diff --git a/docs/misc/arm/device-tree/booting.txt b/docs/misc/arm/device-tree/booting.txt
index 10f4326b405a..48e8800d1ea9 100644
--- a/docs/misc/arm/device-tree/booting.txt
+++ b/docs/misc/arm/device-tree/booting.txt
@@ -336,6 +336,21 @@ with the following properties:
     Should be used together with scmi-smc-passthrough Xen command line
     option.
 
+    - "scmi_smc_multiagent"
+
+    Enables ARM SCMI SMC multi-agent support for the guest by enabling SCMI over
+    SMC calls forwarding from domain to the EL3 firmware (like ARM
+    Trusted Firmware-A) with a multi SCMI OSPM agent support.
+    Select the guest's SCMI agent with the "xen,sci-agent" phandle property.
+
+- xen,sci-agent
+
+    A single phandle to an enabled xen,scmi-agent node in the registered
+    controller's agents child node. Required when xen,sci_type is
+    "scmi_smc_multiagent". Xen uses the referenced agent's configured or
+    discovered ID. Each agent can be assigned to only one domain. Missing,
+    malformed or invalid references cause domain construction to fail.
+
 - v8r_el1_msa
 
     A string property specifying whether, on Armv8-R systems at EL1, a domain
@@ -852,3 +867,207 @@ The automatically allocated static shared memory will get mapped at
 0x80000000 in DomU1 guest physical address space, and at 0x90000000 in DomU2
 guest physical address space. DomU1 is explicitly defined as the owner domain,
 and DomU2 is the borrower domain.
+
+SCMI SMC multi-agent support
+============================
+
+To enable SCMI SMC multi-agent support (CONFIG_SCMI_SMC_MA), provide the
+Xen-specific agent configuration in the host DT, matching the channels
+provided by the EL3 firmware. The configuration must be in a node compatible
+with "xen,sci" beneath "/chosen" (for example
+"/chosen/xen/xen_scmi_config/scmi"). The
+Xen SCMI mediator will bind only to the "arm,scmi-smc" node that is a child of
+this "xen,sci" node; any other "arm,scmi-smc" nodes (for example under
+"/firmware") are ignored to avoid stealing the host's SCMI OSPM instance.
+
+- agents
+
+    Required child node of xen,sci. Describes the secondary SCMI
+    agents available for assignment to domains. Set #address-cells = <1>
+    and #size-cells = <0> in this node. At least one enabled child with
+    compatible = "xen,scmi-agent" is required. Each such child has:
+
+    - reg: Optional single-cell SCMI agent ID in the range
+      0..254. When absent, Xen discovers the ID using BASE_DISCOVER_AGENT
+      on that channel. A malformed property is rejected. With an explicit
+      ID, use a matching hexadecimal unit address, for example
+      scmi_agent_domu: agent@2 { reg = <2>; ... }. Without reg, use a node
+      name without a unit address, for example scmi_agent_domu: agent-domu.
+      Use the label scmi_agent_domu for phandle references in either case.
+    - arm,smc-id: Required SMC function ID for this agent's doorbell.
+    - shmem: Required single phandle to an arm,scmi-shmem node. Its address
+      and nonzero size must be Xen page aligned.
+
+    Agent IDs must be unique, including IDs returned by discovery, and must
+    not identify Xen's management agent. ID 0 is accepted, as firmware such
+    as TF-A numbers agents from 0 and may assign it to the Dom0 channel. The
+    doorbell and shared memory of each agent must differ from those of the
+    management channel and of the other agents. Children marked disabled are
+    ignored.
+    The management arm,scmi-smc node remains a sibling of agents, directly
+    under xen,sci.
+
+- xen,dom0-sci-agent
+
+    Optional single phandle in the xen,sci node, selecting an enabled
+    xen,scmi-agent child of agents for Dom0. When omitted or invalid, SCMI
+    stays disabled for Dom0; invalid references produce a warning.
+    The selected agent's arm,smc-id and shared-memory region must match the
+    host /firmware/scmi channel passed to Dom0.
+
+Place the SCMI-specific shared-memory nodes inside xen_scmi_config, while the
+platform's existing /firmware/scmi and its shared-memory node stay unchanged.
+Shared-memory nodes describe channel locations; they do not reserve RAM.
+If the channel buffers occupy system RAM, the platform DT must reserve the
+whole firmware-owned range in /reserved-memory before Xen boots. One
+reservation may cover several channels, including channels not listed in
+this configuration. SRAM outside system RAM does not require a RAM
+reservation. Moving the channel nodes into /reserved-memory is not required.
+
+BASE_SET_DEVICE_PERMISSIONS is required. Xen checks its availability using
+PROTOCOL_MESSAGE_ATTRIBUTES on the management channel before registering
+the mediator. Initialization fails if the command is unavailable.
+BASE_RESET_AGENT_CONFIGURATION is optional; if it is unsupported or fails,
+domain teardown continues with a warning that device state and permissions
+may persist. Reusing the agent then requires platform-specific care.
+
+As an example:
+
+/ {
+    #address-cells = <2>;
+    #size-cells = <2>;
+
+    scmi_shm_0: sram@47ff0000 {
+        compatible = "arm,scmi-shmem";
+        reg = <0x0 0x47ff0000 0x0 0x1000>;
+    };
+
+    firmware {
+        scmi: scmi {
+            compatible = "arm,scmi-smc";
+            arm,smc-id = <0x82000002>;
+            #address-cells = <1>;
+            #size-cells = <0>;
+            shmem = <&scmi_shm_0>;
+        };
+    };
+
+    chosen {
+        #address-cells = <2>;
+        #size-cells = <2>;
+        ranges;
+
+        xen {
+            #address-cells = <2>;
+            #size-cells = <2>;
+            ranges;
+
+            xen_scmi_config {
+                compatible = "xen,sci";
+                #address-cells = <2>;
+                #size-cells = <2>;
+                ranges;
+                xen,dom0-sci-agent = <&scmi_agent_dom0>;
+
+                /* Xen management channel */
+                scmi_shm_1: sram@47ff1000 {
+                    compatible = "arm,scmi-shmem";
+                    reg = <0x0 0x47ff1000 0x0 0x1000>;
+                };
+
+                scmi_shm_2: sram@47ff2000 {
+                    compatible = "arm,scmi-shmem";
+                    reg = <0x0 0x47ff2000 0x0 0x1000>;
+                };
+
+                scmi_shm_3: sram@47ff3000 {
+                    compatible = "arm,scmi-shmem";
+                    reg = <0x0 0x47ff3000 0x0 0x1000>;
+                };
+
+                scmi_xen: scmi {
+                    compatible = "arm,scmi-smc"; /* Xen management agent func_id */
+                    arm,smc-id = <0x82000003>;
+                    #address-cells = <1>;
+                    #size-cells = <0>;
+                    #access-controller-cells = <1>;
+                    shmem = <&scmi_shm_1>; /* Xen management agent shmem */
+                };
+
+                agents {
+                    #address-cells = <1>;
+                    #size-cells = <0>;
+
+                    scmi_agent_dom0: agent@0 {
+                        compatible = "xen,scmi-agent";
+                        reg = <0>;
+                        arm,smc-id = <0x82000002>;
+                        shmem = <&scmi_shm_0>;
+                    };
+
+                    scmi_agent_domu: agent@2 {
+                        compatible = "xen,scmi-agent";
+                        reg = <2>;
+                        arm,smc-id = <0x82000004>;
+                        shmem = <&scmi_shm_2>;
+                    };
+
+                    scmi_agent_domu3: agent@3 {
+                        compatible = "xen,scmi-agent";
+                        reg = <3>;
+                        arm,smc-id = <0x82000005>;
+                        shmem = <&scmi_shm_3>;
+                    };
+                };
+            };
+        };
+    };
+};
+
+This keeps the host OSPM channel (SMC 0x82000002, shmem 0x47ff0000) separate
+from Xen's privileged management channel (SMC 0x82000003, shmem 0x47ff1000).
+The xen,sci subtree is omitted from Dom0's device tree.
+
+To discover a secondary agent ID, omit reg and the unit address from its
+node. Keep its label so references remain valid. For example, replace only
+scmi_agent_domu: agent@2 above with:
+
+scmi_agent_domu: agent-domu {
+    compatible = "xen,scmi-agent";
+    arm,smc-id = <0x82000004>;
+    shmem = <&scmi_shm_2>;
+};
+
+BASE_DISCOVER_AGENT is required on secondary channels only when
+reg is omitted. Xen always uses it to discover its management
+agent ID. Providing
+reg avoids mapping and probing the secondary channel during
+initialization. Domain phandles work with both explicit and discovered IDs.
+
+The xen,dom0-sci-agent and xen,sci-agent values identify nodes, not agent
+IDs. When the referenced node has no reg, Xen sends BASE_DISCOVER_AGENT
+on that node's arm,smc-id/shmem channel during mediator initialization.
+The returned ID is saved with the channel and used by either selector
+during domain construction. A discovery error fails initialization;
+neither the node name nor the phandle value is used as an agent ID.
+
+Dom0less example (multi-agent)
+-------------------------------
+
+Use the same Xen SCMI configuration as above. Remove xen,dom0-sci-agent
+if Dom0 does not use SCMI. Add xen,sci_type and xen,sci-agent to the
+predefined guest's node under /chosen:
+
+chosen {
+    domU1 {
+        compatible = "xen,domain";
+        xen,sci_type = "scmi_smc_multiagent";
+        xen,sci-agent = <&scmi_agent_domu>;
+        /* Additional domain properties (memory, cpus, kernels, etc.) */
+    };
+};
+
+The guest's partial DT and shared-memory mapping must use the SMC function
+ID and shared-memory channel associated with scmi_agent_domu in the agents
+node. Toolstack-created guests still select a numeric ID using arm_sci in
+xl.cfg; they do not reference host DT phandles.
diff --git a/xen/arch/arm/dom0less-build.c b/xen/arch/arm/dom0less-build.c
index 7bbb2eafb6bd..8c0adb9eadb7 100644
--- a/xen/arch/arm/dom0less-build.c
+++ b/xen/arch/arm/dom0less-build.c
@@ -293,6 +293,23 @@ static int __init domu_dt_sci_parse(struct dt_device_node *node,
 
         d_cfg->arch.arm_sci_type = XEN_DOMCTL_CONFIG_ARM_SCI_SCMI_SMC;
     }
+    else if ( !strcmp(sci_type, "scmi_smc_multiagent") )
+    {
+        uint8_t agent_id;
+
+        if ( !IS_ENABLED(CONFIG_SCMI_SMC_MA) )
+        {
+            printk(XENLOG_ERR "xen,sci_type=scmi_smc_multiagent requested, but CONFIG_SCMI_SMC_MA not set\n");
+            return -EINVAL;
+        }
+
+        ret = sci_get_agent_id(node, "xen,sci-agent", &agent_id);
+        if ( ret )
+            return ret;
+
+        d_cfg->arch.arm_sci_type = XEN_DOMCTL_CONFIG_ARM_SCI_SCMI_SMC_MA;
+        d_cfg->arch.arm_sci_agent_id = agent_id;
+    }
     else
     {
         printk(XENLOG_ERR "xen,sci_type in not valid (%s) for domain %s\n",
diff --git a/xen/arch/arm/domain_build.c b/xen/arch/arm/domain_build.c
index 57473507fa62..0c46a1b4d865 100644
--- a/xen/arch/arm/domain_build.c
+++ b/xen/arch/arm/domain_build.c
@@ -88,6 +88,36 @@ int __init parse_arch_dom0_param(const char *s, const char *e)
     return -EINVAL;
 }
 
+#ifdef CONFIG_SCMI_SMC_MA
+/* SCMI agent ID for Dom0 resolved from a phandle in the xen,sci node. */
+#define SCMI_AGENT_ID_INVALID UINT8_MAX
+
+static uint8_t __init get_dom0_scmi_agent_id(void)
+{
+    const struct dt_device_node *config_node;
+    uint8_t agent_id;
+    int ret;
+
+    config_node = dt_find_compatible_node(NULL, NULL, "xen,sci");
+    if ( !config_node )
+        return SCMI_AGENT_ID_INVALID;
+
+    if ( !dt_find_property(config_node, "xen,dom0-sci-agent", NULL) )
+        return SCMI_AGENT_ID_INVALID;
+
+    ret = sci_get_agent_id(config_node, "xen,dom0-sci-agent", &agent_id);
+    if ( ret )
+    {
+        printk(XENLOG_WARNING
+               "Invalid xen,dom0-sci-agent (%d), SCMI disabled for Dom0\n",
+               ret);
+        return SCMI_AGENT_ID_INVALID;
+    }
+
+    return agent_id;
+}
+#endif /* CONFIG_SCMI_SMC_MA */
+
 /* Override macros from asm/page.h to make them work with mfn_t */
 #undef virt_to_mfn
 #define virt_to_mfn(va) _mfn(__virt_to_mfn(va))
@@ -1524,6 +1554,7 @@ static int __init handle_node(struct domain *d, struct kernel_info *kinfo,
         DT_MATCH_TYPE("memory"),
         /* The memory mapped timer is not supported by Xen. */
         DT_MATCH_COMPATIBLE("arm,armv7-timer-mem"),
+        DT_MATCH_COMPATIBLE("xen,sci"),
         { /* sentinel */ },
     };
     static const struct dt_device_match timer_matches[] __initconst =
@@ -2023,6 +2054,15 @@ void __init create_dom0(void)
     dom0_cfg.arch.tee_type = tee_get_type();
     dom0_cfg.max_vcpus = dom0_max_vcpus();
 
+#ifdef CONFIG_SCMI_SMC_MA
+    /* Resolve the Dom0 agent phandle provided in the xen,sci node. */
+    dom0_cfg.arch.arm_sci_agent_id = get_dom0_scmi_agent_id();
+    dom0_cfg.arch.arm_sci_type = (dom0_cfg.arch.arm_sci_agent_id !=
+                                  SCMI_AGENT_ID_INVALID) ?
+                                 XEN_DOMCTL_CONFIG_ARM_SCI_SCMI_SMC_MA :
+                                 XEN_DOMCTL_CONFIG_ARM_SCI_NONE;
+#endif
+
     if ( iommu_enabled )
         dom0_cfg.flags |= XEN_DOMCTL_CDF_iommu;
 
diff --git a/xen/arch/arm/firmware/Kconfig b/xen/arch/arm/firmware/Kconfig
index 5c5f0880c4ca..3e756bf58a16 100644
--- a/xen/arch/arm/firmware/Kconfig
+++ b/xen/arch/arm/firmware/Kconfig
@@ -29,6 +29,18 @@ config SCMI_SMC
 	  driver domain.
 	  Use with EL3 firmware which supports only single SCMI OSPM agent.
 
+config SCMI_SMC_MA
+	bool "Enable ARM SCMI SMC multi-agent driver"
+	depends on ARM_64
+	select ARM_SCI
+	help
+	  Enables SCMI SMC multi-agent in XEN to pass SCMI requests from Domains
+	  to EL3 firmware (TF-A) which supports multi-agent feature.
+	  This feature allows to enable SCMI per Domain using unique SCMI agent_id,
+	  so Domain is identified by EL3 firmware as an SCMI Agent and can access
+	  allowed platform resources through dedicated SMC Shared memory based
+	  transport.
+
 endchoice
 
 endmenu
diff --git a/xen/arch/arm/firmware/Makefile b/xen/arch/arm/firmware/Makefile
index 71bdefc24afb..37927e690e98 100644
--- a/xen/arch/arm/firmware/Makefile
+++ b/xen/arch/arm/firmware/Makefile
@@ -1,2 +1,3 @@
 obj-$(CONFIG_ARM_SCI) += sci.o
 obj-$(CONFIG_SCMI_SMC) += scmi-smc.o
+obj-$(CONFIG_SCMI_SMC_MA) += scmi-shmem.o scmi-smc-multiagent.o
diff --git a/xen/arch/arm/firmware/sci.c b/xen/arch/arm/firmware/sci.c
index 85a4983ed5a0..c8d65076ebda 100644
--- a/xen/arch/arm/firmware/sci.c
+++ b/xen/arch/arm/firmware/sci.c
@@ -33,6 +33,18 @@ int sci_register(const struct sci_mediator_ops *ops)
     return 0;
 };
 
+int __init sci_get_agent_id(const struct dt_device_node *node,
+                            const char *property, uint8_t *agent_id)
+{
+    if ( !cur_mediator )
+        return -ENODEV;
+
+    if ( !cur_mediator->get_agent_id )
+        return -EOPNOTSUPP;
+
+    return cur_mediator->get_agent_id(node, property, agent_id);
+}
+
 bool sci_handle_call(struct cpu_user_regs *regs)
 {
     if ( unlikely(!cur_mediator) )
@@ -51,8 +63,10 @@ int sci_domain_init(struct domain *d, struct xen_domctl_createdomain *config)
 
 int sci_domain_sanitise_config(const struct xen_domctl_createdomain *config)
 {
+    /* Do not create a multi-agent domain silently without SCMI. */
     if ( !cur_mediator )
-        return 0;
+        return config->arch.arm_sci_type ==
+               XEN_DOMCTL_CONFIG_ARM_SCI_SCMI_SMC_MA ? -EINVAL : 0;
 
     if ( !cur_mediator->domain_sanitise_config )
         return 0;
diff --git a/xen/arch/arm/firmware/scmi-proto.h b/xen/arch/arm/firmware/scmi-proto.h
new file mode 100644
index 000000000000..1e35d76e03c7
--- /dev/null
+++ b/xen/arch/arm/firmware/scmi-proto.h
@@ -0,0 +1,184 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Arm System Control and Management Interface definitions
+ * Version 3.0 (DEN0056C)
+ *
+ * Copyright (c) 2025 EPAM Systems
+ */
+
+#ifndef ARM_FIRMWARE_SCMI_PROTO_H_
+#define ARM_FIRMWARE_SCMI_PROTO_H_
+
+#include <xen/stdint.h>
+
+#define SCMI_SHORT_NAME_MAX_SIZE 16
+
+/* SCMI status codes. See section 4.1.4 */
+#define SCMI_SUCCESS              0
+#define SCMI_NOT_SUPPORTED      (-1)
+#define SCMI_INVALID_PARAMETERS (-2)
+#define SCMI_DENIED             (-3)
+#define SCMI_NOT_FOUND          (-4)
+#define SCMI_OUT_OF_RANGE       (-5)
+#define SCMI_BUSY               (-6)
+#define SCMI_COMMS_ERROR        (-7)
+#define SCMI_GENERIC_ERROR      (-8)
+#define SCMI_HARDWARE_ERROR     (-9)
+#define SCMI_PROTOCOL_ERROR     (-10)
+
+/* Protocol IDs */
+#define SCMI_BASE_PROTOCOL 0x10
+
+/* Base protocol message IDs */
+#define SCMI_BASE_PROTOCOL_VERSION            0x0
+#define SCMI_BASE_PROTOCOL_ATTIBUTES          0x1
+#define SCMI_BASE_PROTOCOL_MESSAGE_ATTRIBUTES 0x2
+#define SCMI_BASE_DISCOVER_AGENT              0x7
+#define SCMI_BASE_SET_DEVICE_PERMISSIONS      0x9
+#define SCMI_BASE_RESET_AGENT_CONFIGURATION   0xB
+
+typedef struct scmi_msg_header {
+    uint8_t id;
+    uint8_t type;
+    uint8_t protocol;
+    uint32_t status;
+} scmi_msg_header_t;
+
+/* Table 2 Message header format */
+#define SCMI_HDR_ID    GENMASK(7, 0)
+#define SCMI_HDR_TYPE  GENMASK(9, 8)
+#define SCMI_HDR_PROTO GENMASK(17, 10)
+
+#define SCMI_FIELD_GET(_mask, _reg)                                            \
+    ((typeof(_mask))(((_reg) & (_mask)) >> (ffs64(_mask) - 1)))
+#define SCMI_FIELD_PREP(_mask, _val)                                           \
+    (((typeof(_mask))(_val) << (ffs64(_mask) - 1)) & (_mask))
+
+static inline uint32_t pack_scmi_header(scmi_msg_header_t *hdr)
+{
+    return SCMI_FIELD_PREP(SCMI_HDR_ID, hdr->id) |
+           SCMI_FIELD_PREP(SCMI_HDR_TYPE, hdr->type) |
+           SCMI_FIELD_PREP(SCMI_HDR_PROTO, hdr->protocol);
+}
+
+static inline void unpack_scmi_header(uint32_t msg_hdr, scmi_msg_header_t *hdr)
+{
+    hdr->id = SCMI_FIELD_GET(SCMI_HDR_ID, msg_hdr);
+    hdr->type = SCMI_FIELD_GET(SCMI_HDR_TYPE, msg_hdr);
+    hdr->protocol = SCMI_FIELD_GET(SCMI_HDR_PROTO, msg_hdr);
+}
+
+static inline int scmi_to_xen_errno(int scmi_status)
+{
+    if ( scmi_status == SCMI_SUCCESS )
+        return 0;
+
+    switch ( scmi_status )
+    {
+    case SCMI_NOT_SUPPORTED:
+        return -EOPNOTSUPP;
+    case SCMI_INVALID_PARAMETERS:
+        return -EINVAL;
+    case SCMI_DENIED:
+        return -EACCES;
+    case SCMI_NOT_FOUND:
+        return -ENOENT;
+    case SCMI_OUT_OF_RANGE:
+        return -ERANGE;
+    case SCMI_BUSY:
+        return -EBUSY;
+    case SCMI_COMMS_ERROR:
+        return -ENOTCONN;
+    case SCMI_GENERIC_ERROR:
+        return -EIO;
+    case SCMI_HARDWARE_ERROR:
+        return -ENXIO;
+    case SCMI_PROTOCOL_ERROR:
+        return -EBADMSG;
+    default:
+        return -EINVAL;
+    }
+}
+
+/* PROTOCOL_VERSION */
+#define SCMI_VERSION_MINOR GENMASK(15, 0)
+#define SCMI_VERSION_MAJOR GENMASK(31, 16)
+
+struct scmi_msg_prot_version_p2a {
+    uint32_t version;
+} __packed;
+
+/* PROTOCOL_MESSAGE_ATTRIBUTES */
+struct scmi_msg_prot_message_attributes_a2p {
+    uint32_t message_id;
+} __packed;
+
+struct scmi_msg_prot_message_attributes_p2a {
+    uint32_t attributes;
+} __packed;
+
+/* BASE PROTOCOL_ATTRIBUTES */
+#define SCMI_BASE_ATTR_NUM_PROTO GENMASK(7, 0)
+#define SCMI_BASE_ATTR_NUM_AGENT GENMASK(15, 8)
+
+/*
+ * DEN0056E, sections 4.2.2.3 and 4.2.2.9: the agent count N occupies
+ * attributes[15:8], and agent IDs are sequential from 1 through N.
+ * Platform ID 0 is separate from that count. Thus N = 255 allows 256
+ * identifiers (0..255), not an ID of 256, so domain configuration can use
+ * uint8_t. Protocol and channel fields use uint32_t, also accommodating
+ * the 0xffffffff self-discovery input, which is not an ordinary agent ID.
+ */
+#define SCMI_MAX_AGENT_ID UINT8_MAX
+
+struct scmi_msg_base_attributes_p2a {
+    uint32_t attributes;
+} __packed;
+
+/*
+ * BASE_DISCOVER_AGENT
+ */
+#define SCMI_BASE_AGENT_ID_OWN 0xFFFFFFFF
+
+struct scmi_msg_base_discover_agent_a2p {
+    uint32_t agent_id;
+} __packed;
+
+struct scmi_msg_base_discover_agent_p2a {
+    uint32_t agent_id;
+    char name[SCMI_SHORT_NAME_MAX_SIZE];
+} __packed;
+
+/*
+ * BASE_SET_DEVICE_PERMISSIONS
+ */
+#define SCMI_BASE_DEVICE_ACCESS_ALLOW           BIT(0, UL)
+#define SCMI_BASE_DEVICE_ACCESS_DENY            0
+
+struct scmi_msg_base_set_device_permissions_a2p {
+    uint32_t agent_id;
+    uint32_t device_id;
+    uint32_t flags;
+} __packed;
+
+/*
+ * BASE_RESET_AGENT_CONFIGURATION
+ */
+#define SCMI_BASE_AGENT_PERMISSIONS_RESET       BIT(0, UL)
+
+struct scmi_msg_base_reset_agent_cfg_a2p {
+    uint32_t agent_id;
+    uint32_t flags;
+} __packed;
+
+#endif /* ARM_FIRMWARE_SCMI_PROTO_H_ */
+
+/*
+ * Local variables:
+ * mode: C
+ * c-file-style: "BSD"
+ * c-basic-offset: 4
+ * tab-width: 4
+ * indent-tabs-mode: nil
+ * End:
+ */
diff --git a/xen/arch/arm/firmware/scmi-shmem.c b/xen/arch/arm/firmware/scmi-shmem.c
new file mode 100644
index 000000000000..1e4a34dab6ca
--- /dev/null
+++ b/xen/arch/arm/firmware/scmi-shmem.c
@@ -0,0 +1,129 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * SMC shmem transport implementation used by
+ * SCI SCMI multi-agent driver.
+ *
+ * Oleksii Moisieiev <oleksii_moisieiev@epam.com>
+ * Copyright (c) 2025 EPAM Systems
+ */
+
+#include <xen/err.h>
+#include <xen/io.h>
+#include <asm/io.h>
+
+#include "scmi-proto.h"
+#include "scmi-shmem.h"
+
+static inline int
+shmem_channel_status(const struct scmi_shared_mem __iomem *shmem)
+{
+    return (readl(&shmem->channel_status) &
+            SCMI_SHMEM_CHAN_STAT_CHANNEL_FREE) ? 0 : -EBUSY;
+}
+
+int scmi_put_message(struct scmi_shared_mem __iomem *shmem,
+                     scmi_msg_header_t *hdr, void *data, unsigned int len)
+{
+    int ret;
+
+    /* Keep the transport layout naturally aligned for 32-bit I/O accesses. */
+    BUILD_BUG_ON(offsetof(struct scmi_shared_mem, reserved) != 0x00);
+    BUILD_BUG_ON(offsetof(struct scmi_shared_mem, channel_status) != 0x04);
+    BUILD_BUG_ON(offsetof(struct scmi_shared_mem, reserved1) != 0x08);
+    BUILD_BUG_ON(offsetof(struct scmi_shared_mem, flags) != 0x10);
+    BUILD_BUG_ON(offsetof(struct scmi_shared_mem, length) != 0x14);
+    BUILD_BUG_ON(offsetof(struct scmi_shared_mem, msg_header) != 0x18);
+    BUILD_BUG_ON(offsetof(struct scmi_shared_mem, msg_payload) != 0x1c);
+
+    if ( (len + offsetof(struct scmi_shared_mem, msg_payload)) >
+         SCMI_SHMEM_MAPPED_SIZE )
+    {
+        printk(XENLOG_ERR
+               "scmi: Wrong size of the SMC message. Data is invalid\n");
+        return -EINVAL;
+    }
+
+    ret = shmem_channel_status(shmem);
+    if ( ret )
+        return ret;
+
+    /* All control fields use Device memory, which preserves write order. */
+    writel_relaxed(0x0, &shmem->channel_status);
+    /* Writing 0x0 right now, but "shmem"_FLAG_INTR_ENABLED can be set */
+    writel_relaxed(0x0, &shmem->flags);
+    writel_relaxed(sizeof(shmem->msg_header) + len, &shmem->length);
+    writel_relaxed(pack_scmi_header(hdr), &shmem->msg_header);
+
+    if ( len > 0 && data )
+        memcpy_toio(shmem->msg_payload, data, len);
+
+    return 0;
+}
+
+int scmi_get_message(const struct scmi_shared_mem __iomem *shmem,
+                     scmi_msg_header_t *hdr, void *data, unsigned int len)
+{
+    int recv_len;
+    int ret;
+    /*
+     * First word of msg_payload carries the returned status; exclude it from
+     * recv_len so only the protocol payload is copied back to the caller.
+     */
+    int pad = sizeof(hdr->status);
+
+    if ( len >= SCMI_SHMEM_MAPPED_SIZE -
+         offsetof(struct scmi_shared_mem, msg_payload) )
+    {
+        printk(XENLOG_ERR
+               "scmi: Wrong size of the input SMC message\n");
+        return -EINVAL;
+    }
+
+    ret = shmem_channel_status(shmem);
+    if ( ret )
+        return ret;
+
+    recv_len = readl(&shmem->length) - sizeof(shmem->msg_header);
+
+    if ( recv_len < 0 )
+    {
+        printk(XENLOG_ERR
+               "scmi: Wrong size of the SMC message. Data may be invalid\n");
+        return -EINVAL;
+    }
+
+    unpack_scmi_header(readl(&shmem->msg_header), hdr);
+
+    hdr->status = readl(&shmem->msg_payload);
+    recv_len = recv_len > pad ? recv_len - pad : 0;
+
+    ret = scmi_to_xen_errno(hdr->status);
+    if ( ret )
+    {
+        printk(XENLOG_DEBUG "scmi: Error received: %d\n", ret);
+        return ret;
+    }
+
+    if ( recv_len > len )
+    {
+        printk(XENLOG_ERR
+               "scmi: Not enough buffer for message %d, expecting %d\n",
+               recv_len, len);
+        return -EINVAL;
+    }
+
+    if ( recv_len > 0 )
+        memcpy_fromio(data, shmem->msg_payload + pad, recv_len);
+
+    return 0;
+}
+
+/*
+ * Local variables:
+ * mode: C
+ * c-file-style: "BSD"
+ * c-basic-offset: 4
+ * tab-width: 4
+ * indent-tabs-mode: nil
+ * End:
+ */
diff --git a/xen/arch/arm/firmware/scmi-shmem.h b/xen/arch/arm/firmware/scmi-shmem.h
new file mode 100644
index 000000000000..2577e9c661a0
--- /dev/null
+++ b/xen/arch/arm/firmware/scmi-shmem.h
@@ -0,0 +1,45 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Arm System Control and Management Interface definitions
+ * Version 3.0 (DEN0056C)
+ * Shared Memory based Transport
+ *
+ * Copyright (c) 2024 EPAM Systems
+ */
+
+#ifndef ARM_FIRMWARE_SCMI_SHMEM_H_
+#define ARM_FIRMWARE_SCMI_SHMEM_H_
+
+#include <xen/stdint.h>
+
+#define SCMI_SHMEM_CHAN_STAT_CHANNEL_FREE  BIT(0, UL)
+#define SCMI_SHMEM_CHAN_STAT_CHANNEL_ERROR BIT(1, UL)
+
+struct scmi_shared_mem {
+    uint32_t reserved;
+    uint32_t channel_status;
+    uint32_t reserved1[2];
+    uint32_t flags;
+    uint32_t length;
+    uint32_t msg_header;
+    uint8_t msg_payload[];
+};
+
+#define SCMI_SHMEM_MAPPED_SIZE PAGE_SIZE
+
+int scmi_put_message(struct scmi_shared_mem __iomem *shmem,
+                     scmi_msg_header_t *hdr, void *data, unsigned int len);
+
+int scmi_get_message(const struct scmi_shared_mem __iomem *shmem,
+                     scmi_msg_header_t *hdr, void *data, unsigned int len);
+#endif /* ARM_FIRMWARE_SCMI_SHMEM_H_ */
+
+/*
+ * Local variables:
+ * mode: C
+ * c-file-style: "BSD"
+ * c-basic-offset: 4
+ * tab-width: 4
+ * indent-tabs-mode: nil
+ * End:
+ */
diff --git a/xen/arch/arm/firmware/scmi-smc-multiagent.c b/xen/arch/arm/firmware/scmi-smc-multiagent.c
new file mode 100644
index 000000000000..244d20072b90
--- /dev/null
+++ b/xen/arch/arm/firmware/scmi-smc-multiagent.c
@@ -0,0 +1,985 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * SCI SCMI multi-agent driver, using SMC shmem as transport.
+ *
+ * Oleksii Moisieiev <oleksii_moisieiev@epam.com>
+ * Copyright (c) 2025 EPAM Systems
+ */
+
+#include <xen/acpi.h>
+
+#include <xen/device_tree.h>
+#include <xen/init.h>
+#include <xen/iocap.h>
+#include <xen/err.h>
+#include <xen/libfdt/libfdt.h>
+#include <xen/string.h>
+#include <xen/param.h>
+#include <xen/sched.h>
+#include <xen/vmap.h>
+
+#include <asm/firmware/sci.h>
+#include <asm/io.h>
+#include <asm/smccc.h>
+
+#include "scmi-proto.h"
+#include "scmi-shmem.h"
+
+struct scmi_channel {
+    uint32_t agent_id;
+    uint32_t func_id;
+    domid_t domain_id;
+    paddr_t paddr;
+    struct scmi_shared_mem __iomem *shmem;
+    const struct dt_device_node *node;
+    /* Set if domain_init granted the hardware domain access to the shmem. */
+    bool hwdom_access;
+    spinlock_t lock;
+    struct list_head list;
+};
+
+struct scmi_data {
+    struct list_head channel_list;
+    spinlock_t channel_list_lock;
+    uint32_t func_id;
+    bool initialized;
+    uint32_t shmem_phandle;
+    uint32_t hyp_channel_agent_id;
+    struct dt_device_node *dt_dev;
+};
+
+static struct scmi_data scmi_data;
+
+static bool scmi_is_under_xen_sci(const struct dt_device_node *node)
+{
+    const struct dt_device_node *p;
+
+    for ( p = node->parent; p; p = p->parent )
+        if ( dt_device_is_compatible(p, "xen,sci") )
+            return true;
+
+    return false;
+}
+
+static int send_smc_message(struct scmi_channel *chan_info,
+                            scmi_msg_header_t *hdr, void *data, int len)
+{
+    struct arm_smccc_res resp;
+    int ret;
+
+    ret = scmi_put_message(chan_info->shmem, hdr, data, len);
+    if ( ret )
+        return ret;
+
+    resp = arm_smccc_1_1_smc(chan_info->func_id, 0, 0, 0, 0, 0, 0, 0);
+
+    if ( resp.a0 )
+    {
+        /* The firmware did not take the message, so free the channel. */
+        writel_relaxed(SCMI_SHMEM_CHAN_STAT_CHANNEL_FREE,
+                       &chan_info->shmem->channel_status);
+
+        if ( resp.a0 == (unsigned long)ARM_SMCCC_INVALID_PARAMETER )
+            return -EINVAL;
+
+        return -EOPNOTSUPP;
+    }
+
+    return 0;
+}
+
+static int do_smc_xfer(struct scmi_channel *chan_info, scmi_msg_header_t *hdr,
+                       void *tx_data, int tx_size, void *rx_data, int rx_size)
+{
+    int ret = 0;
+
+    ASSERT(chan_info && chan_info->shmem);
+
+    if ( !hdr )
+        return -EINVAL;
+
+    spin_lock(&chan_info->lock);
+
+    printk(XENLOG_DEBUG
+           "scmi: agent_id = %d msg_id = %x type = %d, proto = %x\n",
+           chan_info->agent_id, hdr->id, hdr->type, hdr->protocol);
+
+    ret = send_smc_message(chan_info, hdr, tx_data, tx_size);
+    if ( ret )
+        goto cleanup;
+
+    ret = scmi_get_message(chan_info->shmem, hdr, rx_data, rx_size);
+
+    printk(XENLOG_DEBUG
+           "scmi: get smc response agent_id = %d msg_id = %x "
+           "proto = %x res=%d\n",
+           chan_info->agent_id, hdr->id, hdr->protocol, ret);
+
+cleanup:
+    spin_unlock(&chan_info->lock);
+
+    return ret;
+}
+
+static struct scmi_channel *get_channel_by_id(uint32_t agent_id)
+{
+    struct scmi_channel *curr;
+    bool found = false;
+
+    spin_lock(&scmi_data.channel_list_lock);
+    list_for_each_entry(curr, &scmi_data.channel_list, list)
+    {
+        if ( curr->agent_id == agent_id )
+        {
+            found = true;
+            break;
+        }
+    }
+
+    spin_unlock(&scmi_data.channel_list_lock);
+    if ( found )
+        return curr;
+
+    return NULL;
+}
+
+static struct scmi_channel *acquire_scmi_channel(struct domain *d,
+                                                 uint32_t agent_id)
+{
+    struct scmi_channel *curr;
+    struct scmi_channel *ret = ERR_PTR(-ENOENT);
+
+    spin_lock(&scmi_data.channel_list_lock);
+    list_for_each_entry(curr, &scmi_data.channel_list, list)
+    {
+        if ( curr->agent_id == agent_id )
+        {
+            if ( curr->domain_id != DOMID_INVALID )
+            {
+                ret = ERR_PTR(-EEXIST);
+                break;
+            }
+
+            curr->domain_id = d->domain_id;
+            ret = curr;
+            break;
+        }
+    }
+
+    spin_unlock(&scmi_data.channel_list_lock);
+
+    return ret;
+}
+
+static unsigned long scmi_shmem_first_pfn(const struct scmi_channel *channel)
+{
+    return paddr_to_pfn(channel->paddr);
+}
+
+static unsigned long scmi_shmem_last_pfn(const struct scmi_channel *channel)
+{
+    return paddr_to_pfn(channel->paddr + SCMI_SHMEM_MAPPED_SIZE - 1);
+}
+
+static void relinquish_scmi_channel(struct scmi_channel *channel)
+{
+    ASSERT(channel != NULL);
+
+    spin_lock(&scmi_data.channel_list_lock);
+    channel->domain_id = DOMID_INVALID;
+    spin_unlock(&scmi_data.channel_list_lock);
+}
+
+static int map_channel_memory(struct scmi_channel *channel)
+{
+    ASSERT(channel && channel->paddr);
+    channel->shmem = ioremap_nocache(channel->paddr, SCMI_SHMEM_MAPPED_SIZE);
+    if ( !channel->shmem )
+        return -ENOMEM;
+
+    writel_relaxed(SCMI_SHMEM_CHAN_STAT_CHANNEL_FREE,
+                   &channel->shmem->channel_status);
+    printk(XENLOG_DEBUG "scmi: Got shmem %"PRIpaddr" after vmap %p\n",
+           channel->paddr, channel->shmem);
+
+    return 0;
+}
+
+static void unmap_channel_memory(struct scmi_channel *channel)
+{
+    ASSERT(channel);
+
+    if ( !channel->shmem )
+        return;
+
+    iounmap(channel->shmem);
+    channel->shmem = NULL;
+}
+
+static struct scmi_channel *
+smc_create_channel(uint32_t agent_id, uint32_t func_id, paddr_t addr,
+                    const struct dt_device_node *node)
+{
+    struct scmi_channel *channel, *curr;
+
+    spin_lock(&scmi_data.channel_list_lock);
+
+    /* Check if channel already exists while holding the lock */
+    list_for_each_entry(curr, &scmi_data.channel_list, list)
+    {
+        if ( curr->agent_id == agent_id )
+        {
+            spin_unlock(&scmi_data.channel_list_lock);
+            return ERR_PTR(-EEXIST);
+        }
+    }
+
+    channel = xmalloc(struct scmi_channel);
+    if ( !channel )
+    {
+        spin_unlock(&scmi_data.channel_list_lock);
+        return ERR_PTR(-ENOMEM);
+    }
+
+    spin_lock_init(&channel->lock);
+    channel->agent_id = agent_id;
+    channel->func_id = func_id;
+    channel->domain_id = DOMID_INVALID;
+    channel->shmem = NULL;
+    channel->paddr = addr;
+    channel->node = node;
+    channel->hwdom_access = false;
+    list_add_tail(&channel->list, &scmi_data.channel_list);
+
+    spin_unlock(&scmi_data.channel_list_lock);
+    return channel;
+}
+
+/*
+ * Channels must not share a doorbell or shared memory. Addresses are aligned
+ * to SCMI_SHMEM_MAPPED_SIZE, which is the size Xen maps, so comparing them
+ * is enough.
+ */
+static int __init scmi_check_channel_unique(uint32_t func_id, paddr_t paddr)
+{
+    const struct scmi_channel *curr;
+    int ret = 0;
+
+    spin_lock(&scmi_data.channel_list_lock);
+    list_for_each_entry(curr, &scmi_data.channel_list, list)
+    {
+        if ( curr->func_id == func_id || curr->paddr == paddr )
+        {
+            ret = -EINVAL;
+            break;
+        }
+    }
+    spin_unlock(&scmi_data.channel_list_lock);
+
+    return ret;
+}
+
+static int __init scmi_get_agent_id(const struct dt_device_node *node,
+                                   const char *property, uint8_t *agent_id)
+{
+    const struct dt_device_node *agent;
+    const struct scmi_channel *channel;
+    uint32_t phandle;
+    int ret;
+
+    ret = dt_property_read_variable_u32_array(node, property, &phandle, 1, 1);
+    if ( ret < 0 )
+        return ret;
+
+    if ( !phandle || phandle == UINT32_MAX )
+        return -EINVAL;
+
+    if ( !scmi_data.initialized )
+        return -ENODEV;
+
+    agent = dt_find_node_by_phandle(phandle);
+    if ( !agent )
+        return -EINVAL;
+
+    /* The channel list is immutable after probe; called only during boot. */
+    list_for_each_entry(channel, &scmi_data.channel_list, list)
+    {
+        if ( channel->node == agent && channel->domain_id != DOMID_XEN )
+        {
+            *agent_id = channel->agent_id;
+            return 0;
+        }
+    }
+
+    /* Reject disabled agents and nodes outside the registered agents node. */
+    return -EINVAL;
+}
+
+static void __init free_channel_list(void)
+{
+    struct scmi_channel *curr, *_curr;
+    /*
+     * Called only on the __init error path, before any runtime users exist,
+     * so no other thread is iterating channel_list. Keep the lock for the
+     * whole drain for clarity and to avoid misleading readers about possible
+     * concurrent access.
+     */
+    spin_lock(&scmi_data.channel_list_lock);
+    list_for_each_entry_safe(curr, _curr, &scmi_data.channel_list, list)
+    {
+        list_del(&curr->list);
+        xfree(curr);
+    }
+    spin_unlock(&scmi_data.channel_list_lock);
+}
+
+static int __init
+scmi_dt_read_channel_addr(struct dt_device_node *scmi_node, uint64_t *addr,
+                          uint64_t *size)
+{
+    struct dt_device_node *shmem_node;
+    uint32_t phandle;
+    int ret;
+
+    ret = dt_property_read_variable_u32_array(scmi_node, "shmem", &phandle,
+                                              1, 1);
+    if ( ret < 0 )
+        return ret;
+
+    shmem_node = dt_find_node_by_phandle(phandle);
+    if ( !shmem_node ||
+         !dt_device_is_compatible(shmem_node, "arm,scmi-shmem") )
+        return -EINVAL;
+
+    ret = dt_device_get_address(shmem_node, 0, addr, size);
+    if ( ret )
+        return ret;
+
+    if ( !*size || !IS_ALIGNED(*size, SCMI_SHMEM_MAPPED_SIZE) ||
+         !IS_ALIGNED(*addr, SCMI_SHMEM_MAPPED_SIZE) )
+    {
+        printk(XENLOG_ERR "scmi: invalid shmem range for %s\n",
+               scmi_node->full_name);
+        return -EINVAL;
+    }
+
+    return 0;
+}
+
+/*
+ * Handle Dom0 SCMI specific DT nodes
+ *
+ * Make a decision on copying SCMI specific nodes into Dom0 device tree.
+ * For SCMI multi-agent case:
+ * - shmem nodes and the /firmware/scmi node are copied unmodified if
+ *   SCMI is enabled for Dom0, and skipped otherwise
+ */
+static bool __init scmi_dt_handle_node(struct domain *d,
+                                      struct dt_device_node *node)
+{
+    static const struct dt_device_match shmem_matches[] __initconst = {
+        DT_MATCH_COMPATIBLE("arm,scmi-shmem"),
+        { /* sentinel */ },
+    };
+    static const struct dt_device_match scmi_matches[] __initconst = {
+        DT_MATCH_PATH("/firmware/scmi"),
+        { /* sentinel */ },
+    };
+
+    if ( !scmi_data.initialized )
+        return false;
+
+    /* skip scmi shmem node for dom0 if scmi not enabled */
+    if ( dt_match_node(shmem_matches, node) && !sci_domain_is_enabled(d) )
+    {
+        dt_dprintk("  Skip scmi shmem node\n");
+        return true;
+    }
+
+    /* drop scmi if not enabled */
+    if ( dt_match_node(scmi_matches, node) && !sci_domain_is_enabled(d) )
+    {
+        dt_dprintk("  Skip scmi node\n");
+        return true;
+    }
+
+    return false;
+}
+
+static int scmi_assign_device(uint32_t agent_id, uint32_t device_id,
+                              uint32_t flags)
+{
+    struct scmi_msg_base_set_device_permissions_a2p tx;
+    struct scmi_channel *channel;
+    scmi_msg_header_t hdr;
+
+    channel = get_channel_by_id(scmi_data.hyp_channel_agent_id);
+    if ( !channel )
+        return -EINVAL;
+
+    hdr.id = SCMI_BASE_SET_DEVICE_PERMISSIONS;
+    hdr.type = 0;
+    hdr.protocol = SCMI_BASE_PROTOCOL;
+
+    tx.agent_id = agent_id;
+    tx.device_id = device_id;
+    tx.flags = flags;
+
+    return do_smc_xfer(channel, &hdr, &tx, sizeof(tx), NULL, 0);
+}
+
+/* Allow or deny @d access to the SCMI device of @ac_spec. */
+static int scmi_dt_set_device_access(struct domain *d,
+                                     struct dt_phandle_args *ac_spec,
+                                     uint32_t flags)
+{
+    struct scmi_channel *agent_channel;
+    uint32_t scmi_device_id;
+    int ret;
+
+    if ( !d->arch.sci_data )
+        return 0;
+
+    /* The access-controllers is specified for DT dev, but it's not a SCMI */
+    if ( !scmi_data.dt_dev ||
+         !dt_node_path_is_equal(ac_spec->np, scmi_data.dt_dev->full_name) )
+        return 0;
+
+    if ( ac_spec->args_count != 1 )
+    {
+        printk(XENLOG_ERR
+               "scmi: %pd: expected 1 access-controllers cell, got %u\n",
+               d, ac_spec->args_count);
+        return -EINVAL;
+    }
+
+    scmi_device_id = ac_spec->args[0];
+    agent_channel = d->arch.sci_data;
+
+    spin_lock(&agent_channel->lock);
+
+    ret = scmi_assign_device(agent_channel->agent_id, scmi_device_id, flags);
+    if ( ret )
+    {
+        printk(XENLOG_ERR
+               "scmi: could not %s dev for %pd agent:%d dev_id:%u (%d)\n",
+               flags ? "assign" : "deassign", d, agent_channel->agent_id,
+               scmi_device_id, ret);
+    }
+
+    spin_unlock(&agent_channel->lock);
+    return ret;
+}
+
+static int scmi_dt_assign_device(struct domain *d,
+                                 struct dt_phandle_args *ac_spec)
+{
+    return scmi_dt_set_device_access(d, ac_spec,
+                                     SCMI_BASE_DEVICE_ACCESS_ALLOW);
+}
+
+static int scmi_dt_deassign_device(struct domain *d,
+                                   struct dt_phandle_args *ac_spec)
+{
+    return scmi_dt_set_device_access(d, ac_spec, SCMI_BASE_DEVICE_ACCESS_DENY);
+}
+
+static int collect_agent_id(struct scmi_channel *agent_channel)
+{
+    int ret;
+    scmi_msg_header_t hdr;
+    struct scmi_msg_base_discover_agent_p2a da_rx;
+    struct scmi_msg_base_discover_agent_a2p da_tx;
+
+    ret = map_channel_memory(agent_channel);
+    if ( ret )
+        return ret;
+
+    hdr.id = SCMI_BASE_DISCOVER_AGENT;
+    hdr.type = 0;
+    hdr.protocol = SCMI_BASE_PROTOCOL;
+
+    da_tx.agent_id = agent_channel->agent_id;
+
+    ret = do_smc_xfer(agent_channel, &hdr, &da_tx, sizeof(da_tx),
+                      &da_rx, sizeof(da_rx));
+    if ( agent_channel->domain_id != DOMID_XEN )
+        unmap_channel_memory(agent_channel);
+    if ( ret )
+        return ret;
+
+    if ( da_rx.agent_id > SCMI_MAX_AGENT_ID )
+        return -EINVAL;
+
+    printk(XENLOG_DEBUG "id=0x%x name=%.*s\n", da_rx.agent_id,
+           (int)sizeof(da_rx.name), da_rx.name);
+    agent_channel->agent_id = da_rx.agent_id;
+    return 0;
+}
+
+static int __init collect_agents(struct dt_device_node *scmi_node)
+{
+    struct dt_device_node *agents, *node;
+    unsigned int count = 0;
+
+    /* Use the configuration containing this management channel. */
+    for ( agents = scmi_node->parent; agents; agents = agents->parent )
+        if ( dt_device_is_compatible(agents, "xen,sci") )
+            break;
+
+    ASSERT(agents);
+
+    dt_for_each_child_node(agents, node)
+        if ( dt_node_name_is_equal(node, "agents") )
+            break;
+
+    if ( !node )
+    {
+        printk(XENLOG_ERR "scmi: missing agents node\n");
+        return -EINVAL;
+    }
+    agents = node;
+
+    if ( dt_child_n_addr_cells(agents) != 1 ||
+         dt_child_n_size_cells(agents) != 0 )
+        return -EINVAL;
+
+    dt_for_each_child_node(agents, node)
+    {
+        struct scmi_channel agent = {
+            .agent_id = SCMI_BASE_AGENT_ID_OWN,
+            .domain_id = DOMID_INVALID,
+        };
+        struct scmi_channel *channel;
+        bool discover;
+        uint32_t len;
+        uint64_t addr, size;
+        int ret;
+
+        if ( !dt_device_is_compatible(node, "xen,scmi-agent") ||
+             !dt_device_is_available(node) )
+            continue;
+
+        discover = !dt_find_property(node, "reg", &len);
+        if ( !discover )
+        {
+            if ( len != sizeof(uint32_t) ||
+                 !dt_property_read_u32(node, "reg", &agent.agent_id) )
+                return -EINVAL;
+        }
+
+        if ( !dt_property_read_u32(node, "arm,smc-id", &agent.func_id) )
+            return -EINVAL;
+
+        ret = scmi_dt_read_channel_addr(node, &addr, &size);
+        if ( ret )
+            return ret;
+        agent.paddr = addr;
+
+        /* Check before discovery, which writes the shmem and sends an SMC. */
+        ret = scmi_check_channel_unique(agent.func_id, agent.paddr);
+        if ( ret )
+        {
+            printk(XENLOG_ERR "scmi: %s shares its doorbell or shmem\n",
+                   node->full_name);
+            return ret;
+        }
+
+        if ( discover )
+        {
+            /* Resolve the ID before inserting it into the channel list. */
+            spin_lock_init(&agent.lock);
+            ret = collect_agent_id(&agent);
+            if ( ret )
+                return ret;
+        }
+
+        /*
+         * UINT8_MAX is reserved as invalid in guest configuration. ID 0 is
+         * accepted: SCMI reserves it for the platform, but the TF-A scmi-msg
+         * server numbers agents by channel from 0 and gives ID 0 to an OSPM
+         * channel, such as the one used by Dom0.
+         */
+        if ( agent.agent_id >= UINT8_MAX )
+        {
+            printk(XENLOG_ERR "scmi: invalid agent ID %u for %s\n",
+                   agent.agent_id, node->full_name);
+            return -EINVAL;
+        }
+
+        channel = smc_create_channel(agent.agent_id, agent.func_id,
+                                     agent.paddr, node);
+        if ( IS_ERR(channel) )
+        {
+            printk(XENLOG_ERR "scmi: Could not create channel for %s: %ld\n",
+                   node->full_name, PTR_ERR(channel));
+            return PTR_ERR(channel);
+        }
+
+        count++;
+        printk(XENLOG_DEBUG "scmi: Agent %u SMC %X addr %"PRIpaddr"\n",
+               channel->agent_id, channel->func_id, channel->paddr);
+    }
+
+    return count ? 0 : -EINVAL;
+}
+
+static int scmi_domain_init(struct domain *d,
+                            struct xen_domctl_createdomain *config)
+{
+    struct scmi_channel *channel;
+    int ret;
+
+    if ( !scmi_data.initialized )
+        return 0;
+
+    /*
+     * SCMI support is configured via:
+     * - For dom0: xen,dom0-sci-agent phandle under the xen,sci node
+     * - For dom0less: xen,sci-agent phandle in the domain node
+     * The config->arch.arm_sci_type and config->arch.arm_sci_agent_id
+     * are already set by domain_build.c or dom0less-build.c
+     */
+
+    if ( config->arch.arm_sci_type == XEN_DOMCTL_CONFIG_ARM_SCI_NONE )
+        return 0;
+
+    channel = acquire_scmi_channel(d, config->arch.arm_sci_agent_id);
+    if ( IS_ERR(channel) )
+    {
+        printk(XENLOG_ERR
+               "scmi: Failed to acquire SCMI channel for agent_id %u: %ld\n",
+               config->arch.arm_sci_agent_id, PTR_ERR(channel));
+        return PTR_ERR(channel);
+    }
+
+    printk(XENLOG_INFO
+           "scmi: Acquire channel id = 0x%x, domain = %pd "
+           "paddr = 0x%"PRIpaddr"\n",
+           channel->agent_id, d, channel->paddr);
+
+    /*
+     * Dom0 (if present) needs to have an access to the guest memory range
+     * to satisfy iomem_access_permitted() check in XEN_DOMCTL_iomem_permission
+     * domctl. Only access granted here is revoked on domain destruction.
+     */
+    if ( hardware_domain && !is_hardware_domain(d) &&
+         !iomem_access_permitted(hardware_domain, scmi_shmem_first_pfn(channel),
+                                 scmi_shmem_last_pfn(channel)) )
+    {
+        ret = iomem_permit_access(hardware_domain,
+                                  scmi_shmem_first_pfn(channel),
+                                  scmi_shmem_last_pfn(channel));
+        if ( ret )
+            goto error;
+
+        channel->hwdom_access = true;
+    }
+
+    d->arch.sci_data = channel;
+    d->arch.sci_enabled = true;
+
+    return 0;
+
+error:
+    relinquish_scmi_channel(channel);
+    return ret;
+}
+
+static int scmi_domain_sanitise_config(
+    const struct xen_domctl_createdomain *config)
+{
+    if ( config->arch.arm_sci_type != XEN_DOMCTL_CONFIG_ARM_SCI_NONE &&
+         config->arch.arm_sci_type != XEN_DOMCTL_CONFIG_ARM_SCI_SCMI_SMC_MA )
+    {
+        dprintk(XENLOG_INFO, "scmi: Unsupported ARM_SCI type\n");
+        return -EINVAL;
+    }
+
+    return 0;
+}
+
+static int scmi_relinquish_resources(struct domain *d)
+{
+    int ret;
+    struct scmi_channel *channel, *agent_channel;
+    scmi_msg_header_t hdr;
+    struct scmi_msg_base_reset_agent_cfg_a2p tx;
+
+    if ( !d->arch.sci_data )
+        return 0;
+
+    agent_channel = d->arch.sci_data;
+
+    spin_lock(&agent_channel->lock);
+    tx.agent_id = agent_channel->agent_id;
+    spin_unlock(&agent_channel->lock);
+
+    ret = -ENOENT;
+    channel = get_channel_by_id(scmi_data.hyp_channel_agent_id);
+    if ( channel )
+    {
+        hdr.id = SCMI_BASE_RESET_AGENT_CONFIGURATION;
+        hdr.type = 0;
+        hdr.protocol = SCMI_BASE_PROTOCOL;
+
+        tx.flags = SCMI_BASE_AGENT_PERMISSIONS_RESET;
+
+        ret = do_smc_xfer(channel, &hdr, &tx, sizeof(tx), NULL, 0);
+    }
+
+    /*
+     * Do not fail: domain_kill() would retry and hit the same error on
+     * every attempt, so the domain could never be destroyed.
+     */
+    if ( ret )
+        printk(XENLOG_WARNING
+               "scmi: WARNING: cannot reset agent %u for %pd (%d).\n"
+               XENLOG_WARNING
+               "scmi: Devices may remain active and agent permissions may "
+               "persist; reusing this agent may be unsafe.\n",
+               agent_channel->agent_id, d, ret);
+
+    return 0;
+}
+
+static void scmi_domain_destroy(struct domain *d)
+{
+    struct scmi_channel *channel;
+
+    if ( !d->arch.sci_data )
+        return;
+
+    channel = d->arch.sci_data;
+    spin_lock(&channel->lock);
+
+    if ( channel->hwdom_access )
+    {
+        int ret = -ENODEV;
+
+        if ( hardware_domain )
+            ret = iomem_deny_access(hardware_domain,
+                                    scmi_shmem_first_pfn(channel),
+                                    scmi_shmem_last_pfn(channel));
+        if ( ret )
+            printk(XENLOG_WARNING
+                   "scmi: cannot revoke hwdom access to %pd shmem (%d)\n",
+                   d, ret);
+
+        channel->hwdom_access = false;
+    }
+
+    relinquish_scmi_channel(channel);
+    printk(XENLOG_DEBUG "scmi: Free %pd\n", d);
+
+    d->arch.sci_data = NULL;
+    d->arch.sci_enabled = false;
+
+    spin_unlock(&channel->lock);
+}
+
+static bool scmi_handle_call(struct cpu_user_regs *regs)
+{
+    uint32_t fid = (uint32_t)get_user_reg(regs, 0);
+    struct scmi_channel *agent_channel;
+    struct domain *d = current->domain;
+    bool res = false;
+
+    if ( (!sci_domain_is_enabled(d)) || (!d->arch.sci_data) )
+        return false;
+
+    agent_channel = d->arch.sci_data;
+    spin_lock(&agent_channel->lock);
+
+    if ( agent_channel->func_id != fid )
+    {
+        res = false;
+        goto unlock;
+    }
+
+    arm_smccc_guest_smc(regs);
+    res = true;
+unlock:
+    spin_unlock(&agent_channel->lock);
+
+    return res;
+}
+
+static const struct sci_mediator_ops scmi_ops = {
+    .domain_init = scmi_domain_init,
+    .domain_destroy = scmi_domain_destroy,
+    .relinquish_resources = scmi_relinquish_resources,
+    .handle_call = scmi_handle_call,
+    .dom0_dt_handle_node = scmi_dt_handle_node,
+    .domain_sanitise_config = scmi_domain_sanitise_config,
+    .assign_dt_device = scmi_dt_assign_device,
+    .deassign_dt_device = scmi_dt_deassign_device,
+    .get_agent_id = scmi_get_agent_id,
+};
+
+static int __init scmi_check_smccc_ver(void)
+{
+    if ( smccc_ver < ARM_SMCCC_VERSION_1_1 )
+    {
+        printk(XENLOG_WARNING
+               "scmi: No SMCCC 1.1 support, SCMI calls forwarding disabled\n");
+        return -ENOSYS;
+    }
+
+    return 0;
+}
+
+static int __init scmi_dt_hyp_channel_read(struct dt_device_node *scmi_node,
+                                           struct scmi_data *scmi_data,
+                                           uint64_t *addr)
+{
+    uint64_t size;
+
+    if ( !dt_property_read_u32(scmi_node, "arm,smc-id", &scmi_data->func_id) )
+    {
+        printk(XENLOG_ERR "scmi: unable to read smc-id from DT\n");
+        return -ENOENT;
+    }
+
+    return scmi_dt_read_channel_addr(scmi_node, addr, &size);
+}
+
+static int __init scmi_check_device_permissions(struct scmi_channel *channel)
+{
+    scmi_msg_header_t hdr = {
+        .id = SCMI_BASE_PROTOCOL_MESSAGE_ATTRIBUTES,
+        .protocol = SCMI_BASE_PROTOCOL,
+    };
+    struct scmi_msg_prot_message_attributes_a2p tx = {
+        .message_id = SCMI_BASE_SET_DEVICE_PERMISSIONS,
+    };
+    struct scmi_msg_prot_message_attributes_p2a rx;
+    int ret;
+
+    ret = do_smc_xfer(channel, &hdr, &tx, sizeof(tx), &rx, sizeof(rx));
+    if ( ret )
+        printk(XENLOG_ERR
+               "scmi: BASE_SET_DEVICE_PERMISSIONS is required for multi-agent "
+               "support (%d)\n", ret);
+
+    return ret;
+}
+
+static __init int scmi_probe(struct dt_device_node *scmi_node, const void *data)
+{
+    uint64_t addr;
+    int ret;
+    struct scmi_channel *channel;
+    unsigned int n_agents;
+    scmi_msg_header_t hdr;
+    struct scmi_msg_base_attributes_p2a rx;
+
+    ASSERT(scmi_node != NULL);
+
+    /*
+     * Only bind to the SCMI node provided by Xen under the xen,sci node
+     * (e.g. /chosen/xen/xen_scmi_config/scmi). This avoids binding to firmware
+     * SCMI nodes that belong to the host OSPM and keeps the mediator scoped to
+     * Xen-provided configuration only.
+     */
+    if ( !scmi_is_under_xen_sci(scmi_node) )
+        return -ENODEV;
+
+    /* Only one management channel: do not clobber the registered one. */
+    if ( scmi_data.initialized )
+        return -EEXIST;
+
+    if ( !acpi_disabled )
+    {
+        printk(XENLOG_WARNING "scmi: is not supported when using ACPI\n");
+        return -EINVAL;
+    }
+
+    ret = scmi_check_smccc_ver();
+    if ( ret )
+        return ret;
+
+    ret = scmi_dt_hyp_channel_read(scmi_node, &scmi_data, &addr);
+    if ( ret )
+        return ret;
+
+    INIT_LIST_HEAD(&scmi_data.channel_list);
+    spin_lock_init(&scmi_data.channel_list_lock);
+
+    scmi_data.dt_dev = scmi_node;
+
+    channel = smc_create_channel(SCMI_BASE_AGENT_ID_OWN, scmi_data.func_id,
+                                 addr, scmi_node);
+    if ( IS_ERR(channel) )
+    {
+        ret = PTR_ERR(channel);
+        goto out;
+    }
+
+    /* Mark as Xen management channel before collecting agent ID */
+    channel->domain_id = DOMID_XEN;
+
+    /* Request agent id for Xen management channel */
+    ret = collect_agent_id(channel);
+    if ( ret )
+        goto error;
+
+    /* Save the agent id for Xen management channel */
+    scmi_data.hyp_channel_agent_id = channel->agent_id;
+
+    hdr.id = SCMI_BASE_PROTOCOL_ATTIBUTES;
+    hdr.type = 0;
+    hdr.protocol = SCMI_BASE_PROTOCOL;
+
+    ret = do_smc_xfer(channel, &hdr, NULL, 0, &rx, sizeof(rx));
+    if ( ret )
+        goto error;
+
+    n_agents = SCMI_FIELD_GET(SCMI_BASE_ATTR_NUM_AGENT, rx.attributes);
+    printk(XENLOG_DEBUG "scmi: Got agent count %d\n", n_agents);
+
+    ret = scmi_check_device_permissions(channel);
+    if ( ret )
+        goto error;
+
+    ret = collect_agents(scmi_node);
+    if ( ret )
+        goto error;
+
+    ret = sci_register(&scmi_ops);
+    if ( ret )
+    {
+        printk(XENLOG_ERR "SCMI: mediator already registered (ret = %d)\n",
+               ret);
+        goto error;
+    }
+
+    scmi_data.initialized = true;
+    goto out;
+
+error:
+    unmap_channel_memory(channel);
+    free_channel_list();
+out:
+    return ret;
+}
+
+static const struct dt_device_match scmi_smc_match[] __initconst = {
+    DT_MATCH_COMPATIBLE("arm,scmi-smc"),
+    { /* sentinel */ },
+};
+
+DT_DEVICE_START(scmi_smc_ma, "SCMI SMC MEDIATOR", DEVICE_FIRMWARE)
+        .dt_match = scmi_smc_match,
+        .init = scmi_probe,
+DT_DEVICE_END
+
+/*
+ * Local variables:
+ * mode: C
+ * c-file-style: "BSD"
+ * c-basic-offset: 4
+ * tab-width: 4
+ * indent-tabs-mode: nil
+ * End:
+ */
diff --git a/xen/arch/arm/include/asm/firmware/sci.h b/xen/arch/arm/include/asm/firmware/sci.h
index 51be79720f64..70969a382612 100644
--- a/xen/arch/arm/include/asm/firmware/sci.h
+++ b/xen/arch/arm/include/asm/firmware/sci.h
@@ -81,6 +81,13 @@ struct sci_mediator_ops {
      */
     int (*deassign_dt_device)(struct domain *d,
                               struct dt_phandle_args *ac_spec);
+
+    /*
+     * Resolve a boot-domain agent phandle after mediator initialization.
+     * Called only during boot. Optional.
+     */
+    int (*get_agent_id)(const struct dt_device_node *node,
+                        const char *property, uint8_t *agent_id);
 };
 
 
@@ -97,6 +104,10 @@ static inline bool sci_domain_is_enabled(struct domain *d)
  */
 int sci_register(const struct sci_mediator_ops *ops);
 
+/* Optional boot-time callback; returns the configured or discovered ID. */
+int sci_get_agent_id(const struct dt_device_node *node,
+                     const char *property, uint8_t *agent_id);
+
 /*
  * Initialize SCI functionality for domain if configured.
  *
@@ -174,6 +185,12 @@ void sci_revert_domctl(struct xen_domctl *domctl, struct domain *d);
 
 #include <public/arch-arm.h>
 
+static inline int sci_get_agent_id(const struct dt_device_node *node,
+                                   const char *property, uint8_t *agent_id)
+{
+    return -EOPNOTSUPP;
+}
+
 static inline bool sci_domain_is_enabled(struct domain *d)
 {
     return false;
diff --git a/xen/include/public/arch-arm.h b/xen/include/public/arch-arm.h
index 5d15f572c7a8..61f96d80cb7d 100644
--- a/xen/include/public/arch-arm.h
+++ b/xen/include/public/arch-arm.h
@@ -329,6 +329,7 @@ DEFINE_XEN_GUEST_HANDLE(vcpu_guest_context_t);
 
 #define XEN_DOMCTL_CONFIG_ARM_SCI_NONE      0
 #define XEN_DOMCTL_CONFIG_ARM_SCI_SCMI_SMC  1
+#define XEN_DOMCTL_CONFIG_ARM_SCI_SCMI_SMC_MA  2
 
 #define XEN_DOMCTL_CONFIG_ARM_V8R_EL1_MSA_NONE    0
 #define XEN_DOMCTL_CONFIG_ARM_V8R_EL1_MSA_PMSA    1
@@ -347,7 +348,9 @@ struct xen_arch_domainconfig {
     uint8_t arm_sci_type;
     /* IN */
     uint8_t v8r_el1_msa;
-    uint16_t pad;
+    /* IN */
+    uint8_t arm_sci_agent_id;
+    uint8_t pad;
 };
 #endif /* __XEN__ || __XEN_TOOLS__ */
 
-- 
2.47.3


