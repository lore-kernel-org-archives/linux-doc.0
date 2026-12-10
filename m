Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916367;
	b=an2nbDWAuXB8ZIcmJRAKIZXYFT26z79iOFG2PwwAbMFgh8cf9BYFlW27KeTf05SjrUcw
	 Wlxl+0MH+wQaDfyp1+zt93vTAjfKIv0ceD9Y0DeKdQwCtQoguKagJRGJpmoyVr+RDgeXJ
	 T29kwXWZUMO4C9KlLAXbhVA56u+iuHPUo10foV1YOwt72He8pQdBOsr8vEOavkgOnMcEP
	 W247jgMLCEQN180Q4BhotTz136sgpB3lLLaFFRK+aE/sSkIEmMvuLH9m3XzKWMnPEjaA4
	 VRioE0ZShbenZq/ulIGm3FUlV2MuuwIvaB2QiquZJfo+SI4gUROziGgvkiAieT8AMtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916367;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=7BIqrtXicieUMTRf6TaKWnJOrCEgVtEwSWHzP9EN2B8=;
	b=LmfPG9oqF8Ie5IAUEeC5UlrhZkyHBVmJnEKC89P7c6JJyucUBBrwO4DB3euDl5c0uAq3
	 GEYcrnFYP6cCRDHWMBlfq3gi3EVE/B170Tx/XQL/hLnmj3x6Kvde2MA5ZQpU6OjD1GNcJ
	 REtXE5/Pn4jmFjTFNHY01DfcfdjNf+aiLPliIJCmL/0I7sEEfbWnElXjcFAU+Yd+bO07l
	 CRtKaaJppNz51IYEeeBc5hxeIcuxbp6ZIbIvAgr4c0oXIF0KRW6PTV5cIlkMrJCtAj6ip
	 7v/BK5D8jGlLScRdzY8pDQq/LZ9OQq2PuUC778x3cFhsEOERzmfpn/YOY/y5Hl9dPTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xR6DkeyR;
	arc=none smtp.remote-ip=74.125.224.139
