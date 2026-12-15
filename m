Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797298317;
	b=k5F1efgnzFi7gaS46+8h8Se60ob1Dm+/VoUBd7jubat7zzoRKi1ns68gp1HyeYCAZxEO
	 rENmwQ8uj11RiZxDhHAZ15ARwy4b5n4ZhwD2hHv3WBdUrPaNDlrMC3wKd6tNycOCCZgm8
	 pmY+QxIv/M13S7vZifZ7MCEa62sbekdCuAGn56s8ZBjsHidgle22BhAgM9iYxl7T3X2hq
	 pMiPEKMBzECXRk9lf5xFNP3bdBECKSuE2XtFPrIiX7pADzF+4EfogAS+R7gMaglfsK/6d
	 Cex4VbsLRiBDKUUfl6uL51HAFQNQCxoVSHPc15SFlHL6KPS0JRgAG3f3MUBRda+yFJg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797298317;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=4+tqRszh5DR+IRKRTZTdqFWJM0DfrrNJwzYq6D4qrZw=;
	b=ceyIP46Q9ofSm3na0X9PUaLeGtuPBIdlI2Su5dAQFOTVnfPthJTvA/ab8WpvILCw1rd/
	 ZM/OEcci7s+8YYkXr84QiZlnT1BcagA8TF5q34FswiaTsESItGSeP7HwYsRNI+RN1rR8q
	 Vu96Hcbkyx7IEySsAIpJ0/o9YoF01v+6L6i2odnw8zTFWXD6cJLwEAeU5XI08hpRThtmO
	 hIGUNeeadI0XzNNlieOXvj8M0l8Z1yKPGGnYl2GtyOtGzlWNV66u5gT575xDEmcu8ZfAZ
	 ZKOns8/9vBQdwlO065qEBLTDCqJyPDAS9RQNXmTTgUr0owAlrl+c2et93Wg50rYwXxg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aVOmYdio;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.182
