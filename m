Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007758;
	b=COxZyTGcYYocz9CzMbxgTgrV6l8EDShyx2YEbuY2k22FSPjEj3CU6Bj+tsQ7BdWQRvXP
	 /QzgpLxn2UNFNHeLfiIMgdxNJjYv6FIiyEzBAmEfcjWqEE98f9olGXTfb0al3fjssbpBY
	 YObn270FbmGM2ZiZk/h5qx003zgECeDhsIxak4+EzgUpbO0SGiggAST7sX/mSB6xQlpbZ
	 /sThYxQW1M7rHJA1/kFhiU/opUvCsCFg1ivi9hePFqYXkDQ4bpye6Jn5tmQ9rPFY+ZdWn
	 8Fm5rI0x+GwB6uVVb6Dh9kmEQcC2xaFGfy4ID0CXuU9u3IHUxRSPXUavVoMGeHChnWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007758;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=wnvZAGJNwZ7WLGv03CaRnJFkU+fkxJX2w+/YfP7KDvY=;
	b=k0JXXEwmSFB3RNLijb8gfB7nac7xP0APnP0TDtrfe1lu0L/RGq8ABC02hhDjLRbCf1W4
	 mPDVKIn6wukClyTY87nPu7jPrtxX8JNroKAccF6hZX4paG+OHioF5g5WVDBWQf0VKZwso
	 6NxWNoZPcTLuZLrBhvloCAHiRexTIh1XZqTQfBRP1ccxMoWr6rVOjCCd2ICwDYZzeciVn
	 3oHHSJll2k9gjeAB5s66CH1ys392/2dtuqA7XH3gaHsaapw44HZl/GEnsr0UxcJquXqZt
	 NDgEuehZy75+h2XkV681djF2AYln9z6Cv5hGJMAomrZhOaRHZj6rxMOk4EDjFyZwfFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t2qd1yrn;
	arc=none smtp.remote-ip=209.85.161.49
