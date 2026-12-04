Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796346220;
	b=ZVMwbbn8vBkyUJEUHVqHKkJMTZrqd/LfamT/LmfoLNWPNlTD7U1l/P8uaQvNPNH5Pf1q
	 012iy2k+PpU2C5uTcG+mAsjuzg2q8JBiGh/cbad3K8e/z2gCWMV/9wUDmMpTCKfhITZS4
	 j58NSYX2fv16TrzJbgOTr64y+Gp1aefXbc/WKiOuMVVu4SD7rOYmoe9rUdKC+8QGGxYmF
	 mv8nseMyLJl8zF01G/au5EROgcyiBDbo1yVXuckwVDGR/St+z5dEEafKV+0o7MaqMjvGq
	 TRCmHZHdg8CQ6wIJzIWZmlleEuTv19VVLNVkBXC5lto8C6GIEzLZoPYNVaRqLnJeYTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796346220;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=Bl66oT9BrgaWwOfzu8XsIytj1kZnUNsWK4U6vcyApOY=;
	b=EWj4f5jhafsezWVMhIh1J2DF9qAYWnf80Go/WrxKI8832INnlU8uiPmknIzrBgp+2qCC
	 n7P/lV9bT//MWlc1x0LIryZnUELJBcNVOVr8sNRuZBd58+4A8x0pwt5k47/LJg/ZVTREi
	 draqgYr4wM4FDeTQqePvPkNib6wNTFCHQ9RGt4CdKzGPdZMOSpzZrViSBbsC89jQ9cpIN
	 jbqBm5O5ENwqD27Uuldn9HlhHhSJG5wr3Y2tzsjKVBLUpq+coZ233dSrh30iTVUvbNfVT
	 OdF1gIwmudMIgX3PN9XxODp6aO2v5vZyRRNl9hRX2he3SF1vvWwCTC06zWmWzTUrLVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xMwVW6e7;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8640606A339
	for <linux-doc@vger.kernel.org>; Fri,  4 Dec 2026 01:03:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8640606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xMwVW6e7
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f0918f9e6cso1920365ad.1
        for <linux-doc@vger.kernel.org>; Thu, 03 Dec 2026 17:03:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796346219; x=1796951019; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Bl66oT9BrgaWwOfzu8XsIytj1kZnUNsWK4U6vcyApOY=;
        b=xMwVW6e76spp7pKcfRPU6wtLxCeBgIaVHcfaIZGOv/j6qOLtNbHPgrrZ2ve9QqPpHz
         lklvWG3KX+VuNjDE2bTzK/aqwClRoLoFeUSI4dmqFPzl/ySrCthY/TwArpPge88lMigz
         Oyqnz1ParjUVLMglmC7+70JamrnlHHCJ6CInrg3qfKeoBXcUqdhCTqF2IfUNbyP6IbH1
         k4t5xUNiNJ+dGjVxFKlgFIfNB1BuRjp0n6vla1BOe6hksFh8JMi22KGuiNQq4PKID47f
         eMC35baerYMk4pkT+hKNNTc0jhmwCpZVWDMY8y9ZUpbgsgKWduK9gwSsYDEhQNrT/2fl
         kNLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796346219; x=1796951019;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Bl66oT9BrgaWwOfzu8XsIytj1kZnUNsWK4U6vcyApOY=;
        b=2k0RgS63eNY6lXJvQz+z2sfOBksBlXELNvKGpKuZ6Ou6JUaKmitBxFrAxpP9qqIkLz
         8VbmxV9Kwz6Epk+7FrO6snqg+QA9p4k1JtDIyhT4si8wEQQrnayd97IETM1fXeMd4IBm
         DJWkEb47CSxkOMnlI4HgmfSyESbtN+B4Jj+Da+GVa3D/4rJFZUCoSV6teSEPAlWVmlU5
         Wc6T/m5s9rcd7Fl/liq+Tnucn0W/hW/CEw6VoLLFxb02ybf5pWGExstMHnpAPKBTO5xO
         HpCPvY0Vt7LWgl47sK2RXIYx8TCmSDSUCDo4fBWAyK6LkIlklFeeuUM0ZwkL4j3Gg2sC
         pqSg==
