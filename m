Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796785399;
	b=QksknaUyIeeemeNgmaZ0+t6XNybQKl15w4aP7kdn7QRMzy3M/PnO1exYRCVQlIqBs6Cq
	 2wbMIi8gu7qylNWoMGywef9McgkC1l73NKiiFd/fmz8Y+HeVxLrEwQMRkF/0KJia4bUI5
	 Lq0FvBij1danJPXYTOw08/jIum3a33Hn95i0gLXC76BAOY8/ehksH3B+/3XB8gkmsZoAP
	 YvVsfTXxjm6Je2BDq6HE6zSh0lnGUjjfkBOD2joF75Bqa9NmBO1etK6osRLwFMdobTUca
	 lk6vGCmFc1mhza1OOhIdh2CSm8eXkkadAy7bwW9iAFwUSiy2XS+mBla86Sx9dbi1FUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796785399;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HFuSRAH1MMrFXLynunZIpqbigxsntcuQsWkdSD5B66I=;
	b=mtN9L5IMR4ugAo0InrMJvwpRYxUdbz6KKB20DZsUHiTonj672geBN04QJDKuGfQg+vJN
	 7eb2HzahXvJXkFncepEK91cAbCpyUNQi+Wb8DLU8AqHVNqIWQmNc6V6jIf9cjbP06V5rH
	 qTCDzVRYCfsDvjdtSo8z7GerTBJA7+ayGQZvTaEDxBdEsx0iykI7EAGsM+Bv5tRNvNAAw
	 CY7uaaERG8g9h9Qv+cQtIrm6ps08QOWTvpKrMJ8EXbheYlNcLHLw1tE6iiUeqitA6gwar
	 eQiyl2eMPUhYzDRBvE7SajF2l1AkCMGHy5lYGYEzUO2BzRXdFqVn7fiJKuHowBN2h7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=W8AppagT;
	arc=none smtp.remote-ip=74.125.82.226
