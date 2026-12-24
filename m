Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798097486;
	b=M4zJ3IKyOYwNqKksAdC/EIHudr6xSV1x1WRsJ/L+WwNcJH+AgG6ILZQvRa+iU5t6eFuS
	 hbEkKrdHlvcI7XqCCn0kx6xQrt7DJKo4uaIAy5zz7EFYlZ1pglfqihqHLT/pzhN8PjToW
	 lWO4zhVpD9e3VSJJdg0KhvesBIYzoSA6UzHCHbfF0wRgAYqfcRHsqfb2aRipTIjIqXj4M
	 B65cIdcLHKH6EGDYzSzpjyNjUX6MWg6hk8Z6xK8eytOKmJ3ucF2RJ1e33TPbnt3mWhEYa
	 c6lmZ7CFRb149qc3/yLYQ6Z069r8eujfGvCcw2p04+PdFpD8wBxgb+dLmTf8ES2RJzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798097486;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=lzvwPvXDGqhrxA7ash2Ilxy4TbGTrVQCScMVNE3IeOw=;
	b=PZ//NR4Sw78+NLtV0DD2vzSWDODNBQGvbFde2OV+FRpDp9Sff+ZFOord7SCfOx68/5nS
	 HOKqpb7T4Rd+MAnaGntoaHegNDTwssihBNYdufH32UJnNU2SsrSyGcmdiMhNdvqpHVPji
	 J4vk4kFTSV5nfB+qmUZ4poR6V6ZeoS6uNnT3Foh632m7w+fl2Zz1Fq0V9Mt6M2xNtNPP4
	 sbftlAnorS5wXdoEOTiV5G1s0Aoaf0kTbThSkuJ+7SpA6V1ZKmWywvY3Wka2wbH9U4JxS
	 vKXgXK0m/ZYtZOq4vgTlmjGbdRO7u061fNv5dDS/KHA9uLNJPV8d3YOiICtl55o5mpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--cchihchien.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MCzxesuE;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61230606A31A
	for <linux-doc@vger.kernel.org>; Thu, 24 Dec 2026 07:31:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61230606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--cchihchien.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MCzxesuE
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38abcd4209eso4162312eec.0
        for <linux-doc@vger.kernel.org>; Wed, 23 Dec 2026 23:31:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798097485; x=1798702285; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lzvwPvXDGqhrxA7ash2Ilxy4TbGTrVQCScMVNE3IeOw=;
        b=MCzxesuE/k+2IS+CLem9/XEMjbjD+2YPaK8C9n9Agy32tzYluMz6fmhV6I5om2BCXv
         fR2f360NXd5EidN4qE27DveBSVMFodVXfcIq3vrL40VQxHBr49szqmusg824iCLyJSiZ
         URinzb7mkmTDPos4bLXGIWpD1iXDi3Uk5RZOCqxA9GPxvzvEwaBZDS7xRCFjuu1Lrtai
         WDEqEjwoheH3gczzhxj8VVUiuEpdShtExqP5G73UposDmzCr0u0Nf+i2FhzEOatMoQAE
         jObtVUp0tkjv3UwK+cCuJf9u4Axa4DuG4khseGfbCCVi2w3fEx54FsW2UAmTpCZDii5G
         tFYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097485; x=1798702285;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lzvwPvXDGqhrxA7ash2Ilxy4TbGTrVQCScMVNE3IeOw=;
        b=di/qr2/qrYhkNxRlZ2mu4WKoZekNtYv9Bpu5/L69OPVRKrdeP9dWGrsrg9FXZGKLkT
         ZTztTUu364zUkPbKhOycJlQqt5j2oj1zzJyQurybKsUYrk160A1rPE4d3FDFDUZf7UNN
         96rnGS2+wsqvlaj7jDyzxRmHQnFof7mZJwRz8PgWk1wmRYxN4wkz8H4cT6MEupCQ46bp
         ufEwlwsEHswd0bsN0HdnGiCEG73GLigvU6coEzvFieF+kdd/KoJ6GOeavS2Ouyv7FLGS
         tHky1u7jQfuWH03x284Oz4mh+X0EBtSClOyGP7hvUpnu2BoVJr/+Tqy/zEwG62KvNi8p
         Op5w==
