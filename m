Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796909931;
	b=WkjeI1YXQ2iw2JAmxtWACyyj+Txj5BUhfYbvH3Y7rUWFH/vEvx2NyUbnRpVi8ZXoSTnn
	 cNfrmALs4dQKjIvPwJOIJItwavpBVH6L2wQIdx/WAM6LUtK8Hq5nH4Ko0wLNpg1iabZQk
	 WQ6OHxsjElcXubjQqr9d2DIPeuwLt/bEdvuQngtqGu8I9TVe3x2LFRBG+20bJRhCwLJls
	 SKjY/9NS/mCWwPjSZnkTRIqTpc7Gwj/HIXyJE+Oap//tcZRIHCNPVV/SbBFiySqYljTE/
	 mFOiNAoAkg3ncyN84990G5sKnEtv+XYmNfoReP+p2p7fJ8KI6Npzqu8jX2jgiSXJ7eQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796909931;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=JoSHHGulVU3iXQPERChBgM8LL8bgfgkTV7pvxfWjiOE=;
	b=eKgpKCkQNvj2GuQe+cwA71rovl7yAfe3IWObyP6lYPPHca0HvylLPeE3JD0J1ktmIY+A
	 L0WOpWpU3Zy6GiPqKY6VZ/bLsLeEmWtqsf2EWOM/oQXZR8WRcNvoZtv3pAmNmEk/zA64+
	 dt9aemqmILCGQ3qI2L0vsrRTgJt69HQxN5JYSka/0gcjpu50gDZzhpCoKAalL4u9UxqBT
	 Vm0mY28eVrycmc/f7tN6jynAjfEjHOYV/Mkm9eMPYw5ilsHBfG9u+ruqbe5/yGNtTOL/6
	 lCAJ2eyaJVPe93tA6NydJJfixKhzeomkmkQfygUIASzgPiKjh3hetMOs7xdZFMPXe6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=resnulli.us;
	spf=pass smtp.mailfrom=resnulli.us;
	dkim=pass header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=I7Uh+08h;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA67D606A681
	for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 13:38:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA67D606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=resnulli.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=resnulli.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=I7Uh+08h
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso15109575e9.2
        for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 05:38:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=resnulli.us; s=google; t=1796909924; x=1797514724; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JoSHHGulVU3iXQPERChBgM8LL8bgfgkTV7pvxfWjiOE=;
        b=I7Uh+08hbm2uYYxgCjp8ISuB2J+SLYoREAOKocCuhfAwzrCRLw7B/jBISV4jBTO04G
         d0vDGT6UTyYkBIu2D6A8HvrOpmbekLOfD1DVu++8m5mJn0QUygjnWjpVMa0saD5IoplP
         3mgtuQBb8caMzl7PuN4nffFnlepCR1PhU1/DwnhnigzUUcdAMpGTDL5iHiHWI7jbE6oT
         jgdw950I5slqxPilH8j9z9JQIz7J3abSnBI5NvnOyWHgVM4386jUjEH7flrZc2cLcBSk
         absZFQougmbWw9YneQeDhwjxniYq4JDw/sK19SVph5+yFNXqSLyqomMjT0Yxxm2rp5zm
         ABRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796909924; x=1797514724;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JoSHHGulVU3iXQPERChBgM8LL8bgfgkTV7pvxfWjiOE=;
        b=oC2bfJORVyptA4aud/C9hghkerIU9AoQ6Bi2Oyh/Cgxl9TYGR14rVLxyWNwi+Eyurk
         i2Be55oZs31mCWX8U71neOh14L36TqoSuCU3qccb0hJ0qUIXpFdRCavPdY8OXoBO3OBR
         VgjONCgnr+JnVNG7wvquPEGfFgzxQQIeUvOqmZfSzr+Nvbv7buYJTqP0ubNlfsES4jjx
         Uc/ltf4gJkTgQCcttk+/gE/3Ds0WoUKj7hd6vUOIBLHdfqZb7sIQtvpGmIknI4ezFUi2
         2hh5hoMSJa/YE4U3Tkb7Up0aG4fDX8PvLtZqWVNwOZKBgiBfTYZMxVsUdGPlnf6ylgng
         2LTQ==
X-Forwarded-Encrypted: i=1; AL+hErEFrIVOsrkAwWQx1DAbj4xcxqx20bd8DBP/RQq+6kMoJ5EYUL2EbFayaUMGZgG6a2TH0GrrfonJj20=@vger.kernel.org
X-Gm-Message-State: APuU4Z+8aaqeeU7jJezkVbIPoO7mI0QrqZHpHWpg1z6fDOT16ZgFrtJP
	8trl+xvK4v4Sa+UUBYJ9LGMDQW1WD/GbDmVoy0N54QEatu7Mjb5JZKljiMVckASM1z4=
