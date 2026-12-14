Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797230954;
	b=1AlNmVOvvk4MNTaURrgdZi4TuuxHYC6MKIk4xYVqN5g5z3HGlBv1AMzMF9Qq1g2rCEQk
	 3nlCFd3xe2+Pof+3Ww0wRzd0THAh/gpD2hy12kYvR2yF2PhzPMTukJdx9+0/lBBFwxedt
	 SX33sTwfKtx3tmwzZEo6ADwRVrwCy9t8zkQDCjnhwG/Zg1sycpz0Fd01lzsmv96XCfmWa
	 0RjdOxJagDBFyt+YcMMU/Yy0nTZd6h6U7tdmfm1JusTpdC3JrV2Rw8Ka+e0HcFOOGQbhe
	 ZPzye3r/0q8hU2MTfoOkigVokbtQjeUpFU/YSqU68JSYHQHuNs87Cae+S+iaG9xQwLA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797230954;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=sgv1ahPjS3B+P8B4EDlk/tkWgivTs1MzjRzxA4/4VR8=;
	b=B2sm5D3yiJu87Ms2/1OM6UUyJPUxgN55b4yq2c7ohTzW+KA/EJU/molqtMD9p1r9wBdZ
	 r139XH+Q/qvuFv3M2X8ny6Pq+uckMhqlIZsihgC1V33XJNCceSGdkrpgj3591zYFsin6j
	 RPVIctO+ZJPtCjDgGR8Js8X1MeTw+S7gr1ZYwj5wtnvXKIeCfJh5VFCtJaDGsJEyFn6Wn
	 wTMXWa1PeFKFGESGU1daEXi5tiELLT4agX8cfK8j5vG3YDv2q5xoqavPWnEzNIzs85tl2
	 Omz1OfFE7EXSDgn/OgJ1rChiRhN2WuuO11iblnrTnRY/yIq7cfk3yUHRLS81q+1cDiw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0qRgd0dT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC220606A327
	for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 06:49:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC220606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0qRgd0dT
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-536c8f958d7so19935181cf.1
        for <linux-doc@vger.kernel.org>; Sun, 13 Dec 2026 22:49:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797230953; cv=none;
        d=google.com; s=arc-20260327;
        b=GqBN6r49wLgKLcziRBBAEHoHg+kulELlvArM7Rs7wu54PCos06ch1ZWyXcw3JexcUB
         JYQ28SPrrVS0C2x8e3CJmoSCZS7z8emiKMZFazgO9wD8YJ/pEg4LjL17Fl1/TrLJY1Fh
         G+qxzW/STg6mKTCHqIcfeKJF/EjWMzF6vs/x88XyqvRr9Lt3WxAwBCwj3n+j61648aeV
         jDnhQoNzRa/NGjapIo5C0m8Fqsmet4a1LeBmYBl5BMa7F27rXU1nElO4B70rTEsKwiJS
         /Czl6PJszOXlKK8YaokvdURc9cAVa2A8Fbl9n5570NhOtOlwXiwjA7wv6k99C04IocGZ
         /Gmg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=sgv1ahPjS3B+P8B4EDlk/tkWgivTs1MzjRzxA4/4VR8=;
        fh=xxkqHwNU72OAb2S9JOYOjbc2fo2xHgBJRUcTPy9cyAc=;
        b=MDzN26LjuGsBgKn32DFPYgHG13QbA2D5iH4ekJBMFv+7JFdbTyl7iFYPe1zUbpNG+y
         ss5/cxKleO2DJrPz8KalrRnaLTF8mTdqHQrybi0FOfbUFFAY+G7OTJJUAJYQW+qH0oOZ
         qpmfgkbdNbN/r1pYHuHLB/A0SCtENwnbQHLGk2Pz+AIy5/xmpq6ZCJvlOgMSX6EPN0C3
         6otXwENzBXh99TCAlyzD/5+cFmJxnvlq6bJHXlJBYzLYP/Kppex4z7K7O/bGPe+l3TBA
         3vB2+Hx4MUeOUyyhWAKo9pTBaIbJikJxG1q0payfkNl4l4AdaNU16wDB7gix9H3F2MnC
         Q0Tg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797230953; x=1797835753; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sgv1ahPjS3B+P8B4EDlk/tkWgivTs1MzjRzxA4/4VR8=;
        b=0qRgd0dTx4XcYzjgM+ZtNXvG5dcSmB7EpKERqfGOvmo/tOQIPGo8ctR+M3a7IIEevD
         FqJltmH8ZZd8YtuVR/pM5e52ZO+14Em+gK+S1BH9PalHWQtS0zapAP84kGwicBMgOIlc
         JIOg03mdbcb4utlQlToHyeqkrX2Ba7vacnbA5JDqtgBRT6k62PRXXTWbYrQMPRh0vrWq
         qqs7KUVSrNB3Apz4Kdi8KUMJIKJFcLjJwukOuvHuwm9eiaagr3BA+QvoAWist/RVckrV
         DqAFk27heYWK1H3dz6qb5fpzbrD99/mggywvBU/apkICHm4ZLsko9q28Pb4i5AAVbeGp
         M48w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797230953; x=1797835753;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=sgv1ahPjS3B+P8B4EDlk/tkWgivTs1MzjRzxA4/4VR8=;
        b=d1WvJYF/pspWf+fqtfXbOH9d3hXdRXdurZejEqgDO+27TJmkNA/b+k0qNSrBprL99m
         0K+i+ev5gdgeCEaifjIPO6zRX4ugqUE8YP1PfBLmk3FJshw1sLwYrqaLeZHyeqVBtkT1
         /YSC801v1ia2snvQiygnl1nvCATjMZ1V7C2U0JS2fL6779tmocfdrwrMZCdPbrkpMOaO
         mR3xJItCxMySnwET3HNhl+8ou/Sqp/E5rfkF1vABYOQQ4QEZIetTW8xDiSuTuzVQinZt
         CBZg4m02J4dGl1o24y6iMsnmrfg6ylb63mPIFJROBMW6/K8SV6103Cik4/5lZkI705Vt
         gWiA==
