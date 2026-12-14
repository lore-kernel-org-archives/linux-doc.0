Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797244109;
	b=3T0WqvZinKLR1OwLKIAXyIC/enXLNH51au8I2PHO1EJMS7+S0n9xKKp4BAMfjryW4zgi
	 4d+ito5KLEek1jNJu3C/bGP8qbEs9i0hcJq2H+Vxd5UU1Lv+aidoUJ9eWnbamUPiZu/dj
	 kE+KcUl/VpSpJHwNG7LVXJLlzdgz4DYivRMloDQsKLaqrb80KaRwKvamzmc8WVCtjs4uz
	 RnfIJTUE6Z6v+0b89VgYp+AHuSC/oVHT6VIsmiJLb1N3VYP92Z97iJoM6uSbXXNhJCkRW
	 Pdoj/rImOxliTggsvptxk7z++LOZM65ax0+Ir0sNGCAROujXtHNHXm7Zxn/987h2gIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244109;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:To:
	 Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=2WWQZ960PkcWkEtauMV3MDjrN0RmcBfpvhn82vA0QUY=;
	b=AQOZ+hTdSwWGVQdUU4f6T0ZxcPeaPW1Gk+lGUUuk8LOdC4PTUyzCIbd3sdJ8v+jrlK/h
	 26Tuv5aPow4jxGjFDHtOPNp19xNkHn/bXc6jHczlZyb/y5XK8OMtBQ4YFJ73gThXkA0eK
	 f0InAJBeDGLuyZ6q3f8i5o/c3NocnnYjnZsieB8NH+tLbZVV9Tbmh5Emt74GSfJrQ1/2+
	 7lXu4KpGNXuIJG+rPiK/yo984eRPDscAEkBn4OeT/BJBfAekbIu6B5J4sYqlaIZzEeIGG
	 H2hfER6xNl3XFrUjvKX779bTVHRS0tleSLSIdTBpJYJuGUFuiAhZybLzixgD/EqNp9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=fh2VJ3gW;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3138606A327
	for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 10:28:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3138606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=fh2VJ3gW
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso2383358f8f.3
        for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 02:28:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1797244106; x=1797848906; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2WWQZ960PkcWkEtauMV3MDjrN0RmcBfpvhn82vA0QUY=;
        b=fh2VJ3gWNXyrQjOnGWV4jHkkSFYn76FuSHPABTFMqASIubU2cEoAdn5c4EGSktlqeP
         m5+6QVcUkdfOvdp/wAImtRrTWwPy6uz6fQXfiK54QpUpLL0fwV34xDeR8DIzANsK2MSR
         7M2PQFg8Xsc7vexv6eV4Niz5u1WPQ8KMJ7rU70a6k7sONeKqAUXLpsxHhN3e1e14nmOy
         u4uNHOpxgO1VvbZtc/gXTCGlnb0EiZ8Ds4UNVlUT1NKyq5jbWVbixNGiXLhFS8qrQojO
         7njCwDuR8szCmYB/lbCNokoa3NHLywmjIOp5+mWfJCYZrelRlOPmW16AL5rADfMFKhKL
         RxJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797244106; x=1797848906;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2WWQZ960PkcWkEtauMV3MDjrN0RmcBfpvhn82vA0QUY=;
        b=KaoGaBCFGS2nENOV1Qtm+FXWD9xXVoCD+fjkFKd3Cx8esGTFS+1L1qOSIqtO2Fcvey
         6X5bkmfv5GkKOiUMrO8wglEC4+dtSPdE7F0OByQbBQ51S1HD83RQcEdihG3pQKXDJsu7
         ktAUIRowCBza50bpcw/WoBK5vpZDm+BBub4JpGWaZf1ZVtHnPzCrxmNHCaZi8OzSFyaz
         8RKJDQ9YiMFY7WldAfNvcyAeD8P/SYQosxPOt4JZ+l8+g99RoR5oxj/e9nNXQ6U2K56N
         tL4QMGLGzm8Ab/+A0qeP0dnQqESwXPWIsgQnViiaPMqLS4h5O9sCvcqPsCrptHpGrJaT
         SpHA==
X-Forwarded-Encrypted: i=1; AL+hErE4F2kvGEVq5O2PFPeys93KPW8A+PP59SD/43xieU0rKRuY6W/eUmUbon1Lk3J03eW7l5E2qXnpjq8=@vger.kernel.org
X-Gm-Message-State: AB4q+uE9t6sCMQuuuJ6BQobC3jWIbfQjcxVjxkPEBgn8FA7S4u48yeWw
	tUdYbefZDqyHw0jnQNp/wsjc6lgIb5mdh6K/pzT3Qwt+I3lRisBjbO4eJ2nA7zEU8jY=
