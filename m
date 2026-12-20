Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797779766;
	b=4zF44JglikqjFXelsRToc5AC3eFSf5Jlzt/eQUPhws6lJQvsPQgXnBZd6u7pbtYuTDmF
	 bzd2xPitoM6KUdvQ/Rvo1veq5cvLeVcrU/vtvbggn0//KuKVgDXMNvdckE356v9nEkwt+
	 WlmFqkZxw/WhpWT3+xl2oBJUQSQYv+t/G9gRVTvA/SgpiT4NRPPOPiJR/pQZc90XOi0dY
	 5EiJo04KfB6sIQPYgI22egyp0F+XDTPJdlqji7ZgqrVj9dl0UMYT7bWEbOYZ20xeTLRN2
	 qmmTBAzGe3gXbeUr7L2JT1u2D/c6//kPLu+n428NN9aQ/5fJnSeIDU+igx3Kiv64TaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797779766;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=ak5Q+WZcT0t0YnIvkd6RB9VZOb6ZPl37hrcWhP1jZJ0=;
	b=f5lchd/UvdWKRu7a3kG1sNU/6Df/RNMq7MKjgi7V+nkIZv4ZNch+1OO7HViAyFhVG3mD
	 v1Ika67VTdCDf+4S1IE3wcoIt5cZ7+jN3SP58oMjcNKFXGyGOLo2Xwa+rVQtic0Xxb3Pv
	 7zNxnxwK8jlcyOAvT65XLuks6Ipq9NJhzcz5wnlPSN53KiiYwbNnYqMT9CLKD72N6BAE8
	 mO0U4MZx59g+jSgrW2R9Dgwks0NPDuOKbcX5k1SVKbQSONMPCHCyaq7MRFpU/GBWDBQAd
	 IXtsvzqW16o8PEvGIbvHW+7hPy1x3VWD2LpiQzXlz1JO9C3jXkymogw77rgXroFGY6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=HPd0piO9;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2591606A32F
	for <linux-doc@vger.kernel.org>; Sun, 20 Dec 2026 15:16:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2591606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=HPd0piO9
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4efce145bdbso130219f8f.0
        for <linux-doc@vger.kernel.org>; Sun, 20 Dec 2026 07:16:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797779764; x=1798384564; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ak5Q+WZcT0t0YnIvkd6RB9VZOb6ZPl37hrcWhP1jZJ0=;
        b=HPd0piO9O19f/kBrfHYub0mlHrdunOeNa66Lr4Jb+LprFngc/rAhxlnNBNZEh+hevw
         gRq6xmSCdCp/welsLYtCEirJZq/RC37WYXdJUXRFdiKNB7+E4/6mfJwaeU6teWcjT5AA
         7WF/bbtxPFUX33ePcfE6WZfnTTzqgOjQhv3IU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797779764; x=1798384564;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ak5Q+WZcT0t0YnIvkd6RB9VZOb6ZPl37hrcWhP1jZJ0=;
        b=22Vp2Rgvo5+7B/FqCVek/ORP9dADdqlm3G9Zkd3NJRtTIBPFnrUANRHpdlQLWU0brb
         L7PiNtfWjSema4THsuu08v76mNkN8JssanF9Yo+sXspoecY6ic0cWi+xeTJx6GNqiNEl
         xHu11SYQNrl4xLZaUkReA+WubmIFCOtZuxJEC6zQHyXXkfjqZfheJ8V9TWAdXPWl/VGT
         uhNvQHqt86fZ4/XBNkpq+3u5aAGOy+fWvuYz9sD0qyA9gr464sNkiNK//Vl4RZe8xkRq
         ognTVt7naXwT+w7bPTWStSPVdPotFg+C4gxNI1n9+CG66Lp1zhkRgDie5J+ZE85dRomN
         ijBg==
