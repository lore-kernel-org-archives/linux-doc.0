Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.203
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796993096;
	b=pLuW7fbUKc6Tq59md9262pIkCb2SuC/XGGKQVtxnwhSxeX7uzsSskdCg70U3QFxtN/uu
	 oY8zymU3+rnHJ+ZjMy/vvIRi7t2ID4mDLABs4vCApjYacNG23+eEnyEkJwDwKQhJ8CTQN
	 dPp2c91f/zS/sSySudjMP7HN7Kg9/IzVuhOLtx3CNiZ3bRGnYTZzn95x6SpAXc38qXJxh
	 cS1Q3Y0GENwEks4B5gL43YGGUPnWdscvmd/lefj0Besug1wMcAP6p4OX6bgHbjmVZPHPh
	 LmDH0z6MBjhQ1Z7r8sDOiD3YtX71YTQ0greaf2wBp/P9H8aYgDcV7lAIKs/hEl1q4aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796993096;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=zKYo9pcM0ab2JlQq1nfOHu0zRIk3+YwxOdksV72V+18=;
	b=khNTEvm7Y2+9sekVAY44IVBshyEay8LFGCTHKnp3sDHOJywK9WfnFjmz7tpO88zWT6KJ
	 /DKOtE8wwuXCp0t7mZs4aJmZ7dlL54nqrWLmd6jXyk73OSh28GlBjKvWm3oMOjCmIo6L4
	 h0r35LBSmP9qdziup0Hs/wsZa8Sbv7eQdvszMuRDgdTG32KZRRtA6AQFnN3C8/qOpMbnD
	 nBEx0P/CVOLyOL/h5SL8QD/K/BNCYG1vtaB2XUJes8c8SwpeoOgDD7M2ujXHbIHmpViRl
	 2s7sL1lIn5FhAU2PZfqdupJqp9R3KTKv5O3vphVHipB3MkvwJlM626UPZmtxcfk17fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c6klSrev;
	arc=none smtp.remote-ip=74.125.227.203
Received: from mail-pi2-f11.google.com (mail-pi2-f11.google.com [74.125.227.203])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE5D8606A31A
	for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 12:44:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE5D8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c6klSrev
Received: by mail-pi2-f11.google.com with SMTP id 41be03b00d2f7-ce17beaecd3so315424a12.1
        for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 04:44:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796993095; x=1797597895; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zKYo9pcM0ab2JlQq1nfOHu0zRIk3+YwxOdksV72V+18=;
        b=c6klSrevqSnSMnzRuXSzekET8qq7LFRd2W2iSJewu9RvGLevyW0Mid1PhjrlOOSNk/
         dNhejLKlAK4BQbJaog9Q4wKleZtlgqw/hbfuU+6J85VFJboOi2keoIirsLgQAMoGL44C
         V0FTcnRCjDKGN533riLTRsqParcdpaiAJTp+RzFEqFuy/XK9k2MjU+m3OPln6CcHA4Sy
         yJ106VKUnN+t5hOxTTZ5yrcyiQIwRHX7b+zqo+jfbK+aPzfyGSKd/a/eENdwYkDp+2i9
         BCuZrh1Xp1Z0Z6m3+//PwsMqudIGbiOqx/HYd8bDeN/FNke4856KHzCQJA+LU9hP4Orc
         kucA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796993095; x=1797597895;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zKYo9pcM0ab2JlQq1nfOHu0zRIk3+YwxOdksV72V+18=;
        b=dSjBuel1QnDMkshgq0NAn+lw9t5qGOrLMpoi+rPMfPb7wox4PGLWW7Ot+YuMoV0goy
         RNMKgWqGqZ1A3EWmHQK6FlaPSUYhon7m1zWlgZU/PBehCxanyYsWrt8iMjnsag4av4lf
         IouUKH9mog/r5As6wzhN3j28uWak4vI8P0NHrL9muRVS0RjES7f5ctTzoiLYuYpVUje3
         IyqtMhGnp+qj4X7uKroCVOIFe4bGFLiCXejSXRkdV2zqc25eMIRVlZE9xGrTrXIiv1XX
         ISPjAT3UYC1/66GB9HgndT7ZILBkbJHzp3zf/I+VPkYS2WL8iREo8YsboHJN/BWzJSDe
         CaKw==