X-Forwarded-Encrypted: i=1; AL+hErGeuMqC59uhC3WxVCCyMsHxV8IV/zwNOhcMsAl6pviktoFcMzh1qrcMykELRJ16dIlpTItDiJHzPOc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/mspPgMVAP16vxtyRXapjx3e86V0W+wdTq1l5X3NlbuXWaDdc0
	Lwrrj3tG46+Gl3xKR8zYpYMEeK3xO9ulkQD6RNKgt4Dl2A88FcoKs9v4
X-Gm-Gg: AZFdTZeX1ngIQ86Za8LeXnuCJ1s/Nckc9kJigytsWIG/LmtfLU31FA1njiAA87st/EK
	9PeJQL35esHbzaIWz3WDV+wrTVoQzN44Zmu63hDINsnNtzvPyJZMkhtx//iA789QePwVxBwvjcO
	A1yOMDKw0J1OUncQacplJqBaWetDhjtbblcgIv/5tRR6JmAPGCU/uI5jnCyLTZFfiSTjEHuQgRD
	NOpqbtLF32mVBe0uR01SrWiKonrRck8R+jgSzdA+OntjHhP8pFwnXfs+ApMv7fn7dYwtSnh9du4
	Gt15qD3X44zd8GrAeijGbGq7038f5ZWQVPIso7ybb+d805QABqGe8OPrBwUm5wL1Wz/wfL+MkEB
	HkqIzw03eSd/DDBEn0T045IPvwSVgsHD9w2avZEX6yYImP0p4bz1e5HKikIxpXicGRTK1y52hHa
	H3kypPBemVGJ3xIwRJnYJe91eIEnzkzhmIrrabyhDmsxiuoUOSmOtPUMpSegIL43B7ZSQ+JZt10
	lKcpF9upPI2MzDcKPUB6DKYrLKUo79DJneYH6g17wfVZSSJ12yguXVv2aoj0JJ7o6AbehEaDzyg
	xP36zH3MokKszHebgg0+lnMO2rG5qzvUsqT2nPk3fFyF6XaXN4LVK+5pE+q0LllhPvpq1chB+iR
	2H/8BNZKFY43m2Xp/CS99rAKxdZi5XFq/mM3krukLyev9pw==
X-Received: by 2002:a17:902:e80d:b0:2e9:7dda:bfc7 with SMTP id d9443c01a7336-2f1ba1a632amr2914535ad.66.1796346219101;
        Thu, 03 Dec 2026 17:03:39 -0800 (PST)
Received: from localhost.localdomain ([183.96.175.225])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b784d7b8sm2211305ad.10.2026.12.03.17.03.35
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 17:03:38 -0800 (PST)
From: Joonho Lee <mynameisjune111@gmail.com>
To: Takashi Iwai <tiwai@suse.de>
Cc: linux-sound@vger.kernel.org,
	anton.yakovlev@opensynergy.com,
	mvaralar@redhat.com,
	tiwai@suse.com,
	perex@perex.cz,
	mst@redhat.com,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	linux-doc@vger.kernel.org
Subject: Re: [PATCH v33 04/18] ALSA: pcm: notify drivers after linked prepare completes
Date: Fri,  4 Dec 2026 10:03:32 +0900
Message-ID: <179634617856.15491.368694265706846481@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <871p7zyjfb.wl-tiwai@suse.de>
References: <20261113-fix-virtio-snd-recovery-final-v33-0-13a934ad5ece@gmail.com> <20261113-fix-virtio-snd-recovery-final-v33-4-13a934ad5ece@gmail.com> <871p7zyjfb.wl-tiwai@suse.de>
Content-Type: text/plain; charset="utf-8"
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

Hi Takashi,

I tested virtio-snd without "prepare_complete" on QEMU. At first guess I
thought it needs a direct callback at that time, but I think that not
introducing the callback from your introduction is much more beneficial.

But in some cases, if both streams were already PREPARED when B's
re-prepare failed, userspace could still call START on the group. A
started on the device, B rejected START, and ALSA stopped A and returned
-EPIPE. Is this rollback implementation policy is acceptable? Love to
hear your thoughts.

Thanks,
Joonho
