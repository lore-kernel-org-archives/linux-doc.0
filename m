Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796738534;
	b=Gyytfyz8rqZen2HsWKh6g7XopNr9yCaU2Vhe9arqcsLVzh6C7mSPV79/f6BiHxV5X2+g
	 yYp5yXfEkR8HjtrhUXDYswjU0jk+8k+A1NQsy9+Oeiupq36JdSdMZq9jH/fS5X50EfFaL
	 O6tkXo2wF+Z463zDSPAT21S3JqFx1AkBcAgvWx+lvBDI5+JVF9GwhpuJxRSMeQHXYCCG2
	 X2SPx3EpuEtXqvu72otlNqEB9zkXOWVPw1HcIRkP+pcPSX3Mdm3Q8iDOoe7dj75RtwJ3U
	 LSGcPv2zuXPq/VrZASEqdf9qToo3EZYITTZak6LDbcYxmk7PxmtZGaB+Sj+vT8Ac1ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738534;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:Mail-Followup-To:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=Bph1VHvxDF8idvEetBwx6pI6HYkhISQqgggzzNCdPbo=;
	b=rKyovQqJkUoJ0CEUOy2YO4XpAoImlE9OhR8827LIsLzxOyvcna8fYObOwMCvnE3fDd+v
	 NQnP2FM+PzX2rOKSN5L7E/fTfOgkmyOYu6WwhGQGEyoQ1JDoWYag4/9Visff2AYTCfh8V
	 YdBDYgvyr+Hf63WVMAr28RE7315rhX9OtOPwxnuhGbOe+zSHN9sJkGPQKRZiV/scCjKh9
	 mJlU5EQ9MSG2n553c+h81KpPZrRwZ7VdXOhZEFsV/ZE6ZK/w3j9M+TqM8Icmbp0fkk/Z/
	 3BjSvOIEowXBMAXqmHPZEjQI7k5BdFc8Lrf3bYxXTD9EQ66GBjjhGEhEJjkx2Tg5M+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=JRJFeIXD;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 045EC606A698
	for <linux-doc@vger.kernel.org>; Tue,  8 Dec 2026 14:02:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 045EC606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=JRJFeIXD
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c52640e8b95so622931066b.1
        for <linux-doc@vger.kernel.org>; Tue, 08 Dec 2026 06:02:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1796738532; x=1797343332; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:mail-followup-to:message-id
         :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Bph1VHvxDF8idvEetBwx6pI6HYkhISQqgggzzNCdPbo=;
        b=JRJFeIXDmSNMyd3vdaveJrufCZhmHTgFZEZen6crYMx3TJhGXjytmQ4E4NXwmSsBh7
         +rJWrdq3Nc1I5lULa1AxafPW4B1LpbTw9ja1Q28kV6Zvpx/XSUJ+wu0AFQfhalVoadbI
         CzYQKKuRFhI8sLfPj5yxVFmsPvMZAg/BI/lYsa5MNYmLCSVddC9mjoM8la6/MibOOITJ
         /QQ4hBZNgLePS/GclZtPXJU8y7bKW08vwrzV7/Y8AQJC3hfqmRZuoEh9BUzhzCb1WWX/
         L01PK0YeTOjDAH+llV1bw6R/KU9NsXM1NW1WHMpmS+Vwkbn/SD0gkG29gAx4qNfQ3afL
         +YDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796738532; x=1797343332;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:mail-followup-to:message-id
         :subject:cc:to:from:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Bph1VHvxDF8idvEetBwx6pI6HYkhISQqgggzzNCdPbo=;
        b=MqgQSejmIA6VeDs9kXRBOiRPxH00cxUVDbB6J1mS7kXN0lOe0KNcPOOGgGu79vQ1bx
         W+lUag6CbibgIOGqsj8sG3idy9Q0VRTmfoQOIrC47h1u02JmMnHhVfE9HA6xHoac8SIt
         hqCxHOZQRgVY8XTSGrmCabMNeW7nrJgVf5vA49Aa+TlYE6ZHv2UOaJlCCMRHpFymqDhA
         x6trwKnOeTuX9gM8/4eO0Rk3zj+/4NTP8i1R9aCmQglTJeSdYHfudPUze3jow/ieEr9w
         cIlGCQX5WprKVfAbxsAXmnNgt5MiwGp84M68y5Aml2ZYdGzH7oOPe4l0mZXInNrtbMSU
         AdxQ==
X-Forwarded-Encrypted: i=1; AL+hErGwNrJgl3h2vc/9m51mezZZDs6kCkV3oiKPfA66uEi1xuaY2cSOWJ6GW9hTcMlgvZqvd/eZ7PcxwQo=@vger.kernel.org
X-Gm-Message-State: APuU4Z+VmF0cNjpp7F2Rg7uk5y8z9L7xh3kYG8w1C+cqQM9NK9956nRT
	dI1g3gtJy+ImqunOyFhiyYF7gxc+7g8Iy9HnFXyTivKreDu3Szh2zLWGOW3KEBXTKUQ=
