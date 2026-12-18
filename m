Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797638225;
	b=PGgJkU+DXT68UfpY5XiyHGcsUkdGGhduUhuaJAMlhMejnY8Pp8ErjocPnx+1kS57cJIp
	 G5J7bp1/hGBBd8w/029p0Sa8HkxhiGSqTkqd92lhLbZbbjnPYId9VBwtreQVVJvcQK6Kk
	 Xjf5HyktxYTKFk543Aw9AJcXhkV3NZMAyF9qwn1VA6IWruVd5Orj5Z+Nk9dhkIjYEFIGg
	 GQeK4/afey8sT4b3gUAKyhz9ByYf349XBaaqiZ1+T9Kij5zvP+NzNTAI5I6FVov/41CSY
	 i7bBuh9JrBg6ugbZsTYQvaYNndk58HU4o/kKYagb8N0NIrt06Pjsn7Zx/sUsI4aTnkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797638225;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=xpu+A406ej5M6vvyjX6prlfKK5uMkHSI9q6VpRRmA18=;
	b=IZ4+ZoO79aALhK59kzhSmPQ/1e2FujwHHKVSzyE2nMdAdnMBvnNern4GVZHPUzi4SVeI
	 oX4UOGL21HR/rwM5LrQohOmw/qr4uWdASL0TpdpLqkw2VzLyY2b2BQEXkUoi9GyXcy8a5
	 zC1gHzpokc1DOhlkno1yisEB+JA2yVGSyJPF+/fsd9VK8ePiB8UlI8UhmtzL6Sxmaqppz
	 ALL3yy/TDhFhdIL/yKL+0V+KSbU3ZmmtsFxTcQrgmOkotNzgxKOldnFErUs/m/kElb8tK
	 WxD5+fAuqNAqV0g1/BMAGbzVsUL2GGP3BjdJw7RNcFIFDzmIhPlzHzSbyfuf8Ui8VaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ILsqaTzB;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60DE5606A32E
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 23:57:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60DE5606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ILsqaTzB
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f0e8bbc7a4so18885ad.1
        for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 15:57:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797638224; x=1798243024; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xpu+A406ej5M6vvyjX6prlfKK5uMkHSI9q6VpRRmA18=;
        b=ILsqaTzBgTVZxHXXI0eg5EBQH+gX22vXXyK9mYDQm8KmqSAQt//CeExGrOhuHflGdq
         Z+DkvXZzUQgoIjUgCPUihdSDZB0e2yidfEsPQwqA3dYUfOiCboNxu7zlFiBN6wZTPr7o
         nixNkr2t9jL+qtrVd2XUPMQxrvNwj7dTe2YH2a3H9KVfKZ+LFWzmSc7b02rhcCQTa7pE
         9g2HRHhmPXsjB/1fy0Hqnwtrz75y94r+VKqNvOoumRegkqNGwfg3GuQQljLbFEZLghE2
         9thjEPe6YGwIJuAM+aNC9fhIgMbwOyoNEu9M1Hb2PJhPSv/VypUdtoVU7BhuxL/163rd
         jmow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797638224; x=1798243024;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xpu+A406ej5M6vvyjX6prlfKK5uMkHSI9q6VpRRmA18=;
        b=qkprPDCI0yXXwyzbOqwFPpBgbv/pm2Dbp/YkXlcSsuFrPEgTMEkRBsrsbhPB6XI6L4
         O8FOwVN772ZrOnlaWpMsKqYKAkWbGgg9N3ow8z4QvFaw0y3XYuIL5Y4RbwZxi5jLHBQf
         uQqEeEYHCigjfpm9rj7o+Kvjj+DEa38a5ZgvJToq1yVu09qmav9xc+MfSUDnEx+DiiBf
         g20KEUXUnh28uY1t8VddEcGD9zpvekLlfqyr5ix1QcOGm+Ha33TxWZqmy5MGRShPaIMa
         CkAVhCNWQ2f650YNT1FwzX5ZE1+bttoUrvm+hqcSu0ZMiGs1YlFUAFdTj4Plw47FhD5R
         8L4Q==
