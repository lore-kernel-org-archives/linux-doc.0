Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621240;
	b=ZUs8WVnq04RgRarDqM/io9GYiw/QwhDFmBIZ79jFGU0FqU5Dn1YgmlxT6D5sZefRf3vW
	 aCudep6toMhGVidzc47DlX3i4KFiKn7CB8QdRZvqWNzvy8TwEt4GWnaAU+azfdcMM4phX
	 1GutqL9LvBOke+q2dt8onsUxH/XXrJtUsSHtlj4mbixZwoDWgm94DXxi34oINgTGWgPQy
	 BEF3s4r+yswfIfrE6EOdtFWFORF7ZlRxkkkozMUphgmLjRKUbrhqi3ZNtEZxEmhsWZxgI
	 Qv34aAyFWTewxntH5qikX+zv76uruUpIgEpX9isaX/CsvWSfc+zFAVbce4RbLMOJ4cA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621240;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=SFcuqFwNx2QgBqDNG63f0Hk615W7rMeu7Nm3z9B2Kd8=;
	b=5fC8SYEgv3/yq1JNUgay2zaNaPG5UFSVP+nSmdurdWuvRaRPpj1fdHQOQ7Mc0/URvc8y
	 eZVAlf31/03xcY1vDeQSbINUUkxshFGEivqCWvcNq3p2urJL8sWUbzsOjvUDK6ZKcNn4Q
	 jtCRKXed+yfGSg2qFl9CSgZ9nKLt8Rp+BFBB9jRVnlkUZUHCUfHX9WH+5zCJf3ekiYmUv
	 0q6WssSj3FIXYKdls9Cd54hVh1ImidZkneEc+Yafj6DKbMKNOvkxgptjIdOajCKJef/n5
	 6GI0ZN909Oq4fLKEBEsnxUtPP1rJWY4iwGDoLcK34HnpQpVs10sJAvrfACr+Xkcb+zw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EHEyUXan;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
