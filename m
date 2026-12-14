Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797241240;
	b=0FNIGRrc1yjTr7cEpnSQNkA4hDOgMcWHl58rMpCUpnbmWVpdfr+ePVL+XCO9LgD6E2ub
	 ncsTm36xEVjoHvOrMvspO6XmIIBBaBVMPlqVgauvj5QYfnasd4bIOV9RdPJwEAZbZiThX
	 8A0hqZYLRS66EY24yvtjE8jZX6MWFpfc+w+BEDiJqLCSRtPur7jmISniGdbOfC7OFF9ie
	 0x4n0o0/2WpAekFwgCCteGD30TVJf30+t5ZToh663fgBdR8gk8PjSMoHpvqZY9uMB93nh
	 EknA4KNZRQbeNygfrd8jnaI4A61dd49rOvqxxhmvV6eh4jjAE1LnoH4oqohLq9p2DRw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797241240;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=c75zTdz/bobVphpdfmLF2+5zc5Iz0lBveM/Nex6JFvE=;
	b=jy7BdeYB+DJHoqHoki2FfIn7+Mn8QuufQD3i6rPG/0pdAy9AxIPvUHtWlG+YNwyu6M2m
	 30h6bXXnDV5agRgKkCtXZPiXWTy3XeELDNA4Z9TwAGDqCFSxbvSkGc3EQtDtvV5+ITMcA
	 glUzJ8dp6WjjFVzNVja6wrfFDGjPOkebct01TXzWnqDY3NfWNmOcXdbsSqw7y5v6qRc8i
	 F6XpdTz4lBKCnXo9+b0hW4qVBCRBFVgdK7Jm4K0YeAh/p6AU8vJIIhI6SltEk8rHhk3xV
	 l/NcG8vZycgLpHa3x48xaw6gkxP30hbz5e6uvk3g9YjAQtLC+qnzCCcS8eb6BSvKEBA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="iIGf2o/g";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com [74.125.224.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CEBF606A32C
	for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 09:40:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CEBF606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iIGf2o/g
Received: by mail-yx1-f52.google.com with SMTP id 956f58d0204a3-6804a308d57so2459834d50.3
        for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 01:40:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797241239; cv=none;
        d=google.com; s=arc-20260327;
        b=XcdIhjSXa7kpuQgLVZedlmlZ90xfy4EOVJbwQpXBl8zdPcxaIX9ZLGLc0ovAtY2pje
         0wvoUGF83t8sxieYB/Flq3znw2BRYcnB8OwRJGv3OETp8zQUCJi51LsGVPysmdlba2iT
         YLWuXbSgi31yQSHjGMSYn2DkeRVMqCeBCNiA3RFuopQ+XYPCsRQdMPaLazzcr9zBU+Zl
         uoJRDpeMKsivz19nck96fci9/kIj5OQRAu7Bd+PfjZWw/Nvbb7vtpsZkhr4NN3ukTtHA
         PjjhjO8M0VXdsbmii/pC8lE8BPF8fyl8ZEuNcMuOMM5SJassjbnFOXnpiJjMCE495Vo7
         bHUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=c75zTdz/bobVphpdfmLF2+5zc5Iz0lBveM/Nex6JFvE=;
        fh=n31/jj/iERfc3NO6mSYN8ZYP8c7SdAnojLtCtTryM9E=;
        b=CsHPv8vYxbrYO+5gVlKMVY+AxiOPjoxrF09KXK9ykTQlKuixoLyRcS8YqqT2rV068a
         Rky+Tk1SWacY0vlIS00OP1DEl91xhSDa3K3I2ygDlCwz0jEYwGwNn26LsHD03L7+M6R6
         Aq6DVEJND0mMIhrP/Xd3TxdCM8ddeyB1Yq+4UpewcuXy4g6LnLBRZuMrHeAROvuq0xXo
         oYFqNkSXcQ+sBYCnVtSCRN3bFMNkNOGHk0jCZrwfTCUpdrtAh/IuS+JAnQSThKjIExuF
         JZ+XOGZlLqdu7zpnasbzF4QM1aML6N7Ctt/rolnPlkRRcXahP9ieKWd7eBgfb1bRCJvz
         vYyw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797241239; x=1797846039; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=c75zTdz/bobVphpdfmLF2+5zc5Iz0lBveM/Nex6JFvE=;
        b=iIGf2o/gFajDr1EkoVogtshiVvV3QhmpTxrtueAw9+MhmPbbQ10HdU512ffRrZNc3t
         T13vuoTSyiieauBNkvcO31aPU5Arq7Li6auvJKpYvelJncwJ8DSxcXAYWyhvhd9xFY4n
         F2hqTk2a/vYAS5Bp1nAZoiZPfnb4lG3XUjLWP4XbtFYm89Z8ezq2fTApDom8LwK9Lat0
         RCcw0Uy9/uG8XNBSuqQnKwpltJih4IuGYleuErWKIpdFuRBR3raTdflOllvKHW2dM40B
         BNGUBP5mr8/Z7/68s9B8xHijEHBH7VYbQeMqRPXk8lG4pyNqbNtvThNK9Wq/STz9Xrcp
         jI/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797241239; x=1797846039;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c75zTdz/bobVphpdfmLF2+5zc5Iz0lBveM/Nex6JFvE=;
        b=k3q3ecsIrxIJfSvjPvuP/10vxQd6NmW6tq7Ern0UoVBj409/Jq2uTHbMuOhqMLVWsB
         rkCJlR5PxOyGnh9J3pyOcDQvg7mVBhcpeA2kpRX8B21mOdnbNnYw1dcxYUXBLWDWmwSg
         63r05QSVZR+DandedGNDayODsnaSd/BSDPMW3RBIQXKsO0C7ygUwUXYKLSuku/Hn3n4a
         979q/JT7W7n4I3YcgT15yuYYID0wI7rsZ2vlt6S2Cz0lHAlhbeqFC2oSacK9T4s9A4dQ
         7MKu40fRbEy8RrWgpbN03Y6JhKZzwgmtGqvA47ApreoEb0bO9ahZcbm1CFDirozre4ie
         c4qw==
X-Forwarded-Encrypted: i=1; AL+hErESO1YEuAHWshN0kpcorj91CkaH3CRpbQ0Y2Sj/dFy7/1/+WPbhGzGcuI54i3NB5Bznc7dvsQjeMQY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGn+YjKt4ikFC6e8N18xmVNZdwbT/eiUHGn4vSfNfZun0QC5RJz
	pl3dufd4/82mzwY0H4USDXyQTTTzqUZjbaFm9sMtMkXZ3DFgXA4TjRdvk1Ue1I1td1ToGFtce07
	kHuTr1EGh/R8Lr3kAx7a50kHiKLFIfB0=
X-Gm-Gg: AZFdTZevaNsW2zzqSe6HhUT1mx+uBj0NGFXL74+g9sz6ON3VvnHukmJvv78do2ryz9Q
	DmxAGHJUi4LX+pqmbAvn0JLecRyQOWgx1cqPiENH4HOjAxARcbHAX6H8a3cWA873B6g0r50VBju
	Zu0VmtGmGdA10LseK/0OTMsdq77ZGnBsX2viZaplPE/x908ABOGmxrlLoU/DFIR0Mzi/5e5RxpX
	4eP610oP1FUB8Vnjhc5OkNjXZxF+Ph/2cnyAHex3aCOqYQ8MBhIjXa1GFaJnugiGmWkeQinrz+z
	Gl+z+srnhXaf6eHKdqz+WhuNbEMRrzPOuVlWULqybc67l+Vw4gBCW4+dQqvtzqlNHbwbtiPdwxU
	cmVLwidzvqK5Tw3UKJXFn1WAmI/bBeIU+Q67jj/0Oi7SpNWpyiJ1YamQlygnQfcmiFzrVMA==
X-Received: by 2002:a05:690e:1699:b0:680:3741:9723 with SMTP id
 956f58d0204a3-68067cc1d69mr2418142d50.3.1797241239129; Mon, 14 Dec 2026
 01:40:39 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209-max17135-v2-0-83c7d4e04dba@gmail.com>
 <20261209-max17135-v2-2-83c7d4e04dba@gmail.com> <179685379814.65207.2456386783788588697.b4-review@b4>
 <CALcvxfGgeYzXB0hpvrnk83ByoaUBm2cgsS3B_BM9wrLStrdb-w@mail.gmail.com> <20261212182723.10b9f120@kemnade.info>
In-Reply-To: <20261212182723.10b9f120@kemnade.info>
From: Michiel van Beers <michielvanbeers@gmail.com>
Date: Mon, 14 Dec 2026 10:40:27 +0100
X-Gm-Features: Aa3M54q1lEQ7O0IYCnLCfNnbn-JRu9n-2XKPdXQW4tSP9_x2cb4K0FIxs71LWyg
Message-ID: <CALcvxfGBD_fB49EPPpn7M2yMyCBubHCV0fARYP9LAeD6Do4=Kw@mail.gmail.com>
Subject: Re: [PATCH v2 2/3] regulator: Add Maxim MAX17135 driver
To: Andreas Kemnade <andreas@kemnade.info>
Cc: Mark Brown <broonie@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Guenter Roeck <linux@roeck-us.net>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-hwmon@vger.kernel.org, linux-doc@vger.kernel.org, 
	Pablo Mazzini <pmazzini@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 12, 2026 at 6:27=E2=80=AFPM Andreas Kemnade <andreas@kemnade.in=
fo> wrote:
> There are differences here, while FP9931 and SY7636a do not have
> calibrated values in nvmem. TPS65185 has.

Thanks, good point. I'll use the TPS65185 as the reference then.
