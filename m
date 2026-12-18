Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797553298;
	b=Q8aVZpCl3JKtmemvtLf3oi9zeLjf3Dwtw4ATOHyQVGE89sMAaXr9iBNLbje1YxTCFpV3
	 HwDPm82oiJ5wIgQdGbMk3x65NDq3ZCSM8lVBFbwdt/Lf/KtCdmeMtAInpMp9aHeU40knH
	 g2/Jhh0ruFsaJ0nRE7890o5IMR5qbIKcW71kXxUZExVceann3j+pb/Y7J5xNpiZOa+Y9H
	 AFqY6kse85Ru2h6T2bCc/38GaJZ/BnfGV2ZT+aDiSPoT28BaSONPWhuvFqKDyACjGdO8A
	 4Th/py3hrO5QrR6lasOpJmXvsXKi4jS7qKj+sVR37ZmgXl+UJVbhV8i9hUu526D7kFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797553298;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=8PbdYpqzFT12jmfkHAZRqmxhjFatPuikHsCUngkati4=;
	b=x9bIh3B2pdM7XU4ma2MKnlDnttYzKl6sLhM7LSDNo7lBcaWHwirL4yMkbhWVFGZ7irt4
	 Mwkq4hlVlFgkRfrqXmPuQRFw6YyUQFfOoaqIm9a/vqG0evhH6TlTAq9JfiVF5MOzSCUAc
	 MMUbVOYJFStQTMAt3jeu1ECzUfjRfZruAwQ6xSI4mkamZSAZqDdrxFeUa9XUQE+XXm/wp
	 Wmun+CYw75pT/UbWZiaWREZwxNSyssE9Izw50SkD6BL/fL8psc2mQOfDf48vJ1x2cqS2S
	 gwYx8oNfOFnvTyd53yzXatO/L0F79tBaPpHjeLvxIE5/1cUEAL77mBNcdaoHAdf9skw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="LmnHv8/v";
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74223606A32C
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 00:21:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74223606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LmnHv8/v
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f146d5607aso36285ad.0
        for <linux-doc@vger.kernel.org>; Thu, 17 Dec 2026 16:21:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797553297; x=1798158097; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8PbdYpqzFT12jmfkHAZRqmxhjFatPuikHsCUngkati4=;
        b=LmnHv8/vYJ74K86EGdNVJwJTf0jS07yFGnF5Q9NhbpeiEdbvoUoHz7gg5Hwd8FUOli
         z41UfxbYL3FxgLg+N/mJpXdfBaab0VSPgboV5vFCS9f76MtyNTZOwNB3ZTiV/ek/fKNH
         DZ+p2/MT6B+VTJTEWnUele1JiKjw1XhRN8uDv5fppyKxhKc/4DEou4sg4JtGWeMV8Jf9
         Kv8DLKSKunn7jISLTuI7Bfn0ms++WEngoyzcgI2lVoIr/gYSInlqmnab1NchOkYW6KHT
         wOq/JdtD2627nbcyVZCQiX8tWqGbZHw6rHyUzKjJODBVRDuAsG8jgHsnr7f11yAqNNbR
         hk5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797553297; x=1798158097;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8PbdYpqzFT12jmfkHAZRqmxhjFatPuikHsCUngkati4=;
        b=Bx+Ed9W47dmphMcm/15h2RycItIxZx6D7Bk3Id7H1tob48QASHXOpJm33b4NQ/vKRJ
         qyutZ/lAcaDPlbksnPFoDClGM/T5hAHkspxndIv39WsK/+Pqdr8YbKk/tQomVKrJKWjx
         Jbb4S5pUNySY+7jnik07zXJj1SH5RZ1wu0SxhzzpoJQWf+j47AnXUjrxbJzq/C34oOft
         eMmDADEPc48eDHhPsKnQYzB1xwQh0XiTXybJ7cuC9w4ROcyGtK2cIdLSKgXXUQI5wLup
         DKtaWIA+kUy0GrIWjUWkpzgbCqp8i1U1VIOVF1xAxDdmwfCoYXkMyX5T+DHawEbSmsBx
         Xy2w==
X-Forwarded-Encrypted: i=1; AL+hErF1YIytc9AJ3FXbGFQRmpYTvGDP9WPFC4ee3RQcjedVb2GiwyLOPpPExkPvMmIHMYRVatuqDM9kPzA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGfCLZ1JlxLhi4s5bTNLpqPiWJEuI4G7yzWCwAoRGTo87x88PQj
	c8mmVbzg3XdmUhVV1sj+d1qJTblK/onKtv/Vp2cBsz3cqzIAp48ZHCBSTgd0xK1eEg==
X-Gm-Gg: AZFdTZeTrbKJAMGAmkKLFRA3v61LkRg7EmRgrdX2bCFZj/XKoOP+vZtt19I56EYFMb4
	KtCvA3hJAIDYvYIkQRO52xDuPGPA0iYxEkYDdw7d4XAvK4fycsvho/GScuyb/BEmZ9zpLHD71g8
	gV6IGb758G1MT6glGSHBtnQoiFLx558nqAMyX0BtW3wQNTdhlj2SzMw5wHJVvmRbfEuZH6co425
	T2lPqJhxgr+pOciTBREgT21L4kd6eRK+BWHhPg4ERLIvvdbkwHrG9qG/mciMtOt9Sqx1n37JnJs
	jEfQ8b+Rk96qyyiMFKH+0InypqTp8BLyYH1GReIbG8lQD9bW67WVsiTxkQsw7ZX+ymjNTrQhDbd
	RuP6ZK2kUSjkfnH5OPUrThbKgHGPVYiKIdf8ogixWORQl8wavOPyKbr34BzB/AmDRPkjvS6bs6i
	6+ezyvXVXfZBBrVBkiC9MukDhKA/IsttPSPW0ZMeeN564bq/g7TUxq29PZua6VySlSU4P3VBZU2
	nbF1GsooLTF7rxORhGcJ2RRHVr0T1ZJKwRuyERHtVNe507pq0imi+vdT/95fA70BlB5MU5rIBZ8
	NDJqhcXH9JNkx2DdwIOgSqaekoA2i065nKUFZYC2V3mdX7GAcu9zgdsw3mPzg/HU5+6d1TT55pP
	PC1GwsLY1kRTj
