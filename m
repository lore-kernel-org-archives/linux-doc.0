Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911481;
	b=UdMHrO6a7mJl1RGNN7PWhaiVEMSFjh/AyW4yVEl0so33tphKj4Euzv/Cq2G5wEUZqIbJ
	 4XYvJQrhF3PQ40DtfmWIEgJukgVusrJ7GXKAzEEV3nJFuFq3PgJyNp42+BmJiEWIfZ1cc
	 UFNSkqRZSvsd+0e+Dk6quyLMNBljg254woEY+4e3jeovAxMmwKzmC/Xc4kkU0qbeSyhy4
	 2J9+oHqDBmBNWYwcVr/UxL8u4oORx6CEwoDlK3vB5/oXtFL3WG97rDBgpeH7jjl9J2rdc
	 P/yeRIS5Hm9lNoEvjmQ1a+ZVvIU0eD8nCO9dWWr6RfOf7U98L1bN1ehW64nZd6WR63g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911481;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=f0r250uEpabZ5Drs87YMHoTnflc/Guo3EHqJOF5mgr0=;
	b=ViRrnWaRpX9xdQxOPsO3pdxF/Lbc+8+wMJ3ueldpBZhHh4S+mdnwIQQiLMyPare85rYr
	 RjtGeqg+ovxf7BJif6Zyg1l1/t3B/ppTN6h+Iqj7eLdoPHnT+UH0CfyUcDbeNVB6uT4aM
	 kbnKzSyGPXA4UTYd3npZBZq2MMiEtEgP92xPMl1TjS2ShazcjN5FMU2uwW9Xd8y7efRhj
	 kUx+roQwbr6U0PPXOXbFxtG8CenwXvloXEr6b8pYfTUc9Qa76z+QvDMc/tU3qPOldkMvg
	 Te3iCSOupEHjsyIQ8LUr/QjYwDP+M9IBOL2+XuCpK+HP/9dUMCMBhjrBGAz1rIAwFSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dJ1piuIb;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADAB0606A32E
	for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 14:04:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADAB0606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dJ1piuIb
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb6adaf0f1so17016235e9.0
        for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 06:04:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796911478; x=1797516278; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=f0r250uEpabZ5Drs87YMHoTnflc/Guo3EHqJOF5mgr0=;
        b=dJ1piuIb8CxFTfz6Sr+8Hl7ONe8NSWqcR0gNTkxMgZTTQeuGDSORxNkLkxULCOvejy
         MllwrdZ7OQK1KzqH3ix4x0fl/3PQD5mwYlaNV19N9Qpt/vZVUso7hRAMIbQVt6ixHIN1
         objHuiFRBWqK9oaWjkfIDgoNq+dLH9G9yzXl+A6xxxcijL+EoAoPVYNP3SMXtKb7Iu5U
         fKAFRDjvISMW57VC5b7G9T2J8PRerDM3re5vcSn4m1Nw+xe+EE0X7EabdjlAXuKN8bud
         xtb61VaQB0W4m7B/9XnOZ7DmM6oC95RmJQyePaRMG+oPyMCKt+W5MZail1weLDuYvDbz
         c6VQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796911478; x=1797516278;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=f0r250uEpabZ5Drs87YMHoTnflc/Guo3EHqJOF5mgr0=;
        b=TBobMipqnUElCp4NQwa4RX3q5Fg0a45SxMIuEFFS/4DWWW/LXsKJuvZDndhXFL65fW
         3xgQdRxESmUEXvLgnxn8KQLzO6i/qFV5c6bJ9HDxjIR4ezuNmnEMbRuiLSbetZ+YX54V
         jxGKn+KP+ZLov5fg+4G7CBO1HbZB6GLhPwB7tAjrjeO+bctCHVsyMjzaGaZjZO3kOdOq
         kQ7andmQHQeGbbQ33ZBR7P7bj1I1Ds4LynEzujeYcJ4ETB/8HjvgzNBG2TyleZI11zMZ
         6FTDkvUcsktOXI5FFlYPmrK0YT2jTJ89v9ZLf00eJqog5sx7mMZ/pQCpgfDpHPXsIz53
         8h6g==
