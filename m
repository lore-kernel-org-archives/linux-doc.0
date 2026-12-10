Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796934655;
	b=xZWAaBOlm8LEiuFnkwn/WvrbXJgKPdsxBcMcKWqU6QEltP9BcuQ0AHJ1gX+edcOPUSld
	 iWnRQ7fn9njO75XN/qVlHH2XfoR9dpSVBzDJsiQP6s+rVojccjh3+Bt+JwHnhnsFdIel+
	 4oo3JUNHc52TV3ykh0kSEml/1zduKallPIFo73C8NDTcz5VScoHCpqJLxXYsAYGBwxeis
	 c8JE35eP5fXDwpMddeBOafFkQZU9NQTj4zjQ/iFfgt8HN84ldA1+x+J3oo/U23cHSrgfu
	 as6MXv3BRG2HTrgXUP3ngg5vdq3SIaVuTGjlzm1OezF+VYl902+AZr9h2SzMlEKOJLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796934655;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qTu4Agk0N8qTMjRBpfcvzy1QK1e3gh6nVPMSJPllZo8=;
	b=iTtupPH47IaHjWTgqrj/4NQXIz0vupfVN29pNZLkmgMKhPCXXOI2x6QOb0DsjgCxzbOS
	 Ooa5AaXjL3mDpx3FzDMQfqrUeTzuTcUt4k6zrkL899Hz22EMMdK2P6lK7WXj5AdbhCPTO
	 eZiBeEI1oCrpPwjFpcKwdd1mLVzT5klfh2aYnK7mzAdlNSV9ZI76bSG7BOoX/62hCVYSA
	 Ip+hQVo8Q0MVUZqJUR2mxcx1GflmZUFPuajXcb/eoDQtl7zKoUpGKNCZTsf5d+AmEHzNv
	 Xn++hPLmRrVfvf7IUuPFzuxHhsu0sJjuwxMwWSCtAs3Fa/C6Sb5egwehwhGd5Lc3L0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudflare.com;
	spf=pass smtp.mailfrom=cloudflare.com;
	dkim=pass header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=W8ck8nuY;
	arc=none smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E0BF606A31A
	for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 20:30:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E0BF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=W8ck8nuY
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6b167ffd132so226377a12.1
        for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 12:30:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudflare.com; s=google09082023; t=1796934654; x=1797539454; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qTu4Agk0N8qTMjRBpfcvzy1QK1e3gh6nVPMSJPllZo8=;
        b=W8ck8nuYljAla94vvbQzOXYJtSC8LXBC8OiWvN+nkPrB8okYl+KOODQxIZxhdrsGIV
         L7GdfNUMRLoQLaSf8owb0dT5Q4P/c9BuhSpLaYORfLODrLdzYdXoTK6how0qr434VcaK
         7MEYf4LRGH+T4wyygQxzYJxY8c730fPJVd43pJGVnEz2+wEfpU2XyW5UFqPCUO1sD4ql
         J16c7vUw0ZQrTT7UhMkeZR268XqT+xYGAaR7XG8NonPZCCdT/deDgI7HoCtyusrlsF7W
         YxSwWHihzcQbBqd3rOA0c5DaTsg++qyTBBUZB/TCWuuenVu9Hnn0FwVftYqUdRySLGUh
         rfOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796934654; x=1797539454;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qTu4Agk0N8qTMjRBpfcvzy1QK1e3gh6nVPMSJPllZo8=;
        b=NEjPbHKATTxQ4MZlFoUj/nL4F2kEUnd3yLlCk+Y3Muta6CCGj1qnwMr6ADHNgQ8URw
         LSBCGgvRiGrFL0kOj5Lgb7ysftuLkKhth7B5IUdUj8BT85RPmGXU2OPx0orUtQuGZQpW
         lZ0QOJHdN1okyq0PSvKRf4cxiDr3R/O6+s2oWmUHi5OtVaENsltGq/PkM825uWDe4xDV
         /wZXgsF2+lP+IFHE29Kswk0GJ2s4mJ5NK08VPmIGkXZjWQKxgYCr+Zc/atb0gkRk+oOu
         EuxbDi1FJ39xBzS6AWMOZdvs/bwFU4SLhZotxt9M/MMgy1RbRYfi+IG9HYUe6+ryVNoa
         y03g==
X-Forwarded-Encrypted: i=1; AL+hErEQOW4MlsB0wGuvEiRCoGrjFy4V9E2ioxRyweWzlUxOHOArUmoYpjAKiLQsK4SOt+n8V0ni4sElpSY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGgQdzU/9kndeiNXIwszrN5OpwAN1UQ2rQdWjWLvqg2u9WykqyQ
	QEkF0u05iUUB68fUzoz3aE3rXQ9ZYnX3HV/2+KwG/LHG7P/66BZTYvxu6jjmDrlE7m8=
