Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797160949;
	b=tpqnUAS9dJNKSeqGS4IwU3hJDh0/VWlOpFbPuqAMDlDN7uZ7m1edy9buqqojG9hKWIzB
	 TBdWdKJyBVK9tkEujRTk3rk/V0IG8sjF+sH5qpNksT5tKQtlgbPSOZRlQ4PwxhVTFkkJD
	 LfYjMrW8k5T4paXEVc3X9vbvMd8+63HZQqSc5Q4jlQh9zL+9AesMVPwCsVAGO6xI2wi85
	 dW5f49wahwG/ZlzUWIMH6HMKqwoCB46mcaMorTkWq23Kd+Zc51ZXD9l7nBuvj2WkJIIZF
	 lNJgqRSBRtCNZK+CdahrpVpRCOn3ut6qtutZHUWV+mR5Gg6Wv6ds3qftirZidIUAftQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797160949;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hdpbk6zm4Yx7KSuSCQ6CHQKwROGm43G0r4dUM/KvUPU=;
	b=yNH1kfhaa7Gmes3SWKaM5S/G7MqigDRu38D3N81G2ROcBbURqgqX2hUnDC+bDVuZLQ/x
	 bybr4D+6RCcpBYbmLT/8m9/B86MVIKl1TABB/BmaLU/sisO2y0v5w6gRLOfUFVIFDiNI3
	 SYIUDcLJsCRYtjSo4bfk5ahpUQUapuYuxelCB5DvnbQ7hTHC6GV7VVG/wEW6sSHSKfR+8
	 CnHJftiWBL3mr+d/NNUQlWj7Ml6t6Zg7vRD4MDxDnBWCDEGLzu9rXNood+4OfSxjncbo7
	 wDuFYvRSQJeUhiiYHv/IGApDVy4P5qF2YQ+BoGlTWah8t05pfnZEDhBODG5jA1oL9gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="J/Wubo/y";
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4559606A32C
	for <linux-doc@vger.kernel.org>; Sun, 13 Dec 2026 11:22:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4559606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J/Wubo/y
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b546061d58so5771428c88.1
        for <linux-doc@vger.kernel.org>; Sun, 13 Dec 2026 03:22:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797160948; x=1797765748; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hdpbk6zm4Yx7KSuSCQ6CHQKwROGm43G0r4dUM/KvUPU=;
        b=J/Wubo/yG2+h5WOcu0RURbCH+T9dnfcI5clBkhid4zowFRlJfiLXmDsHSKT6NM0DUJ
         Ewx+oO8Ru/LWKyKVDvidutEQI39Wn+ONYHPv3U3zWR2dD0tw0otzyxVVT6RjUsm3ojdi
         J1DL+z65t6fuGvRP4zqT/ipf7w5Ee0LysnFTgz+3Y7i2aSuwmxmJW4yO+iIWCcZuxwXZ
         0F42Ss+LZjIUEJfBV9vSOfCxD3JZuUO1s+Z6qGhcoYLvOZUnv2aKwlLqQnYyzTMooo+Y
         jKgQwGK0tcHPhNr9xy2d1VE/PUkqVjVjtmHo2ow2MRk0iLAdlyKJi5Mcuhb6uKUh3mAa
         FEsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797160948; x=1797765748;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hdpbk6zm4Yx7KSuSCQ6CHQKwROGm43G0r4dUM/KvUPU=;
        b=YyLcF48xGAGQWsLN1KfDhPi4WY2hvJ2fRwfiI4Y/epywduXVHTnGUXptn205rXWgxI
         nk8yMZ4ds+TlVCjF58qoC+n4VY6PJIxCgE6dQo8f6eP7qL5oH6bmGxgErmrbFahHL8j3
         k+GDkXpXKacxdcEfpww1PvNK083iHR/A0P7TcPK2G2vaHFmYOhfjo25s9Tjv5hmSwoAW
         jRkbPPN3dw0YrH/JKl1XVu2TUGeQQj9auSszYahacErN+EP0+EOI4AfoyhTDiKZCp9qT
         oRhN9NeYy16wHtTAjbl8VAzLQ+IuywcVslh4Y3KjED+qDmmYlOnYiAw3a92DxWT1QhJ0
         i76w==
X-Forwarded-Encrypted: i=1; AL+hErFRbWrAEuFPCLK7NU8VW8xJZPFxxKk2vwN1K5Bl9+bqGyMlu80BBLe3rOhipTJGxqraTuGD1+2HAnM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9PiOxpUzKIsM+QM/HxKvwVSkFNsc1YVezYE6CSr3tNdrIyiKtl
	rp9NJ5glFEYMAW7aYu7FvCkKyNtVwIMc7DZOtnEIhA3qmoWANvGwhpbx