X-Gm-Gg: AZFdTZfoiQnw2eg1CtYVk6XV4OmE1++2dp/f6Mr2RvpXg6PlOjyR7rfQ5oveYpHTJoB
	yOscnyct2/s+0kK5PQ0Fb2X+dlWWp+zyQutBO+GzTM7gmtXcYn92mKLQRjr0CtVlgaoxttAnhe8
	Oj2u3iGEGMuC7l2EiRIDFdvRfGNq2bHz4XkSYgAtppxUsGFyqVL4EazmT5cPuQrStQEY4JGOlyh
	IEQ0iFSC4h7g3EuPeHd2uoIVZ16b3azO9E01SaOhJ+G4sL3F9mtn0biMSLLIgQ5i4IwPLoQY8wS
	yQx2Rdv2vnzprPn8t4iP8UVNkY1gATuvYmvvqYPwlLzcfNHh0nSKpSjjpgbEBFNWN++ER/inlqD
	wXa5kFtNTan7Yf7ACOR5VNkd+6nnCk8guMHXytyAs0ieyA8jh+FkyvCvCWbK1o9dWF2I7QYr2zT
	hk8vkx7tE+w6tNzyhC+cw1lUmJxyLL/vapYBKlp6dO09+NitfNPlZrfYYreZbi2KhK5Hd7Rsyzd
	8nlmqx4uNIZQgUQmSdDn8/LafzhXWq5pnMXofDm4Y24YKexKB7vXd5nGkrcWNlaPHqldOlc2KLQ
	9aw+qhonGIgtB4oPyvmV1n0pCSWTKKneZlJi+1PBorOzwrgmR/pAW74RHdjZQOT34WK7lpk=
X-Received: by 2002:a17:907:3e20:b0:c55:8c17:377e with SMTP id a640c23a62f3a-c558c173d8dmr99183466b.6.1796738532157;
        Tue, 08 Dec 2026 06:02:12 -0800 (PST)
Received: from localhost (h082218129081.host.wavenet.at. [82.218.129.81])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17340187dsm31304520f8f.27.2026.12.08.06.02.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 06:02:11 -0800 (PST)
Date: Tue, 8 Dec 2026 15:02:10 +0100
From: Christoph =?utf-8?Q?B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: drbd-dev@lists.linux.dev, linux-block@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Philipp Reisner <philipp.reisner@linbit.com>, 
	Lars Ellenberg <lars.ellenberg@linbit.com>, Chuck Lever <cel@kernel.org>, 
	kernel-tls-handshake@lists.linux.dev, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, netdev@vger.kernel.org, 
	Dan Williams <djbw@kernel.org>, Vishal Verma <vishal.l.verma@intel.com>, 
	Dave Jiang <dave.jiang@intel.com>, Alison Schofield <alison.schofield@intel.com>, 
	nvdimm@lists.linux.dev, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org, 
	Donald Hunter <donald.hunter@gmail.com>
Subject: Re: [PATCH v5 00/21] drbd: DRBD 9 rework
Message-ID: <axgM71ja7qe_czQG@linbit.com>
Mail-Followup-To: Jens Axboe <axboe@kernel.dk>, drbd-dev@lists.linux.dev, 
	linux-block@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Philipp Reisner <philipp.reisner@linbit.com>, Lars Ellenberg <lars.ellenberg@linbit.com>, 
	Chuck Lever <cel@kernel.org>, kernel-tls-handshake@lists.linux.dev, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, 
	netdev@vger.kernel.org, Dan Williams <djbw@kernel.org>, 
	Vishal Verma <vishal.l.verma@intel.com>, Dave Jiang <dave.jiang@intel.com>, 
	Alison Schofield <alison.schofield@intel.com>, nvdimm@lists.linux.dev, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org, 
	Donald Hunter <donald.hunter@gmail.com>
References: <20261206233942.344522-1-christoph.boehmwalder@linbit.com>
 <179666322281.13885.3137418719651229732.b4-ty@b4>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <179666322281.13885.3137418719651229732.b4-ty@b4>

On Mon, Dec 07, 2026 at 10:07:02AM -0700, Jens Axboe wrote:
>
>On Mon, 07 Dec 2026 00:39:20 +0100, Christoph Böhmwalder wrote:
>> As discussed in [0], this is the DRBD 9 rework series, for
>> for-7.x/drbd and linux-next, and later the block tree.
>>
>> The in-tree driver is DRBD 8.4. Development has continued out of tree
>> as DRBD 9 [1] for more than ten years, and the two have diverged a long
>> way. This series brings the in-tree driver up to DRBD 9: multi-peer
>> replication, a transport abstraction with a TCP transport, the new
>> state machine and meta-data format, and an optional DRBD 8.4
>> compatibility layer. The patches are grouped by topic. Some of them are
>> large, because they replace most of a file.
>>
>> [...]
>
>Applied, thanks!
>

Thanks Jens!

Just to make sure we're on the same page on how to proceed: can I infer
from the naming scheme (for-7.5/drbd) that you plan to include this in
the 7.5 merge window? Originally, I think the plan was to only let these
patches sit in -next for a while so they could get some exposure, but
I'm obviously also fine with it landing in 7.5 ;)

Second question that ties into the first point: do you want fixes as 
follow-up patches with Fixes: tags for the above, or should I continue 
to send respins (v6+) if any findings show up?

Thanks,
Christoph
