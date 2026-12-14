Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245725;
	b=QG7mNJX2BCqCETc2WvjhJR3zMmHv1hKY6Vf+eLKhtZyYaPSuWjyXk9NWSbct/gw2/NOj
	 0Hzwd3iXyvFsZFJgqZmwQCa8rJVdggMpQSDT4P57YYXXf6bDJa1mlZGNE5xtGp4acl3wc
	 S1qj85KtJusTvehNzurvIvwVBPXz0gQUPKxFp7PbtI9WmfdlKnjW9cj9H8oC0DcJGsfkU
	 rjVpuVUVfQuxMzDpq7i+OqfBwu6YUZRX4s2jn/4mA5o9bIv9kcOWTs8oi3KQX7mxPFGQ3
	 ifmT9O2dwkdtdrvIEA8DGxoaVLTUPRXj03ooYogX/CqzFPUU2M1JhTIbSuEGz8GC+8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245725;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:In-Reply-To:References:Date:
	 Message-ID:MIME-Version:Content-Type;
	bh=E7U6umjpvvTkig2nbLlc7WeSgf2yRdVxWkGuAnmhURw=;
	b=PxPErePbx0f8xxFO/31HrNYmE+qG2Kf2UHCAisu8Rf3bXIuHSGNrPd/eaPzBZ8L8IWLk
	 fD87BuMimacSIltlKXRmEX0G2Bp2qxEMojyflajCajh5OMZBSFWRgAhqvn/EhzEx+Eglz
	 BOyY52lRI2NVZp/HVdffGJ6hpkAaSRAk/vIaRSXk1/T0E704+ETiVRBUoO3mX4KJfdWLM
	 UlGmGfS1ah3ovn8indkBMkAMT/jv3UxXC5ZwjuZulAf1tMFIjmWYs0+V5VXAxuLAadQ6A
	 F5r0/bhVrDZPzT+3WQnoq76RtJdLt6SeVlBsTdbUEfBHJ209/iBTTM4+A+5oZ7sITKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=LdV2glEn;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=lOcgb0kt;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EE74606A31D
	for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 10:55:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EE74606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=LdV2glEn;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=lOcgb0kt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797245724;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=E7U6umjpvvTkig2nbLlc7WeSgf2yRdVxWkGuAnmhURw=;
	b=LdV2glEnKIaHfTkR+CKXpvka/+CQCKy7u/rIsvT1r4quRHXvyMYq6hlBZMfcRu87Ns2Lnz
	tPe/NgQpXeBF57URKIHGeDzDSjD9Af1/AHldnuwq7ptQvGIqeVm2VvPPZhte9jxsW+0puJ
	9Ye8BmSbQQIu+YetJaDwCFi9Dr9CToI=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-153--ftFwCRQPnSGNYho3InQ2A-1; Mon, 14 Dec 2026 10:55:22 +0000
X-MC-Unique: -ftFwCRQPnSGNYho3InQ2A-1
X-Mimecast-MFC-AGG-ID: -ftFwCRQPnSGNYho3InQ2A_1797245721
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4bc3915415dso12008095e9.2
        for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 02:55:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797245721; x=1797850521; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E7U6umjpvvTkig2nbLlc7WeSgf2yRdVxWkGuAnmhURw=;
        b=lOcgb0ktvkz7SrzLFHcp20QxSEkwRN3ZpILWx6JCb4A9pt+WjdbhXUTlMmM8vKB/nj
         dkVUE5hePEjSe/4bWCTm7Jz5WKEeFWsQ/I5zGR6Ve+B95lFxHGPKacH4St4fO+Moti9V
         jMxV/2aubsviWq5HATY8tKTmbzA4ly3wWLV+ZRkioZf5w+KX+OiLMRD/GZcCsMFGzxFK
         v0xosr9UOMgbx9N7IBVhV2mQxfFV/GBs62W84Jf5U8Wxn/kYX8noMjqDy4fVdchSS+LK
         Ao+vaIFvxANt1zycxBErN1XO8gfze/3V9s+P6k7JSekhR7OJ0ZFrLO/9rActp9QTuhLq
         jR0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797245721; x=1797850521;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=E7U6umjpvvTkig2nbLlc7WeSgf2yRdVxWkGuAnmhURw=;
        b=CFc9apUbZm1BBBmreteJC64+av7zabrGJW9bD6w1G7u4zwHa+jYAJ5V6NExDldP+Y2
         1R12TOOu3RnjvOTVyHZQD2CiM371qjBSRhwLn0sPoxQIEKE3jgEYcXbME2wUsEZnpnCk
         /D97fgpPlpixOrQ2HDFN/sWA4ECYcVsd8eazaR3T7iRyaQ4E5qr2YDGoHl2kRqPGHtSU
         tnaa2PDScZ3nwdxtWFXM5uIRsOPmYJrF6JIzFfIcXR3ABptf1cdsuIzVLNcEsMx1EehN
         bjLXRuMBBcFL+7ct2l78dTHMOQjPIljXYPI9k5+gWecvzHbSisdMG3SkwqDIn9YkOVRg
         BaSQ==
