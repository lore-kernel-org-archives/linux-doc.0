Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796378463;
	b=uTIauXdlqiNnadxwMw6IHGhrkVy+338yAZroztjkRn1NlECmgcxgWmJMykyKFlFUeOcp
	 BbCvW0T9K3vJgwFObsjU46S2/eEV6FkSG6UERZ920Q3DA5dApGfw9rbGAVfSgcr0s+JAP
	 tPIAgLJYC2yrSE1J01C07b3WrXWuZzmdUMKj6owHAOrkd+qlG/+AZOYrV8WyFBym8kh4u
	 38s/yo8rTlWzwYslF1cVO7fGicEWUKnXvynMZbyiWTSjO195OBPE7itN+ceHayZvJH6YP
	 J+pVspTrrQTiu33ChE67/dPEoln6DCWSmaGRPa9Y+IEfpqzErYv15+Qh7vp63v4S9nQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796378463;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=d+4yefzow9AlwLC+AUrkNApULUL1hV+o3e5WfzSNlmo=;
	b=FiXqFtjC1AVUJ30G1B1I6x/P2MbfljkJzFTcQmeaLcSCcmAL1Rnl57Sz+P/BWSkkgajo
	 3Q/1znxuG+5xqm0QyL0dBLbkb/H7btNpPZm32ldJOs3xHYj8hg8pwiBvww2rhw5cAne9t
	 iXNxYC3pa2RIK1/fTQH7fcJoC/Nn00fhVowxuRDLpxnZcv9dNNuRd8ss1AV5hTdTHNpXk
	 6QxJMr50yqencY693Pl2YFDk8KToPfsMmULuA71A603I/frSNFVZemRfLE7uziXvkRton
	 NLo9UqdqNJkqEIDguDFnvYriH7lSqRapNd3Y7NfBGLOi+hoOvwrWXpZGySwfl8Qb4aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=resnulli.us;
	spf=pass smtp.mailfrom=resnulli.us;
	dkim=pass header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=AlogBs5F;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0D18606A322
	for <linux-doc@vger.kernel.org>; Fri,  4 Dec 2026 10:01:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0D18606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=resnulli.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=resnulli.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=AlogBs5F
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so684122f8f.0
        for <linux-doc@vger.kernel.org>; Fri, 04 Dec 2026 02:01:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=resnulli.us; s=google; t=1796378460; x=1796983260; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=d+4yefzow9AlwLC+AUrkNApULUL1hV+o3e5WfzSNlmo=;
        b=AlogBs5FT/6WJXKOWqsz+KTzUdSLFkYCr5KIDJASUUhibSwBxZj7zcVOXB1EzRxl6P
         5RdEtczaIP+DN7/s3NC7TfuAP42+a/FXSrJs6CUdInUcUwhRm32yMWJ6OCaQM4mhCMjh
         jEV4Zx/F1WolyQS+GF89HVkxOoV+AONkxegStjcsgQpx6vtcQqYsrCpnXv1GdeN6g5Vk
         JF822tpysPhyiR93MlkbU4B/OP3VP08pgQ+NlEPW+tOKgAWP7WRlm4nFtLdZ8LqUSAxN
         x/rxd8pv4EzvSKSSKvIaqb4wVjxFGB3aGuYf9ZMwa0kzurXfNoPum11Uj+hkeDH9Dgmh
         tlXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796378460; x=1796983260;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d+4yefzow9AlwLC+AUrkNApULUL1hV+o3e5WfzSNlmo=;
        b=ziGD7B1rWrbqTf4sOIBwv/csgt4xBbb+KeSXAQ1FnG/oqCKR5Ez1PT2dR3pnv2qsMN
         dKAe/zeL3zp8UJAqVBik0GLxDL84Qt0mBq5TYPd4KhTXB5kLDUiy5wHea70mFoRaZADe
         j/2xfXLsJObvpfN0+0c6CrxV+yE5rMVb2AA87ryQAIigGdlj2K0ih7fWKYKcVHwEbx7V
         /2R6PmIeWZKwIHV1VLAH1tXkJP0ZJcig4CfEsdyZ/vuQkqsYV0VXWhtD3KlJ7Obc3BVN
         8+WlC6IVPoExS//eJy5Y1FhSCrOMSZWqQgU7nr3nAvQqjVc0m7dfN9MCRGUBekwIkMsz
         MNfQ==
