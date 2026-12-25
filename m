Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798209976;
	b=vwG7HJVIpg10Uz4tOvqcI8oe2pb/VPPtG8iVKKDIrPBHsRVSc5H4GBy33WnWACWgsNFD
	 OL4tJq8DFHQGJ7cDz4MKftFHY/G9fYpnGKEuCEXJg1jjOopB0ceE7wF9d80b+01XPXJKu
	 +8YPHwJQp+6hO647iTSx8rfcbfUJQq/5RQq1Q2FmdQ7fEuiE9AS8aiFruJWBcjLKCG0U5
	 AXjF3jyYZAWPjFCCRuJuGcEQr6ddzs1FzEwn2Fop3tAdST8lIcUUl9pAXqUw7tAg0mi0P
	 AP4hjfyUaszybh9RBJUC9ZwlTA7M+WQJWivjIcOQ7lYITnMl4YRwkVXR+Cfs3NQFFmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798209976;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vnpzekKzgGGqznhb4yd4gBSXZDHUsVm1PLf7R41BOTk=;
	b=sEBNj0YyS243YhIi2gzLP6kGr8k26pc7VbntfbnbhVx4bK0p673IhshTyjNgyf78jsJw
	 YTEDYrXpxngBO/MYCameFnwcRAiQYhBu5a6cVKD5vnbZ5JM9U6E2QfSkGNKKLVzN9ojEf
	 WkGDWO31HbKg1fezIuGZu23wUcMQ7AgmhEWbCtzH5oM/cYbWpm+vL0sIMS4rJxteLN56d
	 05TGz7h5IAflr0/y+Ob7pvUj5OT1irMWkHxQgVqBY71utA3JCCHzBit9C+s0QG8pa4b2X
	 5WfBQoqAD6lbKTvIVzSiAqQiHhbylZyJnC5PQwDELydONrnma/YW2xepu1aPUrIxUVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sebastiandrazsky.com;
	spf=pass smtp.mailfrom=sebastiandrazsky.com;
	dkim=pass header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=ySC7agBX;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 261CD606A31F
	for <linux-doc@vger.kernel.org>; Fri, 25 Dec 2026 14:46:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 261CD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=ySC7agBX
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so33567345e9.2
        for <linux-doc@vger.kernel.org>; Fri, 25 Dec 2026 06:46:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sebastiandrazsky.com; s=google; t=1798209974; x=1798814774; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vnpzekKzgGGqznhb4yd4gBSXZDHUsVm1PLf7R41BOTk=;
        b=ySC7agBXt1IzOhQ82viIP1Ee1HhbAsUeAq65CaCKGl0LjUYz6MjeybrHHQijEcXkVG
         bRJZhsFosjHw/b55g3tdablst3Gy8aSKBmhtBxVoC2eimBOt6XZ7s2JIa0UKUI3vSxO1
         QwZw7sW+8aowS9/gBfEZ8KQPm2j7g7pHjk7deGpITTP6ijjGOCHXZ2ny1Ni/lkMmbjYe
         jfIA95hJBAYqDpAM1/ODtBkqG/rCaJcxTCcjw/S/OIKesqJbf/Aod7sGpx2dpisz86pt
         /jogjrhf2duOIXZ2GQvL/eoeeWSBSoi3bYfeZ/qaFfmqgxwhFxrwk2UwgJCxosVXhtXO
         t9fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798209974; x=1798814774;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vnpzekKzgGGqznhb4yd4gBSXZDHUsVm1PLf7R41BOTk=;
        b=wVmH0MNd1tC3iL7hPMkGKfbeXSi561mOxSljQ9B/ZPfwsd+W3D8C5ZUHAzHzVzpPCc
         aETUq9JCSonHRbt9QOYfwHAK7I/nSRzZMKGMs0oMvn89KLLleDsVfK2DqbBFsqR2IacC
         qW4VSciSbop0QF9BtkJGOG0cexUeM8yogQ+YeZ+XWevqHPxI5SnozgqWphU8X6GF1722
         lBXiONRcGSUsB0CgcexltDGQsCHHZmOl/yWngOI31FW0pdmBUkM7YEoOG0nCVnWztCEs
         4AhLQxKWMjEpu/ojFGp+Cs7PIjZ3m82r8bhWOkiIhFQC03n20PNchGzrnauRm+PXZupm
         7ovA==
