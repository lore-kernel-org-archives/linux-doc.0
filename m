Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679559;
	b=Lq4PHtvVHRmKWbJ9wiPJjjrnRmlOAo9IhBDJ1inK86WD7Fps2b6hu+gSAzvd+ns9Y6DW
	 OifLCLfHvILBESYOZS7cyK43NL2soa+wjjztTLIQW7HFJaRPMn2nqXN5VFm28ohiNT7bG
	 3ahRkX+HGsQd35bSvgOiOzGlioE5Uspuh2Ga364d7l+oRLFRi28/AlJa12qZUN5sDTs7h
	 idNEOorAlNUN0bfy0YNGRT4aTjZKbXcepK1clIYnFuC0jhi89mvAzfyl3xfEPHO7xUWq0
	 vlhbqLNICOCtImfx03t6F+0sbdn0lH95n/4aB95vCvYpHZV2XQYcY1SmfM9xRwHZ9BA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679559;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=/F4voRpFwkC+coBnZlz5oi+kt/GuD+xMi8+V2SCxre0=;
	b=vwa8HPbjM2Z/J8ybljd3drekEGdfwLxgjUKR1kprVg9fXlqfCLd6tWhi7uElc0XUK3O2
	 ODmMdUcbBIHVJYJSXSL5JOscZOaC+KrOJkWcEVrb3ZAvArl04n7Ct47XpI2QRydEhKzIJ
	 WiJ7wBaK6+GOSlPvDaXQUfhcnL3aU+x5pKqbzcKU3PbcgrMq0Z3yrJwtwCxsC8A+udXVP
	 VI17INC1ZgU502YyWU/YL1zlafXb5XKTRpmiNTUPbVI1IP1bQVuyKzFkPf4ndAQU1yTv/
	 uIew7u8zP9j95ZhdvrdJMASSxMbIqiBSKVq9wKRcsiOd5wA+JJ+0aQ3VDc2fh85k91g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudflare.com;
	spf=pass smtp.mailfrom=cloudflare.com;
	dkim=pass header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=HxvGdIpb;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86578606A333
	for <linux-doc@vger.kernel.org>; Mon,  7 Dec 2026 21:39:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86578606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=HxvGdIpb
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so2311791f8f.0
        for <linux-doc@vger.kernel.org>; Mon, 07 Dec 2026 13:39:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudflare.com; s=google09082023; t=1796679558; x=1797284358; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/F4voRpFwkC+coBnZlz5oi+kt/GuD+xMi8+V2SCxre0=;
        b=HxvGdIpb/Tse+FMF6n9gJ1Jf8CaD0D9x9Mxybm/6N5NxUmJmv92Wr9XsyjO/odCven
         XuiY3mAt/jqAgJxAYqOGI/fNPzAGZE/Onbk1LZyzRIzyhPtJ9KRIXDwt+fHGbCzgckpx
         mBBrX6rwpBX6J34cPksTJTvzCXWChCInfDRFw5VbJcSsA0mv91fZzesbk1UOOLn56Mq3
         C4OjjrNM3vaVk3HEWKV7gDlFY9RwwCNUC2LgC1yNHEs48oLVQOYg2iiYKGcIyLUKoSI4
         Q5ig4hJKdjaKX25L814oflF8N6wNuqvS/VO5mAMJoW9BuXOhQ155xDqMblDXFQI6aC1r
         SEWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796679558; x=1797284358;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/F4voRpFwkC+coBnZlz5oi+kt/GuD+xMi8+V2SCxre0=;
        b=R6zb+5Y1ewM25MSlV40cAyzE1VXdFY/8mxfKeIkFk5/vkZmJVhgaQeNwEwhvGH0U9p
         fUuIqF6dUnMJu9M6OIXnOt9PbUFBumGJGZJ1YALFxDsC4H8SqcXmHsVpsm+aHDoEs0f6
         Cbd1Kp2CQCN7nAgHWmSTFusOXISTb6BGYE8bYlHQFLeZAwU5KwimkWHOdZp6/FGz63Ae
         BQ1yiM2f43cI+yMpOZ7TI1+kQw2Pw8mE0b3kDzgmvY3tt7stCBUKPPnocH5YDUgYIi9/
         DpYoCa1FO+80lKPME46lpL4+/0MRh9f1YyJ08+Mk1HcTC5sDkkyZ3PxmblKc327XmR9z
         GSGA==
X-Forwarded-Encrypted: i=1; AL+hErG0jofn3RnhwW+DB9h7qSZdud+06eCEtvIHZd7c+yOL5GXVeJQV0zGBmTDquV+rOyYQxXYn5fvFMCk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8bq7PFgFoKaC6TnWMyDkT+KsxkFiTZePJ9yXFSdkQld76ekEOA
	dRqp/C4naLmLDxeYtLNtuNzCm2hPRbJIIamxyNEYTj+u/CkV08beVncednfxfsyT3Uw=
