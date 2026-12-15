Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363869;
	b=Vk6GMPxXttDdB+RrQJUXJKaBKIComsURIvRDIHbSjxWv7qJED3Ipu673x/2VOLptaWxi
	 krLU8xNz6VuXZ5KBr6gJzWG6VgbVkoUe/RCCE8eF60aaeqPAiu5UH/66pMcQUTOb1ON6C
	 rNxtUx+r8t4noLREmnxLH7KnykOQkw+FRgtV3EW42INDqcgrr9UwVyCCrjaJQwfWZa6+n
	 Gyu48UGogLEmJo4NuOuMg0K/0NPsw6E0Mrt9JYU6RyiymhyHy3gCc9wqN7iY941LOxTJa
	 y4VOwdJimC58vUgcqkyv1X1METq+HEp0S23zJYWxnLkqrtwGNHaRhjlNp/XPeF2wLWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363869;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=WrCYdc8m4EZkdB/dzw8RyWEDZTyvylWwLVt+yaJ2zh8=;
	b=0QGzyCOUD11f5fGP2DTd10gIxlk6N2qzthPduJUpVrGtiucgrvCplOXdeEqmNcgNR3P8
	 pKEK/mrIV8t0wMlKgYCSmX642kz7Ze1LkWgg4YAe+hPP5ZBWuBajUMMJka+QY4rLXjir5
	 gAgBWqmu4SoVdnxTNxzzsQUjRNcvhtYxdIzSbQopHPKkIgp5Y3i7uDwe4lG6/wWoNW53C
	 J+2cf+kGVirEoVFuit3htQGiPJnj3kNUDXDpLZ1r0QuaJP4Nvdf4atlHEjjkrM/NGjATG
	 SrUvTbmotxWvhi/iEv0jFxWTPObLtgKLqKKyFl4tIwcC719E4WHgKUpfUsDJEjok1pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=RfGZAT8C;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E648E60A2602
	for <linux-doc@vger.kernel.org>; Tue, 15 Dec 2026 19:44:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E648E60A2602
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=RfGZAT8C
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso1014046f8f.1
        for <linux-doc@vger.kernel.org>; Tue, 15 Dec 2026 11:44:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797363867; x=1797968667; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WrCYdc8m4EZkdB/dzw8RyWEDZTyvylWwLVt+yaJ2zh8=;
        b=RfGZAT8CdyxJ4IgP1cL1WB881gHSHSVlnvkp00lUDonbO1gnW6XBRliq9WVUkqvWd/
         vaWIZyxIywthQghJbg+sZ2jfBuTqaQGqbxF66OHqp9dJ5DluBU/KONNNKUX/K3+3DiRL
         1ztonWvgmx98hrEzPhyKLdUkaHf22hxYqBXIQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797363867; x=1797968667;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WrCYdc8m4EZkdB/dzw8RyWEDZTyvylWwLVt+yaJ2zh8=;
        b=oPVpkf847UtBhtpKyIIADmJe70AOQNSaPZ+0RskmDfbA1/1j8ivEJc5EtQhOkG3p7u
         7M69YId06dZvHpjHAaxeM3ljiu4p07dImgMidDbywJJVoHaNrqLUskqaCSXvma8W6jDK
         TmabFrIll5gFA/l0aS8XiZIoFU2qFY838z0PI+FjJyTUcd25dXsO8VvHwV+22VzQ0ll9
         kuBApHIT7WHHn+T+WvnXqUOKvsrK2UQgHO2pjTUy/tOuAQZCtjpC6omx7mpDbtKZliE6
         BXC5a3ERx3n47qKjnckTxIqYVLDlf1V6vpf2K1JtxAhnu3wiDDHpb+rmpVoWhLZNWMck
         WS8w==
X-Forwarded-Encrypted: i=1; AL+hErEVoDHFrKbJ23ePKC7fZ7npdx52ZKqRttVw9GssSAfPnG4RiSPTgbdT8ry2N8wbJeLbPY4jbkGtcMw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHXLTKLTQPVXWYIhGF8zSJMuFOdeyzKX+g9pNhVW1xJPhIGZJlc
	HI57iDZMgrzfbDE6HLZ8VfprtMhLQufpRxLPWIu82j/8wLcI0FR79biCNVwVyA4/+pw=
