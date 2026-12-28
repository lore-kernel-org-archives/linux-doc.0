Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798500051;
	b=v9rvQkhVZMdFhLJfoeORqR38aFX7toTlipUzVjbxnPQAhFUFSpnStjbYDZy4NBJl7EZk
	 1otctVFRh7u0WzZ1K7sGsrTORRoI8wXO0fh3RvN4CGj2HBpSed+cMOYAoZPMMywLCfTht
	 MeZLfUEiVZL1WXOuCQASRAMuw8V2XegE6whqTpuSaj18t7jQTPho5Bu5TvVxo+CfBL6ko
	 90mLOcBHOQOXVBXfkw55RTzp24la2h1nxsQ9D+v2UepRWLBShO6AvHt94wfYysy9OS4DA
	 ae7+FcVxX4lo44AyoWE6OIlv9nJsNlWN1ElojhyAMRBzu+C+DRPPpWm+1odlLvrDxHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798500051;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6NgghL0tbDX0Qhf/MHGGcH+GKgIFBR7Rg3LhJsMavEs=;
	b=h6XXq4MyJZFvC1DE7/RAIyCzp19rt31I7oF5qKpTCQPAAhgtKEgvrMUQWP76zJUiWmgK
	 9Y1kWZVFUP7g/v8X5Dn58Vx55Acn9YMpXCDZyyvxYMveLIosQT0E9jTEFIAHhhUaQEd5C
	 cvGmaxoBbNtYk2lsW7NYvHK3yf9z2N2XfnqpZroXhXfdwfoC4989XbtzyCex9qLPdSO5r
	 53uQ0NMrK0j3X8UvFoY6/sgDDs3JkPUpz3/EIOEai6b3UfMdjEZ9/fxKzATZ/U6aR+wbd
	 Y42KGs9E1bn8RlQD+0To0wFQeYeV8flhNdu3TSqYUlysAacrF44smgZZHP2E0/lMBLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NRdKVlut;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8937606A31F
	for <linux-doc@vger.kernel.org>; Mon, 28 Dec 2026 23:20:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8937606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NRdKVlut
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1c00498b978so3148864c88.0
        for <linux-doc@vger.kernel.org>; Mon, 28 Dec 2026 15:20:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798500050; x=1799104850; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6NgghL0tbDX0Qhf/MHGGcH+GKgIFBR7Rg3LhJsMavEs=;
        b=NRdKVlutQuZP+IjFS6o8va/rbrljM7biWHUeyloKtANQnOKgIPtoeg+nhUh+6FKa7O
         g/6+A36owxM7EBkI64MSASdjn8VB3BH1/LMeIrkx4jGrvdd/2mfnYH5vKhb0EFWfYkW+
         1EsfXAvdN1+9aGcHARA56kZzdZ8JFuhKe2F5KWV/idwnJYyfOdRgWG2NHeFn+0gOrDSf
         Bvr2Fx9VJEYHPm3NVAYmFXbEA9P9nMmitzjYDCV+m6LHNk5Cx0ZAT57Z0sk4ENMqn0Zo
         Bsu3pJRq0QjkIGfO/kesv1nxquRtr88Z4uMwqaJoPpa4mupFgluOMQUYbMffRbPwGsll
         ggMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798500050; x=1799104850;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6NgghL0tbDX0Qhf/MHGGcH+GKgIFBR7Rg3LhJsMavEs=;
        b=0YmwWhvIZZoW793NWeYTOoewJkANBndt4SW/Z4LUr8TS8ThhOwLJ4oh9Iq1y0w1I77
         33OIBYl2J5roNvcI+5hq60r2bcW3tWlX3lERksU+vxSwP2vbnUM1IEW9xj7NLk9Yw1Bx
         DutHRrsbKrOadosc3LfVgfnmGGF1SSQQC955V6xpeHSpQIJsjFU0eZVh3qRuiXL/V3hZ
         /+ihJgDXrKjdpnXli8w+oPFrBHw3/UIq7AP0w+Jr4U0ml4mABMDLbTal8aswuimYRZoV
         maGw3Q5SUGwzirzX9a82D9K4K9+WoGvTqeXWNgHgZnzdgS8KQEX4GYf3PPAPc1i0X0A0
         WHcA==
