Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796058326;
	b=FdmECfSClC07Ko4f5nvF4TR8MXKJwRZFxMSOGBrKXtrU/I8IjfqLGVlZh1FucN2EXQIX
	 pfIR6itk9EmdTi79rjny7ILKTEb9kOLmllM2KtXBWYA4oZ2EpCj9JIn2hYx1DFA6rYLYO
	 gjOrOimzNDMpJZZhSbm9+QDKEQ3VQvL/d9eEpUr5bFdFOrJ2WO5eQOjRnwaO/xLIeexc5
	 0x4GVSVpior25ECugnwGhRBLrPnECKGZLgOrejKJCrZjHpaC3zYhD/P2Lx8BqzaA5N482
	 MweDYB4frf9y7hn8A00yg3CNgzHZi61rqbSEdrpYUraER0No9JiMRALFxvi+5k4CYlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796058326;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=4wDG2y2SeN2tb9imvHb9xCL582cKvvY+SnFA5TyJffA=;
	b=eJRWFWonT/nt4GHF2uhy7pRqdytCRVKPQ2R28qN9O160DzYRCk8hdWh9GrTMPP/XFmyD
	 WahHSPz6l4gULB+OdMumpFUDhxPaL1G7dV+J+Zpr99a03ReT3R24KccrNOX5NuvsjcVJy
	 zJf5Z/nPy/TMtK9sxUkH9hoCuVLgp0cLXzPMvrhPfwbvSnJVkQxSju46YBO/A0MU3Hun1
	 U0LHVD5pt52NT5BxI+QLLXWwtDwOvhNGJYXuXXenxy6bqS22yfgM39sPf/W6BqItQcJrZ
	 KBjnkmWukxcgPoMtHtqZmU7wuh7fAC/weEOnZyPkQHbMq8Do/h/6vhz2V/5HqCyHeFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ekeVHoWM;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=R5s2Ljvj;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60D35606A339
	for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 17:05:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60D35606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ekeVHoWM;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=R5s2Ljvj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796058325;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=4wDG2y2SeN2tb9imvHb9xCL582cKvvY+SnFA5TyJffA=;
	b=ekeVHoWMw2FKAM/tdTMaH8UfxERVPmLQbcVrEZCeE3MxTwdHs2x53XAx57/bL2DyuM3BMw
	V04VzROfKzwL2Sm23AaplITIEVzTj6hx5X//VljXyRDSzn1cD/NJOvvZnBYQXtD9nC6dBe
	EKItOjlhC5D5ofh7Cv7YUQZXoHyfLGs=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-70-cJ3kjG_nMLOnAgdQovL5ZA-1; Mon, 30 Nov 2026 17:05:23 +0000
X-MC-Unique: cJ3kjG_nMLOnAgdQovL5ZA-1
X-Mimecast-MFC-AGG-ID: cJ3kjG_nMLOnAgdQovL5ZA_1796058321
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4a80bd45e1cso59298545e9.3
        for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 09:05:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796058321; x=1796663121; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4wDG2y2SeN2tb9imvHb9xCL582cKvvY+SnFA5TyJffA=;
        b=R5s2LjvjRKDvYVuVWjst/tHVxyj7BsYXGvnN4kGqx0bGq8z4jGwPL2tJyI2yEL0Zhg
         EHGIRXoakjHRQQM3YcrKajyqDA4nRWqhSUu0eZWYsQYvZ8mcj9mH4Q2oMo9G1k3PCcuq
         ckwL/+W5Cgaf24VxtgaJ90Rq07+sVgN7nzlMItqt+DY7iHE33QUcKkfilC1gevjR3yZl
         3IyLIlHUlerG1Z2FnOGyBft2kc/oVrdeBTR8lOQADKEMEFw28vs7v7oXa7gdnPmDObiL
         9pabTladpQM39SFbeo/WIEU8lzZTmFCfWJ24JOK96dTjPdu/r7ZTTCk4bqwu4BQDHXdj
         xVNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796058321; x=1796663121;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4wDG2y2SeN2tb9imvHb9xCL582cKvvY+SnFA5TyJffA=;
        b=Fqbh4OBLO5Mv7b8x/BwZXoN0KxCV2BeoCnw7b6m2xUGnW+ue4uQfKNrD755jVOGskA
         AMUuNtjkNsh8TXkwY+IEtSl+0w7wlG+NWHphe1ENGFZIMveovT6mUJpVWn9hsQLbHA4S
         AJ+BZTc5JkmTJqBMhf8cqTcbyJftFh2SvrIDVlBi/ZpYdH+BZ4YfKuIHIaG/a71xrytS
         7FT1L0sMzSDQURvLcdVT7B3jQYkOh3Gmf+7tnn18pOvjsgcG3HSaB3/YZKXiL/074OiF
         Y16Grg/Rx1fVp1XtEzEwWOdIKJWIa1yG/J1pQRz/+VtmixZz3Z78IQCCTux4y/q4JyjO
         dI6Q==