X-Forwarded-Encrypted: i=1; AL+hErFqp5tXDCjOyA6ZIFRCZ3We968SHfq6VOJdWNxST5CQ6aBcM67DlIXUPohlHlo4uxjtWzJzQfOQUgs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHfV4dOV7yFu64jH6huYaj0MdHiKlFOz1sOjWkLgsP+rLRpswLj
	RskPwt3eINzgcI/hWOUbB58qPXNPm4RkKmJS7dlh2qrmr3DLa3HHZxuy
X-Gm-Gg: AZFdTZdp+vcw0/b3G1GeXJdNEJGfu4UNRnm2fWwOTYPRHDfEpfst467NIYIXFTgdNKW
	c6WPfjv/HXaTMbM1zl934DsTb8ILBud0aaVV7dBVEn7rbYVJ6+ONDvSCobkP6JNly+TwEfPb3KB
	xyAbFu8XDFb1VQyXPshpsv+V24qyXkvE8k4Q7wPV+7GH/3otDwudyPoC1k6D5xGUQE/cOKwlUcz
	hKM2QzIdz2qod+AioZwjBzaEPZ3TC2JM6XVtjjAH/lmtHcR8nNMm+sI/Tk/hQv7sMiMxQbRH3q+
	OkUtTWNBLkkxx81FwF9cO7hjuSA5DxActgtB1kM+l6B2LIdJ8cl1mIog5M4Tgk6VPM7rwRbZeYB
	t7LyWr1DX81HmGzxp6M41HYrasiamRDD2+DxiALUNBszO/kdl+qnqpdgKuCgD2TFK4Y1e1geg8P
	u8FL/PXkrfpp9C+gHzbMCNlEr86zQrk/OJx6tvFDyn6v/RcvPoBNFApHfkId3LzAqgQsXevvO+e
	OP2qGg/ksnvlxFqqR8AlK02AjK/o9FU40cGl3Ep5sJ8aVTCNeJf+lH3UOuNtTDZAfZz4v4TWlp2
	dktPa2RPt8hMs8Wwlli4ilFEtgk7I7NTERsICab5hv8AveC2ykk2hJ4OP89mLHQ=
X-Received: by 2002:a05:6a00:244d:b0:8e0:5b4b:309c with SMTP id d2e1a72fcca58-8e7c8193599mr2911376b3a.44.1796993094932;
        Fri, 11 Dec 2026 04:44:54 -0800 (PST)
Received: from nixos ([2409:8a28:ae4:7f20:beff:ed7c:4321:bbcf])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f2841de2sm1703938b3a.50.2026.12.11.04.44.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 04:44:54 -0800 (PST)
From: Zixin Wang <w1355457260@gmail.com>
To: Alex Shi <alexs@kernel.org>,
	Yanteng Si <si.yanteng@linux.dev>
Cc: Dongliang Mu <dzm91@hust.edu.cn>,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Zixin Wang <w1355457260@gmail.com>
Subject: Re: [PATCH v3] docs/zh_CN: Add core-api/irq managed_irq Chinese translation
Date: Fri, 11 Dec 2026 12:44:39 +0000
Message-ID: <20261211124439.3004704-1-w1355457260@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261128091723.983803-1-w1355457260@gmail.com>
References: <20261120160539.103773-1-w1355457260@gmail.com> <20261128091723.983803-1-w1355457260@gmail.com>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Alex and Yanteng,

A friendly ping on this v3.  It has Dongliang's Reviewed-by and is
listed in the Dec 2026 #01 What's cooking summary.  Is there anything
else you would like changed, or should I expect it to be queued for
docs-next?

Thanks,
Zixin
