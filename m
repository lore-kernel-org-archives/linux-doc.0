Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797014062;
	b=zuJND1WZxLxE/ObGm0n4Z6FcegbxyMIK8F2lpsNz7GZjqtpuCQMJl0SEcX3rxiZie6q9
	 9E4bKFxrz8Bm9jRATBN+N2Su5f7zC9sMR0Y0wAILiYN6WBmcyilqf0iC957hDWhRVMu5n
	 Uzi/gfv5IVPAQbNNO/53yUUwXZNl+68s/GNrmnZpm4FUQUn2k1Zn/jaVud7geVyFWL/xN
	 Tmx2JUMNopxtrIxWJ68gdLPH8j6FILDNgAQi11oI+3+By6uUIxWNxGCeH03Tdsu6c1Uz3
	 3cimwCYWzQtMMElvx9UFcoJ+yUiRVXrTBGCAbvvNhkE4/kQ2Mfnq2p91WxXjn9xsl4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797014062;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=KvN4rHbRPIjHCEqiaZhfN86/BtNb+lTsDWICX47nHuA=;
	b=RAGvD41BE4OjFcrAM1NkxVmPBiUFTYPGx56+AP3JTXMAIBy0vOBMjd6YjSfc0v/4U7lp
	 l5lbzjayL0dBHwmpVU622xwC6EmYxHWNc4IArchRIi8bk67iHEdrLjfX+y5PxNOZLBteA
	 a462y/vc3Wgyl/R3q6jgJwwHRxHNzlBARmD5scPbn574yrvRLG98TfnycAv+4Rud1bfBZ
	 N8URbjxCEvWuxwPSl+0USJwUIwJmbdFAwTLMtNU137qSXLeDR/OKMYOJMx5whL/KZAJKt
	 MCOp3WdvILGBqlPyhHthElUO36hiN7J74+ju1YeKZTujUTPHj8J0m+24x1dXaK/bWeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=v+8CRjmu;
	arc=none smtp.remote-ip=74.125.224.54
Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com [74.125.224.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 061EA606A6B3
	for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 18:34:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 061EA606A6B3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=v+8CRjmu
Received: by mail-yx1-f54.google.com with SMTP id 956f58d0204a3-67db23d8892so1091501d50.2
        for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 10:34:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797014061; x=1797618861; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KvN4rHbRPIjHCEqiaZhfN86/BtNb+lTsDWICX47nHuA=;
        b=v+8CRjmunVNnrvlYB/aC3SaRJAK3VejvIwYhsktazPUEz2uoZFD6VfghLAhsFqZMVe
         BembqlHdoKl6//R2y+aKb0Ku4gnGE0skSwqR72jQvMQDpLIQ/Arxo+msCveXm+ZpocWq
         6shDV7JywWmw615ElWAejJyPQt+BiGM4e/PJU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797014061; x=1797618861;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KvN4rHbRPIjHCEqiaZhfN86/BtNb+lTsDWICX47nHuA=;
        b=reHneeOUrca7rJxvRS7eyaBM4jYLeBME2i0I2SxTQNL4P1Rn6+ud9kXB5dzQS+B4IR
         3nonb373y+EsUsnGhOMTNHqIYmMsN9xX1/ry1oltuF4n4PfefRLR8w2oZqJeZRi92CcA
         tBW7IodZrWQZIbN82kMfEKnCrRF+LNkbmM0VxE5L7Q57wZUvONQ2PTGGxgxGyS1d/MwY
         rUm9+q8MTz/yzlrNKlBuYigQ6MtCeqtEV5W5ymaqwe5/Tp7+ezphzwm6SO0wsyKO7Bei
         R3tSTV7oRnj0n+kQGALlu1G0g75ICZZNwgclnY2TG+STZRjpfsvz32+sKNgWXOTtWwP1
         2RqQ==
X-Forwarded-Encrypted: i=1; AL+hErFzuMyGbff/dZ23/xoHFJpBdpkYUHFagtLWAc6IVMDGRDmX0NJJ1j6uLJMC7yj30/MalLxsv2qFfyA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGdkDxnhYiNIalLBOgIgRne7RIRMkX/JQj/MIkrHyd5VjLjPDWR
	pa+WTYkpXdxNxeb9ZNl2s3lwElNd7GrXf3vdNR8N1Wmaoy4pOlWk/L/58B7kupvyd3A=
X-Gm-Gg: AZFdTZfbz7D5PPx0YECE9HqO/evLg0tNHPx54c7L8l1ctBDp7UNLTFsBwAQ7WLioxt/
	nx8jRbskYf4lrucuP087dxAPDN8PuKfYWjqsTKmaXLVRY6eBQ/2uNGKBHyR7xhPwJX5egndQX+w
	xbsEr9dv31xc7r76p2OCHoBezlQTZ+ua1b4gqg38GDF+L4yzpCtslSIorZw6qpMZ5u+BvWchsPt
	w8JdWlXOTMMS3AbtcaYsvFlgMW9E4wIdCKtbI2FcddnAbqMABen8F3l6aIUuXGPkcd0oz1MRccK
	kJqql3yTD31ZkibPTF6Ai74haTx+QXTR6PBn2f5XTDx7EJoqt9wPTTIJ4jzzC13rcV6ThBK9Bs8
	CYbnHnqjQwCYutOmZeCe7JL0zpu+qI/jDsSZSgCrnRWNKCMb9Nn7j3TJswGWuykD//TKJCfP8qN
	VNs4DjKayHjcZAlvC+Ik+RC8alhrXoZNLLZZVEmKnnq2WdmNQ4BhmYaI4WVL+6vTRlSn5ZdjSp+
	ErZ10j+bxSXuVVPsgVQ2EEc6mrZ3VIx3IUu9axWVhpRgqTjmU4EMxXXoxRuj4ve/RPSnmcGb8Wn
	cNXdN7B7svmckNbB59Km9D/CNuCbrWK2TpYm0xA8nu/ISlp0JJNbUnT1f19Xdb+x+S3SoEC911u
	gsN1aOfVklFSU30VgSOGYB4Srs0LBAUys/vS0+j6i8UI/xfvZAvLWGShpIG1lXlY/u6ZmAlglaZ
	FlDq55e5IQdbkDKatJI10FlhrYqvTYzJ9K7nXG82q0eAGwi3R22ur+cy6wHPl1mGviuiYF92x7a
	kFV+GxPfae1R2wo5gk=
X-Received: by 2002:a05:690e:191d:b0:680:39ea:8d15 with SMTP id 956f58d0204a3-680500aa12amr2330104d50.23.1797014061118;
        Fri, 11 Dec 2026 10:34:21 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-68050b98dc3sm1573599d50.22.2026.12.11.10.34.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 10:34:20 -0800 (PST)
Date: Fri, 11 Dec 2026 13:34:18 -0500
From: Chris Down <chris@chrisdown.name>
To: John Ogness <john.ogness@linutronix.de>
Cc: Randy Dunlap <rdunlap@infradead.org>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 Petr Mladek <pmladek@suse.com>, printk@lists.linux.dev, kernel-team@meta.com
Subject: Re: [PATCH] docs: filesystems: proc: Document the nbcon flag in
 /proc/consoles
In-Reply-To: <87o6asw4dr.fsf@jogness.linutronix.de>
References: <5d391311830fcf3c9e6043b6c10e0b9371b987d3.1796838655.git.chris@chrisdown.name>
 <871p7pzbn8.fsf@jogness.linutronix.de>
 <6acc98a8-c73e-4a76-923f-8f6dc4a7bbe9@infradead.org>
 <87o6asw4dr.fsf@jogness.linutronix.de>
Message-ID: <axxCKnYrJEtQwOHe@chrisdown.name>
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

Hi John,

John Ogness writes:
>I would appreciate it if you could also fix this.

Sounds good, I will send v2 now with this and no earlyconsole.

Thanks!

Chris
