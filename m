Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621402;
	b=EpQJf/g1fuPzKd/2UDvkLBZtVGppFWOlwQlMB7r47nAfqHTinw9yr8guFXh2FY6+Ofhl
	 wzoOEdWxDW1jvP36qVITK21s6GXKRnGW+VGMss4/fRMemeTT0rqc9cnYIyVFFzSloauVO
	 50LlRvDqHYQTWDMOGX1Hr3SXQC/YDte61dMvvGU13RCsruFTz7dFJHeImhRHrlavUFCI7
	 ZaU1R0S6HDvrXzUCd4qifgU/7C41LrW+j4nqMHEp6C+L18IuhzHNMZ2ovORzv1o2V5pkY
	 N2x2nR7E5PZ8zX6mXu4h/mRDcf+dun9X6p5sdL3FA6U0Bpul39JNUwzoz0iA5GDFczQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621402;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=ehrY9P9xnB/Pu5Ci+lH3kt7Z5wY1l6cH1KjbPMBzp5c=;
	b=li6csDej0Tpz+EiOMWue7joIPNzD4mL1So63DHRNV9uNSeaFJePZb5jdof9kSP87Jxfw
	 s3TOLapRF55S7RzXWQL+ZLTv4eLA5sIUtAOooCLo/qnJQNnMWNkMCvxXoEycBLMiDZaMb
	 mrGH9n7erQki4YzicVN8q7PUAxt//ieAcHFcAzMlXE4bCp50denJD9n87WhLOg9RyjhMc
	 ddbJcweC6HM1WlH0/FadkEdNvydg6PPh89zZmLK4527qstLM6NV3Afuh5zJQlbM/r+KJc
	 J8xdz8M3YRdtG31SI9Nee8wuMDo4Y+o2+yAfyLeyBjQNvNnLwG1QLG9sKV9mXDFeU5A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Fo4m0rWp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 307D7606A331
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 19:16:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 307D7606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Fo4m0rWp
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-5366ae57896so19105971cf.3
        for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 11:16:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621401; cv=none;
        d=google.com; s=arc-20260327;
        b=FsGVUdbIgowSzc44P3DZhiY6m/WLWkA34ktvGSWXMXxd5H+yu22ah0g4iKk5xQhlF2
         7EitO50lozPlszIYNbrqJqAYM/3vivg5DTwE4JaFHc2VJYmPkPjqabZMHhRB5D4I5Xvr
         OaBVoKs36CUmyQ2NcHqwirSp8/3FeSaufa3l3iGKdXcMvUMXYZXll1M+2MfP5S4BJHdO
         8HaQv2iBAyszRcTOdRBxMgbAU+qUGRovHkiEhtFK5oNTXzMMManN42AeyrS5LuVdm2HX
         jqJg9rou+fI5RxcLVV79QrQu4PE1iADXHqAZMTrSZR05ZqYQRjC5cUXOMqzErbc2pmUL
         chcw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=ehrY9P9xnB/Pu5Ci+lH3kt7Z5wY1l6cH1KjbPMBzp5c=;
        fh=GzIy0dr9SeEzsTCnNzz+Ux7JsZ8m7xHBbu1lUb/gX5c=;
        b=IEKAzxCnVbZCVbBuiovZ2xyEMUk7LTGw6/ETlHl0l3KvBWOifCkOwmbQvAdGpak16Y
         DH6nofFvYuak0mmql7/jQV94RbjBla+65UnMyK6BU8wlvXJGuAZHtcy/IgMdNbYEvThy
         xfdOkmKnGN+P3RBPhkPFjVjfK/sqBXbQ37QhaZ4Bf0+sj62RNYSOsEQ0PMYwTiwZjObf
         bKct6PfdRtoT55y9wqz7UJPiIUjzKOeni3H/yZ0b6Xi/ErEiiylwB4grJUMb1jUaXTn4
         NLeQ+PswdDuR8J98+mYTinx2ueJffhWmLEWNIp1pAPlP2iRJGp1PCxPLhu32lkqwk2JJ
         s8zw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621401; x=1798226201; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ehrY9P9xnB/Pu5Ci+lH3kt7Z5wY1l6cH1KjbPMBzp5c=;
        b=Fo4m0rWpIfRcQLgTX1YdFQTLw+Bnzj8U+O4VpksIKNEWWyUgJddGhtw0Ws3wjIAT2e
         c3PPMErWXXzvTGionI9S8Ke1lSNpOPbTYL+h+BN35LgfQxVwnTXPB5UElGH4KD+tDSzN
         bWt3u02tkZdnYMK7zD7HZ1EIwErvKC1jitx1I/D2pDhpmSuno4XhWhFG79yBBOf27AF9
         08U7jQRYSDJ957j9Y9ejxp+GwxnEDa0ferAxMnjmv5uf+qsIcCSyG985itVKmfNdTSgJ
         IqXWshQlEdbsjlpwxviQXBR4sy8VFq3NIBJUovPIAP5e9SU9Gq5dzE6NNiv6mclcenkK
         SRQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621401; x=1798226201;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ehrY9P9xnB/Pu5Ci+lH3kt7Z5wY1l6cH1KjbPMBzp5c=;
        b=T7DYqPEw3KL/HeTNr7gnTe065p0JbL/B4vlLWmjMo2kO7vo7T/s0JdWAIIWpztVkIx
         8ndlpbpUlSNOA4UhX7a7DdUo+XlAaDW/X+AXS1+y2H5gq3Gv/bkRzBeybYIRtRfU6itS
         TjMa0B66UWmGad/hVkT47jOHvbC/U/4bWWcOUG0XWBMPOszkQZIcfv8XQSJDMlhxqe0u
         crIk0tBFw1B3pWPoWY9r8JbX1MxY6562ABfpSvxylUPNzHs9thy6NrbO2phw++fjahBf
         kjj+SUu4bU8phX8PqblqR1V0S7fQDb7el/w7WvQSBYoHgt9g2CnIrmfTcNCLfucpaIZj
         I8aA==