X-Forwarded-Encrypted: i=1; AL+hErGez/OvgbrP/LW45Mg9NMb9jClShqGS7hIIOtEzjB4kwRTQ496UrTo2tLVwYWW4X3O6S6p5DA8tMak=@vger.kernel.org
X-Gm-Message-State: APuU4Z8yzC4Kvr7oQ99ZdCPLxbtyE0nXBwMSyhNUe14+Mqupu2vsTX+1
	fVxO4P3+kqWuzCDXg/jHRo56t4eYMTdIkhl9QVHNgSATpcfJkzbDkpeh
X-Gm-Gg: AZFdTZc8uuAGntSk1ezEIYbARo4hjiODT9mnohiI56yH3RqVAnQx/7lSVXxp4//MXMh
	YGiXqR157v/TcI2N6PxDEprrzR7Xoq51EeelmWshPhgx/B4Hk/NJRL/fyI/1vb170Q76CSskRBq
	SNDsO2tL7rXBNW24oW80RfW/JzW3IYG010F+SCSkkpclU555NuKyFCpFpwzb+v/haTfo62gxq8x
	onxEnUGC9v32/UOBQtESCB7Vs52B7W604CPGUzSQjdg6c1ySEtgIIP4HOnUdRkulnH4rGL3MnPq
	0FL/NRDKgMm3tW7lsM9mWyigoUH2QHdo7OWcBZxr37REvB394emdtSx37d2Wvh4X6fyyZXWof+l
	7w2xSZHE7F7Xcr4ufP793SBUoBdWEYTtp1ukUaPPoxerMQ1ddowKSMWyLZfIwDyxk6iYul/Lbi2
	1lPCm3y8OORvq8efFjxd1pOjdLncxSg70XnatIYwGbIn5vlTST+koraqO54IRNZtOoLblViMfQL
	s6Nps2nNDp6FbFu0kn6xfj4jBruVroyRwzmVBMzmxY8ZHuhsP9UoIJ3fqJsS5GLR1+GhUDC34pS
	Ss/Xghu9RPHwZY/gdfHAsHVUGJmD0NDAFfaLLcdVQR2UGpbpr22wzpK33PGpfalejNI69wyPok5
	9J/VJ0JxvggtEJpE6k1JAopvu5ez8dUuNbA==
X-Received: by 2002:a05:600c:3e0e:b0:4bc:3ef:fddd with SMTP id 5b1f17b1804b1-4bc0ed48eb7mr106790835e9.21.1796911477743;
        Thu, 10 Dec 2026 06:04:37 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4a9c75sm54045965e9.3.2026.12.10.06.04.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:04:36 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
Subject: [PATCH net-next v26 00/15] net: pcs: Introduce support for fwnode
 PCS
Date: Thu, 10 Dec 2026 15:04:17 +0100
Message-Id: <20261210-phylink-generic-pcs-v26-0-5d6de3c16e33@gmail.com>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMQQ6CMBBFr0Jm7SS0iyF4FeOilgFGzdh0isEQ7
 m6V5X8/721gnIUNzs0Gmd9i8tI6PJ0aiHPQiVGGCsC3npx3Lab58xR94MRa1YgpGoZ+oNAxdeR
 GqGbKPMr6z15AuaDyWuB6PLbc7hzLLwr7/gVkpiB8ggAAAA==
