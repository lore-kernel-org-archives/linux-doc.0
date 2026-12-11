Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796955385;
	b=gn8g4sxU/fLY+Q1QhxMMGJ8uzcxIX9ETMZCDWc4FEcHHJk6WmYhRfwEhELv7K2IRSnFS
	 DOapxpUDb1RhaUGHIhFk8VjMjqyi6NAnB7jaMgniVl6ETPbjwnjAQceam5xdbqMvWoZJ7
	 6RbZ4rtZREnTW14DXv3jeJOSiVdhNQhIHhmlUWr1GMXQcarHLJG5lWWeKzAlYMplU9U2P
	 SJrDgzajdjT6SptPPJXr5FXkKV/B1y4fVYtdmj0L+UHSyhihoOcQoIkV4/O9i6Hx/Q0DY
	 C482VNNnbE8eh+M1KTbL+/xH6Cj8Zg08PJ9kUI7Tiq/geHvsPXPCW5Q/T7B384tlAIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796955385;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=7wHP8xbG+rubpnUEjDvwmAEh93iplBiyS3sJ6L8RBrk=;
	b=Qmc1cQrO/q4f5heWbua0tikevOnlDbzhhhuCHwXyHmIXxGOyxRSY9grt6aUg+Fh3ujvF
	 OjO52zEuSeJ1Me1Yr67N57QXPL1trs3arE4SmFcvImR7HdQNZ3qZSxwbIQSIOzRNsSytk
	 0iDrj4lm3QKRmxq9wvQDmNL1JBDS7LtJ+g66XM31N7b3lcY7eky/VWJwEsDCtZ0HxhOgt
	 54mAuYgPzJNn84JiNtQg+P4FgSEp+9kd5f9qD9q+ul2h/h4lHtAnNwT36MgfuTOEiLdGJ
	 hKioXCwXuC9PUxcYQaxYB90HzYbbX5NtTWhh8qc07Z61H3SLXl5koIsM1QTCnjmzfWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--starchang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HhtHunHg;
	arc=none smtp.remote-ip=209.85.160.70
