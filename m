Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797489070;
	b=g933XaVFbJBZQX26oQjuHI1VeGdiQCsQ+y0VOgyJByDhJD0zXnW+45o7cVdKXdzlhsTj
	 PHzd7i8WDbMIoKSdfRx3qVzZQ4CDaKThmAJQuLA+jpiylxpKHXsr+yIYBeScFG1cUCIvO
	 AMlGTFgxkBgpv+v94wpBn2loyYfiG6SnoZ948zqOadUTkMGyNP4rw58EQpH6LbTXxjFxH
	 +jGyn04E64rMmXtSK4PMY7A7bBHXw74E7Jjb/Z5qbk4aSOI6N5bPiYU3Ov7LA6+1+MDY2
	 ZGiVqMxgfnmAIgdxVqEcwRIozFUsoPPalgW3AypwMANOrqM8SCbIXDDoaL+0CQ411Bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797489070;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=EZ6qLJu8pc7T76BS8I9P3F7nkdKaIgzzhmR4vixujR8=;
	b=jjNJ8R7rnnM6UfaXPF6BNvNEWSI2sEqEKQ8hK/Ut4pgWkgfOCouWz7/pbVFpjCgervOr
	 XYeurmur8exhkWqJlh86U6S1oNKQqxcIW4OQ5GTyNyQKW5AcUem2hVwU5AILWOeqvLp9p
	 aMDuDF1DGepFCNv7Tk6AsF7dvq5HSqYMVA7NZyWFoCt/xAHS95YuudsTZVrMksMWgtyS0
	 jAhWL5ZNQBR+WkC+ouWqGXcmVh9bWec6egwa8r2E+aS//Jp2r3aRAboN+BOS2Nxh8+v2V
	 PwmD94tUGaMm2mkAiDDD4Y+ZyYT1GlKnCNjErPwuSE97HRyuNA2BzeY2PfzMwA1ETaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--starchang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=K6WyBF48;
	arc=none smtp.remote-ip=209.85.210.72
