Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796786531;
	b=ykWXwMRjvwg1Jtf3C/M51KSvjHI9Zd5Ky74KNQKC9/sEBs80CQBCD3PiUgOp6YM5AJ3+
	 P0lZKjAucU5zWqJiA4d+levAMXIuYB16MBDmzrZJ270g4JlLCt+lLyW0NQBag6kIS3EWg
	 b7VP0wyRi97Kp+zctJVDxnAv4QzTlkAqOTHhJERsrJF5IGh8AHwFga3F83H9Je1qaaBWj
	 4UHJy9mKC+L1Iq8vvGVPg06lYDkppk165gGkLMEhupOlkknM1J+1sCHy/VwqqNEhv47nb
	 nQkix35U7BiNoTLRZ/8EgiwNK/6Yy+jQHB6l+D5NP2OCtHEp7i66i65UGLY3BZN1UNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796786531;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=GDLyWkm5q0CQ2IZL/6MBZwP3NDHipMg5qGE30Bbjqxg=;
	b=f6W2/uHtgPWdkIHJkvjI3FTMW243kEMpZs9zGbL9zLblS/uMTim0uUT/nmJXNrnYowcq
	 1/lg2HUgNrLnp1TTwTmEXnePqN7V3A3fnD68mLu7KswQE8KX88+EmaDxUQ11RvzkGRBn1
	 q7mDT3m/yxmkfxoCFK6A8wfr9VJFxutjm0nNZtna2eKGq9lv+V0eesHvck9clB2Ta1KY0
	 xx8Hr6FyhzyRrPIg4O/1V8Z8awYxNyo1ZVURWnUtxJwoTHQWt15q3sBOrDiwQKdFzjIfa
	 agiV8pMzaCeShMO4INmqMSbGsaxO+hAs1XlKn4i5FeMiM0d3OVOPzfo2SIu8okGibIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=GYS7Tf8c;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53B97606A686
	for <linux-doc@vger.kernel.org>; Wed,  9 Dec 2026 03:22:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53B97606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=GYS7Tf8c
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38190551625so738942eec.1
        for <linux-doc@vger.kernel.org>; Tue, 08 Dec 2026 19:22:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796786530; x=1797391330; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GDLyWkm5q0CQ2IZL/6MBZwP3NDHipMg5qGE30Bbjqxg=;
        b=GYS7Tf8cK8/eINTXBgzkUZJ7erQmWWK44O2VTzyApXQ8ThY30DFRqJuNEfHeSu9aAM
         QsFtw97abUrft+67wyKSWHcQlckSGGXgwLPGihcTzoqVgHg+/WBnZgTcCrHBa5C9aKSb
         uu/uHEyl0tKL5XWYf1GewHsGyDI7PFqkBTgmfuoRZ13bMVPaD5iwgSmtaf7r5++5qca5
         MxpK6mKBjK8FUc+4kt5AlMp4pVUBs7cl5gno3NobDXf0zewh/oh7jEaj5RfnVTEFPUPx
         RH6Lclt6LI9BHNfanWtyq+dC2mb/4krTr/1qydlnuuCE7cphvmmwwpE5N1ZjwBAqwLtM
         yG5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796786530; x=1797391330;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GDLyWkm5q0CQ2IZL/6MBZwP3NDHipMg5qGE30Bbjqxg=;
        b=jmcI+P+nbFPtBlUnXzGHi4oEbqCVvtILOozIZbz/KEtyjzrtoHAzd2pp/+cgJgo8bd
         ChchrGhjYB42oWCtBHp3GXEi32CTJnyEnRal9mo9BVTCfb57SN/Y0LnUwRpBWaBlRBb0
         VtXtZwpyguvQr4vUxX7JpXNGJcPml9RSNpM89m9HO3tFwMM4eO8COfdTOwLl9YXX8gEP
         ZVUKYgYolxsetA04g+twwZ6/7CioMKtmerW/cRvmXzn8bziKK3SEyoKbPxbnAVVGpS5k
         hezPt0kjPk9A10ppiZ3Keibn4aqSUJFfdDtUdAmyaMKw9H7+Y/5L/H2M4DRsQhbL52/z
         bP/A==
