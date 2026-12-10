Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796935658;
	b=amBMPwrYXDz6301jn7t034KBrYWx/7SDKZ3bC5H1mybMV1uUp2c24fWX4LdVh7UZHPZh
	 rNcJkRNZGXVVDl/ycxDWpacG2ZfYlnBS6/y5t7oS7hEzT1X+cm9qJaHpt/p3umH/t1lDT
	 kREvcni5SZHxl/CA2B/NzFLB88E1IQ6nNWp7Ios/jByizABGNhn630o6cnkQL4J85JwQf
	 7hGpknkec3cJd8iHHDYsuMqx/gnCKcCLvL5VvW+02A5P/YPwSZAPCWaNJpHQdMDADQhGD
	 hTJHy2AcVB9pO/UjfbItefujMFVwvY1vxtjHZev6YVJEzNsCNjk+7Bex43ZiysdBqlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796935658;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HyEuRC0TSKF4SpOTZRmlqx7BwAJmkfBPiSd5eH1ChSw=;
	b=gr0893OnWpac/x9/1aeSaFecRmu3dL84SmTm2UYXhitnQhiibcW5VOev+787he/T3W6O
	 mVOMNSOPi4L6AQUaVgvXa14MWviTQhC/84O/KIgElXS5oAA7eHHdWxD6pcxOadW2OBXeM
	 KPrAJ9/vkGMnKtReTLJNnB/UCMnakwpHJYMfEA9/qygvf/7RgmR2E98iWdQY87Dyd4rKx
	 k8cGpRY4jOy5xCKv9i71FjXgLQDUsy5uB+jwhGLoDjTAfszTDSJY5jKAwCIek+2VOhiXb
	 ks+WKKUkvT0mhbIrwMygXMlyaV+0bfa1fCnOFnRhSbnyduCyAmzdG1hK/HcxXKRhkZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RjuKfN9l;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88EF4606A335
	for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 20:47:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88EF4606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RjuKfN9l
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f04e3bf46dso990995ad.2
        for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 12:47:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796935658; x=1797540458; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HyEuRC0TSKF4SpOTZRmlqx7BwAJmkfBPiSd5eH1ChSw=;
        b=RjuKfN9lgaZZUuh/nG4qp3rGSKYq1oXbdIO08Z9h531SnNj0EpQbZ4jhGITmNfzHHI
         DN76ZU4wSNIyR38pb1LPWBpipobax2pIUK2to+nkKTUTErPWq+JkHmAdhHgSWrxwO5ka
         /TM4cZ+sVink+jeDo7MNHtVRfrUEYvswCqLwcm5c+evVGRR2k9ufiKZYvnlad0SR9U1+
         FwX+Sasmbp49nkTiD5tPTWw9VeLxc162WQydhQ7vbR5rhczdSZWEZRglGdI7Eek3Zw6R
         cUPmzWJ9rgKMxS03QgOVZIOwI/OK7vTtI2dw7TfYRPHPJb8cAOy15C6Dgr7rTf8iPDHR
         X0vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796935658; x=1797540458;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HyEuRC0TSKF4SpOTZRmlqx7BwAJmkfBPiSd5eH1ChSw=;
        b=Mjmcyl/1Skb4cFeFhy9CzQ9xsRQPIzY7kxAPBieE6yYAlDPFNaYx1rE6WnDzIU1sOP
         3XDtoBw2ibk2qYoWVK0Oh2/s+TAjBlAw/qjnAzT/iOEWx0l1jyjXTmaLc9P3YXTdosgq
         rvstRiFplV8FHGBXv0/aEx+BqESk79Zs66HDZRhkWg3lem3hnCDoV9VMwIOyEOrOGmaE
         4+4wZzqCsYARulJ2TT3nkK63I4aYzR9GKprne8Stnv+ePDsfUjALOdG8XBbFOtk9Yb1Q
         Fq1ugrACVPXFiczqWD2SRD0lCjy5IpLj37Rx1xRmiPKFMvL4CIlaFy3R9lD0aSuKxHI/
         +zEQ==
X-Forwarded-Encrypted: i=1; AL+hErHYJ3VwH2P+0l2BtpELaxFcQ3zFpPzqMZX9XeAYbvSNN7LFHPXOgVR/6xThCPZDRMiklA54kdMzVx4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEDayIshHEA7jC7ZW6k/yB+PpGp9F5Ip+vLCu4FCxmW+q5cn2L0
	p6aKCM+1fgKQszD3UuZGkQqP+HanJbFRLeNq0gj3YfHnoZ102QtecgTV
