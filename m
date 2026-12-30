Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798623665;
	b=l0bIW3zaNRnNht71YSxD9vo680ma692NXesO0PYaKTF0MvFKH9x5GM66/uFzBhcVk+kO
	 rZjE/tqIO14gKiJ6tLs3PM4WV8j81y9me07XGfCaX28hS9YK68NPaEJMoY35IJY5RzGmc
	 wjDfkR48uMeubNY0aeWT4z4O8DDXri+l+ijDPHr9x8m+wHh1hdRExR427yG4KQfMMOiba
	 guDmSw0RL8pza85GoIz066S+8TpqNFr548Z/znSZcntszD8qrIKRe0KzX4aHfL4fTuIsY
	 z8unVYtrSiO6a9ztoVcVHZOczidCp0Qi4u02Qtcnr4uTIJJocT3OdL0hbpBhnZCAhcg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798623665;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=MxSIllTRXHjiAv7UFGBNxSb8qh0JxkvsrJaR312VRf8=;
	b=AsjMPriUa5wkqU6HpqVdXWFenIcLjOgazsP87yzeTPql9TMxY5fHfzWx4wtc+MzbuGzf
	 xxNxH2nesebffrJlS9itzks3wDTwiXenWrvyBnhsAhrBWR8rOeZacLRTqGfO7NiJlBPO1
	 zuzKvTK9Zmwj2tdNmovgB1EpcL2bMx8M6R7CxLxZw9x7TtklzUNcV5Ivud5xXHJtaNa4s
	 O5nIsBuXcsQEw9jIpZ4nCJ3uG/dcxarXWJinXjBdHypeISTf9XFB0ygDsfPHr1GLgbnHm
	 ITCOwVXW/nO0gq+cuREJrFN9B9XnGwBbUWt2FHu341Ds22z9IEK9ruWRodXIbya5v8Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SbiQRM2m;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46B71606A682
	for <linux-doc@vger.kernel.org>; Wed, 30 Dec 2026 09:41:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46B71606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SbiQRM2m
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fd5so7681692a12.1
        for <linux-doc@vger.kernel.org>; Wed, 30 Dec 2026 01:41:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798623663; cv=none;
        d=google.com; s=arc-20260327;
        b=rlx2LVbp24DbMVtIrKdIGaXpGTbOb/u5cfKIHMUhEkY2q7kOTtOQRT0dO3ubJnfGO6
         5LurJ6yvpg8dJ1W2ngyr068MnOH0fYq9RyJTZNRzUO2+e6Z50Wi1JAgfCERSt7/dxedb
         htNTMZZjRXNoErOkU+2G3Xrdq6tHseiilPi3g6S0QIL7oNYyxjERsXix8mbGEIWdO2ua
         jov4RtY2DUttmV2fl2Z0/PNtPNrbc5e0CyNDd5/lnEG/54bpm0mDvmStDtzKz44LjNdU
         gqKZnOT0LBpWTd+mRlHXC5eBVMqFxUJRCF7B/Y6szjwdHmUT46Vpzog71SMslcDKlRQ3
         YLug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=MxSIllTRXHjiAv7UFGBNxSb8qh0JxkvsrJaR312VRf8=;
        fh=4cFdbAuyfsobBtvGLH5+XQweWuPg2728ZfYGBCpPjGs=;
        b=pA1gMq+b0zdjgfXz71vbW7PFfVOABkrmyi4zp3Msli1z6/CAFnLYMuKpuIge5Z3vVu
         2qjC4s3499Nkt8+d3epMM8TP2zPN2vg8dyT0z4c0KylVKlCXCRMFoDcllmeikeYbKZkE
         Tm9cpmxS2eiGFSykNVjXbNRXbf1Q3MO6SWyvVp2YV9xtSqWxrR8xgBT8UiqggaN5/GOt
         1Dj9Ndq0JXihwTRJvPBcdv4bo9oSgiq4qXkAvHi6Sj09CPc7jN/GCgfZP20wZONcrC7p
         76UjFrNYLGsmtTf9x4zFI18veXQ43osJy3advcXP31WXZz/FJMsuLZc21PY0aV26kTBJ
         LZVg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798623663; x=1799228463; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MxSIllTRXHjiAv7UFGBNxSb8qh0JxkvsrJaR312VRf8=;
        b=SbiQRM2mpeU8a316iSlFC5I4+Y3r46C175As4gRzAJjHS6CvqATnRlJhF+x/a3vyTF
         oRhKOQrokJP4RjO4beke6LYpOLCx0STBvx077niDRlPjByEwlaYnFRVjtmDsYnewHNCH
         4dgitCw3Nlkz3MLzJifR9MPF3TN1tm6/bn+V/1rXxzjwlrODv19aiNj5gSwVUo5xbND0
         oVeaNct5jJfC9to4PBNCFRgCa6EiqsIsXFVGK1P4jMq8REtPl6FTpib++DRdV0NkKuM+
         HqkQR4M/F0SqHheNoAbepQbjwvOdrNN2v/UEhgi+npRFQj41IAyMwneIPz59glUhg+4o
         Luzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798623663; x=1799228463;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=MxSIllTRXHjiAv7UFGBNxSb8qh0JxkvsrJaR312VRf8=;
        b=pOKgh3A/lWq0iU1YA2Zgvm/HkhYayDRDPboHI15bPQfHbbi/ykWv3IZMY2N02CF6L0
         z4lsTaE+O1UCfK+5yfmXJgSwHtChdyzotw8L0bXbFsKGgPVKqFaxHPBkWfVxF3uV5e2G
         HPG7HJaqnROE08ZR5p1WaobrZxr4aV19pi4hCCVCXSH50VLFKNRNX4eBX55jJSWY5uYG
         TNb1ew2xim3GbJwynMSrJ/JDpZ99yklUMlKvJZDEE5usZ+302ufBNXxYNiG5/vS4+IJB
         1fnr0Eb4zVC/fy0aCHBWLSONhAalmDoI/KwRrP1yQ58XruU4OrrRuTWiVyT/xFEHFLZQ
         uUgQ==
