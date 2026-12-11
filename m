Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007757;
	b=WCbhnHlXqEu4g7OXndjVKJzdR8UPCneAyPhUbCnlnDJc9BQp8uJttbJH3v3KCG0KgO4R
	 lgsAEfXRtnKRuD9pO8ttuMByjRDjwnd/DvgQj1MJy+RS0aK+0a6VmcPYf/wfjn3ip9YJa
	 Z8AWu8nQjNmmqTDHFAEi7kf8mLbTq6JbwZzFHMY7AqwV2itn0XMQtep5YGjxBobHUe7CH
	 8HXmAJAdjWsM7rUwbDJuroteobgTpgpf/kZdjP2gxneRl8AM42iZZQn7lxsOthCjVtZ5U
	 rdzpOS3wnZANIBzDdjrX1+OOofM0kz+rfrO0q+sTHI4aB3T9FtL5m29QUsviwAh7/nA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007757;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Z1T9rHVfS5D3FC+BJOtynV5uEujPCuJ4oTq6T5KpuEM=;
	b=mftdth5ir02jEh5NS8xUTcF77upBsg2eRwimr7BsXFHfX+gyTXmHeYMXv+7VAyDvRVS/
	 iOpytwRSzRX6aTCqyTTpd98cJjxAw/Ps4D7Ftic1Bjua7sCVa8r0Ttmm7LwZk6pUEZTJz
	 vLmeqrp3ZuazTVPTk3YszyJLatnLiI4iVUVrxjAjIYKVC6jblPUcpL8kwatYja5DrjOda
	 DcG3F1IscqgRnoEyLvXIz/+TtLf4ENr/vDPIzy8ca2dK6MItCu8pLRsNJwL8COOomhYtK
	 Tz1f8hIgWiVCfFRRk9tZdGO1HHIchs+XOAh4ZrdaziGGSktSw1qnWR3PuP5u5/I2Vlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pHoGsRuH;
	arc=none smtp.remote-ip=209.85.161.41
