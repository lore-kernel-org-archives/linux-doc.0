Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917168;
	b=j45Ter+i5vSVkaxX2oWp/BNB2BLngkAAxyj/LkmSlzR8E3jFYNm9UTUMLGcozHp24IHH
	 j/quaH2ibK84Wuy96oKlSF5IuqFpN1dwhTsJc/r2MPOiiaZiVE4h1k/BzHs8wqh6bFray
	 PDcwjSkARp+UaQvNvZOfpV9ozmY2WvvD5KlPvAMPzDpaPuNvdEDKjRP1VVUCwUOqH7SyO
	 UaK1dO/uvxmrQIWWCgNPui/MjqAbYo6r8ZqAIhykwpPxsldeg8dM27FuaQSY/yP2vp1XB
	 9O90RI7AabB4rYsShpF8ZqXjgVnKmYdHWXqkuZt0gc4D62s0IbpJi/+oiAUnYdKI1Ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917168;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=+73vJ2yyzin645axQpzs5vlhrOO11XTj3ISOFVNLB/Y=;
	b=014I539nHeNMUlw0MXyZ0asz0Vioc0bJQPX5158e6mi2XwaL3sp9yPPftUkPWTJDt4O3
	 AkXIuqVY/lazIv3cTX9iePYHSQcENK3+KAoAqd88jyz2aTLzJ47b7CPLyBb72BZJmamZ3
	 sKVzR2BEIzTog7zMYZj/nNP19XV5JhZ9QHV2jhgH0Y6jnBbnhpbAM4cNGhJzeY0VU8N1e
	 +4iVyzynvVNGxUiQSMWH6yZ6IH5nI2f6S59jO3BaUaHcgzKQDxEt1X+4fqrkx3yVHQ0r6
	 DA49JZJm7CVp+2tZxQTF8ncTUTKPqK8SFWdnSpWLNOaMEkmai7JSDLLsEQ+4lJCpvYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o9gu+42i;
	arc=none smtp.remote-ip=74.125.224.139
