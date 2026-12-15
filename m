Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797371652;
	b=4ovSzYhanGFHZz/BGTJJbm7p8aSVjhbKoCkGKs2oZoqwJoBgyXBnpMLHZUkljYJ3k9ii
	 FEQfVj2TYoKyLenY9UgBcRFDC5ulUz1vsG5Mdq0iUO5PHPqOxifrgsjqOAT/Up+gRd7FI
	 drbKp5RCy7QkF+/ERtsGdnB8VI/8f/D//HY+A1cTU+eKYG2FJFFXO2JEd82FHBRo0QUxR
	 7Q984G9Y4O7wvKN1HS3ajZF2pIaS0OaKBslMnZzdWcYRPe1hf9duCEdn19NewlL0/ZF1L
	 hJS8qKigb9sx4T+kOBw8ZwgQZKmh9iUxghUfeZ/qUTZaVf4iIDMK0tPUodjnKhEc4Kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797371652;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=HzB1MlExyyoIIzqB50wBJtT+HkznVWyviqycl5BI1KY=;
	b=F9N1lDQxftHvbmtQbNbC/oZpkyaJnzoR1+gR30fJ0GJ1YN4CKVuyrvh2cu47zw9ozGy/
	 AhfsgaB/zVAFsfYj3SAbWesZpIjR44UCUj1v2gjywmH6hTZyI+8mcaXqAza5KWkeaJ3hw
	 nho9MsQ1dPahNo4TXnjRNBWToZYI4XwHyT5q/AV6qXXadR1pd/GcDixVPQMtHkLrSee7O
	 ZODzmg6U2xEYS+qVc/AYxZANA44rv2aXvZhXVNIFJpsZVtT1o8O6h8YO9KXu9gS+SZ8C1
	 CWiSL8qd+cGbS/jRMMuPrcXW1AjP/50A7glCkg8yDcAEVFIG5AEqzHvXcwEqZDkYl3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UIKS+5ze;
	arc=none smtp.remote-ip=209.85.161.69