X-Forwarded-Encrypted: i=1; AL+hErFyqKWdK1v7E0GMZFrJQzL+NWDDXNt/Hp/Yq2Bhjk2bOOLl24Gicw7YhqEE+x6K9CE9rR0nA0SjN3o=@vger.kernel.org
X-Gm-Message-State: AB4q+uH5IKkmHmS+FsgMQoLRAFEt5u+k2TpEdKiMfjWMUJeRH3gv+vgv
	3I6qczlbXr8KrMBdp6khWIVnLl7cxqV3qsm44JKsJafGawEAWcLvCzr9G6nrQ88Upqdbu+v3C1G
	QpwrT5Hth2ZS9oZWWj1WzEg6ppzECvKEM7XIgp0F4
X-Gm-Gg: AZFdTZc536kEWlXePsXLp6s1hMaJYrRrqwHBXJ1xcMCfuQLbS9o691QE2QNviWay3Ae
	hMPTR3v/20iIIQz1KLKd88QkebFvv4k+n1iW2dFVanIyOffGXaG8+RNbJ3gw4p0DBRd4KOzVz2z
	7bjRBOrzNs9oGIZiRjWNU2kHAPPGjqKseSpDQj4lMa0mBiw/hFuGa+okhlTmU0DyKUhZA8D1Xfb
	cjS7gnDOXhLYfR9Ep45F84SaPf6HVPMA0hyE0sUsW0BBVjVJkSKjUAzZMOLzdvAPvHPVrHRn7gV
	6TtcbiMM3/eLtL3dKsbk/Is78YK41wQPdmJwqxtFZtNMCRgvr1jMXH8mmbJ0wuXHvE1fdRNLhk+
	SifoGDs9k33zevibqdnTBbqk7FS2qts8gs1En6Gg9CGx+OC/7qjzsPM2r0+XqeBBvSS9031sF1a
	SBoYXmUYSQHJg=
X-Received: by 2002:a05:622a:409:b0:560:48fb:8aa with SMTP id
 d75a77b69052e-56050a11ecemr116414731cf.23.1797621400165; Fri, 18 Dec 2026
 11:16:40 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:16:38 -0800
In-Reply-To: <20261218-vkms-all-config-v8-16-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-16-009c1c59b71a@bootlin.com>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Mark Yacoub <markyacoub@google.com>
Date: Fri, 18 Dec 2026 11:16:37 -0800
X-Gm-Features: Aa3M54okMmnvOtS13-XMb_ZxiFDccPNIKJNasa8eJiB_HpduJlzySFqvFTQ4ez8
Message-ID: <CAC0gqY44dN1NmTBKPKsejR6ZHc-zCjUFQ5thYUVOMZ_-qyxZDA@mail.gmail.com>
Subject: Re: [PATCH v8 16/42] drm/vkms: Use plane folder name as plane name
To: Louis Chauvet <louis.chauvet@bootlin.com>
Cc: Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Melissa Wen <melissa.srw@gmail.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, jose.exposito89@gmail.com, 
	Jonathan Corbet <corbet@lwn.net>, Oarora Etimis <oaroraetimis@gmail.com>, 
	Harry Wentland <harry.wentland@amd.com>, Lucas De Marchi <demarchi@kernel.org>, 
	=?UTF-8?B?VmlsbGUgU3lyasOkbMOk?= <ville.syrjala@linux.intel.com>, 
	Randy Dunlap <rdunlap@infradead.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, Miguel Ojeda <ojeda@kernel.org>, 
	Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <nick.desaulniers+lkml@gmail.com>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
	Luca Ceresoli <luca.ceresoli@bootlin.com>, Kory Maincent <kory.maincent@bootlin.com>, 
	sebastian.wick@redhat.com, victoria@system76.com, 
	thomas.petazzoni@bootlin.com, dri-devel@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org, 
	Simona Vetter <simona.vetter@ffwll.ch>, llvm@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

Hi Louis,

On Fri, Dec 18, 2026 at 19:28:05 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> +		ret = vkms_config_plane_set_name(plane->config, name, strlen(name));

Under the snapshot design this looks clean. If vkms_config_show() keeps
reading config->planes under RCU without config->lock, note that
vkms_config_create_plane() already appends plane_cfg via
list_add_tail_rcu() before vkms_config_plane_set_name() runs here, which
exposes the name update race noted on patch 15.

Happy to add Reviewed-by once that lifetime model is settled.

Thanks,
Mark