Received: from mail-yx2-f11.google.com (mail-yx2-f11.google.com [74.125.224.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02DD460A2604
	for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 15:39:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02DD460A2604
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o9gu+42i
Received: by mail-yx2-f11.google.com with SMTP id 956f58d0204a3-67da3aca3b8so1034560d50.1
        for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 07:39:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796917167; x=1797521967; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+73vJ2yyzin645axQpzs5vlhrOO11XTj3ISOFVNLB/Y=;
        b=o9gu+42i5jey9CKSCjggoaTjtdM2k0Oux9NoiAwzTqeOkwV+JREPumjWDa5O+TZ2wI
         a+d+2xCQuWPXVXNhHlWYVcq0AA5Dd5LIL3VZCaMb9bbQhe72W6r0NXt/vu/SotGLpsjV
         FTvvB/uZtr9zakzs7PwI1tMXwiWPk5q99jSSWeAJgGtMD4hTb607NqN+3rVwz+e9prrs
         PzWhwIELS45NMZ2nfmB2OQDGgxZkmA/cimBXIylTt/TglEsyJnfuD6JmIFfen+N/QDcN
         Mo5b5HT6TU1/PA6yZL32RYOgGIMy1z4Z7BG207OYtEntj+7P6ni+fpQJETCFY31FLQbq
         RZ7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796917167; x=1797521967;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+73vJ2yyzin645axQpzs5vlhrOO11XTj3ISOFVNLB/Y=;
        b=jh++TC6tOKmmfsx/u2vhqLcpNfHQ4o6ftErp6mE6vDDW6dOYylRHCMAE0lZn3qvAw9
         kkyNSqUZB5zVdhGMcLeCdxwKUmplm0k74MRyPv8qNcqBoyyGs/ZJom1on8Z87muV/SiP
         PkSOydcB3QLKYxdIUrf7Ok2nr3rUNMHvJAdY2leUIaf9EKeqcOJL49APIW8HgBYIglCy
         HsIUcscBUlTFNVJkFTRx3w1na8+Gi1trGdGOwFnsBPmseLrtZkUUW0zlGh4INoAk462k
         9apUDsgJ2Xy0oPQHP8E78dqI2VfG8kQfVSoui1I2l1f3Ta7P+Pv04aqjnstZ2ckJ+yht
         8kMg==
X-Forwarded-Encrypted: i=1; AL+hErEQfeFCvuqzH1j4q1UqLmn5y1B1lffIDxoy7EFPWd4YATOz9PYoM2/VJKjrTr3wk92hoSsLqBm6xVA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/PhM/FDup5eQV5P3tmQnuaXVoJYjideTTem1Ok6i60YpXzh/sB
	zNcI6x0GM5bjeQ/+U9IGLS4/KgBZLnOQJ2fkOEAqwP9dY5sR+pithpLC
X-Gm-Gg: AZFdTZeW6DofOf7BbRU3gZwAUPksYkOl1VxpxEqr69s6Y0N7ga/cxZKLKYvcg7ee1hc
	Rz52slYIrFuXU8R7/0Rjg3sxLDVHJHnhbiw/q+WrpRr+BDIUnefKXT6+nByKCe1YRDO5o3cR0+a
	i2ipEDE4zPGW5Zd7vBoggGnsqQeRf4QaKHrRz4lUPH2kDSzFMhFBX+4ioXZxALRkN4ItIWzeqJY
	6luwP7Do2HmyCUNvdU4BMRrXrj7Thkiwe//9M37lDLx7NV0kRXF6GU0kwV4G0nRIWxa+crSbMY1
	etRF6RZVOl1s4qP6Da05M0d1521GU9c8t1ko1If+AVh6eKga+X5NmS5g/QRBMjFNiti0mCJ8BNM
	NGEQfZTFWuGDazC6xA6nXsHTVpr/G0ITT7afsaaNXbeY+zsUe7j9XDLfMFI4ODSpa4/TTvtVZmh
	Q3F6akyBNhmTEjgIrSsxGBoLNiumK5KItHtDbPsiKy3GAd/2Tgn7v2J4hfUh8d/qWe60gbUAzI7
	TxO7wuOPGaOkqZ5kFd9gCAj1NFtWrnQNtix4ZVWySkXrs4nppHIVmas/D1ZVDy1YDIZc2+RLdQH
	qYhIfeqx1+xUCpkT5TT0OygKJfV7fJv5YU4=
X-Received: by 2002:a05:690e:1286:b0:67e:8104:676c with SMTP id 956f58d0204a3-6802db11579mr3509599d50.85.1796917166693;
        Thu, 10 Dec 2026 07:39:26 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6802cb12cebsm3011696d50.19.2026.12.10.07.39.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 07:39:26 -0800 (PST)
Message-ID: <49dfb23a-4f22-464b-84e3-849755d4171d@gmail.com>
Date: Thu, 10 Dec 2026 10:39:25 -0500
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
Subject: Re: [PATCH v8 08/15] nvme: parse dhchap keys during option parsing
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
References: <20261208-dhchap-keyring-v4-v8-0-78b559207d47@kernel.org>
 <20261208-dhchap-keyring-v4-v8-8-78b559207d47@kernel.org>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <20261208-dhchap-keyring-v4-v8-8-78b559207d47@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/8/26 07:21, Hannes Reinecke wrote:
> --- a/Documentation/ABI/stable/sysfs-nvme
> +++ b/Documentation/ABI/stable/sysfs-nvme
> @@ -166,7 +166,9 @@ Description:
>  What:                /sys/class/nvme/nvmeX/dhchap_secret
> +What:                /sys/class/nvme/nvmeX/dhchap_key
>  What:                /sys/class/nvme/nvmeX/dhchap_ctrl_secret
> +What:                /sys/class/nvme/nvmeX/dhchap_ctrl_key
>  Date:                June 2022
>  KernelVersion:       6.0

Hannes,

I would like to come back to the names of dhchap_key and
dhchap_ctrl_key.

They are new ABI, and the file is Documentation/ABI/stable. After the
merge, the names cannot change any more. Before the merge, a rename
costs nothing.

I see two reasons to use kxchap_key and kxchap_ctrl_key:

- Base 2.4 renamed DH-HMAC-CHAP to KX-HMAC-CHAP. New attributes should
  use the current name.
- nvmet configfs already has dhchap_key and dhchap_ctrl_key, and there
  they hold the secret itself. In host sysfs, the same names would
  hold the key serial. The same name with two meanings will confuse
  users.

The existing dhchap_secret and dhchap_ctrl_secret attributes keep
their names, of course.

Also, the new attributes are added to the existing dhchap_secret
entry. That entry has "Date: June 2022" and "KernelVersion: 6.0", so
the documentation says that the new attributes exist since 6.0. A
separate entry for the new attributes would give them the correct
date and kernel version.

Martin
