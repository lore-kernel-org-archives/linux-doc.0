Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798782956;
	b=rz5AgqKCohG/R0Wkj1/WyoPfcx3DhePJi2YKH8pqltJQuTRsqylY3pheD2r7qgOQOg5i
	 RTAcxU4U6cUm/0TVg+6hpEGgFRMwI2Y7jdCkxjHHToLWXMQgs5I0vJQ1gumSgioXTxY5c
	 zgh5UR1pFoDcAKcaffseIIsAuNGcxI72FRcRYPEmuLsLiCmElcaczTPu9scNFuB8bCmnA
	 KFJWS9KheItwB9+nuuKCl/Dk/b5mY7gnZnk1KY4L/LZgZAa1/LQUZ8xkNUlW+FMpO6XaC
	 /mItX5r/mHGOfgFCUrDUP74bmdPEyRxxfRBYbvM5yvdZ1WedoWHGBeswWUqKG+3MTIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798782956;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=pmKDaWz+nNWoWMDA08rL0kzC3y4FRSmADmd0vBNrYWA=;
	b=AptbOcwUAsZMqXD9rHwuenCPNgE0jqpFtMvwBhEf+4SM0b0bIalAVkxHvDh8BeNFgoEA
	 QyOVCJfGTEMb6Q8UxI86YFDRuBW5wme7CzMODdrEtY6PV+lkewHa+HDymu3E0KnaoYL0r
	 CwOFo+a/3B0YfC1LGzVrCu2IkJONrwAaHgtDNeWO0LIpMA0qcQ+034imiL2aeB+3NFN3n
	 xE1O0IgJymi7fU5OB9tXEQSd0JgMVzd4Bn/LRknuSuuEdIu4OpZ+ZpCRmMsSUJwm6SXsS
	 ykioAxYh09Zx0qZJZORc95iAXnmfcudSZHQLPnkhI1FFZL+rjVEFZKnjtvu/+4qmieg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=vHrn3rIi;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33E19606A683
	for <linux-doc@vger.kernel.org>; Fri,  1 Jan 2027 05:55:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33E19606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=vHrn3rIi
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-49d05d51553so59805335e9.2
        for <linux-doc@vger.kernel.org>; Thu, 31 Dec 2026 21:55:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1798782954; x=1799387754; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=pmKDaWz+nNWoWMDA08rL0kzC3y4FRSmADmd0vBNrYWA=;
        b=vHrn3rIijTsA7Co4V8B1iGk4StveBCqYtDGaodRxlTblRAsOM/Zg+QVk/4ozucgwNT
         W/ol43bGLKf2VO2e21V19SAbo3ghm8FT2eB9E54rCAcQY8Gk9WiZjhvEIyZtp3HCmElK
         ZU3D/Llsng0KwwkVMouRAhZZfbvj1VFDk380o=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798782954; x=1799387754;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pmKDaWz+nNWoWMDA08rL0kzC3y4FRSmADmd0vBNrYWA=;
        b=Bvxz1cKZs3HPLWDfK+ndOWReil7ZgRbLCGV/454ypqcQQvteVQjGhXKcL1FoBR7Wye
         yCm5Ri6v1lHzI35fo1YUEciGLs5MLCcnKcvE9PyBS4vOGF7kn12rMmExSGeBCoaPxsmS
         mbV6R4QIeen6de/glU7QTUV1I/FhT7WgNwEfjf5fGz2dPgQ2Dni3MO/BDQj6MGCZQQt8
         aoZkCiWR0ls6lYOMXwuznXPIZcuxKyUfGAsbkyMzn3Y9rThBAHEz0GgJIRe3D5LQXfn1
         0dSRXE4XMv/ESAN/PmdsZJAeKVuYG5475Qew1ONfZljeL1FmO48S7UJ1j0z/TRYFOgXq
         axYw==
X-Forwarded-Encrypted: i=1; AL+hErEAXG/9AAxLaolQSVyPuB6n20C1evqTvfmRV7oktxt1QGQuzpPlIreqGxoGBRPozq4amlZySoPtRp8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFRQ9K/G9NnkWKpjaHGvBbxDRGoYuyGXbnLrTRL5EZxMFOdX+Kl
	0b2btklkpDP0SOWwSNI79H6AVq0ir6mAmvEpkzj5h5ZDy+KQzzMLAvISRRCHZimihaY=
