Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796928532;
	b=DPSpBWCzHg2vzdnHyVi53q8KvMbf/krj9hVZwW/i6iSVog0fWt0J0ISjAHnGi1990UIr
	 ryXqE7jVbPjTZNbrTmhyonJCFdYp3fHXmrBKPQY8wgKqx5g52QWKxEKIj9GxNqxo6VieP
	 5lEDaPM4lgd1+iP+YrDTRJ7TLC6VdddvqAq+HGQmWN9wI0/xZrYj0FB9AAR9MwVaLah9Z
	 toMvGyAlUb0k9qlm0pUKkYIRBC3EsjI1eeEPOdG348eWfYkofgjNSaOPeyxYV76kRM2VK
	 KzOXT1KazfJWkrWqurg2MQq8kAk7KHPuPvSa7VlqGFAQlzgfxHNIMip6zrwMBj8J+NQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796928532;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nGGmpOeD6RCeWBwASOGHn0031Di/XGoodae+MpCUJwk=;
	b=H94E2fbHhTiSEw3an71UaOSVoPaqe4mMzF3+fY5yYwTKfzC7kuLnnXDPYTMazZDUphuG
	 9H6BEMEasYmhBzO61vP5HeT6ycNthKqFoQbsJBJFuLnoJmXqB6rR0JsJYWTiqgS6FQfp3
	 DEdVLtUw53yYiUNUhsZ0ehjlCFZmupqo6XZJmqHLgdWNu78O2WprXBIPKqaTqgraCyrcB
	 BAOm+T9wPaY+2eyNM4ISOPdXJK2Pd10I1OY5hf4Z6KFzUA0Hj4lR1pbigjNKOT+HPCoQp
	 Mt0j5JW8Lss9DC1L+vQW3OTSwbvLsdDmGGSqyHBRQGbeW8B6uiCLngW8LhXG0/4juog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b="d/SUi7R9";
	arc=none smtp.remote-ip=209.85.214.227
