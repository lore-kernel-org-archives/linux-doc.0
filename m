Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796718955;
	b=tgxUS6htHlL4X+uWyAh5Yah+Sm7hfy1dV13n6elrxNSI7PaUyajMu4DmBNLZ6hVHJ39N
	 M4f6EAOURzdH3Va1EGshyUw75nrAkmRLDjnyqHJAZJcOFVdeo8yxcbphLdAuYAca5+Ol+
	 BUI8I9QzLWLRjiF/kCaokeIYa156CqDURgKVYoNa52BuYcWyTEDSIeXreek84J46ZJRvJ
	 8T5A2lU6EjZ+jGq9ml6WirNK+SAwi6ziDWdt3DWqI8EjVLLk1eOgDebIq2T6ofJmBfA4N
	 h5GJpB3h+/1X7yiMivWvl8adcVGqfsAlxYEr1BWGh3tEbZ4Xkjm3d84Cf6Z4ON9mdjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796718955;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=WmECYV1g1O1+meplEOoHBxmHPaQQ8WFc9vpHagLpSmc=;
	b=vADLHykoLuc4wodAWPqytxQGYB0lL2pmfSqqHKJJyH7eEphkEE0DSxKWKpUeBy9WX6zt
	 hx/jslaEUIpDuCr4PX6dIpHETNoJZotXI4u0uRzKlC3o7l3avnFWd33R16zn61lQ3chIm
	 yD16NSJOrkGliRQxUJCebT0ONkXTKW5p7wGBbO8EiefH/x6xCU/XqTJeJBMYZYD1bGfZp
	 K8PATqx4AL4jpC40wqkVzAe4vXlv+SlZ5hRs2bEUmfh49OgImpWXpLTpEe1OgUbAir37g
	 h9kSa6ORiScXPoPlSvWAvf+nbqQvvS208QHpTvTSkbGUlGE/p0UtXwXi14M/qtCczAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Yc78EOvB;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AEBD606A6A0;
	Tue,  8 Dec 2026 08:35:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AEBD606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Yc78EOvB
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id F08544E41903;
	Tue,  8 Dec 2026 08:35:41 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id BD2D460259;
	Tue,  8 Dec 2026 08:35:41 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 19AA111EA0A2C;
	Tue, 08 Dec 2026 09:35:36 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796718940; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=WmECYV1g1O1+meplEOoHBxmHPaQQ8WFc9vpHagLpSmc=;
	b=Yc78EOvBvYs6DUKzXAQ61Udi7gQ7uF5yHRG67Ul7aC0qsohZ4kURAonBMHGv+yzGSx+Kxg
	46pqwChOPSrXiYxWMPMnYMoG1wAOJ/vCmgjJAj0wFS1lC4VXDYBZV4/ak5l7GPSf+8nx+Y
	ufvhfRWJ6dxRrkOCzbPngP98fed6dkd6AxhKk7S1QpVYYnTFbVZJyLnW0DHtIH2WMhxxB8
	JtMPB7PbiWhctguItOLL7I8504j/qRfkw//2OIUph2VxRPXgIhDslL6feGhj4o517zOycm
	ScdwZydxJFb2BKfRoR3rl3tCaeLs21eMeJHYAeEZjV/5iSgWOdJBiFiRrVnAbQ==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Nickolay Goppen <setotau@mainlining.org>
Cc: Vinod Koul <vkoul@kernel.org>,  Frank Li <Frank.Li@kernel.org>,
  Jonathan Corbet <corbet@lwn.net>,  Shuah Khan
 <skhan@linuxfoundation.org>,  Randy Dunlap <rdunlap@infradead.org>,
  Richard Weinberger <richard@nod.at>,  Vignesh Raghavendra
 <vigneshr@ti.com>,  dmaengine@vger.kernel.org,  linux-doc@vger.kernel.org,
  linux-kernel@vger.kernel.org,  linux-arm-msm@vger.kernel.org,
  linux-mtd@lists.infradead.org
Subject: Re: [PATCH v2 1/2] dmaengine: bam_dma: Move control-word flags out
 of the generic API
In-Reply-To: <20261207-qcom-bam-dma-immediate-v2-1-a34c1063100f@mainlining.org>
	(Nickolay Goppen's message of "Mon, 07 Dec 2026 14:27:50 +0300")
References: <20261207-qcom-bam-dma-immediate-v2-0-a34c1063100f@mainlining.org>
	<20261207-qcom-bam-dma-immediate-v2-1-a34c1063100f@mainlining.org>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Tue, 08 Dec 2026 09:35:36 +0100
Message-ID: <87bj6w9nl3.fsf@bootlin.com>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Last-TLS-Session-Version: TLSv1.3

Hello,

>  drivers/mtd/nand/qpic_common.c                  |  5 +++--

The driver has received quite a few changes this cycle already, can you
please split the commit so that the mtd changes come in one release
later?

Thanks,
Miqu=C3=A8l