X-Forwarded-Encrypted: i=1; AL+hErHDWf1KeBzswke+L489dW088xsfsfINMLLdOdVnBmxujQ3qTZNvBLJpPXhLIu7etJ5s/Lmxz+teFSc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGeLaQcK9begxfWckRGWdCalow4IuDCe6FDt9WrTYTEd9rt7Ux/
	oPO1DYRFfO5Y/tjI3g1B/u/tCwrg5N0yN0Kn3QP04OtP9jF4EMb+ZRMLJnG1UlEaNg==
X-Gm-Gg: AZFdTZdjtclrZD3/MsDU26V300/BEJSrm5vYE7iCsjOBgmwFHClmikUrsvNH1BnZnIs
	3VhIaDoqT0vXK/bq4uppouR+prCPLP0Y+wJVzUvRjWrHpyar1SRBd1UsxE3ZKUCy0J72lfKJLip
	0DtC652kgfpnRhUNBKdNrDjbdGuBzI5frbEgGfa61hK6Vqs32ylCk2nnXPBA7l4FeZQUy7pj8mb
	CvbbVgmVu4T2rmQrQ5h9zlugBYlY1JM0jnoyEovKEDY223wjYcc+lTwTrYw6BsxGErxcOnKWm34
	kqbb3DVrD80oT8nGBzirCqGnfJC5wdLfAJSfvFFobovS1tAbI6JVWgtqsPT8bS6ISmFUEoqsetm
	C6b+qxIYuPBIULBRm2bOOLE8QIXNorROmpFJklOazZvsZ2FR8VMni/7SzKrqViAFJJBK7MH0PAQ
	iX7oQtQ4i/91ArrvBxMk4eqT21RUdnVl6emLAavoAEV4JK6YMUwTEIdebaW/aVFR1DJXaQzvEzn
	xhLgwC8vitM8z2tfnpQPdecqCpPOf6o7EBM0bGQVwGU4UQuG7vqcU+R7yg6+gw9La4r2cP8r2EA
	32V1y/KvwUCeJvlUmVKpK98UicaeztsiRM3jWhyCNVI7asEbsr2Ccb/sFgidEvZtT7t68hxdiVv
	aVuVRzxj3g7nNaqETthYu6qu7PZmSHML3
X-Received: by 2002:a17:903:1a2c:b0:2dd:8958:f8d5 with SMTP id d9443c01a7336-2f581c84eadmr1105065ad.6.1797638223152;
        Fri, 18 Dec 2026 15:57:03 -0800 (PST)
Received: from google.com (60.89.247.35.bc.googleusercontent.com. [35.247.89.60])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b060bc78sm321506a91.6.2026.12.18.15.57.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:57:02 -0800 (PST)
Date: Fri, 18 Dec 2026 15:56:57 -0800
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
Subject: Re: [PATCH v3 02/20] PCI: Add accessors for the saved configuration
 space header
Message-ID: <20261218235326.GA2113214.vipinsh@google.com>
References: <20261215215406.985352-1-dmatlack@google.com>
 <20261215215406.985352-3-dmatlack@google.com>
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
In-Reply-To: <20261215215406.985352-3-dmatlack@google.com>

