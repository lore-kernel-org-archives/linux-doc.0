Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796346406;
	b=LC/JhFWIwuSGE0SLQdx2iPjvV6v4yd9MHx2oCt8oNZSmcdZpbxZaiCgxrSo2pBU0pUvv
	 YDCUti+bbbutJWKZLIX9hs4/fMsmzfFq9oV2rcTXmbCAL+b3dwUzKMnHHVAWZjfTMgP55
	 w04uUQ5qmhWi+kIwESO43EaOHUxtMQZnhlisBLuIyvVxd/6kWVDmdo+AomU3ur19iKWPS
	 AMATxCTI8wa1GIa80HahRt8k/mLxurY+SJaiybnUKIXcLrEm1u/MZSVSr4dXKr0W5NNXa
	 KNoF/o23vCWw5DXUEoYpxHZehmHBVCotGMHJAnb0+wt3qHZN7AH3n7a6nOUa5y/cARQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796346406;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=d9rE1Tg9o8HVJuhxbQiu6JAQUz7k9Z/0gJEcQoPZ6zg=;
	b=1c54548oAoyo/MNABuPEPVY1gO/Ps1I8BZc9MHviiYED0Xm8FdR9g5vDtoizq6fvKogv
	 IwiCptmP9jfVPnUxT53klw6Fp2FSwlDXicszqH4S+3cU89eg0PyPtGoP4Pz8QgS/LI3DY
	 O0ztOaxg6pSmvsSxIL/hRQoCNtmiPdtTgp87E2we43SXoYxLtoFodEBIMU7wUovX85As+
	 PGwpbsxcTIVN6DJa6j9CDtKocjZWcNDMV3rXn5Iumfm8Om/wWJkYJmDaRiZiwH58TqW7x
	 qq/Nrlra4dgkVe83Cs0bjBHwF66WV/KTxuC86CeF9PtMcp7OGO58AT0SkhP9ahWg8Ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HIurAobI;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70ACA606A32D
	for <linux-doc@vger.kernel.org>; Fri,  4 Dec 2026 01:06:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70ACA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HIurAobI
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f0621eec70so1463035ad.2
        for <linux-doc@vger.kernel.org>; Thu, 03 Dec 2026 17:06:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796346406; x=1796951206; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=d9rE1Tg9o8HVJuhxbQiu6JAQUz7k9Z/0gJEcQoPZ6zg=;
        b=HIurAobITv/pBazfn1q6b8JrMXLxGlCLwcmSQm+6y3wdhEUQP6m2y7sE+aCCcnv93G
         3gsYA1F09v05fzl5FK47bc4K37SeHgkeBR8+i2tqKn9Fzt3hsmyE2URwTvL89qptf9+h
         RfYfJSTUGB3iO0Ys2S3SzxcElEnJpOHU1U/seaY2B6nT3uZaZ63alWdd4iPuUHzyZx9W
         sj+mbiqd8TxbKXsA99ExVOufupKUgKllTYdbZDvMP7AOMQUvpBKUYoPp26kfyZql/rSN
         pDdor3QMn3ntbcbOQF5GQ7mPe8RceE9hh35xB7c2WmRSlZbM2q+rCyiG5kqJE6jd0gUD
         2h3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796346406; x=1796951206;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d9rE1Tg9o8HVJuhxbQiu6JAQUz7k9Z/0gJEcQoPZ6zg=;
        b=cOZ2tlLLtzzan7tg1coFTRxyN6yUMRVsV7fN1pHfgIbSah5uu2Mh3Z1f0KgdwfFX+i
         hJU3umWNXFx+ZsmvYxyX63ershW5Y5XIR73lQSdFDxHnRkCBtnNy86wAwX83/R23tHD9
         JmjKMSSIt1sj+o/4SbABwEkhvU/JsQkwXafn1udqxqGeOctcmhZbn3P68iM/zVDRcgFw
         JHVBvUmdIrALMTZrxe4Kjm/LfYRHWrifo3b0LjlRMKaTChVBhgsN5QaUo7KUzKw4R1rL
         rrvtquvwj9IDaHELaRab2PQ1aIuxXORkml9yMZ6l+1UDvXimHmKOmRFy1XxdFNAd4lbs
         elyw==
X-Forwarded-Encrypted: i=1; AL+hErGhg72LdeAuKPJM+L/orooWLfcAvGwhdFhHFzvNO0bg0aKvsUNkRRMWu7o5j3GQztDqYO5ZZRcIO3E=@vger.kernel.org
X-Gm-Message-State: APuU4Z9cyJvq9EP4RImXMOnePLTWkBr9Hp/feXgykv104Nfa4knyLBh1
	mASyiFwtgYSnnTQTB5G7ivMm+VfulP8CBBRbfkMYhSeQC/APzWvNdcjS
X-Gm-Gg: AZFdTZcCsiFSY22wOdi5wBylkx7NTbgFennPuwGbFzAymUCi72D3b/P8PvpHtSdnYZN
	JapM3QF8iSiaJd0iplYYKt5bvMAC5PfiKsHiK3nXDjhsQ6Id1CtPI6CsIA6CakQ09xK0R0QI/cg
	rf40CMtZbwBtFc7vY/cJXQ4d6qKqXYrkmAYyH5IwvL7l5Ct2I0+AZ5n3jm7kedhF8KoBfn/YM/N
	eHgDsEykswcv440mTuV+b3upSBf7ztBWaX4/yyh8aeTia6Ipb+TwYHTl13BnaxE3svD23KCpuwn
	VaBt5Mnowqa1tMZ43RsfqM+QyNSqIPICUp1X5a3QeNdg3otMMjHPd2ORzdoUctcwy9umsOX27xp
	k9veSq5aMqwnI+9zkG1ZG+0uiuwjjkIUfk4aYXvrBiTmc4/slGNyVzAWUxyN6fkFJ5oAHDuJ/5T
	4APB6SxKv51QM3shtOCSDElTjLo19lAhLTuivdEIcVCUSYLRmbGzHPeBN7vaz6uzMTB+v/Astxd
	lXNGDRufuSFLDsLvNSWqFpOylPKGLIG4PbjG3xtNr6n6ppnZ6gI/5vspCYuQWk7SZgDYIs7F8LY
	eMFMcSRCiz3V4iPBenIz2PeeZvTj9C6MiYoBJfQEOL+k2s7FrwXWhhPFxLeUtig33Dq7bazo/++
	z3AzU9uqr9U9OnXAXizsJ82k5KQU5MawX886jcBSOGHPEMw==
X-Received: by 2002:a17:90b:4d10:b0:3b3:b417:607d with SMTP id 98e67ed59e1d1-3b5e0649161mr295296a91.18.1796346405637;
        Thu, 03 Dec 2026 17:06:45 -0800 (PST)
Received: from localhost.localdomain ([183.96.175.225])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de120fef80sm428128b3a.13.2026.12.03.17.06.41
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 17:06:45 -0800 (PST)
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
Subject: Re: [PATCH v33 05/18] ALSA: pcm: serialize linked buffer actions
Date: Fri,  4 Dec 2026 10:06:39 +0900
Message-ID: <179634617928.15491.11328437719356026660@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <87zeunx4t9.wl-tiwai@suse.de>
References: <20261113-fix-virtio-snd-recovery-final-v33-0-13a934ad5ece@gmail.com> <20261113-fix-virtio-snd-recovery-final-v33-5-13a934ad5ece@gmail.com> <87zeunx4t9.wl-tiwai@suse.de>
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

I checked this on for-next branch, so I'll drop patch 5 from the next
series.

Thanks,
Joonho