X-Forwarded-Encrypted: i=1; AL+hErFnNn9Zq7phPBPIItd2nLI/DOf0P5cBlQ1vukKUDDcDVxIiQ0E2YDXlJo7IisMH5JhtC6n/5dj8FWA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEiGZcioZeQ3TYAMVlWazhvVeaIoJyJlz/IX36ZMvrQ0jv3HTf4
	B95XuidwgxJd1AaDNBBmy6ryyYoln51spOmZQPl2WHFAPQrCPUmrYB9bi+q1wLeBCpw=
X-Gm-Gg: AZFdTZfwLrpFdM3sW4+GiMAtjXUaVI7/Zm6aMiyVXNazEPscU/rL7iHy671uvsEGEwm
	9IkjaP2xTBHhoj9/LMWr2SBrjK7Ueq193YG21U4KgyhJM0nT513IbhrJo7YzwAvc5zv+TwLYu6V
	wmBcTwNZ+234mLF2g9VGdiWNEUPXdJ9Z53bKbpnPNBCv9AAVkEyeLgyU+i/0IQQ5jC0PgIttkZM
	QvGRoMNWxoQrdn+gI6ZXFJ2Fn+o8C2My12cFhdDrPCIx8o+rVu8WCeCTwKpIr/S9px5GAvonwIS
	J1orX35zpuytUIy9JsedOyjx/Tk8lOcs4v53EuO3WMpk6J2mtD0sYynjCCpmvTpdGUwukry0HTY
	P7bW8NWlV7MWtDSUanR6t0eQRqblaBZWSkrwH6hn+ZpSsW58KJtKhqkWL7/0oZI5quN/fzJQIsp
	E4j7KRJNKTSqGHrYxO1tpi9e9VPnJsAS3FQkZAWTbv0AgKE2mhoShEg6Xti8p/I3Zs9sp4/GPG5
	qH43PEZA3RYfGgKPeCwkh3y9KqzDe++mUpibhBf+aGTCxpl6unStHdoH54kDBb68Vy0hF+V9BBu
	fWIJUXGLVNzfvncDNc9+L9XPo/tzJgPBnC8QVRE4WYs2r6KJ6EJ1B7MS65YEuUfoFV5yHfzY0yP
	CCQnf+6GT1VqHqpHJByDND2MJG1O9d3xl8QvMdN6jR9N2KcQ/yl/fQWtutGpXYINwJm0tZQ==
X-Received: by 2002:a05:7300:ce85:b0:387:4409:ae3 with SMTP id 5a478bee46e88-389bc6054aamr1065153eec.39.1796786530510;
        Tue, 08 Dec 2026 19:22:10 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becacae2sm6626247eec.3.2026.12.08.19.22.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 19:22:09 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Hungyu Lin <dennylin0707@gmail.com>
Cc: tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, 
 josef@toxicpanda.com, bvanassche@acm.org, cuitao@kylinos.cn, corbet@lwn.net, 
 skhan@linuxfoundation.org, rdunlap@infradead.org, cgroups@vger.kernel.org, 
 linux-block@vger.kernel.org, linux-doc@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261120153939.81178-1-dennylin0707@gmail.com>
References: <20261120153939.81178-1-dennylin0707@gmail.com>
Subject: Re: [PATCH v3] blk-ioprio: check capabilities before promoting a
 cgroup to RT
Message-Id: <179678652865.15559.13968532848838888069.b4-ty@b4>
Date: Tue, 08 Dec 2026 20:22:08 -0700
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2


On Fri, 20 Nov 2026 15:39:39 +0000, Hungyu Lin wrote:
> ioprio_set() and the per-request I/O priority of aio and io_uring only
> hand out IOPRIO_CLASS_RT to tasks that have CAP_SYS_ADMIN or
> CAP_SYS_NICE. The io.prio.class cgroup attribute has no such check.
> Writing "promote-to-rt", or its alias "none-to-rt", to it changes the
> requests of the cgroup to the RT class.
> 
> The attribute exists in every cgroup that has the io controller enabled
> and it is not hierarchical. A user that got a cgroup delegated owns the
> files of the child cgroups it creates there, so it can create a child
> cgroup, move into it and write "promote-to-rt" to its io.prio.class.
> Its requests are then issued with IOPRIO_CLASS_RT although ioprio_set()
> fails with -EPERM for the same task, and mq-deadline dispatches them
> before the best-effort requests of everybody else.
> 
> [...]

Applied, thanks!

[1/1] blk-ioprio: check capabilities before promoting a cgroup to RT
      commit: 141669fbd4f6ae7f6923c31e621d77ad5a3c760b

Best regards,
-- 
Jens Axboe



