Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798468506;
	b=xjUn+fYVLzjNwZSZdfdXdfG0FywJ4MY4ZSwnQekFaJCYY2ovgWJcUQnRGsSc9qDDE2Yi
	 IsJF5srPM8SJq/jPiPkkl7I0JTz5kBZKCyHt6HzpjdOmJIm7binjPi1QVP6ImpfJNba55
	 PFsrcgPkLgRbZIgYP64NBFXyxmgwR516Qo+AqGlyHgyPUJogcp7GU5ZQzCanDoS93m+/J
	 vos2Kbl0fTvp32SomxG79cDuCuIXS8q4UYavUor9q9TljzRYqmWM4WWabntrn8e50Ky0G
	 1UZ+uiTMrw0tPdDWYZhgfEORejD2SomKRfz/umj2ywZe58i+W2IQ6EdAS5UnIZF6Bgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798468506;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uT4jv8F1+/cihP7x9N/uMfUbfi3C5TUIwFGjbrF9FuQ=;
	b=BdXSHhebq9GMSESCu9SRr5dLuPyA4NeXJkeJx6a3OsF86Sn156+XqYu+hBKTT8ZkLNhk
	 EA25ixd8wB1wUR8fNVFyOD1sLQ2D54ozRI0ke2Wmb8TxbdtIC94nmn2URUJdr9/07kmuJ
	 OPVldPgmuQpBZ19eM7KK0cpI1S0ipX0QcRDGOGCbwkNnEb0J/6izeN6Ubh1BHc80PUhhM
	 5IBgwtYV8BId8D6ed8tVo02Onsxe6KfMZk2fiWA/UjaxH0Mv358On73Gbxrif7UXelp0+
	 4HW6xIPJGHffMYB6dPgVbCizhp7gdwMghTZ2tNK+Gn96kopra7vavm+GvbCrFsh0w+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GNMZhk13;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93506606A684
	for <linux-doc@vger.kernel.org>; Mon, 28 Dec 2026 14:35:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93506606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GNMZhk13
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bd84544573so36383785e9.0
        for <linux-doc@vger.kernel.org>; Mon, 28 Dec 2026 06:35:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798468505; x=1799073305; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uT4jv8F1+/cihP7x9N/uMfUbfi3C5TUIwFGjbrF9FuQ=;
        b=GNMZhk13txI2t4l3JXBXMQitT2Ofo2k7/v2kuyKXZ9fXQEj3RM0GxhAIj7EU3sseDQ
         jZBnKk2MfnGZuXjY26dWj6ej78obeaeLrL7rKQyVGfh4zHU57hX6t6SmpUJg3upcvANE
         rF38jujCtm52HVXCRm3C35eqCwDwHNGygHpsnbSyY58vfToVLOH9vHSu3bbS16WV3/WK
         fnHB64aA2IqyQ6a7vRwhpia4TCoVGs67lFv0dD/zXsidm03p0SvULvrNHloaA8DcatSV
         CuN5L/8HansxCYpH5J8v1ezPKckKE9S/h5QMSE+2Q1Rh7Vsx1yXDVcL0BzwWF5TVd9ZN
         aRrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798468505; x=1799073305;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uT4jv8F1+/cihP7x9N/uMfUbfi3C5TUIwFGjbrF9FuQ=;
        b=UFuC4nfc/y6RmvRWiNzATJcCa8nFMuzL+XpR21eujtQX0jl9kLV/omq+u7+SKiyZbf
         EsFOzHRiIQbDJJlSPGzh+44NLJpRjM9bduVXJ21mQz0oDWMAap+4yRVFLfwSJFROfyEw
         iv9cuvZmuF5SmEx3OlqFNHS+5vn37QPBQi2tKjK47BGphOVOHJHecMVihX8Zqmttu5F4
         w9yTJCDW0YNoPsX2u+njNlmWawuiZ3/oq8QuJBkfYvH1AnQuOpRK4EA6bKvJ1jq9GrOM
         8D9rt+lTkCbhDLMk+otuWS8V915W5PiKGZmZJlXptgHgNn9qJpBpyBMEeG7YQ3/N04CD
         C8pA==