Received: from mail-oo1-f41.google.com (mail-oo1-f41.google.com [209.85.161.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F04D606A330
	for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 16:49:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F04D606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pHoGsRuH
Received: by mail-oo1-f41.google.com with SMTP id 006d021491bc7-717080a2d50so1483433eaf.0
        for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 08:49:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797007756; x=1797612556; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z1T9rHVfS5D3FC+BJOtynV5uEujPCuJ4oTq6T5KpuEM=;
        b=pHoGsRuHd+un3cHVTLczmic9IZKqDemLpSHygVYxnrRzW33mJUa9RsIGm7X4DtkgXd
         hYPVPxAAz4Mj6X6OVmWdt01Ryx6ondoNfL2n6p+nywg9jMu5sVH+inlQ7bjklmJ9eg9L
         r1wwR4MtC+yCBY/Ewjr0622yOBDqVN8XrpLlFwVdMekmzlDapsx153FotFA8R7ynnQ6Q
         YuV6PJkgO73kDHXDWsZd9uH4BZpd5ysI+mTryzufTGFyiqakDduHgeh0GSFJCHHUp8YS
         EjnAlu9R2w65lGf0rWByuIG1Ec8Fw729S5mZ5blWWfao8Ojjv3lKDVhIly3KtkBEUaCB
         RlAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797007756; x=1797612556;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z1T9rHVfS5D3FC+BJOtynV5uEujPCuJ4oTq6T5KpuEM=;
        b=QM3kI2W1kbIPW2pY7LGHUr35QVF63zBOWYn2pi9Kx/ucg61wksi2zVAJB195FTooUP
         R3vcUYyjEUAsm3fOfhuCVuCBcStMxUbYP8VYxMVhTqapCTJyFU/PwPaFjsqAd4+H42iZ
         JrU7frlUMAA0kVkJva9qBh3E/4YLwM9uydSbJOh1P4iXzdCVdzX7HleXD8ghYYP+qnjP
         QXtUMIUMcNn0mDwaN/+BDBEz1BspqbuANr6DjJ/uwcj2OWl+wzjcvdusL7yFdgW0wv5f
         f8iCCUtyXHr4d5WN7ebV/IKBjsDn+MOosnPUx14zDb2eFZa1Cwoul2V/7Vthe0tARcN/
         YmOA==
X-Forwarded-Encrypted: i=1; AL+hErEO3MGMPReinpx+WCExdsI6OC+mE6uHGJ/OY8Irv6i428xeqRv3u22yLzZ6notl0kppNN5Osb9XrJM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+YNjGM/2jb6raWb/6LhJOYKzKdYdxf2pLYY8MrboJUIrdXOCTd
	SRnbXwThBqrj36Blm7i3pEH7bHcIMW4k0EFvXij7QXBA8yOB3RwECWyJmKCAK3oZgNY=
X-Gm-Gg: AZFdTZet6CqInt0XwQN1q+twVgheZAXgGrpxR3KG47d1/zJF7J6j7r9g0GYrgLlKIl5
	KT6Lr7nYKBfdIzTXMWSPFjGo5ELFfid40xtiZPG/xw3pIvZTORXcqFczPtf3WhRfYmGTpTbSvTU
	GRt6u5sFZJ2JI4VPSq+x5z/yDHgMQK9IWC3G4xyQ0qh1KvdBAkj6PKKBwXRH2XnzpQ+mdI+afUA
	4MlGQo34MAjS/UX5WdeEiVh94si2JzfFtPSJa4oYPxX7GSBayJnwrZiMdWCmkuTyPkEXVVt+m+b
	cdNyBNHRg9T1vJ0Ep1LtWqLlUAVnizE06CYreOmRg81aP3de3qxgDqLNX9HTAfBq7FJqApqCAdT
	qd5ttYHMiIivR5X9YOvDDZt66OB0jqi5kqbzXhvO0K6UQSstkKSNXzWosVNAqb/AQeiJXgZXyDY
	twVoe12qCsPfOWAvNqsTBLSYljFO0yS0eJUzRLyZGulMoDUrLuhQHCDj7RM1o/kIk9ekY1Wjo8y
	uu08+ajIhsFUf4gX040ZkS9zn9P9e9IvKRgCbTtQeD03Zwf7zvTfsWJcK0eaH0ZWxJKbO7x2Bw+
	iWrYiW/bpUBFEKUXPTQ/gd613Z8umsiOKQPUUWIJ6ynn/DGgm3TIe4rja0Kpn+a36KaONDmQcOq
	TcHI+9LBsZPRUFImDjLSI0edZo/DCr552SEm6X/nS/t1sHvIxvDmM2EU9TTTjMqA9RSBY7ZS7Cj
	Ig3rS1kBCWOibqUCksQXQ3bzDYioJxTAwFPUuK+ZYjhmYzpyXVc/XoVWVUfvQgkTH/Z9C29hnPz
	U8=
X-Received: by 2002:a05:6820:99a:b0:71b:d6c4:ac9b with SMTP id 006d021491bc7-71c4cf2a9f1mr2478129eaf.40.1797007756256;
        Fri, 11 Dec 2026 08:49:16 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c507906eesm2331352eaf.7.2026.12.11.08.49.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:49:15 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 17:17:55 -0700
Subject: [PATCH net-next v7 1/3] docs: networking: correct the PHY
 statistics group name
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
Message-Id: <20261210-submit-acx00-phy-stats-v1-v7-1-d32bb6de5669@gmail.com>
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

The ETHTOOL_STATS_PHY group is exported as phydev by stats_std_names[],
but the ethtool netlink documentation lists it as phy. Use the exported
name so the documented group matches the statistics string set returned
to userspace.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
Reviewed-by: Andrew Lunn <andrew@lunn.ch>
---
 Documentation/networking/ethtool-netlink.rst | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/networking/ethtool-netlink.rst b/Documentation/networking/ethtool-netlink.rst
index eba226c79ec3..8659761ebc69 100644
--- a/Documentation/networking/ethtool-netlink.rst
+++ b/Documentation/networking/ethtool-netlink.rst
@@ -1665,7 +1665,7 @@ the ``ETHTOOL_A_STATS_GROUPS`` bitset. Currently defined values are:
  ETHTOOL_STATS_ETH_PHY  eth-phy  Basic IEEE 802.3 PHY statistics (30.3.2.1.*)
  ETHTOOL_STATS_ETH_CTRL eth-ctrl Basic IEEE 802.3 MAC Ctrl statistics (30.3.3.*)
  ETHTOOL_STATS_RMON     rmon     RMON (RFC 2819) statistics
- ETHTOOL_STATS_PHY      phy      Additional PHY statistics, not defined by IEEE
+ ETHTOOL_STATS_PHY      phydev   Additional PHY statistics, not defined by IEEE
  ====================== ======== ===============================================
 
 Each group should have a corresponding ``ETHTOOL_A_STATS_GRP`` in the reply.

-- 
2.53.0

