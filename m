Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.230.196
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432657;
	b=P8bkWWpZLSrjlg1vePAXn4LGAjvbS3sIPwHsjBBSNaLv8nl2YwOk/lC08UioldgeYnRe
	 zr7xCIpZiNWVbY3I/FFNsj/DjQEDVZYZvDc14jFdx63xCPz/Yixq5JfLFemvoCO4O5KzR
	 cRoc+jIm4NenAOT8+DuhD2aSbD78YL+q2yJMjpUYtZkn7yBp2iL5hCjWYIYRarS6D1kPu
	 fUxu+tlL6z85sHyesDRS20EjDbhjRsg12ZwLVYA3rDtkWtYqZ/Flw9h7n0Pp7rrpljdRv
	 6SgxN9mgsuKbwYHqzV+Bose+PftxGa3fkr/r5QDv7uAiX7pKTAD78lL44SRfGGQ3pmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432657;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=3bp+w4cgsn7zht+OsV+Mw959Llzxvz+RBAPk7n27YHI=;
	b=ANqbhf1rymumiQwBtNHyXKhwQAk4FQtCGrd53n6XJVM6GqTJLq/K+5b57sznb9OoIww+
	 wej1aZx4Gc5fU5csHfaAAxMWgMuR3wADl7YJNtExynnk+boOdOn2KdFPZlZec0tRKCxra
	 xQz72ZqGWfTXqDo7eZkAGfYTNvq3ZXQgEsXeKO+xN6nSX2jC3GmXEnswlZnDmoggY7mhp
	 pY/HfrsMIXdG8Ti5uHK5OgMlX2a3PIbyKZQWYPGVqcAOXVInapK28MHt1rhZhKdOPzAeM
	 xgm+v7SHQPViWY2RjXdR+1QpfpNKg2tLirDNv/ELadAXz5Ee351X6sUFb3KoOGL4Wsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c5n0zTNk;
	arc=none smtp.remote-ip=74.125.230.196
Received: from mail-qk2-f4.google.com (mail-qk2-f4.google.com [74.125.230.196])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D577F606A322
	for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 14:50:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D577F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c5n0zTNk
Received: by mail-qk2-f4.google.com with SMTP id af79cd13be357-94ca767d7a3so113513485a.1
        for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 06:50:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797432656; x=1798037456; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3bp+w4cgsn7zht+OsV+Mw959Llzxvz+RBAPk7n27YHI=;
        b=c5n0zTNkjXBN5R0hSazK3/BA9suUM58twv7eEGJ5sEZBG0XTFXYQtM5J7iKF9XE6Kx
         CKF4BTLyAmm9nWKNja2vNq169XwUdQa+7qEsmD16MaNbklGHp3MP/IJ07aEJrB6zECpr
         S1lp8TiKsMw+e6dcRicMDL8fvS7drKd7nbhkyuwyPJQN1y/WcAr+k0ZktGG88gs9HPj8
         eN7ukiPy5Jc0TvRVzDGaMGOwFSaKCCaZVuYw0d2Tt+Q4ho82Km0dV4eX0zIFJzjFi2KO
         yw5U0sgnEa8IDZnAbsiqG12FNZb4tELpw/trbFXi7YEwrrjUr5s+tGRrHbd0TS1OXP38
         9YNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797432656; x=1798037456;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3bp+w4cgsn7zht+OsV+Mw959Llzxvz+RBAPk7n27YHI=;
        b=BzJwQkCW2+XA1ZeiP40IpnumGAbltT/bYzWfwtjvQenSDiXqEkY3IubjRh3lOmnHq7
         kK6luSSVAwmnPwXqBdU870ttZHRZFZtKurb/W5h+iJAyV+k73ZehnQKNmPz/NxrZAjsG
         ZH64F2eqcAyZH1JGTFdrh/NstSzDLMqev/tadc0T9sa7tWz9OmydrzCsR30+ICYT5W2r
         f9E1KNqGDMREt5yJ4PHKp6EGwHPx2gIUfaOufvZ54OjRuUEUyd+eRMu9eUOCjRSFm0Vr
         bliyp2BiAMpDKlOH7eRHXASN3QwG5sI3W3tfcvcL3llVAnVE4y6TP5D2TPgz1bw4jg37
         852A==