Received: from mail-yx2-f11.google.com (mail-yx2-f11.google.com [74.125.224.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEEF8606A327
	for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 15:26:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEEF8606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xR6DkeyR
Received: by mail-yx2-f11.google.com with SMTP id 956f58d0204a3-67a3f0c460cso703649d50.1
        for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 07:26:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796916365; x=1797521165; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7BIqrtXicieUMTRf6TaKWnJOrCEgVtEwSWHzP9EN2B8=;
        b=xR6DkeyRmHc07pUifKYSmvktDL2s7OJVppAmQHBFBu/Mxh2mKijQLVMdIBITrlzR8v
         wEo+cX03SklF1o0EvyJ03ULEkFzPRymwDXPzN4kb8kx40YP73eLdTgDgVeTLTkvbwjzQ
         l3eQYdj74ihowWXXTRqYFPLLKLPCXr9Wf5XQuvCg7/nv62HNcDRXSSHpd9nihiZ1EvhA
         1OUBMNhzqAc+Wi9/H+tXkGgqsDPxXvTwfYWi25GXTKwQ6V8UCZpS+qG8iw3JNA91h+tR
         1QXtl9cHYCw/A0S35FN1Luecekdz8rRNNfVF2iSKdMKc2ixcLViT6cm4Z74UIoSuv6JR
         kWCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916365; x=1797521165;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7BIqrtXicieUMTRf6TaKWnJOrCEgVtEwSWHzP9EN2B8=;
        b=Vs6B6QujwtRhtELwX4ccxyTFqOyHRvDrvzN/xuG4MHg95eJlwQcdbMRRvX5Ci7t2b2
         8fRhWDJMj/vlV1TMcgTWZctyTmd0wNTVH90qHU7mdmawQQVdKAvRPaV1SBidU1sZIaEN
         euzc4glntAPpoEEmOir2IMt8X+CNrU7mKW2nLZ5X5juHF3zDsfTYJJT9xf4wlwgVYB2b
         rIODoEh9UrC4W5/ePg41LZjyFV5eJ5DWmB6viyL6gkUo44qPUT96mSRqKf+KKmEvTDIu
         85QfhvWac7mRrnoVusJZecL1hIuYRFuKK6rF0tk0jj4y8MhbfwO6MFe1JFVhIFj0N08R
         F23g==
X-Forwarded-Encrypted: i=1; AL+hErEAYnaK+WDu5UfHOk/NAAQ+xUPW/tf1osD5aMPk+0uBsyeaZQx9iXJzf4DIXiAjsH66YxAxPYqdP4k=@vger.kernel.org
X-Gm-Message-State: APuU4Z/88G7AyeYrg7UvLmvpWNXFTwtKQ04sV+MCpTAbiQZonv6EyEod
	t/JAd+c3xn9qda6A5HsiX7xsggWOzmjh5feGH8iC2TIvREGkFsxkrt3B
X-Gm-Gg: AZFdTZe5g4vrILMOwbLgyUmpElHpHynl7gfk2zrX3wqN75E4VgIVEHOzaOy+Z8TvSD8
	ZRDgi/YWheaf2bREfX7i1MvSQPzmWTupYl1huL+EP5+p2TFyJ1WnUh5NPRh/Bh11VjAiKWv8MnK
	bEJizaMlOupnfjVcFjNUDxd/GQ7BAxcj29/n6B1cuaKdl8IvQz81HrVnLGDirAs3BYOvHlVm3SV
	nB+jeN+euxnVAoqr1WI5jK9SADGkguYzMBSgtyH5g+GRW1W9wWTCJ6G8f+TwkzIVsbh2fkzGu01
	K9QZCWS7DHofIzM2CAcsfoWiMhUqlEZihs54tjIfd/fhyYGFsSn7xFZRbDr2owE3YDOeZETeY/6
	e18j0FE0YGsXcb7lKSl1qK0olxYKz3zKVhuPEX3dUt0V0HwxNnPvfkj9F6chfcVi96p7DJ86E+z
	+AXJrZ/I2xa+OwG+ZBNQuPXYcGh/DSIGlZ+ExU59ssPm/l65dTW1RF2iHegB035onglAbgbeJXb
	TPS5Dsoyhle5khjy9DENwiDXZl/7CAOxdQpk+kRj0BhaJQEn3NVhbnNR8JoP8C/Q2xT++m00Ywg
	98o7pXPzbb/JzfTAdUkyo2lsYqx5tk9VnSU=
X-Received: by 2002:a05:690e:12c8:b0:67d:c1b0:5f53 with SMTP id 956f58d0204a3-6802d9747c0mr2612840d50.22.1796916365329;
        Thu, 10 Dec 2026 07:26:05 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6802cadd53esm3020069d50.13.2026.12.10.07.26.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 07:26:04 -0800 (PST)
Message-ID: <0df6c252-2172-490c-8085-3aaa5c158be9@gmail.com>
Date: Thu, 10 Dec 2026 10:26:03 -0500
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
Subject: Re: [PATCH v8 00/15] nvme-auth: switch to use the kernel keyring
To: Hannes Reinecke <hare@suse.de>, Eric Biggers <ebiggers@kernel.org>,
 Hannes Reinecke <hare@kernel.org>
Cc: Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
 Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
 Chaitanya Kulkarni <kch@nvidia.com>, David Howells <dhowells@redhat.com>,
 Jarkko Sakkinen <jarkko@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>,
 linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org,
 keyrings@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-hardening@vger.kernel.org
References: <20261208-dhchap-keyring-v4-v8-0-78b559207d47@kernel.org>
 <20261209034938.GE2380@sol> <d434b118-fc9f-4f24-962b-64975b146927@suse.de>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <d434b118-fc9f-4f24-962b-64975b146927@suse.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/10/26 06:15, Hannes Reinecke wrote:
> I don't think that your argument about mismatching semantics
> between the key subsystem and the storage holds here; for DH-HMAC-CHAP
> authentication we only require the key to be present during the actual
> authentication protocol. Once that is done the key itself is no longer
> used, and in particular a removed or changed key does _not_ affect the
> running connection. So lifetime issues are not really a concern.

Hannes,

This is true for the transformed key, but not for the secret (i.e. the
struct key in the keyring).

In v8, nvme_auth_init_ctrl() looks up the struct key once and keeps
the reference in ctrl->host_key and ctrl->ctrl_key until the
controller is freed. Each authentication reads the secret again from
it in nvme_auth_transform_key(): at every reconnect, on the admin
queue and on each I/O queue, and at every re-authentication. Only the
transformed key is freed after each authentication.

So the secret is used for the whole life of the controller:

- keyctl update: the running connection is not affected. The next
  authentication uses the new secret.
- keyctl unlink: the controller still holds a reference. Reconnects
  work.
- keyctl revoke or invalidate: the running connection is not
  affected, but the next reconnect fails.

I would prefer to keep this behavior, because it allows rotation with
keyctl update. But the lifetime of the secret is the controller
lifetime, not the duration of one authentication. The cover letter
should say that.

I found this by reading the code on your dhchap-keyring.v8 branch.
I have not tested it yet.

Martin
