Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796424373;
	b=WjU/K/3WkI3s/2Ht4ec6TaaE8m96Mjjf28oXShvBNyoeKACnJVRSi1TkJosQbY53qD8p
	 Mex2AXc/Wnf2UN7B0syetN5XJjQjN6nhi9CO1jnPXCPDfv0+0L3vozMRQ3qG/35Uv1uU4
	 96IxdWSVFpjXEHcijuTB/KPVutLSFNPw8CVaq24llrakJ7qG15+0JmMXe3AtNwmZFZlXR
	 5ZSt/3JUDn1IlYt6vdreY6UgO5k0vyjFk8WsGDLAwH3whXtt+jQ0I5ZY8q4EoQGh5U7wK
	 GXEa1SXCpdcUiWBjdLRZNbRhWgpJ0Md1TIzCxST5aNDl++cCnJlZUuPZrALDic59+Gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796424373;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=rA8UdUXEIciHXgpIrl8DllfqzSCEylXM0DEkznNoF8o=;
	b=VtJ0zWqQhB6PBrqEPZQS0+i9sd6U8ZIKiY+5s16y+UustgTO8pdMys+WGeJbTu3QBA44
	 0Ku6+Vgr9rRw7O9fynsnrVx0WJjkfi09lNa9VTjwspwxR8o+e/YLsLtpyqIXp10D9H/zS
	 boGB4QHkmQ1ZLfC5nZ3ZupIAVf/ojh2kbx7aLEwCGZa4XJMmjAGFCwxzK5uHhVMgV3nka
	 VPzUkANdjxJ1J73b3bNSIy4WybD17ttrE50WoIwCR0rXzYsSZAGESnLWP2l1P+TAL0EzJ
	 9trxWO/2NPZlKtZTI4GtVY/2zlzphd86ao0nJuGTibEDvgC0NTdWJ8oNijLKmwhWgyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="L/oV7YTE";
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A62F606A330
	for <linux-doc@vger.kernel.org>; Fri,  4 Dec 2026 22:46:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A62F606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=L/oV7YTE
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6b167ffd132so1833680a12.1
        for <linux-doc@vger.kernel.org>; Fri, 04 Dec 2026 14:46:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796424372; x=1797029172; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rA8UdUXEIciHXgpIrl8DllfqzSCEylXM0DEkznNoF8o=;
        b=L/oV7YTE9NrFmS0cNFak18rrcaAPGOonWu+beuM8YdRytt/IgipuPAeOpIMME1paVx
         6oqPrDTSGX+6JuXMg9MOSwHWpnUSugWy97xlcfsueWT53JT1uDLkebV0Z89YyAjA8oGL
         QK0F2armRddmie8PXvfMSI0EJgc/ATqEd/1tRGVFERMHy/3STW9Bes1S1bMBjNytGC7z
         /LWRs5u3AjdwM/7nXSi0fTxswoThoVqhO10gz+2A/jeZ9EPDle3DolYos05Gu8mi5nh+
         Qutcph892ai7yWe1p6gqBn8KNe5N0NSaK/9gFzcSpU+ugS0RoBwlDxau5+MyAB+3XBLG
         zkSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796424372; x=1797029172;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rA8UdUXEIciHXgpIrl8DllfqzSCEylXM0DEkznNoF8o=;
        b=dEV0bJivTzXnKpS62+kv9asa3nHM0HZyFOJa2JI+8SO2xbdald1srRazMq4sYpG30n
         s9QzY5r6acjUIAUZl0cRtnNOLwbLQ4+4gPqIpXJl+5HUHo8RgL1+8rtQR8WVnMZT3uMN
         MPImzXFo2wcxOsrPwe6Va1mLzZjsbAHQMlSEp8hs4wnmDvIOjnwqFvk1zRB3H83WcuaZ
         RHKTqi2HhfWtYKgiON1sZgcSJj9uvTREXllQmA416SJ8P7gR1P9V/46FCZ4hjIzEwsfr
         uGN5Rr8RwQo9XDW4P8SBjfktSO9ydEUftlh1mte9RjeuIWrr2IMy6jp5Pr563rXp7z+w
         SiTw==
X-Forwarded-Encrypted: i=1; AL+hErFAyS8rLf6C4r3pmHN2WOfBH446AN9UfxVtHJ1GX5a01DAxB4fLYdbonf++h/qMwkHFcS+bN7I/ycE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGao28t/F3u+bLm8ugEhdb9hJD93RRw3BUG6bpH2q9jtLQ3J8U5
	dv9f7YlZzTepAUCBUUJPYMAEl1IRXUyvVTYLbMm5mnNfilQRnS79CzZzWkyEqqCiFg==
