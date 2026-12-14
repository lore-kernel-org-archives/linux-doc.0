Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797249269;
	b=neCnhIr8MaEJ7kz0pXEkerb4koplMxCCBcK6sKX3d2ymJJjni/4NO+3EzaExk/oIAUhQ
	 pTSmDqXgtfZJ1yN/pfUrwwbvLFsZBI1Sc3gEe4GkPqGZxCZRBw2jHxWAJBvoGhZNLBgi1
	 3FOPStnn+AbRsBrmJrf+gGJx77QWgglPSOFIFgw15ncJeT+LlH7aLMgtwurGRgGR5rEVP
	 RYx+4/5AZBQ0qF5ltEhleT9A/toP7aiY/PVNfLdxwc/NS9gkjFEL5hTtQksUTRxuBDBAL
	 Augx9oaANHG2wX5qmXooKInq0yAgTo/P+tFzQX0mDU79WBxDP3AGa+1njOlcRuplb5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797249269;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:In-Reply-To:References:Date:
	 Message-ID:MIME-Version:Content-Type;
	bh=+yPf/JDD3MhekljUuIyCb3AEKEFvtkPO5HqxLxWwwEk=;
	b=kTXdQxb9fx7ASMp09FtiVbTs9G3LUsUW1Mg5ANVht+gZHW7KdeD5r84bg7+9mLKAf/4o
	 dtxsMHRltoyLLVQeoMQni+h/SWaTryAuo+vErwSTPZydDL/4Uj07rIZgLne5Y1pVOo8FW
	 26dnSTqDJk+Wp7m0oq++/Z8Hp02ETz9DgWblvzapfur7IR5FQW4jw84wnK2tf5x1yO5/x
	 GwHClWHwks4XsYCo7G2BBKY2gZ4rZS6n6S5JJjbbmpE4x7C2N2k4wtGp5d+EFgF8q1uec
	 mgzJKCHP5MHfQ8m8JnbNVLz4pssDOqP67NScDvfmuQICtUCtOq1yCgP5ajmNg2+7qfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GWVpj8pu;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=kCBKMU8c;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DED30606A32F
	for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 11:54:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DED30606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GWVpj8pu;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=kCBKMU8c
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797249267;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=+yPf/JDD3MhekljUuIyCb3AEKEFvtkPO5HqxLxWwwEk=;
	b=GWVpj8purBLxc0aeMn9QMxHNjsGBRq7FlzL1Y1l07vDAs6fv371AAKxuXgo37dLp/C2LQk
	bBmo8A6dmXuGfMWWaAGwKpL/Son9rIFIFU3p+trDxxKN8kjmkCeVqaEF465cCzIdIGKzU4
	yjfyYqyt8ZFJSt1jk63uNm4qG+RN/N0=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-679-iwbjRu6rMHWIXy97qpcZRw-1; Mon, 14 Dec 2026 11:54:24 +0000
X-MC-Unique: iwbjRu6rMHWIXy97qpcZRw-1
X-Mimecast-MFC-AGG-ID: iwbjRu6rMHWIXy97qpcZRw_1797249263
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bc2a904758so27847755e9.2
        for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 03:54:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797249263; x=1797854063; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+yPf/JDD3MhekljUuIyCb3AEKEFvtkPO5HqxLxWwwEk=;
        b=kCBKMU8c9hNfqgTRxZgcVdi9VBQZ4iZ76vKBwf7+Dao5I5lvrvi0NzmrSz9/K3wsSV
         myI261g1lixM0P/nSSatwc4N2aHZ6h3VheRBVNL3QQaaxh4tcgmmtyslbKQHxAtzKX8j
         zIBFtuamVtR+GFtFMLb9INwoU3apsQajmxhEcsedqr93zJGlIqxsVutKAmM+395uQ7E7
         mV1B7DHSGrXjdSl8lXm6sWhokF9rdRZU5HC2ySnpRxssS6OhHibkpVBSu20a3TejE+qg
         HXtXk0b4orvcxP4WnE3rAZKeinHqGaNHJ5v4UAcmEsdIlAhmcEFMUu1YghTp3iA9Xzzi
         8A5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797249263; x=1797854063;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+yPf/JDD3MhekljUuIyCb3AEKEFvtkPO5HqxLxWwwEk=;
        b=iWd7E8GRU3xotoTuBNMVlki1bbE9qI/IAPM6Daw/qbhyY1A8MBFDwM0IwkWIVaIgeo
         BXujUZ/n3mw0DJIABd7Xnk/doXVw2hEvJOjZUNbfQDTTvWBoVl8h3Kg+opkpU7lvHdAu
         vhn/vv7J5bM7ltr6UNXdQ2obkeoX8BUUIDNtRRRq/81u1BDYn9LJU6jH5FU4Yp/WvUYE
         qqQB9waVA1f/IfvYKui2mZRtmN9RFIqyQ4AB40YhVaOCdzM1CKrowDhjV3PHSbfpZ0hX
         XsNqwvFJnD4fbxQqKPQFR1pXZk5Pq/SGdNWeVP76uqXqhaCakpZ+G9r5hDyhpFidARhP
         k+bA==
