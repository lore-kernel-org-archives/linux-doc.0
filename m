Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797168232;
	b=mh640w2ACztgoWU3FL7dvNt1mJ887pMpAb/8yOSvdzlZV3xNHARwbGctIcuJ5yFE5kEY
	 +/1gAgIQJiO9a4qitZxfN2svWBOtpOaQy5PP3+AIc1ddHHCS+QMFkvROrYZxCNV5m8Hmu
	 SpyokfPyHDbs5Ibdbz3eTk76C7os+GkRk8NeVP+9Un37frrQT3mMEfIgjq4N7Sws0XN3d
	 mvQvF33PjBseY4fd7ZBmNtR9lEsb2uyIH5ZwHe8Cy1XnNYEO9Zp2/NqmViVipgMMl251f
	 kWWJAlI6iFvJ/5FXjKZszEXOMaVat9BuvEJg3UFfRz8ro5220XK0o2Xo5n/wttCnbtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797168232;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=nVKa0OsJZEwmfPYhCP3hsnXzM9V3HtHbQSjRfSb5PPo=;
	b=jTois+LR5hNqJazuL3/tP8AGAGoD2Mjhd380R/6UI/rAbN1JTR/o5BMzbSADfmoq9kLc
	 Qx761XIEhGKrWM+7QqmsL4mfBgjdpP8X/ecLlZ/JVroXQuYScZPIb/KITeDMzvD5Yp5xU
	 vwf3W5GeyQDP9CKWElEQADNG49hntSdxnfI6otiHv2IqjsllYaaMjy0j1vDgXVkj9FxTP
	 hzywlmZfeYPHYZWC01dFTnZmwYF8fFRN0BwuTBVWIrh95eYbOJLyshdchE9jqtWP7gnXC
	 i0SdBE6JNpqGKUeG3Idf6gh6FjakQ+NTxiwwpGdRUWmmAUpO+yrQtLJ3ZRBNNdSoz3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dROQ8FPt;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BAC6606A6A0
	for <linux-doc@vger.kernel.org>; Sun, 13 Dec 2026 13:23:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BAC6606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dROQ8FPt
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-3866a784546so3169904eec.0
        for <linux-doc@vger.kernel.org>; Sun, 13 Dec 2026 05:23:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797168231; x=1797773031; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nVKa0OsJZEwmfPYhCP3hsnXzM9V3HtHbQSjRfSb5PPo=;
        b=dROQ8FPtgfbfUk1bqeSqKPdo2K9ZjBN7aV/Nj7nXXibg4+gQCdsw2/74VlTAFte7LX
         bBAl5w3mHLtwTeTOcsvj8NBG/AImc0HW09oGjOKH9NvlM0zKdB0a+CWQzBV4Ixc7aZWt
         Yaoa+kJ5MBrmTZNve+fpUnIuXi8AeSP6OIRNhvfY1aG95VKuSksMHGU4b5IA+4qcALZL
         6kAIHJ1h5RKeIm8XbpbKdaSC2HRlubGd2oQ0lz/9VgJVL/tnqWJRVhslD5+QNGPaAiVN
         vmmFjPOvrOJT2AhkjqAed4ndSSHas/SFMbht8U+jlNKiEsCinON4X+cKdxmxTYj1Kg/Z
         hr9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797168231; x=1797773031;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=nVKa0OsJZEwmfPYhCP3hsnXzM9V3HtHbQSjRfSb5PPo=;
        b=08w0Sf+wgNWWftjYTZ8LDNrPTVpXjqzyaE5taUMB+hS3cw9h5hDGBV1ypZi23rbFEU
         igkjhrfVl710GJz/Z8NxVXgVx0GdldGwCHHQec9dkTTDuN9tAsjdtRNL/8SV88dvM6mB
         NqC5fB23BiTIW9ftf+qwphPdQ4EjXY1mp8Fzh1apR4Jr9XTm/bXo+eMrGQPHMNE749MA
         sk3lWvSwqF88xEDWrl9pku9MLgfjzHPe5/uTynmJYmF+tqI/6YX1oeCYh5GUFX5PcEBR
         JfYFwTWvSXK576OFngcmbayBQiLryuGbe1hbwYPXXhNiqJ29LABGhBnhJiV+d4gmJHJJ
         krrg==