X-Gm-Gg: AZFdTZdSryaPMO7glR9Hs6qaPz6ynf1eIbxv3TD5QhMJHBSu4M2C/0ZXrlpTyJ/AJVR
	UZDyRkQwx1Rig6mhs1sKJiJ/Bexj5VWqEOtcpddbxVXWjynccCzpbav4+D12GGodyOO2myDNh+Z
	tWVQGkkSEztils9sjxKuLTm8GZuR2pkQ85kJ2uHiweeNEZgsZpI0mW7muw03kIBV2yCm49gqTnN
	mQ8KW/7M5ZCyH5H+KD4My/2pN58KKDghN3jElAd/XFn6IPF1TYxZpcTdZi2pB++dvgaVfsqHrJ4
	a1/OjvbB2991xVERIFAe9jkx3YWteAzNcGe8B1ZiHHoBquF2hIW54nbUSPMUxaIyaC6Fvxf6ZPk
	uMx76wWJ4y9SHwe9zuagow7ADLLNUBFgbdSEN+6LhzmKpK44dyp78qy+ImLT2e1d/kR37ctlOQy
	j0qfxkMgyuZnA7zuUHBwcf/zbhbej0rb7WxJP6k9AMjoyhZvYdOoC9FdGjiMZooh1+SNsexTj8w
	HkYGR2of5bXqz6USBfcuUobQ3N3e7JCbraRJfpXIVmJ6Nots/1F0vikg+2zkk+ZvLtjNUaTpkCY
	FMPKbQLgI2ddVqUk6JY6o0RRbfaL2bxh8MsTP7HPvX2JQCg+KSYOUA==
X-Received: by 2002:a05:7023:c9da:20b0:1b3:b8a2:825d with SMTP id a92af1059eb24-1b6250e57admr2596606c88.3.1797160947629;
        Sun, 13 Dec 2026 03:22:27 -0800 (PST)
Received: from ubuntu24.lan ([2a10:8744:55b8:8f4a:ff78:50cb:64f7:daa9])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622170382sm13976327c88.15.2026.12.13.03.22.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:22:27 -0800 (PST)
From: Yiyang Chen <cyyzero16@gmail.com>
To: zxyan0222@gmail.com
Cc: alexandre.torgue@foss.st.com,
	andrew+netdev@lunn.ch,
	chenhuacai@kernel.org,
	corbet@lwn.net,
	davem@davemloft.net,
	edumazet@kernel.org,
	jstultz@google.com,
	kuba@kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	maxime.chevallier@bootlin.com,
	mcoquelin.stm32@gmail.com,
	mlichvar@redhat.com,
	mohd.anwar@oss.qualcomm.com,
	netdev@vger.kernel.org,
	pabeni@redhat.com,
	rdunlap@infradead.org,
	richardcochran@gmail.com,
	rmk+kernel@armlinux.org.uk,
	sboyd@kernel.org,
	skhan@linuxfoundation.org,
	tglx@kernel.org
Subject: Re: [RFC net-next 0/3] ptp: zero-syscall PHC time read via shared-memory mmap
Date: Sun, 13 Dec 2026 19:22:20 +0800
Message-ID: <20261213112220.533100-1-cyyzero16@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210123421.2340826-1-zxyan0222@gmail.com>
References: <20261210123421.2340826-1-zxyan0222@gmail.com>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Zxyan,

Interestingly, I have been exploring a very similar approach at
work and ended up implementing a shared-memory-based solution
for fast PHC reads.

> - Is the fixed 10 ms default refresh period sensible, or should it be
>   derived from the PHC/counter drift?

One of the challenges I encountered was the relative frequency
offset between the PHC and the system counter. While periodically
refreshing the base timestamp helps limit the extrapolation error,
it does not compensate for the frequency offset itself.

This may introduce time discontinuities when the base timestamp
is refreshed, resulting in either forward or backward jumps even
when the PHC itself advances continuously.

Similar to the current proposal, my implementation does not
compensate for the relative frequency offset either, as the small
discontinuities introduced by each refresh are acceptable for our
internal use case. However, for a general-purpose interface in the
Linux kernel, I think this is an issue that needs to be addressed.

I suspect that addressing this properly would require some form of
frequency estimation and clock discipline, which might introduce
considerable complexity if implemented in the kernel.

This made me wonder whether the existing auxiliary POSIX clock
infrastructure in mainline could be a good fit for this use case.

Auxiliary clocks provide independently adjustable software clocks
with vDSO support for fast userspace reads. With the auxiliary clock
support in phc2sys, an auxiliary clock could be synchronized to the
PHC through both phase and frequency adjustments, while applications
could read the synchronized clock without a syscall.

It seems that this approach could achieve similar goals by reusing
the existing timekeeping and clock synchronization infrastructure.

Thanks,
Yiyang