X-Forwarded-Encrypted: i=1; AL+hErGQvgcc2pUoS5c023h7pmme5g8r/uu8fEA78U+GN9P3Df14tthAWPA/MB6xqc30cPZjBFOzcrxoB0Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z9cyv4cP73sPQlLy+kpmxXA0hSeKw7FW8Ny5ZH1MaRBUs9zMmKS
	wznWrG86rN5EKFEGQ7myjpthqCG4XuNjFL4JaEYLTm4kHLsjCqSHdxCL/E85MM03J4r1zU3psNH
	HTmdS/HUWwLortQNVclafQVAVQjAap5+EQh1N+kaerhu2hLRl0KCca7T8iUx7/w==
X-Gm-Gg: AZFdTZcaciG1Ft2QfQlGcnkBBb0Y4AR7QcMnJ+KoOwNSRlj1nshGLouJkbUhKxnFgnc
	VA1ng1fMVxJsFOsNoN6ywK/vxw98KdRIN6MN5UnW2PBzGoDkDvihUVMQfZKwR8DwisPw57gm2gH
	jeuhWqksTgwWUhHcUacmukIY97NAUf8TfAYcC8CXuBsmbVmMJEJ3yCQHQKNh1NJoB3FnDvarbex
	LPpUUag8yjBECXLbBsayz3JKW/KFn2gIIU+0OB9vCg58hGgAvLPMljkfmT8zzgTsDErfhYQ/hEA
	MYOHl4F0EmwISQoRc3foy8x2iED6zw10CMbK0+ScLxqYSMB53zSWKb7JAi6DGMdrNPLnbVzJDEY
	PCLXnVWjp/6LWVAtCT4YEoPJhVxHDIUif2Ln4CIQQnMXj/feKjW+vdjeNIhxNGWNtpfCY2M5Pg4
	Nke48Av0k35u+SIRkVV9irn8yjl8T4xmmKSv4e1KU=
X-Received: by 2002:a05:600c:540e:b0:4bc:1d27:6912 with SMTP id 5b1f17b1804b1-4bc34d95d1amr117358685e9.34.1797249263001;
        Mon, 14 Dec 2026 03:54:23 -0800 (PST)
X-Received: by 2002:a05:600c:540e:b0:4bc:1d27:6912 with SMTP id 5b1f17b1804b1-4bc34d95d1amr117358175e9.34.1797249262487;
        Mon, 14 Dec 2026 03:54:22 -0800 (PST)
Received: from localhost (62-151-111-63.jazzfree.ya.com. [62.151.111.63])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d261266sm10289425f8f.46.2026.12.14.03.54.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:54:21 -0800 (PST)
From: Javier Martinez Canillas <javierm@redhat.com>
To: Mikhail Rudenko <xyzzy@yandex-team.ru>
Cc: Ard Biesheuvel <ardb@kernel.org>, Ilias Apalodimas
 <ilias.apalodimas@linaro.org>, Thomas  Zimmermann <tzimmermann@suse.de>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard
 <mripard@kernel.org>, David Airlie <airlied@gmail.com>, Simona Vetter
 <simona@ffwll.ch>, Peter  Jones <pjones@redhat.com>, Helge Deller
 <deller@gmx.de>, Hans de Goede <hansg@kernel.org>, Jonathan Corbet
 <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, linux-efi@vger.kernel.org,
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-fbdev@vger.kernel.org, linux-doc@vger.kernel.org
Subject: Re: [PATCH v3 2/3] video: acquire firmware framebuffer apertures
 before mapping
In-Reply-To: <86pkv484q5.fsf@yandex-team.ru>
References: <20261210-efi-earlycon-v3-0-126a3425417c@yandex-team.ru>
 <20261210-efi-earlycon-v3-2-126a3425417c@yandex-team.ru>
 <xlv1wlpcnn2d.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb>
 <86pkv484q5.fsf@yandex-team.ru>
Date: Mon, 14 Dec 2026 12:54:21 +0100
Message-ID: <xlv1qzfknklu.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb>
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

> On 2026-12-14 at 12:01 +01, Javier Martinez Canillas <javierm@redhat.com> wrote:
>
>> Mikhail Rudenko <xyzzy@yandex-team.ru> writes:
>>
>>> efifb and simplefb acquire their framebuffer apertures after mapping the
>>> framebuffer. Move acquisition ahead of mapping, so each driver claims
>>> the range before accessing it.
>>>
>>> Also check the framebuffer size against the memory resource before
>>> simpledrm acquires the aperture.
>>>
>>
>> I think is better if you split the simpledrm change as a separate patch.
>> Usually Helge merge the fbdev patches and the simpledrm change will go
>> through drm-misc.
>
> Yes, will do it in v4 soon. Should I keep your Acked-by on both resulting
> patches (that will be simple mechanical split, no functional change)?
>

Sure, fine by me.

-- 
Best regards,

Javier Martinez Canillas
Core Platforms
Red Hat