X-Gm-Gg: AZFdTZeGaWF2ex5Z/GdnHwGiKhCRVSM7vtv0ZHjBcfwebNCv7ZOuN3hvo91u13Te45C
	SnveOz+wd1WExicnriS+316IJe2PyP0Zl5iaUDG8wObYfNUt5mHWa2LvrWeLCc7E3jemazuF1EU
	nYsec6Zsv8S7+XPpN3GvykFORHhs7Z+iRUyyXRcKbEKDaogW1n6PW295SHmWVCn196PFvK3qX07
	iNTK1UBzTaxkwnP+U6oF9X+NB2nOJWnCJ/HrkGweQpLuuOTIDMLdt7lVi2PHhsxO3v6SE6dLn3q
	TjQ+1ByHJYlTNFfALZslpQu1Tp9/c9dtjvlb3XS9HisUIiojGDPqXrblPQcyRrdMiDo2fFEVL6T
	FzVvrDhh18Q7ymv4tQKOsWc5e00X84YbnQid46aalo4LckGltl0NsqBPrWdoiud0ZZcaOe849wn
	kWlYJrZd1L9v3QO4/zEGF4DIO7HAm1QcFqHGu5tnXODuj87ogfThUy7VZsZWxuV20UK79lt1q4j
	wG+M8IZyBi/IRmvxIaXQxmEaPoLkplMdE6ZpNWSWduEFTLyrMJnJpDMKUpEQxbXMr+jnrYRmwd+
	QiiOyxxVGsSxXdg6xuwIoQdULODVTZW2rRa9ewP+3SFJ50xTNpA5fPDeNl0=
X-Received: by 2002:a05:6000:1aca:b0:48e:5d33:da5c with SMTP id ffacd0b85a97d-4e557100470mr10205419f8f.1.1797244106390;
        Mon, 14 Dec 2026 02:28:26 -0800 (PST)
Received: from [192.168.0.161] (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e646d48d00sm9256548f8f.0.2026.12.14.02.28.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 02:28:25 -0800 (PST)
Message-ID: <f407db7b-8702-4665-aa7e-a94f32a0c349@blackwall.org>
Date: Mon, 14 Dec 2026 12:28:24 +0200
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next v2 3/3] net: dsa: count the MDB entries of user
 ports
Content-Language: en-US, bg
To: admin@wizle.tech, netdev@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
 Ido Schimmel <idosch@nvidia.com>, Andrew Lunn <andrew@lunn.ch>,
 Vladimir Oltean <olteanv@gmail.com>, Willem de Bruijn <willemb@google.com>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>,
 =?UTF-8?Q?Jens_Emil_Schulz_=C3=98stergaard?=
 <jensemil.schulzostergaard@microchip.com>, bridge@lists.linux.dev,
 linux-doc@vger.kernel.org
References: <20261211-mdb-pair-v2-0-fff1f724b311@wizle.tech>
 <20261211-mdb-pair-v2-3-fff1f724b311@wizle.tech>
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <20261211-mdb-pair-v2-3-fff1f724b311@wizle.tech>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/12/2026 19:18, Anatoliy Oleinikov via B4 Relay wrote:
> From: Anatoliy Oleinikov <admin@wizle.tech>
> 
> IP groups that map to the same MAC address reach a port as additions of
> the same MDB entry, one for each group. DSA counts the entries of CPU and
> DSA ports, but passes those of user ports straight to the driver, so the
> deletion of one group removes the entry from the port while another
> group still needs it, and the switch stops forwarding that group there.
> 
> Count the entries of user ports too. The bridge notifies switchdev of
> each group joined and left, and replays them all when a port joins or
> leaves, so the additions and deletions pair up. An entry whose addition
> the driver refused is not counted, and its deletion on a user port
> returns -EOPNOTSUPP, as it is not offloaded there. An entry the driver
> fails to delete from a user port is dropped all the same: the bridge
> does not retry the deletion, and the entry kept would hide later
> additions from the driver.
> 
> For the same reason, a user port leaving a bridge deletes what is left
> of its entries there. The deletions the bridge replays do not cover an
> addition that the switchdev deferred queue delivers after them, and an
> addition replay that failed partway is not undone.
> 
> Signed-off-by: Anatoliy Oleinikov <admin@wizle.tech>
> ---
>   Documentation/networking/dsa/dsa.rst |  4 ++-
>   include/net/dsa.h                    |  5 +--
>   net/dsa/port.c                       |  1 +
>   net/dsa/switch.c                     | 65 ++++++++++++++++++++++++++----------
>   net/dsa/switch.h                     |  2 ++
>   net/dsa/trace.h                      | 18 +++++-----
>   6 files changed, 65 insertions(+), 30 deletions(-)


The alias bug remains if the first ADD fails and a second group with
the same MAC/VID succeeds. I reproduced this with dsa_loop by deleting
the first group removed the driver's entry while the second still
reported offload. Replay can also undercount when one queued ADD
suppresses two groups sharing a MAC/VID. mlxsw's existing mac/fid accounting
has the same ambiguity. Also skipping DEL for an untracked key introduces a
cleanup regression.

The flush also runs after BRIDGE_LEAVE on join rollback, please flush before
the driver leaves and account for shared-port references accepted during partial replay.
  
Two smaller points - reverse-order teardown can be quadratic under
rtnl (also flagged by Sashiko) and the dsa_mdb_del_not_found comment
should also cover a user port DEL after a failed ADD.