X-Forwarded-Encrypted: i=1; AL+hErFkd8wpsLkGQ4cQmr68ar7/RRrDy4igwtwwJBjpgUXe7otikbHUA35/JfPApg4UvPAzSpJTH8stv90=@vger.kernel.org
X-Gm-Message-State: APuU4Z93r+YrzA5ywsDC2KqcIGIjP6v/51RQdF4l6oOXKdwIEJjoZIF/
	B2wAq6SOTgrkIsYXaQ0BVvKPhQ93mIKLSkLPyXIHhfKEwhXTJnGC7tKyhJlt1ndagfWOQHkLJ6J
	BG4v0naHslP+bpzh8kDbF9YuDEO6lfeCX+TEbEf9kQwLoevm2rK8WBwg4ftfdaA==
X-Gm-Gg: AZFdTZdwI+cTZ7oxdqHReGMdBgNkSsxy75vzeF3P0zdsnjttwZr6iDmO5EX/vXC7SuX
	B85eaMYPvrYmGMqIL5qVClr92PNdk4G49FdP6asGwDiwPiTh64fOkABgoS78/TTBscD8YfFiPcU
	j/e2v/nEyymUSJH3n+6BhO9TjdEZnLzOC137h+rI/5GrQr2ahnCdpVlD1WYpGDfjBu+7tf58KAt
	CfV1FFODrlwdARDvCoujF8l8U6Xkp46ffhaQDOJeekgj84cKw08fdE+hDRZIB8yDpLDbAvCArry
	krvVBweMmeD2LwnyORmxIlX5JxKMnRwcES59NKPQy7BOX5J+WeNFVmje/8RrlXZ8olqX+/lADEN
	LZ0BzzeG5yo3SJbgDq2T75GOSOBmylcGe6xwzLmvgjcHJFFzYV3vYD1v8r5WORqh1JxAQ4KlwNC
	wMnITLp+O/PZBQcQnWWfZvxSwh6oMHgOFLLuAkwEibY3ID
X-Received: by 2002:a05:600c:4f48:b0:4a6:44b:2593 with SMTP id 5b1f17b1804b1-4bb8893ab9cmr731922915e9.29.1796058320998;
        Mon, 30 Nov 2026 09:05:20 -0800 (PST)
X-Received: by 2002:a05:600c:4f48:b0:4a6:44b:2593 with SMTP id 5b1f17b1804b1-4bb8893ab9cmr731922035e9.29.1796058320321;
        Mon, 30 Nov 2026 09:05:20 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2c8csm66396730f8f.2.2026.11.30.09.05.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 09:05:19 -0800 (PST)
Message-ID: <c9803a51-d3bb-4ddd-9e97-5cf4e6d0cbf9@redhat.com>
Date: Mon, 30 Nov 2026 18:05:17 +0100
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v7] arp: Do not update neighbours from ARP in L2
 multicast/broadcast frames
To: Star Chang <starchang@google.com>, netdev-bot+sashiko@kernel.org
Cc: "David S . Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>,
 Julian Anastasov <ja@ssi.bg>, Johannes Berg <johannes@sipsolutions.net>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, netdev@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, wangroger@google.com
References: <20261123144535.155300-1-starchang@google.com>
 <179553165359.3135.5730863120205025514@kernel.org>
 <20261125055416.1987174-1-starchang@google.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261125055416.1987174-1-starchang@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/25/26 06:54, Star Chang wrote:
> Thanks for the review.
> 
>> [Medium] Should these packets be consumed instead of dropped?
> 
> I chose to drop them because, with the knob set, ARP in L2 BMC frames
> is rejected for neighbour learning, similar to how the IP paths drop
> unicast packets in L2 BMC frames. But you have a point that ordinary
> broadcast requests for other hosts would then show up as drops. I'm
> fine with switching to consume_skb() or a specific drop reason if the
> maintainers prefer.

If the diffstat does not change much, not the patch complexity, please
use a more specific drop reason. Otherwise consume the skb.

/P
