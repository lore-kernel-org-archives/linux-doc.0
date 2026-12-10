Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796897422;
	b=A18zq4foSpCfPBXWVHhywzoAXAwVZ+REo0LVSZITsIpJeMTp6I//lIzv7HeAjqrhYQz5
	 40xAjavTUxZPiPGDYpJ/vedKpO3k55H1EiNWXjB2cAiAZXE9DYwpuCJ8ATai3/b80zoTT
	 EkvFJ4+WQ5q8b0OPQLSXnnsxmtB3YqqL41SUSOwfCHvoHLmYgA9JYWlxq85ThFs6UjPD4
	 COu/uu3DWUP8Zx9PuHhMxd7XSiEBHICQ/t3q+FC6NQ005BOny1g3OifoWmD1XYZXwvndS
	 WDZ6YLl7uIAxphnVW7qmXoQ7pz/ev7bE95gbDRMMNNc0dML9egROwgHYZnL2iBQQL8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897422;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=RTYM7a3atQtYl0hSXPLLSDl2eLjGAiLb6xNrzGfQSj8=;
	b=XI9ithvhc11sxy0Qb4dWGQrzsz00esIXGe1wMrAh6qfgC1rWFCdYTjbYcfqcm0hMeFvI
	 HkvN9NdAkSRoGKhN2hL05E4PD1gq6MM3S04cai/UXhw6g3zrtEoqNjNeUBuG3OkbW0NXe
	 6amQJnwg6aeb7DYcQNzd4zIHuxJ1wyq10SENJEgpazrlyi9pdhkFrk65gX9MnMbf5s4eQ
	 ZBFur2/I1h5b6eCBwxHA5mCDLA+0YA7hew6vSBFI9kcCs3aB8vDFK758EmzCK7S2J69Pf
	 vzDZFlcRMlPgESrk1/rOSUc+FSkUNN1Ww0Uq4rbcRxWxro5RHsLvEdzhkUOdVY0IyTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=IsHy7T84;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5323D606A697
	for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 10:10:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5323D606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=IsHy7T84
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bc08ef4666so6876375e9.0
        for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 02:10:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796897419; x=1797502219; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RTYM7a3atQtYl0hSXPLLSDl2eLjGAiLb6xNrzGfQSj8=;
        b=IsHy7T840YursS1dSUFh3PeLw6rGBNFrYUbJWFSHzhIgwn/1ARA3KHV+W0OjMSlRQ8
         dk4p04/fAGfQW8nSoZJWHQ8gM8BVx2S51Hjjd/u6P1rfzH03v9LwaUcHL1tLPPXJP6lr
         i50eosHD83UPkTu/REBNGarvohXVZTkfGrDJgItcmsx6fu/0ow9zTiGC2mHR6erXPyDa
         zeuAct89jMVdd72eqrwe9phg1tKAC/sDbMDO066TBckzVltKKeXlZEix2xGwiAfIYnyZ
         NYGdsi2C4nfmwbrjZRw3RVlEcdJyCMq/TfFRGlIwOEcU6d02WsNqrFIUlYSHgZcSLYVI
         7GbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796897419; x=1797502219;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RTYM7a3atQtYl0hSXPLLSDl2eLjGAiLb6xNrzGfQSj8=;
        b=bfzlw4oqdTEIvtbzSz9o3aeIO2oMsq2yViG+mGRk1b9zBHsTv8xv1ojw9qtuV8vPM4
         iuua3utFofjspHmoSGRH692yrbsdnjJZgG+X9np+g3nl89MXQ7bt5rdBvzeW+29KlwIs
         EEiZTur2dz/JRe21h6vwP82zK4Pa7UcgsjLW91ucJXqcvPLydwMEj8yzgNLy8iQTXZcB
         ZOECxxl5V1O/M0JyN1rUxxDnoAuEKKqJLb19Gn8hWiUXm1WAKJyZWxyHIO0PgY+Ij2Wm
         /IyRBQ4RIK9pV8MjW4fHdJnzWHL1zV1HWSgSqJYTeNv5jdAcC76JisDYxxevQuw4YNfZ
         IHYg==
