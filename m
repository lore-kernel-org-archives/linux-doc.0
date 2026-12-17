Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797545102;
	b=OZK9lLcJS1oTvZrXqJ5y4dVqsd42jSsUrct7z6AZ3zqVqINVPNfXwD8u5/I5fbqyWxlO
	 +NdVMcmObx1T7wixCbyY+iY4uiIjfLHg7rnvCdFDugY4hlbBSkvNibmQElzRvt97ooTSq
	 OxuZU5s27zZOPP2QRizo2VPQqnfrDPpg2Kn/hRmeCdYJycqtwjSPe+PPPtrSxH+iVtLAL
	 iTAWYX+lcgHfOg3HJ33WlVaAJxncFJ6EJ4TLb6t7dxrz3GeXN0NCm4TtRFV0269nJDr6N
	 bYTjMGoJxSMuc4xmxgI2xpGfpocyx6TpLqHTdRZHagZQOBuaMn/wgAOCnU1K2d66QoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797545102;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=puS/+yXvDREdIdWQbGyCqs3qwIE9xovpswT/98D5Sm4=;
	b=Q/mhUPT6k1q2JQzYNx+fTbsOOIgUJGAIyVbW1Fyy4XZUh1NYOzazc3IupR6QkOm7CWnW
	 nPGwkOQNMb2toGZ0yI2ntHLjvOKSZlGiJZBH6KwPub4nP3Q6ugXmitsU17PhfYel6o2cF
	 5ReJFLyOPQtB7hZzxq9PyPAyGdaMywEynFQRTd470A4RSzRBE0EZWvxV2acXVC8ymFEra
	 a+TIuJ48wKzN1b99I5puZfZW4BXKTXz407d7fj1Ph75FJ0EGZmn5Qqz9f64L1Gp6YpZTd
	 1Q/CfaWIgqW2p3QTsa3bhr2Q69UlEZbnmVGOFVLbqdZfipK1pdPE9rDbw7rvEjT4D2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="Z/z+btr6";
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11A3A606A32F
	for <linux-doc@vger.kernel.org>; Thu, 17 Dec 2026 22:05:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11A3A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Z/z+btr6
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce1ded16011so738039a12.1
        for <linux-doc@vger.kernel.org>; Thu, 17 Dec 2026 14:05:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797545101; x=1798149901; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=puS/+yXvDREdIdWQbGyCqs3qwIE9xovpswT/98D5Sm4=;
        b=Z/z+btr62D60nC42d6Pd90hXDHXhNIbBPn4HOnbItUrrnYC3aSokue3v6rCAdp4Jmc
         olG3GjGXkKepgKsbmcfqsIyyKkdz/VgIYdvrF8D1EKhSrCNml3I/hjkgh4EsmSY5LB1g
         NF7oSRq17b99ddKjVNo/QGpudAPVV9CIITdBpAPMCbid9nKMpKCu64E24gwVC7yIkBGY
         Cv07HrvN30rzoBZuecCxHxknU/KefwP+Yqnn/JSJToz4k0KkZoIBTywPANCGAAAjIDbt
         /ikZDfx1DWBpcgEh5YKV57FS1qUVe0jycE0KQHFaMXYgDO/aH8ey/OA7HfBVFzH5BON0
         PGbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797545101; x=1798149901;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=puS/+yXvDREdIdWQbGyCqs3qwIE9xovpswT/98D5Sm4=;
        b=b5zei2lX9qKN7t8QqhQiSsJ53sk2DmeqZKhumXVk53Ix1Z7zSV2Evo9jrzzbwfeDBh
         BPPNvWB9000g9NcsxaPolX1jyrT/F/Pqoxdu0mWNcmF/NWWjbFDQ7Gtd8Z0qRBgCuoft
         rnxS1VNqvO4d7lA8G+1TyhuZCP5R7wOAPu7bulkz0Sfs6rDoB6w+e0x7WLLS28+09+Xg
         LFefw+7l0k1tNj0QRg0KC8+EHHn+eG3eNyPW63o8olwsntoqHB4rIVWVXNEbt1vS5Ozk
         TCOJVPFnqtTqSpP8Wa42gbxDtiWRsjGiNtSPLQGYKeabvMGfWCNNPm1L7JHtAJLxlU38
         IbnA==
