Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796928529;
	b=QWWpr9JqItI2uZ+T9xX8qV7H8h4ejWaUAzPM/yejXowxgK+PeSGuUzPIvRyy7bTnBJkU
	 F8/uX1qCNKOHjeWmVAMOKA8xlo/6xL4DidG7kFTJNfh6nVZxcKlGQf+A6nbsfqPWU5Ja2
	 IubkEyjRLdn5RzTeGIxx88XbWXUKyqA2Be3QWFk+qq7xv1+0e0psfmq4qRdJC/LKzsyeL
	 ykf0p5+t+rO6ZHdJypxIwgfN2wGcD1Mdia0dIS0AZf0dCqGC4K3aIONWQcUcU76jgjxI0
	 z4Saq+t3NupJbuODVSepT+Q5ki+yLdC8envGBf8OnR+dWdtZGMhtBiwuZeztDJJbXhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796928529;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sZQOZmz2P80XDIi9naSQa3sQuEJZr7dF06Eh1Zh6VZY=;
	b=BthliFuFhswwsNJDTTIzIk3e7ThRJEjNaDhyokdl8P3vNPUrnlxGIAserPrWoOd94uAw
	 AoTR/S/KTUXlEXdAwiuH4jp+Ukxk37NMTWEYknrIaQ2d5BE88dPSypDbzv8b+px1WF0hk
	 K6+8gqym+rWXiJI/NzYDUDtxthGdlKeYNstyKJyxk9HM3c23cEB81C2tzC7wXGqD+F5Mx
	 kCCWfVpzwC8Td6MJZdQRXadyDKdBBeXausY4LI4zLnDzMLI0ai1EFr3spk92q7U4b6zHa
	 5f66hkIg+wPuRbV+RNQmLcS2SM7EcUmuq9y8i5QDXkkAk05kMAIZiS4Q3FS0Zy7OiVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=Iqoxj4MP;
	arc=none smtp.remote-ip=209.85.216.97
