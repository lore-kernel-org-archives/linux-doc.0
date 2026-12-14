Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797243942;
	b=IKrZplwbm3CAuyjCzrGDWJZpNgTmRbjFAOb3osqKAInOGFlBS21iWqK24gSHUGL8+D2N
	 QHoqaXEU90y9DcbiOwD4cYJ43NJLUffxUGjQhLb8vO+CKiY+j4PBfwrJwoQrjXvtVlUMH
	 dF0DwYkZxjwwD11TZxtTQT0DldM1tvGBgvVrZnP/PYLD+cIO3AJf2UlY5RjWszsWfENAy
	 Q3EHt3YivhF4wtSK4E/dj5exKVVqqBTmjLt4P5qZu/FMU/rUcRDtxqnBZ+HHXCBGiKhvl
	 6o+VvEKJk0i/941vY0fdrAqgoxB0xiUDTp5nGnI/zYyWokLjMUlinuckwLdSyXVwGJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797243942;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:To:
	 Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=UG+6Kz36zst9nlSDRCP0Fbf6lLmQDKza9HiAtWkSXtE=;
	b=1gz10SgyuJRcgE2MF9u/jnRvYQhOWnN7mjfroCx0iWnJoWkTyExi4ZjrQbJFotiH/GO+
	 Xxh3I93vX45TC+K18XrQpOprSGq8m6UFJbdz7g5AwsNI68gw9AKKxkRQJ/KTmcjDVNEZA
	 3DPCcdzqUxwC8PcqZ9Phfd+bxwNslAEoE0JXfo5jwhNHJK79FDv9IVCog8142pZwwsFFl
	 AIJ6mH78w/GwHi5slQ5Wwnvhf+kgTjiSml54JD1s9N4AIGECohcEw8552shOOZkF41UBp
	 L5puokrg6jd9Mae/OaHEAdWn0hO8ZlHYKPwGFRNS8rwOyR+fotjj5akO9ERCc7bZrOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=aZNebqxT;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41585606A32F
	for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 10:25:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41585606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=aZNebqxT
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-492690dd5daso2387182f8f.1
        for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 02:25:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1797243939; x=1797848739; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UG+6Kz36zst9nlSDRCP0Fbf6lLmQDKza9HiAtWkSXtE=;
        b=aZNebqxTOIJ9nviB384dYefsVnv9FjkVakgg1phwOTqDaQfTcpswON0RDrF2eXG0UZ
         16VF/HKsuCujGGd88Q3/KfyTCKwcuNrRvZx9LBcCu+lJL5yx6h2f6QXCzdsrSRr8XuM5
         JeJD/eGNgdoc1uGYbGKqj61u8/0fX1y2fsQQK8/1kx+qbkTiWhKHxM6icof1FiTcl8Yt
         d5xgEr0mlKGSVWp0wNYkaCZAE51T8G6swf81w6qloeltkeq9u8YBWRAYPn2labP+nDvk
         PDqZXeIt8qieLfegOiCNY+K4nT+FFLBRzo1LCRrEaCRp+T/WPuDJVPrMy8r3p6AEu1Qr
         jI5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797243939; x=1797848739;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UG+6Kz36zst9nlSDRCP0Fbf6lLmQDKza9HiAtWkSXtE=;
        b=NQpL6TWa6JI7h4Dy+6ssfvsekuAZYIXn1IwPL90UiK4ubRg7ZT+PuvzGf4XMh9C66d
         kCPRZDhMsVgJT7mgXfa2exm+Lvcx3XpoDdet+osFl1UJyT/Teustwed1j+oQiks777Ai
         aokIJqWI/VNvRFDISjbLzjLIPlEnVDkD50glZSnoIyXj5nPEUZ/ITmDahOSXU2LwVKXS
         JSy4kcjpUc74zPIzKXthYBt+pHYm8ppXcJwR/ehw/61npxoeBz52Hp8yNIXcGV/e0zLT
         Qsv5hkq7LIlHx6sdL2qdf5VBJuw4CSDqdvrNCr4HueItzRtLktTI1GoQgJUvaRp+IsgM
         dGeA==
X-Forwarded-Encrypted: i=1; AL+hErFZFOXFLA2LKN4CAn/FqfiOHBcShZu2eJdtWFHsH+5RGHC2wm9YAp5nl0OX+du6l1WIZNDkR46ag9w=@vger.kernel.org
X-Gm-Message-State: AB4q+uFqq/oWiZeRzSxVykFOvGMCgcKuaQ1Z5+fQqxnvXa6Bsar58IHb
	QFCIcKoLqXzJoO9MofdK46FvAwd7l+kwfdHJVuVLYCmcaNrkrOpzkOvKmvYwMuq2200=
