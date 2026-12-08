Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796761349;
	b=TK/aEPYYPlwhLi2msQ4WltU7MLFa+J5b5HxDxfxFbOsxSTpLaRbQ4bz/c1yU4ISX7ISj
	 rKGk47n87WBe5Lv0bRVXwlxzKUYHPLFcC7vxqJsDJp5M0Tz5+Ynm9dSurtjFYw7n8Tuk2
	 xzE109fIcNqjmCvLwF0DtolE8TUO19dqguTiuNYA8lt2HablTdbQnhqMMRIi1GEY8ztlB
	 IW43hg9BxBEyrE4pfYyQuathPEaTVnBHofjwopoV0p4oI3zOl5rkV56eJoLSZB4buYbZf
	 4apxPYKZP4jT8hlzojUUmWqXekwh0gxP7qaN3cVMac0iLYh2mB0OvWEzddnqCL4riPA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796761349;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=djTnao19XRm824LjRTU+ZyLaSXb0HMFOukc3mHBAHJA=;
	b=eMq9MCmZhzIfaDu0My51zhd2urwQZ6KNg0ff+AzOzZLqJshbkVBU9CYRCetrB/Oq8iPY
	 qAW/MvHUuOCa3PvtQoOCtc5Hx67liDjNUz/LlOPTqkZqU72pARSC0KXDdyh6PHoCUDQ5I
	 uMXPk+CfdcnPXliDQlmgax9sUlex9SAxX0IeSyw/79s+G3oWXBFQDD5LD0iNHQ/+nVgnF
	 hz4XY9e7krH9qdDBOC25KqgjF9z3eAj2U2/jSDN9ivKDyP0B9qnohRA418zSCMMYFLZVC
	 Gg6BclOBtKo0ZwpjLRFSWNAbtfzqQS7eUnZ1PECsXVQHEXnF8vLo/Edd8hcVdVsXTjg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PMZyefl6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE3BD606A31D
	for <linux-doc@vger.kernel.org>; Tue,  8 Dec 2026 20:22:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE3BD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PMZyefl6
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6b88d143160so218844a12.1
        for <linux-doc@vger.kernel.org>; Tue, 08 Dec 2026 12:22:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796761347; cv=none;
        d=google.com; s=arc-20260327;
        b=fH/nbk142OUuOWoMZ2i3pxwQXW+dz76ZYt5GhjHmx/Rq609dVYFmRkF4FwKRCtTjA/
         /fet3EWthk4k59Gqmb3ub3027zD1IGKwKJlXYQw0PgVNJ/gPJDlehYA7E7F+SW2zMnWk
         l9LJX3npomOCUyvagtnQhuSMRiVrvWwDDGgu4R4vpayA8Sp3fKmNa+W3PGazY2aUVT14
         fpQSZfTQfN8Fos+NtmWDiWW8FAnYmO1RML+kcOotLPP5+1r1pX14R+BfUBQoTJD5fUwZ
         yvnzelw9O7PXauwWPSoqVolZ5qwAS2j7toeIRq8JTvZUjdNI2btZmLMB65aOHY3TJiAD
         TIfg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=djTnao19XRm824LjRTU+ZyLaSXb0HMFOukc3mHBAHJA=;
        fh=ZbonjbzJJsFV/lWPP+WlMJ1nkxs7eEVT2jwfomzjfAY=;
        b=K46lgTChSEl4ZiVhs7msNqeC5krelKiGShKoEXl20V/ZIROdZps5Q69JI1cRKn53fD
         peZ/wgIoPoXmzo6/3jmox4o8eLrRMafgb426M6Ii2v1gatXuGVuZ+TDDVszIRpiDccAc
         FZJJ9HCsjFRIJmPW4bxiV8solkux7w8IxK2ZOC0jerolGmuBYGf2PtYlbLvFlPyGyr5Z
         S6UKJ4nIgtRZANMKzVikDIAM4+ptQkyqDUmxomv7A2uxMoLfjU63nLlAVsoE3MyHBzHy
         hU6Q8eo+LChFPajMy+vd7XLffi02OmtwtEVZfxXvTPu5c7IiBTYzeVIUQS521AVkaQhu
         2YFQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796761347; x=1797366147; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=djTnao19XRm824LjRTU+ZyLaSXb0HMFOukc3mHBAHJA=;
        b=PMZyefl67od0ZQveW9ukypNrg/AMn4AIjqYP3Y/pvwCUYQBZZE/eOblvca3Kihn/+l
         j1uTgo7HVfs9iAKAiE8Ix9XuGJ1gSlyDq5qhumJeUdGJmcoYJxZMfYOvRAgUFoeqGFTt
         ecyiQ+iQKqCg87Hse4mKk+USlloTbLQAkmf7bJndxCNDD7IiuPMXKbM32RvNmsfJ4wyq
         R4o7pObF2GqjmC/fMw73cl0DWD9s6uJw+WLh3tYrUrP7Fr0xRI0xNGLRm1iJuNG2veZ+
         MAbkwKARK5wzYc0coD3CaPTQJdS8JN//co+Ln76gXC7oGlCoS3GOic26jgRkftXPxji6
         6WLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796761347; x=1797366147;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=djTnao19XRm824LjRTU+ZyLaSXb0HMFOukc3mHBAHJA=;
        b=Azly2l+qcwaEitH+WKeP8sFsKProyTb/LSEV468kMfx400BKkWEitK5uTp7r2hbxec
         TuPt6gTudAAZx3dpEnsuf4ft4xRbEfG/Z4JoyLow0pLiKlWJ+mipBO4URq1zFwmgQVoZ
         62/y3yQ6KLFGs4vCAxaiRKXnt5khcvs9I8KyKAAAu4xLM87q9DwUON6eNelnJhDmto9h
         nWQq5xb1YLVZjVTmpU8eK35DELc5rkIkfrLQV5KAE5mn9XDaUj62P2iBKAYlQnzIHk8r
         7HqK6FzacJLUrKLUrB1/bOG9+APtaJlW5KU04x+pUHcjU6nOaTSlOz0yi+6u1okD9dqo
         JFqw==