X-Received: by 2002:a17:903:38c5:b0:2f1:b890:506e with SMTP id d9443c01a7336-2f56cffab20mr249065ad.21.1797553296242;
        Thu, 17 Dec 2026 16:21:36 -0800 (PST)
Received: from google.com (176.13.105.34.bc.googleusercontent.com. [34.105.13.176])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9893b2baasm853756a91.1.2026.12.17.16.21.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 16:21:35 -0800 (PST)
Date: Thu, 17 Dec 2026 16:21:30 -0800
From: Vipin Sharma <vipinsh@google.com>
To: David Matlack <dmatlack@google.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	linux-pci@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, linux-scsi@vger.kernel.org, 
	liveupdate@lists.linux.dev, Alexander Graf <graf@amazon.com>, 
	Alex Deucher <alexander.deucher@amd.com>, Alex Williamson <alex@shazbot.org>, 
	Bjorn Helgaas <bhelgaas@google.com>, Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>, 
	David Airlie <airlied@gmail.com>, "James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>, 
	Jason Gunthorpe <jgg@nvidia.com>, Jonathan Corbet <corbet@lwn.net>, 
	Josh Hilke <jrhilke@google.com>, Kenneth Feng <kenneth.feng@amd.com>, 
	Lukas Wunner <lukas@wunner.de>, "Martin K. Petersen" <mkp@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Oliver O'Halloran <oohall@gmail.com>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Pasha Tatashin <tatashin@kernel.org>, 
	Pratyush Yadav <pratyush@kernel.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Samiullah Khawaja <skhawaja@google.com>, Shuah Khan <skhan@linuxfoundation.org>, 
	Simona Vetter <simona@ffwll.ch>, Sourabh Jain <sourabhjain@linux.ibm.com>
Subject: Re: [PATCH v3 01/20] scsi: stex: Don't use
 pci_dev.saved_config_space as a scratch buffer
Message-ID: <20261218001952.GA3725165.vipinsh@google.com>
References: <20261215215406.985352-1-dmatlack@google.com>
 <20261215215406.985352-2-dmatlack@google.com>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215215406.985352-2-dmatlack@google.com>

On Tue, Dec 15, 2026 at 09:53:47PM +0000, David Matlack wrote:
> Save the configuration space header in a local buffer around the
> secondary bus reset in stex_hard_reset(), instead of in
> pci_dev.saved_config_space.
> 
> saved_config_space holds the header that the PCI core saved with
> pci_save_state() and restores with pci_restore_state().
> stex_hard_reset() only needs somewhere to keep the header while the bus
> is reset, but borrowing saved_config_space overwrites the PCI core's
> saved copy and ties the driver to a field that the PCI core is about to
> replace.
> 
> The device sees the same configuration accesses as before.
> 
> Signed-off-by: David Matlack <dmatlack@google.com>
> ---
>  drivers/scsi/stex.c | 11 +++++------
>  1 file changed, 5 insertions(+), 6 deletions(-)
> 
> diff --git a/drivers/scsi/stex.c b/drivers/scsi/stex.c
> index d4899816f7dc..7f14eeab6d18 100644
> --- a/drivers/scsi/stex.c
> +++ b/drivers/scsi/stex.c
> @@ -1306,14 +1306,14 @@ static int stex_abort(struct scsi_cmnd *cmd)
>  
>  static void stex_hard_reset(struct st_hba *hba)
>  {
> +	u32 config[PCI_STD_HEADER_SIZEOF / sizeof(u32)];
>  	struct pci_bus *bus;
>  	int i;
>  	u16 pci_cmd;
>  	u8 pci_bctl;
>  
> -	for (i = 0; i < 16; i++)
> -		pci_read_config_dword(hba->pdev, i * 4,
> -			&hba->pdev->saved_config_space[i]);
> +	for (i = 0; i < ARRAY_SIZE(config); i++)
> +		pci_read_config_dword(hba->pdev, i * 4, &config[i]);
>  
>  	/* Reset secondary bus. Our controller(MU/ATU) is the only device on
>  	   secondary bus. Consult Intel 80331/3 developer's manual for detail */
> @@ -1338,9 +1338,8 @@ static void stex_hard_reset(struct st_hba *hba)
>  	}
>  
>  	ssleep(5);
> -	for (i = 0; i < 16; i++)
> -		pci_write_config_dword(hba->pdev, i * 4,
> -			hba->pdev->saved_config_space[i]);
> +	for (i = 0; i < ARRAY_SIZE(config); i++)
> +		pci_write_config_dword(hba->pdev, i * 4, config[i]);
>  }
>  
>  static int stex_yos_reset(struct st_hba *hba)

Reviewed-by: Vipin Sharma <vipinsh@google.com>

