Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796785396;
	b=0Dav2s/yICvm8Y1XcwLq2+NxuQqRZEgq8uQDRDEydqeF6ESwESdauM8QwZszQ6CMWXcI
	 GVT7g20YpD2sPZ48qqTwCuU/nACMNfxFnwQQ9VyrK99C0a8LzNl5pwFr4b18hFy95JpIS
	 GDOwymLkiR8be65Iw7PCkKeciNBOrxr1/oPtnPUPTlJkIIWKBdg2xSV6egaNMOcE4EY9s
	 kXPBxX1r9a9+pumdDaaVKLjy99HavOyUPfJR/gToS0zarq3G/71vg1RJSqx6OqquhZUBn
	 JVTkrti+UZwhr9tNh7dYWOmlGNLySWlKgr+b69A8ls3Jy4IkSSUH0RUcvIBZwBftLKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796785396;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=a4QcpBdCr5GSxLatZUPrH7560U3uQjstH7tENVD6kr8=;
	b=KR0lZOblsFkWjEX8hSQ7uondHRtxCdYRaS04vZC4u9NleGw6T6Ob+tElll24KCPgB8YW
	 mH3SL2ldL4TLTgNHyW24gH+1Q3KwIbwPLxxbSgN6LVa8q8DIRuEmDc/squByLS+UQ2b7k
	 C4Iax9UyhZNEpC4qKeL/2C7lQLb19Lh7EuNnnhmK49WMiHMWY5hg9q+vhNodG2tO9u9Tz
	 qUkkM/cscddy9RALn/4UQjOzBzn2+pz5Frg0xoPyMPOjRHPU5CiGkdTZ8X/7YPcKeQAuA
	 lH2CDCFsK/63kJY//7FEl+q16Xl92eU/hF9X8lveTANQg60SsMg2YBXjyr2vuqXKwnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b="bs/ntd0M";
	arc=none smtp.remote-ip=209.85.216.99
