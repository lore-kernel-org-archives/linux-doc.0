Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797377707;
	b=j30G6nbbE5U4Wi1p30/4ilupxpk7RwO/P+fNykMfvuGyOLgyQJgzhad283VRos9398Cu
	 SksgCBpLOgt3H2VDqnSlVmsz3NZSpXMLKFcjzRRS0pZEK5V4iiv9g1agPP5XAx6eq9POz
	 qTFrSzq4NQhgm4/LZTmOgFgVChDfbREM96ZNM03cSifjZLquwi05Zn9iVJFHqLUTTSEDO
	 GZrRmfGgVr0Hd+e3mNDwYpGTuzttY4oa6YtbB1xTd+TrGDJOhir6NN2cP93uRCzrdSRDd
	 qpeB0wJ8BUWPJg4/RBB4I46cRuKlSkNgk7V20fsfDF/Z4hIWwprR1q1X1/DLneKRFyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797377707;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3ek+/VSg5BaFAlqPP/Oqg2JwK3tXSQI+3TIFzcd4ii0=;
	b=h7H3A8gF7NNXVRJkgFZo3qZa8q3cLJ/w9srdeqnzSdgEwSvSoSgHBxMlgqzMblCRVkC7
	 4yaARm/bX8KmTPlGCj4CqXFFbQqahJl56Kw40efnXJK7lE16K2qnLnzc+8kUyr+TdzuEZ
	 xbZDSa3TJFk72+4c3u5efW8vey5/hHbVTCOO5HhHMxkrj8iZMh1msEy7W05O3BRyXt7Ux
	 LTg028t7W6BEoO9amAX3zwOqBNedTd6/xzcn6MdIJI/N+zb84rmxKZTiWwLI2EJ+4w+Ze
	 o/YD1dl4otl4sghuYuHD+Z1ceOLbh77vAR1mOS+D9IfHaOJOK8uSzRqc6gJVGEHZw1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KtEkySEd;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E77A2606A31D
	for <linux-doc@vger.kernel.org>; Tue, 15 Dec 2026 23:35:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E77A2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KtEkySEd
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-491846221ffso966616f8f.3
        for <linux-doc@vger.kernel.org>; Tue, 15 Dec 2026 15:35:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797377705; x=1797982505; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3ek+/VSg5BaFAlqPP/Oqg2JwK3tXSQI+3TIFzcd4ii0=;
        b=KtEkySEdqD8YjDpWU/VbUuIqLqOopbZ9KLgMDso8nApeQl7WTFYAtwKHI8zcilpPmT
         07n7ySSBk1KNHEt+3kO3AAt3rLc5jja3J7xidfqjMl0tGIz7onE+gQIaQxkWDs0ONn5i
         kBxfc3MrvpYWNxQ8XoKjfgbEpFJQwLGg3YGnp58s/ziyj7H5Cs8kv8Igu/ZfdnxhyTSE
         IqCCb6E6PUfzABTHELR0Pb+hTnUOh1IXX8lIv1IlDLy6fW4RlYUBqvjvLPJPq6jxB5Ee
         JCcg3DiEY71SqDyC4Z8ZIGs6DeHM9fvG7Rt2QpGNx/CPY0wSMzKrnXHmrRvAOutUdnZJ
         Ppww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797377705; x=1797982505;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3ek+/VSg5BaFAlqPP/Oqg2JwK3tXSQI+3TIFzcd4ii0=;
        b=qy5erdSlPUeTEBSYUSpYPBYt1vnJsV47Lv2y+m27390DX21HbAZ3eENyJLTaqenIWW
         y0dz9VVCBmPTg2zJVZyPUM5ck4rW5O6F5sFP+AcZzJxwrhzLgSw/NmedyjGyRAy6+8Cp
         Sfjh9z6A7MxoF+j+pgFQWX94hky/3ujJWHkxoHf95m3q1wmDGJdP3gby+b6GyMlQVbW/
         R4KLXo10PT1bwQGOcMUA1XyCUfoVsGlRGB7yy3NhKTQH1Nqdl76l+eOxJskAMTr6xX/n
         lovDLq/8rmVSRoZCKsuXp7GxDKGhUrRG6/molSNiBPJS1FJ9mmUMZCBvxNZH49glTjiH
         Kk5g==
X-Forwarded-Encrypted: i=1; AL+hErGQksJCm7SpT9xnkpUdz/XrJJkBKYKXV5RqgkgB0gIv/6Y4lxi7xBBd9E0l7d9hFTrQIq90D3CyRuQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHefuiDIf7ICRMuRkh9kZP2oQjIsa3Z3xHoF4HqEyztOR0vyI6U
	PVLNt62L1/o9+TAyOhGcAqzNTuNLAJv1GoSqeGAdG59NGDnplWCLsRMd