Received: from mail-yx1-f41.google.com (mail-yx1-f41.google.com [74.125.224.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31564606A32F
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 19:13:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31564606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EHEyUXan
Received: by mail-yx1-f41.google.com with SMTP id 956f58d0204a3-680956596cbso2007815d50.0
        for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 11:13:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621239; cv=none;
        d=google.com; s=arc-20260327;
        b=qHo8fAXg9P0jr8uIiFJuZamqIknVX6s4f/Uc7s4jz3mb4r8fDeR4stikvz3WzsD4s0
         xxxjZVqXK5xXYVuZz9g0nDLPP4Ww3csOFo+m4o/iqI/OGuWNIHled5nzaciSc1ZnLj0Z
         k61S1pZ3sy87LUrnylOAugqFygOm/P/sgkvS/Ng6FYdy41G2KwatHVW/j7+A8cV3NVUz
         K743W4dn7NKqmQh+sl6XojpnNFoukuMGgXKskaT+YT6Ta9B9I4lJjEc+xhCKHc987tOk
         qpoMWXkaFMLeMRlHqREcLRBTd7Ds8TTevppqI8Ztg6t3w5KsmwQp9Hh7iaRQUGd9hj1U
         BdyQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=SFcuqFwNx2QgBqDNG63f0Hk615W7rMeu7Nm3z9B2Kd8=;
        fh=3T2BbRxMUl9PPWfwaEKX81RjcHz03EpWa+a5+g50pK4=;
        b=UyHPd3ysMClwvhW7WS949YvtBamDTzOzX5JTwMpvvF+wQnIokx2xDSk/HivEy1XKoO
         MviMU33eGzMDS1SOpiaocuNlO5xpLlPB02VT3rTQaG9l4NLGTpzxq+hyG8Mto2dyl63X
         m6oLJ6kuM0f9hlgldMahxHnFuXuEDgkDsz4/asaVoXgptMV+noLPm5GzArGX12lihEaQ
         MtlvZsJNPGxniW0pwWZNRuByuqvvtzBxv4EBHrykAfiALIbUOPIpJeILokIkhIo6nuhV
         4zKfSQMJuJ5rOrli8SBSQGEbKQ8oIu33VFSSmzYey97hNOHznYVNr69UCGGy6KpwKOx6
         ZzNQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797621239; x=1798226039; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SFcuqFwNx2QgBqDNG63f0Hk615W7rMeu7Nm3z9B2Kd8=;
        b=EHEyUXanj2OqNVIjKMeOvp3xGGqB6Iy0IAuPunpWhII8wvYR8NIQGBn9Xt3R2uAn9w
         k21pYaVxXqh5YmkzJjZQrglKyAdmtzZ5dYVkvnSNUFbHiLgeWSaqKuGsb/IdfKk0cgJq
         XP1baiHJeHZ6IUifckiypN5GnTL8je3kHDLnswyhC5wtZ26IsOHD4L80N1U3IWIaI1kS
         8mqw83jhqFIqTcK9oMABOMEXnBRZhiovVEctOGyoDU6eBLjKnRYX/A1gR95I2D3Wpfzg
         fM5TycccEMR+RsdU8ZXkHOLK0ct2cCrSCZYLpir5YLFxwa0+FaPZVcatq1Ujo7YI0VDV
         R0cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621239; x=1798226039;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SFcuqFwNx2QgBqDNG63f0Hk615W7rMeu7Nm3z9B2Kd8=;
        b=eSV7FD6KyRsbbC8B2MuspnqFMxaKLOUZG1od9JTBztKPfdsYyXnTUN+U30ts3gYwOX
         mfGb0uzvwf5n7xOAbSJ0flNV5U4M94iS7J/0yCDP/ZBQSPXfJK05yj271Zhggs62k6Wg
         Uwd/vEj8SqFAR7oRoDE4GGGQ5dGHsmGuSDWIF0s553QRJAPLgbxJOPKUdEEhv9fHth4H
         qJbF3A9sd1fnE0N/SFvuSksxzlCpG8vs2q1N0kW+6XRJnAfMJ3WS7amX3RGuvpQakwBF
         k3sS0+ZweN3P/QEQB1XIf4q/tG07LkT6fKfWfkx5P4zbG23nRo4bOkMM5VvvXmDt6UAk
         Zb2Q==
X-Forwarded-Encrypted: i=1; AL+hErGonpGTPY953N+2Uc2B4iBz1oaZnRxL0T2Ey3RHygK9d6rL1kc9odT31IMUJi2LZ6HhMkQSQGvW6xE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGqYqBjoTdGN7/Sr0xEtFYT6mSpGZlvJqiT0QgRniBJS7qUpwtC
	Qgganz57aXtmMHToFyStXvrBHj5J44hrNcSKvdJ4AKOFijopsjAJVyFoxVWOA5mJAvUj53CmIlD
	n9F0YVYBOWx3kGWx/Fmp5euBk6djrdqg=
X-Gm-Gg: AZFdTZdtgELh4As5Bcu/tX441iv5l6d2eNZGCN7smf4NgEeYSlAFljxJCfz9MkDUF5j
	tf87Yd1wIYpCVer/bqfjC+cPpnAFGd+Wx1gX44uhShLN6u1KJIyvrKXeucvi1+POnCUQbvucUy0
	ZwLVYs8/16Yj5mpXjc7TtnGHRTyRSvvPqABwk4xZDM4LDNdmHhl8J4RGPfaepKi0XySN/K+59+7
	BNbgwMeq919PRH8zcR1EawulqgOcHlTpfmT0Vhi3vwFjGz5gUfaNxz27FLr+hjerbEtvEcWPAX8
	Q1uDY4hCGPFrsHFHKd8mKF6KyXjGvgT2xZnP5UHwPzL5ShhshsOukda3LKhds4+Mw/JXlDoDc6T
	CkHERmt/u6W9Bn/8A121/X/62jEYFvJt6l1bIqORymGv5+mBsFdXmY5T9gzBE2JlOsfVZdVhVpg
	MAPduwni+s6QhAUA==
X-Received: by 2002:a05:690e:150b:b0:67d:c309:5416 with SMTP id
 956f58d0204a3-680cfa9e8b0mr1400966d50.105.1797621239142; Fri, 18 Dec 2026
 11:13:59 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218-max17135-v3-0-812e15abee9d@gmail.com>
 <20261218-max17135-v3-2-812e15abee9d@gmail.com> <ayVpQGGG2SibpSlD@monoceros>
In-Reply-To: <ayVpQGGG2SibpSlD@monoceros>
From: Michiel van Beers <michielvanbeers@gmail.com>
Date: Fri, 18 Dec 2026 20:13:48 +0100
X-Gm-Features: Aa3M54qAyqu_KmxFY_yw1tlrqlOar8RCOwFBj51V-f_RHr5UNmAxcQpyOe1su3w
Message-ID: <CALcvxfGvYd6_zUNL71LNDF0EeVo+WJO0S=b=8K0bavN3Bfw7xg@mail.gmail.com>
Subject: Re: [PATCH v3 2/3] regulator: Add Maxim MAX17135 driver
To: =?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig?= <u.kleine-koenig@baylibre.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Guenter Roeck <linux@roeck-us.net>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-hwmon@vger.kernel.org, linux-doc@vger.kernel.org, 
	Andreas Kemnade <andreas@kemnade.info>, Pablo Mazzini <pmazzini@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 6:18=E2=80=AFPM Uwe Kleine-K=C3=B6nig
<u.kleine-koenig@baylibre.com> wrote:
> Please don't include <linux/mod_devicetable.h>. You only need
> of_device_id in your driver and <linux/i2c.h> already gives you that.
> So there is no need for a replacement.

Sorry about that, I will drop it in v4. v3 no longer parses the
devicetree itself, so <linux/of.h> went, and I added this one for
of_device_id.

Regards,
Michiel
