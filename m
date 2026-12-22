Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.192
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797929051;
	b=KtNwqfMSjoJ5ne820kGKWKH9FNFFRYpNbJhn1SIJLFFYeSTGwFdOrtJfTMhY0SCbrUKg
	 A0e8H9OgTu3H0qSIpzIVOo7IgbF2Vp7bCM92yCERPKXXQiPulIEnKm5oQofRK6U9QfXfC
	 SyFQRctTTZnqAZBRpT+8hCkPl2CPQYSvPWHLP0trMK2BOrIWiu+1iEXbeiUE87BFCIViz
	 9tcXCDhO4jUpa9OGNl3OtHB3ANUlP5i2+xiskVU5vd6YxgMYN/7HB+kE4HJ1rq4DV/K6b
	 e8sP27R4OPEcq8Ulk7NJVmTOphsGAntosOum46ZkQPJH+BD0JrxjbK+n7hJueKdX3Bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797929051;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sbIMpbhSMQbKiYZ60gCliUoedAXY+Q0Y6Qy0LNiGizM=;
	b=ELzwDFfkkaB/P+tOC4fHC97l79Y8JWA6T0ASAim1o85W/etAyz5JhQmjVawUzn7nyK48
	 WBFocAlKaVMNHx2Q3RLBAFW8gsMxMaO21ZxVvyiySDy6bHdRKbZnUqFvymAs7XFH5U6qL
	 wRJlGTAtaTQwkyd0ngeRv596mmM8EdGlJUrV8JKd4VNmhm7g1RvaN/GnJqfLgZk2Kh5FW
	 TYukwQG4XBgSBMCSjZIQ/C0LWb7XY9HIlFYcxy1/O6SSsnUjws/P44OPslo8FoeZSnDbk
	 objuACwxicoxUiyQaWXtx1kTUJg/H4v1Y+kECmsrkt/pcvSCypYu5MDlYY8EhYjqMrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=hs+S7L9c;
	arc=none smtp.remote-ip=203.205.221.192
Received: from out203-205-221-192.mail.qq.com (out203-205-221-192.mail.qq.com [203.205.221.192])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B292606A31A
	for <linux-doc@vger.kernel.org>; Tue, 22 Dec 2026 08:44:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B292606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=hs+S7L9c
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797929041; bh=sbIMpbhSMQbKiYZ60gCliUoedAXY+Q0Y6Qy0LNiGizM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hs+S7L9cvsLeG3HZPkXSLML7u+n5s1Oi6e93yLgNtJtEYzIhqM9NGn6hy6qg5ji/2
	 G7DBL7y9WGaccicGwU3h77tNzX6W1PjpiKcCf3nzToYCvtEWo6LiNAg3rF2HvOAh6P
	 BLEUIfZynaMeYTViJIQ601v8h6AuYHFnxek8uO/8=
Received: from DESKTOP-FHCFD8R.localdomain ([61.185.212.140])
	by newxmesmtplogicsvrszc56-0.qq.com (NewEsmtp) with SMTP
	id ADF8C4B7; Tue, 22 Dec 2026 16:43:31 +0800
X-QQ-mid: xmsmtpt1797929011t9pe77i0v
Message-ID: <tencent_E60E0D0B777CE947B82E771FCC241CF0E607@qq.com>
X-QQ-XMAILINFO: MyOGqh57N7XmM06YprEbWkLx8AGD+lyV7XirD0kJ2JIrfFnrz2x8VJhXr+utId
	 SWUxFWEklCW1oCs3spLTfDUNaedMpDcK5y+oppxJDi3MbuX0sfuoVnICNCb+Q6SG7oeMbuePOeqR
	 gwkJNDzaRnzybDnxge/wVKVbv1gHoP4ol8t426dxdiaLzdc9UkDg44h1tpecWZ93jcrkWhqQWicj
	 w6gcURgkD5bTv3fxGpkMD9am/DNOVAVK3Wd7WCyCiSJoZySv7xdqQZWqCDrNgjWbNQKzDhk3ASLh
	 vMQWDPXpRaWeV/MmjJvkKzyyQN6sQwIY2SliWC27t3cz7cwQ133Ls8bRidwkZBFjkIPvX5p6W8qb
	 ltG4vxDbLICPV7JpZKyMQqD1D94qNZ8KoSwiijZ0JS1Ost7GXEvtPaRon1uXXbaMCV2FTO9SM4/M
	 0uZofL/kt1aMreEcnLmC26elr/zDjHD+IodzMeHA7hmlpIeUoRSXKAoAce+UPx89cUHEg65HSIt7
	 ZbcFWPDohzgYWt5VGfpRLa6yFmg/BqILktBouTQ8mRb0RnCCkvlYoJcv3rC213YNcxZk4WQ1RX1g
	 9auYJ6M4LYdINVEhy9PIRjHFMQ4OioxMIPoKWY/vTFEEvEY3/wyuroPKen4BCBI7E4kT9rgEhKSm
	 KQw9KU484Sp7cTrSAz9gQP5nfNMeCttG02E2pKgUJYoaWSOECTZRENuSUq+n0HMilAqSXiRdPxKj
	 PMZj5uWLooIK1d7BWOp/3qGO7CyhHc67taGLu9ZGS4sK16MPWkheN97U5wSTQmGNOf3KbaxX85hk
	 igV9goErAFXIu+OadLZL+bGGvQQI77YuGATm3zkEXUEa/eUsu95NU16N5bZjfx1Va7kcTLYVjXT5
	 m6qeqxhf+XOkDCpM5xFhpZekBWAQ1PaU4P+s2uBJ49uuSA0QVGHXc/E5WtN20IdrckpZUaCxhYSs
	 taW6BPyKCjuSsBlHy+pkflKwvk6+Vfwg1+4V0mE2OZl1mYOVtSYZ6PAB8MiGfBzytOYKMT7Pvg3F
	 S7MQZ8H95VigdXubmf4KqJIMMEhF/qN/S9OzP5xoI3jlA4ix5Ej3zFBCfRwy4=
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
From: Yi Dongquan <1050663363@qq.com>
To: wy@wyuan.org,
	alexs@kernel.org,
	si.yanteng@linux.dev,
	dzm91@hust.edu.cn,
	corbet@lwn.net,
	linux-doc@vger.kernel.org
Cc: chao.liu@processmission.com
Subject: Re: [PATCH v2 4/4] docs/zh_CN: translate trusted and encrypted keys documentation
Date: Tue, 22 Dec 2026 16:43:29 +0800
X-OQ-MSGID: <20261222084330.209256-1-1050663363@qq.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <ayop013CeasKjI0Y@wyuan.org>
References: <ayop013CeasKjI0Y@wyuan.org>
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

Hi Weijie,

> Sphinx complains:

Thanks for catching this. I reproduced the warning when building the
English and Chinese pages together. Both pages used kernel-doc to
register struct dcp_blob_fmt.

I switched the translation to literalinclude for the C definition and
translated the field descriptions. The combined build now passes with
-W. I'll send the complete series as v3.

Thanks,
Yi Dongquan

