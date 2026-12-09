Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837919;
	b=KAkS0J2Crb8od6MazbBU/9bKvS6YjSavRXKQMX0U6MLp3Yb6nDU+dU12/W/hc0M8HRgQ
	 I+setGImWoMYwwD0yVsSfLTmQKFUIuonaGpVLP0/FYNRfsfgi5QccknkfNqu7NOMWQYzw
	 ooKHg0TEQPjb3jv0f2HTD8FgI/K7z3V066PJNszOe7POxKEKNHQBbH1TPUrH8Ztv6xK4R
	 9AFoS3mmnXwyRw/ZEGRvyokBGs68iRDfPJoANyqknYb7Ez89FRG+Yba/JLdCfiGuwRJ+W
	 G9i6mJuXhss3ffOkZ+IFPtjv4e961Yuu6qO1CNIwU62YQ3KHx7wgro3GD7YxMtNaoUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837919;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=sGVyKr5UdCG2y/VIGwW3/dsUwP/5dQGh3S6/WHgzjZ8=;
	b=BKgBmrvXvnFeoElNTUltqlw1RCd7s2YIHwbq4JJzKOgB2fXbww+rAoywJKRcCQ5MevMI
	 Vb/g84w1HagJt3BSJGBoB2iR0YyteGPmpJcPaxNUmR4xKv/5i8ryKNvKiSaJv0OA3Fwp5
	 0x4B/PTBB1SzhDVIyTa4DLgIgkU/Ms5lVhT1AUhuLqkcB8xCFESenOgPWTM8oEaXeXMhb
	 X7Vv293QUo7nHhebF/XoGvnzvexuqUpI2o53vP7yjqoZ7nxavmy1xUf3X+AxQdWTjTxHn
	 8cyG/hPOIoN2LmkNhuIUWxatsxw47w6Z0Y9ertqanr9FEYKngxfPhEGv3wTbW6beMpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=ndkP4B+A;
	arc=none smtp.remote-ip=74.125.224.42