X-Forwarded-Encrypted: i=1; AL+hErErMx6P1MFqMRKDcJ1cm+OSVzctcyOlwhJBIKzD4Y+auboqEdhCvUdkGa51c5dLJdrtetV72zYuIjU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGNxWsGqYiecETd767AmjoErk5NFENxk+E+FhIQy2H4tj7o+aMV
	s2VjkbDShJH/rgOEytXBvnvlv8z+QNHaQ1OYj8epgMVURr4uJTCgG/54
X-Gm-Gg: AZFdTZf/fAeg8CIlkRkl1m4h7MxeB1C/fDBtwwp/xbgu4771JhlnPfnLfCvc/weJl4D
	bwWRwoQ7e1AYdXtf701o7PpHKRGzAzXjVsqdV1TDqjsst+9Vpq6T1DIu7jCEzn/d6HyhFx/hgsy
	l4T5lNMPNoLav8N8aXFIO38x7/8MUNPDODanOD/rtnVf/a2mqN7E5IAnwwzJtYLQJntZiynpK36
	waEn0Em3zCb32MAQuIH29adHXeLwgCQlnaxcdbvx8trAU8OcT9MIejU0cK55lXMVHELsYxKwbKy
	HQMpkyg+RyFEWvq5qpb094BHZlg9yH5esZFS6yFxDQy1zDfYeL2pQElBgrPi1xWv7z/Kpj1nvYv
	0m1np2dMoTS4CbRs5ObWNTjk6u/mlRiKBDLABpEjG6ypVQ9zDDvaSiQCbbHba8ztKE5EuKi7VrL
	+60x4+PI/P1TeWv78y0XcQplDVWTdXb0Tm7IeoM/4O7WK3vGS1vgGzsHt0J6y1jUhOuh4i34E9M
	aKt5RmfE+XO5IhpIPXdVVxcCbNypHpOS+Ndni/ThWwSSe3LCYTxLgnPEe3Y0o2miwVcvLiSwk80
	1c3EyMtr0u3y6bJ4wpoWAOSMLlL10R8HxEWzs7kZpU1ZJiC76bk0DwM85zTC7nOhv/AgciBs18r
	25fh8hH4hqJUPKvohe5aIQKQttBSrW8YRxr/MNbQ1S0WFESStDY+fOyNHvw7xsoy5araS+nZ5l+
	CeEatCJVLRLH0d2JLP5FspYUO7OA83K5B7yaXxnyIcaxeeW29hXT/9h/iC9yK2KYaNEYMlKcR0Y
	So=
X-Received: by 2002:a05:600d:81af:b0:4bc:1a45:73ed with SMTP id 5b1f17b1804b1-4bdcf8c0e83mr290047885e9.35.1798468504748;
        Mon, 28 Dec 2026 06:35:04 -0800 (PST)
Received: from sergio-82n7 ([134.255.160.181])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4fe89esm663236195e9.15.2026.12.28.06.35.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 06:35:04 -0800 (PST)
From: Sergio Melas <sergiomelas@gmail.com>
To: linux@how.dk
Cc: carvsdriver@gmail.com,
	corbet@lwn.net,
	derekjohn.clark@gmail.com,
	hansg@kernel.org,
	hmh@hmh.eng.br,
	i@rong.moe,
	ibm-acpi-devel@lists.sourceforge.net,
	ikepanhc@gmail.com,
	ilpo.jarvinen@linux.intel.com,
	linux-doc@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux@roeck-us.net,
	mpearson-lenovo@squebb.ca,
	platform-driver-x86@vger.kernel.org,
	rdunlap@infradead.org,
	skhan@linuxfoundation.org,
	xy-jackie@139.com,
	Sergio Melas <sergiomelas@gmail.com>
Subject: Re: [PATCH 1/6] platform/lenovo: Move Lenovo platform drivers out of drivers/platform/x86
Date: Mon, 28 Dec 2026 15:34:49 +0100
Message-ID: <20261228143449.1543042-1-sergiomelas@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261227-lenovo-arm64-83sr-v1-1-8e873b6646fc@how.dk>
References: <20261227-lenovo-arm64-83sr-v1-1-8e873b6646fc@how.dk>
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

Hi Peter,

For the Documentation/hwmon/yogafan.rst change:

Acked-by: Sergio Melas <sergiomelas@gmail.com>

Thanks,
Sergio
