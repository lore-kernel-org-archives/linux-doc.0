Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.233
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797838212;
	b=etaQMjZ3HRoPdHPgCqXeeLIcKWGuZS5M6vhCwR7mB/wU/EltqkLsFpTVrdqralZPfbha
	 YyXrt1nvXnqsaEiLgy9CE6vyeCo6A5geaez9KEdCuhPkFG0CEwUhyn0m/XuMUahsCb1V1
	 6khPIZUrkYudoCBcnR5fYC7j40RBLVu5rNsy6hNDNkS15lxgGyXd9uONXvy9JvFH4gmE+
	 e4tMFiBPTeihLmPNsHHQYIb842TO6lzupLhCBWH8VEYVk0jTy4vMmTfZMKUGbqSd3fi6p
	 +tyiXZyyveqSxsoJsXV3GVwJJZfx55M1pWa1IGVJfWj/CDEcMDYe/XwuCnqtjGYveeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797838212;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=h04VK55yfCC38JVpOoopTm2bf7rUyJ2N//tsWaRHMvc=;
	b=MONQ0B5cbNDmHsqGddKCVKfQiarJbCWs2HzlNTDLEw8+LJQt6+KwOvrlFIq+euuE1WAl
	 ykyyPMSbRrGIKqABEd1UVvGFimC+iqZPWBj/NHEI76uutBmHXrByC/knahx77zZw3Zf7Y
	 DGTNHt9RJb6k68Wrg09XQUpnulwWukdAVPBJg3LBZG2ei397NfS3kPaGPeMXVgcll8tCJ
	 7LT/21EyhKDWpCYLldAP6qxVRFLqV6rEd8uzYSVJjv13frMYot9MZw3UiG+Z+FHoT6ME/
	 8wjlFnk6pBNDw3Gw5FdjibJusan33rWyM4bDG6yIbCLp/xjS7o6ynH1/HxY+xkEw8PA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=s1sboCXp;
	arc=none smtp.remote-ip=203.205.221.233
Received: from out203-205-221-233.mail.qq.com (out203-205-221-233.mail.qq.com [203.205.221.233])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53028606A31A
	for <linux-doc@vger.kernel.org>; Mon, 21 Dec 2026 07:30:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53028606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=s1sboCXp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797838208; bh=h04VK55yfCC38JVpOoopTm2bf7rUyJ2N//tsWaRHMvc=;
	h=From:To:Cc:Subject:Date;
	b=s1sboCXpqYr+GHyoDsoGhBlQitpwjcMmXi+O6Hu+yAeqhdiCKwsz18x+chXw5s29a
	 dDgeSbh5WlrASYYrH756Th4ZBqqAsMnigX+4I401bQrX5Yaf5/NEbhVe7My+NV6lS5
	 pidL6m92NmAThKXFNjvVfX5xQd/OybjabEDrR+no=
Received: from DESKTOP-FHCFD8R.localdomain ([61.185.212.140])
	by newxmesmtplogicsvrsza73-0.qq.com (NewEsmtp) with SMTP
	id 7760021A; Mon, 21 Dec 2026 15:29:54 +0800
X-QQ-mid: xmsmtpt1797838194t9rsprm3e
Message-ID: <tencent_04A8CD331A1AEE04D231705EEE3B98D03808@qq.com>
X-QQ-XMAILINFO: M1rD3f8svNznAAU+Sot/06Czt6+bWsb7psScwJCXuuJbsoGBVAZd9yRFalTD7R
	 uHhBQRXjev8EHBec5FG6vDI+zXGi/zEXUfc78sX9KiavLtVcPnYqzsqSjoC7r9vqxKmtZVUTC01z
	 xiMFZD6RjwEZi+dpMj+l2osOM5KldMktkF7Opa2crpacAmbYADErm8+GKY0yhkAOccdrrUc8arOO
	 pRw0i3vmYAMeyeGRXTSdxHkSFME3eURUhHQyvZiwNbfDKrwL2Rh0rs/4lu6gyl08n/4mWFk7TGW2
	 o2nCfFeuN5IsJPxap4QbqNH3j1ZQNryOhqNrFOkihAGMR06rfd+F4RAabkICPmArBH9E1MOpq7lK
	 5wuZuQoJNjnCmt3LjIb/R49ePbygpV0ulYhyt/eIIVNrtn1MrrQTET3GbSOpOMoBURQOxoyTmezY
	 gvOP+pcoJyu8cfBpO4AMt6hKeYT3z/tSR5tz90mDS7bzmp63bsuH1qIGG0/DUee5CUKpAFdE0oal
	 R5HZWPfLL6U6cJQoJ0thgD+blm4IiOUz6PvadLuX/u3a1AjSalAO595dSLpr1vxKh46eyaNbDDNj
	 u3rSmP3oMbLjCzG7m+qnVYQ4x7BUmSIhAgZ33Kv805Gy94BptyOKUqFr9eX3hUS8+3JdpiOc4V4A
	 ZAR7ha/Ue+Lolg4k3tkxy+gnTkV3cyJQDl6wLtn0Ra5/tj+2MPpeVQbtE/9U2IAonomaY/vXPudI
	 97AdedW4y2jcXaKTN4NyRc8Q7A62N8QrMS9qYZY/hXLY8TMGT807r6VN7UPuLlGJ0h6RXICQRWKJ
	 klcPTvnWi1ZMyMb/rOTn9a9TZjKUUbyJH0zc2zBQaelH+IZ1OjMbvAxTI7L24IeH+L17zS2PAApf
	 z+CWxN2XbujAetc+eehNOPWKHFHaku75U9I8u5nKof/zejlLnn/pxzl6FsztaQ+4GUkT0zTo459A
	 It/+DPpQKo8T44qkuSQ9Tx7Nz4UJEhYHcNEea9Mj0ySsWjMoAHAyNnuAnn//zC1vH2lkq0lMaPuH
	 Kpjz0LOae4lNEl1TXjkIC68ulVuhrdP+7akhNwUTtZln59VfshXt5Xzd2/xcawIWWY9L8D18fRs6
	 OeMYDkUyu5iCp2Y1H0OFNJPm+dYNLQN89osJll5aIWELyUudA=
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
From: Yi Dongquan <1050663363@qq.com>
To: linux-doc@vger.kernel.org
Cc: alexs@kernel.org,
	si.yanteng@linux.dev,
	dzm91@hust.edu.cn,
	corbet@lwn.net,
	chao.liu@processmission.com
Subject: [PATCH 0/4] docs/zh_CN: translate key management documentation
Date: Mon, 21 Dec 2026 15:24:58 +0800
X-OQ-MSGID: <20261221072945.199503-1-1050663363@qq.com>
X-Mailer: git-send-email 2.43.0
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

As requested by Dongliang Mu, I am resending this four-patch
series with a cover letter. The patches are unchanged from
the previous submission.

This series adds Chinese translations of the following key
management documents and updates the documentation index:

  1. eCryptfs encrypted keys
  2. Keys core documentation
  3. Key request documentation
  4. Trusted and encrypted keys

The translations were prepared with AI assistance and
reviewed by me against the English documents.

Previous submission:
https://lore.kernel.org/r/20261221070619.198650-1-1050663363@qq.com

Thank you for your review.

Yi Dongquan

