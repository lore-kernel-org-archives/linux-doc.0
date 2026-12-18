Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589367;
	b=anty6tdhEblYK1uyG+kmHqd5qS0I/DdA4ulT6BtNxfEjbh7negEA24PqyWjcgB60wLhe
	 y2+C7FSiwtVpWyOWOGcepd030l6REGivRnG4nuXIrAr4s1Ns3loXTsvqSMpgYQsnCyd9s
	 9IgWJxeiKSVlK1IdJhBXXLN9RC/4A54uNspyS78/TsngwpHdlkZPI64ADBZ+QgyLMDo6R
	 uDy5y9J2Tv5cFfbYt375mmRt5wFC5kcJZCU0UVgn+ktV1db8fXdA53ZML7cYxN8wV0l+F
	 F0Of87ldoGg6vRbDPHEb/ESNJXUPxkCmT2wpriES1cEoFWDuV9F5nA80gSqG0mRyV/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589367;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=et3/5Qlcl6pa8+eVo5SYFi2d1Cesp+0HnsTZ2rR9AnI=;
	b=4FYY55ZvGzCpa0SRQsDXS+emeUXWhKAedTPgglEHshkGNrhvRmmJlScvjuEENFeUFedl
	 fIMpNBkHMt4TZiVojyRpyYzMzn6kwdKNQDL05o1c/bTjrhDmyHU2bk611nwTSW3pmo/8G
	 J8qBeGQWuTnDflZtFtwzmDu3Gan4e1hfjzxOe5BH+sJQo2oqCIlW6EhONZ+/ojI5LjcXu
	 ErKfLKXowNRlDVP8T3cgDJ+ZZjgiFw14NQLOjsQGIhoWjjvT6N64vHBgt3YYwFS6lVeSP
	 6xQCR73Ve8eUvt6iCdIUz/fiTbuz9LRR5XcLXXdJ/We+sKyKZdDyNBx5fZLWWWYtNdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=NIJjcBSg;
	arc=none smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEBB8606A68D
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 10:22:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEBB8606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=NIJjcBSg
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1cbso708644a12.1
        for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 02:22:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797589365; x=1798194165; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=et3/5Qlcl6pa8+eVo5SYFi2d1Cesp+0HnsTZ2rR9AnI=;
        b=NIJjcBSgVPROLY0hymsY4wHNay0R+0uhP4fNkdirLJeiV/UcGOszkd1qG49pIIwTe7
         N/ZQSpQPCrPaeh8DGvgSN/RBVSomqZKb/NLeRQ4DRFJbjrfQzHooI7Kk0IPnmpsZ3/l7
         UmV5PD4/nJ333b8AmcMKkLTajLQenk/E3UCkQ2KjA8+/N9aMFcpqvNCP9aInwkF9b8Ll
         u3jRSJG4yBuHsU6JkCYT3jzw7dGf7xD7ooyYKhQP/HHrakonGzVPEN6bhYH8w5RIAEPt
         DyIilLpsQgHv0n12h8RaFwe+1fxXU+PvcQZXNLo+KAFjFJEUzErK3PozlXI/jMklRo7l
         u+og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589365; x=1798194165;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=et3/5Qlcl6pa8+eVo5SYFi2d1Cesp+0HnsTZ2rR9AnI=;
        b=o3jYG++GL9Ru9phE/MLUOntBspkgDxdVSUHx8zPnZJqN2Cqx8RmXxCOwDt/aoosGD2
         3koHtrAYWDRzegru/bVciXYBlP+Fi0b1VZsbLi8+3rNkdFzb8iwpXtpvhWjS+XJaNkcr
         /54nwq0uXhp30+5FiypyeYvRi1wVjZU78FzE2w9l7QunkGrsuxaASYir0HXmmUGxuCIc
         BvfmTHG5k9AJhGMAEBuzEJ4YX7do2W7lr7HkbAaMax7pqEItJPm2mY2FBCMQMm+5e6nW
         9ytQdJSPrd8tZQ25yGAULJBOr7VPAf+xLsKnPoTQD/ozQZT07zq3jjOW5CYbLaZ/dy29
         qe+w==
X-Forwarded-Encrypted: i=1; AL+hErHqsihvQIxhOezOPUHQi5Ga1E2RUxwaSlsp5QDjrAFLb3Aewz7xC5G0YLix9MLZbnYBxwbt+SYpIis=@vger.kernel.org
X-Gm-Message-State: AB4q+uGhFiL5kBxFEhP4a36ulVLWuXP7J7MCDHiicPtzcL3Zgo8yogpq
	DzZm4H1xGEntstMpB/SjD2OCJL0C7mFKsbUIDD9szYw9PTcI28zk4VXi68MuPIFBDw==