Received: from mail-yx1-f42.google.com (mail-yx1-f42.google.com [74.125.224.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BE51606A32D
	for <linux-doc@vger.kernel.org>; Wed,  9 Dec 2026 17:38:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BE51606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=ndkP4B+A
Received: by mail-yx1-f42.google.com with SMTP id 956f58d0204a3-6798eb0d190so766034d50.3
        for <linux-doc@vger.kernel.org>; Wed, 09 Dec 2026 09:38:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796837918; x=1797442718; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sGVyKr5UdCG2y/VIGwW3/dsUwP/5dQGh3S6/WHgzjZ8=;
        b=ndkP4B+AsjJkyQVjxY6rIJMTXzGhG9KhjKLiVdEissMGs9fMYsDbSTSFpY+UQjU/Rg
         /GIeHOC+zcyA2f34Mv32+43sTSzx5LNOwEmtObZHlMI8T155UK8bCk/J/GfqFiCWOVd7
         cSzbQysZNLTVliI2VSrYcki5YZ+7vyqzbyGn0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796837918; x=1797442718;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sGVyKr5UdCG2y/VIGwW3/dsUwP/5dQGh3S6/WHgzjZ8=;
        b=XJOozreEkD+daT+x84u7BW4nsGm0K94eWwMZReoLJiw2c2N3jv0obf6aOsHwHW/RkI
         LidVRa5kaQpAejdOD9ZEyO94Y/i4ShzAEv72GinSRGzHTWKQyXvAP/xAofECph+qyUMR
         BoxZ3YGsvTc9mlMESgxhcgsXHpLejiKTGuyz3xBYLV1Lrn204n4/vP78MzZtLFbi4qyC
         mLDPINDFZjyKcsSgUxjkHpvyT2BxydMaJ+9qs+J7rX84hoSJX7rZ0cirwuH1ASW2mOpb
         LnPWcHz+Qqjp7OXIaxYkz9biSCAvZCgV2YJPNjDSE53ukiXX/OoWHcRnyAMTaa1Q0CNG
         jbww==
X-Forwarded-Encrypted: i=1; AL+hErHzUSfTX4YDgeWo5awuYPQPwDUbyT65eU5fkGrVvrO6lOUuTVoFy9+NCyrs23tsIEuN6fpkFy6Qn20=@vger.kernel.org
X-Gm-Message-State: APuU4Z+KIRmTSlMhhBPYuumwHHdkZlJr1hOyBzp1I/R5ClCME6L0M1gu
	yWlIQ69xajbSLD1UafQnPDuI3lhrPEY/W4wBuOfztipT5XyVX/adyzrectcnZi2ggScDLv4osRV
	A0rpninuW1HTzbNI=
X-Gm-Gg: AZFdTZf1YO/fNsYK0zFQKMpalG+8SphgCm/Mzp2Gk+UZlOUjnwug5NoqK1bgmmeD8Sf
	hTo0sYi5VqLwOZD1GwNfnEyC3bQvtRGDqmP1fKTTXIWuZaUs+kfrO2TWmW54eFb6oWIsvCrbdvz
	7dSW2ZJ7xGoWXGx2KZpnw3FiwEaLGG+oEvgFnUnLoZkTNWaR8AWo5z5hREnDoNBIXd31Ja+iv24
	IWZo8FWk8kzYdPpOhH5VZcWRIsQKZSxUFDKRRO8OhVbtM9t3oUAEtltit1Vg0za6nvH2om7fDA9
	OK8vMmf/geB0E+r21sOQFuE50W3erHaIBu3sqaUSxk8IFsh2krmpy9Lowd4kWy4wE6uWGvFzAqa
	O8aTCn7sjvV5Ktjw9xhap8k9s0nBazjMn2mkxrlXEapDa0/L+TREKIsMNjkcOH2PqKxhdHSMle7
	FUFZvcUswNVVgJEWKFPJjx9cwCl8t8fRqzqtqerokX+4GupIJI2/toklpKFWiJi/R1+Hw/weNGJ
	G+IKiSW0mkhqprWtFS42dVUN2nQNZLHPLB813mp2pcHZEYKwoJ/Pd5R9ztE7s8Wzl+5LqqnkvIL
	AIqTU56iC89aLn0t6URHm9HWK3kJyvNUNjghR2HtfMWM74FIHPslsaIFKaZH/cQ4WLd6ec+MAim
	6IQYhwp66pSEDV2Yygi5F20plzuz84TSW2CD41FOyVoCJL+Yh2NM9d2xtdG8WYmv41V3Aa/RzHj
	SY0GADYPmQ2kfSY1Q716Cm4/PVSkeKjem3vnNpJNMRdluivM3nITInfT14yCUmNxT2xjHgXcmEV
	Na1vXaMQi3pFFjWw0g=
X-Received: by 2002:a05:690e:484d:b0:67c:2350:fa6 with SMTP id 956f58d0204a3-6802db16fd4mr889240d50.47.1796837918098;
        Wed, 09 Dec 2026 09:38:38 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6802caf4b83sm1581336d50.16.2026.12.09.09.38.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 09:38:37 -0800 (PST)
Date: Wed, 09 Dec 2026 12:38:36 -0500
From: Chris Down <chris@chrisdown.name>
To: Mukesh Pilaniya <mpilaniy@redhat.com>
Cc: Jonathan Corbet <corbet@lwn.net>, Mike Rapoport <rppt@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>,
 linux-doc@vger.kernel.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 Pratyush Yadav <pratyush@kernel.org>,
 Pasha Tatashin <pasha.tatashin@soleen.com>, kexec@lists.infradead.org,
 kernel-team@meta.com
Subject: Re: [PATCH] mm/memtest: don't overwrite KHO preserved memory
In-Reply-To: <17071821-3202-4010-9e69-11786b35192e@redhat.com>
References: <c703bd46244910a2af6dda58277c4bb101204103.1796785170.git.chris@chrisdown.name>
 <17071821-3202-4010-9e69-11786b35192e@redhat.com>
Message-ID: <axmSHD658nhKrC8r@chrisdown.name>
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

Hi Mukesh,

Mukesh Pilaniya writes:
>The panic quoted in the changelog is a latent NULL deref in KHO's
>error path, not a direct memtest fault. kho_memory_init_early() leaves
>kho_bootmem == NULL while kho_bootmem_cnt is non-zero on its err path;
>free_area_init() then calls kho_bootmem_overlap(), which dereferences
>kho_bootmem[i].

Yes, you're right that the panic itself comes from the error path. That's
fixed by patch 2 of my "kho: handle failures to reserve preserved memory"
series [0], which sets kho_bootmem before anything in
kho_memory_init_early() can fail.

>So, clearing kho_bootmem_cnt in the KHO error path is the right fix. A
>NULL check in kho_bootmem_overlap() alone is not enough because it
>leaves a stale count behind.

I still don't think that's enough :-) By the time kho_memory_init_early()
runs, memtest has already overwritten the memory the previous kernel
preserved, including the handover FDT. So we should still make them not
selectable together, especially given that memtest= may be carried over
from the previous cmdline innocently.

So unless you have any objections, I think this should still go out, just
without the NULL dereference in the commit message, if that sounds good?

Thanks!

Chris

[0]: https://lore.kernel.org/r/3984142382337d767194263a4e23ad15c8814a81.1796530230.git.chris@chrisdown.name
