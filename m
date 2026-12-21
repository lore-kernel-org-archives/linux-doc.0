Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.191
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797838951;
	b=ju50kEqyKt8S9GGqivWz4nXl/5hE87Jqa7IG48AFJh8RyDvvZ5rm3pyf1v3s9qKt/oA4
	 diFQgwSWh2rb5CLGGREd26NPzaO9QMXiGMYfRUJuTdL1Ai07j8fSOwBdXgfkixj8P35+2
	 PL9QXqfljWyakLA9/gFHDKdDXgvAyzpqEzntvsAm7k8sxb1Wyf3YP6GsmGmJIbj4ACOHc
	 4WDnpCiyf7xk2ejzWUClOmPIMSfbZcwDwZwASoCtKib73r9XegsFrVi8ydCo3MwMaylEq
	 oJJie7MhKGOmaqJw3twL/bR1p4ds88HzCIIVkyb8SJq2FI2DJQ0g2Jx35RyPDT270jQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797838951;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Fyj/4bGouLXSkXz+sTirvXu7ZoCzTJoW3nOuAaI0Sp8=;
	b=W5m+HXmqR/hvl4KqWaIIpFravCY/r2R3yZ1tjaDCL60fi+Z27klriRDguuywaWxjKRLh
	 Is3nfBMV2/2dawV/SCNdearCxose/fDaTpkaiTDzm23l+O/Py/Oz5uFaI34/P4lv9mQPy
	 /EjeTZerLMFFpT72Q1f3kYVzP9HkkbGIQWb4pFvFQ9QcNZxSWwv9D9wdnUZDGG2HUqyk/
	 NXqIKMvDu24hvXuA39ySHunlZ33up3Bs1ANa9ptWSxgAXDHOGVxAqImCNUDRmv1PS7L6p
	 fjnyagxXB42cLXQEOpaSWYYYXC0ltW1Jg1rPQaoTnoxtp8GGWBSWN7XMWJU9TnaQx3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=U7m8k1u6;
	arc=none smtp.remote-ip=203.205.221.191
Received: from out203-205-221-191.mail.qq.com (out203-205-221-191.mail.qq.com [203.205.221.191])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F1E3606A31A
	for <linux-doc@vger.kernel.org>; Mon, 21 Dec 2026 07:42:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F1E3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=U7m8k1u6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797838947; bh=Fyj/4bGouLXSkXz+sTirvXu7ZoCzTJoW3nOuAaI0Sp8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=U7m8k1u6n76lOp1J4RJ/cJxfhPZmZENGIbqpBwN8fYmb9urvnUcMWAXRqeMBlI7lF
	 3lJXuF/C3YByDvcc5ES0W9KWTelvK3c/6zYOVmPO63CskZIPNm0TRWDTMaK6GDHS6A
	 S9dpRSDT+iNJvWvQn80V1pJjQ3BKeJlipnVl7QWo=
Received: from DESKTOP-FHCFD8R.localdomain ([61.185.212.140])
	by newxmesmtplogicsvrszc43-0.qq.com (NewEsmtp) with SMTP
	id A8C886C5; Mon, 21 Dec 2026 15:42:12 +0800
