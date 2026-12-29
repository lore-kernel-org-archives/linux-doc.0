Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798562528;
	b=wx7ad/P6ZunfnTA+4lCyuBia6NwEKt+3wXd/md2u5K+4lCSx7KOq90S1guX0w4K1qfFc
	 PvvwtAZYX4KczfIdJ2vw76MCtste940TQmjZlctYYAt4xjl4PcJ61sHbxqdju6jk+4w6B
	 HzBeYcoOtKkFcP8f7045GKOF0rsWMGkyIce2/s8tsovMT5W+Eu653RBtPj/NbjfYocw5l
	 s65AXPLutcZJfOn2Wi1rjizr7q8U+gdkjZqNJJDIfigKL2V8s5JwBKWibhp6y0yL+Ye9V
	 kNRiDt7S0b3WRjnLpliuzAVHiztG0c+qdzmxb2zJIA7xVvIe4nvaSUcKkpALn2/ynOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798562528;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BxeffaiwwcFR7ZfK/6xPW4Q+3CvJ8NvBX2He5XsxDrY=;
	b=ehwkUMxMb2kLd4Q8WeRfckMn5zSHKoTgBi5qua6aUYHIJyTk32EX8oR3g/Asx6mR+Wl9
	 UthBhIY/clBNXEEhILNtrVhJ1cGPl1053yyZdbp0Dr5wKuoYtEPhaWfzIxSqLt1dYWe71
	 aGfNqnUxyoJhgkym4pG6bV3vqnld9GRHzO3muP+mAM8dlGbyfQdcBErTSPR8WqGgHqZmq
	 32paxZAmCesQnw3IuzPmIf79YYKUBeJlEE/Vq+v9IqsQO6ObPZbmEHqQh2AIE18oWnUWY
	 XfQtfi4ahwq0dCmJ1HM2MyUzGEqULsSWfOOFHwFM+j4CTo4r9EgeA9PhEn8rbHn4Stw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X2WSc3aL;
	arc=none smtp.remote-ip=209.85.161.51
