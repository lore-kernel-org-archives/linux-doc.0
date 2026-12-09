Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796814204;
	b=ioJMEhh/BcNC+CXdVqwe/iMzMnbHeWFcB0ifrF1zIfWpnajSegvxycrn8EEYdQm4Cg/u
	 RjibaxgnUa+xLXUqQT8TXSgRYWevc2sDEmt1c5Y9RfHeUm006WU+4Rt8fcRaF/wWPRJBh
	 VPjshmoUTX3MhUO2+wFLOTRCmL/tByR24ZuMtGjUxFqOzHTfgKG1fBCVRcv9QzXalDp2Q
	 jD2EOSTTpGlIF7VLWEI4YHRlPGo4Vg1aUhyrTlJtQ9czWZ852riBGiocdT+wD8Ml9vHYn
	 Sjm0Of25/EXZxgMncsdcc94ndk+9iYrXAai5S+Y4IIjRACbIeqEvmWXZ7w4uSnGHGOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796814204;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=kkve26vELYKsxOf0v7jva/1G8AgnnNI+VFVXAB+cFIA=;
	b=gKSmIp+22mf+zs1EoV3uT6xGg6/+D86j7Tz/dodLojacOcPzaSvjl1OHNEMxll5okRZo
	 /pRWDcLGmyCvRuWBdlol2tR7uBqsEif2jE++Dd6QZV61+YVGG1CqUw9U1iIDfO6UPNiZl
	 k1ClyBhOVdODjq2O7wEPBbfW/hti8Di7qPTNYtLghXAvVer76lrJaZWJo6YDGC5rE89iL
	 3WX7MFuNmShu9tf/v0mamKAPPb88Qh1itfBfVU6kvD812cuHgxX75lGp3O44AVh96lR7X
	 sobZ3bYf1Z0zwdtprmKEmt51ixTVkcOv3YY5JpYDETuyL4GDqdP9mvwdfdlt6LsK7+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MZheD6Ws;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50E46606A31D
	for <linux-doc@vger.kernel.org>; Wed,  9 Dec 2026 11:03:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50E46606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MZheD6Ws
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4c84abcb7bdso481304f8f.1
        for <linux-doc@vger.kernel.org>; Wed, 09 Dec 2026 03:03:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796814203; x=1797419003; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kkve26vELYKsxOf0v7jva/1G8AgnnNI+VFVXAB+cFIA=;
        b=MZheD6Wsoy+mK9YNSJ6HL7qlKbpwpRP8GR+HCukD0X3AXthmAwjW3L8WLH46ORX/nP
         fN0ohLr5QGCJpss0g2VKz7Q+623wuj6nDNwJq+p7DOCDyB5Rzogj3ldGsqeVj9OMm1D4
         bwoAJe5c430KTrcgSefOvcXx1deU48x3lEqeNKjy9alq/DSQNOtGPeAXZGqMoLFDG06K
         L68KZcXsy7m5D8NLclzsfvPxJAL2brQKXcOeB/Z0iAfxyrwaGGPOjV6VPuppeEb79xv/
         KEwQNMxeRDcFjskwLlNlwrFj16xwW4gl8KgPBXAbFQrXXFRrpI7iFX/unCKLCFllicbi
         moUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796814203; x=1797419003;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kkve26vELYKsxOf0v7jva/1G8AgnnNI+VFVXAB+cFIA=;
        b=Vdb75D2enT9PUNsVC9K9Gi0F8HhqpM55bLXe/AQhCA5ZgqbpTjL8eBES6u0xAXnD2E
         sGgcjeUAlWgrqnxpceYlxdMf1lz+dRDledpApY7SVrC1o8aiM0aFdPl0Yf7oUYZfeOk2
         YVNvhTlmgI2N3poDvi1flGoVCQA/SLwvgbiEib6icaB0GZlvLM3gCXZbdFzB2AOoroU3
         F8QsaLCxRFmS3/j+grXPJgs4xHhuWE+k+7zIJyBX73/EL4hKH86DIbUCrPM1b2h0uSpX
         HP/TqQ9ezMF5eNjF0gokZRUlaYhX2W1nlH3B4MksjvjOXDD1keeHBZABexpA/b4t/PYj
         FOhw==
