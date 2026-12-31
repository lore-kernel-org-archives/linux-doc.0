Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798754831;
	b=n2WoiOnLHEgxH99/shxLRnmgBm/qT9vo6bSo+0QgQGXqBaIcaeMM3Nv+cKYlb/7mr8ei
	 jxNHshPHWDOFwv/YxJTlc10+M1w6ZaIYaaiIKAcnksfHQTOR/macNfvm0aj+xQjWuqOAE
	 VEtNXneDkmJUrw7YaeBNJE3GgQkVfhtKaQ/hGZXHra1hJ07FQyxyFummCgSkFvIaLN4d1
	 3+dmSxUid5FC3grrKujrge32ddd1Tjj+AU9wvUocLQ45b6zLBYE80YzXUxXgYRQ/riZwO
	 FXq8/4rA2SG4afG3ayu6v8/UlLglGQAs7Ws1efptdZKHtiil9/3jQ9wkmKe8hpltfCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798754831;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UgGeediPtsDpq13Eg6BKYOz8UP9iIvkmIuylimcVdgM=;
	b=PRYxMS6rrg0XzE82nswZfeb55jSoxidhfefAjZwWJs8e5FsXblUgfeKYhMMv/vrv9dSH
	 dTjq1tZM6d047ckYcJXdttpwAmcWHfvJj/hWqm8r3sBc1ugFHEfGujySFwga91I+Xcv98
	 Ib6L/5T1CRsFHCiRZQQf0vfAlpg5y5etXzaPCTVIo9R5lwWMHPDLGgc6SKwgeeHaAhBT0
	 dq4oigz4GlfDYdU5KvsVlnCLrHOvAiawxBxzqXRIldWKVxz/TtydI9dcquIA6kyBK05dI
	 Aw2GZRbjCIXYzItQpqsYq5xD0CYh+plQmawv/OOfG94gwD6FYbWu/pBQhTvPlONrmBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=KCK206s2;
	arc=none smtp.remote-ip=209.85.210.225