X-Gm-Gg: AZFdTZeRRYPqRppRJUoTVWrmZ3dlIenR7jmn9nkvgWReJBifpyLbbhfF+P9IY8qz5ZG
	ie/eRjQHqH4bS6nKA+1gZxAQum8tNUDJDc0J/ysCTH7gTpHuzA6wA+v3HrsU2XNnr5VVCWu0O5B
	ICfHfnTle+4CXjNuZp9y1A+a17jFj/Sk6pckjt3oM+2YjQO7fVLx5ADf+GPfXocrfrlyyc/47tM
	O0Cxw0XDwVcYkzolXrkwIF339d6lfu77vZ8AYovHig5GDk+rJHWu2LsRNCYKitGwGR5E0s/Mu/H
	LfoRpwOYWDztwPhRm3Ev96lubF7VRkjoprVx9k7Hp4yTFZfpgk2dM0T39iRV1jxchBLV0qmtkuy
	5IWrBRfwiqZqnpMhXXbWDiCYWZkdllveGGuTq28e8/w8g8+PV+nBGib4lOQYvDEM8K4OP82ieVp
	ovTpwoHe0WAXyipaz8KvirHPQhDPf08PSq/SatwWyvIPh5AuXnikLUGNnjeT9U47MpZbBaIk10p
	w+dj9oV2yDcK2Fm9KI5RJhAvNUySjItffcT+dqM1tOM6kvrMc21Qr0UZK3moBzbolU7k1z8Q2Wh
	3O18dF3hSaIeUh9csUcGfr5PtChYKr8KC+U9HKJ99YUhUz1sfE5JQLmOHTbceWXpOZfOewfr0+b
	45rY=
X-Received: by 2002:a05:600c:8b67:b0:4bb:e1f0:1fd6 with SMTP id 5b1f17b1804b1-4bbeb6fbfa9mr256704225e9.4.1796679557937;
        Mon, 07 Dec 2026 13:39:17 -0800 (PST)
Received: from L9JK9NPFH9 ([104.28.20.63])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06c01020sm15462415e9.15.2026.12.07.13.39.08
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 13:39:16 -0800 (PST)
From: Tianyi Gao <tianyi@cloudflare.com>
To: Willem de Bruijn <willemb@google.com>
Cc: netdev@vger.kernel.org,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Eric Dumazet <edumazet@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Simon Horman <horms@kernel.org>,
	David Keogh <dkeogh@amazon.com>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	David Woodhouse <dwmw2@infradead.org>,
	Dragos Tatulea <dtatulea@nvidia.com>,
	Nimrod Oren <noren@nvidia.com>,
	Alasdair McWilliam <alasdair@mcwilliam.dev>,
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Magnus Karlsson <magnus.karlsson@intel.com>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Alexei Starovoitov <ast@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Donald Hunter <donald.hunter@gmail.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Shuah Khan <shuah@kernel.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Breno Leitao <leitao@debian.org>,
	=?UTF-8?q?Asbj=C3=B8rn_Sloth_T=C3=B8nnesen?= <ast@fiberby.net>,
	Danielle Ratson <danieller@nvidia.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	bpf@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	kernel-team@cloudflare.com,
	nh-open-source@amazon.com,
	Stephen Hemminger <stephen@networkplumber.org>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	"Remy D. Farley" <one-d-wide@protonmail.com>,
	Amery Hung <ameryhung@gmail.com>,
	Andrii Nakryiko <andrii@kernel.org>,
	Andy Roulin <aroulin@nvidia.com>,
	Anil Kaushik <anilkaushikwireless@gmail.com>,
	Demos Ra <demosthenes.ra@gmail.com>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Hangbin Liu <hangbin.liu@linux.dev>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Joe Damato <joe@dama.to>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Li RongQing <lirongqing@baidu.com>,
	Louis Scalbert <louis.scalbert@6wind.com>,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Martin Karsten <mkarsten@uwaterloo.ca>,
	Matt Bobrowski <mattbobrowski@google.com>,
	Michael Bommarito <michael.bommarito@gmail.com>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Runyu Xiao <runyu.xiao@seu.edu.cn>,
	Song Liu <song@kernel.org>,
	Thorsten Leemhuis <linux@leemhuis.info>,
	Wang Zhan <wang.zhan@smartx.com>,
	Yonghong Song <yonghong.song@linux.dev>,
	Zhou Qiuyue <n0ps1edzz@gmail.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Jeff Layton <jlayton@kernel.org>,
	Tianyi Gao <tianyi.gao@linux.dev>
