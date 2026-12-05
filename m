Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796446300;
	b=EQyrvgXSV2rV5LyMQeUCQJVUfTlCOuIC6Bmd0zw869htsqqeuulyGLXMaNxp0HhyLyd+
	 itNOkQDS+17ljH0xfrHWC43kmeRAoE7Qwc9Geu3hwUATAP0bxOZEl0mTH6tRfyEgdHtec
	 o9FZSdjfS+AjkGfvakAYVoLTKrKLlZbsjf6cR82K3/CNig/DJNhQxcfUb/5HrT2A48SSQ
	 V2orY0LA3bHjyctcG9un3gv7NmdbjTVWyEiuvn8Jxpav5ojSuUBEmHEikX4vz8aGTYIDv
	 IARZM9dDzD6MBAIo/8iHdkixXyR46rDW4vwkS5zLndtAEuMSu+j4tSZaTZjv0lXQTIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796446300;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=KDw6EpmaD5Fo7sHv6q7Cf7LbcQmiQbQo0WKxYdrXZ7k=;
	b=bzeJCrdTrJn/dgL8FKe0RK5Zz4BNmmV9l0dcVr1wjnYnboKP/AgLcHtPlYjxERw+sCkj
	 2bAK5dC+Teu5aGkT238ZF3CL88Bm2WFpKBSUw/tqixuPDlmSWsy9sN8FjHFj9z5ZYvlrm
	 eyUOdt8KEN7b7vteCLiWrEOuYafa4Uvu37GoIOysbJO4zmA0mP6RC6yUSkEnXvUPeZ5Yc
	 kY1bmxZhTB1Qhr+chh5BxLye/nrod2bL2Dl9av2DhZn5bStrtFffL9G/r8LqTwn5P9ttX
	 wdW8vnEfR+o5k0rVuU5xBBPFyKPiK1l9SDaF9P4rOwww7Wim4Sr6QrlVgMpS42QpqaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=126.com;
	spf=pass smtp.mailfrom=126.com;
	dkim=pass header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=RQGptnkw;
	arc=none smtp.remote-ip=220.197.31.6
Received: from m16.mail.126.com (m16.mail.126.com [220.197.31.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8EF4606A32D
	for <linux-doc@vger.kernel.org>; Sat,  5 Dec 2026 04:51:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8EF4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=126.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=126.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=RQGptnkw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version:
	Content-Type; bh=KDw6EpmaD5Fo7sHv6q7Cf7LbcQmiQbQo0WKxYdrXZ7k=;
	b=RQGptnkwjOaw/g/GuRoE1ks0obUxdorJnOoiZFW9y025PC+eiYBeBJPVItOPnw
	8XdXu+k1/+TQFPoxBj+KyHWJKi9aW8PuuP2/MmDS6zqfHC197LhXCX8UfnW53k3L
	lNbD8iTD+hoAPxoYBq4UkimZ02UpDmePB/xcT3nBHLxeM=
Received: from peter-desktop.. (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PikvCgC3D+1BmBNrUVwSEw--.8802S2;
	Sat, 05 Dec 2026 12:51:13 +0800 (CST)
From: YikunWei <YikunWei@126.com>
To: alexs@kernel.org
Cc: si.yanteng@linux.dev,
	dzm91@hust.edu.cn,
	wy@wyuan.org,
	linux-doc@vger.kernel.org,
	Yikun Wei <YikunWei@126.com>
Subject: Re: [PATCH v3 4/4] docs/zh_CN: Add botching-up-ioctls translation
Date: Sat,  5 Dec 2026 12:51:07 +0800
Message-ID: <20261205045110.6597-1-YikunWei@126.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130103148.3774-5-YikunWei@126.com>
References: <20261130103148.3774-5-YikunWei@126.com>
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
X-CM-TRANSID:PikvCgC3D+1BmBNrUVwSEw--.8802S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7Jry8Zw4DXr1rur45Zr1kXwb_yoWDCrbE93
	48ta4fAw1UXFs8t3WYyF4Y9rs3Cayjya4UXFyUXry7Z348XasxWr4vy3sFqFs3tayqgF9I
	kr93WFWxC34vgjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7xRKzVbJUUUUU==
X-CM-SenderInfo: p1ln30xzhlqiyswou0bp/xtbBlAHV12sTmEFQrAAA3K

From: Yikun Wei <YikunWei@126.com>

Hi Alex,

Thanks for taking a look. Both points are addressed in v4, which I have
prepared locally and will send shortly.

On "we don't need this anymore": I took it to mean the custom ".. _cn_*:"
anchor label, since it is not referenced anywhere and recent translations
(e.g. applying-patches.rst) no longer carry one. I have removed all three
of those labels. I kept the ":翻译:" header block, as that is still what
how-to.rst asks for; please let me know if you meant that instead.

On the RST title markers: you were right, this was my mistake. When I
shortened the underlined titles in v3 I forgot to shorten the matching
overline, leaving 69/34, 35/22 and 33/22 for the document titles. In v4
both lines are set to the title's display width. I also rechecked every
heading in all four documents, as you asked; no overline/underline pair
is mismatched or too short now.

If anything else looks off, please tell me and I can fold it into v4
before sending.

Thanks again.

Best regards,
Yikun Wei

