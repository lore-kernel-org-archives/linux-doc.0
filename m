Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796540445;
	b=mTmVB9QWYQzYuoFOVL3jZyUErWUVfTrZQV0VFSK7nCZDBwjw111DjjrWsVM+SnJaFAoW
	 xkTia6Z42Ldf7uAoxJnzvR39u+kQcXdGBHMG21yPkkGTb68VWcFNw0OH5RP4UTaM0KH2s
	 49dxI42DftGUauC/laTL43keimVbzdqd71GLD8o/UD+gEh63yGL9D2zAa32GUJ8W0UCSs
	 qDBGSa2ttiTwdzbOR867CecgEb4H/I9hNEz/IFyqeWn+Nc+ePPE68mMpamo7Jf7znmAdh
	 mJ4rdeZH1t4Doezu9nwTEkM2FGWi8N3uUkF3ppDsPOoC4Keh8E+nE7pd6bh1yZdTO5w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796540445;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=VZRDWv/pNVjK6R+VIWTtV1XmfjXTyzI0K0KKy8w3pCU=;
	b=Dm+Q/DH9MKXo0WBrDCcOXjgu/VOivYyz9PfATdJ9DjK9/IfJIH1sEwQ3Yxf9zP2sMuvP
	 7naIDb/3xH4qTiA9wlUCz9Dbvb08DwZvRkxXtCaFj5qe2z7mjKXLWR7eqZ4pVhB7u6OKA
	 Tm/G3VYubZRlbWxf+WKujTuwbIz0y2uJNmEuIen5Nb6JNh5uR46vucZHmJUHJ6/clXCMZ
	 9D6pkLZk/GsyoqQU69Cb359W3DTLWq6mimWHCXV20SWzuCB0BCcBa35MBFK70p/X/oXf3
	 rqQFutuLJZFTW2icVNi6oioaEHY/twEWOP0Y9liLkWjnC0NLauAvCQTxVqffZGI8ryw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hzt4wLSz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A5CC606A31F
	for <linux-doc@vger.kernel.org>; Sun,  6 Dec 2026 07:00:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A5CC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hzt4wLSz
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c527383d51eso222078466b.0
        for <linux-doc@vger.kernel.org>; Sat, 05 Dec 2026 23:00:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796540444; cv=none;
        d=google.com; s=arc-20260327;
        b=riteZLOMgQyRq5WATpokIO0s3YgAXPWh7XpzWS4cRqXZxcsmaitrdXYRB8lTHLvFkz
         hHiWSbSovV7WUDhJGdOdg8dkkdPyBk53gEhylwWOXgJhRTGfunLELa8CBpHk1VZHZlb4
         GAeksKml3utCeC0q4mG2l0MWBmYMc46NiV3udiARJkN9Y3lDbrkqh/jbtAVpn/bTRQB7
         po5fITJlUPZKFOVha7psrjATumjfNtNKshfQSHBMxLFP1DVObfvdMs6qMZiP04KA9i3n
         yI6vOShAm41Z02VBDKaTGeh2tBTtSz2luN5JOpS3uRd/E8mzJ1oWOrNOw2kn8gI7HdHc
         YYgw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=VZRDWv/pNVjK6R+VIWTtV1XmfjXTyzI0K0KKy8w3pCU=;
        fh=ZdLAIwpO31z5cg+gzjpbOBoV3g52IGThxQ5Y4ZVDm0g=;
        b=TnCMu3LaZ+AOjpvX85uXdzsE0Psk+gRP4TnxBtCrnzzzrlDsRfCz9piOmFDOQEG/Ey
         fWSw1VPpA9Ylj4UAwfY9BEv92DTXcd7MI9cmjyUgj03j5vPIz0E2fJ5AEfRc+l2TGjnr
         aiXrIyvDOJf3MRGZ5tvVLZ2Cc+vuxxwNghPDvBA+bziBSaIZnvADV1A06n5LumAKZ9qO
         zFHMD+FVPm65JyxOZ083vNweqRv6Lth4+lW8zb4ksppO9Un0uSpaw3IICUXtKqnTisRL
         iylN7L6kVNh827PWyOBop/szBdb3svK4RQ6e4Q10NpXQugdrMPP+jiUNel+L3+dsy7PY
         kZdQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796540444; x=1797145244; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VZRDWv/pNVjK6R+VIWTtV1XmfjXTyzI0K0KKy8w3pCU=;
        b=Hzt4wLSzhcFf1snG+/og9a7svUhjsG8GRTq/ypaMLbB9Y2DOwKZ0ZRGO3qiCLoX+s7
         c6VhXfRBReOIyvKq/H3F0TN17rl4KvGEI9oZa1tWcwmojn2EpK/0MCmuD5ycY4nN0uZ0
         BcSPBlHJVASfXaR3KujyjA4MyF+RaXcKMVZtI7fXhCyyKtIp4VkU3zAOByDDuKdrG61L
         QwGJG8g+l0WsOp47uQBDqdoQPcVGtxA/KekVVkJjlHPym5uXmVfhA5PoBrEBZZk2QBHD
         vly/Tjhshut2JoEk05In6d5+88ZFbBbqizBvTnIcihAXj1Va1Xm2QncgprA6cWU60wh9
         w3gQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796540444; x=1797145244;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=VZRDWv/pNVjK6R+VIWTtV1XmfjXTyzI0K0KKy8w3pCU=;
        b=NMJzJj4vJ7STEzWJw9IYQCvQyS7dcTOSJJu6XfKqjpJd6i9xnSB7de2oMv/Pn8mW58
         KcyjEVz6pVTHe4BJVt/e93z/k7DbScaycRBkArMww/kiR2jze6TigexmAN/gcocSywlz
         8DK1hdQXdCblgmxWx2jW7nDgXx56jxMZJ4UjE44EhARFs6+AdCDqJX5LElyi13884nwr
         RIyxRku5hgrCu9xmcho7pqjHzN51S7VbymDWBrNIt/txOJtUNhmacbl4z2Bqn+5xII9r
         gzc5DyZfnIBisTAYJSmGm4SKf3Ow5t0sJct1XoiiiJXG2FsRudsakz3jTbaeqlQcsXLS
         IPdw==
