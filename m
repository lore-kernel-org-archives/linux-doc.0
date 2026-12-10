Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921474;
	b=bdlDCSXBMD2yhPmo8pE7sQNT1ffpRfgKXvwdcyJWF1W7496faEdOb6BIWhE7/HW3DZfa
	 Y+r0BvlFu4YOQBbV3FNksUbMkyEEP0hVZ7/W2pJdz4YsBjIxXruTuXeTdDtJ+GC1p3SR6
	 hzMp0n4Ps6d3Q3n4KRBvMF3SDg/YjOMZgXHlI9mLfN23FVyvL5mduZ3V9WnhJalK0ypMa
	 J2CXrM4JsH9EogomnEUYPZC33j0igNMLcSVDZ5y8QGDW3xWOeW9EahjsKIoqB6/+nZqVK
	 fNXHhGA2OsHiZFk9v6MDpkGxD7Dg+8Y9v1isKPbkn+NyuX1lKtSoW2H4/DfIVzMwBFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921474;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=5CAd308207rzool7aA7z8VclOQXN50kCzoEMtGms5NM=;
	b=S9jcLtxLC1KZhFLNOYAEhiKA5sB8CBofX2IKrIlxIzbKqSD1qeA3j2fUZN4nIreVI2Tl
	 auJYQ3T1vru4u33T4wDjK3wqlpvLZuN/IS1xW3xDWT6JYutmSVgY/k1K0jlfM873sjRkb
	 /xKLtX7pnqg3XbJrQm6SsbXxiXxurH0RkRNjROxO2X2jAQ6CJsIxfrOBmFmQMHqo3rC90
	 EsIsrtoEqAKYoHju2uXK74LCa3z6/aGLgpTfjwXYfZjEqNnfM1ew9PtHFD2p3ecI1KQKH
	 US0r43UzuwTOB426ou0KNQ8V+MfAwru74E0GnM+/VyLelScAPNSavwL/ojQ57Yx7N4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="TPsd/+6u";
	arc=none smtp.remote-ip=209.85.215.198
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 499EE606A334
	for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 16:51:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 499EE606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TPsd/+6u
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-ce16011b004so1143291a12.0
        for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 08:51:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796921474; x=1797526274; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5CAd308207rzool7aA7z8VclOQXN50kCzoEMtGms5NM=;
        b=TPsd/+6u/Jf3acILv6YRB+iW3mVVAkIevIuscpTwhz5ARwuaVL+NVxgNrzCOJ0l+a5
         HzqqE09ZpyuNw0Sl7s30seeGHmGrZdipAroyaPrraDd0J8sorWdgATtq8ofuhdMGU/kI
         +/EpL5EkDXDHRwrNXJbQm7CiUDqAW48rptiuLbkiS7n8NgP5rXCYDSUMOS/CskCS+65P
         hwVCicbojkeoz14euWQz6R0BO2/dSF31sqrfXi+kIW+Ic9oG5uU6AP6JWILZbw3X4ITE
         z4dFAC5vUMO+Y44pFBeBl0mUY5GG5YI2w9M5jJWK6kOFtGWX/DRQeR/oXYLNY9hDiCIO
         TWYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796921474; x=1797526274;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5CAd308207rzool7aA7z8VclOQXN50kCzoEMtGms5NM=;
        b=Qm4J9GmJ0XR1IMSU0HMJhtLBOHiGnx+PQu41J/gzDy4e54n23+AAVyezwg1ysqwqtl
         q8jwPqqAbJ7FH4C0DjjeHMvFqhfKZGAND+0Qs5bvD/Ok/R1a7bXuRnSx4nlZn/YiR0jF
         0XalG0xKXFSWLEHFRWG+cMoUHna3osKWelcOukDb1ng+B867YH18GYk3gF5DGdzOspBu
         sGmbhhI97Ffup1dFzDvGiF0kdBEt64u4YSF4OTFNU+UPHC4fkW801BA/+eJuty/ApLVD
         /6iQhbJXPRzKYFUYCVClx48eFkf05pcs7EEWM+G3N4nPTQHuTWIn0w0ixxM2EQdToo/q
         JlAw==
X-Forwarded-Encrypted: i=1; AL+hErF5Xyj2frOuoXTUK9jKWzEfz3A3hEGJ7IS0NMt+/RVSOfK2ko4yKsL82kwy4W4PMvzcBJ9qJHDU9js=@vger.kernel.org
X-Gm-Message-State: APuU4Z+5J/hVJqA2kRTqfBUsxoiGix+Rx/lcHhLC2NrP9ozgTD/EUjf8
	wbqr0iWXBh71+/gFe+BxuFZbUadrRMAEnDxDvu1MmKitJxv2rnPk/r+5CtQKyweFALziqoX5+Dw
	A6GfxcUnVrsOawGszvDxdInkd8HMyMy3Vhw==
X-Received: from pgca11-n2.prod.google.com ([2002:a05:6a02:638b:20b0:ce1:754c:5d07])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a21:3282:b0:40a:4e99:5aae with SMTP id adf61e73a8af0-41db15d3572mr2695685637.27.1796921473300;
 Thu, 10 Dec 2026 08:51:13 -0800 (PST)
Date: Thu, 10 Dec 2026 16:51:12 +0000
In-Reply-To: <20261125-fix-aer-mask-override-v2-0-fb5931dc9462@google.com>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261125-fix-aer-mask-override-v2-0-fb5931dc9462@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210165112.3373872-1-rathodpriyank@google.com>
Subject: Re: [PATCH v2 0/2] PCI/AER: Fix and document aer_inject's aer_mask_override
From: Priyank Rathod <rathodpriyank@google.com>
To: Bjorn Helgaas <bhelgaas@google.com>
Cc: helgaas@kernel.org, lukas@wunner.de, 
	sathyanarayanan.kuppuswamy@linux.intel.com, ilpo.jarvinen@linux.intel.com, 
	dave.jiang@intel.com, prarit@redhat.com, ying.huang@linux.alibaba.com, 
	terry.bowman@amd.com, corbet@lwn.net, jic23@kernel.org, 
	danielmaraboo@gmail.com, linux-doc@vger.kernel.org, linux-pci@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Bjorn,

Gentle ping on v2 of this 2-patch series, which incorporates the shorter
Patch 1/2 commit description, the blank line in aer_inj_read_config(),
and Daniel's example update in Patch 2/2.

Both patches still apply cleanly on top of pci/aer and pci/next, and
passed Sashiko review with no issues.  Please let me know if anything
else is needed to queue these for the next cycle.

Thanks,
Priyank