Received: from mail-oo1-f69.google.com (mail-oo1-f69.google.com [209.85.161.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DBDE606A332
	for <linux-doc@vger.kernel.org>; Tue, 15 Dec 2026 21:54:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DBDE606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UIKS+5ze
Received: by mail-oo1-f69.google.com with SMTP id 006d021491bc7-71c802b53deso1018011eaf.0
        for <linux-doc@vger.kernel.org>; Tue, 15 Dec 2026 13:54:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797371650; x=1797976450; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HzB1MlExyyoIIzqB50wBJtT+HkznVWyviqycl5BI1KY=;
        b=UIKS+5zed2CMqhKxdKAP+LZBM8LnrWjzgms3e1JtY4jkojSAFzfQpxLUetrQXN6A6S
         nii3/qu33rR9cEakCN41X+khPCijVXgw1N/rUt7QZynqblneuP+p9Xudj+/tZOKNWQQ5
         ll0WrbPRzBk2TQKPtQftfsywklc084EWmAZHlvmZSf9o8IMq0ZwfzIa8yf2FHwk3xRsA
         TR/gFtgWC6srg6LIVQ6hl9JFdUtBspwOprlraMncBITKNJNJu6DWCW22PRoVhJ/abFUq
         cSgcCMAeVJhKloVYg7PvH3WmbkhKTpQOD/qdEiiVvTGmV635JK5pdmbgz4XKm6wDUYia
         H47w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797371650; x=1797976450;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HzB1MlExyyoIIzqB50wBJtT+HkznVWyviqycl5BI1KY=;
        b=K8cBqTTZl4L2r5rqq4Dzu+rDqGhaIkOTjq/+P01vZZRkpi4AFRcBXXoUOqg7uuKA91
         NbwQXAFr7JGKz7Hlcf+J+KG/dAo3aSoQAwkFlGwB4B81hYUbnQ3nwQbOg8Va0+kVrfyM
         rRtLUjRDdxy76PpFWSIUpgzbdh3/nkdql6+eLUiubYQwtsVGLHC5wJqZdhOT9tQDol1v
         YEaGlfL+YkPHXzYkGrVa94BE76jXLM1gOemPURa5+81Q8ENcgSrUJHxUvaSeZELSQR9Z
         qeLoY0tILj0OHKfhM4JaIeYAGxCS2mpGwXbvlupwC9iQizpsX9O15XlIDp9Z/ho/1qqY
         O58w==
X-Forwarded-Encrypted: i=1; AL+hErFdWM4J8hCLTDARTubZzs+0iOgNUy0fH4XyU5PJveUBqjbchDrhR60H0WiIGOnSl+FQJUjOIhiheyA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEfVZ+DDrdLJxJtbh5qAUwd8qBmGmWYyel0e8FSZ89GfVAU9OGE
	Yb/Vp3QEG5lU9p7ed5yJEV+eY45n4LpsRw4iJi1O72uFfgODSJuJ/vmKRXyY3g4Isa6zAsfBUrQ
	YABt1j/3PPIS0Dg==
X-Received: from ilei19-n2.prod.google.com ([2002:a05:6e02:61d3:20b0:54f:e2c8:e431])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:c753:b0:71a:fb34:af74 with SMTP id 006d021491bc7-71ff1f25680mr75221eaf.27.1797371650438;
 Tue, 15 Dec 2026 13:54:10 -0800 (PST)
Date: Tue, 15 Dec 2026 21:53:47 +0000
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
Message-ID: <20261215215406.985352-2-dmatlack@google.com>
Subject: [PATCH v3 01/20] scsi: stex: Don't use pci_dev.saved_config_space as
 a scratch buffer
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

Save the configuration space header in a local buffer around the
secondary bus reset in stex_hard_reset(), instead of in
pci_dev.saved_config_space.

saved_config_space holds the header that the PCI core saved with
pci_save_state() and restores with pci_restore_state().
stex_hard_reset() only needs somewhere to keep the header while the bus
is reset, but borrowing saved_config_space overwrites the PCI core's
saved copy and ties the driver to a field that the PCI core is about to
replace.

The device sees the same configuration accesses as before.

Signed-off-by: David Matlack <dmatlack@google.com>
---
 drivers/scsi/stex.c | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/drivers/scsi/stex.c b/drivers/scsi/stex.c
index d4899816f7dc..7f14eeab6d18 100644
--- a/drivers/scsi/stex.c
+++ b/drivers/scsi/stex.c
@@ -1306,14 +1306,14 @@ static int stex_abort(struct scsi_cmnd *cmd)
 
 static void stex_hard_reset(struct st_hba *hba)
 {
+	u32 config[PCI_STD_HEADER_SIZEOF / sizeof(u32)];
 	struct pci_bus *bus;
 	int i;
 	u16 pci_cmd;
 	u8 pci_bctl;
 
-	for (i = 0; i < 16; i++)
-		pci_read_config_dword(hba->pdev, i * 4,
-			&hba->pdev->saved_config_space[i]);
+	for (i = 0; i < ARRAY_SIZE(config); i++)
+		pci_read_config_dword(hba->pdev, i * 4, &config[i]);
 
 	/* Reset secondary bus. Our controller(MU/ATU) is the only device on
 	   secondary bus. Consult Intel 80331/3 developer's manual for detail */
@@ -1338,9 +1338,8 @@ static void stex_hard_reset(struct st_hba *hba)
 	}
 
 	ssleep(5);
-	for (i = 0; i < 16; i++)
-		pci_write_config_dword(hba->pdev, i * 4,
-			hba->pdev->saved_config_space[i]);
+	for (i = 0; i < ARRAY_SIZE(config); i++)
+		pci_write_config_dword(hba->pdev, i * 4, config[i]);
 }
 
 static int stex_yos_reset(struct st_hba *hba)
-- 
2.98.0.rc1.299.g237ac43ce3-goog