X-Forwarded-Encrypted: i=1; AL+hErHDlieh8DHOtLWhqEYBxeay0H4Hhy7GpQ3aYQc6NAFBtXp9NsWn3iaxUmVIWz0dEMd7hnEynmmWx5c=@vger.kernel.org
X-Gm-Message-State: AB4q+uE13/8UlVDL7ZNflem/Q7tojB55qwvnIMsrhGW6J/2vU20WlVcl
	gKCRDyYBNc+WKH3PYFF2fXXcgOPuiKBJFIL6p3LjWaJ9oFP5wAd3M6ILVWyqZaV1aw==
X-Gm-Gg: AZFdTZe4/PdLCPICnUiQAD/CZRfsfHgmhvptOynxITj/bWE3jRiDBs9QIq48y/Ec6RE
	cuHcctQBF69YLmhJ9xRzhutyZ7FzvtpKfsl1QbK9jiKYZT8Tt2bvq7SME+gze1F+rbbsMXTePy3
	eSz3YNovU8iAb8nTBjDM2NJK+a8q9LEsnEKCKzEALlrHdeOP41+nTV5m34HMj/Uga1Jv/jkT94m
	vgYN8PvGsk6Vp4hI2V1dfXlAQJmkR6Df4x2l3taQep/bE7HVsmF97xsKwSGbDsp7gAg3sMX5gmd
	vSeefqrU8dDIketLkEjf5MgJkO4kGeMmbM7yv2HRmzX7xslLBUVWe4S/ByG8XPiNGFnf0G/3g8S
	3dMYEaXXrYialV/esoG8STj9jtQMMYHRlTs7PfWMzc/8z1yhVF6alD3uzmzV+CfYdFsYaPM0SkO
	vP1eksluvLb+hdXlxswTtTlmq7DWrZiKzxbrsuQ0EKIf0qzM3xmVcXQD2J5QqdbrG9kUNoRrDuQ
	wH1DTyKXaaX1UKo4u2Cjc314YQBAFrtKvh1U50YUdnBZ61ZPl2pBdc84LFWYj2wqegXNiJTwuEJ
	jn0YT4VzHUzfMQrk2DHMZliMoelH7a47Z9MWrwbCXKS6kMZySERXKhJxkn+SoWqSLehpBRpX5Fw
	7muf9+pxnR0h1Z4X9M/IQvG/xNW568d8xMV6+
X-Received: by 2002:a05:6a21:8b0b:b0:3e2:5d77:4bf3 with SMTP id adf61e73a8af0-429e301af8dmr3451732637.0.1797545100796;
        Thu, 17 Dec 2026 14:05:00 -0800 (PST)
Received: from localhost (192.150.203.35.bc.googleusercontent.com. [35.203.150.192])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce403c9413csm692360a12.8.2026.12.17.14.04.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 14:05:00 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 17 Dec 2026 14:04:59 -0800
Message-Id: <DNNCK2PV921P.2YTQQAOX6VEWX@google.com>
Cc: <linux-kernel@vger.kernel.org>, <kvm@vger.kernel.org>,
 <linux-kselftest@vger.kernel.org>, <linux-doc@vger.kernel.org>
Subject: Re: [PATCH 0/2] vfio: selftests: Add kernel config fragments
From: "David Matlack" <dmatlack@google.com>
To: "Vipin Sharma" <vipinsh@google.com>, "David Matlack"
 <dmatlack@google.com>, "Alex Williamson" <alex@shazbot.org>, "Shuah Khan"
 <shuah@kernel.org>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah Khan"
 <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>
X-Mailer: aerc 0.21.0
References: <20261214-vfio-selftests-config-v1-0-bab31945668e@google.com>
In-Reply-To: <20261214-vfio-selftests-config-v1-0-bab31945668e@google.com>

On Mon Dec 14, 2026 at 11:06 AM PST, Vipin Sharma wrote:
> Add kselftest kernel config fragments for VFIO selftests and document
> how to merge them into a kernel .config. Having these fragments in place
> also gives upcoming VFIO selftests with extra Kconfig requirements --
> such as the BAR write-fault test [1] (CONFIG_MEM_SOFT_DIRTY,
> CONFIG_TRANSPARENT_HUGEPAGE) -- a place to declare them so they do not
> silently skip.

> Vipin Sharma (2):
>       vfio: selftests: Add kernel config fragments
>       vfio: selftests: Document kernel configuration fragments

Thanks!

Reviewed-by: David Matlack <dmatlack@google.com>

Some more things we could do to make VFIO selftests easier to run would
be to handle the vfio-pci module parameters, e.g.:

 - Make vfio_pci.disable_denylist writable from userspace.
 - Have setup.sh enable vfio_pci.disable_denylist and
   vfio_pci.enable_sriov automatically, and cleanup.sh restore them back
   to their original values.
