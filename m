Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797638807;
	b=DL9yR57wlUrbf1j47m51davMht36JgJTTjGENBVSSoQEO5CNOYZj97N5DNHmkBamKVzh
	 vUWPsUyk/SwkMyf1CyiLUtE24BGOGIEt8V2BbSnBAXqLfmsMgJUslHr8c0Im5bAN/G7mD
	 Xf0guuLJK/dSQdtyjrhxAwcjNeqR5H9k3aURkruV6AeKBxtF4eUuojYhVOt6VZLI34CcJ
	 C55mGPh4/KCGAi4e+fEiximw/ha/GG8RfG+fzRq8iRBo7v/M6tRW0gTSLZNui/fht8wcO
	 QhAcxiL3uBaD0uJbmOJYpWKV4KPINgJcBq7pW/rDK7kF0YJwZLp7keqef4u/1b8p6ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797638807;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=7/hjmJ2KMcjSmpgGJov4UNhYOEpLGZivmyLZFUPhoQg=;
	b=U4t+vj/n2cwpF74ls8Ax5Dr/ga1lgEIKvtu7K6y48+h+yWTGPbCk8soBYI/VFIse2lmt
	 MTCkQvpU6WnNqKHXGkWrWDJamRAayWq2A8Abkm+dGtec5d7vVtq7JBN71OMfG2Ww45e9g
	 qijfI8xMww8UU2I5z6JCYa8fpWcrP5/pMqSco/KRAk9rqKE8wfgqNq61XnaoU0nUacWgh
	 DkYSXg+t58T3yRR1YMGt/Kvii5ARmjwOBJALUU8VjYMehxcQLVNcbbfwue9vXsQPUwROl
	 vxo0LzwtEgfoOsHACMSe+i+Mqstk6kvobm8L3KGpbs7ICD6oTQ8WQK1/699GKtVTu3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FPPa4J1I;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30BC7606A333
	for <linux-doc@vger.kernel.org>; Sat, 19 Dec 2026 00:06:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30BC7606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FPPa4J1I
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f429e7f22eso21135ad.1
        for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 16:06:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797638806; x=1798243606; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7/hjmJ2KMcjSmpgGJov4UNhYOEpLGZivmyLZFUPhoQg=;
        b=FPPa4J1I7WRAZZgy9liHYLr4Z5VG1Kcl30cmzQXdwrxIcV27eFpZLE7Vn0HSyjDo5f
         /ZkSSeIoH2wtVgW7U9yMVVoZpwnVhIVqpXBCVZPBPoogGkn7Wo4oooxspzVxNY7UVQjE
         JXRlgifvnOQAWlvW80fN9iWkb4yvWTEMiPewaQ+L3tmUSa3I+vP0Ou86AJ5JHB1FPcQT
         hGu+40+RNXVMngRy8aVFe4ptwSA8pKPPoJ18LTrUG95VOILbJEVRRhvkZpWpOpGnBFWs
         KrEAIKKo2ap+Tq8ILdaFQcAtFwGsN2USev8bJN9DcoAYUVA7x5iei/coQsBM6kX+hBND
         MIJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797638806; x=1798243606;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7/hjmJ2KMcjSmpgGJov4UNhYOEpLGZivmyLZFUPhoQg=;
        b=EhNEmDe4abKSQ2h/4A2OMNPYmoyGLdPW+XWse+OuC44DoAKcwUw0aRvcICmPlY8SwW
         Z0z68TLb7b68ASqjC2Ys+1GfUdDBK20Mht8ylp3/UEtxlsZmdR3Zym8zyOdrw84qvmnq
         t5NwuOcCXkemgYPlc19xe27FrpbnajsKBImTnWOnN7YA6m2bPWtxxf7hG6QIhUty/qOe
         q7xqxcjI2wXvv+EMkAQGfZfWQr7m+G5gWQGjSXUWZg0N7yrxJ6FNvkZyg4VoWEhgcwYc
         HKcU9OgQ80m6d0GLAeKSa7vkdHIF61uGgyXx+dCie0s9dO7UW88vlsRQP4O/UlDIskyt
         RRCw==