X-Forwarded-Encrypted: i=1; AL+hErEWkGub9qGzX07kpp/MyjRMR8mAD4mea9Bs2QbHYmO9Ja32d8d+5JUQYFHOm8MIqAJMbqdqJ19HK88=@vger.kernel.org
X-Gm-Message-State: AB4q+uGc8IL12KTbJMZ232/8bqQyPNtr+snkLvqxJgW0bdUvUmURnPyN
	g4lgGoqHwTeO5SEQEZUxdtinXMq9MaiIFNXY56jIHWQBa746hRTitakE
X-Gm-Gg: AZFdTZcNh4ifDV77+4ez9NedCOUi7LBG4FZ9dTl6E0wL50DZ5mchM0i0mfhuE77Cc71
	9BClEUC1R6RHDGSY+AaCnlDxxrpCWOUm8PLrQxhZQGRSb5Rh0IN083kQOTzr8mVXnWehvCTn2nM
	Baux0zzWk6mP2akiEyfW8FPqpHWYr5hfeSncrQDJQoXH4N3lTNBfN+RtXZNBncIeIKYlsfy3H0b
	XsFbDPWjV/1r9BYbTu4315QbP9XXOw5shyiTROCWvXHelbYMJKV80Z0HleiQTDyWW03FUfT6Qz/
	Nu5QfsYBEMT9oFBd8hY1rKwsDdw/me08YqK0SpQ8gAoPZiXo5Cf/5HfbBMSoUZApecxYPBf0ACR
	QlAxnI0VYt352dKfy5WYCVyS9sxO/klE0UbwBplLsxQPFYPeRP7LvFf0LQ2ap6ELmKDei1QS/no
	ZZlsbfXSWLcuZzhZc1qsFVPUzTeiFU5K6EWQW862TSblJ53ABKDppiJnKSmINaQ9+iZAlM/B3gn
	FzdAfgcmOuFoKGFHh8wnPYGtZYXAcQRKHhjfrbVSf0dYTILmwQxGao3M5M0Bz5kmucOGFZ+OqJI
	I4BTzdGPt46xy4/XLMt7mB8ex5UHSW8h108t2AbciL+O63qdFeLrRgC/+yPk4PIHR8vNVbmB
X-Received: by 2002:a05:7301:607:b0:36d:be15:2dd6 with SMTP id 5a478bee46e88-38b27a6d4e2mr35102645eec.11.1798500049753;
        Mon, 28 Dec 2026 15:20:49 -0800 (PST)
Received: from localhost.localdomain ([2804:29b8:508d:af45:7888:35d8:46dd:9c00])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3c3397f5sm31124016eec.6.2026.12.28.15.20.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 15:20:49 -0800 (PST)
From: Lucas Adryell Ramalho <lucasadramalho@gmail.com>
To: efraimvander64@gmail.com,
	daniel.pereira@linux.dev,
	corbet@lwn.net
Cc: skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Lucas Adryell Ramalho <lucasadramalho@gmail.com>
Subject: Re: [PATCH v3] docs: pt_BR: Translate admin-guide/cpu-load.rst
Date: Mon, 28 Dec 2026 20:19:06 -0300
Message-ID: <20261228231906.10891-1-lucasadramalho@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261225175743.50073-1-efraimvander64@gmail.com>
References: <20261225175743.50073-1-efraimvander64@gmail.com>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable

Hi Efraim,=0D
=0D
I tested the patch on docs-next by building(using make htmldocs) the HTML=0D
documentation and running checkpatch. The translated page=0D
was generated successfully, and checkpatch reported no errors.=0D
=0D
I did not review the translation itself.=0D
=0D
Tested-by: Lucas Adryell Ramalho <lucasadramalho@gmail.com>=0D
=0D
Thanks,=0D
Lucas=0D