Received: from mail-oo1-f51.google.com (mail-oo1-f51.google.com [209.85.161.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C04C1606A31F
	for <linux-doc@vger.kernel.org>; Tue, 29 Dec 2026 16:42:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C04C1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X2WSc3aL
Received: by mail-oo1-f51.google.com with SMTP id 006d021491bc7-71dfc4d5104so3669827eaf.1
        for <linux-doc@vger.kernel.org>; Tue, 29 Dec 2026 08:42:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798562527; x=1799167327; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BxeffaiwwcFR7ZfK/6xPW4Q+3CvJ8NvBX2He5XsxDrY=;
        b=X2WSc3aL/cKwPr7usw2TYikTjPYJXURloJ4sZST9mc0m5A4E1rtEybDUq7U5sxXivN
         XKPcZGOB3HjevgevGI2UnagbJ8atwxvKQWef/fsmAkBto68gUQhM2yRQ5bMAuwzpJ/kh
         lJuWTKaD//Sk4i40ncLidsMcMQMND70zC1vYMAcoaHQ9kPqQhHLmJVBf9hjIZwrhEVLC
         cZHq4YInbpf5Tkxuv3FuxVifHfbB+5RRb7OIc2IBV8jgosSIr2T1Nx1/TG/4bWZs1ngy
         ojM36C/kdECdfDAz+Go3D1LBBbPX+S0Bg2eLRRhvh3HOA0g+C/tJk39ZNPMsSFAjMPB3
         3B+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798562527; x=1799167327;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BxeffaiwwcFR7ZfK/6xPW4Q+3CvJ8NvBX2He5XsxDrY=;
        b=OMg79fuOmRjjGVxxFAPeEDWopqMJFYSGefd5QqecMI8G9U8v3x5IYJDt/pSK79u+70
         EFIN3ptXqAlYXaTuhFjnQkH6BgxwIyCG6PTViNXVYLX3KfBSHB52VMJX58l+3zuAKLxQ
         zR3QCchRPmq3gXkBdDbePS01PHvndO6o6g2X2dRp+81uXqj0RNDgzi/7Bz4CdYt4DcGT
         RqGGdz/yOz9aTp5F2pGAYTqFonnqKVNWWnU2N0BBDU2sobswO2eWQeozJaOm6d03mOuK
         ZHQtNmkXexJmWql/GddnVyCD95VZJLPV+cdsaLusPnS1EWo3ElpwtuPTi11b5OY8Rda7
         FU1A==
X-Forwarded-Encrypted: i=1; AL+hErHT0HiRcmjAkFDDTxWGCd0X154GzhiCPIefZeAzwTzHJ7klqkPS6HBV5yrpZtcSiXYycq9FL6amPA8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGXquntILCOyFcu7J5vpAU2B7z5wUJNV1MvUSziyuMzgG24UfSU
	gFkdUcuP0kREztAsr0M2z+ufHgt80juJyXrLBaLwJK20DYT4eQHDbrLd
X-Gm-Gg: AZFdTZdlwPiblvAAbISi6qAZi8KxT7Akzzm6dqFCwrsEePLyXjR0KRXrb8bJ3QV1v3j
	8CHVleGt3IixKN29FFfBh/5T1bz00rLgzL7Nih/uMvizAn5Oux073CFl9Y92qxP8UPxzuPUADTi
	5AIKw1k17la6/3y4qIsBgiO77srl+s1egg+8exfv05VQb16xRlHtvXTDxfACJeh31cmOSnHVat+
	IRnvkvpPBy/Na0zLOWDw7OSahunojgXTi66ifvRjY0mymad4YpXPCSnsJHg2jiDg3XmnPqLW/YT
	Yz8qBElzhwxJLHy97ptnQu3cUA+0V+kk2C54MFhwQgMIBYNkGHDmdRglNvXFiGrDzvV4pAAn+wf
	njQe1AFRlt/DusaRk5vCcr5++IXCBzX4vuM8KXouk0w7vP8HD4FtmTs5EUtzyhNR+V1YAjhvu5O
	wooCVhsbJADVoHesHl06rWp8xZb3Wtv2gyTqHXlcUddyXzF5HDPISFGR+GEcTOMWPjF+ncybDbd
	QQVQBBYHPGW1kEbho4BBe0Y/A2N7zNr/BuId9GpBFGV2DTQpJVNw8Lo733rFhNhWO8zxjFfxcWc
	2gk2PyeYvWQkopoJi2gxnkWE8C6YWJYZAee2LXty5D9aLl9S00XFT+1Xya9W4D7C+/nnWVmpXDA
	EbzVq8Owl4bu11zTpPBv0hnaGiAUzEz1YIRObIWtf+a2jxezQtaEvPn8e7zdo2nYCuuCt
X-Received: by 2002:a05:6820:1891:b0:72f:a9e0:bbd0 with SMTP id 006d021491bc7-73ac695fcc5mr19246027eaf.48.1798562526652;
        Tue, 29 Dec 2026 08:42:06 -0800 (PST)
Received: from localhost.localdomain (c-69-141-67-19.hsd1.nj.comcast.net. [69.141.67.19])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-528f7acbbb8sm9056835fac.1.2026.12.29.08.42.04
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 29 Dec 2026 08:42:06 -0800 (PST)
From: Aditya Tipre <tipreaditya@gmail.com>
To: ssaha2000@gmail.com
Cc: louis.chauvet@bootlin.com,
	dri-devel@lists.freedesktop.org,
	oaroraetimis@gmail.com,
	hamohammed.sa@gmail.com,
	simona@ffwll.ch,
	melissa.srw@gmail.com,
	corbet@lwn.net,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	tipreaditya@gmail.com
Subject: Re: [PATCH v3] drm/vkms: Keep composition enabled for concurrent users
Date: Tue, 29 Dec 2026 11:42:02 -0500
Message-ID: <20261229164202.56328-1-tipreaditya@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <cf707888-8379-4302-ad37-db8fcf4530ed@gmail.com>
References: <cf707888-8379-4302-ad37-db8fcf4530ed@gmail.com>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Sidharth,

Thanks again for retesting v3.

I've posted v4, which addresses the issue Sashiko reported
with vblank acquisition when the CRTC is disabled.

If you have time, I'd appreciate another round of testing.

v4: https://lore.kernel.org/r/20261229163921.55589-1-tipreaditya@gmail.com/

Thanks,
Aditya
