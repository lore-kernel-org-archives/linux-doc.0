Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798097489;
	b=G6UTLYbVV2V1Q2Dbp5zpRqPaiOH7b3JV1O5JDCVZYSOqqmaLnNxTZWXt+47eljdJiTnN
	 R4Iw4QbrV+brtjzoF+msKT9wfTzvRkssau0kXuhJh8ywXKSMwJPCYvctWXNvQv3W3E6BT
	 DPIqv1dHr59VVcAwds/7/w8nunLfm2M+jZDk+F6MM2HkxLbu8qBo8SbUN8gkFDCHrYr9I
	 qrpWPPcFSqYURMoR4taWUJjkCQ61y3r4T3bIgm2MFslorKo1PsD7iazmavXoXaIfp0AVC
	 pEnYW5xXf4q9di+mVRfhmoN/gqxvwb9vljdgRID4VVIcltwkWkE2jGvIPGz6OzSeYhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798097489;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=HRtk1rap4jTCwMG9gY9j4KXVpz4M68DjPAt6E5IttPo=;
	b=tPoxj4I4wPMx5ywlHcDAaX99o1Aqmg+WajHo+1oUtEO1aO+vPYby5heGlVeii/rHKiET
	 O4IH4zcPdnGC4350SP6yJdhUOtWxtuGllRP+5XsAg3Nik0Zj5BtjAiWHHxvoH7kLaJn9U
	 cypmpCi8klM1k5u53obkHK2HGQCU9WtOjHsZ9XctJ96mkk1flp3/EMtm1E6S+5JQnVCOV
	 MxnUjnnF5A333rkKWqaqcNg5oBT1AglmizCZIeWulOv3jpiV/N7FB4ZqONs2stotJ60aP
	 XPYRVFgYr5fsaBAfY3dZT32BQ6xRW5edR/KU+eOjwdX4qtkuu7IE4pT4GKVM+ll2NUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--cchihchien.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PcOah2t1;
	arc=none smtp.remote-ip=209.85.210.199
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC659606A336
	for <linux-doc@vger.kernel.org>; Thu, 24 Dec 2026 07:31:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC659606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--cchihchien.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PcOah2t1
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8b930598cf0so3726975b3a.1
        for <linux-doc@vger.kernel.org>; Wed, 23 Dec 2026 23:31:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798097488; x=1798702288; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HRtk1rap4jTCwMG9gY9j4KXVpz4M68DjPAt6E5IttPo=;
        b=PcOah2t15SNVEm2qGT3RVPt+Mpz2EbUYoJOZJzCoFd7g4L7lBZYhYnLFkqCeEwmO9l
         KILbktWZBHcs0mz1Iex0G7gQ0paHJA3bpXADCEMuDrdMPrMb38O5qTx/yDbC7LMvE7sB
         iTbQjBE80IRj4hFKztGTSm27HQtB32iIfUbCPHBenzrCSk2ZnM+Xnofg/vAc8xMZ14aF
         gLioab5abqzBlkjUR1YOI+uzXrto8yk4cr6/HqbdkhfgBBKfigsNAZ2J4jTjCO/uIkFS
         juXCwYYfFmlaYplt3UaHy72Lc8O9rzrXwxOYsHLSKFwdM21hWpVYW3APJFkSzn7P2AEk
         hoLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097488; x=1798702288;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HRtk1rap4jTCwMG9gY9j4KXVpz4M68DjPAt6E5IttPo=;
        b=unIoMmgMvgOVzlpHBv1NMrbmMD0dIhH1VgJ1fWJXo9MM9P3qG9eRAVGq+uC3vbfk5W
         CGWKq9P9bya2rIdtSaOml3qEboiL4BSJoyhLibkdiTQNS1T3WTQ0t9aZ+0ccBVHTkopn
         SRcnRR9jfQIYcHp551JRiv6eZlXyGTk74eiqM66OuguBTMeCVtzotlmIIf4X0rqgNOLj
         IT5aRo78gZfCSEnnqQ+lvifJeC1auGAksdtq1551OVayaD5JwJRy5tla6b6b1lU3nHUX
         y8BLVQHlQ61cHdmJ5+5EYEiqlnMp0mPaWRvXwDFGoXoD2p0Tbl/rycR8H7O6wJO9IMrC
         kHxw==
