Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828104;
	b=GngSvE9h0qUj2+hSXqn8gPCf5BT98pREqWikj1HwJJLSqwUgYHSYkc641yYala9NPoyn
	 qpo60HDGU19w7Hcln9XdaDGYavQluXRncn4NPvxIF2pceLby4GiEF9BZDQxgsHwhLLYTD
	 xVQ+7+XFem5EerV4PhnmmbDnEA0u0lLt/OmY7Vxg+a5BeycYWLhxWr1JkX7ZJkQHVkccb
	 mQ3yTPgtuJpSJEAhVCLQFziG0gTgCJXPruBQri4fbJEPBC26cp29igIg/6ZZQvWEODZZt
	 eUpeFE4eQ0Wientyi/9mS51/eiskAZZcI+kkZaOqnC3WHZ1YJ/WE6xbROGfvLVoQxZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828104;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=F/pOoj1bDkQIJDneVGgpP3XU74GiQiSGiCo3l7oqaAM=;
	b=sS6UO0vg0SOg1fJZflINJOSvD1Hi6FDwltSbL9LnVCWmE3+nYJ4qqiKaKILUVqIA1Uaj
	 0JuKauEn9ZAu32t1D5Tci/sNxzrQls9CVuJV8SD4v62yn5HvaVPkVoeqwGqHgX1XSV3Ad
	 +Y0Bbq6V6T+7eVuqJGEuDbaRJ3cYLjkHBZ4ULPKqQiIvNMvbvIUnl3b5u+gn1ko4ypi/5
	 5l4hanyBV0l3Q1KXfP8Zu37evsL680tWfNeOwwf0Ne5EI/K3seAehyDdSBeX/vb8ygT22
	 qV9z2TUWm6L3ehI8RV8hY8khsomWtoIBBCAG0YVQUSi4iXZyb/j87UpWJ1i9Sh2Equg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=resnulli.us;
	spf=pass smtp.mailfrom=resnulli.us;
	dkim=pass header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=KvaApi7d;
	arc=none smtp.remote-ip=209.85.208.172