X-Gm-Gg: AZFdTZcYLmRvFGQ9Pj/kXHXGrIF0plVoNW19m+GLper7CJKhLLhAwCix7282+w3qXFK
	KkaL+l+UC7zZ4UrgulLJr9CIwHSRz134gBKKvbHqD+Yqr2havRnoq8x7VRhJMYSVtkNjg3AMCuq
	cRdhR2CgAUtZazm47mWy4/LkQwpnwOLzQtaVjQlW0ybQctI9UtvCYKJ3cgPXvJoFWhSQ4lbqqle
	ask1DCn6964QexGSLT5ApR0XxsbiDz94/bwiMa/2cquTkI5mYzBRLtaLTkl59HmDgPTFUbt3Geb
	h9uJB1O3f3qAv5iFjr4foLb8yt11BoBAsaCuzioYD51Ty/iteF3akjenueILqXG1Ibu5R6ZkRtX
	WNHkMcG/J0mCcYz8gjLMkr8WkW2yeaZG+9UPBqa1DDMwyV1iSVbPeuYBjcgNtw+J4nZt1YIUAe3
	5qzyLw9k2/jJ+tJspcWq0aE39FlKxFn/62sunYExbHlt6Nj7QJcOOKhDnc0nSTaKz13KBrPgUNr
	bNyWqKlDdfUP/+cFwlFNUQ9+9FaOLoVSAXq2ET/75DASLJOWWK/x0x2LXrcO9FSRCiuXlzS2aoz
	ayggkYoA3tFTh50VgXLAOCNH03O1ybMIBlNqj2itkMv1zZoI0kAYRSN23crQqMpYo9f/Lcy0Tw4
	LMSws8ssORU2Dly/+bhwmjY8taFs5KFTr4CUvWdr4UwCyNbrNGoyAG5KQtI8OnwC6tIt3aKtfGY
	KzwKpczpjZ7MVr8C0F5WGNSsrjXO6S12iixSMcy7n2Uk+dPJpUewwurKEiqbEKsnC71JOD/8JfU
	ltLvg/owAR8IJbbD9p9E4otwAtIUItA
X-Received: by 2002:a05:600c:8708:b0:4bd:ac38:3db8 with SMTP id 5b1f17b1804b1-4bdcf8d62e6mr489444125e9.24.1798782954213;
        Thu, 31 Dec 2026 21:55:54 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::c00])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc96c7b69sm338379225e9.3.2026.12.31.21.55.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 21:55:53 -0800 (PST)
Date: Fri, 1 Jan 2027 05:55:41 +0000
From: Chris Down <chris@chrisdown.name>
To: Pasha Tatashin <tatashin@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>, Pratyush Yadav <pratyush@kernel.org>,
	Alexander Graf <graf@amazon.com>, Baoquan He <baoquan.he@linux.dev>,
	Rob Herring <robh@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>, x86@kernel.org,
	liveupdate@lists.linux.dev, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
	kernel-team@meta.com, Breno Leitao <leitao@debian.org>,
	sashiko-bot@kernel.org
Subject: Re: [PATCH v4 5/8] kho: expose handover status in sysfs
Message-ID: <azc_3fgOq6G1aJuJ@chrisdown.name>
References: <cover.1798561164.git.chris@chrisdown.name>
 <b8f31add18c9bab438f4f74f848b2fdcfb007fda.1798561164.git.chris@chrisdown.name>
 <179856772924.942462.14275840306563670068.b4-review@b4>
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
In-Reply-To: <179856772924.942462.14275840306563670068.b4-review@b4>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Pasha,

Pasha Tatashin writes:
>Let's make this a bit more defensive. Only skip setting "failed" when
>both "linux,kho-fdt" and "linux,kho-bootmem" are absent:

Hmm, II wonder if it should only skip on linux,kho-fdt? Take the following
example:

1. A kernel that uses linux,kho-bootmem (eg. v7.4) does a kexec with KHO
   back to v7.3, which gets both properties.
2. v7.3 then does a kexec to a newer kernel without KHO. It removes
   linux,kho-fdt, but doesn't know about linux,kho-bootmem at all

I tried this with your version, and the last kernel reads "failed" even
though nothing was handed over to it. With only this check at the top the
result seems more correct:

    if (!of_get_flat_dt_prop(node, "linux,kho-fdt", NULL))
        return;

Does that sound reasonable to you?

Thanks and happy new year!

Chris