X-Forwarded-Encrypted: i=1; AL+hErEl96bcOX4T3UjX+g5ASDsosQrIFRSpeUM7U4EvtOkMKaI80tXiHcNwxBMTLN6Vyu6jVQTyjlAr9MQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEEJuiqNSfO77Pq2X4Jh2gaMj/KmXWXv0MelwudnPyYPIJPCmf2
	8MwWvC1i5Fk39l9XjBHyyqUBG6mfUQG7bUPwpfi+SYeYOcZF5z6P0pjMvawX+JyNql8=
X-Gm-Gg: AZFdTZdE0Q+1qg5aRyDTI0+1S1fZly5+Vh8ZEA4sWcIEybL5Ljs7v9Hc1uQXgpHHYmX
	51oSer+KTJYSt4vab6e0dNZpf5l/pmlBg4YqW5myGmDF1ZgU0VjvruURBCKOP9vZP3TUIoaou0n
	IcQuwD4886TfqJgjAOpVZ0NzD6Qv3k3mUbiWm6vCWmezK6/4EpWdyGoPuaTUrs7OGoPx4RoW3YZ
	gEQ59L5kqvs3uMG1/KEu98VkGQu9SfUO/vHpD3zXNtr7v4zcHpcgPNcb5xdBkRI4bfW/yhQ8/V6
	glFq2Vr9Y3zkkJu4hD1BbL3jGqUouAyXQA+qTr+eVDM//jJ1nR87M4fLoWWgfZ9Jj0Pv3whbt8e
	i+myKCeP5P0GHxzZHCiZaELSK8O3BnO08/wsY7O/3xksMGJsROwGkFJCWpoqt0OMPXmgJFh/BZt
	nhokyxByh/4XPwMtcpFbBycAojZy78fhJ10l8wFiJ24zONa3zPyyjEBFw5Ijqlm3CFOqdKkxwrv
	KGlgwYNzn5chEpOz6CzOCy/dZcjUDOAS4/MJMDs1tnI1E8r0uZpYiieF1biKz/Pakvhdg2nPrKW
	DFtwDLQ8FXfkqb9sY0WugM3UM4CcWUp2f24j8Yh30qE2Ql7olGNCd9Ur5sOwpH+k8RABJFpr/vv
	zk8nxSL2IG9SKS4og6KLY/XCmihzAcVJrrW9yxd37yAvCl6uaJVcYkHZjzoK6wIsqrsHulbJMPf
	9Kiino/SB3k5zQXyKU4KjIYUZOU9TSgDYMK4JkFAFnyW/k2ttF8/OpYleREaY+8YiUqHl10zvJ2
	vd9sZt0+nZHVn57mLDs7AzEnHWW55sCOT735aR5jnE=
X-Received: by 2002:a05:600c:64c8:b0:4bd:c099:7cba with SMTP id 5b1f17b1804b1-4bdc0997d87mr21801845e9.31.1797779764314;
        Sun, 20 Dec 2026 07:16:04 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f71f3sm148734245e9.12.2026.12.20.07.16.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 07:16:03 -0800 (PST)
Date: Sun, 20 Dec 2026 07:16:02 -0800
From: Chris Down <chris@chrisdown.name>
To: Mukesh Pilaniya <mpilaniy@redhat.com>
Cc: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Baoquan He <baoquan.he@linux.dev>, Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <tatashin@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>,
	Nick Terrell <terrelln@fb.com>, David Sterba <dsterba@suse.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	kexec@lists.infradead.org, linux-doc@vger.kernel.org
Subject: Re: [PATCH v4 0/3] arm64: kexec_file: load EFI zboot images directly
Message-ID: <ayfxMnMTdmnxzQ2q@chrisdown.name>
References: <20261218-zboot-loader-v4-0-40c431cd185c@redhat.com>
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
In-Reply-To: <20261218-zboot-loader-v4-0-40c431cd185c@redhat.com>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Mukesh,

Thanks for asking before carrying my tags over. I've looked through v4 and
retested it and all looks good.

For the series:

Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>

Chris