Received: from mail-pj1-f99.google.com (mail-pj1-f99.google.com [209.85.216.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80BD7606A330
	for <linux-doc@vger.kernel.org>; Wed,  9 Dec 2026 03:03:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80BD7606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=bs/ntd0M
Received: by mail-pj1-f99.google.com with SMTP id 98e67ed59e1d1-3b413997581so312195a91.2
        for <linux-doc@vger.kernel.org>; Tue, 08 Dec 2026 19:03:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1796785396; x=1797390196; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a4QcpBdCr5GSxLatZUPrH7560U3uQjstH7tENVD6kr8=;
        b=bs/ntd0MK6IVOR8ZjkcaCpJkQll8mFv0ZAVasmlbXKIBsO4WVVC9RLZ9PZfEm5o3U1
         KJGwIKsgVyrs2GvzZckpmx9QtnjB2YWcvF89Vi+wo1BXCoxRVRr1YkN0GdEZypaqBawE
         1Jh59+G63L0zDf64H9alWZzjPvHZ2iw/q54/xiol0lHlqHZpKUdVf0MMRf5+Ulr39qfN
         yBhDlsMxSkTy6yZ1Jo3+O1OPMeiHZAyGG4fvLIG6zttbqoH1JgtN/AwjBg4u43oyroUX
         AlddZnmUVbHsC7lZUAjlhIUUAn4MDErQxuICeKxS/oRoi8UeOudr9MNLV5KwSEweYIAp
         pnRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796785396; x=1797390196;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=a4QcpBdCr5GSxLatZUPrH7560U3uQjstH7tENVD6kr8=;
        b=cR1tD9MsejqTv3Souevb6KTPwXko6cJg/mqjXT8un9It5E8r43EFIJL/ZGbb3D6UYI
         dobFrv9SgGgB2wxbYpARTGXuEGs4gdQpYvq1wjOfqmWnSlysU/dIYQSNshZYkp1NtbGi
         BQjqGHGgde89HnpPBAmigrN5FCH3X9LIetyE1TDJLUMTh22aB9B1yMqppzMSDyPkwZun
         yC7K9+jHDE7611be5sTUeQ7t/l78Z0cJl9o+65qaojJL4rzONpt4P5J//kCCzLruFKp8
         XkvqC5fV2a8kU9PDLoCkkWJcnq8Q7V6MIxq6rbjmRezLxJZRCej2na6l+G5F8mQnGDQh
         Ro7g==
X-Forwarded-Encrypted: i=1; AL+hErFdHwZE6Bv/tupEMG0A0Gkt38Cys07gbzs5+/CX4bdXWcOSqX4MBTD7xyGMcm+bS6d0tAabd30Kyas=@vger.kernel.org
X-Gm-Message-State: AB4q+uFGwXSR2oRB/m38Z5axxTLgll9vzlnpgWxVzIX/wd3JXxrMTqtk
	6G36ZJL9Aej+mn0BIaCzSvaCoYLhqHDQXyqb+R1Cqim1Z2V3n/qs+/yDHDjG3KtAzESQVYuALY2
	0uFsDCwb7F1H7tddvnA07mAYhPAbilj55LfRH33gLQFE1EXsSx3d0
X-Gm-Gg: AZFdTZcDrbmzNOqe6HLVU+7Z6p3dUjSLcdZPDWubX/Zl6Eyw2uggQPGWdCImXZt33EK
	/zHoHqNYUNlTVb+mY0497wWiEqOLUfBfYzDe5DvKKiuJqNjkz8AsBOm1MaJZo005Jk0rT35yKPQ
	3KgQrrCRC/+zI57TlILToO9KpWlEWoLtF9fMwnVn0TY/JAit1o3kTW6ymbCiANf2g5njeqddJAP
	r3VsEmLQaCGISXRU6xDDfn0StFGZZzXCVUuGltNXk8WIH4CrAlZV9RnYMlzSeGNSGcyU0+fspUk
	Hh5dV+wZv+5IfWPOgdVmUDENqHZCok524GAGi7pEoLQy6/pBkBG/PzcvlVfFJQs3Br+AbVjQ4mB
	20DgaWdDGc86l9l+mEJtI
X-Received: by 2002:a17:90a:d88c:b0:3b1:3e7a:6d8e with SMTP id 98e67ed59e1d1-3b86f370f77mr1714731a91.10.1796785395872;
        Tue, 08 Dec 2026 19:03:15 -0800 (PST)
Received: from c7-smtp-2026.dev.purestorage.com ([2620:125:9017:12:36:3:6:0])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b84bddd45asm2643782a91.8.2026.12.08.19.03.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 19:03:15 -0800 (PST)
X-Relaying-Domain: purestorage.com
Received: from dev-rjethwani.dev.purestorage.com (dev-rjethwani.dev.purestorage.com [IPv6:2620:125:9025:23::2ea])
	by c7-smtp-2026.dev.purestorage.com (Postfix) with ESMTP id 3EE9A40117;
	Tue,  8 Dec 2026 20:03:15 -0700 (MST)
Received: by dev-rjethwani.dev.purestorage.com (Postfix, from userid 1557719937)
	id 3BCB2DCE148; Tue,  8 Dec 2026 20:03:15 -0700 (MST)
From: Rishikesh Jethwani <rjethwani@purestorage.com>
To: netdev@vger.kernel.org
Cc: Jakub Kicinski <kuba@kernel.org>,
	Sabrina Dubroca <sd@queasysnail.net>,
	John Fastabend <john.fastabend@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Willem de Bruijn <willemb@google.com>,
	Tariq Toukan <tariqt@nvidia.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Joe Damato <joe@dama.to>,
	Alice Mikityanska <alice.kernel@fastmail.im>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-kselftest@vger.kernel.org,
	linux-doc@vger.kernel.org,
	Rishikesh Jethwani <rjethwani@purestorage.com>,
	stable@vger.kernel.org
Subject: [PATCH net v4 1/7] tls: device: keep tls_sw_fallback() from encrypting its own output
Date: Tue,  8 Dec 2026 20:01:11 -0700
Message-ID: <20261209030310.1207320-2-rjethwani@purestorage.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261209030310.1207320-1-rjethwani@purestorage.com>
References: <20261209030310.1207320-1-rjethwani@purestorage.com>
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

After the TLS device goes down, tls_validate_xmit_skb_sw() runs
tls_sw_fallback() at both the bond and its slave. The second pass
encrypts ciphertext with the same keystream and can expose plaintext.

Make tls_sw_fallback() pass unmarked skbs through unchanged, and clear
skb->decrypted on its output. Backport commit 7a4b2f431908 ("net: don't
fragment decrypted skbs") first: otherwise fragments of offload
plaintext can also arrive unmarked.

Found by manual inspection. On two mlx5 hosts with TLS 1.2 AES-GCM-128,
both the idle and in-flight bond bounce tests returned a mismatched
echo without the fix and passed with it.

Fixes: c55dcdd435aa ("net/tls: Fix use-after-free after the TLS device goes down and up")
Cc: <stable@vger.kernel.org> # 5.10.x: 7a4b2f431908: net: don't fragment decrypted skbs
Cc: <stable@vger.kernel.org> # 5.10.x: fc6d80eb5044: tcp: prevent collapsing skbs across boundary in rtx queue
Signed-off-by: Rishikesh Jethwani <rjethwani@purestorage.com>
---
 net/tls/tls_device_fallback.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/net/tls/tls_device_fallback.c b/net/tls/tls_device_fallback.c
index b547027cc879..42afbe7e60b5 100644
--- a/net/tls/tls_device_fallback.c
+++ b/net/tls/tls_device_fallback.c
@@ -192,6 +192,9 @@ static void complete_skb(struct sk_buff *nskb, struct sk_buff *skb, int headln)
 	skb->destructor = NULL;
 	skb->sk = NULL;
 
+	/* Ciphertext now: don't encrypt it again */
+	nskb->decrypted = 0;
+
 	update_chksum(nskb, headln);
 
 	/* sock_efree means skb must gone through skb_orphan_partial() */
@@ -371,6 +374,10 @@ static struct sk_buff *tls_sw_fallback(struct sock *sk, struct sk_buff *skb)
 	s32 sync_size = 0;
 	u64 rcd_sn;
 
+	/* Pre-offload data or tls_sw_fallback() output */
+	if (!skb_is_decrypted(skb))
+		return skb;
+
 	/* worst case is:
 	 * MAX_SKB_FRAGS in tls_record_info
 	 * MAX_SKB_FRAGS + 1 in SKB head and frags.
-- 
2.50.1

