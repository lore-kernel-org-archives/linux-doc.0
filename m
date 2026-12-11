Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007756;
	b=cGj8U71Uj9KVhV1qZJtzbNNX7hTEAwLtt/5pJ9c7FXFIlbnD/afbQopluHRWpSZzWvAv
	 6JtZbZROZjq7rm+h5Dx5OLJoUQAMYoJ8Xnzmh+4ERTOyBxknZ6AMTrZGdAIsXK8HSMh41
	 8nNu1bIYTDRCPGpZO4iSWqi0PGWFbF+WSCJNPS3NGud9tZX+A8SlpFllLMxXE3lWb/uf9
	 3m8gHG6autL0MWdZ8ug3BN9OpS2E1dnb+Q8N6u6zkD/7sdIwaS7k7Af1jDmBNybFwXwCR
	 ch4QV3UfAf1WDlwyDsMQwNQ6EJ5nvploWXCpA6evPQhvAcyNYXI9uCo8kE6EGErN/Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007756;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=bsjLwMgUFm7DA7msXcN5PE1IwwCZ8Ce0MZGbRRzdYQo=;
	b=KKiqEjCnBP5r8Mm2n0AqbLKxF2zYU72+y7/m8cfdOJKEBpn9ldb/+nrUUbeFvcw26tRq
	 gWRYKD7xk7roMfpodySg0IJi3SyjI2IXq7JGxXRfWCAo8I55G70M7c3p6sBWM1k+mvb2l
	 BqhbRjCUBxgNSvlwSfAlTJeKh5spMH92WsldzrfDsRzsXtQ3Y/F/HIter8ojxmzs2CS+Z
	 sL7KBlvseBuEmL9nAIWE5gvhDTKwOIW2tXnDiNCLlAYBZflFI4klznF0c/h4J276qorS7
	 PuNr1Id1v6Ztho3OkGIZiwKeIlzse8zpuOPqg+UtbZ9onDLPFmQ2bOri5FIg5sQoEyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SvsVulEE;
	arc=none smtp.remote-ip=209.85.161.43
