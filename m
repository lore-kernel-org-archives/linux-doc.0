Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797092709;
	b=TybeZKCdz6Ys/EPtlDxVrh0H5LFJsskERJyndH/+pETSJGLuLS/WJlqy1tF/BNLxi/rb
	 QRa9vyeCSsltgPciAgZjAgOPbyQ5HolUERj63mw5XpC59mYulCiR05P1+lZ3+bDvNDvoq
	 QO7vmr/lDT6YDIobQNh5xLNOT4kbOJki/tX3AuXq0IS2tMa4PMMzm++zAvyvyWvTmHtTQ
	 hybEk1QN7x9QLbONGwnC7rRkuKcLf5WsRb5yaPvvrg3Rxq3P7tZ/x40Y8EL8hoFa+xoJ2
	 TVMU8QzuGnSPX1c6wo5iYwMXp5kJpFCFSfoV78K0iHxjsHFXADkHv09X7rYQEQ2f8QA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797092709;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=X8vMVq7G1smSmEy+kl8cR1fIR2mE+iUabCmb+PfO60Y=;
	b=2D90cBaWbj09FR15GtWAgWKIqih5YVia4YJl8ow9einH+xBfI0oVfzMGwIlLx8N9YDMU
	 +YJDjE9g+XpCe6w0N3zbCS01apoD89Zo3dU3eiSO7An/m2te6Lu0gIyv7BapnbH8nYPxl
	 F6TyZ1ImdSsJ7g9mWF++P1hqLvZj3GhLo/u/UVTSvQb38FYDokKiAHZZ+zoxleRZbTf/t
	 GdyFAPShxis9SmYUirM0xqQGm6+sB+oMJ7KAegWJP6cn8hq/YtEIb5iZkPwgTDUQ56vrm
	 exRU49wOP6ySC/RX/s5S8z+dGKfS3Zeth9+EMZs/XvXt2nsRLmz/GePcecR+AFXKklw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=nB7Ml2PZ;
	arc=none smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44480606A692
	for <linux-doc@vger.kernel.org>; Sat, 12 Dec 2026 16:25:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44480606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=nB7Ml2PZ
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b8a2518f7cso2080059a12.2
        for <linux-doc@vger.kernel.org>; Sat, 12 Dec 2026 08:25:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797092708; x=1797697508; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X8vMVq7G1smSmEy+kl8cR1fIR2mE+iUabCmb+PfO60Y=;
        b=nB7Ml2PZT/rh3K96oEwu2tKYircsY4HCQHWpyvz6pordna/O/R63tCti16Ld6HZkj0
         J64hTT2A8+nRlkiC0OdaaV1eWRRMIFLEE7afUPoCES+Uc1WB6rF4PETjtaaqudWx2oWg
         WoC9VlM1WD+yZzIvtsAOjE1oWuDBHRGZxIcQb4tbHJQkno7NK6UY3Dr/BA21W/yNHSkK
         KE73Pk4NgHdOlRFjoLW5flLjpQVhi+8PcSiwTYk869M2UQLhtIfhtsKB82KD3aEB4Ga3
         wljh7CwrdnF6euNQSOU5hKMvCyL7i9AU4PTjf54gsdTGLCz6Y2osnXPU3KDWdl6AzLPh
         nd3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797092708; x=1797697508;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=X8vMVq7G1smSmEy+kl8cR1fIR2mE+iUabCmb+PfO60Y=;
        b=N7sim+2xJmTlg26eQQa1yV/cfcO05VA5J14+skmdO88UdEzeDEmlj6ua8vw678indA
         12CSL6YT7jb61R/m+0++EtN159IOXL4l6I19G0cQ6ruovI6RSQh61VRgMTv7eSZ5kkGX
         h7rSOvbA04CV80Ya3s5gXW1zzToE5TTHMvaCUr6gEW48G0XJS7ZSepQlXSMwrLi/x4ds
         jCVjxO+RBBc2BUcfINL+oCSGl3b2M9Yvu0QFRE0MXWy9733xUxx4o4vIruPd5SmqJXCR
         BfpngLli23oKeRCPb5umP/JwMwFo2d5slGycnVV/SbPODu2Y8oBVFUgkWJa/ooZfv1YH
         TWEw==
X-Forwarded-Encrypted: i=1; AL+hErEU41dHJjUP0bzhr2qAnwmrZvQYgNmr4MZI2pOVy1DofzFErcb4ZuglKM6YX7uUUCK2m2obv3yN57s=@vger.kernel.org
X-Gm-Message-State: AB4q+uGD3R8U1EhN5UDL+lkZPbC80jozSeeO7auQqLMCiJfA/G0PDc7n
	vBxLxDrFM5HSnDBMmYyhbIJeywfc8YowRD9XPTNMrz+w1Z0gCd6uEUFT1NfzN+oNzA==