Received: from mail-dy1-f226.google.com (mail-dy1-f226.google.com [74.125.82.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 426F9606A695
	for <linux-doc@vger.kernel.org>; Wed,  9 Dec 2026 03:03:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 426F9606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=W8AppagT
Received: by mail-dy1-f226.google.com with SMTP id 5a478bee46e88-3282db206d3so1024128eec.0
        for <linux-doc@vger.kernel.org>; Tue, 08 Dec 2026 19:03:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1796785398; x=1797390198; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HFuSRAH1MMrFXLynunZIpqbigxsntcuQsWkdSD5B66I=;
        b=W8AppagTLPkoPEGXvP/cQm7wl1YRKE/nmj80qPCBQ3qN27sCNvhAuWP60ipj5uRI9I
         z93nDt+ga9UZ1lPLq0eQ6EYhU/WiCb/arSs3VfrJla8aYwlojZLAwJNpAuAt7STAkej4
         IQzUbVDL0TV+UpiPC8DVsLeYmMrSv3CO0YF9oJ07YF3z2ZUYDqA5F6CdQQb5++cSEvmh
         0ij15q8N7q7ree3V6Kkrc9JjMWEeIGcyR71DWIwvKaGuKmdWMwa1fbyL59DhvXh0fda8
         eY7lmEhCw9j8f39GJU48dOfsajUGpUZdKTrKG/HAg4rGjmSpOrkc/Ajzfi2qxZEOwCds
         uzBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796785398; x=1797390198;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HFuSRAH1MMrFXLynunZIpqbigxsntcuQsWkdSD5B66I=;
        b=Z35He00RAR6+tYvHLIa7HQ3sQ0H2xXRZpybXcGv2DQXhlqCHRG5Sf9YRHpU5GVSWhG
         xe2j8FZyD5vDswmpjChPPLJgE1vx8T37/0GWhxu1bxg0PsR+MrWgu85LfAt7daLqTzQj
         ALBbumfUAvJxjhX19Y/wmO34L/osL8J0vAKka8zT+srAOI/wxHBbirCX2Gm0EJPtiHFd
         Tsk3c2i3n+3OkwO5BXlxXL12YfvJBCf6dKBpdE7JuUjqrZj3B4eTC/scu4TNfrYyPO0E
         DHvYXBk4ZoziORZhRGtO58TsB6xwv6A/jdsMKG8NqttWevKccN6CqjGh5NELBCRTLCog
         2ZcQ==
X-Forwarded-Encrypted: i=1; AL+hErFXuTd2tYUsUupd4B5706V7sZgR8v2ADkwN5nKgft3SqZ10DvBhsg1xj4KDWxeaMa8HgK2g7HlZOj4=@vger.kernel.org
X-Gm-Message-State: AB4q+uG/vwKpKC6N1w+fmJEMKUfHozmqCWq1STOvsvrTaRbrsVAgXUXg
	StKkHvdPISNgeSiRc58Za9JjE36rPeqrf7j/DNTuYeSilohRmCxWai5Ug1MzXeQnjCPLGmCg5UT
	+BMcmw8t7wjf7Htoa5Mbz0678o25KeryPLSQTg7vMtKHg1RjMoA/O
X-Gm-Gg: AZFdTZdYyFidouKqWz6TyhEXrnqsPRHjx3afSGDYREQmuy99sZsORa0d1gDWN1D5B3k
	bkGQLYMCbfxzCZn6mE02bexF11HShdCNpOso5KdHVOZbkEDtJemRPkJepEx86/rJvxeWZuFpk1/
	7JCrRzBu4OzsOVmpoYpu8yEOL+Qu91Z7kqHlm1ydpYEaQVC0qGxawWL8bPFvI0mAwYw1co+/9Fu
	aJb2dTiuTlE50Hk68K+LEqcK6gzO1XpUrFsjqM/iK1H0O3IktUiKSIvf24RY5SOHW13FsUSBPjq
	ikgfsW9Opv/VjiYScUZ/PegDH7xyacDLrCX1fBQNlk0KJjS+Juocv0iI7cDO2w1apoutll/ynPI
	jzlWROkkInVQmnIhwHpQ=
X-Received: by 2002:a05:693c:2201:10b0:386:8bd2:da2c with SMTP id 5a478bee46e88-389bc2086f8mr1306432eec.2.1796785398234;
        Tue, 08 Dec 2026 19:03:18 -0800 (PST)
Received: from c7-smtp-2026.dev.purestorage.com ([2620:125:9017:12:36:3:6:0])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-389beea5731sm148667eec.19.2026.12.08.19.03.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 19:03:18 -0800 (PST)
X-Relaying-Domain: purestorage.com
Received: from dev-rjethwani.dev.purestorage.com (dev-rjethwani.dev.purestorage.com [IPv6:2620:125:9025:23::2ea])
	by c7-smtp-2026.dev.purestorage.com (Postfix) with ESMTP id 95ED540117;
	Tue,  8 Dec 2026 20:03:17 -0700 (MST)
Received: by dev-rjethwani.dev.purestorage.com (Postfix, from userid 1557719937)
	id 93211DCE148; Tue,  8 Dec 2026 20:03:17 -0700 (MST)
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
	Rishikesh Jethwani <rjethwani@purestorage.com>
Subject: [PATCH net v4 3/7] tls: device: remove the dead start marker bypass in TX fallback
Date: Tue,  8 Dec 2026 20:01:13 -0700
Message-ID: <20261209030310.1207320-4-rjethwani@purestorage.com>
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

Pre-offload skbs now bypass tls_sw_fallback() before record lookup,
and TCP does not merge them with marked data across the start marker.
Remove the unreachable bypass and its special case in fill_sg_in(),
and warn if a negative sync_size, which only the start marker can
produce, is ever seen again.

Keep the marker itself: record lookup and ACK cleanup still count it.
No functional change.

Signed-off-by: Rishikesh Jethwani <rjethwani@purestorage.com>
---
 net/tls/tls_device_fallback.c | 28 +++++++++++++---------------
 1 file changed, 13 insertions(+), 15 deletions(-)

diff --git a/net/tls/tls_device_fallback.c b/net/tls/tls_device_fallback.c
index 42afbe7e60b5..c46851372258 100644
--- a/net/tls/tls_device_fallback.c
+++ b/net/tls/tls_device_fallback.c
@@ -231,14 +231,6 @@ static int fill_sg_in(struct scatterlist *sg_in,
 	spin_lock_irqsave(&ctx->lock, flags);
 	record = tls_get_record(ctx, tcp_seq, rcd_sn);
 	if (!record) {
-		spin_unlock_irqrestore(&ctx->lock, flags);
-		return -EINVAL;
-	}
-
-	*sync_size = tcp_seq - tls_record_start_seq(record);
-	if (*sync_size < 0) {
-		int is_start_marker = tls_record_is_start_marker(record);
-
 		spin_unlock_irqrestore(&ctx->lock, flags);
 		/* This should only occur if the relevant record was
 		 * already acked. In that case it should be ok
@@ -250,8 +242,17 @@ static int fill_sg_in(struct scatterlist *sg_in,
 		 * on TCP to retransmit a packet that doesn't contain
 		 * already acked payload.
 		 */
-		if (!is_start_marker)
-			*sync_size = 0;
+		return -EINVAL;
+	}
+
+	*sync_size = tcp_seq - tls_record_start_seq(record);
+	if (*sync_size < 0) {
+		spin_unlock_irqrestore(&ctx->lock, flags);
+		/* Records are contiguous, so only the start marker can
+		 * begin after tcp_seq, and data from before it never
+		 * reaches fill_sg_in().
+		 */
+		DEBUG_NET_WARN_ON_ONCE(1);
 		return -EINVAL;
 	}
 
@@ -394,12 +395,9 @@ static struct sk_buff *tls_sw_fallback(struct sock *sk, struct sk_buff *skb)
 	sg_init_table(sg_in, sg_in_max_elements);
 	sg_init_table(sg_out, ARRAY_SIZE(sg_out));
 
-	if (fill_sg_in(sg_in, skb, ctx, &rcd_sn, &sync_size, &resync_sgs)) {
-		/* bypass packets before kernel TLS socket option was set */
-		if (sync_size < 0 && payload_len <= -sync_size)
-			nskb = skb_get(skb);
+	/* Drop the skb on record lookup or sg setup failure */
+	if (fill_sg_in(sg_in, skb, ctx, &rcd_sn, &sync_size, &resync_sgs))
 		goto put_sg;
-	}
 
 	nskb = tls_enc_skb(tls_ctx, sg_out, sg_in, skb, sync_size, rcd_sn);
 
-- 
2.50.1

