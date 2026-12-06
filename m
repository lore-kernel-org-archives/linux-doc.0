Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796531145;
	b=dzMEonkMReUgGPAkalifowu9jV0Mtj3HjU+61m3p3Pm0a4PBciLlNeCPs9bZheGa8j5j
	 vy4kZRykdy54qycGLXRy+qeSUtiH/EIM+ii9n5AoM/FkVBhVB8/8b9sD6LjnYI2wfSlt8
	 fnlu8/rew4GBY0QYmo8HFDEWkkqTdxAeg3FXh1rxfvUGbt7ZCBucuYEAljjLb0C/9ESKF
	 EMHzrmRNGVzsvEIV5LlcaYNxdwEIbmsqF68JzZEDeG7xi+RGj2WpGWOrT/PMtEbVEHKNP
	 7/2gsx0z5ZnZTKvZWvjTRHsEJ7KEpQqH4H9xhqVsUc8kzmtwTO6YDTmaCTYu23tulSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796531145;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NKH6ISRtosE3JJyCEgElrrSqdzCZBTCoq85eV2nCkTw=;
	b=xmM/w1a8HoH12BqbbydXAfK39eRld4zJpn9uicIC0gDoQ/taHlhZGhY2IkzHL36hqg27
	 2+5eAX5LDBXCCr/UvaCe3fGB4V9Lw2mHAZA5x8sfzDJOKUEKKJLJpgiIuqDemchgiQ0W3
	 kBC/gnV4GAKaCFvFuBzH+dVCKoM6xtLfgvbE0q0fDQ74gfVxVJAuF062X2RFpunC9qc8U
	 A8UarDzff5Y/NzoMVownqkrVDAsEHVyYexHN+gaOHjTvZd0Dk80brCKZmq0A1+LEDEaSB
	 gz4Y5r10tFE5/YGZ+hcJx3X+uKA0XA/CGuO+7GaGLnThSlDuqYOf6Vnypy8+zQysWzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=furiosa.ai;
	spf=none smtp.mailfrom=furiosa.ai;
	dkim=pass header.d=furiosa.ai header.i=@furiosa.ai header.a=rsa-sha256 header.s=google header.b=i1d6jz7H;
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7485A606A31F
	for <linux-doc@vger.kernel.org>; Sun,  6 Dec 2026 04:25:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7485A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=furiosa.ai
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=furiosa.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=furiosa.ai header.i=@furiosa.ai header.a=rsa-sha256 header.s=google header.b=i1d6jz7H
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-cdadf7e248aso1073207a12.3
        for <linux-doc@vger.kernel.org>; Sat, 05 Dec 2026 20:25:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=furiosa.ai; s=google; t=1796531145; x=1797135945; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NKH6ISRtosE3JJyCEgElrrSqdzCZBTCoq85eV2nCkTw=;
        b=i1d6jz7HVONGNjVaxZuWArd8orKTfj/uhmWuc/ex4IPenztBtpyA1sY+Km9QLHseh1
         WDPDBrDuoJLg/WVW/qO6C7XFTzYeTe9fqIalB4YlZ0euqJE1HI9reOubLm5SohDfNyr/
         jIH8iinM0kl5yINQoJDFSXfeBjq4Ge4fCbtfQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796531145; x=1797135945;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NKH6ISRtosE3JJyCEgElrrSqdzCZBTCoq85eV2nCkTw=;
        b=OCDfWOansOZkgoByGBTUY/B0Yr/WdgJstUDJahxyXq2RA2GWvi23EU+WgWcLFZRSgL
         TrjVevDlqN2KTQuEJgNY9dL49IYUxSSmyIkhOIr+dmxIrn0NZqlvv/zICgtL34Urf0p3
         Svo4YgFGjC1gFptPT1c/3pkScLExjNUNbg+SOvGjAIxIEUcMwMv0YKkSelIcWM9jJSFv
         pCDSjanJwBwuJFLIbjTo2uc6rCFuBmM2uHALAPQ5yl4CA2HLZV28K6lCpwZ7gXa0/R+W
         qXqVIrMFWUrkT3X2HCU3QdaFp32RXYylnGrSs8FOujQF3DiRRjcOC+s4hGJjgJFpsn4h
         j5eA==