X-Forwarded-Encrypted: i=1; AL+hErGB825cxA/45bOeUtj1G/wMuP5DwzAl0yvXVRycwm9ZXhW0XSjI3BtssUeysKfJZ6uSQGObnunalLo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEIWrelOshbr7ejWr6opCFBVS+P1RiU1e4+f2PJQ07OCmc9XygZ
	9kbbJbm80trMwmbsy48b+tAtKrLdWwLh0Tb1jYUaCSuL0yPSeKXO93ZPb8oHehBhRw==
X-Gm-Gg: AZFdTZfICrpNOsdZ1PyUUZo4MVyLC5SygiqJw9SRZs+eXfcy5FGKa2KTGDMYlkoQrN1
	huhkESXxqBxASsmQNVQDSePo+rm9f8ZVrRyFY6a8MbIG0sKU9AYLRjinFbjI5xkXZ3MjI4x5TnD
	BsoF0sWipJ1SJ+vKs8m3Nfl4LHK4BQm8Jf4NJr2uRMXbk4gv90Pdia4LPFg5/9GIW1GbwpowYxK
	WX/QP1HJmXn/PWOJaIlwvtKJAYiU54mZN9aJYkhHnXjHfhTNFiSP4+qruDODmmpGsm9uOhFzAvH
	jW5yBzDerKTo0IcWbuCOstww+xZP8fKPjzxE+CiDFWIkBfII/461weuRywebl+z1nh0mCO8+iQc
	7YWUoLKss0KTBMitnDiwY/C0Md0aSEwWuOwm7M8p/Tob7OuMFWsnkhdIQw5bjyKX7yYBx/Q4rGw
	w5zvooluxYmrWT9lDogiU9zDnM5QzwAo/qYoQDdiC36bAEJwuvMMeAH8TbzOzHEBnFXX/7j8IoO
	Qlu3PVC4LnJF8hAMdeR87WOHFu+WI7h9j5j4yKA4bKANxQoaQajnEj+vf9rLTZZCBKml/9RR5s1
	2Jztk/cORC6i48udAVsIeht05H73g11m8AUZtZ9ugKJyXCAzo6NPaq1iue4fiPSkMEr3qmRdSch
	4MXmRrNG4lN+C
X-Received: by 2002:a17:902:ef09:b0:2f1:b88d:c4a7 with SMTP id d9443c01a7336-2f5858606a3mr943815ad.33.1797638805966;
        Fri, 18 Dec 2026 16:06:45 -0800 (PST)
Received: from google.com (176.13.105.34.bc.googleusercontent.com. [34.105.13.176])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b086e607sm337062a91.7.2026.12.18.16.06.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 16:06:45 -0800 (PST)
Date: Fri, 18 Dec 2026 16:06:42 -0800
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
Subject: Re: [PATCH v3 03/20] drm/amd/pm: Use pci_saved_config_get_dword() to
 restore config space
Message-ID: <20261219000622.GA2160699.vipinsh@google.com>
References: <20261215215406.985352-1-dmatlack@google.com>
 <20261215215406.985352-4-dmatlack@google.com>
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
In-Reply-To: <20261215215406.985352-4-dmatlack@google.com>

On Tue, 15 Dec 2026 21:53:49 +0000, David Matlack wrote:
> Read the configuration space header saved by the PCI core with
> pci_saved_config_get_dword() in smu_v13_0_6_restore_pci_config(),
> instead of reading pci_dev.saved_config_space[] directly.
>
> The PCI core is changing how it stores a device's saved configuration
> space, and saved_config_space[] is going away.
>
> No functional change intended.
>
> Signed-off-by: David Matlack <dmatlack@google.com>

Reviewed-by: Vipin Sharma <vipinsh@google.com>
