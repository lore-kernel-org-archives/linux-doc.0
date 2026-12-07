Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796674674;
	b=4yviqpjtBpxWxpbQh2pQ32o60/Xcyt4OV26kTzqFmxv6+l6VKDcsnjKBwG+5vE7e3wZL
	 UktJYhab8uz7qyvFNs87IbTPJVRObyQA1kcdA+h6oiiH4VYjWVs9jdO7rRdLwMRLRcD4a
	 PKaWNIqzIa5cy/IBeJvRBY0DANhCLrym7XVSwz82PjZsuRcjQdl6+rCGFOm4Cren54s2c
	 rIx+3oyYv0WA/Us/+3scNHlA2P2WTNXsQQlOxjwSOB2uqMLz1XF+0dTloTOsW9N5QIjdi
	 YCmIfetxYYNimkQikD4Cojut72SlKyg3N07V5VKe9Mde43vaCW2sCFZt7U9nxns27nA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796674674;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=3ajScTwqwSb5CNhPmz1kQVAHIf14P2fL7Eq4jHGYM3I=;
	b=s5jnk6grKzlHWa1Db9MB62cBjEWMqB+Gr3QZrgp4/NgL64ZuLCnjlXcWT79kxDTDaoHm
	 3tBENsJTcXJ1Q0rGTAKFI/hwEvPgQLA6rDnh7T+bTU+bMZLU2yWYJ5IKOdyVHKp2rWj1x
	 X+OXKQh1lAJUOci9xD5hf+XBZlWDAYhESqbUapBZMaiEXLJIkppWRfd1mvSrB5Z/ab6os
	 tX5H1osyxcHOZoYNQAL8ZbvhSPbbz68OTtr9LiunjQVIVvNNTom6C1Cs2+b659xIBuKxu
	 2qN99iU84JLCJoGo17A6sPq0/YDFMqM6rQpcIJJRmQja6DQ47y8YmGYWFy1VZRoINbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudflare.com;
	spf=pass smtp.mailfrom=cloudflare.com;
	dkim=pass header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=GRD5EH2K;
	arc=none smtp.remote-ip=209.85.161.48
