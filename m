Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796848465;
	b=08xAne96Cu9IxYaggdSkr04yUxBkmFrLaTa3hfDAXPgTEJ8Yrq5xuUUSh4SLGcnVC9ky
	 Xuhkfo0ZlFAVrM1f+Ku3yC73vnXD8NFF+ZwzJWYUw8v+WBEvMaBMuur2IR47jg+BTimW7
	 uGFzmLidaP1bMOFNxzE5yEVtBuzzEcW8GRqM3bi9AFk5B+0vfssmS7ADVqzt01cGuysux
	 KN26ckkX6CSAq41ydZ8+77SCgdEJhk1sv3q1tp9B+MrrwWS5OK52J26VuxyYPl0//SK0v
	 cCmWQwPboO1Cpkx4k0qB35D9DrpK0fb7T/aAq2wbcIF+z2z4/Ln45SSqtkXeeljNJRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796848465;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=zSWwT3yYgHlaRPRYOgaHKoFf/pC1R//C/CVdLlUcihc=;
	b=5nThYesA8Kved7lWDNO95yVHFJPL6NieBayZ3IfL+prbdCQKcGN+PsdrjgE6OBMxcbtg
	 RDfvxEUenWI2gHEVLsvU/1k0+NM14VGyG5I4jgAxFsmvsMjXclOLkZxfMgDk/YfJHozbf
	 G5tam3J2j+1Vrucx+l+Al6ZO9QjtZFUS6kr15GH72wT54V0xxnGGBFt3ck1VjkTjIB26I
	 9DplDq3pmFvjp7XaQ/Nvsv6lyFBU/AxE2qntzQhKRAHaXXLQL1JjpTCeC4HVjCMBbEfrh
	 DA3Pc6CN2arjaBVmBsmJUQaEP3TlHDw5uLpaVqqbvyi1t3QgUOw9AaAhnIPj7t0rFcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b="cH/VmHow";
	arc=none smtp.remote-ip=209.85.216.99
