Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621377;
	b=2ezX32LTEpe7m5w8mmIFFVod2uwi/gLTumxmEZQNMs0SX8cw5X8evqYxc3lwa/CXIzB/
	 uCX8ElT12wOwJYBhIMTr91dpOBBguqfkv6MxrEEBd0GsPxBSUf8BoV0X0k4eMujMm9FnY
	 bn3qePBnLJo0Zs6is7lVnY3xZQ9OegTmdSUn3M2/VimrMOhGl10GzF6yEjDotnRO/it0F
	 1SAgaJQfrwpuNG81fCAmC9zMIAg0wpA/+npaYoEmuxBxixPnNFyuvReUGzoXv0GQ34wvZ
	 5EGZrAllz5PMd3fbdNSc6g1qCk6lj0xlmgt2QQI0lp0iXqD6/7UX4LwmRi7yMro+VdQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621377;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=RIqUNvienG13EUdGwrAI9YCgYoXo9Ycn6iLYqlyR73E=;
	b=zkIIU/gFlirhBNxx0hjp0vpNY0aHdEQ3vMfKoqvy3ZGgMtWMF00X+dFL2Ps5jXR292Cr
	 k7u3n9Eiy2KyPWaLHj8oV5FPawuyd7msoNy89OiZ4BxOg1JQyrREAIQDDurLXzouhPw8I
	 96vSFtF9S172ALVKZnQVpxAq4qWYlIUTRoUXrswIYP0PUEleW0GmSsrKBiysQyspO7mIJ
	 0/PnKoj/766kZ3qNXmZww5dwkjdB/43lQHyEPjsvENqck98/laDIGH3TDlLKd+zN2Yhk1
	 +cfif1sYdOskksuFNF4aExbyZk31caqW23BC/C3bzMy9aNgCoUIEYK7rnwHifSdwh3A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=U71UtkrV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48F8F606A33C
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 19:16:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48F8F606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=U71UtkrV
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-94de109e147so125875685a.1
        for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 11:16:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621376; cv=none;
        d=google.com; s=arc-20260327;
        b=NsWPIpiZK1+gGrVLoER4d1RKR0rO3OrCTMdxGMZqgSIodMH+kD6jC1unBkgaVrJ+tX
         w27LSlkpewHprUikxVtW29ZlYRKGd4c/fUkFq9w7HLjN/W+ZX/o2Q9QAp8FyA1QMF30p
         eKNKUSq2HImYqkOZ5T4CFsI0TOXo9CqH/v38Qisd7xpGd9jC9piwh5x+9knzershUbHU
         IpOlGy1tQ/s8tyJZGolJyE4a86KN0gyCMRGIrrrKqX3LdtJE+6uq82/dkk+IOFhyF1AM
         c0cDzZ7a5LcmLyemws4SZAA4sYzsA8l86akaYUNW9dQcZq258h6ENRn3gT79XYxXw5ms
         SaoA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=RIqUNvienG13EUdGwrAI9YCgYoXo9Ycn6iLYqlyR73E=;
        fh=pjLHn7hsBlV2QKRPh1e6KNfQahFG21pLNqkxp/7vBeA=;
        b=n8x1TdCH4j+5BdFvQx66YCFqpPDV90KlVGAviBUM8KB4t25XXiQtRBzxzCUxKq7ipu
         N6sTbblDvryNrwYByLskKAiwDqXTdEJWshW9+B8C5nluM2MAaJ3KBALmzQJW/6X/q+4d
         gYzN/bdhhDatB7f3N68yO4jian335U7njTAzMUox6ROQ24Q994PuzR1Te7S99Pj0UR0S
         QGX/voW2jB5VH91LZfNPlsEa+nXxMty83mKe0eLRrQTvPOoXDIf2Ng6AE6hJWMvfFK6W
         U14nT3aoVYJ6Si+5Rc02WWwsotGUT/h5wVhsDEjq6jvJO5iq1klmgn9EemuPFff8FBY0
         gfbg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621376; x=1798226176; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RIqUNvienG13EUdGwrAI9YCgYoXo9Ycn6iLYqlyR73E=;
        b=U71UtkrVj8lL4BcoNnOWEj8odiE66eP1KMQSYQ+gnwS1SBRzlV9r/pEard0dxqIQs6
         +fZ2DDcKRDOcxgmIgV7qE1Z5W/V5Rd4+7hTXnjlrZlqTF0HlWU3qp6wabQM1VhIoobAa
         X0zDfFYG4uO9e3w8rqD4kKv267DySGLxUyaJ8KLmsW0E29FRh0YpL5v9w4awmUkXix1K
         4E8x/uQDr+DRsWzgVnCqNzOcVuk8BFiWBSXH6tBsB2CvZPjNHZVJRbiS/PB3r6OWvZVq
         S/ItEAMPvUmC1Pl3MfEztsbS7Wwv5iG0Kwx73TbkhBwIr9LVkGjRSlV204+cIHRfBNsN
         sogg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621376; x=1798226176;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=RIqUNvienG13EUdGwrAI9YCgYoXo9Ycn6iLYqlyR73E=;
        b=TRgJ0mPeznaevXFqkNf90rTYy4b0acTAK8y18qUyT53Lbiivmd4Rwr8HUTesFK+m6G
         3K0RHQhuHB8lqY8MCz+f3AE5m7OEwZLhQBb4GBOMVNDpxNKqEIE+rnAzXebN1HO3oLmH
         aL4mOLXtLnsFjPlTuqQ5JEbtKYlJEm68RfayK/IpYzRgti8NVFTf53KcoP8S7OVrJ6+z
         PM1O3mnm9haZj41TKBJTfxg8ZDEaG75Uq7x37FMauTYSb23D1oVvClppLWohfAIt1OHP
         pO6K51WxrDWfg05TnNosC5QFrJECCDtUpqCiQJiPJP6vpEwSmW2WBU5ImKz6HjlXuMqI
         56WA==