X-Gm-Gg: AZFdTZeygHuSewfajMz8fpJ/DGjAHKI2JxaPNzqOfvKqmf7MBLGEtuYuyJ3CMf3oUF+
	cJMYGAJfUL0STNpAWpHvHcnx/LMcIJ0sZc4SbyQJHmxikpLt1YZjLZCw/1NhA+FHRTCK45XvWxa
	x020CRlZTvdew3ykx8/09nuBUm14EWmV5EWUeL4gBsbPoQZJW/di/+I8XuBgHkDwgAEAM/yHlX6
	s1URk19v2OQAJRAx6oCOJAPnDop8+SK6bkmx9ypZsyigE75NdllNojOCpJec1Yo/ZD4jXLzc01d
	FZ8w3Mr8HqQsvhrpRh0rTOB5LRYbOn/AGXpjyK5fYfnSZcwgRIs7fKDGFd4MMVHYcEWusWqwxuw
	9BxHC6WM+UGeaUuU9b+029d82Z49LQSIAMdEUHEhHdP/Kz/zRUWYuhflVjI4krLDk7Ru0FvVUbW
	kpCeWNh2rzdIcb62kHIJMjdFGjxojypHdzHBwgCQ0qzrRSjtBzDILsTebZkAD995mj6nwKbTKa4
	lhy8VuFk6ECARF8jfO9DpgthWta80R4YsrE6TMM9MsINGetId0X5xm2VN2xMmfeyQAgxb2z1e50
	i9BZVJBZ8oT4IBhvf6Cin3ueUSgUsC7PSAfChQeCDjGt70bMmYrTl6SwmIb5+t68hDMtCvwAkyE
	CgR3T0B9CwLQ4STrxm/jFYqO1mHAAiq1elyWGjTdYDgdvOJnThj2/XSmCSLvICpNCQpIJCZPRDt
	uOvyO/RkQ=
X-Received: by 2002:a05:6000:2389:b0:4d0:6857:b988 with SMTP id ffacd0b85a97d-4ea5cea8ff4mr1431374f8f.52.1797377705127;
        Tue, 15 Dec 2026 15:35:05 -0800 (PST)
Received: from dev.tailad3858.ts.net ([158.47.184.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c7f27bbsm1454148f8f.48.2026.12.15.15.35.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:35:04 -0800 (PST)
From: Vladyslav Karpenko <karpenkovladyslav227@gmail.com>
To: Mark Pearson <mpearson-lenovo@squebb.ca>
Cc: Rong Zhang <i@rong.moe>,
	"Derek J . Clark" <derekjohn.clark@gmail.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Armin Wolf <W_Armin@gmx.de>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Gabriele <rocchiagabriele@proton.me>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org
Subject: Re: [PATCH 0/6] platform/x86: lenovo-wmi-other: Improve fan reporting and add simulated PWM control
Date: Wed, 16 Dec 2026 00:35:02 +0100
Message-ID: <20261215233502.3242820-1-karpenkovladyslav227@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <b5e68c8d-787e-42eb-963c-057b00c6fabc@app.fastmail.com>
References: <20261214-lwmi-fan-pwm-v1-0-b4d6d62811bd@rong.moe> <b5e68c8d-787e-42eb-963c-057b00c6fabc@app.fastmail.com>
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

Hi Mark,

On Tue, Dec 15, 2026 at 05:17:52PM -0500, Mark Pearson wrote:
> It looks like you have dev_warn/dev_info in useful places, so if a future
> platform that uses this driver gets added to the Linux program we have
> something to trigger off. Being able to identify the issue during the
> enablement phase would be helpful (I live in optimism). As I don't have
> hardware can you confirm that?

Yes, for the missing LENOVO_FAN_TEST_DATA case. On my Lenovo LOQ 16IRH8
(82XW, BIOS LZCN45WW) with default module parameters, I get these
warnings from patch 4 when the driver binds:

  lenovo_wmi_other DC2A8805-3A8C-41BA-A6F7-092E0089CD3B-25: fan1 tuning disabled due to missing RPM constraint
  lenovo_wmi_other DC2A8805-3A8C-41BA-A6F7-092E0089CD3B-25: fan2 tuning disabled due to missing RPM constraint

I could not trigger the dev_warn/dev_info from patch 2, because this
BIOS has no Fan Test Data at all.

Thanks for the review,
Vladyslav
