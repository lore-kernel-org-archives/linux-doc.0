Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649379;
	b=TXSJsvYTkDUI8JUsWRAiRuTUGxVeZGhk2e8VxwaTWBC5/+5whCJLsJ1+03LmqzrIcf2H
	 AZFfQ1R0Eim4+0/ZvKVxG8KCFJc+x/9miRBSiPNQDmVemhD4Nww2MJkj83Xqll6YuLHn5
	 srN/b3hiwUEEUxhjQ9NKOV3vQ8Z/tWSCWA0uoqmg/iT3zCJRdBQ5rxgBmWhdfMg7KJah7
	 8uHjEj8TqeBf2vNusFkEEQ1yi8vhWYd1F/CrPHhkFBfhGtIFax3JWj0ocXGTXg9uVKzyB
	 Rk3+BO/qtn6sqjRqHHVNXO8xC8GPsFgwxi1ltfHEV4CdirprVAtSyAMo87eaveiYkIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649379;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=yz2AIXbaXHV76ST4KcrvCQDksloRlfvK23Wb0L1oRaI=;
	b=DuYDkwgx5/TpvB/ebwbIdEB/aiD4TSBL2Vq30IwAUH3qf/NLUFjHrw8rEUfkEXfRQI7E
	 wXSPClQg5w8b08durxv2MW3Qr0YDISFkXTjRpwCWuTiQanasF1AT6/teNL0iaPMIsWKsX
	 kUckCX8JOpTb0qJN3uSdn3hYAg6qqXZg3SfmyiuWGYMlKi0Kzw7azf1Hjbn5RQoc/B4pK
	 HVPLYk6ZbbrGPgpiWjHsKLddCVT9yzpVjqGAE7jLsfxft2mcJ08JOOumDzJZKKewMjyyc
	 1FgBAEd7kNZuLtA2QVe2RQ6bDGlSHSabkncZ4HH0ERNU/xNQU+J/LKA0Y8p32+kFS3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=resnulli.us;
	spf=pass smtp.mailfrom=resnulli.us;
	dkim=pass header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=hh3gQk4j;
	arc=none smtp.remote-ip=209.85.167.53
Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com [209.85.167.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2CA7606A322
	for <linux-doc@vger.kernel.org>; Mon,  7 Dec 2026 13:16:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2CA7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=resnulli.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=resnulli.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=hh3gQk4j
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c3a343c47bso440110e87.1
        for <linux-doc@vger.kernel.org>; Mon, 07 Dec 2026 05:16:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=resnulli.us; s=google; t=1796649376; x=1797254176; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yz2AIXbaXHV76ST4KcrvCQDksloRlfvK23Wb0L1oRaI=;
        b=hh3gQk4j4uhlCWdjsEyn+ws5HQSz29roGMgvrQ26JGZHJivInpT/lulAUuFXvxF9n8
         VHXRrWp4q/Z+S6UiCaM3d0w2QS2bsK4dpAyL7U6O3KAiyVpVUTuG/HfTiP0w08nzPfv1
         Js39E6hyEgcGL3ZastPBw02QzQddxe+0pwOggHRHza5ocQUtu6q8uwc24WfvAe+pm8m+
         5Zt0yXahM4U878hR8aONA4tBqpPknk16OZelAz8I2Rna+6mQ/YIASAomGMPp/pJXg+t7
         /R/LU7/A3QWdaCu2SuMrCIRaxWyvCXb5d8umnZkZnfRu09g4zyP7N9df7GDr761X7Jy7
         EzHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796649376; x=1797254176;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yz2AIXbaXHV76ST4KcrvCQDksloRlfvK23Wb0L1oRaI=;
        b=LKdLc9h1Arx3kVm/wk4P9jYM0jhMjU994JKzBO22FCe3X0q2b9EIaZ3c4IMa6tmu89
         R+FWRbxdltLoEmBJj4cAz6RokOZmNFXLpflQ6Kl9Q5Lpw7sdcvKELExKqi23ZSB1sYR2
         CKvCpnKcKXGCm/N10WSc88fAQNjM/4rGgIwGLofzVPEXF/8hppJG2MplzGdpzVqNd4m4
         N5ihZQ4xLfjo3d8kcoz0E1nNhSyPHK3Prv2F6UTQXPteRJFfxKyDGzE4RnVLv8Ee3JAO
         vTTCMMIZqTbh1BbMdqqCv6rsTQAWvbZZwKphxe15IaQ62CzC/3w5aSw3ZjoaVZl308RY
         FQNg==
X-Forwarded-Encrypted: i=1; AL+hErGTGBWfI8go0na9M5mTYbRPj+HQlRyvU8OFUx4Y3BE6l64Dqo0D7VUQ4Sr1WoUbbIBMJV8MqitC1dw=@vger.kernel.org
X-Gm-Message-State: AB4q+uG+5ItdmZMV38pNyWaSRsu6BjdqfBzYDiRfIoy0pTLYbFrt0ifA
	NDKfToRxaWNxhyAEjBZ3jGDPPjEgGAdyFyxYFcXQRjN+FgZQGjyiWjKbKov/S3c/AGw=
X-Gm-Gg: AZFdTZf3YOZFn+BcvSzh4rs6p6WovJVrlf762I5voflR4kW9hwNQz4APn0Gv+nthTw3
	LHUKmY41aqVLXkg47d/Q7k4VuiPmxXRJ7axmLKLTdhcgC5feayHUg8ELvBulfRmN+V9vzKjJKsm
	vxHS7eI6LMuap/PITsE0Hc1AfYblU4CiA1xzM6PJz7kdm5wc92B/vCb84hOOgHCUeLXdsaFxqtT
	V9OUkPpW+fOhL004AA7sEIl3tBJbAGbe3OpRRckvBdbQ6y+ZqGqwQ/06d1RIhpmYfF5RQ9bbAET
	tBKMY8owSaiFZ091uABpqou3IKZFHrcc5izjnUfv4ij3V64MXmVs0zV6eHXJyyukTBYbD8vl8kN
	eO1N2uAzpmgaQCoBy3xAF92INV/hHnEtA7YE8CGDgMWCeJ9di1J0eYcGglfVra0U65CEMMoerRb
	Y5viSF2zCqGXNVnBlv95sE69U0R467ugKqjaozp5iOmIG8CxPBbkp0dONNGSqdMdiurJad0+DGV
	PGbG2ZaYmHQXV4NRSEfiiDfUwawb4K4z9GXJZROAc4Q9D4MSNwXXi2kMabgKo89aS8Qs+u7b153
	GmtIQIYkvk0wVWVo26y2uxyo6Kf9wzx28O/i
X-Received: by 2002:a05:6512:1243:b0:5c3:2502:b4e0 with SMTP id 2adb3069b0e04-5c3861d729amr2566458e87.59.1796649375851;
        Mon, 07 Dec 2026 05:16:15 -0800 (PST)
Received: from localhost ([208.127.45.21])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c393ac6e14sm1655905e87.77.2026.12.07.05.16.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 05:16:15 -0800 (PST)
Date: Mon, 7 Dec 2026 14:16:09 +0100
From: Jiri Pirko <jiri@resnulli.us>
To: Jarkko Sakkinen <jarkko@kernel.org>
Cc: linux-coco@lists.linux.dev, linux-kernel@vger.kernel.org, 
	linux-api@vger.kernel.org, x86@kernel.org, kvm@vger.kernel.org, linux-doc@vger.kernel.org, 
	jgg@ziepe.ca, david.quigley@intel.com, lukas@wunner.de, ksinyuk@kernel.org, 
	rodrigo.vivi@intel.com, cedric.xing@intel.com, sameo@meta.com, drdeeglaze@gmail.com, 
	James.Bottomley@hansenpartnership.com, aik@amd.com, jpiotrowski@nvidia.com, qinkun@google.com, 
	pgonda@google.com, jic23@kernel.org, alistair.francis@wdc.com, ankita@nvidia.com, 
	suzuki.poulose@arm.com, kas@kernel.org, rick.p.edgecombe@intel.com, 
	elena.reshetova@intel.com, dave.hansen@linux.intel.com, 
	sathyanarayanan.kuppuswamy@linux.intel.com, peter.fang@intel.com, zohar@linux.ibm.com, yeoreum.yun@arm.com, 
	aneesh.kumar@kernel.org, dave.jiang@intel.com, nik.borisov@suse.com, 
	sergii.dmytruk@3mdeb.com
Subject: Re: [PATCH RFC v2 0/9] attestation: Add a common subsystem and TDX
 support
Message-ID: <axat0UH0kEm5JNpL@FV6GYCPJ69>
References: <20261113160838.2512652-1-jiri@resnulli.us>
 <axXPfQwlEwKsXy0-@kernel.org>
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
In-Reply-To: <axXPfQwlEwKsXy0-@kernel.org>

Sun, Dec 06, 2026 at 10:11:25PM +0100, jarkko@kernel.org wrote:
>On Fri, Nov 13, 2026 at 05:08:29PM +0100, Jiri Pirko wrote:
>> From: Jiri Pirko <jiri@nvidia.com>
>> 
>> Linux has several attestation interfaces, each tied to one technology.
>> Extending a measurement takes device-specific flows for TPM, CCA, TDX
>> and SEV, none of them discoverable, and requesting a signed quote takes
>> another set, SPDM included. A new root of trust has no logical home
>> short of squeezing it into tsm_report and tsm_mr: tsm_report covers
>> reports alone, the MRs went to tsm_mr, and SPDM fits neither.
>
>Here's my initial thoughts on TPM2. I considered this additionally from
>SGX perspective too but that hits the wall: the trust boundary i.e.,
>kernel TCB is untrusted in the enclave threat model.
>
>This one possible breakdown for ctlv-attestation-tpm2.
>
>Protocol
>========
>
>/dev/attestation/* should be auth and policy session free and statelss
>meaning operations such as TPM2_Quote, TPM2_ReadPublic, TPM2_PCR_Extend
>but not operations such as TPM2_Create, TPM2_EvictControl an
>TPM2_ActivateCrendetial.

Agreed, that is what I had in mind for TPM2 as well.

>
>Signing
>=======
>
>TPM2 has no implicit quote key and EKs cannot sign (they can only bless
>AKs).
>
>Using pre-provisioned empty-auth persistent siging keys (i.e., AK/IAK's
>blessed by an EK) is what I see as the only possible option.
>
>Evidence 
>========
>
>Initial right of the bat specs:
>
>- signed: TPM2_Quote over active PCRs/banks, and bound to its signing
>  key object.
>- auxiliary: signing key TPM2B_PUBLIC.
>- event-log: firmware TCG2 log (base spec should use a generic TCG2
>  name rather than 'ccel').
>- cert-chain: EK X.509 certs from TCG NV indices.
>
>E.g., in this laptop:
>
>	$ tpm2sh memory
>	HANDLE     CLASS      DETAILS
>	01c00002   nv-index   rsa-2048:sha256
>	01c0000a   nv-index   ecc-nist-p256:sha256
>
>	$ tpm2sh memory 01c0000a | openssl x509 -text -noout | head
>	Certificate:
>	    Data:
>		Version: 3 (0x2)
>		Serial Number: 1298017026 (0x4d5e2b02)
>		Signature Algorithm: ecdsa-with-SHA256
>		Issuer: C=DE, O=Infineon Technologies AG, OU=OPTIGA(TM), CN=Infineon OPTIGA(TM) TPM 2.0 ECC CA 042
>		Validity
>		    Not Before: Sep 16 22:18:38 2020 GMT
>		    Not After : Sep 16 22:18:38 2035 GMT
>		Subject:
>
>The drawback: while I think certs at NV indexes are common, they are not
>unconditionally there. However where I've seen them being loss, is
>mostly gaming desktop PCs, and I see this like a data center feature for
>the most part. So would not think this as a show stopper either.
>
>Measurement registers
>=====================
>
>Expose PCRs 0 through 23 with their active hash banks, and return -EPERM
>when the current locality is not allowed to extend a register.

Did you think about NV indexes measurements (TPM2_NV_Extend and
TPM2_NV_Read)?


>
>Open questions
>==============
>
>device-get assumes the list of evidence objects is fixed for the
>lifetime of the device, whereas user space may make an attestation key
>persistent with TPM2_EvictControl after boot.
>
>Should a provider be able to update its evidence objects dynamically?

Yeah, this is changed in my working tree now. RFCv3 will have this
dynamic.