Received: from mail-ot1-f72.google.com (mail-ot1-f72.google.com [209.85.210.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EC2C606A324
	for <linux-doc@vger.kernel.org>; Thu, 17 Dec 2026 06:31:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EC2C606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--starchang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=K6WyBF48
Received: by mail-ot1-f72.google.com with SMTP id 46e09a7af769-86619d9dc76so342100a34.2
        for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 22:31:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797489069; x=1798093869; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EZ6qLJu8pc7T76BS8I9P3F7nkdKaIgzzhmR4vixujR8=;
        b=K6WyBF48pNSSEi4/cB4XICAN3acxBtWJLFSlqH8Ye03r2s+Uv26fKvbDMMXhJo9D3z
         n3+9rVWHpAVWXtGUce3pzoWHmCK2IADaX65kzOCoFgyunuOAkCyBFQ4XUWhbOFYDauk4
         ToPGFms8ceS1x74AZYCrQhVinw2J7jSqHe5nmnahdLkUExVYIvjGDQkW2MCrwdMjh6Fo
         UErN2lOdNK7m7vwJ0sudQLYXy8jARF5Py4RL08RmdJgQ4ta6lCrTzWw3ZzO//7tKng8h
         Kjx01GbG1M9W16/ZJ4uDZIp0NSZe+yjrofN4kJo01XRZ2t956Y2pipnirmqsdfzcs9sW
         LWUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797489069; x=1798093869;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EZ6qLJu8pc7T76BS8I9P3F7nkdKaIgzzhmR4vixujR8=;
        b=0PhLnp3KIAJH9/ROu4bZF3/nJSnwRmSzEgY/A/ZA9D+LbvEgBV7MPsHdYTSKYWWjs7
         19OfC08q6CnaF+k7vxu3OpVCZD2dx0lzOOFkzHP/QS6LSBm6/LY2kTUyODoQFKoRsqgN
         G5o14ZdRZQ06CBJtYb0z1hOwyat2tSKGmHrr3cIURPS/wPVgDJ8L/7qb8YkJBssUKkp6
         tClhPz2VDETaOGaT4cfX6lW4zYn4ZNkboeietc7+CzBycuwxA5gCnZHEEWhSq5zVEgGa
         Gm1ZSXpbEkopzd2uncSf3uPpBNESZVBD0O4W0/9d3Nny796nrPS5vm21GP6W7SXAe5+X
         8NtQ==
X-Forwarded-Encrypted: i=1; AL+hErG0nTwhpjcRwFcagTZlhPToEX6LN6lT5y/GmLHx5G/oVisKuCWUn729isA1XLrJdnzpz2k5x67IN0w=@vger.kernel.org
X-Gm-Message-State: AB4q+uGclk0sUVaURK7UXchDUbqv2nRdqJKAXouCveUfKTFp00UB9X8P
	2fuLDjjN4e7YbSPY/Y0epCg0RcjEJ5YnNPuc5GPBL9jBXkzpZ82Mx4ZJYoGrglfS02b2pb97E2X
	QVJCT2jyBCL9NkZuI+A==
X-Received: from jabgm26.prod.google.com ([2002:a05:6638:2b9a:b0:61f:f104:408])
 (user=starchang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:1514:b0:4f8:716d:793e with SMTP id 5614622812f47-582737de77bmr475766b6e.46.1797489068886;
 Wed, 16 Dec 2026 22:31:08 -0800 (PST)
Date: Thu, 17 Dec 2026 06:31:03 +0000
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217063105.1117356-1-starchang@google.com>
Subject: [PATCH net-next v9 0/2] arp: Do not learn neighbours from ARP in L2
 multicast/broadcast frames
From: Star Chang <starchang@google.com>
To: netdev@vger.kernel.org
Cc: "David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, David Ahern <dsahern@kernel.org>, 
	Ido Schimmel <idosch@nvidia.com>, Andrew Lunn <andrew+netdev@lunn.ch>, Julian Anastasov <ja@ssi.bg>, 
	Donald Hunter <donald.hunter@gmail.com>, Jonathan Corbet <corbet@lwn.net>, 
	Randy Dunlap <rdunlap@infradead.org>, Shuah Khan <skhan@linuxfoundation.org>, 
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

drop_unicast_in_l2_multicast does not cover ARP, so on Wi-Fi any station
that knows the group key can poison the ARP cache of other stations with
group-addressed ARP ("Hole-196"). v7 extended drop_unicast_in_l2_multicast
to ARP; Willem and Paolo pointed out that this changes the semantics of
an existing knob.

Since v8, a separate, default-off per-device sysctl,
arp_no_learn_l2_multicast, is added instead, so the behaviour of
existing systems does not change. Patch 1 adds the knob, patch 2 adds a
selftest.

v9:
 - Consume, instead of dropping with
   SKB_DROP_REASON_UNICAST_IN_L2_MULTICAST, the ARP packets that would
   have changed an entry. In v7, Paolo asked for a specific drop reason
   only if it did not add much complexity, and to consume the skb
   otherwise. v8 tried, but requests for local and proxied addresses
   never reached the check, and it ignored locktime and
   NUD_PERMANENT/NUD_NOARP (Sashiko). Reporting it correctly would mean
   duplicating the neigh_update() override logic, so consume the skb as
   Paolo and Willem suggested
 - Add the new entry to the ipv4-devconf enum of the rt-link netlink
   spec (Sashiko)
 - Document the scope (group-addressed frames only) and the side
   effects: broadcast replies are not learned, and broadcast requests
   neither add nor update an entry for their sender
 - selftest: clear conf/{all,default} arp_no_learn_l2_multicast,
   drop_gratuitous_arp, arp_ignore and arp_filter in both namespaces so
   the results do not depend on the host (Sashiko), run the knob=0 case
   first as a positive control, check that a broadcast request does not
   create an entry, and drop the sleep for locktime, which gratuitous
   ARP overrides anyway. Tested with both iputils and Thomas Habets'
   arping
v8: https://lore.kernel.org/netdev/20261211021618.3608436-1-starchang@google.com/
v7: https://lore.kernel.org/netdev/20261123144535.155300-1-starchang@google.com/
v6: https://lore.kernel.org/netdev/20261123063608.3665186-1-starchang@google.com/
v5: https://lore.kernel.org/netdev/20261030031136.607720-1-starchang@google.com/
v4: https://lore.kernel.org/netdev/20261027015619.1745984-1-starchang@google.com/
v3: https://lore.kernel.org/netdev/20261026150539.1357037-1-starchang@google.com/

Star Chang (2):
  arp: Add arp_no_learn_l2_multicast sysctl
  selftests: net: Add arp_no_learn_l2_multicast test

 Documentation/netlink/specs/rt-link.yaml      |   2 +
 Documentation/networking/ip-sysctl.rst        |  28 +++
 include/linux/inetdevice.h                    |   2 +
 include/uapi/linux/ip.h                       |   1 +
 net/ipv4/arp.c                                |  40 +++-
 net/ipv4/devinet.c                            |   4 +
 tools/testing/selftests/net/Makefile          |   1 +
 .../net/arp_no_learn_l2_multicast.sh          | 185 ++++++++++++++++++
 8 files changed, 253 insertions(+), 10 deletions(-)
 create mode 100755 tools/testing/selftests/net/arp_no_learn_l2_multicast.sh


base-commit: e88a6476165f448f65b13e6a849fe1ff71779c40
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