X-QQ-mid: xmsmtpt1797838932t0qyhji02
Message-ID: <tencent_2706883B82F40D5C91BB3F261A8E6C339606@qq.com>
X-QQ-XMAILINFO: OCPaXsGDlF8+EqnABlifPHWh/FKS6GjDZ233VWluaOCk7COv1/OMd/NyuutkDF
	 5ukZlKUxiYOi/oWDIEQRlEtXzzHeMXEIA2ygbeXAvTmXM6F2J5aX2TzG2ndKpztEMg4fLkZo/Bxa
	 KuE1vi4hj6Vw+mRp67fv8tyuelc9QqGyDEwKrW15AUIVo1Vk/q2lUJInkSR4M5rP0saUB+oM6S6y
	 zwkGT4OoPBtg57ACU1qYs+TK9fPkUMb3mEkZDftCbGd2goWqdn32pSmW6u4KLL7odF2UVReE3D6Q
	 7zvmrEMRbE0v8jfILQlXspNQPWp48Ux16l/f+Kw1z0+MRPA3FQrct72KLsrf8no7f+Fjgi77cl9t
	 YQkjPzrQRnybcbjgQuhUUf9zZwaRazeU5odJIygL3KgbSpjuHNY48iZUTzjh0McqQ2bLkGoIHIr3
	 yUAsqlM9u0BPytPVCbl7afQSb6+tcEm4HZnYCUpiiUZ3gbaF+VF67pRhxiwpHe50JPExg2nh9NZN
	 OoOGtHQmfQnl122pqu/36oHcNeiz0wjN8RX06z7t5BXc9sE/vrJTlh9nZ3LHH5x0VtH1NP/8l/S2
	 rykV2sPUR7zi3cg4HkaFWlmJ7t2ZoUa7pYpJzDXgOD0rYnndaniwdjx8nf//F28QZFeI9zK3G48i
	 /aaNjRIxVhl3OwNKrtCJSCesaX14TPmDId4FyXG0E+AsLj3+8cuYSkZIjzIqeYk73MuAK+GyLiL3
	 elcLL0MCbi6D4vi3e+WpsyxbK213AmQoOntBj6TmWa01cXnuG+9nr2doJxzeXYQT1bJObfbly1Rx
	 mNFhUmvsDmg+sRrhV71PxIjGMiQKuoL5oZh2yXkSMC4A2hGeWngZrDVKK9Gs6LUd8shiot78w7ji
	 qDrzgkrqryI4SF7dEkfQ3oOJzcypcdw2RwgCgomOKz58TnqOwhpZsJFqZjjH+wWet149S1UCJyHG
	 0OskFhr5bDWrA21ceD6er19V4jEEDc0yoaVUjxhya6+LyypRM3IEjDWqX6S3E/TyNFQMhv9wSsCn
	 e2NxZ6CsxA3+g3FgSqIbDmycjDE0cw+JJit+oLArtVa6hB1Z3cVhYAmBRaAgB6NVSKZABzoe3wi+
	 s7w/xN
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
From: Yi Dongquan <1050663363@qq.com>
To: linux-doc@vger.kernel.org
Cc: alexs@kernel.org,
	si.yanteng@linux.dev,
	dzm91@hust.edu.cn,
	corbet@lwn.net,
	chao.liu@processmission.com,
	Yi Dongquan <1050663363@qq.com>
Subject: Re: [PATCH 0/4] docs/zh_CN: translate key management documentation
Date: Mon, 21 Dec 2026 15:42:03 +0800
X-OQ-MSGID: <20261221074203.200315-1-1050663363@qq.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <tencent_04A8CD331A1AEE04D231705EEE3B98D03808@qq.com>
References: <tencent_04A8CD331A1AEE04D231705EEE3B98D03808@qq.com>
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

Hi all,

My email provider rewrote the outgoing Message-ID headers without
updating the In-Reply-To references. As a result, the four patches
were archived separately from the cover letter.

Here are the archived patches, in order:

1. eCryptfs encrypted keys translation
https://lore.kernel.org/all/tencent_03380ECD711A49EED3D2DC705BEE41986008@qq.com/

2. Keys core documentation
https://lore.kernel.org/all/tencent_4A26E904384D77214C641CBB666A0D41F707@qq.com/

3. Key request documentation
https://lore.kernel.org/all/tencent_172CEE05D237708CEEA098193831CDE31A08@qq.com/

4. Trusted and encrypted keys documentation
https://lore.kernel.org/all/tencent_173EF724E96BB83DF74C4C099C80E6738D07@qq.com/

Sorry for the threading issue, and thank you for your review.

Yi Dongquan

