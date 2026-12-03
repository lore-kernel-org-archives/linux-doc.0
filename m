Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796265608;
	b=jpTgSgoC02VuZ9Yjre6JY/M0XOi6VeH9qFl3BrZKIw7vaOpf/N/R1GxQjHaNh6iF54g+
	 W1LHnJWUKLkog9Z16/ZJCOXN3Od4JhF3jbDF4aiK0BD8KLpvyIt9w3dKuXGnUC1qV95G0
	 s7DSxq9xiIOSJbeWIRAk/XXBjJRu4QnQwcOBzJ9MJ3Wi3ffmMkdvA748ODPX6hQm2i39S
	 SNvMt1rToUPlL9I65wBovsFmRka5XVtCujGNWpnYbOl6trUv92LJKBzuwcAGp6aH7Vx5k
	 R345/G4mKAjlHAHlCWIcKjOw8U723QOQos4oXPN1Mu+H6eOjqojJjls7G5fySqhMjTQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796265608;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=5CgpWv5/9B+w7GMl7z5KpJkAIVRnGQqCqdIZAVkRxVg=;
	b=lVsgr3rPWjy+qqpqnLkB+1U8erOsnJNzsU1RaU0v+1fugm7Zxrtd7VxRRcoEX7u4cpU/
	 vff9jiaPVDWVG3FEbb97I2G22mWqQwwbkZs7FU7E2NnP39VaFeCN+AS08tEP/gDowEsHA
	 P46rOVm5+rePnljDQpxoqmMzvd5PjApvD4k3ETMHoy91wx7lI8XTDNg4BAuX2+g52fRSA
	 sdHq/TLGxGlbJ7HJj7YWa1Eexenc09DTIUSewIleJ+ijiLnsnQazPLyUIlHj33NyvW2Mv
	 toEb5oX4Scb7Ksyv1GYDhHcJDFRp8k+YvfSFOecxag1dQHdvC7+O5KQ3HsjuEytdrrg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Rg9i2nwj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.46
