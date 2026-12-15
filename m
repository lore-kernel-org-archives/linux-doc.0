Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797371656;
	b=4wbpPtnyKWNeuAevS2tGOkaq/fCZg1iAo/YWOPTbNGGjg6dgQkWw/E/1c687YCzXl5nw
	 KxjjyTUGq1cS+RzNej2pG0eOkYx4VkGHnfGDmspe+SxkgIQCWgMZdR0F3JtEXOz20rb0V
	 snHtPy7uro1djLpk7uWbu6A5tffHmnDJw0y/cYXRsvc/Ftbydst49gS0DSqgxnDRXcyD+
	 K47H3swrND79ZS0bS5ORyL2ai5IdhnRTF1FNVKVpsJTvJhoiuyl5lNNRV1cmR0IAveEjm
	 /+sn/GLKN4CPvURCG6rd1L+4p+Ld0Nrtbnu2xy+f+Rq/bbmIu3GeQ4D5B3Z47fyNrnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797371656;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=hI2l/spf3cMgMx4gb8YKPyG/S5wFcS36QLoVkZQEf44=;
	b=YuQs76aWoU9ceqY3vrfA0vtABybs8waVPdo/agWiaz8PFJxvvjQrIj7PkEpXBgwSA7xB
	 ruard6MCjegJiJp/eSdwT3YxTXY2u+kjnOqnphxASCw8apep2yxNZzdvaCWadcv5aX7U7
	 SGO7wcWyEiZWgVDd4/Sr9t4zwzZwcbnBMzRTq3EqFnBzLaWhMEV9Oe9iQgcHrC5D0ZD48
	 q+WFg5ivBWXI1cjU0LxuMw/Q1wrBjgYu4pUYzuZmlRKRKUzvzxObs7L53SGrlkpa3UTHg
	 g2eBMSFERcAbR+xftx08irS5kazAJ+78CS8+52wIAJBk/FDFaCipVuXoW19xeeO9cyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZguH2qxr;
	arc=none smtp.remote-ip=209.85.161.69
