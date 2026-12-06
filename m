Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796576268;
	b=yxFHP78wdmSQCt1Yv1h5tpc9UovoJYY4A+Rkl4NcCgSKKZbyHHgjgSklXDgo4GC4snQh
	 zK5mddmzQNBc48HuiDiUeS52des+/SKJ33052w/rW5EvSlkRrFIAwOElO4JLafn09iD+U
	 BrXo80Vt9yPjyHKGtrYhhHkNqma+oHYuTQuKZWe0PLWTX8K0IYCwzaFSRZ5zEM+LBR9gW
	 kr5W4H6Gc9odV3AwrguzZUMelveIZmf42VwJMY/2/2iaT/peZIVK2pNKIM6XjwJxiHVY2
	 bMDXIG7lwKmezWHh78zb8SC1NJwH8PCyMFCE0AxixAB/fdPSFtS5SLFxuQT+Cix4Ghg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796576268;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vydGtmm4uRy0sHrSYQFv9N2q5w3wD/WWTojCgbf7CoI=;
	b=P2ywTXYGu1a1pMRQtR/bW8J/+suC+7/CFeptdhsUUuUgGFz178lgGwSdAGUURmWbj3gZ
	 p8tPOu+JVuHKXbA7Mpp8mq6rH0sQrislo9B/XxGgaPIkrhLwDGB23bHzkn9cyvdj9dLqz
	 jZgPhruOmNmuuMBIkDri60fJugrWNpl2EBVeAlsybAwgCifVPzDUpuMJ6p/aVk9djCiZl
	 tp9NfJSXFQbba+M4eUzTJChRQJCsqpmUlKp1+DOkk8xKtvJy3IxrPYYmq4LuCDAPgCQ9u
	 doY/U1m7CrNAlnFAYphjTmM3mu7ws5TGGiKb+dNq1OGhSB4UIiWVrD2CSWbnn4Wa6kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=nprgaNCv;
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14C5C606A699
	for <linux-doc@vger.kernel.org>; Sun,  6 Dec 2026 16:57:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14C5C606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=nprgaNCv
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6ba12b00c76so2500116a12.0
        for <linux-doc@vger.kernel.org>; Sun, 06 Dec 2026 08:57:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796576266; x=1797181066; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vydGtmm4uRy0sHrSYQFv9N2q5w3wD/WWTojCgbf7CoI=;
        b=nprgaNCvait1/NaxKiurzskYiXvXqON2qF2I9UNHUyP524mgtHZKWNeDt04wO9FbDV
         tkDR3dTa87d8zQD2YTiQRezJgTIyq1Er434dkEO9ZvM9LgvwA/2eZMH7urqBpNunBIEj
         gS91aQnjDcSYNyHr8yPEz31ONCebxqfzuTrivjblYW9dojB3zTlHcSRMCSwZvk75w5IX
         sdEmtHB5n2gTMXb5fPtM97n4QU+XkPxlAebowlcpSOeMYu7DEpkLilhhRc/Y5SJLhUef
         rxdu9+psW92AWkNII+kXgHELJqScrdIRz1nVzOz7Ov0o6/yD4xYeiSTvuC2jOYh0Be+9
         D1oA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796576266; x=1797181066;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vydGtmm4uRy0sHrSYQFv9N2q5w3wD/WWTojCgbf7CoI=;
        b=rfi7MFXuCDCF32l7eIThp04icl18IKIUTu/FxkidRgSZNalwFaOnh/G1HCc8e/V0B6
         N4Vigk6fIdPJbooQByFGi/Dg6CzYcAhNC8Eizxxq1MN93VollrPWa/+mUVux9GKsTmHw
         w9jQaX1hUR50s8yYfaCe4iXY1FW1TAesAefEboldx6WQeOA4xDNVn4BHRtcbP8AJJHfe
         NGw2wuqBYm1sZV4uVDzJ3tOUuztFD60yFQY8cf4ZeofVAH2oG21yDBBEczFbDaWoR84r
         44rejx7K0W26UjldqeY0LC5/WhQvFas0ehps3XdiTwoJb3G6CuvxcacGy+O0iGW2H3Ns
         6fpw==
X-Forwarded-Encrypted: i=1; AL+hErEUVLEfr+d4aD6UtJXz4dz5k6tTlOZ89OVyd5OQjovne376bwX6bexUa0j9IxhGZvZwEL/zQ0Dull8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEptNVSkW62ZsW8oKVysXJ/eJQsT5nLIutDSo0eJ9XjPUrDJNc4
	YqtRIBuy6bT/8gKZpAJvPhRRn1h9xx3LII3/ryUYtiFrXLWJomEz3ZiCb83TOm6/HQ==