Received: from mail-oo1-f43.google.com (mail-oo1-f43.google.com [209.85.161.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D949606A32D
	for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 16:49:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D949606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SvsVulEE
Received: by mail-oo1-f43.google.com with SMTP id 006d021491bc7-71b45386310so619035eaf.3
        for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 08:49:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797007755; x=1797612555; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=bsjLwMgUFm7DA7msXcN5PE1IwwCZ8Ce0MZGbRRzdYQo=;
        b=SvsVulEEDls4BPSJkQl3B957I2UAlIlBtUWdFfhI9+zQDI9qTjTLvYNXlxhZpF7Km/
         KJAzf2SITImixHZz/+TM3X1zaG3v21Bv2IQDfqgvRDF31sgH+wH8eFQN/3zVAqx8WGHK
         Dow91Cv2iWbOLMwOyaKWxtFLdArTUrhdCjRU3OFKuq8TU4qTJz3Tl68+ovQgtp4eRnSp
         xrVeRwk65+eIpNc/IwJAIx9Bn++T0gtkaCrFjIPg6kwpLAS7qe0LNecpg1IA37LNrhxj
         mQbNyXgizuu5Nrv+w3lX2zB/XOqyiHr6DWXQMR75Uxf+iM6yhhRBQG8Bzplp12x5ldSx
         1BbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797007755; x=1797612555;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bsjLwMgUFm7DA7msXcN5PE1IwwCZ8Ce0MZGbRRzdYQo=;
        b=YVf7pDaUnONzo0VPNwKk9hfdDUSC4E1zp9PvZgE42vBJokUvkCmSvMer86M4nZgW+K
         9PySqdNn8hwKsofRql+o3/7scvRnqz5QVUAb7xdVvcg5afPrk9rUwAdIA7/PtTz2t8D6
         Zy9AK+gZxsKLZHN71x7ezLsIXgluOvEOKJ/Iy2ibw3qkKfoanljg0ETvcm/Pk/+7500n
         tLrCGnSdwSC9qj70Rr3Jz4Og7EDBXweUioUtAiOgfIqKscL0RTQoo3Gt5gNuXdlXBij8
         ZVQR8cAgBYkAPvVnwouCrkUyRl4j5YmjpBInOlQ+XYk68clgoifYzFW7r+fRmri+7JiE
         DpNw==
X-Forwarded-Encrypted: i=1; AL+hErGRPzSMOGQNoo7kxENgK+RbXKJL33sMj/KqCCznb4JgNX1wMHgWoMmfnxBxxZk4gqQLJFRlub+zn5c=@vger.kernel.org
X-Gm-Message-State: APuU4Z9OIVamI/HlR+uRneBxIQSl842ynIAghlF8HNdRIp+nfOZ7B+91
	UvzNQhYgt67iAEY9It86+W9g0d4PNRduS99Tn7ZJhEsUM0xJ3JznxkDz
X-Gm-Gg: AZFdTZfF4uogYdDPyvty6wKziyxSOX/mHoEivzZ6fGgQGx8V0uDm2xNnc+0dvszkCwN
	WnKhVDLTErElD+lqDhR05H+7MRezMFcWiQy/jLlrQsIK50b5L3IPgroax8x+fyZjX/y2nWoUpjx
	fkG31/3V+oTwixW1YW5LosOhE84kzY3Ow1iPcayDxfcT1U47InHSGkaNnU0mxpeT+9xkIg1qMDF
	67hdWiTDUcwSiflJS5ow7KzEaLwrJFtqsCQojMOLVTxG1l74nJtynP0/2aD2LfFC8GsMNlvgEgn
	EdRyNS4xWoLVkf2SckxyRQg61y0bphY6i22AgqTi+L3ZQoN3CVhITcW07xGQIG44FlRRxdPhRiC
	quf1Z8WcF4fnSnx4JtugB3G8vvNlWWPC89DQ/IbxRHxrWRujPef+OnzWka1KswWiUDXElD+i4GL
	+rt2gEECtZHC+2JLmo1oeBpIsyzgmF+yPF45ZDH27sb8P+caow11HxnIfVyH2Wd/NhmpkT5XEWz
	HED3OLb81QIRoKHxk5WWefpqYHboYuK6WLcLASZQpjeVusn6P93xpRGM3YtU1FKHG7IIsuAzEKf
	6aYyg8ZVWkI3G5vznfYi7EX6Zt4Ujd+wo9B1LmnyO29640HAdlwq4dcSWPFhMQYa8TnVYl3Xhcw
	c6oT8vQ9P2krjyj42XQU7AQaK+0sdJXtWsSkiqnA/WWokOaWBds01Rjpyk/ZML6IeAer7WeiXWF
	jjemke8aUQhuL+Q6CH8buexvls2i+CBjIGX1KfVz3rfU+pKzHMRnazgGqJ3eSdzx2ZF6qmPH8rQ
	JU=
X-Received: by 2002:a05:6820:f011:b0:71b:ce33:c0aa with SMTP id 006d021491bc7-71c4cc26fe6mr2343855eaf.0.1797007755307;
        Fri, 11 Dec 2026 08:49:15 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c507906eesm2331352eaf.7.2026.12.11.08.49.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:49:14 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH net-next v7 0/3] net: phy: report ACx00 receive statistics
Date: Thu, 10 Dec 2026 17:17:54 -0700
Message-Id: <20261210-submit-acx00-phy-stats-v1-v7-0-d32bb6de5669@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/33QzU7EIBAH8FfZcBaFMgXWk+9hPPAx3WJsuynYd
 LPpu0urxqYmJFyGmfnln7mTiGPASJ5PdzLiFGIY+lyohxNxrekvSIPPNalYJTmrgMZP24VEjZs
 Zo9f2RmMyKdKJU6+FbpQCANQk719HbMK82a+kx0R7nBN5++5k5h1dWul11pqI1I6md+369Tv91
 JnQr/02xDSMty3mxDfxJ1FdSJRfjiU8SI4gvWUvlwx+PLqh23JM1Z+UqZJUZUk4baQEYMrxoyT
 20rkkCcpoY50UlXK1RThKsJO4KEmQpbOWVhswXKt/meq9VLxTnSX0mhvV1CCUOEpyL8mSJLOkG
 8RGo5LO13tpWZYv0mI4bHACAAA=
X-Change-ID: 20261024-submit-acx00-phy-stats-v1-d838f77444e8
To: Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>, Willem de Bruijn <willemb@google.com>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Simon Horman <horms@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: Oleksij Rempel <o.rempel@pengutronix.de>, netdev@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

This series exposes the AC200 and AC300 receive counters through
ethtool's phydev group. They show whether traffic reaches the PHY even
when the MAC driver sees no packets.

On these PHYs, RxFrames includes good frames and frames with a CRC
error. RxErrors counts the latter; RxOctets includes bytes from both.
A 64-byte frame with a bad FCS therefore adds one frame, one error
and 64 bytes. The driver samples the three hardware counters
independently. Other PHYs may exclude errored traffic from their frame
or byte counts; the ethtool documentation now explains that overlap.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Changes in v7:
- Map RxFrames, RxErrors and RxOctets directly to the three ACx00
  counters, as in v1. Read each independently so a changing CRC count
  cannot prevent a frame sample.
- Document that PHY frame and byte counters may include errored traffic.
- Propagate errors when establishing the initial statistics baseline.
- Bound counter deltas by the maximum receive rate at 100 Mb/s and keep
  the last accepted baseline across implausible samples.
- Rebase onto current net-next.
- Link to v6: https://patch.msgid.link/20261116-submit-acx00-phy-stats-v1-v6-0-8feef8e76cd5@gmail.com

Changes in v6:
- Define the existing rx_bytes field to include bytes in frames with
  errors, and use it instead of adding rx_bytes_total.
- Collect Andrew's Reviewed-by for the PHY group-name correction.
- Rebase onto current net-next.
- Link to v5: https://patch.msgid.link/20261115-submit-acx00-phy-stats-v1-v5-0-ed81a7f54373@gmail.com

Changes in v5:
- Split the existing PHY statistics group-name documentation correction
  into a separate patch, following Andrew's review.
- Narrow the generic statistics addition to the inclusive receive-byte
  counter.
- Derive successful packets from a coherent packet/CRC pair and report
  them through the existing rx_packets field.
- Keep collecting CRC errors and inclusive bytes when sustained errors
  prevent a coherent pair, with separate baselines and sampling times.
- Skip invalid or unstable byte samples without discarding usable frame
  samples, retaining the measured byte modulus and sampling-gap limit.
- Rebase onto current net-next.
- Link to v4: https://patch.msgid.link/20261113-submit-acx00-phy-stats-v1-v4-0-986b8a4a1871@gmail.com

Changes in v4:
- Invalidate the ACx00 baseline before accessing counters in soft_reset,
  since phylib may already have reset the hardware before the callback.
- Start a new collection interval on resume and after gaps of at least
  320 seconds, including system sleep, preserving collected totals without
  interpreting unobserved traffic modulo the hardware counter width.
- Clarify that the byte modulus and frame-byte boundaries were measured
  on both AC200 and AC300.
- Specify matching frame-byte boundaries for both PHY byte counters and
  explain that phydev corrects the documented name of the existing group.
- Mark the DP83TG720 conversion as unsuitable for automatic stable
  selection without the new receive-total API.
- Rebase onto current net-next.
- Link to v3: https://patch.msgid.link/20261109-submit-acx00-phy-stats-v1-v3-0-fbc6327c5be4@gmail.com

Changes in v3:
- Add generic PHY receive-total packet and byte counters in a preparatory
  patch, retaining the existing successful-traffic counters and their IDs.
- Report ACx00 packet and byte totals through the new fields, leaving
  successful-only counters unset.
- Convert DP83TG720's inclusive RX packet count to the new total field.
- Bound coherent-counter sampling to three attempts and skip unstable
  snapshots without making phylib take the link down.
- Reject out-of-range byte samples before updating the hardware baseline
  or accumulated totals, retaining MDIO and page-restoration errors.
- Rebase onto current net-next.
- Link to v2: https://patch.msgid.link/20261102-submit-acx00-phy-stats-v1-v2-1-3c8a664407c1@gmail.com

Changes in v2:
- Rebase onto current net-next and repost after the merge window.
- No functional changes.
- Link to v1: https://patch.msgid.link/20261025-submit-acx00-phy-stats-v1-v1-1-d3d461e46db0@gmail.com

---
James Hilliard (3):
      docs: networking: correct the PHY statistics group name
      ethtool: document PHY-dependent receive counter coverage
      net: phy: acx00: report receive statistics

 Documentation/networking/ethtool-netlink.rst |   7 +-
 drivers/net/phy/xpowers/acx00.c              | 212 ++++++++++++++++++++++++++-
 include/linux/ethtool.h                      |   6 +-
 3 files changed, 218 insertions(+), 7 deletions(-)
---
base-commit: 71a58f7ebc7cdd7a9aa4de60749280058e1044a7
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/netdev/net-next.git main
change-id: 20261024-submit-acx00-phy-stats-v1-d838f77444e8

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