Received: from mail-oo1-f49.google.com (mail-oo1-f49.google.com [209.85.161.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 509AD606A336
	for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 16:49:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 509AD606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t2qd1yrn
Received: by mail-oo1-f49.google.com with SMTP id 006d021491bc7-71ad047710aso562173eaf.3
        for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 08:49:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797007757; x=1797612557; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wnvZAGJNwZ7WLGv03CaRnJFkU+fkxJX2w+/YfP7KDvY=;
        b=t2qd1yrnMLFjqr5HVljjOIKwJYAQwcPzrf6eWMAZat7Z3yRgOXipPata9oj1K2jC/w
         G4mjeo9kJcFyI5fllaVcdOFpO5PjB8z7tSFi/vMKZZ//mgmvkGcP+RXL/fZHkxhMJICw
         1pFyHA1ZN/3wMwU/nr7Cs5sHYihzDjF7M3ftp2arK6WSMX9bvYL5Vx+qqAYK2JgHbcWd
         kEw63Z5MNNl3KQSN8cpCEH1/Kxs2GMuMVetXm4s9ASiyhlAw8I+L4Bd43B2iesgtfwTh
         6Tn4ZH7XAGdX9dNVWGHOCLPq1DCShKLjgaAy79+gq9zqaNEDYrdyASDRtLJdAGeXqUi2
         nQbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797007757; x=1797612557;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wnvZAGJNwZ7WLGv03CaRnJFkU+fkxJX2w+/YfP7KDvY=;
        b=zE0O28lTfgXjVpSznfkn3ykg9tpAwjX9bwxdXBtcNYQOsjh1ixYDjHI3JdRw+3sxFQ
         TC+waclf8xjuIPI7ZI0A0yvazCOwPqNps9AykSiYDlgsjllXcpl4GQOWfjyfLlzK9EOJ
         wCAUR+dPefzm/73/BlKGSsZQPseDwbMiYbVrGTsRstOZm1s1+qKjtE2+dY4n58CoFaqO
         MIiezimvMB8sUpR/HpBPsA81RfjSd7bKc+r0f3HZ0mFN2Gm5Qb2G+yMNVM7oNeQKOIOF
         1knClHwHFhQfA70o7BPwJ56LdSrGEKQG9au1RJ0JvV0oK6Kow7TwCs6VqJIfICCY6odu
         Mfrg==
X-Forwarded-Encrypted: i=1; AL+hErH4AY8fHOKkp4gVfdjFKVsvkdvXTL5S8L1hZJtAvCfvx7rScqbznbiSjST8ZZthz5t2bemXACaeHFA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+nGw30qxJr/WzeE9F4hcfr6W14POL5xK9M+/0sSXtTOzfcCOK+
	TUK158N0F3jQaRviv6pAxt0NlEqU/Rw0T5/XqXDsnpoInPjavfwCptNi
X-Gm-Gg: AZFdTZdpVROQuquM5jgSZBhtPT95Jq6Lji/7IpztsJT/vNJg9QFpBhusYBM+3wnXuS0
	ke9ZVSeZofRG/Wg7IpEoAtIFIDZ09SCk45zSZS2dTh3NhiPqEVgJ+Fh4bJ1B8go/KUU2Erb4EJj
	lQxp+CajHpDz9VuBVY2rngfr7ie+DUUAJnQ/G3SnzCUaWaGqumL/AXgcaSWemdDeZ/CW5XAm+FX
	tOMQhhplL9z5FMHN/yft71mzg3/0Z4ZJYxZ5SRbvpYiCjw20mpd/rxZ7IGBfOs2G8gik3tXcQwe
	NjWdC+sqk52+Lq8+b02Ta03/zZz8yymhpIIkWBMo0figGVN7i0vajuBmxJ5FaOUczz94rvBNUnw
	zWpJOG7U5sqcwqIa9y6LAU6MBN5OvjRqw/hp0Qd2qi9q/LJxbLVva+F8hZM6HehWypn0++CyaU3
	wc2MNc8ceao2b33Uq/uBMd1wSN2hMpeEhhopA8eOhZDF6gn5twtbeT24RsWMpbgHgebtDW4G+wg
	o48DE6nyChmvYCH4zgnKFeo83Du77SOc8QTztPWSLtKfbj5JaN7btA74JM018kGjodeb9MAzI6q
	WHrI43DzTr5tttMnUa+EKRQi08u0YlCaam8DPlmf+xxA67jU8s7ek4HVEWFEbibYXKvKB04ZOOL
	NGIuh+3Ohj+twQHnUgVhLySD219iXrp09YK9+9I/VOM4p7bti14TG1/u4lu93QyfqJpcouZlLOK
	yMt2UYfsyIYLYK3USm+6KQbUtCze4V4Ez6Q9v8Nfx3hK4rAQyOcdkArgBUX0bk3iyq/D/ON7zAw
	s4=
X-Received: by 2002:a05:6820:2214:b0:6f5:4c5c:7a72 with SMTP id 006d021491bc7-71c4cecfd58mr2412883eaf.35.1797007757272;
        Fri, 11 Dec 2026 08:49:17 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c507906eesm2331352eaf.7.2026.12.11.08.49.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:49:16 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 17:17:56 -0700
Subject: [PATCH net-next v7 2/3] ethtool: document PHY-dependent receive
 counter coverage
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-submit-acx00-phy-stats-v1-v7-2-d32bb6de5669@gmail.com>
References: <20261210-submit-acx00-phy-stats-v1-v7-0-d32bb6de5669@gmail.com>
In-Reply-To: <20261210-submit-acx00-phy-stats-v1-v7-0-d32bb6de5669@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>, Willem de Bruijn <willemb@google.com>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Simon Horman <horms@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: Oleksij Rempel <o.rempel@pengutronix.de>, netdev@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

A PHY can count a frame with a bad FCS in its receive frame, byte and
error counters. In particular, a frame error count does not tell us how
many bytes were in the damaged frames. Describing both rx_packets and
rx_bytes as successful traffic implies a guarantee that these hardware
counters cannot provide directly.

Document that RxFrames and RxOctets may include errored traffic and that
RxErrors can overlap RxFrames. This also covers PHYs that count only
successful frames, without changing the values their drivers report.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 Documentation/networking/ethtool-netlink.rst | 5 +++++
 include/linux/ethtool.h                      | 6 +++---
 2 files changed, 8 insertions(+), 3 deletions(-)

diff --git a/Documentation/networking/ethtool-netlink.rst b/Documentation/networking/ethtool-netlink.rst
index 8659761ebc69..b07b03610dbb 100644
--- a/Documentation/networking/ethtool-netlink.rst
+++ b/Documentation/networking/ethtool-netlink.rst
@@ -1668,6 +1668,11 @@ the ``ETHTOOL_A_STATS_GROUPS`` bitset. Currently defined values are:
  ETHTOOL_STATS_PHY      phydev   Additional PHY statistics, not defined by IEEE
  ====================== ======== ===============================================
 
+In the ``phydev`` group, ``RxFrames`` and ``RxOctets`` count frames and bytes
+received by the PHY. Depending on the hardware, these counters may include
+frames that the PHY counts in ``RxErrors`` and the bytes in those frames.
+Do not assume that adding ``RxErrors`` to ``RxFrames`` gives a total.
+
 Each group should have a corresponding ``ETHTOOL_A_STATS_GRP`` in the reply.
 ``ETHTOOL_A_STATS_GRP_ID`` identifies which group's statistics nest contains.
 ``ETHTOOL_A_STATS_GRP_SS_ID`` identifies the string set ID for the names of
diff --git a/include/linux/ethtool.h b/include/linux/ethtool.h
index c3a41fbd5426..746ed3a8b4b7 100644
--- a/include/linux/ethtool.h
+++ b/include/linux/ethtool.h
@@ -480,9 +480,9 @@ struct ethtool_eth_phy_stats {
 
 /**
  * struct ethtool_phy_stats - PHY-level statistics counters
- * @rx_packets: Total successfully received frames
- * @rx_bytes: Total successfully received bytes
- * @rx_errors: Total received frames with errors (e.g., CRC errors)
+ * @rx_packets: Frames received by the PHY, which may include errored frames
+ * @rx_bytes: Bytes received by the PHY, which may include bytes in errored frames
+ * @rx_errors: Frames the PHY counted as errored (e.g., due to a CRC error)
  * @tx_packets: Total successfully transmitted frames
  * @tx_bytes: Total successfully transmitted bytes
  * @tx_errors: Total transmitted frames with errors

-- 
2.53.0