Received: from mail-lj1-f172.google.com (mail-lj1-f172.google.com [209.85.208.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A779F606A32F
	for <linux-doc@vger.kernel.org>; Wed,  9 Dec 2026 14:55:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A779F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=resnulli.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=resnulli.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=KvaApi7d
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3b03b687cbcso8434271fa.2
        for <linux-doc@vger.kernel.org>; Wed, 09 Dec 2026 06:55:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=resnulli.us; s=google; t=1796828102; x=1797432902; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=F/pOoj1bDkQIJDneVGgpP3XU74GiQiSGiCo3l7oqaAM=;
        b=KvaApi7dcKQFU2XKI9pg6UcboTSayUFtWJ6WC8gfndq7W85mvlauBs6d7Vzk1y4Nun
         jOXfaKmPWTDBWnGyNu/mT/n0pgEdM8APipctQvohi3JEL29q+I1ZvSyBObvhammRkCzi
         81oE6Vu6SQPVCqlk0MvPichxQH7m7NAKGdMtQebND6fmHcZLAGHiCNX8sSPTVTiwJtDl
         d36zy4JRBuk5ClSKgUp92VvQB8xA1X6CjGGi1EtOrlC0PYrXqyQNlHRWsKfNXX7NY+AN
         COJ0lhHYcACrWWE6JvO6+BaZOw8RL4wKGnt7z5pEVK8hWSXg0WfD8fGPf0STw0YD5Scz
         lMfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796828102; x=1797432902;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F/pOoj1bDkQIJDneVGgpP3XU74GiQiSGiCo3l7oqaAM=;
        b=jEDn9a8mHpyAKmiPYQSFSrhOjtz5iimAO1AIO47jTHjACr/oc5KEaA1cYQds2eJZWx
         ydS2FuHxrB5PKIuf/GmFGhc3ENsP6atuEVr9q/anvCR2ET5aOUJZajmMoAlJK/PMO6dw
         GV7HCpKC9fnMMkU/nqq4DooBj2ElL/VjCHNBP6fc05pob+7/CA470MaNDWcAqzRBimHb
         O2oKAIUFcPnS0HnLlrKoRkKJx3ElSZIcb1yw6iJ48LD6GrLcO/k13vY0YqSYOSY5Ocoo
         H2d/nr0CWK0SLB7BNODNYVn1cRPgav3jTYoCNCdsp3XVXgB+s0m2yGHBNEX6Bum9AWNW
         EsIw==
X-Forwarded-Encrypted: i=1; AL+hErFO30YMJfsSdT0Le7GN4mX00pjN5wZdd+WowvntfFO3D+GoQAOn1fMizbCBAT0AzSnVX0JaPSkbZf8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFISu99dGhSCtltnb2PIOQijVPhE2DqC8F4anKL4MkDrd0Pi4Yl
	oheOljs0ZA2yfhojsmnxCW4txYpTy1pBzKIUpCLzeo622N5Hkx7u1Y7DVXUD35PjeUw=
X-Gm-Gg: AZFdTZcYnof+x8wjOthDXu7k4HHcMoxCreC6lhwNszoX6dZXVFwPoUbE9q8NiES316/
	rjC6Ef/I5ldCUJeVz0O+gqtazio9ooidSYD808M+KwYn0JXTpxEtK0iu2n9x4dJAX1B+lBwxvrP
	dNHUqESbq0Dh2dK4nBg1cH74lsLS31e1V4R7vBfY9QbMRoabnV8Vy3DmPx4CCeH++qiCr01Pg/L
	VcpWPC+pHwj+DRyffsMGbEX/Vo/JGz+r3tGihYrUXpUvw7CGZ5Is3yl+It83MIo7xmds6JJMKvV
	3LTnywWPzNdX0tyHd8uqnV2OyyjwbVo5KMw+8hae5GyOTFNRwA6mDupyB+LAL2Raapj5DeiX4hh
	xbIfwvB2Bkj0K1bz684dOIDQDa5bdUyha4ix70VWka/4H+MTL1PvYK2o1Bf5ALPG7Om06gI5B+d
	gVRxye6YW1ks2I9M0iNoRcsD9A7IJudmUvPyQvGRd0QZK0C/OiiRIt3vzZtEiVEm62w7l72aX3I
	0Q9jXNPeMXWKLaA9KpRxG00UfhG3pqZs0aDq45EROcv8yOYo7+kEdYGo+dMf+ooTfMOoH0RIAiC
	cCCr+O7mb77xSsl0tOJYIburwLvVOEzHXaE=
X-Received: by 2002:ac2:4bc9:0:b0:5c3:98d3:242f with SMTP id 2adb3069b0e04-5c3b4bc58eamr798229e87.40.1796828101580;
        Wed, 09 Dec 2026 06:55:01 -0800 (PST)
Received: from localhost ([165.85.84.250])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3b45964c3sm613740e87.29.2026.12.09.06.54.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:55:00 -0800 (PST)
Date: Wed, 9 Dec 2026 15:54:54 +0100
From: Jiri Pirko <jiri@resnulli.us>
To: Jason Gunthorpe <jgg@nvidia.com>
Cc: linux-coco@lists.linux.dev, linux-kernel@vger.kernel.org, 
	linux-api@vger.kernel.org, x86@kernel.org, kvm@vger.kernel.org, linux-doc@vger.kernel.org, 
	david.quigley@intel.com, lukas@wunner.de, ksinyuk@kernel.org, rodrigo.vivi@intel.com, 
	cedric.xing@intel.com, sameo@meta.com, drdeeglaze@gmail.com, 
	James.Bottomley@hansenpartnership.com, aik@amd.com, jpiotrowski@nvidia.com, qinkun@google.com, 
	pgonda@google.com, jic23@kernel.org, alistair.francis@wdc.com, ankita@nvidia.com, 
	suzuki.poulose@arm.com, kas@kernel.org, rick.p.edgecombe@intel.com, 
	elena.reshetova@intel.com, dave.hansen@linux.intel.com, 
	sathyanarayanan.kuppuswamy@linux.intel.com, peter.fang@intel.com, jarkko@kernel.org, zohar@linux.ibm.com, 
	yeoreum.yun@arm.com, aneesh.kumar@kernel.org, dave.jiang@intel.com, 
	nik.borisov@suse.com, sergii.dmytruk@3mdeb.com
Subject: Re: [PATCH RFC v2 8/9] attestation: Add the TDX family specification
 and generated files
Message-ID: <axlq9OdfXKPDN9LI@FV6GYCPJ69>
References: <20261113160838.2512652-1-jiri@resnulli.us>
 <20261113160838.2512652-9-jiri@resnulli.us>
 <20261208201716.GA1125654@nvidia.com>
 <axkkAlhECrhp6HBX@FV6GYCPJ69>
 <20261209133339.GL139675@nvidia.com>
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
In-Reply-To: <20261209133339.GL139675@nvidia.com>

Wed, Dec 09, 2026 at 02:33:39PM +0100, jgg@nvidia.com wrote:
>On Wed, Dec 09, 2026 at 10:50:34AM +0100, Jiri Pirko wrote:
>> >In all three cases the values are reported in the signed evidence, not
>> >sure the use case of exposing them separately to userspace..
>> 
>> Exactly. What's the reason for exposing them in parallel? If userspace
>> is interestested in them, it can collect the evidence and parse it out,
>> no? Why kernel does need to do this job?
>> 
>> I'm inclining into just don't expose this "personalization" evidence
>> part.
>
>Well, AFAICT the use case of the personalization is to allow the VMM
>to inject configuration into the boot process of the VM.
>
>So, logically we'd want things along the systemd path to inspect the
>value and take different actions. Parsing 3 different incompatible
>token types to extract it is not reasonable. It is why all three
>arches gave a way to retrieve with a direct call.
>
>It should be made easy and uniform so personalization can be useful.
>
>I just don't know if we need a sysfs file or if a ctlv is good enough
>because I can't guess how people even intend to use this in Linux...
>
>But at a minimum there should be a uniform ctlv, I think.

Fair. I looked researched who reads these values today::

- Confidential Containers and Kata put the digest of their "initdata"
  (agent policy and config) into MRCONFIGID, HOST_DATA or the RPV, and
  the agent in the guest compares what it was handed against it.
- Azure does the same with the container policy hash in HOST_DATA.

So on every platform it is one opaque value, 48, 32 or 64 bytes, in
practice a digest of a document the host passes in.

The other two TDX values are different. All three are set by the VMM
at launch, 48 bytes each, but I found no reader in the guest for
MROWNER and MROWNERCONFIG. MROWNER is checked by verifiers from the
quote, MROWNERCONFIG by nobody I could find. The same goes for SNP's
ID block fields.

So I would do this:

- device-get of the base family gets

    # What the host set at launch, immutable since.
    personalization?: binary(1..64)

  filled from MRCONFIGID here, HOST_DATA and the RPV in the other
  providers.
- ignore mrowner and mrownerconfig in TDX provider. A verifier has
  them in the quote.