X-Gm-Gg: AZFdTZeCTCQ0xmg4iTQKhdjdwt9IDbNDaNTPVYxNMA1w1CnVi2Kv3p6Ip0x4j8GHbeC
	w0ownW1zcqQV9hZZVQ+JRsOSspAy2B4yqjtK68F4V6J6IysxTacYm75psL02we35Z52w5VlBmuC
	obIOL3RD/BJjwlhn0XvdnYobMISlJSGajJGpfchsms2xgEs48pp1lYmhiczqmPmVS6bSO5zPqit
	2sg9CwSAhUV+ggtr2neAavgTMOzNLKbesJsxEbwUN8wDIFhRb/t+I8mKUOTUSRVAGGM4qLWja2q
	wpwUBRhqxKNuWhbND7qn+j8ZHzPKIlhdEHnFlGu1X15A6P9i6JaY4lt6R70/soiAGkJ4mXFFi14
	8/KKpuTXs7g0o+wFAwSJxG4lgYuem/wP3pDmZqY7xXZx+2J890Bt0xqsp76qREC7OYkNxc+iGNr
	MnanVoirUnsbAe/a3OaCysuro54qQVEP+7+fhyCWZDg8tjYcpCFZbxy+KuOXzq1gZdLygRejLAS
	92yb8VaS7fg3tZzEb5hwDvCQJXjjMoe+QTZZNdlrYbaJ1RYrya6/hsfpnASeV2b9bJ4Ve950kVh
	LCO7OI8IV2TB9PMF+E4It/oTnFYhnzAH9GmZSQ==
X-Received: by 2002:a05:600c:699a:b0:4bc:1c3e:c345 with SMTP id 5b1f17b1804b1-4bc1c5d7632mr37631945e9.22.1796909923946;
        Thu, 10 Dec 2026 05:38:43 -0800 (PST)
Received: from localhost ([208.127.45.21])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a9041eesm43809945e9.0.2026.12.10.05.38.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:38:43 -0800 (PST)
Date: Thu, 10 Dec 2026 14:38:39 +0100
From: Jiri Pirko <jiri@resnulli.us>
To: Jason Gunthorpe <jgg@nvidia.com>, aik@amd.com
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
Subject: Re: [PATCH RFC v2 1/9] attestation: Add the base family
 specification and generated files
Message-ID: <axqq-zZT0WAZGpCa@FV6GYCPJ69>
References: <20261113160838.2512652-1-jiri@resnulli.us>
 <20261113160838.2512652-2-jiri@resnulli.us>
 <179573913907.519186.8407997114208887089.b4-review@b4>
 <aw16t1hwXcT89wRd@FV6GYCPJ69>
 <20261130203538.GB114472@nvidia.com>
 <axAlm15gTqRk45XI@FV6GYCPJ69>
 <20261202150802.GC868208@nvidia.com>
 <axErfyEaDkjcK5ri@FV6GYCPJ69>
 <20261208171629.GC139675@nvidia.com>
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
In-Reply-To: <20261208171629.GC139675@nvidia.com>

Tue, Dec 08, 2026 at 06:16:29PM +0100, jgg@nvidia.com wrote:
>On Thu, Dec 03, 2026 at 10:14:32AM +0100, Jiri Pirko wrote:
>> >If the tpm-ek isn't signed I wonder why it should come out here?
>> 
>> It is what the report signs, one step removed. REPORT_DATA of the
>> SVSM's report is SHA-512(challenge || manifest), and for the vTPM
>> service the manifest is the EK's public area. The verifier cannot
>> recompute REPORT_DATA without those bytes, so the report does not
>> verify without them. They are also the point of that report: it
>> tells the verifier which EK the attested SVSM stands behind.
>> configfs-tsm hands them out as manifestblob for the same reason.
>
>manifestblob is terribly misnamed, manifest should be a *list* of
>things.
>
>Just cramming a raw ek public in TPM format in there is weird.
>
>We will have to make a yaml schema for AMD to see how all of this
>looks..

Any volunteer from AMD perhaps, Alexey?


>
>It is tricky because the ROT is issuing several kinds of signed
>evidence and then the additional data helps to understand different
>kinds..
>
>There will be a signed pTPM EK as well..
>
>Jason
