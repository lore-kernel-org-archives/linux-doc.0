Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617019;
	b=4jeBK5EE1uFRAlZdUvXT4twfTYrXZmJO8BaUMQhUkn1488EieqKRBVISwx3zFicMHkiI
	 s2J9N7n0HyBzrPo9K7qHCxCxa5oHovOhgAT0oiUIQqNmSqHNeeGHPsCYHnULtR8Etu9yH
	 VTKG5bhAxZzW/tqwM5OFqGshJJmIiUz53E9wbz8qJ9LzhMmPO8GYuMcZCMtNzWrxQcK9B
	 l5ZbYjpIZJqbRsG61a93I102rHOGWOa3XiMpABiO16pGe/Z+sxGAqQ3aHgVQyvHRUOdoF
	 EEDWgvOJvBMQ76/eyU+wEElL9Fgr/p79/rnur5EncJAk8nC54jOV4+olaJqZ1a/HSmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617019;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=5DDo3hWN6gDwLyMALPXiRH1FJl0konvh+0dMfup6TKo=;
	b=D7isiXBIUEUUGw/fpYeual5wNv3RjnNyw4DSsg1R0pKsdxar5CvG1EBeZh3JvnHEasO2
	 t+xNdMXhaXtqb4Hff46Gn0dqnawBQBRYR7eH0DWfdw1znUYczaNfasI3RP4Fg0yiE58aD
	 7EeBOI/7/r08UyjzV5CirBdr8Qb8LuAtU3Faj4dWirk4AvuXBMM6dRUg0RNiTNFHA4H7U
	 tZozFHLqDHvQA8YXDsdMwiOMccON+NGry+ZaCylLGNCRW8lAEZagO/E+P+OSDWXE+hK6O
	 Xdss0uVomqCDHzdI4Pv96PxfUlbvLSpItneuLlxg8f1RABowqD4S6jX8gfPBPmejPDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kpmt5Jvo;
	arc=none smtp.remote-ip=209.85.128.169
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4AA1606A333
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 18:03:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4AA1606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kpmt5Jvo
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b7c85ac7f6so24244507b3.2
        for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 10:03:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797617018; x=1798221818; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5DDo3hWN6gDwLyMALPXiRH1FJl0konvh+0dMfup6TKo=;
        b=Kpmt5JvoOqhPwRznQvMxt7EeXsB92NjOs/YOIRnLN7B6gW5ds+pf3yYi+kSqFaBkEM
         DvneABsZcXr8MQAdGwbVX9ii5igU5MZkcRVfS4LXTDHjqjPqDou4A6YBoE1J/xWiILb4
         lTdg3NJPjL+lKmq6sSieJQ/6meo5TiGjk9WkR3ZAfGHCV9JqRc2dyGZXEB9KraiNq6P6
         UeTdeeAwWvRajhQv+NeMiouTvmG9GyW9jcuJ27dLLNpetrQULBmk4dDBx85abnfO29kF
         v7I8c8GY6jEDCv9Kx8U9dRFoMR6zVIGNAMlUmWi1d1ms4mry+/p95iqeN5+ltXbQRxMC
         05lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797617018; x=1798221818;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5DDo3hWN6gDwLyMALPXiRH1FJl0konvh+0dMfup6TKo=;
        b=cAZmZGZGmCkwA7NGSN1IHssgwiKedeUZpN+uAhBT3LedjhMsbWezfPUUDnmi9zBw1C
         ljh1gTJddQ0ytf4uPXEIu2o2aqCIIONI7u5LiEMUYrgYQbV99WK+PMgKqTOYEzygSfid
         LSSIa2lJGdW2rua+Y4kZ/8m2DU7k6e0Er40mTr1CREQYSDud5UMbSRKQBEteOh9upy3K
         aIMZDIVvMCnhMQ/hYgx+dvRcMQz8w2nu0CLUSBMxqgQZCIg7E5midVXILTovq115psvN
         A2DTPyiss003rzEmCh1VdzlD/K1EmZvimgeOTna5EaOawOn/wICz8462in5I3SZwwELp
         o8Hg==
X-Forwarded-Encrypted: i=1; AL+hErEC1w3w70e0Cs6qmOBkILWN+mCEkacFsXUhtjBoOr+x+dUMXK/DgK2Qd4oBaHfC2uKB/Ho3FKVrcwc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEeHR51yi2Z7dTM0VTN7PMgeok2RmRp3gvRd5SGSqHL2VCqqK+g
	pV/KJRX7VhVjBcNiea4E6q5zxxrwg3defU3yLXinercOEMs0NMt9ckBB