X-Forwarded-Encrypted: i=1; AL+hErHp0G3gyqPiGkl8xBK1CXMcbH7uYHPyjiLD7hhJKaOJExfwOHICxsLNxfGDXzmlgIpumpmd01cN3Z8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Z19q7JyIdlpTAA+NyKYepe/3ReGHh73jCSDrMqTUD6+qSi5qJ
	JyLSn/1CnUKLq5YYKwmQSGpuEtTGuHbX3yg/W/1BegB+yte1v1GZE4Fmo0cif9GaaQWGR7l4ClZ
	eR7hKztjF7ucxZnx6FS8bgtWEgmWfl54=
X-Gm-Gg: AZFdTZe2yFWpSKeqzanwfq4UioZiTDtioTgQKRFpBffW1BFdb58cdm1gtvBMdFxAU2m
	wxSNVBPcqRpHvx6UR/eyT0xc2SRoeMXRSRsv32Wt3unFG3HNXZB9RcxNPNnEWPjRu+DrhiE6dSJ
	HXcHrMDlM6mux76DrMHBODt3fhk8UHlc0J9M9twNKLQ7HR4cES7FBSdr3PEnl45ftVcT6sZvI/U
	SlJxi74VYNY+BoBgUISm+ssexzz1JbLX30Kjjc+DIWhInlgfi27QRG7EY93yhzTnAGcWqqrEX+5
	oCgWVGxSC/4KEyJQS4cDUN3LxFec71d76Rn32F0xVB0CBM83SXr+PhP7R0JhzQKDokdVDrHo5iD
	BS80IG0gguJ+HV5Eeoiwh2Knid4rCMOdDRRPSTdOh3wqOo4WavBOM
X-Received: by 2002:a05:622a:1792:b0:55e:e89:9d7b with SMTP id
 d75a77b69052e-55eab5deffcmr101871961cf.67.1797230952692; Sun, 13 Dec 2026
 22:49:12 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214-huaqin-hqwi-tm2127-v2-0-54b6dd89a830@gmail.com>
 <20261214-huaqin-hqwi-tm2127-v2-3-54b6dd89a830@gmail.com> <ax9hyuteZftNCEZs@qby-laptop>
In-Reply-To: <ax9hyuteZftNCEZs@qby-laptop>
From: Miqi Zhang <tsubakui39@gmail.com>
Date: Mon, 14 Dec 2026 14:49:00 +0800
X-Gm-Features: Aa3M54pajpS3NN-Fs_gF_mocvLwboSDQe8BL0Xpq3H2oAVqH8DDMqWM8pjm68kY
Message-ID: <CAA=we4-uBwL9rEkK4TVrjm3hqM7weKWv2KksVN_3F8J8MzNXLQ@mail.gmail.com>
Subject: Re: [PATCH v2 3/4] platform/x86: bitland-mifs-wmi: Export notifier registration
To: Mingyou Chen <qby140326@gmail.com>
Cc: Ilya Gladyshev <ilya.gladyshev@linux.dev>, Hans de Goede <hansg@kernel.org>, 
	=?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	Guenter Roeck <linux@roeck-us.net>, Armin Wolf <W_Armin@gmx.de>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-hwmon@vger.kernel.org, linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On 26/12/14 11:36AM, Mingyou Chen wrote:
> How about add a stub implementation to avoid the undefined reference
> error?

Sure, I'll add that in v3. I'll wait a couple of days for any other
feedback before sending it.