X-Gm-Gg: AZFdTZcea9aKL5KuyTlJjtmWet+w7AC7SfxqIAfhAbagt98b0ir5QFqzSKhh4xqpSuE
	EY7wvSH3BTdrI6+XIAjfISViDpp+XNJp8M3Qy+fimh13gyvtZ1d+cWRGM/x2AIFXEb3lP9SDA+1
	3tXWYWPlTM9N92wyyBdo93sHamG5LaKLZb88ZEJ4SC/uY6mDTG3bo7ibEKZNawZSN4use0DzLsE
	jx80K/Kpo4Wg/VW1eikTGyAhjwzpTkcWRj8JDF2c1mirjkgaY96YGOXPvpoFFDKrjopibN9S/eD
	ZucLYaZkuaArf8Kz/TpOVgGt+bF63qpIk1Ouc0UZb9mrvgaAMHaa8Pc5f3mT1p8QAi0sQgByezM
	FQPnbPz1QegmWvXkAkn3Wld/RpY3V8GvecQ73xR2BmQ+k+Y925IxGi5mm+xBfmZK9s5sPlyRFw2
	P0rFNYZavVqWGw9jjNdrDmcnlzOlvy4uRXOqZrerkhkyb3/Vv1M+GtwYC2O8CR2Pwrg7IIU+UYe
	5lQXvoyaTHyPrRYFj8V6vPMH0u63sk1JFJl9DMRe0TVq6+kaPpps4EdJf0yAgim/bNzEElm9uqK
	IXMti9EbSZLalEa4K/JqUw3JiToQRnHybkD6w4vuIdhxIN82tUrp0x5urNuezWSsSwVXsWBzcPE
	FeWMAmO+i3U6G0QY0Gt/QTpg+x6wNG3r+uJc4ybGNW8bignW0H77UJF2+gLHmkOHSlRhv/KAdvu
	L7fNTJLqNLQzl7gJjH+ul/xaogtGViJVYDNVkwf0mPjok9oMBOweWeb82VuMZ4YN2b4TWbd8Ojd
	R/NqTo8PPWqNlYDHaAhlGVLNFlLGSzrsuS5ex+LL7SbPBocRci95Aonia9ric88tXOXtTMRyMTd
	sEj1LaDN3Rn+D/nNsBPRcRSpIDo3g+ubp2Y8xPZac5A=
X-Received: by 2002:a05:6402:4501:b0:6b3:baae:fd29 with SMTP id 4fb4d7f45d1cf-6bcc1837ac9mr5136795a12.23.1796576266447;
        Sun, 06 Dec 2026 08:57:46 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbeb3572sm2475166a12.2.2026.12.06.08.57.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:57:45 -0800 (PST)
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
Subject: [PATCH net-next v6 1/3] xfrm: unclone the header before the offload path sets SKB_GSO_ESP
Date: Sun,  6 Dec 2026 17:57:40 +0100
Message-ID: <20261206165742.2696132-2-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206165742.2696132-1-julius@bairaktaris.de>
References: <20261206165742.2696132-1-julius@bairaktaris.de>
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

xfrm_output() ORs SKB_GSO_ESP into skb_shinfo(skb)->gso_type of a GSO
packet it hands to an ESP offload device, without making the shared
info its own first. A packet that reaches it header-cloned shares that
info with the clone: an xfrm interface advertises NETIF_F_GSO_SOFTWARE,
so a GSO packet routed into it is cloned by dev_queue_xmit_nit() for a
packet socket on the interface before xfrmi_xmit() passes it on to
xfrm_output(), and the clone queued on the socket then carries the ESP
flag of a header it does not have.

Unclone the header of a GSO packet first, as iptunnel_handle_offloads()
does before it changes gso_type. The write goes back to commit
d77e38e612a0 ("xfrm: Add an IPsec hardware offloading API").

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v6: new (Sashiko on v5 1/2).
 net/xfrm/xfrm_output.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/net/xfrm/xfrm_output.c b/net/xfrm/xfrm_output.c
index 60ffe9549c094..f4419ff8dda03 100644
--- a/net/xfrm/xfrm_output.c
+++ b/net/xfrm/xfrm_output.c
@@ -796,6 +796,13 @@ int xfrm_output(struct sock *sk, struct sk_buff *skb)
 	if (xfrm_dev_offload_ok(skb, x)) {
 		struct sec_path *sp;
 
+		/* SKB_GSO_ESP goes into the shared info */
+		if (skb_is_gso(skb)) {
+			err = skb_header_unclone(skb, GFP_ATOMIC);
+			if (err)
+				goto error;
+		}
+
 		sp = secpath_set(skb);
 		if (!sp) {
 			XFRM_INC_STATS(net, LINUX_MIB_XFRMOUTERROR);
-- 
2.53.0