On Tue, Dec 15, 2026 at 09:53:48PM +0000, David Matlack wrote:
> Add pci_saved_config_get_dword() and pci_saved_config_set_dword() to read
> and change the configuration space header that pci_save_state() saved,
> and use pci_saved_config_set_dword() in pci_std_update_resource() instead
> of writing pci_dev.saved_config_space[] directly.
> 
> The PCI core is about to change how it stores a device's saved
> configuration space, so code outside the PCI core must stop accessing
> saved_config_space[] directly. Export pci_saved_config_get_dword() for
> amdgpu, which writes the saved header back by hand after a reset.
> pci_saved_config_set_dword() is only needed inside the PCI core.
> 
> For now, both accept only DWORD-aligned offsets within the header and
> are backed by saved_config_space[].
> 
> No functional change intended.
> 
> Signed-off-by: David Matlack <dmatlack@google.com>
> ---
>  drivers/pci/Makefile       |  3 +-
>  drivers/pci/pci.h          |  2 ++
>  drivers/pci/saved-config.c | 56 ++++++++++++++++++++++++++++++++++++++
>  drivers/pci/setup-res.c    |  4 +--
>  include/linux/pci.h        |  1 +
>  5 files changed, 63 insertions(+), 3 deletions(-)
>  create mode 100644 drivers/pci/saved-config.c
> 
> diff --git a/drivers/pci/Makefile b/drivers/pci/Makefile
> index e8d003cb6757..55a32db2566f 100644
> --- a/drivers/pci/Makefile
> +++ b/drivers/pci/Makefile
> @@ -5,7 +5,8 @@
>  obj-$(CONFIG_PCI)		+= access.o bus.o probe.o host-bridge.o \
>  				   remove.o pci.o pci-driver.o search.o \
>  				   rebar.o rom.o setup-res.o irq.o vpd.o \
> -				   setup-bus.o vc.o mmap.o devres.o
> +				   setup-bus.o vc.o mmap.o devres.o \
> +				   saved-config.o
>  
>  obj-$(CONFIG_PCI)		+= msi/
>  obj-$(CONFIG_PCI)		+= pcie/
> diff --git a/drivers/pci/pci.h b/drivers/pci/pci.h
> index 8fc4b18738bf..f703a00a3e41 100644
> --- a/drivers/pci/pci.h
> +++ b/drivers/pci/pci.h
> @@ -267,6 +267,8 @@ struct pci_cap_saved_state *pci_find_saved_cap(struct pci_dev *dev, char cap);
>  struct pci_cap_saved_state *pci_find_saved_ext_cap(struct pci_dev *dev,
>  						   u16 cap);
>  
> +void pci_saved_config_set_dword(struct pci_dev *dev, unsigned int off, u32 val);
> +
>  #define PCI_PM_D2_DELAY         200	/* usec; see PCIe r4.0, sec 5.9.1 */
>  #define PCI_PM_D3HOT_WAIT       10	/* msec */
>  #define PCI_PM_D3COLD_WAIT      100	/* msec */
> diff --git a/drivers/pci/saved-config.c b/drivers/pci/saved-config.c
> new file mode 100644
> index 000000000000..8c0addc496c4
> --- /dev/null
> +++ b/drivers/pci/saved-config.c
> @@ -0,0 +1,56 @@
> +// SPDX-License-Identifier: GPL-2.0
> +/*
> + * Saved configuration space.
> + *
> + * pci_save_state() saves a device's configuration space header, and
> + * pci_restore_state() writes it back. Code that needs to read or change the
> + * saved values in between uses the accessors below, so that it does not
> + * depend on how the PCI core stores them.
> + */
> +
> +#include <linux/pci.h>
> +
> +#include "pci.h"
> +
> +static bool pci_saved_config_valid_off(unsigned int off)
> +{
> +	return !WARN_ON_ONCE(off >= PCI_STD_HEADER_SIZEOF ||
> +			     !IS_ALIGNED(off, sizeof(u32)));
> +}
> +

Nit: the triple negation 

 if (!pci_saved_config_valid_off()) -> !WARN_ON_ONCE(...|| !IS_ALIGNED(...)))

is a bit hard to read. Also, hiding WARN_ON_ONCE() inside the helper
shares a single once-latch between get and set.

Making pci_saved_config_valid_off() a positive check 

  (off < PCI_STD_HEADER_SIZEOF && IS_ALIGNED(off, sizeof(u32)))

and calling WARN_ON_ONCE(!pci_saved_config_valid_off(off)) at the two
call sites would be easier to follow.

Also +1 on Sashiko's note to include <linux/export.h> for
EXPORT_SYMBOL_GPL().

Reviewed-by: Vipin Sharma <vipinsh@google.com>