Received: from mail-oo1-f48.google.com (mail-oo1-f48.google.com [209.85.161.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1218C606A31D
	for <linux-doc@vger.kernel.org>; Mon,  7 Dec 2026 20:17:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1218C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=GRD5EH2K
Received: by mail-oo1-f48.google.com with SMTP id 006d021491bc7-71ae5389c00so2318511eaf.2
        for <linux-doc@vger.kernel.org>; Mon, 07 Dec 2026 12:17:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudflare.com; s=google09082023; t=1796674673; x=1797279473; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3ajScTwqwSb5CNhPmz1kQVAHIf14P2fL7Eq4jHGYM3I=;
        b=GRD5EH2K3iwuk7pwF6tnihkY8lwLvEM1VFhjkP62LUZfBqdRV24byg5oB+hSavVzG8
         tB0ZJOETnBne70HyVp6R0yneRgYEPl7CPOkY+01RoL+ofev13hyP2mfK/5znr9D3mAZ+
         RPrSENibWg36b8GZ2ZzR7bnYFNuNB7K9LGMUM8bKgn6gxpLpRwbcvi5l4KdhLx/9ZZAb
         yW8g6qTdSGvY5XevfC4oxa0FTgln+ueoxjXkwD1NPwv6RjyOexhco2wt0OaXuYE5TdGO
         8muHotQpj6kRsFbbcnig/RN8UPyf7JlvzhOsJqBCTuJct3Mb6eam2mK7Qf/81r+96o8f
         nFGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796674673; x=1797279473;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3ajScTwqwSb5CNhPmz1kQVAHIf14P2fL7Eq4jHGYM3I=;
        b=G/Btb34GBypC3hBeR+nvP/RaJQ4rcUPztyDfIVtBm0gzXcDOFv4Nau6lI35aHBQzmF
         B5Tf15rVBsg7uzb4E2VAnInJmUn7KmIf3e2Av86hBXAEDRN8b/I+WnARKrxb9kX4Bg4t
         77LwHgi9ZUOSYGSLpiBy5s3mcpQTUDCwHeq+LXpDZC0OkM2v/yeAmdF+gyfqeTRd7tWI
         4mvKhFwcbv5rPzXThRaiyEg73b2F96a6rbgLgFdr0cVXPLd/QitvvO6wuEeuUJeCvcIH
         Fbtbgg6zgRigj8ZymPIckWEcjeGC4I/7UjH1CjcclkwLqLzRlq/4Dityn/5ieKFQ8whp
         pzFA==
X-Forwarded-Encrypted: i=1; AL+hErEdX4NyoMvT8RkUN4fG1+UBdIaQOlmibEchaLHPN4/yaqk/vIXrpS62ZOQtNzImRPdPLwXUp2lVt7Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z9M4+lIXMJm3WFU+1ZbGgQYnmpN2RFCHx+PjmBokPsE5OXqapX5
	Hh8HX7pLE7zNxQx/Fkt9s6X0BTltS0UpZ9+W+xtCMfatWdQAM7FXIm/I6ZXKFuYSVJA=
X-Gm-Gg: AZFdTZe8DaP4NoLh1czDHIGCU5JB07R1HCFDV3ruOQnaxas0dwRNhxRzL/WLOvz9Cj6
	yxzJW3kg59D+4uJ+pO0U0XQ0K+njeRrn8Y7rS34/gzkvwod46WRz4nB+qoQ8Xd7lD2i605afzyJ
	73xrghlXf3Nd8ubrjGlmqpH5Xf8ie+M+ozz+JKrqSAERI+dyUB9wGPWSFCy8zkllgOTiQmauVH1
	nHEs51SnksrIF9bO1wQXtwPRtjT2vAGc0YQiIb9HBBHKPqQ/NKrZ5W+NDJJO5IpxzhPFt6xogyQ
	Y0EskoKR6cc+u5rO/MhkcqEo42C1Kb4Wab1b4wEK62iAr70J/FqGDYmA1XAmC6fFxd7CBxf7pAW
	2S3VK9PSWNtw+RBq1DIplSFSO5h/ORxoNyMy6o3i2P4zjKIR4uVJF4Fz6ZCI8ww8EkCh0zRPTD0
	m+rRD0a9yE3SrYFyoz+U/lBCNlQxETE/dd5EjIw9tscP02hlEelggnzFz4GU/cwtkGnyfg4EbSI
	Ll918MI/qjEI1GazKSffRlmjOer5s61vQoxcEqP/EY4mtZjirNywjjV/oz7XCEanECTwUkCX8+A
	GpE/4CKzgVlf580t9ERAt5Hsk0aoBBOA
X-Received: by 2002:a05:6820:8917:b0:71a:e4a8:bed3 with SMTP id 006d021491bc7-71bf22c12a8mr7259674eaf.77.1796674672937;
        Mon, 07 Dec 2026 12:17:52 -0800 (PST)
Received: from 20HS2G4 ([2a09:bac6:bf21:3064::4d2:5e])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71beee02c30sm10980890eaf.0.2026.12.07.12.17.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 12:17:52 -0800 (PST)
Date: Mon, 7 Dec 2026 14:17:49 -0600
From: Chris Arges <carges@cloudflare.com>
To: Showta Ishizaki <zakinko@snowrabbit.org>
Cc: "Michael S. Tsirkin" <mst@redhat.com>, 
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>, Jason Wang <jasowangio@gmail.com>, netdev@vger.kernel.org, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, "David S. Miller" <davem@davemloft.net>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, Simon Horman <horms@kernel.org>, 
	Eugenio =?utf-8?B?UMOpcmV6?= <eperezma@redhat.com>, Xuan Zhuo <xuanzhuo@linux.alibaba.com>, 
	Richard Weinberger <richard@nod.at>, Anton Ivanov <anton.ivanov@cambridgegreys.com>, 
	Johannes Berg <johannes@sipsolutions.net>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Paulos Yibelo <habte.yibelo@gmail.com>, =?utf-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>, 
	virtualization@lists.linux.dev, linux-um@lists.infradead.org, linux-doc@vger.kernel.org
Subject: Re: [PATCH RFC net v12 0/7] more virtio-net csum hardening
Message-ID: <axcTz7ExI5fDrrwi@20HS2G4>
References: <20261207.rfcv12.87594.0.zakinko@snowrabbit.org>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207.rfcv12.87594.0.zakinko@snowrabbit.org>

On 2026-12-08 01:34:20, Showta Ishizaki wrote:
> Michael's series again, now v12. Patches 1-4 and 6 are his; patches 5
> and 7 are mine. v11 did not link with CONFIG_PACKET=m, sorry about
> that. The other changes come from Sashiko's review of v11.
> 
> Changes since v11:
> - Rebased on net 6902a2bb708c. 7ea2308ccebc changed the conditions
>   around the two pskb_trim() calls that patch 2 moves.
> - Patch 4: has_eth compares header_ops->parse_protocol with
>   eth_header_parse_protocol(). eth_header_ops is not exported.
> - Patch 4: skb->protocol is put back when validation fails. On an
>   IFF_TUN device, a frame with proto 0 in the packet info header that
>   failed validation went on as ETH_P_IP.
> - Patch 4: af_packet reads dev->header_ops and dev->type once.
> - Patch 4: on a device whose link layer header is not Ethernet,
>   AF_PACKET no longer validates; the checksum is completed and GSO is
>   dropped. On an NBMA ipgre device the sender writes the template the
>   outer IP header is built from, and a frame that validated as IPv4/UDP
>   left as another IP protocol, still CHECKSUM_PARTIAL.
> - Patch 5: with an odd number of bytes between the outer UDP header and
>   the inner transport header, or with padding behind the datagram,
>   lco_csum() gave a wrong outer checksum. The inner checksum is
>   completed then, and the outer one summed in full. A UDP length that
>   does not fit the frame is refused on both paths.
> - Patch 5: with a Routing header in the outer IPv6 header, the
>   pseudo-header takes the final destination from it (RFC 8200, 8.1).
>   Type 2 and segment routing headers are read; a packet with another
>   type is dropped, where it used to leave with a wrong checksum.
> - Patch 6: the netns is read under RCU.
> - Patch 7 is new. The validation dropped GSO packets with NSH in front
>   of the IP header, and tools/testing/selftests/net/nsh_gso.sh sent
>   nothing. It is a separate patch so that it is easy to drop, or to
>   fold into patch 4.
> 
> I replied to Sashiko with what I measured for each finding, and why
> some are left as they are.
> 
> The two issues Michael listed as open in v7 are still open, hence the
> RFC: the inner packet of a tunnel can have a valid header at
> inner_nh_offset that overlaps the real transport header, and completing
> the checksum at input breaks nf/BPF programs that edit the payload and
> rely on CHECKSUM_PARTIAL.
> 
> For the bot that asked on v10 and v11: the issue is not theoretical.
> It was reported by Paulos Yibelo, with more variants from the people
> credited in patch 4. Injecting, through a tap with a virtio_net_hdr, a
> frame whose csum_start and csum_offset point away from the transport
> checksum, a kprobe on __dev_queue_xmit() showed the skb still
> CHECKSUM_PARTIAL with csum_start inside the payload.
> 
> I ran the checks from v9 to v11 and the new ones on the base, on v11
> rebased and on v12, in a VM. Apart from the changes above, the only
> difference between v11 and v12 is that a tagged frame that fails
> validation on a vlan device now leaves with the skb->protocol it has
> without the series. nsh_gso.sh passes with patch 7. The um vector
> driver builds at each patch with W=1; I did not run it.
>

Tested patches on an x86-64 system. This mitigates test-cases I have.
I did not test the UM or little-endian patches, for the others:
Tested-By: Chris Arges <carges@cloudflare.com>