X-Forwarded-Encrypted: i=1; AL+hErHS4tHUfLhrGblWiO6wb84QVEarnmdSkQoGzYibMdv3eYjrmaiO3HhMIBnmgiSTY2FgGFtqDejWdok=@vger.kernel.org
X-Gm-Message-State: AB4q+uFgP97yQxRDNsTpZT1Nr9A/olMcLsAaFH4LmxcOMuK48S3D1/QJ
	NbChSVGq2iLvf6u7m2lPLbkm/UfUvf4OrFXAK8s7Ov4qfTkJn2vaq7Lzh+zuuqyd7G7gdGMQOP5
	Iitl7GCpGtVy5hinOtexrHQ==
X-Received: from dyba9.prod.google.com ([2002:a05:693c:63c9:b0:38a:c007:d9ed])
 (user=cchihchien job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7300:6901:b0:38d:5a8:66eb with SMTP id 5a478bee46e88-38d05a86bb0mr8411621eec.27.1798097484746;
 Wed, 23 Dec 2026 23:31:24 -0800 (PST)
Date: Thu, 24 Dec 2026 07:30:54 +0000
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
Message-ID: <20261224073101.757570-8-cchihchien@google.com>
Subject: [PATCH v2 7/9] PCI/IOV: Enable 10-Bit Tag support for PCIe VFs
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

When "pci=pcie_tag_bits=10" is set, enable VF 10-Bit Tag Requester in the
same PCI_SRIOV_CTRL write as VFE/MSE (PCIe r7.0, sec 9.3.3.3) when the PF
is a PCIe Endpoint advertising PCI_SRIOV_CAP_VF_10BIT_TAG_REQ below a
10-Bit Tag Completer Root Port and a host bridge without no_ext_tags.

Re-read PCI_SRIOV_CTRL under pci_cfg_access_lock() after writing when
10-bit Tags were requested so iov->ctrl stays in sync with hardware
(keeping sriov_restore_state() accurate). Clear
PCI_SRIOV_CTRL_VF_10BIT_TAG_REQ_EN on err_pcibios and sriov_disable().
Per-VF tag widths are logged uniformly by pci_configure_tags() during
sriov_add_vfs().

Measured benefit on an ARM64 host with an Intel IPU E2000-class NIC VF
performing cross-Root-Port P2PDMA reads of accelerator memory: throughput
increased from 337.5 to 372.4 Gbps (+10.3%) with zero PCIe AER errors.

Based-on-patch-by: Dongdong Liu <liudongdong3@huawei.com>
Based-on: https://lore.kernel.org/linux-pci/20211030135348.61364-9-liudongdong3@huawei.com/
Signed-off-by: Chih-Chien(CC) Chien <cchihchien@google.com>
---
 .../admin-guide/kernel-parameters.txt         | 14 +++++-----
 drivers/pci/iov.c                             | 26 +++++++++++++++++--
 2 files changed, 32 insertions(+), 8 deletions(-)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index 7b8b01510ef5..fc17e91afe1f 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -5186,12 +5186,14 @@ Kernel parameters
 		pcie_tag_bits=N	Tag size the kernel sets on PCIe
 				Requesters (8 or 10; default 8).  Explicitly
 				setting 8 clears 10-Bit Tag Requester Enable
-				on all devices, so peer-to-peer DMA works
-				between any pair of devices.  10 sets it on
-				Endpoints that support it, below a Root Port
-				that supports 10-Bit Tag Completer.  Without
-				this option, the kernel does not enable 10-Bit
-				Tags and leaves firmware settings as they are.
+				on all devices and VFs, so peer-to-peer DMA
+				works between any pair of devices.  10 sets it
+				on Endpoints and VFs that support it, below a
+				Root Port that supports 10-Bit Tag Completer.
+				Without this option, the kernel does not enable
+				10-Bit Tags, leaves firmware settings on non-VF
+				devices untouched, and clears VF 10-Bit Tag
+				Requester Enable.
 		cbiosize=nn[KMG]	The fixed amount of bus space which is
 				reserved for the CardBus bridge's IO window.
 				The default value is 256 bytes.
diff --git a/drivers/pci/iov.c b/drivers/pci/iov.c
index 9185934a900f..25add5636b4b 100644
--- a/drivers/pci/iov.c
+++ b/drivers/pci/iov.c
@@ -628,6 +628,7 @@ static int sriov_enable(struct pci_dev *dev, int nr_virtfn)
 	int nres;
 	u16 initial;
 	struct resource *res;
+	struct pci_host_bridge *host;
 	struct pci_dev *pdev;
 	struct pci_sriov *iov = dev->sriov;
 	int bars = 0;
@@ -706,9 +707,28 @@ static int sriov_enable(struct pci_dev *dev, int nr_virtfn)
 
 	pci_iov_set_numvfs(dev, nr_virtfn);
 	iov->ctrl |= PCI_SRIOV_CTRL_VFE | PCI_SRIOV_CTRL_MSE;
+	iov->ctrl &= ~PCI_SRIOV_CTRL_VF_10BIT_TAG_REQ_EN;
+
+	host = pci_find_host_bridge(dev->bus);
+	if (host && !host->no_ext_tags &&
+	    pcie_tag_bits == 10 &&
+	    pci_pcie_type(dev) == PCI_EXP_TYPE_ENDPOINT &&
+	    (iov->cap & PCI_SRIOV_CAP_VF_10BIT_TAG_REQ) &&
+	    pcie_10bit_tag_path_supported(dev))
+		iov->ctrl |= PCI_SRIOV_CTRL_VF_10BIT_TAG_REQ_EN;
+
 	pci_cfg_access_lock(dev);
 	pci_write_config_word(dev, iov->pos + PCI_SRIOV_CTRL, iov->ctrl);
 	msleep(100);
+	if (iov->ctrl & PCI_SRIOV_CTRL_VF_10BIT_TAG_REQ_EN) {
+		u16 ctrl;
+
+		if (pci_read_config_word(dev, iov->pos + PCI_SRIOV_CTRL,
+					 &ctrl) ||
+		    PCI_POSSIBLE_ERROR(ctrl) ||
+		    !(ctrl & PCI_SRIOV_CTRL_VF_10BIT_TAG_REQ_EN))
+			iov->ctrl &= ~PCI_SRIOV_CTRL_VF_10BIT_TAG_REQ_EN;
+	}
 	pci_cfg_access_unlock(dev);
 
 	rc = sriov_add_vfs(dev, initial);
@@ -721,7 +741,8 @@ static int sriov_enable(struct pci_dev *dev, int nr_virtfn)
 	return 0;
 
 err_pcibios:
-	iov->ctrl &= ~(PCI_SRIOV_CTRL_VFE | PCI_SRIOV_CTRL_MSE);
+	iov->ctrl &= ~(PCI_SRIOV_CTRL_VFE | PCI_SRIOV_CTRL_MSE |
+		       PCI_SRIOV_CTRL_VF_10BIT_TAG_REQ_EN);
 	pci_cfg_access_lock(dev);
 	pci_write_config_word(dev, iov->pos + PCI_SRIOV_CTRL, iov->ctrl);
 	ssleep(1);
@@ -753,7 +774,8 @@ static void sriov_disable(struct pci_dev *dev)
 		return;
 
 	sriov_del_vfs(dev);
-	iov->ctrl &= ~(PCI_SRIOV_CTRL_VFE | PCI_SRIOV_CTRL_MSE);
+	iov->ctrl &= ~(PCI_SRIOV_CTRL_VFE | PCI_SRIOV_CTRL_MSE |
+		       PCI_SRIOV_CTRL_VF_10BIT_TAG_REQ_EN);
 	pci_cfg_access_lock(dev);
 	pci_write_config_word(dev, iov->pos + PCI_SRIOV_CTRL, iov->ctrl);
 	ssleep(1);
-- 
2.98.0.rc2.307.g244b56dba8-goog