X-Gm-Gg: AZFdTZdyyXZ2IkFWF3qcrEsHJXmVukAXX27jNg6k2cqRfMs+/IwIOoZBDb0zB+EbIeV
	8sxA6QBfuS8+bFXwLBQL6k4ezzKK1mPiTbwVcRjNvOroaUbebk7BU6RlyfrhULNxdFJqznrGnyE
	M/vpMnloZ409wFe4Hnb02zlNESKPY0GBnXmpNMCOoMBf8/Ns1wMF+hA9db42HSkA1dAMKv4bDo4
	E3ARFi+cC9Jmad8UXqHkb0DGp7HvHw3fLxvbPniqZG7hTQnpW65BveHeUySretDutqsdwLUxcwq
	r7yvu/yB3IgQXAS2Juz7QlvFHytOl9U3ll/ObBM6oe5GvhIeM3w3rtMXmgetkKcp2Nvbthz/1JD
	Me3mCI0lylO64mxRTVgfvmfuGKOB/6QyvV28UkEJBp5EZMdiPI4XsKLV7hpPuQwGcbi+NVtPDnw
	sdJ9SUkaHxE2M5bioN1K0q4C/9T5Q8Yv6YIUgrw0vzJ4KAA5i+NMHULIAJkMxWgzaHJGOZLs3s3
	KnfRHPjqSuojDYQXdvulDtuiahmcIrqguV3wVUtHzOcq9K4Zw1v6g6L6Z2fn0NMdXOfjDL+Qo5s
	vPDr4wMk44Bis5SVWCP2/T7wwYEvlSN1L035kxNjKoVoehOrhfyBzOmHwsk=
X-Received: by 2002:a05:6000:288c:b0:491:da8f:7276 with SMTP id ffacd0b85a97d-4e5588f29d4mr8507094f8f.26.1797243938266;
        Mon, 14 Dec 2026 02:25:38 -0800 (PST)
Received: from [192.168.0.161] (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c209b4asm9261402f8f.16.2026.12.14.02.25.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 02:25:37 -0800 (PST)
Message-ID: <f3c31a1f-b250-47a3-94c4-370bbb49277c@blackwall.org>
Date: Mon, 14 Dec 2026 12:25:36 +0200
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
Subject: Re: [PATCH net-next v2 2/3] net: bridge: switchdev: replay the whole
 MDB of a port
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
 <20261211-mdb-pair-v2-2-fff1f724b311@wizle.tech>
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <20261211-mdb-pair-v2-2-fff1f724b311@wizle.tech>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/12/2026 19:18, Anatoliy Oleinikov via B4 Relay wrote:
> From: Anatoliy Oleinikov <admin@wizle.tech>
> 
> The replay of the MDB of a port that starts or stops offloading the
> bridge does not run while multicast snooping is disabled, and the replay
> of the deletions stops at the first one that fails. Disabling snooping
> deletes the port groups that are not permanent, but leaves the permanent
> ones and the host joins in switchdev, and a host leave later reaches all
> ports of the bridge. So a port that joins with snooping disabled misses
> additions, and a port that leaves keeps entries that its driver was
> given.
> 
> Replay the MDB also with snooping disabled. There is nothing to roll
> back on a deletion, so go on past the ones that fail.
> 
> Signed-off-by: Anatoliy Oleinikov <admin@wizle.tech>
> ---
>   net/bridge/br_switchdev.c | 6 ++----
>   1 file changed, 2 insertions(+), 4 deletions(-)
> 
> diff --git a/net/bridge/br_switchdev.c b/net/bridge/br_switchdev.c
> index 908f11c98a36..b9f653173a02 100644
> --- a/net/bridge/br_switchdev.c
> +++ b/net/bridge/br_switchdev.c
> @@ -715,9 +715,6 @@ br_switchdev_mdb_replay(struct net_device *br_dev, struct net_device *dev,
>   
>   	br = netdev_priv(br_dev);
>   
> -	if (!br_opt_get(br, BROPT_MULTICAST_ENABLED))
> -		return 0;
> -
>   	if (adding)
>   		action = SWITCHDEV_PORT_OBJ_ADD;
>   	else
> @@ -767,7 +764,8 @@ br_switchdev_mdb_replay(struct net_device *br_dev, struct net_device *dev,
>   		err = br_switchdev_mdb_replay_one(nb, dev,
>   						  SWITCHDEV_OBJ_PORT_MDB(obj),
>   						  action, ctx, extack);
> -		if (err == -EOPNOTSUPP)
> +		/* A deletion has nothing to roll back, so go on with the others */
> +		if (err == -EOPNOTSUPP || !adding)
>   			err = 0;
>   		if (err)
>   			goto out_free_mdb;
> 

Continuing after a failed DEL makes sense. With an injected failure
on the first of two callbacks, base attempted one DEL and v2
attempted both, but please split the teardown fix from ADD replay
with snooping disabled. On lan966x a port joining an already bridged
LAG can reinstall entries that disabling snooping cleared from hardware.
That can restrict traffic that should flood.

Checked also mlxsw, and it keeps the MAC lookup entry out of hardware while snooping is
disabled but replay still allocates a multicast ID for a new key and updates the
replication table. A failure there can now reject a port joining a bridged LAG
where base skipped MDB replay. Normal mlxsw detach already flushes MDB state
during vlan/fid teardown.