X-Gm-Message-State: AB4q+uH36DSZ9TA9c3cxdBB8/hhpvvyV/u+7yN6tiBETm/KEIg6gRXP0
	RC2fuYsckhEmXKQIMylCVM3YoKtUmtuBu+S1E/0Zgr1rDlyhiIsNv6PM/Ur71v8cMVVR5kVZ/VM
	3hsaBaoxHS7n5KlKWwXdmnx58VwC5adkFqHP3
X-Gm-Gg: AZFdTZfM3YZPhG3qb0tV9m+rORz5cHlwatBH36wEjNBdtuj8d6jDA+M46hT7/AOa8S8
	j4NBhzLmgLObdyUixm750LwJt8EI+XxxszSeLfQv1GMfpKB36hk7jfmpcBQohaJK0zwGHP6SRjH
	84AS1TCPXFKTjRRAWGeV4+H4nxZI7/Bj8SnzZcKuOkf/pg5aaxddRZa2hFFcJk9ub1bYe7NbsDQ
	XpG4rx8WPJIPEqOZ+vpSmP5BB/32/kotZGmmp6zUaaJeXFeCnKSLPKKwO7XAsP3ctkB5eqkhWda
	JfEc/MSMEbfLopAFhAcbW9iNjre7reLSojRSjZXMwh5CeA/n6/gilGlID1xKFmigfIc+yTN9iNq
	tS+8CGii7dGI9dmLNxsnlYFfCLwSCyBckLyc1/M9Go/A8zg8zWx55GHHAk7Z+hJew3Z7p
X-Received: by 2002:a05:6402:1589:b0:6ba:88b9:71e6 with SMTP id
 4fb4d7f45d1cf-6be65f7c774mr190401a12.14.1796761347095; Tue, 08 Dec 2026
 12:22:27 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 8 Dec 2026 12:22:26 -0800
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: alphanozcan@gmail.com
Date: Tue, 8 Dec 2026 12:22:26 -0800
X-Gm-Features: Aa3M54ryl5Cob43_wJRF1X_xovqIFHBitEa9n2U9AQfHblEyAX_VSJeMKvc9Nq4
Message-ID: <CAO3e+BhNpHmsuB-EJOcDOiQBLodK+GWKtN5M6VrAwVJymXJg2A@mail.gmail.com>
Subject: Proposal: Turkish translation of kernel documentation
To: linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hello,

I would like to explore starting a Turkish (tr_TR) translation of the
Linux kernel documentation.

The current translation index does not list Turkish. My proposed
starting point is a small series covering the translation index and a
few introductory documents, rather than translating an entire
subsystem at once.

I would keep the English source authoritative, preserve
reStructuredText markup and technical identifiers, and review the
Turkish text against the original. I intend to use AI-assisted
drafting where helpful, with human review before submitting any patch.

Before starting, is there an existing Turkish translation effort I
should coordinate with? Would a small initial series be welcome, and
are there any preferred documents or maintenance expectations I should
consider?

Thanks,
Alphan