X-Forwarded-Encrypted: i=1; AL+hErGhlJq03HcK6lmidOXZBcezQJxvAHIqkiaX98VsIEhMX8D3CdcEt4EVSnusC4TPn4YGO+kwGTTqksU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGZidRBxAPaBSg4vuLe0+fwU/gaUCqBsp2DE70yZhyBKMgW6iTx
	MABjElHfyldVPktzo5oCn0LFtR3R/KM0p+oizE1CvhILX/S5IJIafJvZtWSYoOfyLH6iPUmw8Ts
	voae9SiePavd7AdKW3R9/PDmceq2CoR8=
X-Gm-Gg: AZFdTZfN7x+ZiQnyMGBlvHE00h3LLAEU5sHXoK8ArmgBiv7r6CwSrlYMuqSxTZiTBe7
	+IuoWFEVs6hCbiNlOv57QRMynZEEpKQL2ijcUs6oaFlkL1i5X+5Uz2ZxQBlZ9SvzqQn3houOScI
	tWR2EAeiyEVx/l8MdFxL1PcyXqF9V8l7j3YcsEyXjG58c+vVsW77k2+iYm6gn1eFuqGKYMxGczH
	6j0Wu5uXL0F/yeyMkT6oDbpBOUeDDskd0petdt5KNzfol8lPZxrkwqd/mBYxgrshVsh7OR1mCyx
	DCKnd9NlrOKI1wRWVodS266m/xRPfTn1NGtqAjPxZxw3RENyC8PeeYUEbstvJrmlb9JItw4lDBk
	BFAP7xtmqRmRHWLIBrIcWwxBralLhgtpnnYGcwp2sSHecsJFw0W4Lka8Di5p9Pu+JEJenztFm7h
	aW29IVzAWWDjTONNw=
X-Received: by 2002:a05:6402:2113:b0:6d6:38a0:9473 with SMTP id
 4fb4d7f45d1cf-6d638a097famr8245121a12.30.1798623663088; Wed, 30 Dec 2026
 01:41:03 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261119-hwmon-da9091-v2-0-d6c624272a9e@gmail.com>
 <20261119-hwmon-da9091-v2-2-d6c624272a9e@gmail.com> <d31045cf-389e-42f3-b894-e2458e39ee64@broadcom.com>
In-Reply-To: <d31045cf-389e-42f3-b894-e2458e39ee64@broadcom.com>
From: Sander Speetjens <sander.speetjens@gmail.com>
Date: Wed, 30 Dec 2026 10:40:56 +0100
X-Gm-Features: Aa3M54q3itKnGPd7Tz2S900m-wWTCDziufI0L-J94eJCnOdUgh56VE_rOxXuTis
Message-ID: <CAAOJLPHcitw_O_-kMBnuCa9NF2H14qWMgfhj94cstrmot+TctA@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] firmware: raspberrypi: Register PMIC hwmon driver
 on Pi 5
To: Florian Fainelli <florian.fainelli@broadcom.com>
Cc: Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
	Guenter Roeck <linux@roeck-us.net>, Ray Jui <rjui@broadcom.com>, 
	Scott Branden <sbranden@broadcom.com>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	linux-kernel@vger.kernel.org, linux-rpi-kernel@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-hwmon@vger.kernel.org, 
	linux-doc@vger.kernel.org, Peter Robinson <pbrobinson@gmail.com>
Content-Type: text/plain; charset="UTF-8"

Hi Florian

V7 is already merged in 7.5-rc1:
https://lore.kernel.org/all/20261201-hwmon-da9091-v7-0-cfe7a426f645@gmail.com/

--
Sander