X-Change-ID: 20261210-phylink-generic-pcs-a9d6a7e6761f
To: Russell King <linux@armlinux.org.uk>, Andrew Lunn <andrew@lunn.ch>, 
 Heiner Kallweit <hkallweit1@gmail.com>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 "Russell King (Oracle)" <rmk+kernel@armlinux.org.uk>, 
 Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
 Lorenzo Bianconi <lorenzo@kernel.org>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-doc@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Christian Marangi <ansuelsmth@gmail.com>, 
 Daniel Golle <daniel@makrotopia.org>, 
 Zhengping Zhang <zhengping.zhang@airoha.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=19441; i=ansuelsmth@gmail.com;
 h=from:subject:message-id; bh=IslXoGtKR+lCUcmmN9ruNYV2pvPuPj4NLoLD43ZwJLs=;
 b=owEBbQGS/pANAwAKAawAHQmtv+rXAcsmYgBrGrFvdKC/PAHxY+Yo8FKJAOPzUOLjsMOgAuSht
 w943bsiuZaJATMEAAEKAB0WIQRFut3qnX9bUYK8uLmsAB0Jrb/q1wUCaxqxbwAKCRCsAB0Jrb/q
 15vhCACggFZ2YOAcPfCukr5nKUV92QdZaUxvYsE1sUwMVY2b0eROTFdBnljad/sUF3LDds999WA
 gs+qcNbvpK5US89VCepglkDSXnuNftrQHUQ7JiBEK/9X0kFojJnFdO1fpczIpFEA+LNqsLqzXUl
 0cvcvKWF0c8svaPzVbTRkK61yvs5Rnu6lrIxI059TeWF04B76lsbPs4sY541kF1SyVCsIcjNcwS
 8Pxr0Ziymi4gcbBSMKq3+HqxgDpcMu+3eCk9b1RHNTodLzgJcN4hSOj5XuoA3hXut0q5TK8B9Ti
 PFhqVGWMU8ItlU38HjGyR2F6XhpxDMLhhiw9mNwapEpIdTlR
X-Developer-Key: i=ansuelsmth@gmail.com; a=openpgp;
 fpr=45BADDEA9D7F5B5182BCB8B9AC001D09ADBFEAD7

This series introduce a most awaited feature that is correctly
provide PCS with fwnode without having to use specific export symbol
and additional handling of PCS in phylink.

At times there were 2 different implementation (this and the one
from Sean) but Sean agreed that this can be picked and used in favor
of his implementation as long as his case with race condition is
correctly handled.

---
First the PCS fwnode:

The concept is to implement a producer-consumer API similar to other
subsystem like clock or PHY.

That seems to be the best solution to the problem as PCS driver needs
to be detached from phylink and implement a simple way to provide a
PCS while maintaining support for probe defer or driver removal.

To keep the implementation simple, the PCS driver devs needs some
collaboration to correctly implement this. This is O.K. as helper
to correctly implement this are provided hence it's really a matter
of following a pattern to correct follow removal of a PCS driver.

