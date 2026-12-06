Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796545285;
	b=esHPNKQWzMtCUW2/uDIJ0+WiDCuV5utUKlczv3XL9ALHSkgs7H5AssAacVp/jQlPKHNb
	 5l4t55eCLD21upaVIeoTJJ3i6axZPv9tmjeozAw7g8T08lTpUbE0SUkDRt/Zp0liOOUyj
	 yrt0sdRfpqYc47OUm9po0/r1LuAuMIyvflXrnjV7DkqIl1NQ03Z0gK1naW5cZyuKcgpvr
	 2PnaOiCQ0M/BiPSgY2SFpmV0NHJ9Fym3xtCvkDJftE3rSRrRXoWCTWfiuLJhplBvbakNE
	 Huhlb3TouE1gfcjHzJmlrPhSz5sBPXm8+J6hikGb0BckhsD6nigGnXCSbjI1duQttbw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796545285;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=ttFCLqrur2Ut4NQvnSJIIGZih/D5YQ4Jh7/vUbbY92o=;
	b=tXV6af8/QRZMj76ZtkbD5nMUstNHE5R9ulTHDVVlw5BNTROCc2TZ65+sDkxwsVbvugXo
	 A8iy/s4Abkmp83EipXpQCSMsaUfnxlYWz0Zx6uIJ06MMJRWpInJ1JJjq0kwYT5ZfvOnx4
	 9gkGo7PNiIQ+I4irpbleQub8X3W3LB8DTJTPtoq5hTvS7dkqd/RJEQDnAeFGRAM7FP5mI
	 Y97gzDZPB1XQG4x9O5qRkIbgKkZmlsbCZ7Bf9mvCcM+kojo/+GPMJmWnc0VpQRKRaxhoc
	 mDQT5J2ES71+FYvnL/RMOB4DE0qbtT49m08+kAj16JO1cJQ+Fa+nwIyO3Xjb7wtPkeA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qet9Mr4v;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8598D606A322
	for <linux-doc@vger.kernel.org>; Sun,  6 Dec 2026 08:21:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8598D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qet9Mr4v
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6b8977f2785so2543695a12.3
        for <linux-doc@vger.kernel.org>; Sun, 06 Dec 2026 00:21:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796545284; cv=none;
        d=google.com; s=arc-20260327;
        b=Ta9ZX4P3YGmcYumd2v+b861DUPjzoeBVwc/70OSfafk8Q4WJ+hPQxrZybvFbZgujed
         zRA1qu78ZNCdY7q0Oh6CYBJv3+xItoQA1Io1H73pS8TdjfHBoONUw08crX6Xos2Af/yZ
         kGHCSlZdJUrq25iet7EBYNHbor+pi2wj+aD8AyMUBIxWXywKjAJLnBnCA0D9z+6W5tT7
         C2gbRdIEx2894t389TT49FvoV1wMsa+PhnSu0DZOU/h5Xcc914/yr2vBmhU7D6/FWT4E
         9+87+HCfzPqmuHYvMzcQGr/7MzHuJeElhitFFYcLoE07ggPO9fXuX6eitUHK7Kl7tLpx
         0kvw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ttFCLqrur2Ut4NQvnSJIIGZih/D5YQ4Jh7/vUbbY92o=;
        fh=3WmoxBIeMH1Sjppdtk14b6JyieL9ARCWSHjJPaAuwfc=;
        b=ASXjN1un4ggvqybeML0ZI4DF2uR0PZcAwfB32bTjz9JqdgGMYJef+uTx+6EstZz5uK
         QXqKP6Y74830/AUczRY9VJGwxRfoPBJw1NeQx+C73GNn6HPOLJ0JwC/C7Cpx4lJlFEvp
         6ND7ZgTWZhr0DvKRQC+dJlpBNypGmc/bWK3N36uefZa7IO1ff+kNcyBaj5A8d7iMZ+G3
         +bntEVISIunYtgNZAOa5gljvUC3aUnfhsnf+xZCQOgfIFBWVlkO9KJNnWH8kqLwhTZp2
         tuHH2X0yUC8SKhqwzRVNT6rUCe0pHB1vPYmwuCJEJhiPkgYtzxGfZDbPb43FJSbPUVaZ
         ackg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796545284; x=1797150084; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ttFCLqrur2Ut4NQvnSJIIGZih/D5YQ4Jh7/vUbbY92o=;
        b=Qet9Mr4vuadYIv9dLlen8EZ5Po7hWWmjJP0r6ytXrq1W27hYaRHlMaZ9KBYEtUMnLY
         RobPIEKQ64/NuVFzPOSsIZQEZb5SZ6sLrcB7tQFo1Abd2V1JftkpARe0hmIax1yWZEUh
         tqB2v8H31Yurv07LISKpLwdjNuyUnSTMXowEqzVQlnA+D/vHmfAWa3CU1UlQ7YA9h4iO
         s9p2RGDAsG/TRrg9glYsFeIMEwn1dqlaRHmO5NZM4JHhin00PlW+mXm2Gaeo2/pWFRbx
         4S4USnGtQdpCR2FTQNOKUfhPUKLytxd3HLLkfzZmHFH+gceJmfndqV2x8V67c9l6O0KM
         isPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796545284; x=1797150084;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ttFCLqrur2Ut4NQvnSJIIGZih/D5YQ4Jh7/vUbbY92o=;
        b=pDU2AAkQYLySnoNExTZjdMEfGULC45SNbx3UNbTkRgyqU7mAl5DdC7+2um0c3LoS/t
         rJezHyKypwkuKXW/DzO9fwSRAu04BvKUcSfyRdbB8hM+pCBjJxm0/e1CxnLzHy+VHWvi
         PU0ch+WSqkjLMFj1McFjYl/qkWFPr0KbeoDO9kwI7KJn+WtURZoHt6bFaLTEDdnY+RMc
         k8CJdyJZ81mAAi18OIakvE5ha67HRCBEj9xh5Yd8Koi/mAZ66gkrz/T3cZ4356gCcLhC
         qE0t+dew7iOqeuVPXBZj/nWf0mszigPVJk7O7pLxDIDZztL9ExXUnwm8UaiOnGKtIZSy
         f4UQ==
