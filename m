Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795929674;
	b=lsxlb3dAbG/TtMHn3DwUskdEgK/0bXHBselXYYnYBKWfnobtN+OjokVH9IwAMXYDTsaA
	 iR28KwcDtb1CjBydQ4BgBoB5aKCMJ0PaEQEWEz4bI5dGLelcD8YIu0eBfYtzM/s4idqh0
	 65xjkLjqVBdlNwTgrwc1Yan1uTdZdB59Pk12raI0CrH8htXmWuYLNbUCtOrQ2aqQH7AgT
	 MrOd08whlYuzsJfLkQv75nMa7fHX6uqaWiRd91sVERAKyW5Rna81kfFDreqJDQWmDQucW
	 Wp8wX6QNOnpEFyCzON0tLOpvPZCtjg9sPAkUj9opSrgA5ckjKvTIBo1OC8xEPAjRMhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795929674;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=tuNPLna514MnNfWgIFPRzLfVh4jUy8r2ecqNbLBJ4VY=;
	b=pnLgO/8k9BspTO4tmwIYGbek8AXuxCNtQooPNnxcvRBFN+URuVoryrBlbbnhAVFopp9e
	 gxC7wWccqUtRirRiE1jSWQ0jc9hB888bPe3XQ+66vaiLwdMMArN6CS3ib1OwmE2eZD8eL
	 dCn1c8QBvHHkjxZHW88Dv4eI7wAWUmxMFGADpR63ZXoLTyGkML0iu3RVGMe2moNmQVqPB
	 btpzR2m/MmV2h+56j/yRm3zRM+qSI/ADoO+6cr7otHZyiZETdEYTjLx70StgCn0H2G6dp
	 X7ZCv3T+TUTruiUBwZ3yBvaMYRH4k2ZbFIFdnJd3lXYPmj14JepmzNBvStMtamEOthA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=FibQnQEk;
	arc=none smtp.remote-ip=74.125.224.52
Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com [74.125.224.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA5E9606A32F
	for <linux-doc@vger.kernel.org>; Sun, 29 Nov 2026 05:21:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA5E9606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=FibQnQEk
Received: by mail-yx1-f52.google.com with SMTP id 956f58d0204a3-67dc7eb1442so10071067d50.0
        for <linux-doc@vger.kernel.org>; Sat, 28 Nov 2026 21:21:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1795929673; x=1796534473; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tuNPLna514MnNfWgIFPRzLfVh4jUy8r2ecqNbLBJ4VY=;
        b=FibQnQEkNEonUi65mrYY8qRucGC8zP+2oI20MOtNlBklBOSeh8IeaTW2HS746jbG24
         MkBlsHNK9JeZ+sM0rZ7Bkzso7jHN07UGADrv0sW0b19mrnDOu46hoBPkMwz/a/ImdEFv
         t2+ItWOdISxnySSARHGcqGYvwreVaJuuSLdVo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795929673; x=1796534473;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tuNPLna514MnNfWgIFPRzLfVh4jUy8r2ecqNbLBJ4VY=;
        b=LteNdCKTkEVb2zlixQ4L4A0LYcZX7gadFk0TaRXAZOIxUYhL5RaN+asRjFe0t18p5T
         7RWAU5YgymFzOxhdnsSIbiu8vDZ9VszMTK+m3/7/hsfm2cBId0dd/U4fW7AJ0+v6ri+O
         32B121BNTvg0q85jVa1Z7at+Y6GxUfMbg+AkqHoz0nWqlR4zQRdX/4jW+iavanmoNi+d
         ksJaMJE59LpweMLtPEugzbZmANo+fER20tp4pyyEZjvkzYF0dVB09ygUlvhEFOmC/RzK
         zMoKrqfPpv/xy+SMOK6vkX/OdSC80JzSKwQ8wiUd//b7CMY/S/lCHsDAzOesaeiqodAQ
         cnmw==
X-Forwarded-Encrypted: i=1; AL+hErEN7G7eSbXgtHZWmQ0kTOIx+9QzEGDgmmDadoCmCBae++9/6rJ7o3indCmpiXkY0+gXeQ6whd9h5N4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+735mktLDIILmbVB6lTBozAXbRig9Ul6wdcNLdnqX3XvKhNdQT
	Kztc2r36+w9WiTz66Do04uebxa1HNEWetN0V6wR0p73tei0RNN2rsIKzWt/AnjmzjgA=
X-Gm-Gg: AZFdTZc1XZ2GkrgltgxZ6oLhoeTBH0P9c28V61e4CyUNxAMosZfZNhTKyx2momsrKrV
	CH0Y7cLFz0aBPM721pD+Dkskq6Mzt+P9jc9PArzKu4KRpLp32/u5q6BFfR+beBDHBk0AK91TwPB
	Rb7GfxazT+N8Az3BbnqGcGGIxE2wPmp2zHnSNpq9TYR2DjQG5261ZNfO7FuKN9bjnJUDCrGtBFQ
	FdlaxBE8PviWdEwScW/0R9T6VKek6U1INNYEEqU5YHNCK1ldN2D6PeJuj1QVk63mUPH3Tyxf0Bt
	mqyGSyafW6+7HyEimDkX6h8enzXZjO7ETsAArzv1cq4QpUcaNqHqIH+iTbhn/oM+uc+jiSt3dxJ
	Y5RgBPniY39En4JCtVeU922sewQAJNjqfyBdNw2r1T1XKi7H4s/gOW0Fb4P1ZsLJcupcGf+rZV7
	Cy00GCYOUcoO9BHA3myvLBbN06YiYmNCJDleHvhjsiV2KMIGB4Iu+vBqbCdeNlL5WLJjf87Ebbg
	i/KQhUVfM/0u1hbdq+G8kVf+tH1QifVxc5tlDjNLgmFndnRX1JOa1W2NTfVyPIpPYWfI2qKAnPC
	yD9sy+J+5arOkbL/bk5bd/dvoqzZ2Sx+XFU11960VShkn7YAlcvRxaoa2f4Hpb5TYZ7srCwS7Wf
	cFQclpo+a96/83Byt3fXHDMx8d/K49/KHqykNlY9Tp6YHb26ltOgiefleaIAPqB/ubY/JWFF1LL
	rqaU9x3Ku/bqZwavQd1znpI1J2WIE/omKC+y8Wli9doj8GJiko1SJQ4iVw44ptSHeA/zcs//zrZ
	h36X+tFIzYC9snGFpXyamk=
X-Received: by 2002:a05:690e:810:20b0:67d:b995:a5b9 with SMTP id 956f58d0204a3-67df442229cmr8870772d50.49.1795929673056;
        Sat, 28 Nov 2026 21:21:13 -0800 (PST)
Received: from [172.20.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df31fa545sm13546379d50.2.2026.11.28.21.21.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 21:21:11 -0800 (PST)
Date: Sat, 28 Nov 2026 21:21:09 -0800
From: Chris Down <chris@chrisdown.name>
To: Harry Yoo <harry@kernel.org>
Cc: Marco Elver <elver@google.com>, Vlastimil Babka <vbabka@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>, Hao Li <hao.li@linux.dev>,
	Christoph Lameter <cl@gentwo.org>, David Rientjes <rientjes@google.com>,
	Roman Gushchin <roman.gushchin@linux.dev>, Kees Cook <kees@kernel.org>,
	GONG Ruiqi <gongruiqi@huaweicloud.com>, Jonathan Corbet <corbet@lwn.net>,
	linux-mm@kvack.org, linux-hardening@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v3 0/6] mm/slab: Support selecting slab hardening features
	at boot
In-Reply-To: <avdbfEfQHpF9Ez-e@thinkstation>
References: <cover.1794506262.git.chris@chrisdown.name>
	<CANpmjNP0cWB_670hYj7p+Dd=do1qEu4XHeW+c7sTv-MXi0UBTg@mail.gmail.com>
	<avdQEBP70kK8W7d0@thinkstation> <avdbfEfQHpF9Ez-e@thinkstation>
Message-ID: <awu2RTwwB194e532@chrisdown.name>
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

Hi Harry,

Harry Yoo writes:
>> I'd rather mirror hardened_usercopy= instead of mitigations=off.
>>
>> slab_hardening=on (turn on all slab hardening features)
>> slab_hardening=off (turn off all slab hardening features)
>> (Otherwise it is determined by CONFIG_*.)
>
>Should have been CONFIG_*_DEFAULT_ON.

Sure, I'd like v4 to take "on" and "off" for the buckets and partitions,
with one SLAB_HARDENING_DEFAULT_ON for the default, like
HARDENED_USERCOPY_DEFAULT_ON.

>> I hope we don't reach this point, but more fine-grained control should
>> be achivable if it is indeed required.

Marco's list syntax also gives us [no]buckets and [no]partition without
any extra parameters, so v4 will have them too. The buckets only cost
about 1 MiB by your numbers and the partitions about 18 MiB, so a
memory-conscious host can keep the buckets with slab_hardening=nopartition.

Thanks!

Chris