X-Forwarded-Encrypted: i=1; AL+hErGKSkoI9HztmFHrvulWp9jCtdtSRDh5RHwD/S6LsihHn8y6xylOC/8bc4bHJUv4y/b2ix48ASEg/CQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+GtMfySimyx3GuOhWgsaQp0wHZE7DpzVhdF5pewOkOhjZCauza
	OLcIc5RK9+ZAPyeHTr2sQj8BWP3laVmDB9u8R/ahb7toI0waXPQHbDt50spYHdNqysY=
X-Gm-Gg: AZFdTZfN5UrejTcI4NdXF0OveQnI4LW15pbwOCgXRnp+0npDn7Pq0mJq8hhvuGijuIQ
	QpP1GoadJ7kJkQN3oM/tU7mJIxCwt5Q113gxScGaEDAG7oCFuH0BZzajJGnAbkiAquVuuwB8Gpv
	cKP9IjxwAZ59EeCMucR7WyxfOJR6CP7FGf7JQHFlhKYTk6+OnBTrADm1B4F28+a10lzloqs+PVG
	rB9b4pp4yzP2lCrRorg9J63iMQjtTBe6TvMjRh1PWe1KxuoO4bCUR4eVzEpLWWa5bAi9TYEwk56
	LqU53igS9sVhPfS2uaE2mtuHlEsgPzwFqqTfBTniJhkgpEEzOnd5oYr78j+J9TDhA45CtlUL9s4
	iMZxOCktJ+snJdI4+9NO7vZHjvYbTHA714WttIVsfN8rsGsJeO6Z90KVy+EzcrF7R74xmQoG6Es
	bgOSyXzTN1AJZ28nYNEe21bq1n9hJbeMNJpD39Fv0o/p8kyuN3xoy6QEz2sTVm2nx+MY+U94fqp
	BQ5ul6DHLjv9qkyJDSvCyT2DvJ2J5UOv9M+RXO94oKKIcfvzdhSDE4eqh+9qZOAkBH5jTD/bYOq
	JcrA1iIbk/k1LyZxDUyuInbqnMHFJf0osoqaivg=
X-Received: by 2002:a5d:5f04:0:b0:485:8cc8:1f5f with SMTP id ffacd0b85a97d-4d1ebd95e7amr2696600f8f.42.1796378456449;
        Fri, 04 Dec 2026 02:00:56 -0800 (PST)
Received: from localhost ([140.209.217.211])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172e41e06sm4503366f8f.24.2026.12.04.02.00.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:00:56 -0800 (PST)
Date: Fri, 4 Dec 2026 11:00:51 +0100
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
Subject: Re: [PATCH RFC v2 1/9] attestation: Add the base family
 specification and generated files
Message-ID: <axKOsolwxcVp0oxE@FV6GYCPJ69>
References: <20261113160838.2512652-1-jiri@resnulli.us>
 <20261113160838.2512652-2-jiri@resnulli.us>
 <179573913907.519186.8407997114208887089.b4-review@b4>
 <awl4L8vEV5bvwE-Z@FV6GYCPJ69>
 <20261130202539.GA114472@nvidia.com>
 <axAf-XzKgcyP1Fmb@FV6GYCPJ69>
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
In-Reply-To: <axAf-XzKgcyP1Fmb@FV6GYCPJ69>

Wed, Dec 02, 2026 at 03:01:58PM +0100, jiri@resnulli.us wrote:
>Mon, Nov 30, 2026 at 09:25:39PM +0100, jgg@nvidia.com wrote:
>>On Fri, Nov 27, 2026 at 01:54:49PM +0100, Jiri Pirko wrote:

[..]

>>> >The comment should be improved to define what consitutes a 'format'. I
>>> >was advocating that the format should define enough to check the
>>> >signature and the challenge universally.
>>> >
>>> >Like Peter described the new TDX evidence as "tdx-quote-eat-cwt-1.0".
>>> >
>>> >Poking at the IETF RFCs with AI a bit I think it should be described
>>> >as "CWT EAT" in this language. The EAT RFC defines the location of the
>>> >challenge and uses the CWT packaging which defines how the signature
>>> >is placed.
>>> >
>>> >I think ARM uses this format too, IDK what AMD uses.
>>> >
>>> >The EAT itself should have information inside that describes the
>>> >"tdx-quote-1.0" idea, so we don't need it externally.
>>> 
>>> Perhaps we need 2 attributes, "evidence-packaging" and
>>> "evidence-format"? This is a bit unclear to me to be honest.
>>
>>I think for now we can just have the packaging, the "CWT EAT". It is
>>supposed to be self describing so userspace should be able to
>>understand what it is after looking inside it.
>
>Okay.

Actually, how do you know that quote-dice is "CWT EAT"? I wasn't able to
find this anywhere. Could someone from Intel jump in and point me to
where this is claimed? Peter?


[..]
