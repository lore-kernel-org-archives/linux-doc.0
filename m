Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797243495;
	b=McL5ZYTcb9QqBxCCSZth5H/UFXOo8ApxWRClwu/FTHwOuWTnqIgGLWy9tilJM4b5iYZ3
	 F+2Rq2w0xYLsHO4l6+R9BnjMK+sqUNxC2A+Pf3k1zndUuLhCzOU2qsoO+TKJki3sRUjOR
	 4anQ7xP6C7t1XBuxjaeJXbWdRT/mJwJyUmZmH1M4cK1op/LiscVjjSVJKcKMJgzM8yBsM
	 kXlP1CyG8A7vkZhgXaI2gvIm2kM9Q+X/Ts//nGyx2f1Xgy27FniufoqOroogy27MRZen5
	 54poJS/0VFcOKd+N2nmd2K3y7yowRNb6iUCT6G3CAjIR8gVXrFvTi2KB3NUwlaDnfXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797243495;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:To:
	 Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=D81MUROCRuypBmxz8Q6k+xx+mELgQDBopD+fKxcqyT8=;
	b=NH4lxaqMJXvEweY0A6qQxsrRGDJWUE1VTpPoCRnXuxYw89cyrM3om9RdbIN0uOh9Cu2U
	 GHbgb9bYvco4gK6FJLvdiUG5oMhN18C/JRIoqxBUweFmIjYjuUsSkb9An2ZFGke5Tmgcp
	 deOFuWs6JUnbP1kBTV9bofhfga00rPfPcVJLAtozquy3uKYcdyQdtNqUMWIO9yQ2qm4lS
	 q0J/UvhAGYwuyG766wc5XVYTUtGqbkHL1EYL4E90LvMxshvLza2IN2QFrX/X69nkBz9fi
	 V5Swa4vbvkVYiSLNliXYJ0G04GyVaPNz+Rf1nm4m0Q6KULOfxxaeb9b9VyrjfyuQdqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=kEUWmF8r;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F876606A31D
	for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 10:18:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F876606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=kEUWmF8r
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so2411074f8f.0
        for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 02:18:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1797243493; x=1797848293; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=D81MUROCRuypBmxz8Q6k+xx+mELgQDBopD+fKxcqyT8=;
        b=kEUWmF8rodK4gGOFfMVX8QlRhYbBfhUHL9tkNj7ZM4rdWXfOv09DVtPjFF2XchCb2l
         EMG5L0FXYyykUj7FMIzf8iU7wCiwV+wqEZgXCbWbJ7tJt0YJ+6NFtsHaq+fgxrxrODWR
         0QhwpauH6YqbhfgT2rjeJywXtRZI/sXAdmE1OCtao3tWo+TsgerF2jPACv3Vdi4x5UBd
         Wf/tHHIwb2Zn3xqRfm+fqxRsJVZvA1JwVHccpcJLQFO9TewY+HXgCjjaSxPc0nv7BX9f
         daXBb0GcQzK6iLsW0zQ/0exgVFbdlpv91S8jdTcb+DYuSR/djbBTrZFDNIE3DQEUy1s9
         qBqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797243493; x=1797848293;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D81MUROCRuypBmxz8Q6k+xx+mELgQDBopD+fKxcqyT8=;
        b=PrDjcifJZMdALaxxRwwau/1ws6B8cPD0zSyXQ9dnH/uqsfS1rFoINuI4vjwddQ5+/x
         W1MVoqAG5YCxCbbtwVfhaQ8kKvnJ564JfTX5fq4e40T73W7O5uxuKTWEJJ1aChDTg2Oi
         t+WITHLAwt5VWZ6MeCAV+Lv13x54OYQ9QmOeR384/2BJnTdRRMap36PrydTqE6jOFlmV
         bAYBDo7Z914ID5Mz7YEGz5SKTdztAAqjfko19mx3wXHDibrPW7gg135oz4eCzF9ukuvM
         KuX+/CGawOifoxUUx8VEEY32BoOnlEx/M0h7jcSzmyqr6tntaY5t0FAL8w91XWIOZSxc
         UMIg==
X-Forwarded-Encrypted: i=1; AL+hErEkj9HdxSoY4s9btbK+Nso7aPLRo29e8dLk6ABU+8Di78PUEJBYZw7sPh1qK3AzXRWqbToKfuOZzx0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHZmJwRWhy3l7mSdqFMD050zQrIXZWaJiQ3S7gDNy/xKG9zsvUA
	Uz7MHbhIDuPrJUSnmnv7pqO+3Bp10FC5AJcUckBWRL7Yj6LQCTyzpKzefhpIpkdKUQI=
