Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442426;
	b=DfpGfC59dRX0RWWQYPSs24t/4ZiaFsuFpkPeirB3IxtuzLkMRfFqHbu5nZXapugB0psv
	 B9ip8BLZy1n1kCUwtntNycjmNiU3wt/3vAbp/BH3UV58jWv16s0+y1SNVyH4/o62zTgkO
	 dLkhiHqo5tgXIfdG3F3eDhklL5chMZlwy73GslVjcQx3CoP9ISVDV76YxelBITNJkBeyZ
	 raj1kzs9+HVb/aHOFXmzqj6E34PLUHtPgRWutgeqWfGW1ZKIAs2SQvm/ScNps8wGWRRkP
	 TwN41R0HlgQ/mnqfxZwFSQHhhRb3ZU8RedmNinFvVz29BPC9OiHad1FPAwGfy5X0cXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442426;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yW6VVr+CTXV+a/xonsS0NzfVFhYgGywYD5e0Epl1Kl8=;
	b=bI7KCYmbkPsDi4uVK+c5puyfrdIeOaFlA3I9NxEowID3Vl/tuRI3gEVNNGK5wTJ0S52S
	 SbVkYRdTT3YZkghNLhKrW3wYDOrVq80IZO6MfTye0JxXbcI4NQQponlU49yNU+dC6vX/f
	 NAq+i6nuGQnk1T9uW+/UuNrf2ii2z6KnV3UaWdhVn4A9oUW7ohfce0Qx52vD3m+Ft0mxZ
	 E4cH2EzS7sA0zKG7toTZIxPoNL5rwwNzEEDR8XHgoMJQlCt/aBKeWodigDVsnWgtenMR2
	 ZzK7RVVFAwhVW4jkGmL1NddxUbE/vUDV5F3wYzJF6XB/OqOwNr+7CDzLsela89c4QXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Nyeb1/Ym";
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27B2F606A31D
	for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 17:33:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27B2F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nyeb1/Ym
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f53ee71e36so100205ad.2
        for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 09:33:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797442424; x=1798047224; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yW6VVr+CTXV+a/xonsS0NzfVFhYgGywYD5e0Epl1Kl8=;
        b=Nyeb1/YmFmDHuRgC3r3egMtPIRxFgoxdIWe9nKhEnJJMP74xJbosMrDpvT5m/9wZpk
         RYNW5w+DBnxtXjF+YOZEZQPVPbIZDSS5DZUuAOnf0Z5mBqQsQt4tdxUvmU8qQEoDQFVr
         dIVWBs72xHq6waFt1k6Q2U1pT6kqbqTnxHtTDjuTbaqHxjWVd+AbYGubay6cTtzxM6V7
         fa0jh74NWchsgVSBlF5RrBNyPGJMAUpRr6GNpWzPRC9MS0/YgZChRQ+jU6ZzhaTulS6j
         gGZ2uHAQme4HDcgWRzfENlMyIEGMy4hGAevR0zKlUlwsghOSjo/ZXr9vyhZ0fZn9ZqcR
         oUqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797442424; x=1798047224;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yW6VVr+CTXV+a/xonsS0NzfVFhYgGywYD5e0Epl1Kl8=;
        b=l/xUupvhRa9OGp7ZUX1C7ewfq16zbEpgCoSLLOPJ0gWdUfxKuLtgDk60WIsYVHg9X3
         C+V/Wn4d5IZd7bXicp3Eejo+zn8VIztrDozgBFqeug8fqslNBKQ5gkvBi0gjDVLkMagd
         hdic6AH7sBCZeBgKy6TRF0QXgPIhuWmRz+RVgssvr34jLaHF0WropOQQET88APfM9Hld
         aR/eHf7TQm6D3DPIbk824vZNznAEkwCfzEwovFJ/TxvjvNkIzRxEvx6W6CHzL9785vDa
         nOwWDJ7zEEX0SP0Il99RrQgs3pNmhM5rt1iIJT9ddAUva/Y6LUjTt+ydxAcfQYG43Yua
         DV4A==