X-Gm-Gg: AZFdTZfxxGeBaPJBA8ahawo5aPeg8sIAwj0+tRzUaAmi9DCiyGJGGUnsJBuI9XBoClt
	V92rH4BZfXcmQDYJpruIpnIKdUMUBbCk51jCUa300XOLbyUrbhoQJNlAb73aIhNI6pmpg+xYOTc
	UsWaDajEBTfiQDFrWt1W+7VJKWKdjIPUlLriCAJfyEMU1VTl9fJPqQ9qDcLRiEwswFSK8lLQ5XP
	qNbX4/9yCHdv3KhbUhAvXfnpGU5/ofKp3A/bVWxx87YIpGrIbkqdHa2DGz8EZSMGbY6zhABnwVh
	YftZmb/bhmjChqQmh44fdEy9UtYP1HDELrOkVa2AJ7I1Brz+X5F5ah3kldBjkIhQ0FX8cQEKg8O
	KCcvyK+lzxT20r/XuIt8VFIBe+C/Go8iR0EDMFZV4DCe6F07vJMx9nwdtEP2CMrdnmsP77Wfbyi
	UhE6BeMlqJhs8cx58Vyk4hNM43hH8WmSl1kqoueujlW9savw2L9zmgLNwcMb1AOlGpI2VdiWLhn
	ykNg9Qvmz6tAqlA9rCU4uTKUQeeFTupKBPSUAXeFHvUDL8iPn48R+GiWoYv+gSySLdmjGxbzAu2
	yRjHsA3uSYbqlgZ9EzJC2Yoa8nBoFu0qGeglwmor9Sdj84g9LZytv9pvbK+WuRIsigwuI3ZTTPA
	lexGqjDK7WhH0xhwqsC67REUdjFU2fDlkHmg/Np6P6WciAsButtHRtTxIBpkd0Ac3MCbTSacl2q
	Bs1QdjM/Kc25MGuIPEQPdc8B7+/9VxvhFXQKx0iL1SO/bcrljT2XRUSR7AI18REPDhyPCdxbg3c
	amet9V7UStW6jiRPJQ02FGNyd16GbpNw50g66ds6Lkt6PuiYbnsxz4dKqbDrNyq5FqBCdWA5Pn4
	hOTkcnPN08AiuFSGJfyKyMzFCRH1Nk0ZwFc=
X-Received: by 2002:a05:6402:13c7:b0:6ba:be00:b9b2 with SMTP id 4fb4d7f45d1cf-6cb352938fcmr2875544a12.10.1797589364949;
        Fri, 18 Dec 2026 02:22:44 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.144.124])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8064d8c37sm3810373a12.33.2026.12.18.02.22.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:22:43 -0800 (PST)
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
	ameryhung@gmail.com,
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
Subject: [PATCH net-next v8 1/3] xfrm: make the head private before the output path writes to it
Date: Fri, 18 Dec 2026 11:22:39 +0100
Message-ID: <20261218102241.3268842-2-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218102241.3268842-1-julius@bairaktaris.de>
References: <20261218102241.3268842-1-julius@bairaktaris.de>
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
every mode, family and transform of a bundle. Expand the head of the GSO
packet of the crypto offload path with xfrm_skb_check_space() before its
gso_type is changed, after the xfrm_output_gso() return, which segments
the packet and frees it; xfrm_output_one() then finds the room made and
does not expand the head a second time.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v8:
- Expand the head of the crypto offload GSO packet with
  xfrm_skb_check_space() instead of skb_header_unclone(), so that a
  header-cloned packet short of room is expanded once, not twice
  (Sashiko).
- Rebased onto net-next d3b2e59b37b1d.
v7:
- Expand a header-cloned head in xfrm_skb_check_space(), before the mode
  and type outputs write to it; v6 uncloned only GSO packets of the
  crypto offload path, for their gso_type (Sashiko).
- Unclone that GSO packet after the xfrm_output_gso() return, not before
  it (Sashiko).
- Subject and message changed with the scope.
v6: https://lore.kernel.org/netdev/20261206165742.2696132-2-julius@bairaktaris.de/
v7: https://lore.kernel.org/netdev/20261212162501.3576906-2-julius@bairaktaris.de/
 net/xfrm/xfrm_output.c | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/net/xfrm/xfrm_output.c b/net/xfrm/xfrm_output.c
index 60ffe9549c094..fc3825b5500a4 100644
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
@@ -814,6 +815,14 @@ int xfrm_output(struct sock *sk, struct sk_buff *skb)
 			if (skb->inner_protocol && x->props.mode == XFRM_MODE_TUNNEL)
 				return xfrm_output_gso(net, sk, skb);
 
+			/*
+			 * The GSO type is in the shared info. Make the room
+			 * of the first transform as well, so that
+			 * xfrm_output_one() need not expand the head again.
+			 */
+			err = xfrm_skb_check_space(skb);
+			if (err)
+				goto error;
 			skb_shinfo(skb)->gso_type |= SKB_GSO_ESP;
 			goto out;
 		}
-- 
2.53.0

