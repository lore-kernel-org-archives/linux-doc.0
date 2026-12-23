Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.163.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798025834;
	b=tRtrnqgskMvvxQsD89ilJnYXuslpfPtnIYvg4D5Plpp/WWE2VZuhvOsDywSLUU554ffE
	 mxMohH31uc+DSEC8BAqZohc+KbRkIgHfDCr6kMIWifiSnuM1nbqiHIWi+JD4jrom6pJqi
	 fcjl1XQDE7W+9e9EcZmqQXiWU/yvZ2W98OObDlwPav7BXfUCeRNFLa46t+dTBsRcxC3nC
	 M5bfFK6+IZRLMMtwPEJp9m00O9JpwcaIH8fRTQUPhfMtewMi/NYHbriIWOhw1fYoqhZg0
	 nLfe4+GybkQpHVtmmsu4GOQJERNZCnqw1iINc/oymHBGM+AIyBPaTUV4lvI3DbA4RWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798025834;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xUY34lmuVpU2gxf04UUqTtrRlrQtgjIw02Ckam2zMZs=;
	b=P046U3qkJdYEKnvuYBKpGLZbh+72OfKDmJp2Os+iXNte6SzKROtDLluFz052t4dkkU8d
	 2q8yhFI7TZELIKjxzhc19vKRvVnzYf1KPT2Y4eCILtt7vvyS1cen0RaVbSKiWx6Bm4h+a
	 iB6xH8KTSksYHtykrmk1mvZYtwyio8F+pPk/Cor6E7rlE927ELbFwj015Iz06tRDEL/lO
	 kBo5AD/DAtx3VmDYdQ723rOFwd6pigk2xPHV9B2AkKmP8GnaIEu7z5RFkyJEs/FmhvFgZ
	 CckANJhd8brk3oBPCV49QDg0H3d3/T3xuXwvH1sTVyJOadwhpl+1Fzqab7QMLq6NlpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=ZBNmRFde;
	arc=none smtp.remote-ip=43.163.128.50
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.50])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62514606A31A
	for <linux-doc@vger.kernel.org>; Wed, 23 Dec 2026 11:37:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62514606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=ZBNmRFde
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798025823; bh=xUY34lmuVpU2gxf04UUqTtrRlrQtgjIw02Ckam2zMZs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZBNmRFdeRZ6uVMJlsczjZ8Q1a9+K8ECEpBalPArfHG/gy5HdqL5yeaPDLFa4TUJmW
	 X3vllzDOUlET9ocRXqQ8umtNF6QdehabVPe1e0aVrgVZDfEnUH1S9NzK8DX4sv0nGk
	 vXhFP5R93vH1pUcf+qi5Vas/SxUPGgJNiR4OHcXQ=
Received: from DESKTOP-FHCFD8R.localdomain ([61.185.212.140])
	by newxmesmtplogicsvrszb51-1.qq.com (NewEsmtp) with SMTP
	id 92F3F213; Wed, 23 Dec 2026 19:36:47 +0800
X-QQ-mid: xmsmtpt1798025807tbi6m5kf8
Message-ID: <tencent_168697BB93B4099CABFB29661B4E7CF38706@qq.com>
X-QQ-XMAILINFO: NbgegmlEc3Juso6O4Ot1FKhxe6p58irDi+hl5VAgU8XGX7rXUwyBuVCuy3MTvo
	 zPh2a0l5ZYmgIzXDDEH4U5QRE7NMfCpd3NuLVPg0376QA5WOW+lWEzml2CCV2XwbqL5Z1Hm8JnY0
	 JhegXmIQ5TPAP59kgDVpYKw1AWupjqobHono6nyWMbmEaJkd44ywm7pUvxt0Cg3A8PmOhXyJZcTL
	 DsBBfIX1lokOpLw/vNJyeUJYhC3k2Y491+9SuXCW70+jNxBDCKyWLTbpkY9NW1PnVv7mEC2q10Qn
	 XDeNfc8WFhw8xwPVOETMCWdj7ck3IcIhyz4DjX59BO2BHWCJj/TCUSQ/o2a/0yqeKWrJon2Lx2cY
	 OqRYz1q9XccVA5beLfL7Kqlf4dpFhopLMHc0mkJo/cw+F18uJDW93pP0DVRCPVgITCkudzqtFi26
	 jePbUel9WuleNfOoSmkAilXgRZTgeBn/fCCtJezXaXg7x9YBkmfu2/i52vRBlpte+is8EX42QPnN
	 BkNMRrqaskpxSa5rkd7+AZhyMp0t6E0kvAg9am9Cwj/urx7HpDBJWgd9tKBPZjfTRv5807tY5sGY
	 7nXLlJrDyWl70XWsBKDjFmMJEwgAaxYR4LGGQ2kgFG9eRFAo+r2tSY44wjZAns75NTkuTwINvlXc
	 1cwHTM0gYXk+Kg7fE5gJtrT/FU1kz33QccklGLrCjeWGlH8rdzTorGoRyYVkEIBUvyXrlkkX0nox
	 utcYpoei8m5b9WzVO1yxqUSpenWpGQ0coI/JGfJPwF/VeKSpLeuvrsKCEdwct/HcI4+YsGuy5OIQ
	 cuKD1RFQgWQdVK3kagVtVmB+miodP9xxrK7E1Y6u6gQMPhHxQ4hRDOD/nUAaLZe5gN1qeMHl/G8+
	 oUH+gU6+L50g5gT5MkyNeuWNsID9sNDjEw6zLasjucHDP3rLk3+8fbcMMmVICpRnPJOr/CaJgLAc
	 itgCa6IOtw3NGvZfm+ozB0O1cDxIw5Lga25ciJSJUuKLuqUdEDGzhB3h77nlSPIpjoVzJA5fafL/
	 Uhir8rJFOLDWiIEDESwf9VRQvekvpsYd3Z+hqYAhDty6hHpUB55i//5YkGqsui0W99kAspGRhEOs
	 +p6c6qqgs/FpuOaOzR2nF7T4k52g==
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
From: Yi Dongquan <1050663363@qq.com>
To: wy@wyuan.org,
	alexs@kernel.org,
	si.yanteng@linux.dev,
	dzm91@hust.edu.cn,
	corbet@lwn.net,
	linux-doc@vger.kernel.org
Cc: chao.liu@processmission.com
Subject: Re: [PATCH v3 1/4] docs/zh_CN: add eCryptfs encrypted keys translation
Date: Wed, 23 Dec 2026 19:36:44 +0800
X-OQ-MSGID: <20261223113644.1211-1-1050663363@qq.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <ayujmAYqqqFGT1pb@wyuan.org>
References: <ayujmAYqqqFGT1pb@wyuan.org>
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

> Why there's no "Update the ..." in 2-4/4?

I prepared the eCryptfs patch separately and overlooked the source
commit references when putting the other three patches together.
Thanks for catching that. I've added them to the v4 draft.

> Out of curiosity, are you consciously wrote this paragraph here, or?

Codex helped draft that paragraph. I carried it over from the
standalone eCryptfs patch when I put the series together. I've
removed it from the commit message in the v4 draft and kept the
disclosure in the cover letter.

Thanks for the guidance,
Yi Dongquan

