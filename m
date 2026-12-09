Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796840004;
	b=fOcjcXqIlAmQWJEs30yTpAKR9i4i9EcBy5s6Yc8SEPTJL2DoPD/QwL+DOIPJ+PRIiAVr
	 Bro/CKWRExHF/4a307e0yyCsXTfNLYsZFphsqrRGxIKZ7WUq1aAGAklXqIneYd0arSGc+
	 +gmqe6RWM9elrCx1+UKYLvVREyo3Tfr6CncjuTdG1qD50D4jj93Dd4Xf6tiZLTl2KVZ3s
	 T2u2k3UDrBBJMyS5iuEtugwMgsYR7ctsMmKLWyu9BJmcLKy6Resnxq9MnAljAchfBMH5P
	 OIJdurM496iiagDpZiGj5k286/KD0Lotn2fJk1uqwrq5IABJnWubbmVnJfu75gNoz8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796840004;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=/tGETDF2QU7rQV7SPkOmuh9hympKKaMSqJNU/0UD8Lo=;
	b=zNRZcTqHoC4noX7va/h/883nlBgoPYnNXrRurBhJMX1KauVuXn9B1zuMWixww/iwOeXZ
	 PtGMFU/SDmagEh9vzBYwMj/wO9VriyfYp6fiGOTIn37lVwvDBwhZ991eWpsldDz9N9lXz
	 EninGfTciaR1ZyE61fRM0g6eqhHO61MRRY6x5ayR1mgqKBCRk0XtPHFEn/N2e4He5Rw0S
	 kWCdMUxGT90NPN+Dk9P4mcCJD8aJldWSJJqLl6nlCP24yJCP/U7uQ0XTD+6TdyjrYL0V5
	 ydZK3PpaU7jPJgE+SfcEEK8SiCtRdlB0TeHAfjpcs903qHIWRKnVrFIq87Vlu2OGv8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b="vfCzI6/d";
	arc=none smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB956606A31A
	for <linux-doc@vger.kernel.org>; Wed,  9 Dec 2026 18:13:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB956606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=vfCzI6/d
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b5c0d8a835so14443017b3.2
        for <linux-doc@vger.kernel.org>; Wed, 09 Dec 2026 10:13:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796840003; x=1797444803; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/tGETDF2QU7rQV7SPkOmuh9hympKKaMSqJNU/0UD8Lo=;
        b=vfCzI6/dS1foXXSuirL+bRjFZhJi/CWbeBOR8wjqCuv4pt8SLRd8sdyWaq68fIL5cP
         dk5C0iDs0d1R1CO+wpR7ffhDQQIHtLWITS82DTm3JRu23UWKfn2EHpyekuah0cEIe3mu
         55vtA7qDxUZpSGRx7Ig2G2/zNrnKvdE88plqw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796840003; x=1797444803;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/tGETDF2QU7rQV7SPkOmuh9hympKKaMSqJNU/0UD8Lo=;
        b=YwYAMTumDbsvDnLif2myFT4/VWB0Ctdh4m0BgxsTxh8HHdIQFfDQFsWH0U0Zz2w5kn
         h8sud+M4bj/SsswPVDu7FNHxEon4WQa1E3AOoVU0sYzyKiQUDLGuIauFCN5VF4qlQXcG
         czZ65IO+ObgzvKOooQ584/Wm/NRO5G/8AzsBcfvmlrdFkElBYyeRajqUj7+4EaJZ0v/W
         /4uwKUqNwn7eiIzoNFN9PYZZDbqEEk2hP9J5Y+h7jnCdLStcDAFLABZwqFx4HsjoiOF5
         J4X7vHstfBq8/5ydeAA6ds4rnMdZd8abDnho6UnX1j2x/o8kJuhLNdcLESM/x3ApPCbu
         npnQ==
X-Forwarded-Encrypted: i=1; AL+hErFEqxHeNu0PjF70+f9nL7yYi++EDLkcBr++J4AI4thjVonzlz2xDEu+4Ml2gCQ4mGX8EMoG/4FeQPk=@vger.kernel.org
X-Gm-Message-State: APuU4Z85nbo1WREDhe0Z+CNU0TH6o99m3F/9K9QEKCF8T+LvS1yPgUuQ
	m4yxUjMuV0J8rDrbMCaKtIBeZkxGybQEnQaDK9ana5Vg1NbZpRN+w2bHVysoHx04Wu8=
