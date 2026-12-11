Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797014999;
	b=Tbd5Uefrr1MAQiHtEjk0ZaPmWNqjVfdqXmI1pLphi7inEfLDcXqFdTy7xpgXC1O/hv2w
	 FeYYqwFTkT13a3XXTNKJcjJbri688+DCnEOCzLpV0i8ZLwqLAVDD6Zni0ZhhS6MAloA/f
	 PA/oLssg8PojzoLQYruRLRIpY9O4mJxO/I7F/WIBjDTTWGwWlg8P/adv1GYJlIS02Mu5U
	 0NKUHeNHOxpttB81iRmgVDtfODAh0Us+Wt1lMPnykkZLmJ+iHwY8ZOmhNqGq8qOGYdxwd
	 ZQjGOoaFkgdtseUsJbCpKt92Nto5/so7R60HtjAhlMmaR9mN8nVHNvXUKlFr04d5LZA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797014999;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=FcKQwjwvP4dL0d0+BaEq2GDnas8Hw+ZwkulsyTBxzCE=;
	b=j9UUu6d1sswtHeYs3iXi2C/IHdEsfEFPpJy51foOwzNySnUK5INqvUeaz3vMg3mKpK0m
	 zeBR5sbmVbGvEmYisRHsnmC58cncpE/DvGL51gKP47qlIV5Emu8it0bN9fylzBSdmEJQm
	 7aW64C8fF/O2sgiJXrgDvCndo9+ZiHvFw9FgtbsUhs35BE6+evzgCGDIUTHX2GTCs232b
	 1XsF3s1SIuCmndDiLXnb59Cj4Bw7xFehezRm66pjaDD3yehANc9z2xP4j/MqJQtmKOkx2
	 /B64EHPFygE0pUZZdTcQFZ0zVAaE2OUqCuROmjIlhvt96bkkvh+jE//6L+0NxdlcxqQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="L/7bR44x";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.41