X-Forwarded-Encrypted: i=1; AL+hErEn6NdNwEpw/2RvKuOEygggVV9CXtiObMQgoe2t733JUxvyjjEmhAjPjx3sllVQDLkFnJ+yy2n193c=@vger.kernel.org
X-Gm-Message-State: AB4q+uE0qSuhSd9KRfnMspoVaJC3F863xB9YGguTQoSSbMoFGHVdMwTV
	w/ZlsOdtdR5nYW+Bl9t9E30W0kuna6EnsAqD9lbwoiSHX54bj9UTu2cx6dSBHtX3ytw=
X-Gm-Gg: AZFdTZeKqC7Y75+53L5JYAWR6Fs330LhLwPlDbR5fN256+TETAivRRXLk5atHFzvz0D
	KSabQUyN81R1Ng1RXRR155qbS25owOjPPKKZLwshIcDopELk31zC5UyOWG7ehKYAp9uFXYb993u
	puDNMvYBZVaBDSdZPljU0WmUUmWfU9Lqxn/ONYKF6cbbQOVzbJ8HYVff54ese/OiBr7Zn+8X6Z6
	ro6ry94oUj2p1FDNECUprqxsdCV5ZZ0fhx+hTOmlbx5SYQcXEP4rCKH/CC05bbacDkc7g62KDwL
	itSx/l0kXnMjiaO+KrgoFl7/jPP8fxzrE/mfMTpJDblyJOed73+nN0xf7QvGLzgA0gHq+1bTia1
	3Wcd5KrQXAMo1cpHQuL/isJlFRP9wAi0BgggXszsMfoeHTZcVgwdose4FT8hy32m9KkPcGFah3u
	SFbURZDYEOzbfYJO/SOIxOT+2foRJCgwxCy+22nWuX3t+1X3jiFZJroRKNU7EcmtSv27oGcVgTw
	Sri8i7WKFe+8nm/Yrz3v2Faemhs16lym5I0XZ8hrneFsgB2G9qGTyhcRWWHtwQZBu/fnqrF0TZj
	fKq11rVuZkA2xlQdfbcwdle9cqX1Ufe1lWa33Je76IOfTs7nBGw70EZfzA==
X-Received: by 2002:a05:620a:4550:b0:94c:981a:7431 with SMTP id af79cd13be357-94d807173c1mr376026985a.53.1797432655707;
        Wed, 16 Dec 2026 06:50:55 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357d38e0sm20242666d6.15.2026.12.16.06.50.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 06:50:55 -0800 (PST)
Message-ID: <8f57a7ac-ebf4-498b-a06f-96b52689fed7@gmail.com>
Date: Wed, 16 Dec 2026 09:50:54 -0500
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v9 02/11] nvme-keyring: use user_describe()
To: Hannes Reinecke <hare@kernel.org>, Keith Busch <kbusch@kernel.org>,
 Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>,
 Sagi Grimberg <sagi@grimberg.me>, Hannes Reinecke <hare@suse.de>,
 Chaitanya Kulkarni <kch@nvidia.com>, Eric Biggers <ebiggers@kernel.org>,
 David Howells <dhowells@redhat.com>, Jarkko Sakkinen <jarkko@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org,
 keyrings@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-hardening@vger.kernel.org
References: <20261216-dhchap-keyring-v4-v9-0-6fa48550137d@kernel.org>
 <20261216-dhchap-keyring-v4-v9-2-6fa48550137d@kernel.org>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <20261216-dhchap-keyring-v4-v9-2-6fa48550137d@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/16/26 07:04, Hannes Reinecke wrote:
> The .describe callbacks are indentical to user_describe(), so use
> the generic function.

Looks good, also with the seq_file.h include removed.

Reviewed-by: Martin Belanger <martin.belanger@dell.com>