Subject: Re: [PATCH net-next v3 09/11] veth: add VETH_INFO_TX_EXTRA_HEADROOM
Date: Mon,  7 Dec 2026 21:39:05 +0000
Message-ID: <20261207213905.78690-1-tianyi@cloudflare.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <CA+FuTSc4e4eVR6My20uUynjMQ8sPPLoj4iT1oJ4BAF3RJuSMJw@mail.gmail.com>
References: <20261124175824.60470-1-tianyi@cloudflare.com> <20261124175824.60470-10-tianyi@cloudflare.com> <CA+FuTSc4e4eVR6My20uUynjMQ8sPPLoj4iT1oJ4BAF3RJuSMJw@mail.gmail.com>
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
Content-Transfer-Encoding: 8bit

Hi Willem,

Thanks for the review.

On Thu, 3 Dec 2026 03:17:37 +0000, Willem de Bruijn wrote:
> On Tue, Nov 24, 2026 at 12:59 PM Tianyi Gao <tianyi@cloudflare.com> wrote:
> > ---
> >  Documentation/networking/netdevices.rst |  5 +++
> >  drivers/net/veth.c                      | 44 +++++++++++++++++++++++++
> >  include/linux/netdevice.h               |  5 +++
>
> veth and core networking code should be split.
>
> a callback just for this is unfortunate.

I will remove the callback in v4. This also removes the core code
from 9/11, so it changes only veth.

> >         unsigned int            requested_headroom;
> > +       unsigned int            tx_extra_headroom;
>
> u16 to be consistent with tx_extra_headroom in net_device?
>
> consider reducing both even to 8b to minimize overhead (even if it
> fits in holes today, that is opportunity cost).

See below.

> > +static unsigned int veth_get_tx_extra_headroom(const struct net_device *dev)
> > +{
> > +       const struct veth_priv *priv = netdev_priv(dev);
> > +
> > +       return priv->tx_extra_headroom;
> > +}
>
> Let's avoid this complexity with the added callback.
>
> If all sources just add their length, then they can also subtract it
> unconditionally.
>
> Downside is some overallocation, e.g., in the case of XDP. Is that
> problematic, does it cause a fall-over to a next bigger buddy
> allocator order?

Yes, if needed_headroom is not 0. For example, a bridge with a vxlan
port sets needed_headroom to 64. A fixed 256 on top of that gives 320
bytes of headroom, against 256 in v3. Then an IPv4 UDP packet needs
kmalloc-4096 instead of kmalloc-2048 from a payload of 1350 bytes. In
v3 this starts at 1414 bytes. For IPv6 the two limits are 1337 and
1401 bytes.

Jesper suggested 192 instead of 256 for generic XDP and veth [1]. With
192 in total, every payload up to 1472 bytes stays in kmalloc-2048,
with or without the bridge. That is a separate change, so I will keep
XDP_PACKET_HEADROOM in v4.

> If the issue is that needed_headroom can change between XDP adding and
> removing with it, then perhaps keep an extra net_device field just for
> xdp_headroom instead. Easier done if both can be u8 (words, for
> instance).

Yes, openvswitch changes it in ovs_update_headroom() under ovs_mutex
only. So needed_headroom can change at any time.

I will take this approach in v4. The XDP part moves out of
tx_extra_headroom into a new xdp_headroom field next to
needed_headroom. tx_extra_headroom, xdp_headroom and the copy in
veth_priv are all a u8 in units of 4 bytes.

> Then the arithmetic between needed_headroom, tx_extra_headroom and
> xdp_headroom has to be done on every allocation, but they're all
> adjacent and two adds are not expensive.

An XDP attach on the peer sets xdp_headroom to 256 bytes, and a
detach sets it to 0. Each allocation reserves, in bytes:

    min(max(needed_headroom, xdp_headroom) + tx_extra_headroom,
        needed_headroom + 512)

needed_headroom is read at each allocation, so a later change takes
effect at once.

The extra headroom, XDP part included, is at most 512 bytes, as in
v3. Any number of tcx programs can still be attached.
tx_extra_headroom is the veth attribute plus their tags, capped at 512
bytes.

veth writes its attribute to tx_extra_headroom once, when it creates
the pair. tcx keeps the capped value it added in struct tcx_entry, so
a detach subtracts exactly what it added. For example, a veth
attribute of 128 and two tcx tags of 256 give 512, and a detach of
both gives 128 again. Therefore the core no longer needs the callback.

The maximum of 512 bytes is 128 units. veth rounds up an attribute
that is not a multiple of 4, and reports the rounded value. tcx
rounds up the sum of the tags.

I will also convert xdp_helper to getopt (4/11) as suggested, and keep
the BPF maintainers in Cc.

Let me know if you have any questions on the plan. I plan to post v4
later this week.

[1] https://lore.kernel.org/all/afe441ca-d616-4132-ae68-95d3ae5e111f@kernel.org/

Thanks,
Tianyi