Received: from mail-oo1-f69.google.com (mail-oo1-f69.google.com [209.85.161.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3C41606A6AC
	for <linux-doc@vger.kernel.org>; Tue, 15 Dec 2026 21:54:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3C41606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZguH2qxr
Received: by mail-oo1-f69.google.com with SMTP id 006d021491bc7-71dfacfe8b8so1578300eaf.1
        for <linux-doc@vger.kernel.org>; Tue, 15 Dec 2026 13:54:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797371654; x=1797976454; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hI2l/spf3cMgMx4gb8YKPyG/S5wFcS36QLoVkZQEf44=;
        b=ZguH2qxrDlKeTrv3OXBSQVyqjVHSbuJe0o111WvGEhKINximr/DZBA3YqEfZtheM0R
         JYCJKY9jHvMrsRELT3BFFU5O6RzP0EdNtuOVizGy8HcH8XKpGM0cmLctIGvQlcMq9q4D
         HaMHPdnvnzCCfrXKyKcT07+dWYpVfeKaLgOIYiFeZlNyh0nc9xJ1RNUTIj2r7gIZ5VR9
         uelSFxqpOXslSqo2VlKXKGrz60X/mqE4TScc1yYOskQ7HAqfUc20vxl3jdIT6a2YWLTC
         kzPwe0jdWNkfQZEFQOfZKL47+BCfSJ2I8HdMqAOagyVEeLSyVr4na5LLavc+KQ/clxJH
         8RHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797371654; x=1797976454;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hI2l/spf3cMgMx4gb8YKPyG/S5wFcS36QLoVkZQEf44=;
        b=YhP2pFK72fVUoFvwDRuEZoFJha1C6SkSCOr7GZEq+KEOqUx6ygYKozkhsX9tdAJA5Z
         nkxd0Onnvzn/iXBHv6CH3XNXHtAhfQ7Sg0BZ0+oR/Ve8Tt/WGE4Da8bG5IM0uDQZTPcX
         flcf5XnJ2yxFKWaee2gAtVlCKaz6isZw3W59fgJTEiLQ0I8oHt8rYoJ2/5cfcCg0s35l
         QVBlse9JaT1BqhMByB+cagmllltZ4Vj6lK39Ujwi3+lyqNbSzcKMKIuXzhcTUAB24wdZ
         DH1NlNNLOCd6OyGkgrGqCSTBN/VFACRxTQJIATEJ4ko+VO0ye7qm8n+dQpzOmLQCxQ61
         oBKw==
X-Forwarded-Encrypted: i=1; AL+hErGxuDeCcd8GtpOXEE+QHIraYTpLaCjW9JCGhSQ1redAP75NufWPVMZP/pr3QVM82653VuNJKfLRWrU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFO91DXugF4QA/0P6NyQXKI9gVQ18+wdtA2Wm4/+eOp15IxkJg8
	uK7NzU74vQcFdU1ouBCicFJeghANV3Q7RWf7afkqX+PC+6yGeaLthBwla/RPYVz2uZML+BX7xn2
	4loUejOUrRw4byQ==
X-Received: from ioit2-n2.prod.google.com ([2002:a05:6602:89c2:20b0:9c7:75ad:5e7b])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:603:b0:71b:7a73:de5d with SMTP id 006d021491bc7-71ffc569c50mr35825eaf.17.1797371653657;
 Tue, 15 Dec 2026 13:54:13 -0800 (PST)
Date: Tue, 15 Dec 2026 21:53:50 +0000
In-Reply-To: <20261215215406.985352-1-dmatlack@google.com>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261215215406.985352-1-dmatlack@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261215215406.985352-5-dmatlack@google.com>
Subject: [PATCH v3 04/20] PCI: Move the saved config space header into struct pci_saved_config
From: David Matlack <dmatlack@google.com>
To: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	linux-pci@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
	linux-scsi@vger.kernel.org, liveupdate@lists.linux.dev
Cc: Alexander Graf <graf@amazon.com>, Alex Deucher <alexander.deucher@amd.com>, 
	Alex Williamson <alex@shazbot.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	"=?UTF-8?q?Christian=20K=C3=B6nig?=" <christian.koenig@amd.com>, David Airlie <airlied@gmail.com>, 
	David Matlack <dmatlack@google.com>, 
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, Jason Gunthorpe <jgg@nvidia.com>, 
	Jonathan Corbet <corbet@lwn.net>, Josh Hilke <jrhilke@google.com>, Kenneth Feng <kenneth.feng@amd.com>, 
	Lukas Wunner <lukas@wunner.de>, "Martin K. Petersen" <mkp@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	"Oliver O'Halloran" <oohall@gmail.com>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	Pasha Tatashin <tatashin@kernel.org>, Pratyush Yadav <pratyush@kernel.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Samiullah Khawaja <skhawaja@google.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, Simona Vetter <simona@ffwll.ch>, 
	Sourabh Jain <sourabhjain@linux.ibm.com>, Vipin Sharma <vipinsh@google.com>
Content-Type: text/plain; charset="UTF-8"

Add struct pci_saved_config, embedded in struct pci_dev as saved_config,
and move the saved configuration space header from
pci_dev.saved_config_space[] into its header[] array. Convert
pci_save_state(), pci_restore_config_space_range(),
pci_store_saved_state(), pci_load_saved_state() and the saved
configuration space accessors to it.

struct pci_saved_config will hold everything the PCI core saves from a
device's configuration space, starting with the header. The header stays
embedded in struct pci_dev, as before, so that saving it cannot fail.

No code outside the PCI core accesses saved_config_space[] directly any
more, so nothing else needs to change.

No functional change intended.

Signed-off-by: David Matlack <dmatlack@google.com>
---
 drivers/pci/pci.c          | 10 +++++-----
 drivers/pci/saved-config.c |  4 ++--
 include/linux/pci.h        | 14 +++++++++++++-
 3 files changed, 20 insertions(+), 8 deletions(-)

diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index f3d58b5e7a5d..2b685df92a89 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -1968,9 +1968,9 @@ int pci_save_state(struct pci_dev *dev)
 	int i;
 	/* XXX: 100% dword access ok here? */
 	for (i = 0; i < 16; i++) {
-		pci_read_config_dword(dev, i * 4, &dev->saved_config_space[i]);
+		pci_read_config_dword(dev, i * 4, &dev->saved_config.header[i]);
 		pci_dbg(dev, "save config %#04x: %#010x\n",
-			i * 4, dev->saved_config_space[i]);
+			i * 4, dev->saved_config.header[i]);
 	}
 	dev->state_saved = true;
 
@@ -2013,7 +2013,7 @@ static void pci_restore_config_space_range(struct pci_dev *pdev,
 
 	for (index = end; index >= start; index--)
 		pci_restore_config_dword(pdev, 4 * index,
-					 pdev->saved_config_space[index],
+					 pdev->saved_config.header[index],
 					 force);
 }
 
@@ -2102,7 +2102,7 @@ struct pci_saved_state *pci_store_saved_state(struct pci_dev *dev)
 	if (!state)
 		return NULL;
 
-	memcpy(state->config_space, dev->saved_config_space,
+	memcpy(state->config_space, dev->saved_config.header,
 	       sizeof(state->config_space));
 
 	cap = state->cap;
@@ -2132,7 +2132,7 @@ int pci_load_saved_state(struct pci_dev *dev,
 	if (!state)
 		return 0;
 
-	memcpy(dev->saved_config_space, state->config_space,
+	memcpy(dev->saved_config.header, state->config_space,
 	       sizeof(state->config_space));
 
 	cap = state->cap;
diff --git a/drivers/pci/saved-config.c b/drivers/pci/saved-config.c
index 8c0addc496c4..26ffba2c7980 100644
--- a/drivers/pci/saved-config.c
+++ b/drivers/pci/saved-config.c
@@ -34,7 +34,7 @@ u32 pci_saved_config_get_dword(struct pci_dev *dev, unsigned int off)
 	if (!pci_saved_config_valid_off(off))
 		return 0;
 
-	return dev->saved_config_space[off / sizeof(u32)];
+	return dev->saved_config.header[off / sizeof(u32)];
 }
 EXPORT_SYMBOL_GPL(pci_saved_config_get_dword);
 
@@ -52,5 +52,5 @@ void pci_saved_config_set_dword(struct pci_dev *dev, unsigned int off, u32 val)
 	if (!pci_saved_config_valid_off(off))
 		return;
 
-	dev->saved_config_space[off / sizeof(u32)] = val;
+	dev->saved_config.header[off / sizeof(u32)] = val;
 }
diff --git a/include/linux/pci.h b/include/linux/pci.h
index a8075a246b18..1385ac94845c 100644
--- a/include/linux/pci.h
+++ b/include/linux/pci.h
@@ -334,6 +334,18 @@ struct pci_vpd {
 	u8		cap;
 };
 
+/**
+ * struct pci_saved_config - a device's saved configuration space
+ * @header: the configuration space header
+ *
+ * Private to the PCI core, defined here only so that it can be embedded in
+ * struct pci_dev. The header is embedded so that saving it cannot fail. Use
+ * pci_saved_config_get_dword() to read a saved value.
+ */
+struct pci_saved_config {
+	u32		header[PCI_STD_HEADER_SIZEOF / sizeof(u32)];
+};
+
 struct irq_affinity;
 struct pcie_bwctrl_data;
 struct pcie_link_state;
@@ -522,7 +534,7 @@ struct pci_dev {
 	atomic_t	enable_cnt;	/* pci_enable_device has been called */
 
 	spinlock_t	pcie_cap_lock;		/* Protects RMW ops in capability accessors */
-	u32		saved_config_space[16]; /* Config space saved at suspend time */
+	struct pci_saved_config saved_config; /* Saved config space */
 	struct hlist_head saved_cap_space;
 
 #ifdef CONFIG_HOTPLUG_PCI_PCIE
-- 
2.98.0.rc1.299.g237ac43ce3-goog

