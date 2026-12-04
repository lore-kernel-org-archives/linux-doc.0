Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796424930;
	b=mSV3xZCOuLaz7Q51Aoogafn4Je9JqBVhEP4IrWjqEj14k+nXvKBCN6ql9sU7mo9l4xia
	 Op9hhwxJhOlrJBIIbOF33lSMB+GUo8BlJePViljGhKm7WEm+msvwui0jZVeJ4Jl78b1Ey
	 hKzxhcxOtGM+qhjWbe9Y2yqgM2RWlY0SDjTr5FCr8VCxkEzOzns9i/vl2GQFYj3/A/c5W
	 Whn8BX7OODqbojrS32jGXut6u6mQduGOHfOAIu05mrm/v5hTzcUAbmlc88JlEVTbYKYNx
	 +SI7Fx3icVc21txO2p93YTMCQfw9ifiMWc91pkAu0G1M266uBalP7j/exMeojTBo9og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796424930;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=krQKpAi/jDShCPPaxL0op5W7RGGznvwsahnf3GqPjME=;
	b=fKUSNyzTCd8Q21+sjyBIbfCxNWkt7xB90G/aR4Sv83yne44TqjlJE92IML24SVonbUbw
	 rd1sPBIGFFdUM2RBbJsY2hKpMRmKnYGgu9joshh2K89lsUDREvqe7iyTgbZ6AtC8HyZb4
	 08utrE+lIrZFdBbjPGtEbrkoPxLTXmdbo/YEGJOOAvUvhR0tlLosyPjdS4yrDd2/38ILo
	 6FfRh51A8nAQhExvWpIQhhp0tCqYXWbLCPcIhHdHtKHaIMXb4d+vuMGLpK5Kw+fb/IIx6
	 sQQwAyvJtxXLRHqWBGDhdmtg8/cSP4s38kdIxmZYWMYIyDPZvyRptxC96PpOoSsU9Ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dNWZiIAh;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C08A606A322
	for <linux-doc@vger.kernel.org>; Fri,  4 Dec 2026 22:55:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C08A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dNWZiIAh
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b4021b572dso837336a91.2
        for <linux-doc@vger.kernel.org>; Fri, 04 Dec 2026 14:55:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796424929; x=1797029729; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=krQKpAi/jDShCPPaxL0op5W7RGGznvwsahnf3GqPjME=;
        b=dNWZiIAhM5xicPa8oCl9CBjsQNR0ekuboBuCGHC71w7TG4E4E2WQm667kfFOiJjXqW
         i7amsnXctMlt6Gqn1Ap977U4iGn08/MyFIB2tndSooAyaoNMb7vyOgKZ577EneSrohmP
         g04/7/tK+UcVGoxRX2+1VqJWSjT9ZilzUhA4HWgK0HyvqFv6nIwIPPvspubK3o9zZ6yC
         p4c48F5lE7nmG5hSQqswV0vSqr/WDBB4geWIJZOa5tMZh3+P5TtN/19ETSbLH0KwzDhh
         JzhWL8uvD23Kl1sb3o5BtrRUAocHPhgCngkQz7ouge5dn43jrjmBcoAY8Kymm+20zAix
         fN+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796424929; x=1797029729;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=krQKpAi/jDShCPPaxL0op5W7RGGznvwsahnf3GqPjME=;
        b=iObA6tqt65peNc3CT8MzXmyp6+PWKdGP30rzwOmZwY+ncRnPL3H1bgMPKfKokKy68O
         tjowl+te8aKQPyzvdidZ/BhOeHZPHFQ6FP8uW+Y1LGz7RBXFuX4uUdVZL1DyQWnM+/Xa
         DprsYfrrdntF5ir0pUkBEUc+SkTRwOnUh/IE+/+1DsxKvBHuK04lJXV5/EkgY+hC04Pt
         doF/I26UfTMqLreJ3yNV8Ibi+cw/dWkxkoq10U+jL91rBHm762N6Q0n5R1R5uBvjxlO5
         cbX5vftaMd1esw42DCDSMBvYvcB6zGOL7g+W+YtzQhppckJRt757boz10BYpsPi1yQ9x
         +3yw==
X-Forwarded-Encrypted: i=1; AL+hErFOPDhnuUB4EW1YRpXeLD+PWfusmtIYM5qqEoeubf4xM5ENQOs+F7R/+iQIMmr/vrNGW+s3mu6kpik=@vger.kernel.org
X-Gm-Message-State: AB4q+uGxYjIKjxlR1akdevR3pbuPqm1rxHg+AEl3Lt7L4gwjt7G7WZ6+
	qEm8B0U6BnZFTtgl1jwzFn7ytBUpA2EdwYJz/9d2KtXibTKXSctye8JnFNCJmueYjA==