X-Forwarded-Encrypted: i=1; AL+hErEkWiUrBVW8zCPv4ECQ51C1BcfpBYZyr8HRFwx8Aw9LalrDt4l+uGxCmlJy9kisk069cFV38oCE35I=@vger.kernel.org
X-Gm-Message-State: AB4q+uFnKHUftjdMhG9uJdzOE6d1iONV9ajcSJ0eJUwYx3anFJ/SsDAr
	cc3AXw2v0lHhbqrDbZGTKpJF829J5yJemk18sP60LryLVpeeneb6Kf+ESZCfDQFhk6ofJHmAEKZ
	e81MXU+bbsOno7bxlu+xaVw==
X-Received: from pgc4.prod.google.com ([2002:a05:6a02:2f84:b0:ce1:69f9:cfae])
 (user=cchihchien job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:2547:b0:3bb:8582:d37 with SMTP id 98e67ed59e1d1-3bbbb44de22mr6470747a91.19.1798097487975;
 Wed, 23 Dec 2026 23:31:27 -0800 (PST)
Date: Thu, 24 Dec 2026 07:30:55 +0000
In-Reply-To: <20261224073101.757570-1-cchihchien@google.com>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261224073101.757570-1-cchihchien@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261224073101.757570-9-cchihchien@google.com>
Subject: [PATCH v2 8/9] PCI: Protect Device Control 2 Register with RMW locking
From: "Chih-Chien(CC) Chien" <cchihchien@google.com>
To: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org
Cc: Lukas Wunner <lukas@wunner.de>, Logan Gunthorpe <logang@deltatee.com>, 
	Dongdong Liu <liudongdong3@huawei.com>, Vidya Sagar <vidyas@nvidia.com>, 
	Smita Koralahalli <Smita.KoralahalliChannabasappa@amd.com>, Jacob Moroni <jmoroni@google.com>, 
	Logan Odell <loganodell@google.com>, linux-kernel@vger.kernel.org, 
	"Chih-Chien(CC) Chien" <cchihchien@google.com>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

PCI_EXP_DEVCTL2 holds independent controls on a Root Port, including
PCI_EXP_DEVCTL2_LTR_EN and PCI_EXP_DEVCTL2_10BIT_TAG_REQ_EN, that can be
updated concurrently via read-modify-write accessors.  For example,
clearing PCI_EXP_DEVCTL2_10BIT_TAG_REQ_EN on a Root Port during hot-remove
below a Switch Downstream Port can race with pci_bridge_reconfigure_ltr()
setting PCI_EXP_DEVCTL2_LTR_EN on the same Root Port during a sibling
function reset (which does not hold pci_rescan_remove_lock).

Add PCI_EXP_DEVCTL2 to the locked cases in
pcie_capability_clear_and_set_word() so RMW updates to Device Control 2
are serialized under dev->pcie_cap_lock, matching commit 04af8a399fa4
("PCI: Protect Link Control 2 Register with RMW locking").

Signed-off-by: Chih-Chien(CC) Chien <cchihchien@google.com>
---
 Documentation/PCI/pciebus-howto.rst | 1 +
 include/linux/pci.h                 | 1 +
 2 files changed, 2 insertions(+)

diff --git a/Documentation/PCI/pciebus-howto.rst b/Documentation/PCI/pciebus-howto.rst
index 9cc133ccdeec..a25fae05623f 100644
--- a/Documentation/PCI/pciebus-howto.rst
+++ b/Documentation/PCI/pciebus-howto.rst
@@ -219,6 +219,7 @@ RMW Capability accessors (pcie_capability_clear_and_set_word(),
 pcie_capability_set_word(), and pcie_capability_clear_word()) protect
 a selected set of PCI Express Capability Registers:
 
+* Device Control 2 Register
 * Link Control Register
 * Root Control Register
 * Link Control 2 Register
diff --git a/include/linux/pci.h b/include/linux/pci.h
index 8b0c6d0d7efc..353221062493 100644
--- a/include/linux/pci.h
+++ b/include/linux/pci.h
@@ -1413,6 +1413,7 @@ static inline int pcie_capability_clear_and_set_word(struct pci_dev *dev,
 						     u16 clear, u16 set)
 {
 	switch (pos) {
+	case PCI_EXP_DEVCTL2:
 	case PCI_EXP_LNKCTL:
 	case PCI_EXP_LNKCTL2:
 	case PCI_EXP_RTCTL:
-- 
2.98.0.rc2.307.g244b56dba8-goog