Received: from mail-oa1-f70.google.com (mail-oa1-f70.google.com [209.85.160.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57D31606A31D
	for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 02:16:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57D31606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--starchang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HhtHunHg
Received: by mail-oa1-f70.google.com with SMTP id 586e51a60fabf-46f178d813bso309745fac.3
        for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 18:16:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796955383; x=1797560183; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7wHP8xbG+rubpnUEjDvwmAEh93iplBiyS3sJ6L8RBrk=;
        b=HhtHunHglFxCio0/dHbol1/7VlArh1R2HINEGFwGvYiOZb98pIgYTf4zVJvwjh4358
         uEbvQKcno7Fvtq4FBVR2phJq+cf5NApo/3SG4/uEWI72/Cgjd/oPVXrcw4FXj6jHWt5+
         0tYvfY7IMdfxmPg9MJ1NhDhATOxov48uBJzbc1KjMOvS8kYlWmIK/CrAlTc22u4hYzGY
         np7aiYgTb5b4KS33DMzssRZq3mgnIxkNpIs5BSgNR1TnUTS4zymm9ht2+kbP6Ia9866o
         BbAwv4rNinpHYJCp1agbkrEmFtKu4LTUgpHZdZwoBTg7LYd/lnBYWAr9Zx9xtZJYMJ6/
         vVeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796955383; x=1797560183;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7wHP8xbG+rubpnUEjDvwmAEh93iplBiyS3sJ6L8RBrk=;
        b=2tmZNyXsPWIzcQkoG8xicyYx5qwI03oSrNdwLMepmxJOaWJKNxqkNHsXsRtH2sX/1U
         MapChiTOqbD/entvQrUV5xg73IK1i3INrzPxhww2u+OLxBVnx7r7yj0D83EJSIpm1M/i
         0hP7vgW/gIpYn/cQZjlCCfN2GrGVbk/hWCM0AUK439EqGmEMukKxnsSDFa01mGL6lOTm
         zcUKhWsqv49vjZxyXFUjmEOShgnafJN3aox7FU3I8RH7r4oh6B8xjnpZv1eEroPD4O3c
         W1xWRmporrXlKtdpzYS3mJtXsYCRrYf6V0TQk6/H6SnX+gugrgpZ6L+p8YZ9435uCbPz
         ZyXw==
X-Forwarded-Encrypted: i=1; AL+hErGU9NH8/KQS7bxVjbzNYRtULzwfaQ9hN0xOSLgjCSJZHrPBHHqpCnGEvzbHw4wS/CDbjDJGqKZuEUM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFpCOPwaOSB85NxUeOxBoOeK9PhtJIdOwZQU4jtl3vjX50HxJVJ
	URSdudIc083OkuNz6MUg/YA+7+ZinanIdzldU+DIy4SNlWpn5mChfcDDgObD6D75LWRFY6lzAPR
	cL8eAv+UoU2dOYFvW/A==
X-Received: from oadxh26-n1.prod.google.com ([2002:a05:6871:ed1a:10b0:4b0:a9:7101])
 (user=starchang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6870:889a:b0:4a7:4b64:3818 with SMTP id 586e51a60fabf-4fac541f9a1mr879168fac.39.1796955382972;
 Thu, 10 Dec 2026 18:16:22 -0800 (PST)
Date: Fri, 11 Dec 2026 02:16:15 +0000
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211021618.3608436-1-starchang@google.com>
Subject: [PATCH net-next v8 0/2] arp: Do not learn neighbours from ARP in L2
 multicast/broadcast frames
From: Star Chang <starchang@google.com>
To: netdev@vger.kernel.org
Cc: "David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, David Ahern <dsahern@kernel.org>, 
	Ido Schimmel <idosch@nvidia.com>, Andrew Lunn <andrew+netdev@lunn.ch>, Julian Anastasov <ja@ssi.bg>, 
	Jonathan Corbet <corbet@lwn.net>, Randy Dunlap <rdunlap@infradead.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, linux-doc@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Star Chang <starchang@google.com>
Content-Type: text/plain; charset="UTF-8"

drop_unicast_in_l2_multicast does not cover ARP, so on Wi-Fi any station
that knows the group key can poison the ARP cache of other stations with
group-addressed ARP ("Hole-196"). v7 extended drop_unicast_in_l2_multicast
to ARP; Willem and Paolo pointed out that this changes the semantics of
an existing knob.

This version adds a separate, default-off per-device sysctl,
arp_no_learn_l2_multicast, so the behaviour of existing systems does not
change, and targets net-next. Patch 1 adds the knob, patch 2 adds a
selftest.

v8:
 - Target net-next and add a new sysctl, arp_no_learn_l2_multicast,
   instead of extending drop_unicast_in_l2_multicast (Willem, Paolo)
 - Use SKB_DROP_REASON_UNICAST_IN_L2_MULTICAST, but only for packets
   that would have changed an existing entry (Paolo)
 - Document that gratuitous ARP no longer updates entries when set
 - Add a selftest
 - Drop the Fixes tag. Not carrying Reviewed-by tags since the patch
   changed significantly
v7: https://lore.kernel.org/netdev/20261123144535.155300-1-starchang@google.com/
v6: https://lore.kernel.org/netdev/20261123063608.3665186-1-starchang@google.com/
v5: https://lore.kernel.org/netdev/20261030031136.607720-1-starchang@google.com/
v4: https://lore.kernel.org/netdev/20261027015619.1745984-1-starchang@google.com/
v3: https://lore.kernel.org/netdev/20261026150539.1357037-1-starchang@google.com/

Star Chang (2):
  arp: Add arp_no_learn_l2_multicast sysctl
  selftests: net: Add arp_no_learn_l2_multicast test

 Documentation/networking/ip-sysctl.rst        |  21 +++
 include/linux/inetdevice.h                    |   2 +
 include/net/dropreason-core.h                 |   3 +-
 include/uapi/linux/ip.h                       |   1 +
 net/ipv4/arp.c                                |  59 +++++--
 net/ipv4/devinet.c                            |   4 +
 tools/testing/selftests/net/Makefile          |   1 +
 .../net/arp_no_learn_l2_multicast.sh          | 145 ++++++++++++++++++
 8 files changed, 225 insertions(+), 11 deletions(-)
 create mode 100755 tools/testing/selftests/net/arp_no_learn_l2_multicast.sh

-- 
2.56.1.987.g2ec0ab4260-goog