Received: from mail-pj1-f97.google.com (mail-pj1-f97.google.com [209.85.216.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9277E606A331
	for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 18:48:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9277E606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=Iqoxj4MP
Received: by mail-pj1-f97.google.com with SMTP id 98e67ed59e1d1-3b43d30822fso48336a91.3
        for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 10:48:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1796928529; x=1797533329; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sZQOZmz2P80XDIi9naSQa3sQuEJZr7dF06Eh1Zh6VZY=;
        b=Iqoxj4MPVmcOHALzxConDqA+6MebBGt/PhilpJjyUBUQ7Tmv4uZYdOofPvc0SXO7Pj
         oVz0UKPJUAxh5afodCbLFUVaHnzKuj7ieOfxqpvqJ4zXGlA6GEJVqKsp4nq/d1T2EQ5b
         gnDOBlmbfG7jW7/irvx0tL57C/t0yop1Kj+KRnAuuKGcvYaVaTi0jmZHq9H3rSrQrdOl
         cmT4Ic+tmCeWKXqVnlfc417uQpEk6020ludCu8OcOZpVKe0CMCK+J2gODl9fgE2EKlUq
         cjEyVctROytqWO6PYohlV1FVFo+moJQSIyXWCBoxcLoxvwDtzljUhGMTUzBYAJthxQQW
         5o5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796928529; x=1797533329;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sZQOZmz2P80XDIi9naSQa3sQuEJZr7dF06Eh1Zh6VZY=;
        b=Hhgm8uiz8K+Z2OvZqQJfc3kjQgprVbTfUCZlNEWXuEB/2tfBAYa9pQFzqgbYJSXeM+
         xjHBEzblhWTTsGJ1elfn0GFSwq1FGwiXCPAU/+d1bTwJJ10dVPCIlQLuZ45PXA9p2j8G
         zGaJbcnikS2q7PgU/Nt7ocu5hpaDoufI1Y+takGAe+UmpOjQ5Yo9eyGdtq5S+lRO8ZRa
         k83cp0O6IslE4YDLdC5c6AmxO+WV2cx0TH0VhP1eIBSDdRs6FvcusP6T0SS1H87YSZdZ
         a6VoK6HMCJbV4CMtTKv9Tj2dMGRNtklyXqlrYT9FQov6+2v0KuFsN2pgYCLt0npykeT0
         zpbA==
X-Forwarded-Encrypted: i=1; AL+hErHTFnaIsfKjsAaEs0SqJUnaxGkhsrDAj9rWlDI0gn3MD7XrmQqiaonXVqaMyWpGIrFtrCUmEOaExJk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHz3bYJfXxZiU/0AC8M2TGqN59O18TZxb8NQyFS4be+7X4zBpA8
	pnEjT0NEnlFyfOiKkfKeGW9WoOFQsYAtmquJuTV1H05wYxWcSE2iba8UL8Nwh1BYnLYRWegSuW/
	kQnz6WRbuZ0l3gs7Q/g3klLSnfLSiHzHpHTG9mRdq6xOMJoKlLQql
X-Gm-Gg: AZFdTZfcDOJ0DlqYABxQQMwE53sOT6lTXXPl14XCKby7ck6HREHtLduv+R4M8Vnhm9v
	Qk9g6uwE8EbwQAe7nE5lLdl2eYibIMAP9B4v/h2ExMfdoh0CDOa6iKzscJ7Ga5vMn20Xstlsf9L
	n0MwFjpaKSnpajsUmn8wQnNduPtAh2+45AVN5kTMd4rjeKc3nnoXAx08KMKsGInKEMy2BPtZHBq
	mUC3FrFGY52Dit3YjoRIkIn3HRBRp3ofsawDuTCGj84Vt59VOG+qlQvQh+977HtxA1rL3gQZGdo
	dV/RSWUUmpanI9hnvq1EBw6fa/o0pATLICE3gOBHOiJFPIvMirt0nPlRkRdqZm29jjj0lwTuBCV
	7JAeg2vFDSQTPVDOw8t0=
X-Received: by 2002:a17:90b:53c7:b0:3ae:6fda:78b1 with SMTP id 98e67ed59e1d1-3b86f72739fmr6573664a91.43.1796928528959;
        Thu, 10 Dec 2026 10:48:48 -0800 (PST)
Received: from c7-smtp-2026.dev.purestorage.com ([2620:125:9017:12:36:3:6:0])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b8b9630c51sm62483a91.2.2026.12.10.10.48.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 10:48:48 -0800 (PST)
X-Relaying-Domain: purestorage.com
Received: from dev-rjethwani.dev.purestorage.com (dev-rjethwani.dev.purestorage.com [IPv6:2620:125:9025:23::2ea])
	by c7-smtp-2026.dev.purestorage.com (Postfix) with ESMTP id 5430D400B7;
	Thu, 10 Dec 2026 11:48:48 -0700 (MST)
Received: by dev-rjethwani.dev.purestorage.com (Postfix, from userid 1557719937)
	id 514D1DCE176; Thu, 10 Dec 2026 11:48:48 -0700 (MST)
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
Subject: [PATCH net v5 2/8] tls: device: keep tls_sw_fallback() from encrypting its own output
Date: Thu, 10 Dec 2026 11:46:51 -0700
Message-ID: <20261210184843.1791918-3-rjethwani@purestorage.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261210184843.1791918-1-rjethwani@purestorage.com>
References: <20261210184843.1791918-1-rjethwani@purestorage.com>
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

When a TLS device goes down, both the bond and its slave can run
software fallback on the same skb. Encrypting it twice can expose
plaintext. Pass unmarked skbs through and clear skb->decrypted on
fallback output.

Backport "tcp: don't add TLS offload data to an unmarked skb" and
commit 7a4b2f431908 ("net: don't fragment decrypted skbs") first. Both
are needed to keep offload plaintext marked.

Found by inspection. On two mlx5 hosts (TLS 1.2 AES-GCM-128), the
idle bond bounce corrupted the echo and the in-flight bounce returned
EBADMSG. Both tests passed with the series.

Fixes: c55dcdd435aa ("net/tls: Fix use-after-free after the TLS device goes down and up")
Cc: <stable@vger.kernel.org> # 5.10.x: 7a4b2f431908: net: don't fragment decrypted skbs
Cc: <stable@vger.kernel.org> # 5.10.x: fc6d80eb5044: tcp: prevent collapsing skbs across boundary in rtx queue
Signed-off-by: Rishikesh Jethwani <rjethwani@purestorage.com>
---
 net/tls/tls_device_fallback.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/net/tls/tls_device_fallback.c b/net/tls/tls_device_fallback.c
index b547027cc879..80732be9a6ba 100644
--- a/net/tls/tls_device_fallback.c
+++ b/net/tls/tls_device_fallback.c
@@ -192,6 +192,8 @@ static void complete_skb(struct sk_buff *nskb, struct sk_buff *skb, int headln)
 	skb->destructor = NULL;
 	skb->sk = NULL;
 
+	nskb->decrypted = 0;
+
 	update_chksum(nskb, headln);
 
 	/* sock_efree means skb must gone through skb_orphan_partial() */
@@ -371,6 +373,10 @@ static struct sk_buff *tls_sw_fallback(struct sock *sk, struct sk_buff *skb)
 	s32 sync_size = 0;
 	u64 rcd_sn;
 
+	/* Pre-offload data and fallback ciphertext need no encryption. */
+	if (!skb_is_decrypted(skb))
+		return skb;
+
 	/* worst case is:
 	 * MAX_SKB_FRAGS in tls_record_info
 	 * MAX_SKB_FRAGS + 1 in SKB head and frags.
-- 
2.50.1