X-Gm-Gg: AZFdTZcsGEP4bThpid+4aveP+QnkQDJbXmqUZqjgENb2SeMKhT2n8QF4j4JsKXOE/Ge
	Vbwy7jUzXZq2FmWdqwWnwUroltSRa8nnGc3wya2l0ztY5FSpQcTiZGEqEkl1a0hyXV60cBKJaPF
	yTxCfrisKV+LANC++I2rdM7aA0WT53vVlH9aoq2xH79cp7V3yln9FgvQZUQPpx6qUHFDH5oxvVz
	/n9A+IFDqHdJo+2GpETfzreZpYXFD+KzHFEW5iVx6qkYafbuXwGkLYGDkHP5gkji9pBC6pVng3b
	k3ZEDFUa/F92xv8beEigdhvoG+nhkSl2O07n3mdx0Z/cU3HJcOF3OwFwK3SubR/hxCA6BKr1e9O
	o9UO4MO9Z0Y9Y6N4ibJH98qX3O12E5OH5lCSv+W7DOo9wh0c88eLfiHMbegA+chAIgdqHIUJfa4
	ARpxYN79OOIsmZNELxmwWuW7/Q9VpdXmboVgWdaEIRxLMJP1F/DHMPrhi0Py/+7b02b57jL3klK
	fjB8hp1zFjBhu2/nH0mYT9LGDI8GKTfTR87cTDfkcvCqz3AyYWLJ+hKTmWM06Fs7FfCXW+JvqFR
	vnUPq875zgJX+QI9KvrzQP7KNqzV1ecijdJMu9H/zFK3ZOrf017Y6L/0oH+dm4J+fzjYP/lan2F
	kyT2XC8qWP2NoHENS2BYAfAlE0F0gnuAb/5hZO688g8XFrnfWRLpfrAEpjBz5aKiYad8Hmapx+Q
	JWSm7Q8jGwCMyUCKjsycfjlnBtWoKHAn73VZVxV2rGACr1/TDG54PmGQ3bkxMGffPoZ9qTwQC6J
	s1UUtTJTKKZKqmVvqgVu0U0TtBm2piYXBcY4ZYnAW4rqvjr8yMUCshhHkl6SnleRAnIH+QCx4We
	Gxcm5f3FyrA=
X-Received: by 2002:a05:6402:2792:b0:6bb:1309:f0b6 with SMTP id 4fb4d7f45d1cf-6c3c214d56cmr899889a12.1.1797092707514;
        Sat, 12 Dec 2026 08:25:07 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([202.71.146.25])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40e5d883esm233190a12.37.2026.12.12.08.25.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 08:25:06 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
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
	nhudson@akamai.com,
	mboone@akamai.com,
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
Subject: [PATCH net-next v7 1/3] xfrm: make the head private before the output path writes to it
Date: Sat, 12 Dec 2026 17:24:59 +0100
Message-ID: <20261212162501.3576906-2-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261212162501.3576906-1-julius@bairaktaris.de>
References: <20261212162501.3576906-1-julius@bairaktaris.de>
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

xfrm_output_one() writes into the head of the packet it transforms: the
BEET mode output writes the new IP header over the start of the old one,
the transport mode output moves the IP header towards the head to make
room for ESP, and ESP writes its header behind it. xfrm_output() also
ORs SKB_GSO_ESP into the shared info of a GSO packet for crypto offload.
xfrm_skb_check_space() expands the head only when headroom or tailroom
is short, so a packet that arrives header-cloned is rewritten under its
clone.

An xfrm interface hands the packet it transmits to dst_output(), and a
packet socket on the interface has taken a clone of it in
dev_queue_xmit_nit() just before. A packet forwarded into the interface
keeps the headroom it arrived with, and when it is not CHECKSUM_PARTIAL
nothing unclones it on the way. With a BEET mode SA, a packet socket
without a ring then reads IPv4 and IPv6 headers that start with the
outer destination address and the ESP header.

Let xfrm_skb_check_space() expand a header-cloned head as well. It runs
before every mode output, type output and offload encapsulation, for
every mode, family and transform of a bundle. Unclone the GSO packet of
the crypto offload path before its gso_type is changed, after the
xfrm_output_gso() return, which segments the packet and frees it.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v7:
- Expand a header-cloned head in xfrm_skb_check_space(), before the mode
  and type outputs write to it; v6 uncloned only GSO packets of the
  crypto offload path, for their gso_type (Sashiko).
- Unclone that GSO packet after the xfrm_output_gso() return, not before
  it (Sashiko).
- Subject and message changed with the scope.
v6: https://lore.kernel.org/netdev/20261206165742.2696132-2-julius@bairaktaris.de/
 net/xfrm/xfrm_output.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/net/xfrm/xfrm_output.c b/net/xfrm/xfrm_output.c
index 60ffe9549c094..318a4873bbe65 100644
--- a/net/xfrm/xfrm_output.c
+++ b/net/xfrm/xfrm_output.c
@@ -34,12 +34,13 @@ static int xfrm_skb_check_space(struct sk_buff *skb)
 		- skb_headroom(skb);
 	int ntail = dst->dev->needed_tailroom - skb_tailroom(skb);
 
-	if (nhead <= 0) {
-		if (ntail <= 0)
-			return 0;
+	if (nhead < 0)
 		nhead = 0;
-	} else if (ntail < 0)
+	if (ntail < 0)
 		ntail = 0;
+	/* The mode and type outputs write into the head: make it our own. */
+	if (!nhead && !ntail && !skb_header_cloned(skb))
+		return 0;
 
 	return pskb_expand_head(skb, nhead, ntail, GFP_ATOMIC);
 }
@@ -814,6 +815,10 @@ int xfrm_output(struct sock *sk, struct sk_buff *skb)
 			if (skb->inner_protocol && x->props.mode == XFRM_MODE_TUNNEL)
 				return xfrm_output_gso(net, sk, skb);
 
+			/* The GSO type is in the shared info */
+			err = skb_header_unclone(skb, GFP_ATOMIC);
+			if (err)
+				goto error;
 			skb_shinfo(skb)->gso_type |= SKB_GSO_ESP;
 			goto out;
 		}

base-commit: 82560a7ce5dd73a01856b11124e81fd868e7bf54
-- 
2.53.0