X-Forwarded-Encrypted: i=1; AL+hErHN0IeloCZllRrYmzpfksP7VbX37hlxAm/PRLSoAKnAtCAmjiRBdQ6H68aW5bcAZkAGnK6doEprX1Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uHsJrgnCkiElSJfEXczDKAEeJC6LJGl8DZ9WRAZYGiNiovWlkX0
	26rXj8bswAVr0QldhUXLToPuUfZIiV/UEgbct/3M9dxtWBeML69TbOCAoYmm58ZAP+2WyqXJnfb
	BATCeHghae2KDSt75znmGO2zs5RFrBytiJwfZBB9i
X-Gm-Gg: AZFdTZeo2Yznxgx709+yfP8Ikc1zF8Vgz3Lp8RTKrO7KWn/Ndma0pkHktYi3FTIXLRg
	8Ej37tVgYOys/qfhWlqkZ/3/nQOeoAe78jel8dufWsZPn7uAXUXnyiQ8yx7GOu1Z8ABEWDHSWjc
	PZSMYd8mTAaOtVkzoELjhP/wXuaz5ncu+ogNMr7iu4+AjyRTk+gs9rtHycpjYh+1A6TscyhPHf6
	tUup2w/UpKRZl4D90nlYtYa+h5AFnrvyuM0vqKUUKl9S6kL0oNP0H8w/ttssf+5QOOTsOUWwPkQ
	hxwCalcYD1l5hsBNM9VSogD+Jsi2Sv4FTqSGeBCoH08bGtrzCd81VHgfpqPpdUl0ji7apxJgYSk
	tWVTcDya80vczwS8z+K00tdeaBPND0XKlxucNWW2Ww1rEU2PMsbowHmaRDz+nONTLo8dPaOhgzE
	2uFdFpn8iGTg==
X-Received: by 2002:a05:620a:a0cb:20b0:94e:2bab:2ef4 with SMTP id
 af79cd13be357-9515a54e281mr133483585a.17.1797621375784; Fri, 18 Dec 2026
 11:16:15 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:16:15 -0800
In-Reply-To: <20261218-vkms-all-config-v8-10-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-10-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:16:15 -0800
X-Gm-Features: Aa3M54q45anR-xFXRk8PF0UQg5zVhJngx3jdSOTNW2tAs9ELM4pE4glEEHH2IMg
Message-ID: <CAC0gqY7P4-n07C00NJ4V3xV2gm9svq_yJBKmtik0_0FHnBKjQQ@mail.gmail.com>
Subject: Re: [PATCH v8 10/42] list: Pass const pointer to list_count_node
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

On Fri, Dec 18, 2026 at 19:27:59 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> Subject: [PATCH v8 10/42] list: Pass const pointer to list_count_node

`list_count_nodes()` already takes `const struct list_head *head` in
linux-next, so this patch can likely be dropped when rebasing.

Nit: if you still need it on an older base, `list_count_node` in the
subject is missing an `s`.

Thanks,
Mark