X-Gm-Gg: AZFdTZeaJ5NamKm9RzaBYIDTCCAaz8s+V5SYAVTfSu86l9yauvq6DTAIpoVJ6wfuNL7
	6PMLiIMm9LzXvOf1jtRXfMixLVW1NlMIFhZZBWwoSWSDQUYWiiay5IEj2Ybf3jPWvlipto9Hh5h
	yBKLWU4J2t7UFlVhI6SWMi4hKaDLPeB8DMuzIsahiRSKu+qIwq0xuB5Fs6Fw2rob3wXEUQDFA/t
	oaI/hCDkZYGWL35EIMyDXEw0XxSCj+u0GXzZOlvrw0LPpdQC3XKfCuje/A2v9IT36Whi2WETu1W
	HEYDPNJyxib38Yb7ztibqPnfgO76nekbosg5Vz5+qA/lb3sMpzja1dMbIqY1ZtbQxhdvu+dRoOQ
	/GrSphpSA3Rp0At/l4J8DuutYUbnPcjvSinK3FSj/Kdb+omY561vgvdMaKrvD3FBvosZ9MxWZlF
	WufwWDDuKblMe/vvILN+Gp6Om9Qlb7fk7yVFjFl5FFwCkdabWrDl95P8FVZDcGSLIyxzKe+Hy+N
	xzwe9gGMlhweZLibMJw5Iq6Vt5LW5lJ8P35vYyRWFFSKum6Nn5t5jUfjDtD6s/lbTnghiaDvoLy
	JSYDCPda25+sHXOlxh5XeckXSRiYdp6f9IyQJAJiOQCBC+zX
X-Received: by 2002:a05:690c:e687:20b0:8b4:f326:c4ba with SMTP id 00721157ae682-8b7d86ae108mr20049797b3.9.1797617017227;
        Fri, 18 Dec 2026 10:03:37 -0800 (PST)
Received: from localhost ([2a03:2880:ff:43::])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357d3d17sm76373486d6.11.2026.12.18.10.03.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:03:36 -0800 (PST)
Date: Fri, 18 Dec 2026 10:03:35 -0800
From: Bobby Eshleman <bobbyeshleman@gmail.com>
To: Stefano Garzarella <sgarzare@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Eugenio =?iso-8859-1?Q?P=E9rez?= <eperezma@redhat.com>,
	Shuah Khan <shuah@kernel.org>, Randy Dunlap <rdunlap@infradead.org>,
	Donald Hunter <donald.hunter@gmail.com>,
	Eric Dumazet <edumazet@kernel.org>,
	George Zhang <georgezhang@vmware.com>,
	Andy King <acking@vmware.com>, Dmitry Torokhov <dtor@vmware.com>,
	Willem de Bruijn <willemb@google.com>
Cc: virtualization@lists.linux.dev, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org,
	kvm@vger.kernel.org, linux-kselftest@vger.kernel.org,
	sargun@sargun.me, jlinbox@meta.com
Subject: Re: [PATCH net-next v9 0/7] vsock: assign the guest vsock device to
 a network namespace
Message-ID: <ayV1d0rVxDGi1LX/@devvm29614.prn0.facebook.com>
References: <20261214-vsock-guest-ns-v9-0-6b4dce2b822a@meta.com>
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
In-Reply-To: <20261214-vsock-guest-ns-v9-0-6b4dce2b822a@meta.com>

On Mon, Dec 14, 2026 at 07:20:54PM -0800, Bobby Eshleman wrote:
> vsock network namespaces let a host put each VM in a namespace of its
> own. A guest has no equivalent yet. It has a single G2H device that
> cannot be assigned to a network namespace.
> 
> This series lets a guest move that device into a network namespace. A
> new generic netlink family, "vsock", supports the command
> VSOCK_CMD_DEV_NETNS_SET which assigns the device to the namespace given
> by fd or PID, or else to the namespace the request was sent from. The
> namespace's existing ns_mode then decides who may use it: a "global"
> namespace shares the device with every other global namespace, and a
> "local" namespace keeps the host connection to itself. The device starts
> out in the initial namespace, so until the command is issued global
> namespaces see no change, and local namespaces still cannot use it.
> There is no explicit unassign as assigning the device back to the
> initial namespace is equivalent.
> 
> The command requires CAP_NET_ADMIN in the initial user namespace, so
> that an unprivileged user namespace cannot claim the device.
> 
> Connections that can no longer reach the device after a move are reset,
> so that a namespace which has lost access cannot keep using a socket it
> opened while it still had access. They are reset the same way as when
> the device is removed, so to the old namespace a move looks like an
> unplug. The assignment holds a reference on the namespace, so deleting
> that namespace does not move the device; only another assignment does.
> 
> Because a move looks like an unplug, swept sockets share two known
> issues with unplug and replug: connect() can fail with ECONNRESET and
> leave the socket SS_CONNECTED, and shutdown() and credit updates can
> still be sent once the device is reachable again. These will be
> addressed in a separate series.
> 
> A socket swept while connect() sleeps hits the same connect() vs reset
> race as on unplug, which is fixed separately in net. This series builds
> and applies without it:
> https://lore.kernel.org/all/20261117-vsock-connect-close-v2-1-db5388323770@meta.com/
> 
> Transports opt in through a new netns_assign_allow flag. Only
> virtio-vsock sets it here, because it is the only guest transport
> that I am able to test against.
> 
> Based off of Stefano's original series:
> https://lore.kernel.org/all/20200116172428.311437-1-sgarzare@redhat.com/
> 
> Suggested-by: Stefano Garzarella <sgarzare@redhat.com>
> Link: https://lore.kernel.org/all/20200427142518.uwssa6dtasrp3bfc@steredhat/
> Signed-off-by: Bobby Eshleman <bobbyeshleman@meta.com>
> ---

[...]

@Stefano, @Michal: do you want to give this version a look or do you
want me to send out v10 with the Sashiko changes?

The only kernel change in v10 will be the tap device net (pick
sock_net() for tx, the device's net for rx).

The rest is other odds and ends in vmtest.sh.

Best,
Bobby