X-Gm-Gg: AZFdTZdNp5aSrBq2B2BvZJ/Vj9Nb+YVQ5I4cNvd13/WYeLXtOtIqRhwVGOIyPnqkKxC
	PeIS+U7iv3UQResxfnz9UOkkAsg8t5NHTpYWhlizLzaAhL9Ki/IQ2mcbrABmVlpJ5UxQAvTMyRI
	efwjTC89KoXEPtJtGgnXaj7av/j+wHNchUodD9E4A4iu8CzFpKa7E1ET0akLC7eYtEXcskmpu1m
	9DkZxegNcuYd1T4052JNxOsAYlzEitLUnS8YZPv/a/3QsfmwJ/Od/Yam95paIgJQso0wUdEOBrY
	U48S87hPxb0wHnvYrBlUeZmQwrspA/MiX2RTqyIqV6J7m0VzwyV7WBuVxkWm7R7vK61UJZHjti9
	R5SSjKV98ytQv5B/Vp6S3l/Pke59E37K5ZYf3UNl3q7JaIzu9I4k6G3yn5IahLuLHZYqrpnInii
	dZDpTBoYRh7CfZUqskj9OTXZUy/ZoQEzBFCIOkwvtXhaPuKpTb2PL5Jgk/zW0R44wrve/Mg9Qap
	mbP55+rr6GXIl7hfxKEigy6jbBEMpz7RF2HUEd9YPgc5KWbd/B3SAsffBhE5HcJVek6fMhI2enq
	3YJLBIxwJBuBewToFtfE1G4hKIqNCk10VPHNFNM3giQpLSlAN0eYL+LhulRbTxUGwCGtUSUBlsW
	yWesbbnCm1tPxjKQ+tkcffPG0sT9RbsPR5GXcF5G18sgYMXqUc/pnD4K4KdcXk7OZ8SiuA7k72x
	SX0QRxXsxS6cMSjj41ZpLI3VKErS0K2HP+h+DQxRziiuDwhSujTjGNiD6KDLmgtsiISosNCsV+m
	6fVE8PQ/dylpv831llxZYKptRRXSnHUWGKZSzqLWyI=
X-Received: by 2002:a05:6000:4508:b0:4e8:8dcf:f279 with SMTP id ffacd0b85a97d-4e905ca94bbmr5203353f8f.22.1797363867320;
        Tue, 15 Dec 2026 11:44:27 -0800 (PST)
Received: from localhost (host-87-1-29-97.retail.telecomitalia.it. [87.1.29.97])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848b205sm563228f8f.1.2026.12.15.11.44.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 11:44:26 -0800 (PST)
Date: Tue, 15 Dec 2026 19:44:24 +0000
Message-ID: <9b72dfbf3f2482e0040b8a126ac51c8c0a522bab.1797363782.git.chris@chrisdown.name>
In-Reply-To: <cover.1797363782.git.chris@chrisdown.name>
References: <cover.1797363782.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH net-next v3 3/4] docs: netconsole: document console_name
To: Breno Leitao <leitao@debian.org>,
    Andrew Lunn <andrew+netdev@lunn.ch>,
    "David S. Miller" <davem@davemloft.net>,
    Eric Dumazet <edumazet@kernel.org>,
    Jakub Kicinski <kuba@kernel.org>,
    Paolo Abeni <pabeni@redhat.com>,
    Willem de Bruijn <willemb@google.com>,
    Jonathan Corbet <corbet@lwn.net>
Cc: Shuah Khan <shuah@kernel.org>,
    Shuah Khan <skhan@linuxfoundation.org>,
    Gustavo Luiz Duarte <gustavold@gmail.com>,
    Simon Horman <horms@kernel.org>,
    Randy Dunlap <rdunlap@infradead.org>,
    linux-kselftest@vger.kernel.org,
    netdev@vger.kernel.org,
    linux-doc@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    pmladek@suse.com,
    john.ogness@linutronix.de,
    printk@lists.linux.dev,
    kernel-team@meta.com,
    Andy Shevchenko <andriy.shevchenko@intel.com>,
    sashiko-bot@kernel.org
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Say that each target has a console of its own, called netcons_<index>,
and list console_name in the target parameter table as the way to find
the console of a target.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 Documentation/networking/netconsole.rst | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/Documentation/networking/netconsole.rst b/Documentation/networking/netconsole.rst
index 82b5d169d200..efb1ed6eff40 100644
--- a/Documentation/networking/netconsole.rst
+++ b/Documentation/networking/netconsole.rst
@@ -141,6 +141,7 @@ The interface exposes these parameters of a netconsole target to userspace:
 	transmit_errors       Number of packet send errors      (read-only)
 	ratelimit_interval_ms Rate limit interval, milliseconds (read-write)
 	ratelimit_burst       Messages allowed per interval     (read-write)
+	console_name          Name of this target's console     (read-only)
 	===================== ================================= ============
 
 local_ip is optional: if it is left unset, netconsole derives a source
@@ -148,6 +149,13 @@ address from the egress interface when the target is enabled. Writing any
 value to it, including 0.0.0.0, uses that value verbatim and disables the
 automatic selection.
 
+Each enabled target registers a console of its own, which /proc/consoles
+lists as `netcons_<index>`. The index has nothing to do with the name of the
+target, so read console_name to find the console of a target::
+
+ cat console_name
+ netcons_1
+
 The "enabled" attribute is also used to control whether the parameters of
 a target can be updated or not -- you can modify the parameters of only
 disabled targets (i.e. if "enabled" is 0). The two rate limit parameters
-- 
2.56.1