X-Forwarded-Encrypted: i=1; AL+hErHI2jB16Z8q3WhkwaNUVDJDWZQXibLOU0Ox0cC+ir/CMkgg4IsTCsQbbeD5UvBiVgQ4znnpNX9CDmc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFtn0u8AgpsJQrzYiqxu/TLE52tLbe6Yc12RsnST9VG1w3juLKz
	92ZphplyZqyYvBl3U/eH0EmvsUgkF1Y5hSttjF/k+l8+KeHyonXj6YkY9IHyPUfbIvqbovYzIxn
	uCuD1x+pD2DegdaUFvyfUrtu7YoQsgsk=
X-Gm-Gg: AZFdTZfle+cFojLYZQMdnyW+ueosHsZ3m8+0q/0DE+QLcSGLn8vaCLhxtt+PSEMve43
	98WVGMHKj9rXMLzHg4euI+YqnimeSV1FfXZDOPdZW4CvKZ+bAu93PIjx9dyki9+s+RSI5K8ubAp
	nphHeuhZXK8RK2eNoeZCMGwMDNn5SqGzq9UUC+YjPDbRuLQWzZL3E+mB6UzLwDYmHrkf1DPNhEU
	pzjZmgpnk0R7IlFTI68nuyfSXK/lik116oc8fddBu61/lClX8oXclTbmRxpbpnWCHyOJ4P/Qn3K
	pZzQne8sAO6tHDaUcAspoeKSyQrLfXiSgoZ55b+fN9jm4alRluO7+apN26o3VZ45NgndV2p42oD
	m9QKz69qoR1GBJ2ny/j4TKw5l6Qzf6+1H6iM=
X-Received: by 2002:a17:906:9fd1:b0:c52:58b1:aae4 with SMTP id
 a640c23a62f3a-c5258b1ab7amr519571866b.21.1796540443456; Sat, 05 Dec 2026
 23:00:43 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201-hwmon-da9091-v7-0-cfe7a426f645@gmail.com>
In-Reply-To: <20261201-hwmon-da9091-v7-0-cfe7a426f645@gmail.com>
From: Sander Speetjens <sander.speetjens@gmail.com>
Date: Sun, 6 Dec 2026 08:00:00 +0100
X-Gm-Features: Aa3M54rdb7MBrTK4f1CogygxdXq-0VsJTZ1fpuc735jcnrpDeqRbb4X4f2N5NTI
Message-ID: <CAAOJLPG=ryGbG-78Vxf=PeQmX3v2fGr1Hmr29iNn7oHyi0hjpg@mail.gmail.com>
Subject: Re: [PATCH v7 0/3] hwmon: add Raspberry Pi 5 PMIC driver
To: Florian Fainelli <florian.fainelli@broadcom.com>
Cc: Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Stefan Wahren <wahrenst@gmx.net>, 
	Guenter Roeck <linux@roeck-us.net>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	linux-kernel@vger.kernel.org, linux-rpi-kernel@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-hwmon@vger.kernel.org, 
	linux-doc@vger.kernel.org, Peter Robinson <pbrobinson@gmail.com>
Content-Type: text/plain; charset="UTF-8"

Hi Florian,

 > This patch is making changes in a non-hwmon include file, so I can
 > not apply it, or at least not without an Acked-by: from a maintainer.
 > Assuming it will be applied through some other tree,
 > Acked-by: Guenter Roeck <linux@roeck-us.net>
Guenter has Acked the hwmon portions but noted that the series also
touches the non-hwmon raspberrypi-firmware header, so he prefers not
to take it without an Ack (or for it to go through another tree)

Stefan Wahren has already Reviewed-by the later patches (2/3 and 3/3).

The series is already based on your broadcom/stblinux tree. Would you
prefer to take the firmware property tag patch (and possibly the
whole series) into your tree? That seems the cleanest route.

Thanks,
Sander Speetjens