Received: from mail-pl1-f227.google.com (mail-pl1-f227.google.com [209.85.214.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2072C606A32E
	for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 18:48:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2072C606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=d/SUi7R9
Received: by mail-pl1-f227.google.com with SMTP id d9443c01a7336-2f07a960666so288765ad.1
        for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 10:48:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1796928530; x=1797533330; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nGGmpOeD6RCeWBwASOGHn0031Di/XGoodae+MpCUJwk=;
        b=d/SUi7R9z/HBII129YWNjujs5dP4518QYNsDPVQxKVRrT2qqNdH/0/jFPZ0BkBsM8+
         ikRlXAebMlK1eBFMXQ+kqybwZt1zcT4TgxiC68nB3JkW0SXJy8B0nqtamhrLZ2yjSt1P
         Sijt3sMQ/7vz+/qCrjE0k+efwwcQzjaMsx9oBYSUVR37Rds8IY71IlZ9idwciWi431uA
         xWU975g7a2zJTTEY2cr8Ch36uauhy/52DsUx1l6sF4gR02isAfd3IOETr++zKkWSnrie
         ij6qpyCEzu4eVcJcybupU0e1UF6YsxcAjjCoEkyfuQvLk8FHxDfCuV6nrCNcZpKGUl/Y
         SZwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796928530; x=1797533330;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nGGmpOeD6RCeWBwASOGHn0031Di/XGoodae+MpCUJwk=;
        b=UJliSBsO5RGixPZQC+2Np5w3xg6IcWOasmvnjYH4WnjPzsjAKlVMDCW9EWQL7bj+QR
         7HOj/LFcxAvFtAeI4iI2lXWiV+7hO+KcI3tun3vkJbD5rwKV0Yhol0N7FjZY7Rkbi2VU
         fwMjj2XeVBxylVWhf2LK/OEFXpiXaR9Kv7zt9Z1We6f+EW5D5O1nX0fjXYiKKNZN0ILA
         DLVwxeQBTnbNFV0gyBbDWdVkYvv0ehcIwLw4jBRi9+zR8qZdKm+Wak+lnSKF/PzC/ENn
         VKRZxKHXT5I1Ep5qFWq4ntKJp+6IOs8YLbt80sze7M2TgKeu1eSylmzksKrmR/P1UaJr
         Cr7g==
X-Forwarded-Encrypted: i=1; AL+hErHkSDIVt+uWQ4t1vrLWwu8oY3n4lsWwwYIKDqpsyEReOterKJXRS26BAGybcz0Jd25N2tDbDWo9p34=@vger.kernel.org
X-Gm-Message-State: AB4q+uEAfoA5/FdHUwSanl3NQ+odbXOgtoBSpl1v5UFZPrP8LFNZ+dU8
	OshoIjRUy5ojtBEtopoiNwyUznSYw9dg+gt+aCxW385rF6npSgzs8fy+9zZjwM0WZSRe51WujPA
	yz1EV8pE9YeRIS8xQ7WVzZcZfWZgUNDdWnt55
X-Gm-Gg: AZFdTZeSdqQm9AL15r5+/zdredqcaevyRIs6sQz16npZtHa6PANz6aOQvCyhJnQF0j1
	I8k3dBVNmOJSMp5CFLryx1sU/GkSnLlpZqJH7RSs4AWRCaKANmKLE7gkpHw+VQREQ8XHQlCx3IW
	dQ0ycn4sUelt9AKLIxU6saaUkcT9FPkJYh0kZbj2QMRC+MTdV8yUimWD4bUJuvNxnpKpuQsZvCc
	SSBurUN1odlmFqMKMNAZTpqsD2TrpUM9x61MN5fuWGLn2Kr/w5hy5J2TrXU/M2hV2YAZeC2cbBI
	jbgHQXye06vvPSdonqDL0E1Im/gQ1uIJzhiWOkdY9t7Df+pzS+uoBFkPy7vqxs1csqtS0m1MYo2
	vQg+BZf3MfIiFUrR9gVMuH3wukrmocIb222k=
X-Received: by 2002:a17:90b:2e51:b0:3b1:2810:dfd6 with SMTP id 98e67ed59e1d1-3b86f513db2mr7089540a91.64.1796928530344;
        Thu, 10 Dec 2026 10:48:50 -0800 (PST)
Received: from c7-smtp-2026.dev.purestorage.com ([208.88.159.128])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b8b926f30bsm34285a91.3.2026.12.10.10.48.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 10:48:50 -0800 (PST)
X-Relaying-Domain: purestorage.com
Received: from dev-rjethwani.dev.purestorage.com (dev-rjethwani.dev.purestorage.com [IPv6:2620:125:9025:23::2ea])
	by c7-smtp-2026.dev.purestorage.com (Postfix) with ESMTP id 7A7B3400B7;
	Thu, 10 Dec 2026 11:48:49 -0700 (MST)
Received: by dev-rjethwani.dev.purestorage.com (Postfix, from userid 1557719937)
	id 77BC7DCE176; Thu, 10 Dec 2026 11:48:49 -0700 (MST)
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
	stable@vger.kernel.org,
	Aviad Yehezkel <aviadye@mellanox.com>,
	Ilya Lesokhin <ilyal@mellanox.com>,
	Boris Pismenny <borisp@mellanox.com>
Subject: [PATCH net v5 3/8] tls: device: don't let the NIC encrypt fallback output again
Date: Thu, 10 Dec 2026 11:46:52 -0700
Message-ID: <20261210184843.1791918-4-rjethwani@purestorage.com>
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

Software fallback leaves ciphertext on the offloaded socket. A driver
that checks only the socket can encrypt it again and expose plaintext.

Require skb_is_decrypted() in tls_is_skb_tx_device_offloaded(). This
depends on "tls: device: keep tls_sw_fallback() from encrypting its own
output" clearing the mark on fallback output. Bonding and cxgb4 also
use the helper for queue selection, so pure ACKs, pre-offload data and
fallback output take the normal TX path.

Sashiko raised the upper-device case during review; inspection of the
TX path confirmed it. On two mlx5 hosts (TLS 1.2 AES-GCM-128), the
macvlan reroute corrupted the echo before the fixes and passed with
the series. Other drivers were checked by inspection only.

Fixes: e8f69799810c ("net/tls: Add generic NIC offload infrastructure")
Cc: stable@vger.kernel.org
Signed-off-by: Rishikesh Jethwani <rjethwani@purestorage.com>
---
 Documentation/networking/tls-offload.rst | 4 ++++
 include/net/tls.h                        | 3 ++-
 net/tls/tls_device.c                     | 4 ++--
 3 files changed, 8 insertions(+), 3 deletions(-)

diff --git a/Documentation/networking/tls-offload.rst b/Documentation/networking/tls-offload.rst
index cf0e599c06a1..1c4becb6d3ea 100644
--- a/Documentation/networking/tls-offload.rst
+++ b/Documentation/networking/tls-offload.rst
@@ -138,6 +138,10 @@ through the driver and which belong to the offloaded socket will be after
 the expected sequence number and will have kernel record information.
 In particular, already encrypted data may have been queued to the socket
 before installing the connection state in the kernel.
+Such segments do not have ``skb->decrypted`` set, and
+``tls_is_skb_tx_device_offloaded()`` returns false for them, as it does for
+the output of the software fallback. Drivers must not apply TLS offload to
+them.
 
 RX
 --
diff --git a/include/net/tls.h b/include/net/tls.h
index 0b001b8ab1c3..9998b5582091 100644
--- a/include/net/tls.h
+++ b/include/net/tls.h
@@ -365,7 +365,8 @@ static inline bool tls_is_skb_tx_device_offloaded(const struct sk_buff *skb)
 
 	return sk && sk_fullsock(sk) &&
 	       (smp_load_acquire(&sk->sk_validate_xmit_skb) ==
-	       &tls_validate_xmit_skb);
+	       &tls_validate_xmit_skb) &&
+	       skb_is_decrypted(skb);
 #else
 	return false;
 #endif
diff --git a/net/tls/tls_device.c b/net/tls/tls_device.c
index fa7170cd4fd1..65478b5089cc 100644
--- a/net/tls/tls_device.c
+++ b/net/tls/tls_device.c
@@ -1198,8 +1198,8 @@ int tls_set_device_offload(struct sock *sk)
 	up_read(&device_offload_lock);
 
 	/* following this assignment tls_is_skb_tx_device_offloaded
-	 * will return true and the context might be accessed
-	 * by the netdev's xmit function.
+	 * will return true for skbs marked decrypted, and the context
+	 * might be accessed by the netdev's xmit function.
 	 */
 	smp_store_release(&sk->sk_validate_xmit_skb, tls_validate_xmit_skb);
 	dev_put(netdev);
-- 
2.50.1

