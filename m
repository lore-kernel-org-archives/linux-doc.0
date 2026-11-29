Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795953802;
	b=0Klk6S9/KSGkwR29GV456vUo50KwD8LMedUlroanoU5rkL6L0sAmwaC5iePBRJk+pGoJ
	 zfRsTfKcgnz2MsGsT1Bq77bGREwPy8xCLAglCR4qEl6kGcUh1yyBqL+puXXfkTXSZWYiw
	 aOODoSMYrtYieonrBSQZkv84Cr3J4HxLJyA0Saz4H5JKs9AoxWirohsuDnRKf7h3M5F3H
	 hp50n1jacaqCaTP4KJVO3eLr4Sly+AYVCsk9ABOvIjam8DLT2SIXQD/w8FBdz4RCxbNlN
	 rLOL2C3xdBPrrvv4BN6U2wlOW+2CEZ0V11qzRYjh3DIrtNCHhwisiNduJ1MjTeP7aBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795953802;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zn0I8c2jOsoP5Tasl+cCidUwvlhPXTKPdyO6L4TFarU=;
	b=HsaIgKifzYpDjo4KftO7I3I79SnC6G7/DE1piPPJC95A55DFCnMU4bPUe9GgdarU2BqI
	 /dEGAU7aXXrVZ/kFCOXJURF5HkVXc+3owbEtHhnWhxBCDM2GrvWg7SswLleTdXq6wXYZf
	 eCIXHM/bhSKLrWnku4WmvLgw3T98/XL4VHTUffo/yXSdQvvAJyva7w/E4tlIK/x36Uvx6
	 Bg7x5g08eFIFNYiyD4+Y3XP1i6GvpmNnzHdSQY0f0dXKbC/jS5YAXCjf1fG/9mVmBf4A4
	 dB8XVOT09OpTRzBbcLfkfFUSL9+bBj5BC3bGxRXzjOxYZ4yw0DaYn7EMy/5/k+LlRiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R8vJMKTo;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81457606A31C
	for <linux-doc@vger.kernel.org>; Sun, 29 Nov 2026 12:03:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81457606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R8vJMKTo
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c50737c64c8so88170666b.1
        for <linux-doc@vger.kernel.org>; Sun, 29 Nov 2026 04:03:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795953801; x=1796558601; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zn0I8c2jOsoP5Tasl+cCidUwvlhPXTKPdyO6L4TFarU=;
        b=R8vJMKToCSxV+WcOsmoTAF9lHPtdJFpfga0tHejAbB0DOH5qd5jtrU+Slu1rDFTXUE
         ZZOofNNdQ7kY6cMorj5uASwAm82rztMQ/dfNSGm7jnEk0gr0htZfD2S8NGa7w28D5BW+
         eeDKITu3/SQwBxghtkqjOoYeoS/qe57bVn336IAIJBeS00uMRuZ87s420ltop5RvRFjr
         UBo1y0sVe1fUULz68RC13t/K1nYF4WHAeJVNJKvQJh52+zBQDyOKUoItuSjN2oA+lzDN
         E982mDd5j9JgHhImg5eNHePaml7gFT2KuzJmyx0nofASgw0i6kr0pFKSj87I9vzlQLEo
         9cDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795953801; x=1796558601;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zn0I8c2jOsoP5Tasl+cCidUwvlhPXTKPdyO6L4TFarU=;
        b=jCPV1ZgCr8LthRZZENOeylm36CGNC74rB81oJ4FrIaP692uzt/gWBeeEMFFIJ8UlYB
         ffGRrNHZ9e8eXIl2k0K4xR69WvGtYbou9jXFN2fHrEneHQPT2PsfteX5xHKEP1fQw5bp
         kdIucnJJlwMBEfpo4UB2M+k88Mr7Dw/gFCot2m2Pn2qWiQFaFrnvu6PayfTyxTIRzE3C
         8jZUtKUZyCAy+dzE4t8+wov7wMk+rol+Rs6d3DbUxPfNBqpIRs9evdYkSaT2nyDGtA4v
         X+b6YRwWieG8rjMd/QDl5a7Z0JqzKwIiMdIQdGo9/SZJLyKlyGikpeRE9VNVfI+pvFiM
         /IGg==