Received: from mail-pj1-f99.google.com (mail-pj1-f99.google.com [209.85.216.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72897606A31A
	for <linux-doc@vger.kernel.org>; Wed,  9 Dec 2026 20:34:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72897606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=cH/VmHow
Received: by mail-pj1-f99.google.com with SMTP id 98e67ed59e1d1-3b532dfb874so911058a91.3
        for <linux-doc@vger.kernel.org>; Wed, 09 Dec 2026 12:34:24 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796848464; x=1797453264;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=zSWwT3yYgHlaRPRYOgaHKoFf/pC1R//C/CVdLlUcihc=;
        b=OIC5E3ToCZtGFI5az2caqhYoCFfX7JszxYRZLFTkCvaTmSq7PXIQQiNOH3DHoVNnwq
         73Izm5LZ8B4yiDn7xPqgHdTCI1MezRUOdlLXcnYAJ7V5Zi9llCjkHyBoD5BTQF8mcMdT
         ozPbkXQL4mfDt08flCFdLtV6CzaFxiNzDSGyJejGHcwmjYBMfRBzf4zGDMEmF1pJ2Jcl
         ZLp0VVWsCLfEfAM5AokOU2IbodR5B0rWu9qOiCF7aXPQ71TQCEB0wCr4GLra4YLLSXjp
         Vm031KXXcMp0stoj5X1+Y+696uXaCLaG0ghvwNo0+T2LMgjTBXvxe90coZnuffy+Mofi
         mY8g==
X-Forwarded-Encrypted: i=1; AL+hErG1+o1/uXAOgqQ96W4FP0EYPUvPhr9quWPEhERh77bejdDro9Teeg5TOmivZHIlZ7eV1oFjj4ybqYQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHFi27UZLehWMSDouS3Men1oz2nYLTbiZOhqfvY+enhg7hw1H40
	sYLTovCosZqikvYzlgztg33u1y4LXu0rKjduhAw1b0udPgzhGrsYu1834/MY4baSvU85MXwzy8d
	dqdItqteNhl5yCWiWaOJ88KryqoM8RMNttITbmlMJKWAtc4BVfKUjFducDcIxe5JTbY/YId896u
	HYpp+5PanEaelYwUfhoZ9ouxfJMCSle7txd6NPS5TloFX2MO/ISLRPik7oAJ0Hnx0+Hau1mXvaA
	L6jlo4S3X8BkfPoCEzj
X-Gm-Gg: AZFdTZeq0ANEAvjdVk24noHpL0nO3El0paem95QDEOsJgGyZx84Q0nKiTU/p/pgAp9Z
	DLMjt5UpjTurjHxsv6bpdp8jDCQUZoWqTtospw43wfWw85tXGDmuUivI9Blq8C1iywTiyqBHq/1
	GQLut2kqXfb8f2OwbtHtmX3H1ny15xqnjEHkyHCQph7FQAPfbKCJNe4HlPbCXNqMLRATEw+8Wyb
	3iICMtumR6F0VXa7boog10Wte2tiV9jHNqJSYnoFNymZrRhXEQeWcQxmp8d+mSadRufUx3VxVAD
	eGYxziwucm70NzA/8ak7cjRVwUtikMCfiDnQiRteZU3Akv9HBGQXPfNZXgAEZh5gkIv3rqYIdcv
	cYssPZVP3T0SSWLVqobHP7w8dPt1Nyd/WoESW4sJnwl3fPZeQWN1UgvXxBjl+KqnT
X-Received: by 2002:a17:90b:3bcd:b0:3ac:4291:f569 with SMTP id 98e67ed59e1d1-3b86f0fce59mr4819658a91.8.1796848463752;
        Wed, 09 Dec 2026 12:34:23 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com ([144.49.247.127])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b8a0503291sm43254a91.8.2026.12.09.12.34.23
        for <linux-doc@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
        Wed, 09 Dec 2026 12:34:23 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55d2c49c3d9so21535141cf.3
        for <linux-doc@vger.kernel.org>; Wed, 09 Dec 2026 12:34:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796848462; x=1797453262; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zSWwT3yYgHlaRPRYOgaHKoFf/pC1R//C/CVdLlUcihc=;
        b=cH/VmHow5UKACvOvHjrMGSbHxdKxgHlHn46ZbwZn+xZ+gx7i0t+3lTzjStawILNDiE
         cmis7AbNsdS60kwcChIvLjelOMdaV3pdr5k5S6Y9pVyBVxeWeSIEnjmbeUg+mn+Ydrqx
         gl2nXinbwUhunXikbHAtIZMmQp/t+HcbbLSp0=
X-Forwarded-Encrypted: i=1; AL+hErHZK2I9qHhnQKLQQKzfrzqS6l/eaUtqCHTgrqbA81mcz7ja+ssgDev2zd4kfX9FYUzSCIB5MZOa3cg=@vger.kernel.org
X-Received: by 2002:a05:622a:259a:b0:549:df10:f62a with SMTP id d75a77b69052e-55e7da6dac9mr59492091cf.73.1796848462161;
        Wed, 09 Dec 2026 12:34:22 -0800 (PST)
X-Received: by 2002:a05:622a:259a:b0:549:df10:f62a with SMTP id d75a77b69052e-55e7da6dac9mr59491481cf.73.1796848461503;
        Wed, 09 Dec 2026 12:34:21 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e7c90ab2fsm28693041cf.1.2026.12.09.12.34.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:34:20 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <florian.fainelli@broadcom.com>,
	andrew+netdev@lunn.ch,
	andrew@lunn.ch,
	bcm-kernel-feedback-list@broadcom.com,
	bridge@lists.linux.dev,
	conor+dt@kernel.org,
	corbet@lwn.net,
	coreteam@netfilter.org,
	davem@davemloft.net,
	devicetree@vger.kernel.org,
	edumazet@kernel.org,
	fw@strlen.de,
	horms@kernel.org,
	idosch@nvidia.com,
	jonas.gorski@gmail.com,
	krzk+dt@kernel.org,
	kuba@kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	netfilter-devel@vger.kernel.org,
	olteanv@gmail.com,
	pabeni@redhat.com,
	pablo@netfilter.org,
	phil@nwl.cc,
	rafal@milecki.pl,
	razor@blackwall.org,
	rdunlap@infradead.org,
	robh@kernel.org,
	skhan@linuxfoundation.org
Subject: [PATCH net-next v3 0/8] Add Northstar FA TCP/UDP NAT offload with per-flow bridge validation
Date: Wed,  9 Dec 2026 12:34:03 -0800
Message-ID: <20261209203411.1103378-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

Add nftables flowtable offload for the original flow accelerator in
BCM4708/BCM5301X. The eight patches provide bindings, B53/DSA metadata
and exception paths, cached-owner validation, per-flow bridge cache
revalidation, an RCU-safe STP accessor, the bgmac backend, KUnit tests
and a qualification guide.

Support a standalone WAN opposite an untagged LAN bridge with wired
ports and software members such as a PCIe WLAN device. Wired IPv4 TCP
and UDP SNAT/DNAT can use FA; software members keep software forwarding.
Two standalone DSA router ports remain supported. Require distinct
LAN/WAN router MACs, MTU 1500 and one hardware flowtable in the initial
network namespace. Include only physical wired DSA ports in that table.

GMAC2 and switch CPU port 8 (IMP0) carry the inline data path. GMAC0
and switch CPU port 5 (IMP1) carry TCP control, TTL, MTU and ingress
exceptions outside FA. Both protocols require the auxiliary connection.
Shared source-MAC guards force continued tuples arriving on another
physical port through Linux learning. Resource exhaustion preserves
software forwarding. Existing device trees must explicitly opt in.

Changes in v3:
  - Address Rob Herring's review with a complete BCMA GMAC schema,
    referencing common Ethernet and MDIO schemas and rejecting unknown
    properties. Remove the hard-coded unit-address constraint, use
    plain descriptions and add a complete GMAC example.
  - Address Nikolay Aleksandrov's bridge review by removing the global
    FDB netevent and namespace-wide generation. Bridge learning and
    FDB publication/deletion are unchanged; no static key is needed.
  - Reuse the cached bridge-path resolver during flowtable GC and
    admission. Retain validation-only routes for software bridge
    caches, including hardware-capacity fallback owners. An unrelated
    MAC or bridge no longer retires the connection. Add no packet-path
    FDB lookup. Preserve unsupported-path and non-bridge semantics.
  - Recover asynchronously through GC and queued hardware deletion.
    Full OFFLOAD-owner release can take another GC pass. Do not claim
    immediate convergence or zero transient loss during a client move.
  - Split v2 patch 3 into the generic cached-owner API, per-flow bridge
    revalidation, and independent bridge STP accessor preparation.
  - Pair the accessor's READ_ONCE() with WRITE_ONCE() in br_set_state().
    Place the bridge preparation immediately before its new RCU caller.
  - Remove the driver's global FDB-event handler. Per-flow destruction
    retires NAT rows and shared source guards. Keep other topology and
    policy notifications.
  - Add focused GC/reference/ownership tests, update queued hardware
    admission tests and document the new convergence policy. Repeat
    targeted board qualification of the driver and flowtable code.

Changes in v2 (retained features):
  - Support the usual bridged-LAN router layout and software members,
    with shared source guards and ordinary LAN switching preserved.
  - Validate the owner's cached routes and neighbours without creating
    entries; obtain the authoritative reverse peer for ingress guards.
  - Strengthen TCP control, route-policy, next-hop, low-MTU, exception
    guard and notifier lifetime handling. Reject uncertain hardware.
  - Correct the register-window binding and auxiliary CPU-port naming,
    expand tests and document bridge and fallback qualification.
  - The v2 global FDB generation is superseded by the v3 GC approach.

v1: https://lore.kernel.org/all/20261116222519.1416501-1-florian.fainelli@broadcom.com/

Dependencies:
The base-commit and prerequisite-patch-id trailers identify the tested
net-next snapshot and the same five independent fixes supplied with v2:

  net: ethernet: bgmac: validate RX length against the DMA packet capacity
  netfilter: flowtable: do not forward frames not addressed to the host
  netfilter: flowtable: retain offload ownership until deletion completes
  net: dsa: tag_brcm: fix link-local detection with a prepended tag
  net: ethernet: bgmac: update netdev MTU after changing the MAC

Validation of v3:
  - December 9: binding meta-schema, YAML lint/style, both compiled
    examples and 193 validation cases pass. These include all 176
    GMAC nodes from 44 existing Northstar boards and eight malformed
    nodes rejected by the revised schema.
  - The driver and flowtable qualification below ran on December 2
    on BCM953012ER / BCM53012. The only source change since that run
    is the GMAC schema; runtime code, tests and board DTs are identical.
  - ARM W=1 built-in and full module link/modpost, plus targeted objects
    with FA disabled and BRIDGE=n. No new warnings in changed files;
    the full build retains warnings in unrelated existing code.
  - 38/38 combined QEMU KUnit cases. Intermediate generic-only and
    bridge-cache stages pass 3/3 and 6/6 standalone flowtable cases.
  - Classic, software-flowtable and hardware TCP/UDP SNAT/DNAT controls,
    with advancing FA direction counters, raw keys, payload integrity,
    correct checksums and one TTL decrement.
  - 160 unrelated FDB add/delete operations across software and hardware
    controls, both on the active bridge and another bridge. Existing
    owners remain cached; hardware direction counters keep advancing.
  - Continued-tuple movement from a software member to wired ingress
    and back. Measured full owner release was 903 ms in the software
    case and 1440 ms in the hardware-to-software case. Hardware rows
    and source guards retire without global FA invalidation; strict
    delivery checks pass after convergence.
  - Simultaneous wired hardware NAT and software-member NAT, plus
    wrong-ingress source-guard trapping. No payload failures or new
    runtime kernel/FA faults; the board remains untainted.
  - All eight feature patches pass checkpatch.pl --strict without
    suppressions. Mail replay reproduces each intermediate tree and
    the final source, whose only hardware-tested-tree delta is the binding.

A software bridge member was emulated with veth; no actual WLAN radio
was tested. A fresh 24-hour soak of the GC implementation has not run.
The completed v2 soak does not qualify this changed implementation.
BCM4708/BCM53011 hardware, every physical LAN port, FA2/FA+, PPPoE and
maximum throughput remain outside this validation. Register access
still depends on the bootloader's GMAC3 state as documented.

OpenAI Codex assistance covered implementation, tests, documentation,
lab orchestration, changelogs and this unsent submission draft, using
kernel sources, prior work and the supplied review feedback.

Florian Fainelli (8):
  dt-bindings: net: describe the Northstar flow accelerator
  net: dsa: add Broadcom FA metadata and IPv4 exception paths
  net: flow_offload: allow drivers to validate and invalidate cached
    paths
  netfilter: flowtable: revalidate cached bridge destinations during GC
  net: bridge: allow RCU readers of the port STP state
  net: bgmac: add Northstar IPv4 TCP/UDP NAT flowtable offload
  net: add KUnit coverage for FA and flowtable path validation
  docs: net: document Northstar FA setup and NAT qualification

 .../bindings/net/brcm,bcm4708-fa.yaml         |   52 +
 .../bindings/net/brcm,bcm5301x-gmac.yaml      |   55 +
 .../ethernet/broadcom/bcm-ns-fa.rst           |  648 +++++
 .../device_drivers/ethernet/index.rst         |    1 +
 MAINTAINERS                                   |    7 +
 drivers/net/dsa/b53/Kconfig                   |   12 +
 drivers/net/dsa/b53/b53_common.c              |  520 +++-
 drivers/net/dsa/b53/b53_fa_test.c             |  124 +
 drivers/net/dsa/b53/b53_priv.h                |   16 +
 drivers/net/dsa/b53/b53_regs.h                |   39 +
 drivers/net/ethernet/broadcom/.kunitconfig    |   24 +
 drivers/net/ethernet/broadcom/Kconfig         |   39 +
 drivers/net/ethernet/broadcom/Makefile        |    1 +
 .../net/ethernet/broadcom/bcm-ns-fa-test.c    |  795 ++++++
 drivers/net/ethernet/broadcom/bcm-ns-fa.c     | 2209 +++++++++++++++++
 drivers/net/ethernet/broadcom/bcm-ns-fa.h     |   30 +
 drivers/net/ethernet/broadcom/bgmac-bcma.c    |    5 +
 drivers/net/ethernet/broadcom/bgmac.c         |   30 +
 drivers/net/ethernet/broadcom/bgmac.h         |    2 +
 include/linux/dsa/brcm.h                      |   34 +
 include/net/dsa.h                             |    2 +
 include/net/flow_offload.h                    |   14 +
 include/net/netfilter/nf_flow_table.h         |   11 +-
 net/bridge/br_stp.c                           |    9 +-
 net/dsa/Kconfig                               |   23 +
 net/dsa/tag_brcm.c                            |  166 +-
 net/dsa/tag_brcm_test.c                       |  200 ++
 net/netfilter/Kconfig                         |   15 +-
 net/netfilter/nf_flow_table_core.c            |   22 +-
 net/netfilter/nf_flow_table_core_test.c       |  274 ++
 net/netfilter/nf_flow_table_offload.c         |  174 ++
 net/netfilter/nf_flow_table_offload_test.c    |  243 ++
 net/netfilter/nf_flow_table_path.c            |    3 +
 net/netfilter/nft_flow_offload.c              |    6 +-
 34 files changed, 5771 insertions(+), 34 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/net/brcm,bcm4708-fa.yaml
 create mode 100644 Documentation/devicetree/bindings/net/brcm,bcm5301x-gmac.yaml
 create mode 100644 Documentation/networking/device_drivers/ethernet/broadcom/bcm-ns-fa.rst
 create mode 100644 drivers/net/dsa/b53/b53_fa_test.c
 create mode 100644 drivers/net/ethernet/broadcom/.kunitconfig
 create mode 100644 drivers/net/ethernet/broadcom/bcm-ns-fa-test.c
 create mode 100644 drivers/net/ethernet/broadcom/bcm-ns-fa.c
 create mode 100644 drivers/net/ethernet/broadcom/bcm-ns-fa.h
 create mode 100644 net/dsa/tag_brcm_test.c
 create mode 100644 net/netfilter/nf_flow_table_offload_test.c


base-commit: d1f4b7c6b997c29de67ad7178ababac2328cb1b4
prerequisite-patch-id: cc5740b3c0df34f00a185bc49b48af0de0b4f246
prerequisite-patch-id: 4a2aa7a8f7a1670091364bf8856b1286bdd4e371
prerequisite-patch-id: 4dac987af9eb210ace8e99bf06ce4273995692bb
prerequisite-patch-id: d322079467996d4b88d7f928251d11869862b32a
prerequisite-patch-id: bfc2b85226ebd6baac17d44e5909873c908e821c