X-Gm-Gg: AZFdTZcCZSwZQYS+OY4H0zZZO7oqWkhfj4pWnChBWP9hiiXTZsqrq7WmB3VHmHyb3ba
	gyS4i28nDF4yFfAj72Byc5omn6sNdq2Hv/cIlJ8NzkCpEJkcSFce+0kU+WMCYqQDajJeKo66A/I
	UNayzOy3CeDgFziu+/A9W/aelZiB3OV4SoVPIDefecAQ7MQ4BFLO/8lrW3h1xRP6HVgv8Idv1x+
	JOO+UoBIPZm4bQK4Yn24v6xt3/YFyza2SdxPvZknQAgstXH1bJwA5LnFVbxdIVd49KUtbhSHnko
	SzQB6YxB1QhMYTlXuAkl5X/kMefn5R6cnP01c5mDvUbNX2/sRh9XnnYfncVpwhKaFKEvMrq4+9/
	kJGB+4whnuspaYqXKzGNh8MwNMJx0WcCMlq2KAxDEOYMHIKAawx13wKq54ycytQZrVTaIELjw2L
	MmzGlcs0Murwh1jtsbf+hPS6+bYBiP5iztWOvhWmVVsBp8to8nNwTP7GonRujRrHiqqmcKTv03v
	F7kdO/cm2OkCSbWtBSI+ru+dmd4c9GWDcYz0v2oP7xkeNX073JICFVPVUbWv3xyCYwV0DsLtucS
	rV1yNqwjL8GykXK282Mks7vDM3NRxbSygP8A8RmkiNOOz1CDtVEnXfGD
X-Received: by 2002:a17:903:983:b0:2ea:de20:51cd with SMTP id d9443c01a7336-2f47b7e1cefmr5382605ad.9.1796935657738;
        Thu, 10 Dec 2026 12:47:37 -0800 (PST)
Received: from d.home.yangfl.dn42 ([2a09:bac5:661e:3050::4d0:31])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9b670fsm965255ad.70.2026.12.10.12.47.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:47:37 -0800 (PST)
From: David Yang <mmyangfl@gmail.com>
To: netdev@vger.kernel.org
Cc: David Yang <mmyangfl@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-doc@vger.kernel.org
Subject: [PATCH net-next] docs: net: fix claim about ndo_features_check
Date: Fri, 11 Dec 2026 04:47:16 +0800
Message-ID: <20261210204719.1097647-1-mmyangfl@gmail.com>
X-Mailer: git-send-email 2.53.0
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

ndo_features_check is not called for every skb that reaches
ndo_start_xmit. Direct transmitters such as pktgen and netpoll call
ndo_start_xmit without passing through validate_xmit_skb(), and skbs
produced by software GSO segmentation are not checked again.

The statement "called for each skb" read as if ndo_start_xmit is
guaranteed to receive a checked skb. Fix the statement.

Fixes: f7d7d7e2a53c ("docs: net: refresh netdev feature guidance")
Signed-off-by: David Yang <mmyangfl@gmail.com>
---
 Documentation/networking/netdev-features.rst | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/Documentation/networking/netdev-features.rst b/Documentation/networking/netdev-features.rst
index f9e1f3921f53..46491fae1375 100644
--- a/Documentation/networking/netdev-features.rst
+++ b/Documentation/networking/netdev-features.rst
@@ -83,11 +83,17 @@ bit in ``ethtool_ops::op_needs_rtnl``. The ethtool core then keeps
 rtnl_lock held across those SET callbacks so the contract above still
 holds.
 
-ndo_features_check is called for each skb before that skb is passed to
-ndo_start_xmit. Driver may perform any non-trivial checks (e.g. exact
+ndo_features_check is called in the core transmit path before the skb is
+passed to ndo_start_xmit. Driver may perform any non-trivial checks (e.g. exact
 header geometry / length) and withdraw features like HW_CSUM or TSO,
 requesting the networking stack to fall back to the software implementation.
 
+ndo_start_xmit must enforce hardware limits itself: direct transmitters
+such as pktgen and netpoll bypass ndo_features_check, and skbs produced
+by software GSO segmentation are not checked again. Driver must handle any
+skb that reaches ndo_start_xmit, either by falling back to software
+processing or by dropping it safely.
+
 Part III: Implementation hints
 ==============================
 
-- 
2.53.0