X-Forwarded-Encrypted: i=1; AL+hErGl8zWiV20D05L0zd8GM1+x7eHoTDyckZvhCekhVBKwGN4getYqmQEJXLLWxvK6nYduJyYQnyX0hNQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9UWAGktx6aoOEw1ljhTfwIQYujjloWV9cFb+0G0a5iX8Ptt78I
	eOf9+DANcAZXxEnMpet+JCqvxquwoVrUC7pKcPWAOpvqL9YpX3UKQgyBAJxLcoKJ8MxRNpFvLK6
	YxWDioQNm2Ed6I92r/7BNEGiPUU++Ft1b9BNnFMO3O5dTjWR6u43evIFRu/HkQw==
X-Gm-Gg: AZFdTZdU/nP1iZ99jb6A7ytlnTK1VVMkZvyOOfen4LVHzsP1mrIr/D4J8uHifFEie10
	nHfvY2c64LSq83nsMn7rTXTlmrH7xhMZLxnrNUCVjSYVsbtgYPVCVnA5P/R2XB72tQWlDU8xDBB
	p+min/bteZk0K2vZHh3Qxu0HRhtZe1OFofXsxofCN40efpyVAmpKZGNjNlDmQlOrONMpffUq6TG
	qTWjq1tPdY/ccna9ZjmDfXIdXJytvZe9PSPF1Z0UPl7FypnkYQ+0NGBzmup+M5PgtAGDLmYatnF
	m3bm6IU0Wr9PUregUFMa1NqP7BRlDNXy7mJ6VhfnKD6rQ/G6+wM/uEUFH/xoXrYGBgvWWfiaxse
	AcMxEEqZHSlbjI8rQRmrg0rlE3/F9kia4FCKZdrkqOM7Mv3MbfSzZmLTaxBemtBml6uFo8mKA0f
	phJTMYryyjkj2zndNVWHAhD5s8t/cXdq6uy0H41fw=
X-Received: by 2002:a05:600c:b8d:b0:4a1:6992:f861 with SMTP id 5b1f17b1804b1-4bc368171bdmr114331815e9.1.1797245720722;
        Mon, 14 Dec 2026 02:55:20 -0800 (PST)
X-Received: by 2002:a05:600c:b8d:b0:4a1:6992:f861 with SMTP id 5b1f17b1804b1-4bc368171bdmr114331285e9.1.1797245720258;
        Mon, 14 Dec 2026 02:55:20 -0800 (PST)
Received: from localhost (62-151-111-63.jazzfree.ya.com. [62.151.111.63])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64cc9cab3sm9417193f8f.36.2026.12.14.02.55.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 02:55:19 -0800 (PST)
From: Javier Martinez Canillas <javierm@redhat.com>
To: Mikhail Rudenko <xyzzy@yandex-team.ru>, Ard Biesheuvel
 <ardb@kernel.org>, Ilias Apalodimas <ilias.apalodimas@linaro.org>, Thomas
 Zimmermann <tzimmermann@suse.de>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Peter
 Jones <pjones@redhat.com>, Helge Deller <deller@gmx.de>, Hans de Goede
 <hansg@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Shuah Khan
 <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>
Cc: linux-efi@vger.kernel.org, linux-kernel@vger.kernel.org,
 dri-devel@lists.freedesktop.org, linux-fbdev@vger.kernel.org,
 linux-doc@vger.kernel.org, Mikhail Rudenko <xyzzy@yandex-team.ru>
Subject: Re: [PATCH v3 1/3] efi: earlycon: unmap framebuffer when the
 console is unregistered
In-Reply-To: <20261210-efi-earlycon-v3-1-126a3425417c@yandex-team.ru>
References: <20261210-efi-earlycon-v3-0-126a3425417c@yandex-team.ru>
 <20261210-efi-earlycon-v3-1-126a3425417c@yandex-team.ru>
Date: Mon, 14 Dec 2026 11:55:18 +0100
Message-ID: <xlv1zeu8nnc9.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Mikhail Rudenko <xyzzy@yandex-team.ru> writes:

Hello Mikhail,

> EFI earlycon currently unmaps its framebuffer at a late initcall only if
> the boot console has already been unregistered. With keep_bootcon, the
> console is still registered at that point, so the mapping is retained.
>
> Move the unmap to the console exit callback. This ties the mapping's
> lifetime to the console's lifetime and releases it after console writers
> have stopped.
>
> Signed-off-by: Mikhail Rudenko <xyzzy@yandex-team.ru>
> ---

Acked-by: Javier Martinez Canillas <javierm@redhat.com>

-- 
Best regards,

Javier Martinez Canillas
Core Platforms
Red Hat