X-Gm-Gg: AZFdTZe5mz6cyfizgduMsloJTTYJ/veRacnAwdecrzmlN3DzScXQX15o36nQznORuJd
	yWL2hRjKbEFLnLz30JwOtBqxksmfOc1c7/UZx1G1OnEFqomTce8MoiSmhB9vRZmlzoadS0hN/y0
	sw/2LZf05AIInEUjTGPgariXCgcbWZZY7q/nwdYyyhXaNNrq+ZSuqThC9qgdgToRn470w+rIWFG
	KyRGqQkrjyiBySM8PeUrkQWcHbbHILsDXkf6Ly0Fhez3oKe38NA0rqosAXnEn2Tb1A0SapgIfMY
	4lUyVYcOrVvKQIUuGGDSQ3d9fKRgGwNkQmr2X3LGAfWnU8Rxo+ixgmTXLLV0Odd+AUqyOIhvH0+
	vRVDyP/Ly172xSMB/cMe9I5HUKo5a99YU51K8Ox9Nw24I5MjFHsoFFds8Lca7srrTSO13q56Lcu
	oD5zY4luXga2UCmf71gXUwADHH2g4us5LuL/yOS9DRinqZPEXjTbx6KEnb6aC6bRrH/MQ3QXce1
	5HRAWjOP2qOKJxrgjnFhqqd/i0/ELp1s4HHlZt/SqbFNaK/qK8XDlYR/gkPjpiE90DqGk1JSWV5
	raQjDk9CXxriFqG8V9TC6SAvfh8KAx0MCgde+F8Sv5caMJY=
X-Received: by 2002:a05:6402:a0c7:b0:6ba:649a:62e0 with SMTP id 4fb4d7f45d1cf-6c16c6c50b4mr292489a12.28.1796934653085;
        Thu, 10 Dec 2026 12:30:53 -0800 (PST)
Received: from L9JK9NPFH9 ([2a09:bac6:37ad:1e5a::306:2])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c15deb5591sm155984a12.2.2026.12.10.12.30.48
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 12:30:51 -0800 (PST)
From: Tianyi Gao <tianyi@cloudflare.com>
To: netdev@vger.kernel.org,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Eric Dumazet <edumazet@kernel.org>,
	Willem de Bruijn <willemb@google.com>
Cc: "David S. Miller" <davem@davemloft.net>,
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
	=?UTF-8?q?Asbj=C3=B8rn=20Sloth=20T=C3=B8nnesen?= <ast@fiberby.net>,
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
	Tianyi Gao <tianyi.gao@linux.dev>,
	Tianyi Gao <tianyi@cloudflare.com>
Subject: [PATCH net-next v4 07/13] libbpf: Add __tx_extra_headroom() macro
Date: Thu, 10 Dec 2026 20:30:10 +0000
Message-ID: <634b8c2dc142d585b868f8b96ec5aa803899ce10.1796916434.git.tianyi@cloudflare.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <cover.1796916434.git.tianyi@cloudflare.com>
References: <cover.1796916434.git.tianyi@cloudflare.com>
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

Add a __tx_extra_headroom() macro for the "tx_extra_headroom:<bytes>"
decl tag, so that a program at tcx egress can declare its headroom like
this:

	SEC("tcx/egress")
	__tx_extra_headroom(64)
	int prog(struct __sk_buff *skb)

The argument goes into the tag as written, so it must be a decimal
number. Name the macro in netdevices.rst.

Signed-off-by: Tianyi Gao <tianyi@cloudflare.com>
---
v4:
- New patch.
---
 Documentation/networking/netdevices.rst | 2 ++
 tools/lib/bpf/bpf_helpers.h             | 2 ++
 2 files changed, 4 insertions(+)

diff --git a/Documentation/networking/netdevices.rst b/Documentation/networking/netdevices.rst
index c44e380b7e1b..2c886d5d4393 100644
--- a/Documentation/networking/netdevices.rst
+++ b/Documentation/networking/netdevices.rst
@@ -490,6 +490,8 @@ main function. The value is a decimal number of bytes:
   __attribute__((btf_decl_tag("tx_extra_headroom:64")))
   int prog(struct __sk_buff *skb)
 
+libbpf provides ``__tx_extra_headroom(64)`` for this tag.
+
 The tag of the attached program covers the whole tail call chain. Tags on
 tail call targets, freplace programs and programs at tcx ingress are
 ignored. Loading a program whose tag is above 512 or does not parse fails
diff --git a/tools/lib/bpf/bpf_helpers.h b/tools/lib/bpf/bpf_helpers.h
index 9d160b5b9c0e..c31a8837ac5e 100644
--- a/tools/lib/bpf/bpf_helpers.h
+++ b/tools/lib/bpf/bpf_helpers.h
@@ -217,6 +217,8 @@ enum libbpf_tristate {
 #define __arg_trusted __attribute((btf_decl_tag("arg:trusted")))
 #define __arg_untrusted __attribute((btf_decl_tag("arg:untrusted")))
 #define __arg_arena __attribute((btf_decl_tag("arg:arena")))
+#define __tx_extra_headroom(bytes) \
+	__attribute__((btf_decl_tag("tx_extra_headroom:" #bytes)))
 
 #ifndef ___bpf_concat
 #define ___bpf_concat(a, b) a ## b
-- 
2.56.0

