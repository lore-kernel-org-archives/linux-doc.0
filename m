Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798056079;
	b=gGmvekP3gqIkN8gmFOZn5xiKN7ns3w+vnqP1TyZTVTb/4Y/wwTfKVnCczxFZ4Z7OsY+n
	 gNaV0bObUT+OVwrO0yBZlJcDzA5KmR0lpjRO1Tx8lBQHuOx0JjdLNeTyavy88v+ksnzrm
	 38TjHBWh6wS7wcpvPBgx8fMcUk2uIelQFAYY9/Dsyg96cN3ckAUCewtNsu7GBzMXgR4ho
	 16oW8OSCGoHVVl4BhcjKvEKI3uI/1vFxyRHHJb6aKKACOpc8cfe+vMCsRWH2GQ9BcbDLs
	 FY314bV/QbU2mMaInfB73hVRXgP1LqiwNvZfAK4M1U+elV6CgYlH/1hze31N+5c1K8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798056079;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=f+UcsNuMg4Yueaqy8xslzDAXYJR5HIy/+gngqmLcoZw=;
	b=2yXZaufkITcpavh4YdERi+E0GS2pSkHsD9i5DJ6YfCN0QaYA7uO8C4kPB0eorvnZT73i
	 m8wrUfRTKwa48HF8r1CnGFsvsRYqmrSiPbdtx7NKKf7aoQzqeMsDbzg2LHuEBfXupkOVd
	 LLFTciq418Ij/jEj74+QuwGz73+1vrzdptRnw2xDHSby/BGy5LfxdiGDVFovhVYop59G9
	 TWyu3HfRQyyLHcKRLX8j2HN5SYClJ57MXekET3Gq32keXys9hjKnHVe1CPjshZXUIxHc1
	 wEZoroq083ulqlmv79HZ0x1/GqgW2Kgp4NWiX1CUiZpARpuQB67VmLeJx9V9On+hNjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=KtT60O4j;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AC6D606A334
	for <linux-doc@vger.kernel.org>; Wed, 23 Dec 2026 20:01:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AC6D606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=KtT60O4j
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4efa69d4cc1so1507240f8f.0
        for <linux-doc@vger.kernel.org>; Wed, 23 Dec 2026 12:01:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1798056078; x=1798660878; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=f+UcsNuMg4Yueaqy8xslzDAXYJR5HIy/+gngqmLcoZw=;
        b=KtT60O4j8CgBjt8aeqFKJ44HD93zk4xnymrgi/OmS30BD3lKIHgEeIpPfvMJ4yicyD
         2cHF99Hx0HEh/FzkJ1K22dLFsV/ZKT2wk1gi/Ce0GkNeM28x+QGcvpdCF1oNA3Mdx9iW
         oVMsYRzShtkEqLOYLsOBgwNHOTdCiGepnADHQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798056078; x=1798660878;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f+UcsNuMg4Yueaqy8xslzDAXYJR5HIy/+gngqmLcoZw=;
        b=SRVf7rTOTL8w3a8ATa8ocYYY4916rTIvNhIDOrADUgcJhu0kM53CAq2pbZ4kFePxRt
         a5o93uDFb8MEOiDNrE+m8TLlyo3jE0quTdfeU6Gu0lElef5sJpG2AucYVU/SlryvPreI
         F8nPyiqlmcpQEDBH4zMvauXQ6SgrxJT8C5fJdCjK6CxSty6OdVDLY3o36mMT8yHut5M8
         QRBoO1w/uvvRewI2ZWLarvlxiUrbmsM0jX7AV5vV1rZSWXparlD1vP2uL+4sQ9ytjSjO
         el1HxoUtcQSiupZMlsAANAs/yEbhoM0raN2hD3k+iCFWwBMpn6boX4xhgVS3NLccDGbv
         jZpw==
X-Forwarded-Encrypted: i=1; AL+hErEyxA2b0zN5vO/jpnLFEwKChzrB4SSZRY+nsFqVSBGKDtrrmdDCSGp5UxPsCCfWaVgPnCGVQKQAaLA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGs0JgtNU/1vj/1s4eXbGEf8bfIHgP83IUuCIoNGSSPALsGJlBw
	H5UGg7k1isTh/2M50kthizxWS1LtwpmGkIWpcqYwyI3r4gh4NnZPI6kJgRwdrsygrRXv/PIuPh1
	fJluVE2Y=
X-Gm-Gg: AZFdTZcqEad1jt2O3wGNxFRNL4xaE4vHxsGNwIKzTMVfgmbd36P1STafBCHJwQRNhmb
	gZnrABisMWBdGp+nsWkxyHuM+oewxiCZWjMkGBTUINQMHc1QRRwekdMr8zGiOTh+CC4AptOkrPE
	zs/Bjd0p3hpTVkCw5rt2F2BoVJgU51ZQfAUOZ/OLphmrT6vHkbk3V7sharBv3sCnYjGHw8D4GL1
	iF6TEEKjYXsahFHgoE4ePdO00mIh7fpB6NSHEQzUeSB2wU9baeiVxV4hGQEF8mlFajFQRQPMldw
	FMwJaey/s+nWzj/Ri11PfKznpjXEpzA3LUw5X6w93GeCgAfDVgSNRRxtIILynldTZAOiW+DeCqV
	2k+hX61lVRwAlsd3oOg1DKciHM9kLNMkmVPi2cmV83136PRhWgJQC7Or3D2//yiPrgnaF0TZfUk
	WEZSdF4fFo8qKULTlAUGm9d639XbOFMncQ7fTpEjeqKmdUIXuYgyvIjYJ/CZ6xDNOAL0c1GafLM
	qc3HL+S5/IIZO18HGfnY9IPcs05FOb6PEFVSgGtvn8kkTHLrKohVCKp7e0W2hvXnsi4fJ/+98AC
	p2MkMioE3lz5uwvWNaTTFABPIsRs0LLmcempVAJrtQrrPUxI3LE/7DSaRCwpxKWkdXvKfzYJ/Wa
	ufnOBI7vAsHGA1g9xEuLh8QbHPT4vL1iUSDNN0kCuUbfgo4VUcrWKQWidCb+ACB5emxZNSM1FLh
	7KyhQ8v2pk+7xQDXhgo2jCGukJJonV7dWVkscitoBIVNL3ij2psEGSqnn6DRw8FWgSEVZD8vYPH
	HyTmxbK
X-Received: by 2002:a05:6000:4702:b0:4ef:495a:396e with SMTP id ffacd0b85a97d-4eff7a21c2amr15958662f8f.5.1798056076970;
        Wed, 23 Dec 2026 12:01:16 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f134463fdesm11293861f8f.18.2026.12.23.12.01.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 12:01:16 -0800 (PST)
Date: Wed, 23 Dec 2026 20:01:13 +0000
From: Chris Down <chris@chrisdown.name>
To: Pasha Tatashin <tatashin@kernel.org>
Cc: corbet@lwn.net, linux-kernel@vger.kernel.org,
	liveupdate@lists.linux.dev, pratyush@kernel.org, rppt@kernel.org,
	linux-doc@vger.kernel.org, rdunlap@infradead.org,
	skhan@linuxfoundation.org
Subject: Re: [PATCH] docs: ioctl: update the liveupdate ioctl range and
 contact
Message-ID: <aywoibSI999X6QCB@chrisdown.name>
References: <20261223154857.2321076-1-tatashin@kernel.org>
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
In-Reply-To: <20261223154857.2321076-1-tatashin@kernel.org>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Reviewed-by: Chris Down <chris@chrisdown.name>