X-Forwarded-Encrypted: i=1; AL+hErGBs2ymD2tCv7ZtcPuvwOS2Pv8NaRMFhJXANPjUP92018zQXYIInr+b0IBkxLGLGFq/oWMvac0dTIU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGX4SCbCt6l3bwt/hUk4yBiflJ2uplknUFp12xKoLd8fVrDpdF5
	VJu2qDgMng1D/iDIN+Z0BkdS/fv+fkCz+DmHqAHolbSv9nDYcvB1hyhJPLanV5OI2N7paylJJCR
	ONDV3+cD2v0oedVSmlukFGZmzr8xZpvY=
X-Gm-Gg: AZFdTZesB/oxd/kou3ljqKPkUFBRDzAfASqFxAd8+8RSmq1kI5dBe5TEBz12Bm6oNmF
	UMGyBrmupYOc3YWFsLkD+1rhnj0Gu6SyzGogafAV2ONpg7liFixEBKg7uovSE5+UNAes4NXuuBV
	7pcWvXYzlF5+Vo6lKSYI81QVIM5d8fE72erO8XRt19IBx1Ce9QxZqb1NATAHJkFSEO5W/BZFak7
	HSDcgxlSUnEC60hOcs6eiTWOhJO+2WnYJlZWpedbOE7eJbrnHtiNjgqEZ+sZkuZWUaCbP5ja01t
	0NdRgMLzP9kiymRaqy3nLsSMdNoiosDBELRZ6yy1qKp7cgiGZlfX6/kar/mZc5KWnCy+UNARIyg
	jGC5E9Vf5D2zNCABziVIIcssUTTtbuSOyMNA=
X-Received: by 2002:a05:6402:510e:b0:6bc:91a2:2d24 with SMTP id
 4fb4d7f45d1cf-6bcc1643a4cmr5483546a12.11.1796545283551; Sun, 06 Dec 2026
 00:21:23 -0800 (PST)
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
 <CAAOJLPG=ryGbG-78Vxf=PeQmX3v2fGr1Hmr29iNn7oHyi0hjpg@mail.gmail.com> <8f39583f-b741-46c8-bfa0-984d44f4e680@roeck-us.net>
In-Reply-To: <8f39583f-b741-46c8-bfa0-984d44f4e680@roeck-us.net>
From: Sander Speetjens <sander.speetjens@gmail.com>
Date: Sun, 6 Dec 2026 09:21:17 +0100
X-Gm-Features: Aa3M54qudOqB_Wj9SMtcl1CMzEyl8qgSKknl9qcq1TTEmQFtkGcM_JT8IL2PHxo
Message-ID: <CAAOJLPF-WW58QQ+dU136ZZxOKqBdTukz29P_yyNb_HraCAer6g@mail.gmail.com>
Subject: Re: [PATCH v7 0/3] hwmon: add Raspberry Pi 5 PMIC driver
To: Guenter Roeck <linux@roeck-us.net>
Cc: Florian Fainelli <florian.fainelli@broadcom.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Stefan Wahren <wahrenst@gmx.net>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, linux-kernel@vger.kernel.org, 
	linux-rpi-kernel@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
	linux-hwmon@vger.kernel.org, linux-doc@vger.kernel.org, 
	Peter Robinson <pbrobinson@gmail.com>
Content-Type: text/plain; charset="UTF-8"

Hi Guenter,

On Sun, 6 Dec 2026 at 09:08, Guenter Roeck <linux@roeck-us.net> wrote:
> This has nothing to do with preferences. I said I _can_ not apply it.
> I did not say "I prefer not to apply it".
Sorry for the imprecise wording. You are of course right, you said you
cannot apply it, not that you prefer not to.

Thanks for the clarification (and for the Ack).

Sander Speetjens
