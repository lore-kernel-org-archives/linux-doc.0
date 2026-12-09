Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796809001;
	b=UZZwqMkNrWf5XDoBW4CrfBuW3U/UZomsha2mx7V1AiYJPLlO5rGdmsX6MBkuJLBW33e5
	 nuBSlGwNuoxu6iAO9HZujxjRid3zvY8TdPFjWW+5MP9RwoXwiLSD8UpHoDtMN8AsbAkCA
	 LE/dHPEcWbIFNkffwVoBomEnEdFCFyxuXd4VV4VhKo9ZrGJJkm9v9JpC6OQ5WQ6rzg8jH
	 TTrcQh7ALFvaK96N+J5Eufs1zlXSLQ7heKLlbx/9n3Ciy8vh0UVOIty4E4xSR06JzIul+
	 qdqUq9cCCtCIcOQG7xHvC+hEd9xUKb6LH05QomoBbhuaA/n5p3HF3BFmMjQxVVfsZFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796809001;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer;
	bh=azPG8FdowGz2bqBYMoyg+MMwSsvEB1nZnpTJmzd5KOU=;
	b=L8AcWjJnrN5I3obioZRIR73VvXmf8EjUC9ODLIXsrDrHFCQJ/FL+WmhixiHxCRzbSI0+
	 cPB1PBeGPZMmCoVsJHTSbP3jNdiZABbDzQM3M6C+L8VFJeXJISEqwu4KmLGoTKwwokOJi
	 +eOPFRCOfRCHYZGCtlr6G/QvB+v+DLr9g4jZvKl7STQl6BLwUEckG+MVw7eHmW9lQ1waW
	 1uMGftYt7kChy+4KLJZEWKT2sYYyxNKwWq+7CHNxBZ05er6d12XF5IZP56BL5VJA+cXXc
	 ISx+9HJmexzOX+xj+8EwfGIbYQQpM7rWsbv0BW9/ej1GpzgPeJjUBLS81D+YmPlTz7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=B6iGBt6z;
	arc=none smtp.remote-ip=95.215.58.16
Received: from mta1.migadu.com (out-16.mta1.migadu.com [95.215.58.16])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E852B606A69A
	for <linux-doc@vger.kernel.org>; Wed,  9 Dec 2026 09:36:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E852B606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=B6iGBt6z
X-Envelope-To: linux-doc@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=fN0WBoMkGrnDZOVeAl15v1CQczrsCMv2seRM+q/W4ZU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796808999; v=1; x=1797413799;
 b=B6iGBt6zDh5ADWmQIhe22QI1oGfYI/WfAKPt9ViKfVwRln579Cb/h9FBbfwHCGACqJAmFWEH
 Jh/vSBgNPCJegeIQ8I4vAStv84d/ZTv3OEAltZwV2i4cpLY0tJaNqEKisJhcQYEAV5PFdVloNK1
 sLEyAJIff9akYAMlCi7P7sxQ=
X-Envelope-To: linux-doc@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id 30c50ef54fc95f03;
	Wed, 09 Dec 2026 09:36:38 +0000
X-Mizu-Trace-ID: 30c50ef54fc95f03
X-Migadu-Flow: FLOW_OUT
From: Hangbin Liu <hangbin.liu@linux.dev>
Subject: [PATCH net-next RFC 0/2] Add SRv6 OAM packet mirroring
Date: Wed, 09 Dec 2026 17:35:59 +0800
Message-Id: <20261209-seg6_oam-v1-0-90b99b311215@kylinos.cn>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDA0MT3eLUdLP4/MRcXTPTVFNTQzMjQ/NkUyWg8oKi1LTMCrBR0Up5qSW
 6eakVJSCJIDdnpdjaWgAefmkuawAAAA==
X-Change-ID: 20261014-seg6_oam-65e5516217c5
To: "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, 
 Simon Horman <horms@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, David Ahern <dsahern@kernel.org>, 
 Ido Schimmel <idosch@nvidia.com>, Andrea Mayer <andrea.mayer@uniroma2.it>, 
 Andrea Mayer <andrea@common-net.org>, Shuah Khan <shuah@kernel.org>
Cc: Hangbin Liu <hangbin.liu@linux.dev>, netdev@vger.kernel.org, 
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Hangbin Liu <hangbin.liu@linux.dev>
X-Mailer: b4 0.16.0

RFC 9259 defines the OAM flag in the IPv6 Segment Routing Header
(SRH) to let segment endpoints export selected packets for telemetry.
This series adds receive-side support for that flag at Linux
seg6local endpoints.

When OAM is enabled on the ingress interface, the kernel mirrors
packets with the OAM flag set to psample listeners in the packet's
network namespace before executing the local SID action. Each sample
includes the packet, ingress ifindex, and timestamp. A configurable
per-interface token bucket controls the mirroring rate and burst.
OAM is disabled by default and requires CONFIG_PSAMPLE=y and
CONFIG_IPV6_SEG6_LWTUNNEL=y.

Disscuss:
  * Should we also mirror the packet on egress?
  * Should we support user setting psample group? Maybe store it
    in `struct seg6_local_lwt` via netlink?
  * Any other suggestion?

Signed-off-by: Hangbin Liu <liuhangbin@kylinos.cn>
---
Hangbin Liu (2):
      seg6: add seg6 oam support
      selftests: net: add SRv6 OAM psample test

 Documentation/networking/seg6-sysctl.rst        |  30 +++
 include/linux/ipv6.h                            |   3 +
 include/net/if_inet6.h                          |   5 +
 include/uapi/linux/ipv6.h                       |   3 +
 include/uapi/linux/seg6.h                       |   1 +
 net/ipv6/addrconf.c                             |  35 +++
 net/ipv6/seg6_local.c                           |  79 +++++++
 tools/include/uapi/linux/seg6.h                 |   1 +
 tools/testing/selftests/net/.gitignore          |   1 +
 tools/testing/selftests/net/Makefile            |   2 +
 tools/testing/selftests/net/config              |   2 +-
 tools/testing/selftests/net/srv6_oam_listener.c | 278 ++++++++++++++++++++++++
 tools/testing/selftests/net/srv6_oam_test.sh    | 134 ++++++++++++
 13 files changed, 573 insertions(+), 1 deletion(-)
---
base-commit: a16891a6c2f7d76bc491eacfe35e9e6408d7e4b5
change-id: 20261014-seg6_oam-65e5516217c5

Best regards,
--  
Hangbin Liu <liuhangbin@kylinos.cn>