Received: from mail-lf1-f46.google.com (mail-lf1-f46.google.com [209.85.167.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 066E4606A32C
	for <linux-doc@vger.kernel.org>; Thu,  3 Dec 2026 02:40:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 066E4606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Rg9i2nwj
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c17ef1e18cso8988920e87.0
        for <linux-doc@vger.kernel.org>; Wed, 02 Dec 2026 18:40:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796265606; cv=none;
        d=google.com; s=arc-20260327;
        b=IGapealLUzHjEckZkPY1nvL08FUqTwsOpCnTf28G6D0arxdL2liOFD1aIhCU9D0dao
         6VLjLx2Xi/VnjtYcNUoHq0/hEbAzqjHa1d3ocv0NPdgIKdYg+eTfYQy9dag+faGlpGsr
         sEsDIoK2DLgEYAHlc+5rkHlmbpEeAlaUbSGwJvS/kOpkBnyFZd+gHinPGRP36ngBlTL8
         djOsLq9DbUPamH0KYPKb4OJ/i/f7KNeWPvoFA0E6lcPaLNxSYx0tmJXVgsQ//3jeqMzG
         pXlhNEZgl3dbXDTn6ix+CYTBcNSCzZ7vSou+7wBkzcSyE7Czg8cseLUwfFiojdd8EyQO
         GDFQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=5CgpWv5/9B+w7GMl7z5KpJkAIVRnGQqCqdIZAVkRxVg=;
        fh=1TAdk/WBOBR9mMaiMW1E0iM/y4YyTC+FALz9u9yvUqo=;
        b=J8AkYGjfIsnOVUQNUwLK+eKxTrt4/cSRV0quIYtne2a7PMY2CybN9Or5vW1NmYo2ep
         MWZUTxBHCxA4kyt8VlaJFlWpYnHwsG8zqRa3fddAsQsOHXGexBvOKq5Z21y2icqZLvyl
         /sKhimxx0Sohg1odgB1bViXw7T/FwS71lzzywRxHFlAW10demAW9EPCkGGTIcNBYOqo0
         DsXd18ElMbUfG0t3NuMOqcNrkRmpYNxBaIABZA1e5Z4t7Zyh7+5LDiCsKthnhuT0P6w9
         pCyuYQM9yaWm3k0q4vLeqczCGSKpFzKOa7kj4mARkYXaZKU45ptC718SF6Lg3c6cK+zS
         ZM1w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796265606; x=1796870406; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5CgpWv5/9B+w7GMl7z5KpJkAIVRnGQqCqdIZAVkRxVg=;
        b=Rg9i2nwjfrndOG//G6QcF1TB/zW3oDX3UCVIuadxovQQiHX0imnfVrxSrqSctsICqI
         7V/t8UOwkSX38KzigpNntih+O/dX9XQOs8BIinUHXpxKgGqdDeVXjbL3U7fBP7aYkJga
         s6/krzLV8BXBY9WksOltV9iug55fZWnaPN2frj2B2yWQw/OW1Rn6DfU9U0Z6uHeHSmqw
         FG8Q4AvPylawF3WTMgAStaJYw40Gg/z50ZSGLgU+MICgxEw3zqVgDCdfxlwIbqnOF1iZ
         rhM7/ojde73n+nGGkWJuH2mpMK49S8Ss2F2HyvTBOKyH2wneu4cj4iMVZQhTQb3bLS6s
         6sVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796265606; x=1796870406;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5CgpWv5/9B+w7GMl7z5KpJkAIVRnGQqCqdIZAVkRxVg=;
        b=DPb+Y7h+C++d0nJNNC1JhQI53L5vAZlGYoKoZgHQVPdMb1iUVTL7txxShFrmbk5VPL
         Q0kncS4hw0ljAJAgXqDsumxYrnBBaC7Ba5p2s5txFx333pBIjIFuIUlRA5+5bS0XfJO0
         l9rldLYx0WF/IsWXjSaxKVfBJrwiKCTmZchn1Jf4Dsf9ByVpCjZnDKR+eWMfWKemcpV6
         MDgOXf+PFZJiobcinqY+lv9XLHuRn2wRZs1Aw8HMGy9tZZbke+kgScNKxT8M6hI6wyVe
         Q8uD+B3Wg3cl7k8voR534pfXXEFStWM9AJvTCUiIRUmlU6VM8LLFrJNOCu0UpRhpUql2
         H0wQ==
X-Forwarded-Encrypted: i=1; AL+hErF4glg9W5VzVUwe2yrrxzIoAkIhkKCMI3+3SKknm0gv2vERem/dBdMYdj9DeoWoqfD76sQLkNrLnec=@vger.kernel.org
X-Gm-Message-State: APuU4Z9N3rlWV3BT16Vndb6YdvjlfNQ6Iy4033B3F2UURKIKD+bNgOUX
	tKpMi8kATlHwxg9JcjliJZlAkNM4pZtVMv5koY2y4OHlWG0w8T7rERM1QBTe5HLsq9oDP8yyWkG
	oYWiiJMMmTr2coeNcV0pkO48+l0lG7/BppvoBh4OI
X-Gm-Gg: AZFdTZcoq9RXjRPp/VHi1NuTlWmPb+s6pTgJt7YsioEIiXQvidBUXirbSCnogZORyY5
	0JwtzjRQYh+/NzasKFsRN/2eaovdegghv2aupAyY6bcklYwG4SzKqHYKuiisv7y4vSQlramlXJ0
	ClGGC0G5Dzvhz01Qf3Jsyz+439yL2GwdBatn5xJNHE7DvpCtB1btz4bkz5rr3qdtbFMmaAwUwlp
	dg9NmzJEVQoVpKRuoGpg0qK1CsWnKJeT1CbTWiB/eP8iNUyRH/xiwIiuq96iwQnMzgjDFswDiKQ
	gGePbKeNTBA4XvEDZdDVTM3clWceo04D5GeAWmPn5RZfSNc6X/kAuWJ8FuRi5jjTey0CuzWtg3j
	SdkI2xtSL1wnB+lWLqxXElhWxH8snH6SLpw0uPuz8Z3oTT/4TwSLP1TRWF895GRaiN9vVc8x25s
	7OxNlrehs6aIFBwa+zNlrftfnKzZdc/eAtwoR9EqRav6vFRQVnsX2ZLHTsMMAhisEofGVy9W68A
	j8JUKnOhdFqiiPEjSjA7+9owjb5c6gcAfY=
X-Received: by 2002:a05:6512:1111:b0:5bf:a172:db47 with SMTP id
 2adb3069b0e04-5c1bc7fbf6emr12441297e87.16.1796265605852; Wed, 02 Dec 2026
 18:40:05 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124175824.60470-1-tianyi@cloudflare.com> <20261124175824.60470-7-tianyi@cloudflare.com>
In-Reply-To: <20261124175824.60470-7-tianyi@cloudflare.com>
From: Willem de Bruijn <willemb@google.com>
Date: Wed, 2 Dec 2026 21:39:28 -0500
X-Gm-Features: Aa3M54pUL0-_11ekcuK48zGg6OaMwC5q2CpQbcdMNCK3nvuwc624w4MnzMOnqHk
Message-ID: <CA+FuTSfgrjqro7OqikziNVXZBKzuTtYPV3C9fGC4DT6iJ5XK1g@mail.gmail.com>
Subject: Re: [PATCH net-next v3 06/11] bpf, tcx: Set tx_extra_headroom from a
 decl tag on egress programs
To: Tianyi Gao <tianyi@cloudflare.com>
Cc: netdev@vger.kernel.org, Jakub Kicinski <kuba@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, Eric Dumazet <edumazet@kernel.org>, 
	"David S. Miller" <davem@davemloft.net>, Simon Horman <horms@kernel.org>, David Keogh <dkeogh@amazon.com>, 
	Jesper Dangaard Brouer <hawk@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	David Woodhouse <dwmw2@infradead.org>, Dragos Tatulea <dtatulea@nvidia.com>, 
	Nimrod Oren <noren@nvidia.com>, Alasdair McWilliam <alasdair@mcwilliam.dev>, 
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>, 
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>, Stanislav Fomichev <sdf@fomichev.me>, 
	Magnus Karlsson <magnus.karlsson@intel.com>, David Ahern <dsahern@kernel.org>, 
	Ido Schimmel <idosch@nvidia.com>, Alexei Starovoitov <ast@kernel.org>, 
	John Fastabend <john.fastabend@gmail.com>, Donald Hunter <donald.hunter@gmail.com>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Shuah Khan <shuah@kernel.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Breno Leitao <leitao@debian.org>, 
	=?UTF-8?B?QXNiasO4cm4gU2xvdGggVMO4bm5lc2Vu?= <ast@fiberby.net>, 
	Danielle Ratson <danieller@nvidia.com>, Kuniyuki Iwashima <kuniyu@google.com>, bpf@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	kernel-team@cloudflare.com, nh-open-source@amazon.com, 
	Stephen Hemminger <stephen@networkplumber.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
	"Remy D. Farley" <one-d-wide@protonmail.com>, Amery Hung <ameryhung@gmail.com>, 
	Andrii Nakryiko <andrii@kernel.org>, Andy Roulin <aroulin@nvidia.com>, 
	Anil Kaushik <anilkaushikwireless@gmail.com>, Demos Ra <demosthenes.ra@gmail.com>, 
	Eduard Zingerman <eddyz87@gmail.com>, Emil Tsalapatis <emil@etsalapatis.com>, 
	Hangbin Liu <hangbin.liu@linux.dev>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	Jiayuan Chen <jiayuan.chen@linux.dev>, Jiri Olsa <jolsa@kernel.org>, Joe Damato <joe@dama.to>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Li RongQing <lirongqing@baidu.com>, 
	Louis Scalbert <louis.scalbert@6wind.com>, Marc Kleine-Budde <mkl@pengutronix.de>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Martin Karsten <mkarsten@uwaterloo.ca>, 
	Matt Bobrowski <mattbobrowski@google.com>, Michael Bommarito <michael.bommarito@gmail.com>, 
	Nikolay Aleksandrov <razor@blackwall.org>, Runyu Xiao <runyu.xiao@seu.edu.cn>, Song Liu <song@kernel.org>, 
	Thorsten Leemhuis <linux@leemhuis.info>, Wang Zhan <wang.zhan@smartx.com>, 
	Yonghong Song <yonghong.song@linux.dev>, Zhou Qiuyue <n0ps1edzz@gmail.com>, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Jeff Layton <jlayton@kernel.org>, 
	Tianyi Gao <tianyi.gao@linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Nov 24, 2026 at 12:59=E2=80=AFPM Tianyi Gao <tianyi@cloudflare.com>=
 wrote:
>
> A program at TC egress can push headers, for example to encapsulate a
> packet. A locally generated UDP, raw or AF_PACKET packet gets only
> LL_RESERVED_SPACE() of headroom, so bpf_skb_adjust_room() reallocates
> every such packet.
>
> The kernel cannot know how many bytes a program pushes. Let the program
> declare it with a BTF decl tag on its main function:
>
>         SEC("tcx/egress")
>         __attribute__((btf_decl_tag("tx_extra_headroom:64")))
>         int prog(struct __sk_buff *skb)
>
> The verifier parses the tag when the program is loaded, as it does for
> "exception_callback:", and stores the value in struct bpf_prog_aux. The
> new field fills a hole after freplace_link_cnt, so struct bpf_prog_aux
> does not grow. The verifier rejects the program if the tag does not
> parse or exceeds NETDEV_TX_EXTRA_HEADROOM_MAX (512 bytes).
> tx_extra_headroom is then recalculated with
> netdev_update_tx_extra_headroom() under RTNL whenever an egress program
> is attached, detached or replaced.
>
> The egress programs of a device run one after another, so the headers
> that they push can add up. Their tags are summed and added to the
> headroom for XDP on the veth peer. The total is capped at
> NETDEV_TX_EXTRA_HEADROOM_MAX.
>
> Tags on programs at tcx ingress, on tail call targets and on freplace
> programs are ignored, like "exception_callback:" on subprogs. An ingress
> program does not see transmitted packets. A tail call target or a
> freplace program is never attached at tcx, so its tag is never added.
> The tag on the attached program covers the whole chain.
>
> Only tcx is supported. A cls_bpf filter is attached to a tc block,
> which can be shared by several devices.
>
> Suggested-by: Dragos Tatulea <dtatulea@nvidia.com>
> Signed-off-by: Tianyi Gao <tianyi@cloudflare.com>

This probably needs an Ack from the BPF maintainers.

Same for patch 8 which is all tools/testing/selftests/bpf