Received: from mail-ot1-f41.google.com (mail-ot1-f41.google.com [209.85.210.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14340606A31A
	for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 18:49:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14340606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L/7bR44x
Received: by mail-ot1-f41.google.com with SMTP id 46e09a7af769-862b3938d98so775096a34.3
        for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 10:49:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797014998; cv=none;
        d=google.com; s=arc-20260327;
        b=ULthoaBC4btMqQqFSYkvn8QAClDARcUvNzidC+93HDNCh2iF347rHphgRhWVa/OXt4
         ccsUWpEo6pvNkYcQdSv2sqpgF3o2MPiVRSKq3rDtKMZaMQ7TQ619xMS9MFwgkhAEL5We
         Bbu4H7GMZ8l4D29nm+eSZVgO+t7YAu4TFdIUDMsQ+36oVQQhv6D0n92PSMXNfVHaUUoa
         NP9VHhdqRAgqMQ2nXYNtdUX/vulIHIr5DoVj/ZiNC9ePoNUwKBolFGA8hhmUb3pYRPCR
         ywqa2/e66nrnex7jeXb6Y2SqKFAz/wESnJM5xWSt9cWaMB5UIusgztrLenahZxoihJHx
         4wfQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=FcKQwjwvP4dL0d0+BaEq2GDnas8Hw+ZwkulsyTBxzCE=;
        fh=QiPDCuaKk25XfXYzVLvPWe6iNDMPoudMVRsDXFpM7Zw=;
        b=aOYZHuMOWay7O4y1aN1tL0tOqJ0OTq0J0I8rgTSc8M/dcJ3VOigfV4veJ/wQHAr8S6
         XtG4GHBM0AOj4c71zjgikytImwOEfqg2mwD24SuqJ0cqASjQDLqWKeuDEPAYNb5Gbry5
         t2dm4AYNcUJ1KofdExtyC8vaesjtPhl5HaapLIaZ1ikByPxJnHPXt+fpFmNq4Yx3C7U5
         JI97+WGyv6CUhJQqT4y6xLvcDmF3sp5Dxpw+3dN1jUlkWPHIDt/fXNMV92ueeyqVsFuW
         cXg6iRRng4SKjNaiM2iPGexApQfVVMnLlTsAWY6T2CDSg5/sB9ci08xCeV7Re0rLzIGi
         h5xw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797014998; x=1797619798; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FcKQwjwvP4dL0d0+BaEq2GDnas8Hw+ZwkulsyTBxzCE=;
        b=L/7bR44xEAOYsuh/5+iFVJbKTVZzxD5xdXvfW+IquFXRz6LzIBWhP26v07HK64rpKu
         i3wGq2fKeOzO/q0QDBmLSHTLDjw5hmHVAA52DdccDBxd/GWg63CIvdYO4nH2Z+wo7eBc
         g9WBavi3EM2Xza5GdnmXuFv/jPlxDK75kShPxmnEwekgCjVoSrtTvVGb2gXfV2UPA71Y
         jD+WKNVkguzfqX43gZ39KFOSd1VjO7SZ7bMVQ6KZllYp+HKAaLhGHbxbPYKf9X8wyQy2
         hAwhNuzFAwZLvj02Y3bPsXgROpuBblImpV6JL3BHcpnczB7CNam4dekMYKpgag7zbeGE
         1R3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797014998; x=1797619798;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FcKQwjwvP4dL0d0+BaEq2GDnas8Hw+ZwkulsyTBxzCE=;
        b=TlebQbT1h84SV7k2O2z0VQgESP8+xlPMypVTe74rW+/XJ8xlD2YlFtsxFxpXP58j5n
         z0tOq4NeIiEx/lEt10aeXfqQJ7LOku8IP3i9D4OEOSINxCpECAAc1cqJUvVz1bKt/eXS
         B+ngXjKrbbI/BHH+hMvTqq7KWkWpylYSkPsyZ/F3dnjmexDPBmflFGJqgU5l8csS4nO3
         lunpM/fQUTBwwOcVueirCbV7qtXxuLskF/LL1uZbjEYDxpTTBx4el6MYPlnWvoL2uODw
         DYH4TsSSGAPaBEV2b8i+L8Sz9GSbKjsbnkN0PZ13QL+ymHlGv4JFpptK4yMpf6Jd40jJ
         ZoUA==
X-Forwarded-Encrypted: i=1; AL+hErGVQXehw+x/TEun7gSlYRDjb9hm9FRCtsRxrNlRxGXiDHCWsCbyzxANJFEpcjcgOwWJ1PfW/TrPFy8=@vger.kernel.org
X-Gm-Message-State: APuU4Z91/NbxFmUb9xw1NjodhMm3wduUpioDTuKVTTM4fW7hkK7KcWTW
	MCy7b681pYgCLuLiwOaB3C2XE7UVmMECUAG7RwR9X6OFo4YZEW6YpL1AaapMA751as51kMnxTcV
	dlKbMsnqEQnbQWOAwDHb2/lO3RvRFm5E=
X-Gm-Gg: AZFdTZeEYHls5noy7iiUV8xi2mYoJ9tz1XS5Ez6lqBPnVBj6BC6oOQwtOH7YiZjtu5h
	WyNfHYlxenSNmQLv94Gni+eLIFy37AVg1pGuURzjmgjdZEhRAuQDXQ/Gnnt6PrfR0FToRjHUo50
	VDSLQUIRESPT3OpIttlTFSQxv9zn8pZlhH6nUp6D2iniUFKYvmtGXL3DWO59MOu6ViUCEc/8kT2
	wTPwmyXPrXF+Kzh1c5PIyFbj47vgHFbCIJdrNKE32qqzL7PavvumvZjvucApQTubgnGSE2Xp/cz
	JYo7DGOQr1GOYFF+n30J/yCzn4QJCzc6zWyYGvEow8TpIeVOS3IXE8Tsy2uo687PSmE9lgCmtAY
	m4xKMeXozxMiRydMv1CVc2iFy+W5dGgRs91+oIUDbpi739r/ujfIB23TNbBhmAVcYJlNIxRsloy
	F+VeXJmDlq/Tg=
X-Received: by 2002:a05:6808:1b90:b0:57f:4406:a2f1 with SMTP id
 5614622812f47-57fc5e79147mr4061327b6e.6.1797014997929; Fri, 11 Dec 2026
 10:49:57 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210204719.1097647-1-mmyangfl@gmail.com>
In-Reply-To: <20261210204719.1097647-1-mmyangfl@gmail.com>
From: David Yang <mmyangfl@gmail.com>
Date: Sat, 12 Dec 2026 02:49:22 +0800
X-Gm-Features: Aa3M54rfxyYT_amyShDF3m-wvWqFt8YiYluv1uUQz7iR_AIzLYlziDYPvqulaYs
Message-ID: <CAAXyoMMUBMfLpBT+W-_=Rhgg8iZjZQN+BvG=wbiCoFdQzBs69w@mail.gmail.com>
Subject: Re: [PATCH net-next] docs: net: fix claim about ndo_features_check
To: netdev@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 4:47=E2=80=AFAM David Yang <mmyangfl@gmail.com> wro=
te:
>
> ndo_features_check is not called for every skb that reaches
> ndo_start_xmit. Direct transmitters such as pktgen and netpoll call
> ndo_start_xmit without passing through validate_xmit_skb(), and skbs
> produced by software GSO segmentation are not checked again.
>
> The statement "called for each skb" read as if ndo_start_xmit is
> guaranteed to receive a checked skb. Fix the statement.
>
> Fixes: f7d7d7e2a53c ("docs: net: refresh netdev feature guidance")
> Signed-off-by: David Yang <mmyangfl@gmail.com>
> ---
>  Documentation/networking/netdev-features.rst | 10 ++++++++--
>  1 file changed, 8 insertions(+), 2 deletions(-)

Background: https://lore.kernel.org/r/20261211080403.1140438-1-mmyangfl@gma=
il.com