Received: from mail-pf1-f225.google.com (mail-pf1-f225.google.com [209.85.210.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9CB7606A685
	for <linux-doc@vger.kernel.org>; Thu, 31 Dec 2026 22:07:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9CB7606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=KCK206s2
Received: by mail-pf1-f225.google.com with SMTP id d2e1a72fcca58-8f2f4266d5dso686274b3a.2
        for <linux-doc@vger.kernel.org>; Thu, 31 Dec 2026 14:07:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1798754830; x=1799359630; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UgGeediPtsDpq13Eg6BKYOz8UP9iIvkmIuylimcVdgM=;
        b=KCK206s2YtLsaKqt8wr2w6CJyQn4n+/PWyYuFlMEJXBzsHgnnr50rbDE+B7nzQT9cv
         eNU8NuzgZxa9zkOyZVsQikmukuXlgMQqqW9moJnTgGJuqmBzFHqmi8qW09MNojpelwtk
         h8ZGz1HpZNtqNJ1pqH2lExPRODyLW4QTc5/05VZFrWhEOqrds3NERDP3ezWIn+7+vWqm
         UMx4P2GomgQiOtyZR6mEpQhoZeQAfB4xzA6Dzq4GuEcXlPxFNC8TP8OLncB6ou48EbbB
         vkgav5g/En14f+9XvZMUSXCyry2tAxvHF70c81sQL+mH/Ne9nwXWVqqiykxfgU2gkV3s
         Yl4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798754830; x=1799359630;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UgGeediPtsDpq13Eg6BKYOz8UP9iIvkmIuylimcVdgM=;
        b=mM/WUAfpV3pBsrjnrDXnDj5Zp5PaCGGbiTtfWtaI2SEpF0QIdChmymPoobws0sR5Ln
         1EGhqRuzONGelTo+a/dVgrkfrZ/E9ISH8dpfq5qWhJDPTOYSgxwFjIylAmZd7Cu1gJnl
         /Bt97MCwy7ANtk5QU8RZc26opWEaZ1qHW7RYEpqyvw00cHHVR1znMaYcomqP03sXQdHf
         P3Y81wKE6x1dEvRwHwNp9ju0w2AQdobk/2RY9/oZfd/a03eyvlPuPjoWAjiRt0xOJZr8
         jf50GHDTI5kX/96napw/MzFJ/CQOHj0cdVYvi5cJw8SRPzpyoxSNwczoQoyupzxVR/Na
         7Cqg==
X-Forwarded-Encrypted: i=1; AL+hErHWTkDBqiBP1bgV7gYUjVu6mHKn5jdaN+6IIjkY2t6Qe6fWdG/gajLOOOy2pxc8NdQwfIbn//rN34U=@vger.kernel.org
X-Gm-Message-State: AB4q+uGdygduapKSStuB/mHs5RzG1YZb1kEl0Rq4y7KmcL9eGoc60roo
	u73O+ZOi0XcF1Kd3hp9WGhY/aV4wBYLNo6fg9mZXrKB0J1W+U6Rt30xdc2Fanb1Mvcll7WQCtUA
	FJEsHojjTKQ02sgDEf0r0GL96zzazgJJE6WRg
X-Gm-Gg: AZFdTZdjgXNR4w0e+fuFof9a3PhRCxMWi8VcKYaNdEe+2FwXtHNvRQm/sOA6s/DLb97
	gzXVwrmxTpQbykhONT6brfaNX8dCfPcF95nftrOjUOK/kqppdnixSPnmmJq6CIhjyGy+sVioADI
	FvYTFZBE9v6zcQtbmpDOEObuj8yibb7RUtRYU2toYfDVmCVhFc/bSDSLNmrRCd9TR0RgeFttq8C
	V9t+YEZ0p76M/qhMDBcj1MGVGbhTe/nu7ckfeb1jc4CiStjxEciEQoI3cw/vKEzocFFPkYRO25v
	xp3fsK65ZCw5TOmtsEaPnQm+4jLx8fKY6YMQVw3K08zFkyqsP1JByYTfxlLMcGBWHomQJWuh0rw
	GyTxBsF0fyZkPNQyGox3sOlJXd4vktJOOH88yZAX9sVIBDQ==
X-Received: by 2002:a17:90a:a90:b0:3bb:8c65:c308 with SMTP id 98e67ed59e1d1-3bbbb48b123mr19635946a91.22.1798754830148;
        Thu, 31 Dec 2026 14:07:10 -0800 (PST)
Received: from c7-smtp-2026.dev.purestorage.com ([208.88.159.128])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b9c6c8b43fsm13509759a91.0.2026.12.31.14.07.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 14:07:10 -0800 (PST)
X-Relaying-Domain: purestorage.com
Received: from dev-rjethwani.dev.purestorage.com (dev-rjethwani.dev.purestorage.com [IPv6:2620:125:9025:23::2ea])
	by c7-smtp-2026.dev.purestorage.com (Postfix) with ESMTP id CA29440125;
	Thu, 31 Dec 2026 15:07:08 -0700 (MST)
Received: by dev-rjethwani.dev.purestorage.com (Postfix, from userid 1557719937)
	id C7612DC08EA; Thu, 31 Dec 2026 15:07:08 -0700 (MST)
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
	Chris Mason <mason@kernel.org>,
	Neal Cardwell <ncardwell@google.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Boris Pismenny <borisp@mellanox.com>,
	Aviad Yehezkel <aviadye@mellanox.com>,
	Ilya Lesokhin <ilyal@mellanox.com>
Subject: [PATCH net v6 01/10] tcp: stop plaintext writers once TLS device offload owns TX
Date: Thu, 31 Dec 2026 15:03:38 -0700
Message-ID: <20261231220634.2990932-2-rjethwani@purestorage.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261231220634.2990932-1-rjethwani@purestorage.com>
References: <20261231220634.2990932-1-rjethwani@purestorage.com>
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

A plaintext send() can select TCP before TLS_TX replaces sk_prot but
acquire the socket lock afterward. A writer already in TCP can also
drop the lock while waiting for memory and resume after TLS_TX.

Either writer can queue an unmarked skb past the write-queue fence.
TCP can append TLS data to it and send that data unencrypted. Starting
a new skb is not enough: tls_push_record() fixes end_seq before queuing
the record, even if the push sleeps or returns a partial write. An
intervening write shifts the tail past end_seq, where fallback can
mistake plaintext for the next record's header and nonce and send it
unchanged.

Check for device TX in tcp_sendmsg_locked() before the copy loop and
after each memory wait. Reject writers without MSG_SENDPAGE_DECRYPTED,
including sockmap redirects. Return the bytes already queued, or -EBUSY
if none. PSP sets sk_validate_xmit_skb without using the flag, so exempt
PSP sockets. The second check runs only after a memory wait. Software
kTLS TX doesn't set sk_validate_xmit_skb, so a send() racing TLS_TX
there still completes in full.

Backport commit f9114ce75b59 ("net/tls: don't use the TX software
fallback for RX-only sockets") first so RX-only offload does not block
plaintext or software kTLS TX after device-down.

Chris Mason's review bots reproduced the unmarked-skb race with veth
advertising TLS offload. On two mlx5 hosts (TLS 1.2 AES-GCM-128), the
TLS_TX race selftest failed in 5 of 5 executions without the TCP fix
and passed all 25 runs with the series.

Fixes: e8f69799810c ("net/tls: Add generic NIC offload infrastructure")
Cc: stable@vger.kernel.org # needs commit f9114ce75b59 ("net/tls: don't use the TX software fallback for RX-only sockets")
Reported-by: Chris Mason <mason@kernel.org>
Closes: https://lore.kernel.org/netdev/1796814038.1.18709.0@kernel.org/#t
Signed-off-by: Rishikesh Jethwani <rjethwani@purestorage.com>
---
 net/ipv4/tcp.c | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/net/ipv4/tcp.c b/net/ipv4/tcp.c
index f98c106db550..c96d235de472 100644
--- a/net/ipv4/tcp.c
+++ b/net/ipv4/tcp.c
@@ -1119,6 +1119,20 @@ void tcp_rate_check_app_limited(struct sock *sk)
 }
 EXPORT_SYMBOL_GPL(tcp_rate_check_app_limited);
 
+/* TLS sets record bounds before queuing data. A writer that waited for
+ * the socket lock or for memory must not take sequence space in a record.
+ * PSP also sets sk_validate_xmit_skb but doesn't use MSG_SENDPAGE_DECRYPTED.
+ */
+static bool tcp_sendmsg_bypasses_offload(const struct sock *sk, int flags)
+{
+#ifdef CONFIG_SOCK_VALIDATE_XMIT
+	return unlikely(READ_ONCE(sk->sk_validate_xmit_skb)) &&
+	       !(flags & MSG_SENDPAGE_DECRYPTED) && !psp_sk_assoc(sk);
+#else
+	return false;
+#endif
+}
+
 int tcp_sendmsg_locked(struct sock *sk, struct msghdr *msg, size_t size)
 {
 	struct net_devmem_dmabuf_binding *binding = NULL;
@@ -1244,6 +1258,10 @@ int tcp_sendmsg_locked(struct sock *sk, struct msghdr *msg, size_t size)
 	if (READ_ONCE(sk->sk_err) || (sk->sk_shutdown & SEND_SHUTDOWN))
 		goto do_error;
 
+	err = -EBUSY;
+	if (tcp_sendmsg_bypasses_offload(sk, flags))
+		goto do_error;
+
 	while (msg_data_left(msg)) {
 		int copy = 0;
 
@@ -1429,6 +1447,10 @@ int tcp_sendmsg_locked(struct sock *sk, struct msghdr *msg, size_t size)
 		if (err != 0)
 			goto do_error;
 
+		err = -EBUSY;
+		if (tcp_sendmsg_bypasses_offload(sk, flags))
+			goto do_error;
+
 		mss_now = tcp_send_mss(sk, &size_goal, flags);
 	}
 
-- 
2.50.1

