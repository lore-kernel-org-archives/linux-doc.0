Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796404866;
	b=D52VvcGFOBBXy+yIT7wsAl7vSRPcQrKgo4ipEXP9mpe9Dy6RJfcgFMZrbPq7KWAsK0sd
	 0VJk+XlNEsxfgew9W0Z3freZbQRc3AyCQ6OS8HSMomElFWTbejcd3+0UpWQv/bqyesNL2
	 4fIALd9Ra+u0VkQAGj+ptgTvVLVpzEaWh6tONEqjhzlnLJguRBbdgXpY2lvP/oT8Pp/AN
	 Al2t3+CspOp/qFiiy5SalKqzjCdyNCHks6mLwf6y6qQ7FhvgWWwAzPjdcl3tXLcijXBEg
	 vdGVunzq/XfT9n8vjIGPkBJK+2HTtwGxMv1GmsNkUdN9R7SVyx5boqMZrexUO1TCWpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796404866;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=SgTdisw4weFFU/SSoSfjlYvmRDI0fwmEGIQGk60hXDA=;
	b=pONhS6XF9AaN/zeoempJCOwZwrl00aO/ARfLRRqF8ht75wJFJowtXyHq3ztv/NhLxkoK
	 xFqptNMtAc1xuNm7QS+9VP2JeA1EtFXu1kB7olrsBH38I5DKwkZUqER4/2Pl+oOnJkVpu
	 RiqpsvJr75DnYggZuL4R2XwCLVT/CEth5/7oJQJbQdVRtITJWnSGLHkVbZX2Y+kYOv/X7
	 bIzJNxuWR1+lPnxfh2NVuQai2z11aEHxCuJhkmFZ53kFD368iV357Im19/voi9quggk6R
	 ySN/ClcfxehiSORBo3AxFPeYudHTibNTHmyEXPlcKu3v6dVS1vju0ujR6Qf1+f17hsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=gVMbjoJi;
	arc=none smtp.remote-ip=209.85.167.174
