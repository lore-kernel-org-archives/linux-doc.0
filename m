Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796797596;
	b=T3d5Vud/ieVmT07YxPzofYRNqOyKFsk8gIGN+NHscsigCp1vdOgomvUAQw3slqr61uPB
	 Ln8OL4AKAmsRRFzuVuMh48a9fgNSdKlXYDZp1+yjoUXlDWwOak/OZz/Na4VSaxt95hA2Z
	 tDu14BFGB6i1yw4BxgSWMXTg8sEr3tkzIGrnb7w/gsP0rVjDgvCPU2xMoIITBfdhzrtRc
	 lcMU1mgCkcNgh+5RVNT9V4swGM+znWkIibNvqQV2+7WhqToQsajzTsby+PwBT8g8nSbfV
	 QY59rsh4PeWS+0Qy/LVd8wL9TDDhn1DPiOleTGT8sVR1KozaU1nmeaXvs5rDJtnzNVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796797596;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=XsBBSNiZx+eInKJBRYc3nK7jdXokt+43qwumpUymWYo=;
	b=bWJLdFs6YzMRVXp4rVnJi3tZ2oezSWkMMeT0BRE07/nHZcIcEvrdRU4dkxTvjQtCuIV6
	 vCYN1MNinnH+JxKNBpRmZjqqln7vMGBTdKhy26+wyTaeLYLEk8Ez0u6rx91MKD29OMfw6
	 5P9GkdnFzPnAzR/upsnpjE+CPpKnO4+SqxmgnIKpoLi3v0nTbqdVsB6uYnpetqAHp6cfx
	 3SjvR6f72pX9ImyPuOdPjaMqgkIbi/yuVfnf4AxW7WfwGrZv8laq0VLAxE2qDdGDqXIOA
	 qSSul13Cid+ztHyxN3Iu9/GMaCzPBDnRjd+hftCrCbiwgsCe2jrZGUjlK0kY48zoR4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=dvstRiSc;
	arc=none smtp.remote-ip=74.125.224.54
Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com [74.125.224.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CE86606A338
	for <linux-doc@vger.kernel.org>; Wed,  9 Dec 2026 06:26:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CE86606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=dvstRiSc
Received: by mail-yx1-f54.google.com with SMTP id 956f58d0204a3-67dae7d3f7dso422714d50.2
        for <linux-doc@vger.kernel.org>; Tue, 08 Dec 2026 22:26:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796797595; x=1797402395; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XsBBSNiZx+eInKJBRYc3nK7jdXokt+43qwumpUymWYo=;
        b=dvstRiScWAh3P6OaSqVcK9nFX8++h36JefbCqlVj26ESUrAwSAwDcBidX6//5dHJyH
         vKSrsZwCnr7hA4p7NcPvBHThUn0d9MMhz0yqcWyzqKMXuNF4rzE22ZSurCBCa+EfZo4D
         oeZ2ZeFCU1zGHlSeRrJF+de/eCf3S5lU12zyY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796797595; x=1797402395;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XsBBSNiZx+eInKJBRYc3nK7jdXokt+43qwumpUymWYo=;
        b=sToL5mALy07kN1ElutnfebGtrv+81NYB8taFjDZcwbMdaYrGCsidRlaJnLosqJj25+
         Nu0hYz6fOXByuS1ccDqE8rIxk0X1y5ZYsJpHUvVJ33zOu4a1eWPTGszPGLk2ujCZsmyA
         TQdpowfD8x8+RcCaUZljY7EsYNI2FbGbGutUszCKigTRX0BukFUpzvd2ZtfqFYRzMTxP
         dVdKFYEHzQxhOwupaM5F3kn1LhZ/R782CsmHfJbjMNvzXMXtyGkNBRv2bgVXggFfWfIV
         S3u0J4a3YyH+SnRNWwDs0/iojLrOdc2acq1iX8GQr5+6izCO64H2OrjlQdiCbe8tk6C9
         a9CQ==
X-Forwarded-Encrypted: i=1; AL+hErG8fD7q/Zj4BekR/zrm9FB8D2kquIG1OM6f5mGSe861XiA30HKS8xIEpvHXmKi9B7WDqkGHGoYbRFY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8dzvCYT7KPfNFLzlA/mSPan1CAhT65rKVMDaWQPw8lvJcJgLug
	DMZW0TMfFPum3jpwAL6rg4EEBhufxSmVUOogm5VNvrJ6L8PWA1vpTTPfjPO5tE5SARM=
X-Gm-Gg: AZFdTZeh2w7X36xqCX+6XRFM4sFcvRXzZE+4725tU5Df51DrbC6ojM1cmhyatiHR9s3
	/jYDLnf/dQD51y2e9StVWMed1wjf2yGu1e9PNJba7aVFewtpdxWu5hpHvqdKzx7PznADu4aOejC
	shz1/xkwEToY1EDPXoMiWkJ0lbxpiAEMWym6o2NicBmK6QkZf1GgOEISPuMCDB6hWOFLYOHl3+V
	zX/OWV0D+TFuPnvsdCHLpmbw9HM3eliZCrUcFLo62BNxqEwgqTVu8E33AMTdGQJxunQFcwcUa1Z
	oNch4sYTvhHHDhPAOHM2GGHL6cC4lLpdiT3MF6Z4BWeCWxBxgvXFoRN/6S08lR7AIPaTSIqHUzy
	IX41hjZJgZTLB56Ahb8lfQQ9s9CsA3DFi9gFj9aSWXi9QaO6DPcWm1XvYbxooc9IK2A4P9rHXiI
	RtAkSClPglHE/PcPeSh02hQ0+E2LlZHVH8g+lfSP0KIWUMxsg5o344S9jiV4wMZ2sojhZpRvzvT
	Zft1FHyxAle7N7nWcKnoyCabU2HQEmQHLjrVMWsqKG3g896r0x/bS5c7TRm9A/FzqdOOQlfJPfW
	BvM1G+rEknH5q0A+0fHNGe3xp0hj3XngOArT531uIezgMY3d5C232771OduXhBcRtw8EvK7N1HM
	wCu07bsW4+8jYzCcdOAzzQhQnhkuS4hqGM4x/3vRycr8i0y/rViPXu0MNI2aFTRhSJFKMoq+BgB
	a6BZTHEQAJTZj9nhqeE7F50GecN7jPBKLcWrG4bWj4R4k4xjr14Fh/TJRwYr5E4L9UgQh7hKmfS
	ujalnYiyOPcsaF7bM2UPzKc6aqZKCUJGOWdb1Qo
X-Received: by 2002:a05:690e:1c1d:b0:679:a8f4:afb8 with SMTP id 956f58d0204a3-6802db58b94mr547502d50.114.1796797595012;
        Tue, 08 Dec 2026 22:26:35 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7366cb4e8sm6119087b3.31.2026.12.08.22.26.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 22:26:33 -0800 (PST)
Date: Wed, 09 Dec 2026 01:26:30 -0500
From: Chris Down <chris@chrisdown.name>
To: Konstantin Ryabitsev <konstantin@linuxfoundation.org>
Cc: Jonathan Corbet <corbet@lwn.net>, workflows@vger.kernel.org,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>,
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, w@1wt.eu,
 sashal@kernel.org, arighi@nvidia.com, rostedt@goodmis.org, tj@kernel.org,
 ljs@kernel.org, laurent.pinchart@ideasonboard.com, kernel-team@meta.com
Subject: Re: [PATCH 2/2] docs: coding-assistants: Tell assistants to search
 the lists for an earlier fix
In-Reply-To: <179674062993.79773.12632156565287114476.b4-review@b4>
References: <cover.1796704776.git.chris@chrisdown.name>
 <f538b63fff4c976a2d33d35d9986743e21568d6e.1796704776.git.chris@chrisdown.name>
 <179674062993.79773.12632156565287114476.b4-review@b4>
Message-ID: <axj0lpK1cDdA_Hp1@chrisdown.name>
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Konstantin Ryabitsev writes:
>I think `lei` is unlikely to be installed locally, so I would replace
>`lei q` with a curl call:

Good point, thanks. I've switched to curl with the search prefixes you
listed, and added b4 mbox --minimize with the curl fallback, in v2.