X-Forwarded-Encrypted: i=1; AL+hErE6ulWOfg7066zL/ea1Dtm8SttZ6fcR5y++b16E1gQK6jRLe2VLmfyE+Me0kJLo0gyBoGfbSzSVD+A=@vger.kernel.org
X-Gm-Message-State: AB4q+uEQF9gwRrWcyJkR8txj5hX4hHsxRwYAXwdl0gB/BTplyncVO/3H
	C9jwcIILerTtyQ5mDOjJhOv4vh49lkclxCu/pMOX1zantp0SSBpzvxGL+ylbwGQrYfJn
X-Gm-Gg: AZFdTZdKi5Iubw/JrZIgHvmqJNtWPBO95HV+4o3NSH8s8nXPDyajBxh8zat7vRQudSx
	Jce6Are3yplw5DCyanFHNSPdBLGnGbcS1JXZG5m3A7Ya25TrMJLo7aUk0wwUhbyue9wkW8/7H7Q
	26ZTcWjZPvob6T44uBsx16mfHN/ota62xyY1dDaOxE/ORomaxZc5w6NQFzCMXjvvM2xy1uH8oxz
	QBr6Fcx4rpRO0U/kK0gyEHnKA+GabKKxAlE3MgmaYEk4DhYZ/eozYwBX3ry/SJyJEErLcRvaGu1
	RhIPc/SIZqPg/b/dKxsiEBeCTx/ravzZ0ndQ33ad82oIKRqZm3VTCg1158rHUO50I0NO9KRMQ2N
	ucSSvjOiy/xI8SC1FdkG3red5TG2PAhPTIhTJq70spAbR1/knCNqxr9YqtR0qONjtboP6kji0G8
	DTvIl6SboeRudanIhWJpW8s+Ymq/La8/itvgoOeKUlJfcJcY3NoBS72OMr43RyFu/PCwN2W7+wF
	Zvyd9ZP00jPK/Kxqbgg/qiQKv1iY/eBV1aSmdSVc91K2SLRK9rkcbo8NCd03oCJBRpayRcpyofF
	/7x/hdSK7ShVrdpf6h9MXJEhG6UMD2UvGdXOO98IAckBlbOHRfeIMbtMzaUqJVwBAnS0XvXGDK1
	NfPdklhC4SPkoCNobY9zHL0ys23PY1QHd2v+qkdx9txhWJfLJgr6EUsnBPHKXLw2AngzkSh/tND
	GCz+tjjtZrre0ZvMv/JNT2CGeIengkBWevIB9lXqGDXd8oQbuxOlpeC9HvyA==
X-Received: by 2002:a05:600d:82c5:b0:4bd:b7be:f2d7 with SMTP id 5b1f17b1804b1-4bdcf8dc9a2mr192984795e9.32.1798209974482;
        Fri, 25 Dec 2026 06:46:14 -0800 (PST)
Received: from localhost.localdomain (h082218055176.host.wavenet.at. [82.218.55.176])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f135d086desm21393788f8f.32.2026.12.25.06.46.12
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 06:46:13 -0800 (PST)
From: Sebastian Drazsky <sebastian@sebastiandrazsky.com>
To: bot+bpf-ci@kernel.org
Cc: bpf@vger.kernel.org,
	ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	martin.lau@kernel.org,
	mason@kernel.org,
	linux-doc@vger.kernel.org
Subject: Re: [PATCH bpf-next 15/15] bpf, docs: Describe the length of the packet in the equations
Date: Fri, 25 Dec 2026 15:46:11 +0100
Message-ID: <20261225144611.26759-1-sebastian@sebastiandrazsky.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <34c10510a015be63e61da18e7a25e8a29b34c99e5d8100d83ccfa0fa859dd64d@mail.kernel.org>
References: <20261225130949.55536-1-sebastian@sebastiandrazsky.com> <20261225130949.55536-16-sebastian@sebastiandrazsky.com> <34c10510a015be63e61da18e7a25e8a29b34c99e5d8100d83ccfa0fa859dd64d@mail.kernel.org>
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

On Fri, 25 Dec 2026, bot+bpf-ci@kernel.org wrote:
> Could the sentence be limited to what the code limits, for example "Without
> CAP_PERFMON the equations do not bound the offset of a pointer or prove a
> packet access"?

Yes, the sentence was wrong for the size of a call. A test with CAP_BPF
only agrees with your reading of the code: the size is proven by the
equations, the offset is not. v2 says:

	Without ``CAP_PERFMON`` the equations bound the size of a call, but
	not the offset of a pointer, and they prove no access to a packet:
	the CPU can go on behind a jump that it guessed wrong.

So I did not add a check to size_at_max_offset(). bpf-next already uses the
equations for the size of a call without CAP_PERFMON, and the table of
capabilities says the same.
