Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796332894;
	b=SH/4mC8FXupfZZC+45pSsHsAaUHjFyfHE4duDrdi3F0cjUZuqj84O/0WOpeHu8WYizdt
	 /jNcfCEi7vUM4q0AWg0kKILw6FMqH8N3e4i/0cx8se+nYGAn20RBjD8id9/yLQfGBRDuO
	 WQ5a47ixKkCBOc+2XpjuCrRhVojoXlYiLCtpyrRiqZQ5L7k5sOwiHBDfip1Jw+q0sITU0
	 MC7hqYCZI52C9hnwiATrxwXVDIrd/b9gSE8fk5Ihjn7kJFwhlJ0cB2vFmR+BLOtaftYcm
	 PzHZxr0qbEauHC4D9JR9bGVgdsBBx9hT//l3+wP+FASCBv42det4pzCRpICXPh2VeZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796332894;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=z7oVp+T89wfv4lhEEd/77SkocLw909KNufA7gMqvDQk=;
	b=NvBCzawtEX7lnxj325cGYLE6BGE9b4lPsiERWlAbIi9wcSvzJj1PccGFWmC/snFuLs51
	 nGMi4HWbMBUrO9D/MPg4W4dNcPfEz96JHVN4pdVlclqdQ9LSaagLHlvHJKrjeblvZ9aWW
	 /IYAXZdLrp+nvretljhk5/uHjHomiXw8pwm5qxbY/KaKQTzU1fvKyQo4dd/6WTBYnpq97
	 qg70OUm01f3clm9vJfQhfiN5p/zlhKJUEjS+qJquQDZCoXJnx3aozJZLTcp8qh6LLdcOW
	 Kc2V8Sd9sLhgJmlJqngk6Tp0AvUqih6NCBU6uyd++K/1GRoJMCrzQ2LcQjdEVqFy26A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ncIUYJv8;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5D1A606A32C
	for <linux-doc@vger.kernel.org>; Thu,  3 Dec 2026 21:21:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5D1A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ncIUYJv8
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb5e3cbf45so225335e9.1
        for <linux-doc@vger.kernel.org>; Thu, 03 Dec 2026 13:21:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796332892; x=1796937692; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z7oVp+T89wfv4lhEEd/77SkocLw909KNufA7gMqvDQk=;
        b=ncIUYJv85eeMqAIGlp4BwmNhwJDnaVNRF17bVQ9iqVjLFUNVBHYCnmwz80fwYj4cOo
         kDS16ixjY9IoSU3H3Hagv8L+gUguIyD8YRhOaTlAyFXAZil4onTtIqk6uZU85sH0L2cY
         joNeWBxQpaNpntKGYSOLaeVJc1NYVTWl+sZvFf/Xy2U7EHbpp320yoMQ9ymJzHMfOKTW
         hZM6OUTWck3aWjr2j9BTJp+UjPvdCbOrVpoUlpsWuUbJHN34l5fuCzuzH0YSw5kZ+qHh
         YT+bApV0Z4HQyMrK0exhsrwKY2YFvhHywSOwftaAy5ZGwm6O/+/9daye7qbjg8oXPhAb
         1JYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796332892; x=1796937692;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=z7oVp+T89wfv4lhEEd/77SkocLw909KNufA7gMqvDQk=;
        b=erIJam3i6KSy6D0EZW9myN96G0XSlgAcwzgdMJV7rdqNtQqss9jabd8wMjdB9cRggu
         4DHMJgH+r0foB3IE8+7gHl9IQlx/UM4R+8OQ9CzBzQqezVSdYlhNky1zHaFntIJvG4aJ
         4HqotRTiVNgtIcSN/e26acE3P5nlRlB6mUsL77eJOdBQfxeb6CEiPOOeUHu+6oM2LzJv
         hS1QfcS1WqZopQbsA9Kb4SQkI9BR61iA7PMrcV2Ovr2rNnuHGn/PmQiAfC0/wGp8wVzi
         LaTHoz4vAIriW7nLjS8O/aaLJMEKvD9COpflUPdMfNo8WoxTxA/UYSda6Q9WQiqddEv/
         7dKw==
X-Gm-Message-State: APuU4Z+QGbbsnnfOtSfPp07beMhXgfi2+ETfXoUrR98akWoyo8MFypC/
	TJTVoKYysu5Yw7IfurPJvfFO3+gs1sZtlbxB2x2rDQm8B/X6C8YXZBa4
X-Gm-Gg: AZFdTZdpr9m2mdX9H/KsTa+x7Oq5m6gJ/lqHDWl9qHH05GQiGdDMGR7opTZ3mmgdLU3
	TnYyuuuzNLBPDIP+o6jqAd2JZKxPRflZoXXJb3GkYEYQ3vlkLUXvopTzhwjfYIOQ8Dtc0+cGq1p
	CbNlLLO35X5RmeSqRgBaEm9Ds6ye1TnKj2KtaVbiepfWnLKxXDyiO/O6sy1ww5+pseJiCx4MAwU
	NUnE2jquaPWgub1vOdBYIsgR30KEkyfPyax+RRFMDn+nBvBW9SMYN+HC46YOphzxnxgl2IMoz28
	8XhizY4Ldcxzeol7BrCX3pP0PwJWtsr9O7pGBOFxyMK5hOzte8UpWi4j1d6HExSMVW6Z95q0MYy
	FyKWU2Yr6juLPGGL7Qz4+MSa5YKtg6VSsmxF4jg8LHRlODxRXIdNv+gggvVfTh1iN+77tKt3p4B
	UK5c2kXxe/HE46lO5VmVEFa03+hYg3u1WlGyupdvCfv+iyWUid2lLguowCOW4iLgDcbvi8tMEzf
	lxOdr+mIy5Q5xRzO+aCeJBxclknb6P3aFnXwqFYeUGrXbtuC4SoAasr/4Whhpdi2YCngkhtmmnp
	zwFFhGis2bIZZkhW5Gg+Xi/VECdjJi7NRB/zYuI4hIR9GUsA7B7EB6IdWObIhYJZCY3En8iU
X-Received: by 2002:a05:600c:4930:b0:4bb:b39d:d447 with SMTP id 5b1f17b1804b1-4bbe2eaa272mr36332505e9.1.1796332891908;
        Thu, 03 Dec 2026 13:21:31 -0800 (PST)
Received: from Nuel20.localdomain ([105.112.213.213])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea281cd1sm2136405e9.3.2026.12.03.13.21.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 13:21:31 -0800 (PST)
From: Omokefe Emmanuel Onanaroghene <emmaonana18@gmail.com>
To: corbet@lwn.net
Cc: linux-doc@vger.kernel.org,
	rdunlap@infradead.org,
	takano32@gmail.com,
	skhan@linuxfoundation.org,
	emmaonana18@gmail.com
Subject: Re: [PATCH v3] docs: kdoc: fix struct_group_tagged() parsing regression
Date: Thu,  3 Dec 2026 22:21:23 +0100
Message-ID: <20261203212123.10853-1-emmaonana18@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <87cxrjbh1v.fsf@trenco.lwn.net>
References: <87cxrjbh1v.fsf@trenco.lwn.net>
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

On Wed, 02 Dec 2026 12:47:56 -0700 Jonathan Corbet wrote:
> That tag is no longer needed.

Dropped.

> This patch is not even close to applying to docs-next; you appear to
> have built it against 7.4-rc4, which is not helpful.  Please resubmit
> based on docs-next.

Done in v4
https://lore.kernel.org/all/20261203211616.10272-1-emmaonana18@gmail.com/

Thanks,

Omokefe