X-Forwarded-Encrypted: i=1; AL+hErHYZUJiL8ESADnOK14CaK3rPL79lJdGbvgqdhSkVv0jTwEDbrjmDAjdTSm8kEqx6rrFCo2K+ESU7fY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+9v2eH0qkpz5NGhAzivmGER8jJ+4364StT7qxQ8bnO0AGDeuEF
	7082MA4fR7CwInud54ufTsFe7blbeAaMjbR8S8FbvcO6dZlNDtJMJ4OF+B76VlU3+qI=
X-Gm-Gg: AZFdTZfU/A/nnK8Iwa/b32/FSw3e+dOnPT0V9M9Aqge1RJVbki4XZA4AK/QLav49ThU
	T3CFJOScZ+KxBikeqO40kgEPlYlImDB9Gge2XSgkoZukBUFjTp1XCS8YVEyYyDk6MfrmcQ5McAG
	3vpuT+CtPFuJFHV3/IGMxm/KEYbNmdG9JOEQ1BxtwuguwK/RYyu4vMkKRI9tuaSNfEp/TZBUTDF
	LpVdZ0jXFJqH1uzOGv+GXxgXr2xACXfPfGskYsjYMLizD5l4gCZ/Fg8Joj27PzEp0+jROYHfkUM
	Hbd+L+oDfDizXLCTp5uBh6kv6NjV+UZiBdE6oOiBORxNTYj0PbBioK7oo0weUD4yvwkEqbUzg++
	SX2j2A3n5/tRh7br1a99Jj2uMu29b1EjMT76YcjQEXVbybI4rbltsuCNyUnBrPIQHTnuYkyCBO2
	gvtiv8UTtBR7ozDrEA7pW4pJFm2CsV6ZJZ+kemH0PNgxrcBigdeJ2kgVtTRH4LR9eV1SlkcYbQL
	NMljroAx/7liwjCiLMG843kHWVb3wQDpqejeQzec5/Tfi3HP7Uu3LOjPe7A1ZR0TgUvj65cQ079
	k3N1ppEaO0F1jn1idvIK
X-Received: by 2002:a05:600c:6216:b0:4bc:237b:f2aa with SMTP id 5b1f17b1804b1-4bc237bf432mr7688825e9.11.1796897418665;
        Thu, 10 Dec 2026 02:10:18 -0800 (PST)
Received: from pathway ([176.114.240.130])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a00f463sm52997575e9.4.2026.12.10.02.10.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:10:18 -0800 (PST)
Date: Thu, 10 Dec 2026 11:10:16 +0100
From: Petr Mladek <pmladek@suse.com>
To: Chris Down <chris@chrisdown.name>
Cc: Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org,
	John Ogness <john.ogness@linutronix.de>, printk@lists.linux.dev,
	kernel-team@meta.com
Subject: Re: [PATCH] docs: filesystems: proc: Document the nbcon flag in
 /proc/consoles
Message-ID: <axp6iFnyFgADDT9J@pathway>
References: <5d391311830fcf3c9e6043b6c10e0b9371b987d3.1796838655.git.chris@chrisdown.name>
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
In-Reply-To: <5d391311830fcf3c9e6043b6c10e0b9371b987d3.1796838655.git.chris@chrisdown.name>

On Wed 2026-12-09 16:26:48, Chris Down wrote:
> Since commit c83a20662dd0 ("proc: Add nbcon support for
> /proc/consoles"), /proc/consoles shows an N among the flags of an nbcon
> console, but the table in proc.rst was never updated. Let's do so.
> 
> Signed-off-by: Chris Down <chris@chrisdown.name>

Looks good to me:

Reviewed-by: Petr Mladek <pmladek@suse.com>

Best Regards,
Petr