X-Gm-Gg: AZFdTZc62NUhegEJKxWkJLP15P8MUtEwqyhgomdk38zPtNfTcbqqZDIrXEfj1gdWEbJ
	OQcFm+u9IoS+Ry6Itdkmh/cu2TYa0kBvxKOGX20BppVntbkOsuglh/4iHoItMS3hiF8uXeXns7M
	p/R0DpEQZGjhPEbVtG7F9SZQfLi99Ei9WE/gclPwhLUfyd407BgD4JQ82gueRpBiamepK+4LZqv
	SH/E8ePzdf5Rhu+W1mbcz4TVNlV5Cd+8tT3xmLkwkt3DdcamKDM5IQ5Meb8mz/KtZQadc24WV2z
	TKrq0FByOQPIPpaYt4IliVSJcTkM19s/L+EYBBYiBf0ZaoV9Em0Z99oBLTLhTnzWwouz2i27FFK
	v9Hj+JHp18EFoxzYCU1cfQ66Z637TefR5HmRtMJL3wDbuSkjWGQcewSQ5EBzNL9U9EugR1t8t3K
	3tw+bKorvCaHipbdhPwFBgCJGzDE61km1roXmUM9RLC+aUj2XQXklw8OCmHANFF/N4dkcFdHHUo
	8DEwU2QGljtl5WWvG7GpWoUftR0rWtW0Bn3Ueyau96L5+K/yp3yzWIbfofq8ADYkS9O45Nqbfhe
	iuuk4LwOfEUup567BrTVldMFM2rveT1i5Xu5oSkbfI1xvOVUv1IZEQilRPo=
X-Received: by 2002:a05:6000:2f86:b0:4c6:e973:cf27 with SMTP id ffacd0b85a97d-4e55a7d9490mr8641607f8f.35.1797243493272;
        Mon, 14 Dec 2026 02:18:13 -0800 (PST)
Received: from [192.168.0.161] (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c2093e1sm8500751f8f.20.2026.12.14.02.18.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 02:18:12 -0800 (PST)
Message-ID: <a93fe25a-e455-4a31-af17-cee167cad4a8@blackwall.org>
Date: Mon, 14 Dec 2026 12:18:11 +0200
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
Subject: Re: [PATCH net-next v2 1/3] net: bridge: mdb: notify switchdev only
 when a group is joined or left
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
 <20261211-mdb-pair-v2-1-fff1f724b311@wizle.tech>
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <20261211-mdb-pair-v2-1-fff1f724b311@wizle.tech>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 11/12/2026 19:18, Anatoliy Oleinikov via B4 Relay wrote:
> From: Anatoliy Oleinikov <admin@wizle.tech>
> 
> The bridge notifies switchdev of a port group not only when it is created,
> but also when it changes: on a replace, when an IGMPv3 or MLDv2 report
> changes its sources or filter mode, when its group timer turns it to
> INCLUDE and when its (S, G) entry is blocked or unblocked. A host join
> that is replaced through netlink is notified again too. Each of these
> reaches the driver as one more addition of the same MAC address and VID,
> while the deletion comes once.
> 
> So the additions and the deletions do not pair up, and nothing can count
> them. DSA counts the MDB entries of CPU and DSA ports, and an entry added
> more often than deleted stays there for good. A driver whose multicast
> entries are keyed by MAC address and VID cannot count either, and when
> two IP groups share a MAC address on a port, the deletion of one of them
> removes the port from the entry the other still needs.
> 
> The MDB object has only the MAC address and the VID, so the changes do
> not concern switchdev. Notify it only when the host or a port joins or
> leaves a group, and send the changes to user space alone, as is already
> done for the offload flags. A replace does not add the entry again, so
> keep the offload flags it had: user space gets them with the replace, and
> an entry whose offload failed stays so until it is added anew.
> 
> Suggested-by: Jens Emil Schulz Østergaard <jensemil.schulzostergaard@microchip.com>
> Link: https://lore.kernel.org/netdev/DN4BH0TO8KZ0.1PCZKO375ZQNV@microchip.com/
> Signed-off-by: Anatoliy Oleinikov <admin@wizle.tech>
> ---
>   net/bridge/br_mdb.c       | 35 ++++++++++++++++++++++++++---------
>   net/bridge/br_multicast.c |  8 ++++----
>   net/bridge/br_private.h   |  4 ++--
>   net/bridge/br_switchdev.c |  2 +-
>   4 files changed, 33 insertions(+), 16 deletions(-)
> 
[snip]

Separating membership notifications from state updates makes sense.
mlxsw already refcounts per-port memberships by mac/fid so duplicate
ADDs matter there too.
Can we keep explicit REPLACE as an offload retry? For example, add a
permanent MDB entry before adding its VLAN to an mlxsw port.
mlxsw_sp_port_mdb_add returns success without programming the entry,
and adding the VLAN doesn't replay it. Today REPLACE after the VLAN
add installs the entry. With this patch REPLACE only notifies
userspace. Retrying only entries marked OFFLOAD_FAILED misses this
case because the first ADD returned success. A retry should reuse the
existing membership without taking another reference.

Input from other swdev folks would be helpful.

Cheers,
  Nik