Received: from mail-lj1-f182.google.com (mail-lj1-f182.google.com [209.85.208.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 548E6606A31D
	for <linux-doc@vger.kernel.org>; Tue, 15 Dec 2026 01:31:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 548E6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aVOmYdio
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3b01d6c2194so218821fa.3
        for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 17:31:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797298315; cv=none;
        d=google.com; s=arc-20260327;
        b=CLfeIzIXzUDlN6r3+hVMomvp7GZupvgnJsOlEqj/ADX6V8trKJJhy5adfXXA/olzeX
         be6AsXH5O3KSmGkyYyYxdMpNChMIgYKc96IgGfhfp9kFK2il//ZeTfYD8+CkyhHP+q9Y
         +xJDM9Gp9fnxfzx2RYC/IQv7fxyd2tYmgXTJ4CGi06bNL2xffYioS8dyoPMna23YCN/7
         4H/DTbjZiCoztdHakiRKl07X78QNSmsOd0tOb6rw65BE8LFj5V0OpOMuwq8NUWiq5zLE
         76JG8208rwGOGT8Xye5v9Gp4Qzy7hAgtz+A90AOwCFwfqWqXn7VPbjDsbEaWyGKO7IMs
         LYNw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4+tqRszh5DR+IRKRTZTdqFWJM0DfrrNJwzYq6D4qrZw=;
        fh=F7an1yJbgeDqydGfDpfSJ7DQc3Pyq0P/IOL1jcPukTE=;
        b=lQ2HxrErT4IwOazbHXky0DZKjLK3v5+vmBBPs9PN4OZxI+gGz1vIYJfPtep7jZW+6H
         ZmAhXBa38UTmsQMebstXnrr2vgiMMmyRu4EM8fGLourTYLdpRZgiRYjhT7fEpcNEVyGS
         zkav86ZST5+4+LKs8G+IYZi/7zoAqkJIb/Rz+g57Qyf9/DVnlgYOA9M8MfFmWMmgzhJC
         mOeHPmb+4P3Ykf3wCyTFgnnBuHvqxBm35Gb3grkek0oNVqCJn3bFJbKa/Im1vuHTTul4
         zpAJajLhMDOu/d2IeMrPN4diZheZ2Snb0CCIjIZUzBRjnct2xdsN1mLEEx2p+LE2R2bF
         2zZA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797298315; x=1797903115; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4+tqRszh5DR+IRKRTZTdqFWJM0DfrrNJwzYq6D4qrZw=;
        b=aVOmYdiod3huai39SFex09NrnKVN9nuveO7fyxE1guTPl796x6AJZUzrtvrOHZpA28
         vX6Qc1P/n/1cyLFzbjwg+0eOR6kZbzTHmuWtd8L6+MaoS2sJXJQPKZMcw2uAr5vbC5xu
         lp0LgzYJ9ArVHNeauJPCk+vTyHu9k58L+eh3lphNupQ62rqx5opAGwqQ+qROQKPwyZgE
         phzdGMlmDlpnxo4vv9SgEOBAf2O/j2/KUIs/9XWjYpbZ2wYWDDsFPKRKDl4PP7r3bHye
         q8U51IErjXBOO7slXYhwAO5o6JUx7G3PiX7t8bfsJTc0+PVdq9XTuf9BYA+v0d8DNIgQ
         EDrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797298315; x=1797903115;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4+tqRszh5DR+IRKRTZTdqFWJM0DfrrNJwzYq6D4qrZw=;
        b=XNtRAsauaG0Yg/r9s5qySDs9Qr6QFs7L1+YNw7jMQ7zkOPIk0PMCQ1R00BWaIRqq1P
         Ld1QtMzBdIeCj+7SWvzZMho5dPMHEHtRjR+wbxtF7/GeYkcNP+yPBjyQimYiVK410jWu
         W0hf7m1FODjC2FxAolu9Z2i6YpNZyMng7BkRmbPH5Cz+6y0Do0SGBCnvpise0vF/V8w3
         +yC8aDaf1ZI7IE/a5rwtaSBNzoI56Jt8vJ7HV5roKA6UTMD3TtIRou5uyOcDQRwH0qDh
         6+QdgYvcKQkw79cL5+HyoYoxBxM9Ohn1GaHKP7RyWAzHdGVYFJQ6SLlkzFpAqouCusDj
         WUNQ==
X-Forwarded-Encrypted: i=1; AL+hErHeMU78EW1/RLC8HuZ2tgP24s9yP12IWHqyB8jJ6/KhL0ajkB4jzIIRHmvu/1DKyri9SUdHxwvUXiw=@vger.kernel.org
X-Gm-Message-State: AB4q+uG8W/UJ18yzy/5MvfGcg/wAjmXb1l3AJlLYolfzneaWhozTybj9
	vqhUwjI9U2rxO+9gs0kDZcq7S7JdWTov+BYAsLcloa5BY0mH4JZNJL6rAPdhwE3WQc5E0oJ84ZQ
	eGL1m7jjD6BCVLP0B/XVUePEbHph+bO8=
X-Gm-Gg: AZFdTZc0stRjeAWDlQ8VWmL/mERGwPSx6xyD5kfxgzDCkxA5JfBMvkUeyehV75VLyI4
	eZkqpbtooykuX8z43gUrPFcps+UX4WwO2CekPDYZ0TkyWZENZ/EPvcLVY7WyV34Ju94X2q4TDJd
	wPrG+et+gyTghxnuEQyODmJEly2uvWThs8ks4mJg8zv0WV49t2tAGI20H5JPZ6HTl2JhpQL9rTz
	jQdfTeGUDmEEYul86bKf9H4TBZjhpPPlMuSm+8vIl7zCc6kw3X3kwFpKqnndI6NRiwbhOHFChl3
	Wi3lDl0gIkG8VfZRwlVo9Hj4Gt4QrPl+BkxDdJ+5JzeBE9cz3VmNScATuaAk5OZyGdR70RlHVZk
	LFAFBuXM65b9tEsfIIyV1MeBt8mnnastiBJnFJg==
X-Received: by 2002:a05:6512:3095:b0:5c3:9015:772e with SMTP id
 2adb3069b0e04-5c53f0574f8mr238454e87.1.1797298315346; Mon, 14 Dec 2026
 17:31:55 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214022125.150073-1-surenb@google.com> <20261214022125.150073-2-surenb@google.com>
 <381ad59f-fe30-4889-8267-13d25af2d0fa@kernel.org>
In-Reply-To: <381ad59f-fe30-4889-8267-13d25af2d0fa@kernel.org>
From: chuanhua han <hanchuanhua802@gmail.com>
Date: Tue, 15 Dec 2026 09:31:43 +0800
X-Gm-Features: Aa3M54plAiferpeTGJtkio0UpF_LWJOZEWFjh-E--CHrI3KB3yRCWEg1JnHKtx4
Message-ID: <CAD0eUrYGm9KGx5j6wa2-phnp9TBNwrebnM7dVp8GD_i2Am-cSg@mail.gmail.com>
Subject: Re: [PATCH 1/4] mm/vma: do not drop the RCU read lock in vma_start_read()
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Suren Baghdasaryan <surenb@google.com>, akpm@linux-foundation.org, ljs@kernel.org, 
	liam@infradead.org, vbabka@kernel.org, shakeel.butt@linux.dev, 
	pfalcato@suse.de, jannh@google.com, rppt@kernel.org, mhocko@suse.com, 
	baohua@kernel.org, wangzicheng@honor.com, ast@kernel.org, song@kernel.org, 
	jolsa@kernel.org, ihor.solodrai@linux.dev, daniel@iogearbox.net, 
	andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev, 
	yonghong.song@linux.dev, emil@etsalapatis.com, brauner@kernel.org, 
	jack@suse.cz, adobriyan@gmail.com, corbet@lwn.net, skhan@linuxfoundation.org, 
	rdunlap@infradead.org, linux-mm@kvack.org, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 12:37=E2=80=AFAM David Hildenbrand (Arm)
<david@kernel.org> wrote:
>
> On 12/14/26 03:21, Suren Baghdasaryan wrote:
> > vma_start_read() must be called with the RCU read lock held, but it
> > releases that lock if it fails to lock the VMA. Callers therefore
> > have to track whether they are still inside an RCU read-side critical
> > section depending on the return value, and the two callers compensate
> > in different ways: lock_vma_under_rcu() drops the RCU lock only on
> > success, while lock_next_vma() has to re-acquire it before retrying a
> > detached VMA.
> >
> > The RCU lock was dropped on failure by commit 0b16f8bed19c ("mm: change
> > vma_start_read() to drop RCU lock on failure") because mmdrop() had to =
be
> > called outside of the RCU read-side critical section. In the current
> > code, the mm is dropped via mmdrop_async(), so this is no longer needed=
.
> >
> > Make vma_start_read() always keep the RCU read lock locked. This makes
> > the locking simpler. Simplify its users.
> >
> > No functional change intended.
> >
> > Signed-off-by: Suren Baghdasaryan <surenb@google.com>
> > ---
>
> Acked-by: David Hildenbrand (Arm) <david@kernel.org>
>
> --
> Cheers,
>
> David

LGTM.

Reviewed-by: Chuanhua Han <hanchuanhua@xiaomi.com>


--
Thanks,
Chuanhua