X-Forwarded-Encrypted: i=1; AL+hErF0PSSsyxVhPqRCqOP4pSAqHBFA0cgPDMsmIZkSoK96CYiXwzObW274glJy5JQaCX5PMRLjbhBmmUs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHnyrTbnuwAXwnYVLYWjE6DOVPzN1RfOc4hIebHX9wWTifWACYi
	3Eieye4mViBuwwpWcpHyyKFi7LxPYyBZju5L1fMZfj9374FB3ZiINDNnGetlpxeVY1g=
X-Gm-Gg: AZFdTZfm7Vihj13Txzi6SeNh5DPQpbmKBn27lOlv1H9JwJN3/YkQQ+shPGi0ShFMXY5
	LUZX1sfneaB3hBZbXRkvi2w+W2gT2e8sw1xz6CM19c091msqsSgkyUXAgchVLQy84XZbbdG4toG
	qq/u7igGsChp1ot6+vZsP/Djz5mvz+xskJKtdP7uqbCwyGf7eKgGVqvZIq0LShaJMA+ZcsyThFs
	FYKwkHaVrnZNnD/BjtgQyT9mM3nTvaM1VzxnCDuNylnf2X3gVLq/6t+5CHoNajGyGcbAxiiNBOd
	GzbDm5iZzg0518SA6O27vYpoyKSjXTxLjNAqeFnF2837iGfStolQc/yeLpmKA1Pe2l4oD4IoFpV
	mbfIiIB0J7UwDNQXiX+XK7aUm2f2TGV8GrE+S2mcmHq6dhkRhH8kq4qoDNdn9NLBE28iR4c+wPC
	zAJu6M7ij5oAO/uz153R91FhQkYwW41UcGAdcCfYrnqgZZXtV6WVhJRxz9tk64SgbbhRLcEGN6i
	oRTbcqKx7G/HjUk89oURPB94VLp7tD5I9tXArWLgHN9ZZzzumapiuOHTRh84mBxUsBVDlRHHRXF
	3uyi/Xm0tg8q9i0CnENm5OdSr5S+086nrqR90rG3/hP3PmnBkQUC1O3NOdEygiSwOGiGjnADXs3
	o9KaqFV0WlGiY
X-Received: by 2002:a17:90b:274d:b0:3ac:7116:434a with SMTP id 98e67ed59e1d1-3b5e06579bdmr6356912a91.15.1796531144790;
        Sat, 05 Dec 2026 20:25:44 -0800 (PST)
Received: from rock-5b-plus ([61.83.209.48])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d7a6b5sm16103270a91.14.2026.12.05.20.25.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 20:25:43 -0800 (PST)
From: Sidong Yang <sidong.yang@furiosa.ai>
To: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Cc: Oded Gabbay <ogabbay@kernel.org>,
	Philipp Stanner <phasta@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Matthew Brost <matthew.brost@intel.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <ckoenig.leichtzumerken@gmail.com>,
	Tvrtko Ursulin <tursulin@ursulin.net>,
	=?UTF-8?q?Ma=C3=ADra=20Canal?= <mcanal@igalia.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Gyeyoung Baek <gye976@gmail.com>,
	dri-devel@lists.freedesktop.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v6 0/2] accel/rocket: Report NPU usage through fdinfo
Date: Sun,  6 Dec 2026 13:25:30 +0900
Message-ID: <20261206042530.571378-1-sidong.yang@furiosa.ai>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261120141225.789350-1-sidong.yang@furiosa.ai>
References: <20261120141225.789350-1-sidong.yang@furiosa.ai>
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

Hi Tomeu,

Gentle ping on this series. Both patches have been reviewed and still
apply to drm-misc-next.

If 2/2 looks fine to you, could you take both through drm-misc-next?

Thanks,
Sidong