X-Gm-Gg: AZFdTZfLHyoCp4haulZbLWSP7UstzRxFvSE3y0XtpHIcJNXNW08GscFQm9oYm/j0D6C
	jXJicDdjsPYdsDEE3ETlNwi03lCkX3ZrMiteYQyg7gRknN+Phx9Nzcj92it8MpD0pQQgRGTWzn7
	uSsRFpGVfSoJbRwnXln8rXPFREv9T0O9pSnhDNku/c1fOfPhOi8CiblaCURW71S7/ErWe/5oWRm
	jZAaxAStTvyDeI/F4MzND3+0RQi+wJUozE4bUab1kA+3k4Qq4DPVis6JUsxut6vt7HuYCGOYFbG
	W+wQ3SQeX4gQl65dVPCSIfypolAfs6upMf0Dk812CtTbmaWWfB+kYznLzk6wgiikZlZxvSQw1dY
	Bv2nRhzYKLvneOFI9y/Sm6+4CsKdKYkp+w/4d6KPPGl4qSkzouAEvCJP2VNkbZSs4zu/kYOFrQx
	zLjffTgM1PDpr2rXoVgvK180aqdU7PZVo2YY2TQG8vparUmv1Zx9UyU+BiAoh9IpiyDVEXGmTLs
	t5mO5FnwaZgmLZ47Uqok+oMFDvpgbDCcpKSO6kdI2bCjKnd234aWvDKJVPghglhwS6Ctc4hMHLx
	WzZS4m4WzZbEqStjy/Nag0z4VMC9Q6Aa23kxNCbVAnB24WiZa2veXp03uHvj3KzC8Ic4uGwU71a
	7EuEBaMlM6wkzEkxHApY3Vt/z7MmWu+lth2Yyh2YsLEQz/Lnv/EVVdQ9jWSMxZ0+lutbqWAYwjN
	CfThBC7EyPcrHTT2rTH+h9mxNhPaRNCIuNZuWqclwCiIsdwvRWJb/+i3lt54uakcYi6RAtj/uMO
	I7swj+P6+m7TSWxRgZeGYr3Ph7IZuuTkU7huV5WMA1th14Z04RYvOYVsTCdDowaTgYoTYLhh/nr
	IrqwdoVGXQ4xXvHG9mIYwp4cdXsQ3zYDLs540ysRW0A=
X-Received: by 2002:a05:6402:c746:b0:6bc:3179:8ed4 with SMTP id 4fb4d7f45d1cf-6bcc192da07mr2111854a12.17.1796424371566;
        Fri, 04 Dec 2026 14:46:11 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513dea.dip0.t-ipconnect.de. [217.81.61.234])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbfcd34csm1311998a12.17.2026.12.04.14.46.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 14:46:10 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: willemb@google.com
Cc: netdev@vger.kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	andrew+netdev@lunn.ch,
	dsahern@kernel.org,
	idosch@nvidia.com,
	ncardwell@google.com,
	kuniyu@google.com,
	steffen.klassert@secunet.com,
	herbert@gondor.apana.org.au,
	ecree.xilinx@gmail.com,
	andy.moreton@amd.com,
	alex.austin@amd.com,
	linux-net-drivers@amd.com,
	saeedm@nvidia.com,
	tariqt@nvidia.com,
	mbloch@nvidia.com,
	leon@kernel.org,
	linux-rdma@vger.kernel.org,
	alexei.starovoitov@gmail.com,
	ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	john.fastabend@gmail.com,
	sdf@fomichev.me,
	izaiahsun@gmail.com,
	zirajs7@gmail.com,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	shuah@kernel.org,
	bpf@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v4 1/2] net: keep the TCP fixed-ID flags on the header they describe
Date: Fri,  4 Dec 2026 23:46:10 +0100
Message-ID: <20261204224610.237968-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <willemb.26a81c70aad48@google.com>
References: <cover.1795869698.git.julius@bairaktaris.de> <c9ec995833aac63f552441e4a60bf420a0a52275.1795869698.git.julius@bairaktaris.de> <willemb.26a81c70aad48@google.com>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Willem de Bruijn wrote:
> When !encap and a stale skb->inner_protocol remains from an earlier tunnel
> decapsulation, does skipping xfrm_output_gso() without clearing
> skb->inner_protocol cause xfrm4_tunnel_encap_add() and
> xfrm6_tunnel_encap_add() to skip saving the inner header offsets?

Yes. A tunnel that decapsulates clears skb->encapsulation but leaves
inner_protocol set, and the xfrm tunnel and transport mode outputs take
a set inner_protocol to mean that the inner headers are recorded.

[...]
> qdisc_pkt_len_segs_init() then sees a negative or invalid
> skb_inner_transport_offset(skb) on the offloaded SKB_GSO_ESP packet and
> drops it with SKB_DROP_REASON_SKB_BAD_GSO.

It does: after fraglist GRO inner_transport_header was never set. v5
clears inner_protocol in the crypto offload path of xfrm_output() when
the packet was not encapsulated on entry, so both modes record the
packet's own offsets. The selftest now forwards a decapsulated VXLAN
stream with rx-gro-list on into offloaded tunnel and transport mode
SAs; both cases lose every segment on v4, transport mode also on
net-next, and pass on v5:
https://lore.kernel.org/netdev/cover.1796423662.git.julius@bairaktaris.de/

Julius