A PCS provider have to implement and call fwnode_pcs_add_provider() in
probe function and define an xlate function to define how the PCS
should be provided based on the requested interface and phandle spec
defined in fwnode (based on the #pcs-cells)

fwnode_pcs_get() is provided to provide a specific PCS declared in
fwnode at index.

A simple xlate function is provided for simple single PCS
implementation, fwnode_pcs_simple_xlate.

A PCS provider on driver removal must call fwnode_pcs_del_provider()
to delete itself as a provider.

---
Second PCS handling in phylink:

We have the PCS problem for the only reason that in initial
implementation, we permitted way too much flexibility to MAC driver
and things started to deviate. At times we couldn't think SoC
would start to put PCS outside the MAC hence it was OK to assume
they would live in the same driver. With the introduction of
10g in more consumer devices, we are observing a rapid growth
of this pattern with multiple PCS external to MAC.

To put a stop on this, the only solution is to give back to phylink
control on PCS handling and enforce more robust supported interface
definition from both MAC and PCS side.

This series introduce handling of PCS in phylink and try to deprecate
.mac_select_pcs.

Phylink now might contain a linked list of available PCS and
those will be used for PCS selection on phylink_major_config.

MAC driver needs to define pcs_interfaces mask in phylink_config
for every interface that needs a dedicated PCS.

These PCS needs to be provided to phylink at phylink_create time
by setting the .fill_available_pcs and .num_possible_pcs in phylink_config.
Helpers to parse PCS from fwnode are provided
fwnode_phylink_pcs_count() that will return the count of PCS entries
described in the firmware node and fwnode_phylink_pcs_parse() that will
fill a preallocated array of PCS pointer with the actual available PCS
(ignoring the one that still needs to be probed).

phylink_create() will fill the internal PCS list with the passed
array of PCS. phylink_major_config and other user of .mac_select_pcs
are adapted to make use of this new PCS list.

The supported interface value is also moved internally to phylink
struct. This is to handle late removal and addition of PCS.
(the bonus effect to this is giving phylink a clear idea of what
is actually supported by the MAC and his constraint with PCS)

Phylink starts with the MAC interface modes that do not require a
dedicated PCS. It then adds the modes listed in pcs_interfaces that
are supported by an attached PCS.

PCS removal is supported by forcing a mac_config, refresh the
supported interfaces and run a phy_resolve().

PCS late addition is supported by introducing a global notifier
for PCS provider. If a phylink have the pcs_interfaces mask not
zero, it's registered to this notifier.

PCS provider will emit a global PCS add event to signal any
interface that a new PCS might be available.

The function will then check if the PCS is related to the MAC
fwnode and add it accordingly.

A user for this new implementation is provided as an Airoha PCS
driver. This was also tested downstream with the IPQ95xx QCOM SoC
and with the help of Daniel also on the various Mediatek MT7988
SoC with both SFP cage implementation and DSA attached.

Lots of tests were done with driver unbind/bind and with interface
up/down also by adding print to make sure major_config_fail gets
correctly triggered and reset once the PCS comes back.

The dedicated commits have longer description on the implementation
so it's suggested to also check there for additional info.

It's worth to mention that OpenWrt is currently using this on
Mediatek SoC and QCOM ipq807x/ipq60xx/ipq50xx and Airoha are
already ported in staging tree for testing.

Also realtek is using this and proved to correctly work.

---
Due to the introduction of Sashiko and the introduction of
the notifier, a major reorg of the different scenario and capabilities
parsing was needed. This is to make the bot happy (in theory, but
it never is) and try to improve the state of the code by
moving the capabilitis parsing to a centralized place trying to
address all the scenario in one place.

---

Changes v26:
- Rebase on top of net-next (no idea why it failed to apply)
- Switch to b4 tooling

Changes v25:
- Better handle RCU sync for no PCS implementation
- Improve error message validation on create
- Add details for fill_available_pcs
- Return error for fwnode_phylink_pcs_count
- Better handle AUTONEG tracking and disable advertise
- Better handle SFP on PCS remove/add
- Protect access to pcs_state
- Improve example for fwnode_phylink_pcs_count
Changes v24:
- Rebase onto net-next
- Share PCS selection between validation, in-band capability queries
  and major configuration. Exclude modes that require a PCS from the
  supported interface mask until a matching PCS is attached, while
  allowing in-band ports to be created before their PCS is available.
- Use the common capability update path during creation and refresh.
  Preserve existing Base-T reporting for fixed links where possible,
  and fall back to other validated modes with the exact speed and duplex.
  Clear stale capabilities when validation fails.
- Refresh SFP cage capabilities on PCS list changes. Publish optical
  module capabilities only after successful configuration, preserve
  alternate usable interfaces when the active one disappears, and
  defer insertion only while a required PCS may still become available.
- Preserve explicit ethtool requests to re-enable advertisements for
  temporarily unavailable modes. Apply interface changes and retry
  failed configurations through resolve, and use the PHY's current
  interface during forced reconfiguration even while its link is down.
- Make the PCS provider header self-contained and clarify the consumer
  setup, PCS ownership and teardown rules in the documentation.
- On AN7581, run SerDes bring-up only when the interface changes and
  cache the new interface after successful bring-up. Force writes to
  clear pending USXGMII interrupt status, report link down for unknown
  10GBASE-R speed encodings, and correct the TXPLL SSC delta fields
  and the two-lane JCPLL LDO field mask.
v23: https://lore.kernel.org/r/20261129230558.612526-1-ansuelsmth@gmail.com/

Changes v23:
- Rebase onto net-next at 8b5aba6d328e.
- Wait for RCU readers on teardown even if the active PCS
  was already cleared. Share PCS attachment and teardown helpers and
  serialize ownership changes across phylink instances.
- Validate pcs_interfaces, num_possible_pcs and fill_available_pcs
  together in phylink_create(). Limit PCS additions to the supported
  interface mask to modes selected by pcs_interfaces.
- Track provider ownership on first lookup, require stable PCS instances
  from the xlate callback, use unsigned reference indexes and document
  lookup errors, RTNL requirements and provider resource lifetime.
- Drop the saved phylink firmware node and fwnode_pcs_get_from_provider().
  Rescan with fill_available_pcs() on provider add and remove. Serialize
  list updates with initialization and teardown, and detach departing
  PCS synchronously even when a rescan fails.
- Move PCS list and interface helpers into the initial PCS patch. Put
  in-band capability queries and initial major configuration under the
  state mutex, and validate an attached PHY with its mutex taken first.
- Add deferred SFP insertion and retry optical module insertion when a
  PCS becomes available.
- Retain raw SFP capabilities and EEPROM limits during recalculation.
  Clear cached capabilities after failed insertion, invalidate stale
  modes after PCS removal and check a replacement PCS's in-band
  autonegotiation mode. Reconfigure when the SFP signal returns after
  losing the PCS while the signal was down.
- Track user pause restrictions on links without a PHY. With a PHY,
  revalidate phylib's current advertisement, retain pause changes across
  PHY speed down and speed up, and complete EEE clock setup before
  publishing PHY-derived state.
- Update the PCS documentation for rescans, deferred insertion and
  advertisement ownership. Update commit descriptions, local variable
  ordering and networking comment formatting.
v22: https://lore.kernel.org/r/20261117123956.11981-1-ansuelsmth@gmail.com/

Changes v22:
- Rebase on top of net-next (no idea why patchwork reported failed to apply...)
Changes v21:
- Add fixes tag for the RCU patch
- Preserve user-disabled ethtool advertising during capability
  updates and SFP interface selection.
- Add additional kconfig select for Airoha PCS and Airoha Ethernet
- Fix wrong rcu_assign_pointer NULL in RCU patch
- Use "pcs-handle-names" as already defined (instead of "pcs-names")
- Skip phylink_pcs_disable if already disabled
- Skip phylink_major_config if phylink disabled
- Better handle capabilites from phylink_parse_mode and phylink_parse_fixedlink
- Set link_failed on late attach so that resolve is triggered 2 times
- Improve description of fwnode_pcs_get_from_provider()
- Improve capabilities tracking for PHY and SFP scenario
- Add variant for __phy_get_rate_matching
Changes v20:
- Fix double declaration error in Documentation
- Drop mutex from patch 8 for validate_mac_and_pcs
- Correctly use non lock version in __phylink_validate
Changes v19:
- Rebase on top of net-next
- RCU protect phylink from pcs struct
- Fix dead-lock on phylink_validate
- Handle possible PCS provider returning NULL (protective coding)
- Improve capabilities handling refresh
Changes v18:
- Improve handling on late PCS addition
- Fix wrong comment on airoha PCS driver
- Rebase on top of net-next
Changes v17:
- Rebase on top of net-next
- Add Review tag for DT patch
- Recalculate capabilities on late removal/attach
Changes v16:
- Rebase on top of net-next
- Add Tested-by tag
- Add ACK for airoha ethernet patch + nit fix
Changes v15:
- Rebase on top of net-next
- Fix Coccicheck  warning
Changes v14:
- Fix deadlock when fill_available_pcs fails
- Move notifier and fill down after resolve disable bit is set
- Fix kconfig description
Changes v13:
- Fix regression in fwnode_pcs_get_from_pcsspec from v12
- Fix reverse lock for phy_lock and state_mutex
- Better handle lock in phylink_validate_mac_and_pcs and inband
- Fix wrong pointer to fwnode_pcs_add_provider notifier
- Fix compilation error for new C type in pcs_provider_notify
Changes v12:
- Fix kdoc for function
- Rework PCS provider add and delete to be provider driven (instead of
  relaying on scan of fwnode every time) (this also handle
  multi PCS scenario)
- Even further rework state mutex locking for concurrent pcs list
- Restore MAC supported_interfaces validation in phylink_create()
  wrongly dropped.
- Use get/put for fwnode reference
- Fix possible unment depndency for FWNODE_PCS
- Fix almost impossible problem for PCS calibration
- Hold rtnl with PCS deletion
Changes v11:
- Rework PCS release to notifier way (fix race as pointed out by bot)
- Add Ack from Lorenzo for Airoha Ethernet driver
- Introduce devm variant for pcs_provider_add
- Better support firmware node reference for PCS late attach
- Better protect list iteration with state mutex
- Minor fixup to airoha pcs driver (flow control fixup)
- Rebase on top of net-next
Changes v10:
- Minor code cleanup and fixes as suggested by bot
- Drop devlink patch
- Add reviewed by tag
- Configure old_link_state on PCS release
- Unlink PCS on error in phylink_create()
- Use list_add_tail
- Fix typo in Airoha PCS driver
- Update phylink migration guide
- Better handle late PCS attach (idempotent function and
  add unser state_mutex)
- Use dedicated lock in Airoha ethernet driver
Changes v9:
- Rebase on top of net-next/main
- Drop early verification of supported_interface
  (it can also be provided by get_capabilites MAC OP)
Changes v8:
- Back to RFC (net-next closed)
- Address additional bug reported by Sashiko bot
  - Better handle priv interface for Airoha PCS driver
  - Better handle locking for modifying the PCS list in
    phylink code
  - Improve fwnode_phylink_pcs_parse() parsing on -ENOENT
  - Better handle error condition in phylink_create()
  - Turn down the link when current PCS is released
- Fix compilation warning caused by copy paste error
Changes v7:
- Address all the bug from the Sashiko bot
- Rename .num_available_pcs to .num_possible_pcs
- Link PCS in phylink_create()
- Correctly unregister the notifier on phylink_destroy()
- Introduce fwnode_phylink_pcs_count()
- Better handle locking in phylink for PCS handling
- Better handle unavailable PCS at phylink_create() time
- Improve Documentation file
- Other minor fixes to address suggestion from bot
- Rebase on top of net-next
Changes v6:
- Rebase on top of net-next
- Add Documentation files
- Add fw_devlink patch
- Fix some comments typo
- Rework the airoha_eth.c implementation with new multi serdes code
- Extend PCS code with PCIe and USB support
- Align schema to new property
Changes v5:
- Rebase on top of net-next
- Use the new force_major_config
- Reword some comments and commit description
- Return -ENODEV instead of -EPROBE_DEFER to perevent race condition
- Drop phy_interface_copy patch (Russell pushed an equivalent version)
Changes v4:
- Move patch 0002 phy_interface_copy to 0002 (fix bisectability
  problem)
- Address review from Lorenzo for Airoha ethernet driver
- Fix kdoc error with missing Return (actually missing : before Return)
- Fix UNMET dependency reported error for CONFIG_FWNODE_PCS
- Revert to pcs.c instead of core.c (due to name conflict with other kmod)
- Fix clang compilation error for Airoha PCS driver
- Add missing inline function to pcs.h function
Changes v3:
- Out of RFC
- Fix various spelling mistake
- Drop circular dependency patch
- Complete Airoha Ethernet phylink integration
- Introduce .pcs_link_down PCS OP
Changes v2:
- Switch to fwnode
- Implement PCS provider notifier
- Better split changes
- Move supported_interfaces to phylink
- Add circular dependency patch
- Rework handling with indirect addition/removal and
  trigger of phylink_resolve()

To: Russell King <linux@armlinux.org.uk>
To: Andrew Lunn <andrew@lunn.ch>
To: Heiner Kallweit <hkallweit1@gmail.com>
To: "David S. Miller" <davem@davemloft.net>
To: Eric Dumazet <edumazet@kernel.org>
To: Jakub Kicinski <kuba@kernel.org>
To: Paolo Abeni <pabeni@redhat.com>
To: "Russell King (Oracle)" <rmk+kernel@armlinux.org.uk>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>
To: Willem de Bruijn <willemb@google.com>
To: Simon Horman <horms@kernel.org>
To: Jonathan Corbet <corbet@lwn.net>
To: Shuah Khan <skhan@linuxfoundation.org>
To: Randy Dunlap <rdunlap@infradead.org>
To: Andrew Lunn <andrew+netdev@lunn.ch>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Philipp Zabel <p.zabel@pengutronix.de>
To: Lorenzo Bianconi <lorenzo@kernel.org>
Cc: netdev@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: linux-doc@vger.kernel.org
Cc: devicetree@vger.kernel.org
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-mediatek@lists.infradead.org
Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
Christian Marangi (15):
      net: phylink: make PCS phylink instance access RCU protected
      net: phylink: keep and use MAC supported_interfaces in phylink struct
      net: phylink: introduce internal phylink PCS handling
      net: pcs: implement Firmware node support for PCS driver
      net: phylink: make phylink_validate state locked
      net: phylink: add capabilities helpers and track modified advertising
      net: sfp: support deferred module insertion
      net: phylink: support PCS provider release
      net: phylink: support late PCS provider attach
      net: Document PCS subsystem
      MAINTAINERS: add myself as PCS subsystem maintainer
      net: phylink: add .pcs_link_down PCS OP
      dt-bindings: net: pcs: Document support for Airoha Ethernet PCS
      net: pcs: airoha: add PCS driver for Airoha AN7581 SoC
      net: airoha: add phylink support

 .../devicetree/bindings/net/pcs/airoha,pcs.yaml    |  261 +++
 Documentation/networking/index.rst                 |    1 +
 Documentation/networking/pcs.rst                   |  265 +++
 Documentation/networking/sfp-phylink.rst           |   44 +-
 MAINTAINERS                                        |    9 +
 drivers/net/ethernet/airoha/Kconfig                |    2 +
 drivers/net/ethernet/airoha/airoha_eth.c           |  203 +-
 drivers/net/ethernet/airoha/airoha_eth.h           |    5 +
 drivers/net/ethernet/airoha/airoha_regs.h          |   12 +
 drivers/net/pcs/Kconfig                            |    8 +
 drivers/net/pcs/Makefile                           |    3 +
 drivers/net/pcs/airoha/Kconfig                     |   17 +
 drivers/net/pcs/airoha/Makefile                    |    7 +
 drivers/net/pcs/airoha/pcs-airoha-common.c         | 1323 ++++++++++++
 drivers/net/pcs/airoha/pcs-airoha.h                | 1311 ++++++++++++
 drivers/net/pcs/airoha/pcs-an7581.c                | 2115 ++++++++++++++++++++
 drivers/net/pcs/pcs.c                              |  317 +++
 drivers/net/phy/phy-internal.h                     |   22 +
 drivers/net/phy/phy.c                              |   11 +-
 drivers/net/phy/phy_device.c                       |    8 +-
 drivers/net/phy/phylink.c                          | 2037 ++++++++++++++-----
 drivers/net/phy/sfp-bus.c                          |   16 +
 drivers/net/phy/sfp.c                              |   17 +
 drivers/net/phy/sfp.h                              |    1 +
 include/linux/pcs/pcs-provider.h                   |   92 +
 include/linux/pcs/pcs.h                            |  144 ++
 include/linux/phylink.h                            |   37 +-
 include/linux/sfp.h                                |   10 +-
 28 files changed, 7745 insertions(+), 553 deletions(-)
---
base-commit: 8bc28f465310d794e93b21ab0bd5631717d331ee
change-id: 20261210-phylink-generic-pcs-a9d6a7e6761f