X-Forwarded-Encrypted: i=1; AL+hErFVzub6DKq/5ewkJByCvKZczjgtmzpixYkhpatSbRIVZrwczbnk+O2uNkBA4E7GH3uCrTU5nz2HrFA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEkCBfmO95GQmzg65KimWjKIV0Ae5vp+GpCB3EXCe15aULI7yTM
	alKLBG/CkYMAeXp7ZNSHpu2/HZRsFivfCwvvpOi2GISSMrehXiKM2rmN
X-Gm-Gg: AZFdTZdnvVxADyhdJ4sZsMRm7ZCeduHA+SJLf8EVQzRgRgjfinmKbxMdrpJbsLYD1WQ
	8XnzuPuP53ISS1rpozu/RivfjPgldo7dgEhhdbdnUITtrNDk9nNtfc4rTCDrBt0xNg9HdH278an
	bHDJwUpiJhoADqYNcg8YlAzfkj2CMQ3MDSEvTOzwkovDl/POQmhx18LNYQlsvKtT5ldw+aMpq7P
	hJfVgwW6k43hXMI3+KuBL/iNX0OjGmuY2Y62V/YZP8uOJE4u2mBeU4a0/Bbm6j3rJjbG7MwjXxQ
	bgUjgL1pQw6tkozegqrToQdoRqDLcLou+iBxoSlHH/uEfk2KSYOLKQ0SEBrpYJD1b0HsxBt5J5z
	tIh7AeiBRbb2+sUnL/d/qJlz787s16ya8Qo4iu7/nhsXHFRP7UhxzWqiPeIBZ8l7fObGuKHVbV/
	axfqBGvddkHxaVRz2PLLewzMQhhPYPjv8oA/WoEPjBCACmMzckrSgz67/ojpV2HV+tdcl/Adl8x
	ACIFvAj7xIHmcn9sprWc/6ey59CzCgmAjoY3P14swxF6mh2Y10c/qpGPae4JoZVsXJWNcL4sMWv
	y/EZKqXRyQn/AoJImhr5rp2GEWbLZnrb1fjOQkuBj88/Qdo/E3G1BQPpqskutuBQmR4S6MM9CYe
	Oaw==
X-Received: by 2002:a17:902:d50a:b0:2f1:70a4:7ce with SMTP id d9443c01a7336-2f52132bee8mr28162725ad.48.1797442424214;
        Wed, 16 Dec 2026 09:33:44 -0800 (PST)
Received: from d.home.yangfl.dn42 ([2a09:bac5:661e:3050::4d0:31])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a56d11sm52497025ad.33.2026.12.16.09.33.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:33:43 -0800 (PST)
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
Subject: [PATCH net-next v2] docs: net: fix claim about ndo_features_check
Date: Thu, 17 Dec 2026 01:33:09 +0800
Message-ID: <20261216173313.3128589-1-mmyangfl@gmail.com>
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
ndo_start_xmit: pktgen in start_xmit mode and teql call it directly,
netpoll calls ndo_features_check but ignores its result except for VLAN
tag insertion, and skbs produced by software GSO segmentation are not
checked again.

The statement "called for each skb" read as if ndo_start_xmit is
guaranteed to receive a checked skb. Fix the statement.

Fixes: f7d7d7e2a53c ("docs: net: refresh netdev feature guidance")
Signed-off-by: David Yang <mmyangfl@gmail.com>
---
v2:
 - fix the statement by only claiming "xmit needs check"
v1: https://lore.kernel.org/r/20261210204719.1097647-1-mmyangfl@gmail.com
 Documentation/networking/netdev-features.rst | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/Documentation/networking/netdev-features.rst b/Documentation/networking/netdev-features.rst
index f9e1f3921f53..39d20158b691 100644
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
 
+ndo_start_xmit must enforce hardware limits itself: not every skb that
+reaches it has passed ndo_features_check, and skbs produced by software
+GSO segmentation are not checked again. Driver must handle any skb that
+reaches ndo_start_xmit, either by falling back to software processing
+or by dropping it safely.
+
 Part III: Implementation hints
 ==============================
 
-- 
2.53.0