X-Gm-Gg: AZFdTZe+u9gX822gijwaweE6gUm+Yr7OImX9HIH3jEE/HNYkkEQitd+usym6DfpfLao
	G5Jt8sRWdLxSD7T/FWEMFGMVlP2YpSwluEFLP0eb4FoCDX8rTVf/izEz7GMUIPYb4fFumotOGSD
	k2yAnQeEeLScelnmWP9DQwDEoTfTqukiDGeAaiHUeF79Bdts6TKrowiJbHubYb5ndrI0725DE00
	Z+7mw9z2jNhDf0Vn6Oy1a5Pbn4hz8baQKEq9lb5GW3KbpwsFDu1jbsXdpiijD3y/AzvsaXUInZn
	tf5g25EHANHlS60YKFKRZVgMF+poo+jAUBl7OINDYBKJ+Qu+X4JTYLmHFRfOYdQzAkIr3Le+Da3
	7ulxs1EHGv+FShW0y/zWXlBU6iy+/gPBIthxrFrRfFLOQw7olE/H/P1ijSAS4HsFUeOQqDrtdFh
	YW1G26ybs27KPwoD7pey1HdQUwrwm5doBHWE24lTnvFHHQhxMtWuksuKEIUMSYoH9KkfEq8ov+B
	AiTsinaOQAP+rRsjn3IdMneRqJtQ9qJc6yHY3Ql99nV24im8U8u0I9gQ7hcTg0wSu3Y7TSMkE35
	TZ2233C9SVchvVKRIbXuxzWfa7YUFzlGMKLNU95mUDV86wSQMrqXZqrBIyYR8QpoRd8h5IPxMxS
	imk2JQ2XeeawcG5L1/6C3e/5stH/piABezDMatX76Ga1wfYwRS7gvbuZ8ucU/sD5rEWe9lDX6OW
	UlCAbN7vdZy2OeDGNVRo9M/4buC6Qap1dCFB7p5iX0n01+ZnTeQTgpJlgpV2EZOFPl+00OXFYbO
	EiX8ws952M+Y50C1vE=
X-Received: by 2002:a05:690c:a412:10b0:8b5:f570:28a with SMTP id 00721157ae682-8b735a8b025mr14789867b3.39.1796840002774;
        Wed, 09 Dec 2026 10:13:22 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b736668ce6sm13172957b3.12.2026.12.09.10.13.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:13:21 -0800 (PST)
Date: Wed, 09 Dec 2026 13:13:20 -0500
Message-ID: <cover.1796838321.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v3 0/2] docs: coding-assistants: Tell assistants to search the
 lists for an earlier fix
To: Jonathan Corbet <corbet@lwn.net>,
    workflows@vger.kernel.org
Cc: Shuah Khan <skhan@linuxfoundation.org>,
    Randy Dunlap <rdunlap@infradead.org>,
    linux-doc@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    w@1wt.eu,
    sashal@kernel.org,
    arighi@nvidia.com,
    rostedt@goodmis.org,
    tj@kernel.org,
    konstantin@linuxfoundation.org,
    ljs@kernel.org,
    laurent.pinchart@ideasonboard.com,
    kernel-team@meta.com
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

coding-assistants.rst currently does not tell an assistant to check whether
a fix has already been posted, and thus an assistant that follows it can
end up writing a fix that is already on the list. That happened recently
with a sched_ext fix, which was applied and then had to be promptly backed
out [0].

Patch 1 changes the procedure's steps to "#." so that Sphinx numbers them.
Without it, adding a step means renumbering every step after it, which
buries the actual change in the diff. The rendered page doesn't change.

Patch 2 is the real patch to tell the assistant to check for prior art.

v3:
- Only stop when a fix is already pending or merged. If only a report
  turns up, read its thread and carry on unless someone there is already
  working on a fix. Link any earlier report or fix in the final response
  (Andrea).
- Add Konstantin's Reviewed-by to patch 2.

v2: https://lore.kernel.org/r/cover.1796791543.git.chris@chrisdown.name
- Use curl against lore.kernel.org instead of lei, which is unlikely to be
  installed, and document the useful search prefixes (Konstantin).
- Use b4 mbox --minimize to keep the thread small in the model's context,
  with a curl fallback if b4 is missing (Konstantin).
- Fix a typo in the patch 1 commit message.
- Carry Lorenzo's Reviewed-by on both patches.

v1: https://lore.kernel.org/r/cover.1796704776.git.chris@chrisdown.name

[0]: https://lore.kernel.org/r/20261204093507.424049cf@gandalf.local.home

Chris Down (2):
  docs: coding-assistants: Let Sphinx number the bug procedure's steps
  docs: coding-assistants: Tell assistants to search the lists for an
    earlier fix

 Documentation/process/coding-assistants.rst | 53 +++++++++++++++++----
 1 file changed, 44 insertions(+), 9 deletions(-)


base-commit: a0ead7121d71c55e27bf89e312f26903315c3864
-- 
2.56.1