X-Gm-Message-State: APuU4Z9S6/FRbQKoWjP2Zr9sYmnztnVvqSEXbEeJrxlk12k3Wsyx8gJk
	O5diKYLyXo4HV2B3EpLrRmjhG6qvPHbjNRloeWHPOwk99QcZGWsT5wtw
X-Gm-Gg: AZFdTZf4iQPtM7RLt0X/YKI4gF/jUjgrAHCnT/nG9gb6o822qhdpo3HhWd+peruui/a
	3G/M2ZLxMoLG2YeaUnfSGH/j7nPm+6dLnYSi0Z9LtPw1DdnJMMqA7A0MK0+4Z2JiSpftTvtjKRn
	TK1Gt97mvqaYcydapWGxn8L8K22SVIV0jxRNo3h5tcbvWdQ+dIVBkxO6xiuOdJQ2yPxCJYGq78m
	TghCCW1c2PULc7xrxRw+/gZIlYMdSO31gzeE7oS1jxDMkXFYpNe1zU8gHkMmahwWCVO9CFckUzN
	1eHi4k0waZtex6+YJ+c33003ZotOXyNY818moastq5//pOdmECZ+/UQG8CepnbXyTt9pAw21RUX
	SkgSK0IlRre1dUVCIC3K2UmWW4OxJDBpBjbF7pNwBBN3/ddzwIQ9H9bYVHNpkXQNVJaWYRj6CtH
	DipyPOM3pV6lhAyLvi+YjXsSVe/EZ6ep0+D5RzJXXfWfVeOqj8tKXRIIJstrfoxOW3fNUt8YSwt
	NcRVxe24w429qPSq9Lid4tF9SQuov1MKPl3Sm1Z3sF5mQQuDebivQi5pDD0RwtrC6b4hFnoPD3R
	CCcGoN5S+Qa+S0u+1Og4oWG6YgtkEoiuuxNnJGJQncUF/OH4yjeTJWei1ipP0hZzZo0hTw==
X-Received: by 2002:a17:906:91c8:b0:c2e:3698:dbba with SMTP id a640c23a62f3a-c513a829d8cmr2146927266b.4.1795953800655;
        Sun, 29 Nov 2026 04:03:20 -0800 (PST)
Received: from Nuel20.localdomain ([105.117.21.47])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afec177sm1061043866b.72.2026.11.29.04.03.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 04:03:20 -0800 (PST)
From: Omokefe Emmanuel Onanaroghene <emmaonana18@gmail.com>
To: takano32@gmail.com
Cc: linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	netdev@vger.kernel.org,
	intel-wired-lan@lists.osuosl.org,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	mchehab@kernel.org,
	aleksander.lobakin@intel.com,
	aleksandr.loktionov@intel.com,
	tudor.ambarus@linaro.org,
	bvanassche@acm.org
Subject: Re: [PATCH v2] docs: kdoc: fix struct_group_tagged() parsing regression
Date: Sun, 29 Nov 2026 13:03:07 +0100
Message-ID: <20261129120307.14359-1-emmaonana18@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179527340172.2367332.3292077208678045371@gmail.com>
References: <179527340172.2367332.3292077208678045371@gmail.com>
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

Hi Takano,

Thanks for the review.
I already sent v3
https://lore.kernel.org/all/20261129114700.12614-1-emmaonana18@gmail.com/

On rendering: My plan is a follow-up after v3 lands
that keeps the fix localized to
struct_group_tagged members.
This also fixes the warning scope

Thanks,
Omokefe