Received: from mail-oi1-f174.google.com (mail-oi1-f174.google.com [209.85.167.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47F53606A32D
	for <linux-doc@vger.kernel.org>; Fri,  4 Dec 2026 17:21:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47F53606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=gVMbjoJi
Received: by mail-oi1-f174.google.com with SMTP id 5614622812f47-57f16997391so721585b6e.1
        for <linux-doc@vger.kernel.org>; Fri, 04 Dec 2026 09:21:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796404865; x=1797009665; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SgTdisw4weFFU/SSoSfjlYvmRDI0fwmEGIQGk60hXDA=;
        b=gVMbjoJiaei1pmZEHL9sWTcXCM7wfnTvv1VqqoGecO7yJHYu3K0z2Ubw+sTTUEOjt4
         rXp9QEaR09zile3HkpUv3mN4K5+o9MRvsuC2qZ24c1VAEU+PojGwaC2mv8ZdFaMhhbBi
         wf8dMFWSvqPvXqdsxrJJitBB5vHXF2iSDHpfD9SVF3UzoaNujswBYPRHtuAjmiX0sLp4
         NSywXN9LiMR5h+U9YGZjF18aBgmWB0B/f2zjxSyA12uiu4rbA5swrJwOusYAXNRa2rdI
         djnU3mdK1N8cMECzb9L6Hfg1Or1lbnAbsoVuzAhBE+aYCe05uo4gZvOSuGrZnbBZY+HE
         in7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796404865; x=1797009665;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SgTdisw4weFFU/SSoSfjlYvmRDI0fwmEGIQGk60hXDA=;
        b=sfDUBvLu8adxFMmSH27iWYQnJVIfLYM2kx4dB/woQudhj9WmscFA42ytSiSz3WB1iy
         gJhHxxBLSx0Eab1w3+l4wtgJ0yYKpTCrJOQDRxaD5r05vBlsTtVxMYFRPhuI8QtNw8hU
         6KHUe1w6Yyje1eI5cHMoSoJ+cHOc7dLwoTcq6pIBY9gP0VsTSAssQnh8/Om1yoZRGUEH
         3pG0YrGs2zCCnAu99grlU8OKi7N80/i7/2sb7ZdPryPa/NQC0SHqGzXb3TEiSWkkOB5F
         uIgRHE08bdy8pZzD6jaZsJPh4q0sdaqw6wwIz1t4XPzgJI8Cl1fSOo+Zj85arlOEvQrw
         Ofyg==
X-Forwarded-Encrypted: i=1; AL+hErGaTu4rbJ7Ke7SQhrhvkV2ZOAUtp4Vv4FLeqp8+BTry6CYNi+FBwctk+WwVYHT7C04AmZmn3rEeAQQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Cl72+O8VE9o2M0xrJrpU9q8QFou+YhYrZM6cT6DIas5b762gW
	F+4GC3HN42AuQ0mOuqHm4dgW2DI10izJNh1IA6tpy2LbBtUYFJqHZlZoWn3py6tkAf0=
X-Gm-Gg: AZFdTZeQ/jG03C6XRnzu082EE0JOdNlprnvOSerqezFBhD22soJUU/ooeZim/QtSQD1
	Ui2UWmSUpAH3+Fuv7q2EFjJO/t2Obhb4hd/JxAY0za+64IyohRw0ILj9isP4wfHFu5HarL05d5H
	quQYIbuJ6luYZ+OcyQ8vSxJzzYLRMKkvvNqzJ9MHHrB07jdGp4cGE1bJP/hTwk/j7ixkqjB0Iha
	+86oob4B9KJ+Q4DzM3lemZ22Q2sKg9uJIZGt0U/9aj6KEw9Z+jeurzX6tTN6UXpkFDdWfm5pnQD
	sy6oqZS/MCNmoWy2dzZV7eZBe7Yh4fahsJrICJZtcRWZlPMXtop4oRtc9qpoYq4NxT/BIx5SK9E
	gSJGbLqpvJ/ZQ5odmFD9gFWNeQZMQCXRQ4x3Gw3wTxgkVkM+L/iLsBSv50+/8+mpXQwG4gSlEJq
	sWQGg0Ko+RFF35rl3KELo5rsR/i0UX+FCMLDV7QCGpF6xu+W/E3hGjOTorVYfMFCbxHhDo1FWq0
	G8iuRYP/IVT+Xifuo0oC9V2Lo9/AkI0e53WP6L3J58w94EJGG9LFf40FgkEtFVOeBXWh3NRqtMG
	tg==
X-Received: by 2002:a05:6808:1a1e:b0:577:2888:47a6 with SMTP id 5614622812f47-57f209213a0mr2240341b6e.66.1796404865168;
        Fri, 04 Dec 2026 09:21:05 -0800 (PST)
Received: from ziepe.ca ([130.41.10.206])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f6a839csm2003312b6e.9.2026.12.04.09.21.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 09:21:04 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xZWxy-00000009m4R-2C5O;
	Fri, 04 Dec 2026 13:21:02 -0400
Date: Fri, 4 Dec 2026 13:21:02 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: Jiri Pirko <jiri@resnulli.us>, linux-coco@lists.linux.dev,
	linux-kernel@vger.kernel.org, linux-api@vger.kernel.org,
	x86@kernel.org, kvm@vger.kernel.org, linux-doc@vger.kernel.org,
	david.quigley@intel.com, lukas@wunner.de, ksinyuk@kernel.org,
	rodrigo.vivi@intel.com, cedric.xing@intel.com, sameo@meta.com,
	drdeeglaze@gmail.com, James.Bottomley@hansenpartnership.com,
	aik@amd.com, jpiotrowski@nvidia.com, qinkun@google.com,
	pgonda@google.com, jic23@kernel.org, alistair.francis@wdc.com,
	ankita@nvidia.com, suzuki.poulose@arm.com, kas@kernel.org,
	rick.p.edgecombe@intel.com, elena.reshetova@intel.com,
	dave.hansen@linux.intel.com,
	sathyanarayanan.kuppuswamy@linux.intel.com, peter.fang@intel.com,
	jarkko@kernel.org, zohar@linux.ibm.com, yeoreum.yun@arm.com,
	dave.jiang@intel.com, nik.borisov@suse.com,
	sergii.dmytruk@3mdeb.com
Subject: Re: [PATCH RFC v2 3/9] attestation: Prepare provider and instance
 core
Message-ID: <20261204172102.GJ1074888@ziepe.ca>
References: <20261113160838.2512652-1-jiri@resnulli.us>
 <20261113160838.2512652-4-jiri@resnulli.us>
 <yq5awlpp1nre.fsf@kernel.org>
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
In-Reply-To: <yq5awlpp1nre.fsf@kernel.org>

On Fri, Dec 04, 2026 at 01:27:41PM +0530, Aneesh Kumar K.V wrote:
> Could we also avoid taking ctlv->registration_lock in ctlv_device_add()
> and ctlv_publish()? TSM drivers may call attestation_register() while
> holding their own locks. For CCA, registration holds pci_tsm_rwsem, so
> taking registration_lock here introduces this dependency:
> 
>     pci_tsm_rwsem -> ctlv->registration_lock
> 
> CTLV operations hold registration_lock while invoking callbacks, and
> those callbacks may need to acquire pci_tsm_rwsem, creating the reverse
> dependency.
> 
> I think we should preserve this lock ordering:
> 
>     ctlv->registration_lock -> pci_tsm_rwsem
> 
> and avoid taking registration_lock during ctlv_publish() and
> ctlv_device_add().

That doesn't seem like tsm is using its locks right. Lets not create
another rtnl_lock :\

Jason