X-Gm-Gg: AZFdTZfe6EJf1SYoJE++lNwUkIUSuEMOAfa9d3k6KB+/1qaSVLD3qjfH4i3pN5qqUuc
	mezhibtyvIKWc5J2Y3u4PjznYV0AfVIMdLI+DHAeojYfEDa0BwvS7L3n6SLG8jd0U9dIudje5kR
	EedsIfn7cDuxtV/7W7M9uq2iSrY01KKhOyDAc5JUs+aUyyWq+eoVvmh5OdUdQ+uSuJoUJXRVMI6
	d1iGD5Q76YmmlQivIuMv5dSdfEIYaoHWXJ5OSNxQc9Rm5zCdxFwiSzt9UD9Qe6g3vJ75y1v66ZR
	vfXXZSEO9trI8ziBzzqQ0G/KVBe/KEeQBeBaojnkG1ZIrpULPvLS/5FDh7f1jaiEWiZtEq+HlEJ
	fNu8CPxUOm6OOsAYAM7a80oWowSA/L7Pb53GpQ4m5DsiTTNOXF1mvsuc7fdwWdKZ8x7v4fnBfH2
	8OSCNIEJuy0ai7GbfLDy5Wnps3Iaa/P1em9CRTe7j5hfvNP8gGR4A00wGSkEbYv10Pvty8hKwJm
	C/CRCQHHNz6M99bnm6TOE0k7DWdP5wV81ArSkFIlRgBiw0ZHyCpDwvUGc5D9k1NYfZDls+uzWgO
	4GtuKQfdLucNUkGnvCqZoGwf4XLQhtzbEIEDrAMEBsdpxMIQolgbPLPbxJ+ukytL
X-Received: by 2002:a17:90b:184d:b0:3ab:4f1:4f76 with SMTP id 98e67ed59e1d1-3b5e06628dcmr3246630a91.24.1796424928808;
        Fri, 04 Dec 2026 14:55:28 -0800 (PST)
Received: from localhost (33.79.127.34.bc.googleusercontent.com. [34.127.79.33])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc56313sm5863919a91.14.2026.12.04.14.55.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 14:55:28 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 04 Dec 2026 14:55:27 -0800
Message-Id: <DNCBHMQP8E1H.3A7UOW2KCJZAB@google.com>
Cc: <kexec@lists.infradead.org>, <linux-doc@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-mm@kvack.org>,
 <linux-pci@vger.kernel.org>, <linuxppc-dev@lists.ozlabs.org>, "Alexander
 Graf" <graf@amazon.com>, "Alex Williamson" <alex@shazbot.org>, "Bjorn
 Helgaas" <bhelgaas@google.com>, "Jason Gunthorpe" <jgg@nvidia.com>,
 "Jonathan Corbet" <corbet@lwn.net>, "Josh Hilke" <jrhilke@google.com>,
 "Mahesh J Salgaonkar" <mahesh@linux.ibm.com>, "Mike Rapoport"
 <rppt@kernel.org>, "Oliver O'Halloran" <oohall@gmail.com>, "Pasha Tatashin"
 <pasha.tatashin@soleen.com>, "Pratyush Yadav" <pratyush@kernel.org>, "Randy
 Dunlap" <rdunlap@infradead.org>, "Samiullah Khawaja" <skhawaja@google.com>,
 "Shuah Khan" <skhan@linuxfoundation.org>, "Vipin Sharma"
 <vipinsh@google.com>
Subject: Re: [PATCH v2 01/17] PCI/DPC: Allocate the DPC save buffer during
 device setup
From: "David Matlack" <dmatlack@google.com>
To: "Lukas Wunner" <lukas@wunner.de>, "David Matlack" <dmatlack@google.com>
X-Mailer: aerc 0.21.0
References: <20261106004218.604799-1-dmatlack@google.com>
 <20261106004218.604799-2-dmatlack@google.com> <axKnTqO7TXbMx43H@wunner.de>
 <axKpQb6kjwNRIn2w@wunner.de>
In-Reply-To: <axKpQb6kjwNRIn2w@wunner.de>

On Fri Dec 4, 2026 at 3:51 AM PST, Lukas Wunner wrote:
> On Fri, Dec 04, 2026 at 12:43:10PM +0100, Lukas Wunner wrote:
>> On Fri, Nov 06, 2026 at 12:42:02AM +0000, David Matlack wrote:
>> > Allocate the DPC capability's save buffer in pci_dpc_init() rather tha=
n
>> > in dpc_probe(), and report an allocation failure, which dpc_probe()
>> > ignored.
>>=20
>> Good catch, could you amend dpc_probe() to handle the allocation failure=
?
>
> Oh I realize now, the failure mode is that save/restore of the
> DPC Extended Capability isn't performed.  I guess that's all we
> can do.
>
> In patch [02/17] of this series, you're writing that this happens
> silently, but I don't think that's true.  The user does get a splat
> when kzalloc() fails in _pci_add_cap_save_buffer().  So they know
> that something went awry and that they'll have to live with reduced
> functionality.

Good point, this is actually not silent. I'll fix that up in the next
version.