X-Forwarded-Encrypted: i=1; AL+hErFWUeJHQMRuXq7wI8FIzvS3FxiOWTMD7BiHqRVafTYEspRuvfPWFqae6wu1Spvixny4MrFGXfgQb9Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uFSCGa49fVyrFMkITnB1ptFqBhReGZ0NvJoau3iQrdQfc7Pkt0u
	q1ryALevDUB726xCcOl2ObIHdDTOJZFYbkLXJLEm3eH6Vc+4nDBfsLzl
X-Gm-Gg: AZFdTZfYA/hqhXqRX/1BqaNzj29197fBHNSjraT8GQTRgjGo2KAN2T9TlDF5kZ3z7Qz
	z8A3uLiVd8dl7XMvifyrz33tzHrKBJ7KyoUYB9BmX5LR/2wYGpdCDrkAO1p7FYYgDCA3P+tT2jg
	N4YlSfJgDt2WVHUf24p8x27f2/8tarWmEBFM5XScEi9xLk8/XEVQAkhFfMv5SSgmQvfh0nCZP9j
	MSj2zGE5Zf5pPaF+oEOL1XfLtAGobNQCFyhkXZgr4ot377JttcVTeCs0qahZaU5REFTjHET3QxM
	R8vw+I35jYSajyt6s6uJsS4Qq4UI5zjUnUflxFQXMjMYNyOBV4FhxJEv67tB4Fd+ttzuWlHyBve
	k9X01Mn35twgATXFj8hi8RvZ6WDnJnHx759YGekRbn0S0DbZTJNDRkKgCNbIFxmRLtgdhVLue6i
	cDOeSHKY5k6EvW9Fg27WkJzo9ItYGT6yEDJG/gGIL/bXp5I09JXuzGuqj0UKhzC+NL1GzmI9pZn
	FPVA4DKHUC9SWXrcR9Rad+4mEBaFoVLVU1b+Ycdb6YrYSSRXvh0aOvEHLhWI3Sp5RExnkP/m3F5
	KfJRn7Ipru+vn2mhXzLqVNQ=
X-Received: by 2002:a05:7300:6c2b:b0:384:df31:69fd with SMTP id 5a478bee46e88-389f6343d26mr5160893eec.14.1797168231172;
        Sun, 13 Dec 2026 05:23:51 -0800 (PST)
Received: from localhost ([2a13:edc0:18:16f::a])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758f7d6sm17745257eec.5.2026.12.13.05.23.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 05:23:50 -0800 (PST)
Date: Sun, 13 Dec 2026 21:23:43 +0800
From: Mingyou Chen <qby140326@gmail.com>
To: =?utf-8?B?44OE44OQ44Kt?= <tsubakui39@gmail.com>
Cc: Ilya Gladyshev <ilya.gladyshev@linux.dev>, 
	Hans de Goede <hansg@kernel.org>, Ilpo =?utf-8?B?SsOkcnZpbmVu?= <ilpo.jarvinen@linux.intel.com>, 
	Guenter Roeck <linux@roeck-us.net>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Armin Wolf <W_Armin@gmx.de>, platform-driver-x86@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-hwmon@vger.kernel.org, linux-doc@vger.kernel.org
Subject: Re: [PATCH 1/4] platform/x86: bitland-mifs-wmi: Skip platform
 profile on echoed GET
Message-ID: <ax6a0ngjf6o-lwEd@qby-laptop>
References: <20261213-huaqin-hqwi-tm2127-v1-0-1b315d8dd4db@gmail.com>
 <20261213-huaqin-hqwi-tm2127-v1-1-1b315d8dd4db@gmail.com>
 <ax6LQPkMqt4zK7uH@qby-laptop>
 <CAA=we4_rDALH4BcPLq3N+puH3FYHKiPxn3jVpdzm-GiGfbPTwQ@mail.gmail.com>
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
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAA=we4_rDALH4BcPLq3N+puH3FYHKiPxn3jVpdzm-GiGfbPTwQ@mail.gmail.com>

On 26/12/13 08:58PM, ツバキ wrote:
> Hi Mingyou,
> 
> Thanks for the review. I've seen others contribute without using their
> real names, and "tsubaki39" is what I go by publicly. Does that work,
> or would you still prefer a real name in v2?

Yes, the kernel community doesn't accept anonymous or handle-based
contributions -- the Signed-off-by tag needs to use a standard personal name.

Also, please avoid top-posting on the mailing list.