X-Forwarded-Encrypted: i=1; AL+hErEhHTelgxS46F2EzZFvu6iFqVQdNJCxZhbBh81VF0Jl2OXpDEP3qBsUCYAP2QZAlgUnmA+Opo7NPu0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8WBKGKn+HrBf+h2sxRHdaScRd98HGt0rCNs6bFfAYfVV/6OhWX
	5htf7tgoKpF4UXNfO42sI/df7a9Fo3AljX0CraL0dDWfQuFhlj6AS2GY
X-Gm-Gg: AZFdTZflj31F2x5DporQ+H2J3/oWS41cqYSMtU+YiBO4Bpho0Vcu0WN7PbR8rKNxlf/
	hMV3JTzMK977aJGsEq8QNxiY+4gfiOSwIMt5StvVMp3y3vTPCjUe9RTYR76XWWn2VrGq58muwWA
	UIAvxhAaHkfC5xBPFobdxFxQpBIBcBgr+GReZoaRgeHzn6cvPS0fGtvDbs+F+vZU7w2WP7k25Nt
	ElJnXBwr04p8M73Os3xINQpFvnFPLC1BUHhjtCySucSdiWmV29c+3W6MZsoysgDirAMBiEpuU99
	IqYCO3GfPRlJUH4eAU4IHd2j55f/Uo9GmX7HHVgF7VRBIMDxQfRhWmbickaiIrofuBKlb9pCkk9
	DwcfyoslR3CDGfY+FZGVNGkNN5UUlx7dgD9bJHnDgGjff3wVM93DPDnBilLwFA6T4VRa2Azoaks
	GuJskps1Y33VtJ+xSG3O3BGm/b3slx6G3bw7HhqH4e8esQ/M+OZiUaJBbtqG+BHzqD6BaNmW6Rz
	9NhlGJteei1lougJcIVC4D51UR+SnKtHiCwsgVdFBnKQ7TuyEgFMBbPbrxdz4wYdsqnwvgf7MiJ
	+8P4zVV7kBDZeos94jzHg6IEWUBT1Aus77Ed1JvaKADlxQbUBQIJeW0ct9C8TIq5
X-Received: by 2002:a05:600c:4f0c:b0:4a2:a6e:80f5 with SMTP id 5b1f17b1804b1-4bc0ed14ab0mr53938515e9.11.1796814202471;
        Wed, 09 Dec 2026 03:03:22 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0f1768ddsm31660955e9.3.2026.12.09.03.03.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:03:22 -0800 (PST)
Date: Wed, 9 Dec 2026 11:03:20 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Simon Schippers <simon.schippers@tu-dortmund.de>
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, corbet@lwn.net,
 skhan@linuxfoundation.org, rdunlap@infradead.org,
 akpm@linux-foundation.org, ast@kernel.org, daniel@iogearbox.net,
 hawk@kernel.org, john.fastabend@gmail.com, sdf@fomichev.me,
 j.koeppeler@tu-berlin.de, linux-kernel@vger.kernel.org,
 linux-doc@vger.kernel.org, bpf@vger.kernel.org
Subject: Re: [PATCH net-next v8 4/4] veth: implement Byte Queue Limits (BQL)
 for latency reduction
Message-ID: <20261209110320.09c32dce@pumpkin>
In-Reply-To: <20261208190531.72492-5-simon.schippers@tu-dortmund.de>
References: <20261208190531.72492-1-simon.schippers@tu-dortmund.de>
	<20261208190531.72492-5-simon.schippers@tu-dortmund.de>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Tue,  8 Dec 2026 20:05:31 +0100
Simon Schippers <simon.schippers@tu-dortmund.de> wrote:

> Since commit dc82a33297fc ("veth: apply qdisc backpressure on full
> ptr_ring to reduce TX drops") a qdisc on veth gets backpressure, but only
> once the 256-entry ptr_ring is full. Until then the ring is a dark buffer
> in front of the qdisc. Add BQL so the qdisc gets feedback much earlier.
> 
> BQL charges one unit per packet instead of skb->len, as veth takes about
> the same time per packet regardless of its size. On veth, the limit,
> limit_min, limit_max and inflight files in byte_queue_limits therefore
> count packets.

Why is that any different from making the 256 entry ring smaller?

Isn't it also likely that the packets will end up on a physical network?
In which case it probably makes sense to count the bytes.

If the BQL limit is configurable, then counting bytes would make it
have a similar range to other interfaces.

David
