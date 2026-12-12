Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797090086;
	b=5af4iXhLN+0SxDKpuzZr2uux1931XhPpvuILs11vgX2yksNwttIHQpXPR2TbPhojY+ja
	 B/tDwDf6Tqa4FxfV6x0CTWXpMeLwLYqxpTGfXApsBig+Z2FwK5hAr963Z9MEr1eOGknEV
	 TpZ3QjQVl8vGw3nebozNvF0sdvkvq9E1OQVYrQiwKRbxDyrUGwVNXhvNYPPt3VfQxISze
	 1+Gn8yb2nvFt2VKeCYJB6w7KRlx/Gv5L2wZKLWCm4HflNhWJEqzvpGC10m3O+0trbjTi/
	 ICLJcSihHGXeEeeX+sqOP1sd4zNJYxprxSf7aWB5bKY50RAfwpnCnlu+cY6ufaal2lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797090086;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=G3VtjAPHn+GRAKK2tNPlKhuiYTgjbS+rl6KynqPGo9U=;
	b=TyMxdJsAyHW4qBlHZntz6x9bJYLpDDQ5rKR0n4vTLfVFGrZFKXUtvMChTSnvRJoXMpGB
	 OsHf99APJRXt0FCLsWQ7uvoH+Svae6vDNojFMq0NArd1agZ5b6ycIguM1OnzAHm2GANyQ
	 3aMAItvS067ZHn4jPEhRJeXtEFlQzBXkNTbYRRfSF1/5wJMNnNH4RPvFTX53EVQa5r1Od
	 1YPhDJ5/DlcRxD/BnKeqD4UVY8lClSKHJjtSFzEo+4NmFGWif+WVJHVeJjCJO+qrvfdFJ
	 EWRoiS+Onpnh1rUvsx5WgVv/PctrQVNdKKq6pwWWhpaQ87ltZ4P/Wt7My6Z1LcBmPmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=00kyxeqR;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3170B606A31A
	for <linux-doc@vger.kernel.org>; Sat, 12 Dec 2026 15:41:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3170B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=00kyxeqR
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so14583865e9.0
        for <linux-doc@vger.kernel.org>; Sat, 12 Dec 2026 07:41:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797090084; x=1797694884; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=G3VtjAPHn+GRAKK2tNPlKhuiYTgjbS+rl6KynqPGo9U=;
        b=00kyxeqRKxsqCG2QslhwNG4zICaA8rVkp4GLFG7Npxvu6arejwmtPxcZGd55SN9kge
         CUTjmwnl2jIuSatcTfl/CS5G7UgdLUlu/aTkVD06JMKv2gTJWPJT7RoDkOwwrOezz5d2
         W/f8jY0NM0fbAxDFRbnZLyBvTILNCyIUZr5QoEh/NlLqmXni+Pikv7Khln01gN1aeoJT
         H6S6IVJBoDYGo0+/g9cS7Zupm9NZpGcmXJy4uJSbkn5SLHLDQ5nppbH6qpE6nu7rNcXC
         QdGFIkGZHpJ7/OBIHSmi28ek5FR9IoHuEEgnhhntgcrl1uwEteLwFa3ci6uwhceP+gNx
         OV1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797090084; x=1797694884;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=G3VtjAPHn+GRAKK2tNPlKhuiYTgjbS+rl6KynqPGo9U=;
        b=JcIWd9kxZiSdoCc17SPrLBYqtmjhxCwFvOeLI0x8jRqFwn6G2jnJ9RboLgZrS+nD4c
         TLC+t85dezm6YURY5gKVQFqzds4RSlF2LRfIf/E+6PYtI1lYOiFD9osdnLPZmWklgYsq
         SzW2gXDnjMoHxGMWCQFrYJE4K53EWJNw9dTrGWWaTOx2bQxLFtw9nbjMohCP74Qjl1P1
         DpEpezOzdgFEkMFLVf4tDZD0eEsbmAA+7CBpDzxYVRhkHjaSZvej88JkifjNliP9HPtj
         yH03qhM3KITjUHr69O1DHJt6/rOnIsDYyYFpt31w0asrIjc+bPEHhjhLYukmXXeLNf+k
         E2uw==
X-Forwarded-Encrypted: i=1; AL+hErG0dPWSGbEFGeduz4CQF0Trtz5TRutr/DsTw1WbA5whV2jGrOFJnRfUzlM+uc2/rme9u23XeD0MjSk=@vger.kernel.org
X-Gm-Message-State: APuU4Z9jZWP5n1CpAMWqvWxKHlRG1FKVE03HLxCD11TomsvK/uOZHPwQ
	K//1VCC0Qc9PRaF+UDw6Fzg2rX5v1dqWt/8EE8fO2B7ufzTByWkdjX+a
X-Gm-Gg: AZFdTZfayGngMPCXgj7hIrRCDKSDCl5Lw+Wtg3OJKDLYAwDLa20O227K78elV1cuGAP
	uCo1TaEpfvPCU07IlQ+QKMIXb3LWpCKCxVm45rfXo40WJo1SarLhiEkf50y/WbSSXmotCtIXtz3
	OVi50j2A5xkj8DC4E2DccPS91XrV4bt1/Qf5CTLFkgz+XNGR7Cn/jaa7QybZpIE9uPkFh0WqF2f
	w/ii76YUR9p84AMmulrfjTV34nbc2XRiAGiQhmaOKWxLbRrWeEG1nLNF9lfbMhBc6iNuC5xcp+b
	KCLFaMHjdlrzuGH7tmr3MgCB67UG8KkRR3+WegjrHhHwJgx/FzhodEUI7GVrj8fQRg4Z3G/vMK4
	w7Dse4E/EpWqzOISMavJ01MXGerlJgrn/kvMIWSFuiS5NcT044X9qVZKWcCWBSc60J1gIImQ0oT
	qhGU2aG44viQaqn1juCefipoqOYIx+HO9o000/wqZcuUycfzQQbZoW07SSMRVNiqoE6K4D7Zrqu
	uidTliMuWU5OZeTIkU40xFWlL0TwNnYk58mcIfK4J51podirrS/u0tbRCfvDz69BwhgrXgizW9s
	amuK8s1YgwvC/LxAyRtivm9m83A4zJbH4YLFSQtGAwuKpMzaX8RvyzOHnjKq0n6CRD9PW4F5BXD
	2hop9cQdoNCHBuZfFEHlFgQ5UvVk1cXIzFOwuwFpGxQMFXsSaplFqvA==
X-Received: by 2002:a05:600c:c4a6:b0:4a1:f720:74cd with SMTP id 5b1f17b1804b1-4bc368aa081mr28259435e9.24.1797090083671;
        Sat, 12 Dec 2026 07:41:23 -0800 (PST)
Received: from [192.168.31.84] ([158.47.184.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27beed39sm170466585e9.1.2026.12.12.07.41.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 07:41:23 -0800 (PST)
From: Vladyslav Karpenko <karpenkovladyslav227@gmail.com>
Subject: [PATCH v2 0/2] platform/x86: lenovo-wmi-other: Expose fan sensors
 without Fan Test Data
Date: Sat, 12 Dec 2026 16:41:22 +0100
Message-Id: <20261212-fix-lenovo-wmi-other-ro-fans-v2-0-99106e414897@gmail.com>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/z2N0Q6CIBRAf8Xx3HWBodlT/9F8QLwqieDAKOf89
 9C2Hs92ds5KPDqFntySlTgMyitrIrBTQmQvTIegmsiEnVlOGaXQqg9oNDZYeI8K7NyjA2ehFcY
 DrWVZZiJvxZWTmJgcRv/IP6of+1f9RDnvzd3olZ+tW45/oLv3X9EL5TxLi5xxlgGFQbgJzWCDF
 s3itQiMFfduFEqn0o6k2rbtCzU+LDTPAAAA
X-Change-ID: 20261211-fix-lenovo-wmi-other-ro-fans-1bc993a6fa85
To: Mark Pearson <mpearson-lenovo@squebb.ca>, 
 "Derek J. Clark" <derekjohn.clark@gmail.com>, Rong Zhang <i@rong.moe>, 
 Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Armin Wolf <W_Armin@gmx.de>, Jonathan Corbet <corbet@lwn.net>, 
 platform-driver-x86@vger.kernel.org, linux-doc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 Vladyslav Karpenko <karpenkovladyslav227@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797090082; l=2202;
 i=karpenkovladyslav227@gmail.com; h=from:subject:message-id;
 bh=4Kat7SoZT/9v8AoxU/Yrmd/hCnWXF9Q9mv9f7zcdUuU=;
 b=x9+uLFUbzDjniXejdYIjji2oDem8l9cz6cw4F9n8YAfI/I0HhiJSACQDvqJFGKtRe3hICPpXB
 pB7gOZyNpwaD3owPzxExNiLm5Q7kghUYLSY+1LnTyvDmf6wqOLD2YXa
X-Developer-Key: i=karpenkovladyslav227@gmail.com; a=ed25519;
 pk=w7IGqmD9QlFJxWxRLOSj23do9QEIuVMCQHSHtzenNJI=

This series enables read-only fan RPM monitoring by default on Lenovo
laptops whose firmware advertises fan channels in CAPABILITY_DATA_00
but does not provide LENOVO_FAN_TEST_DATA (such as Lenovo LOQ 16IRH8,
82XW, BIOS LZCN45WW):

1. Define LWMI_FAN_RPM_INVALID (U32_MAX) and return -EIO in
   lwmi_om_fan_get_set() when a fan RPM read returns it.
2. When cd_fan_list is NULL and expose_all_fans is not set, probe
   readable fan channels with GetFeatureValue() and expose working
   channels read-only (clearing LWMI_SUPP_SET so relax_fan_constraint=1
   alone cannot expose unverified fanX_target attributes).

Based on pdx86/review-ilpo-next (f5982feac39a).

Tested on Lenovo LOQ 16IRH8 (82XW, BIOS LZCN45WW) with an equivalent
v7.3.6 backport across default, relax_fan_constraint=1,
expose_all_fans=1, both parameters together, and sysfs unbind/bind, and
compile-tested with W=1 on review-ilpo-next.

Signed-off-by: Vladyslav Karpenko <karpenkovladyslav227@gmail.com>
---
Changes in v2:
- Split the U32_MAX -> -EIO check into a separate preceding patch and
  label it with LWMI_FAN_RPM_INVALID (Rong Zhang)
- Rephrase commit message to describe cd_fan_list NULLability instead of
  emptiness, tighten the intro, and drop internal EC register names
  (Rong Zhang)
- Drop " (RO probe)" from the visibility table row label (Rong Zhang)
- Change dev_dbg() failure format to "fan%d read probe failed: %d\n"
  and trim lwmi_om_fan_probe_ro() kernel-doc (Rong Zhang)
- Pick up Reviewed-by from Rong Zhang
- Link to v1: https://patch.msgid.link/20261211141553.762523-1-karpenkovladyslav227@gmail.com

---
Vladyslav Karpenko (2):
      platform/x86: lenovo-wmi-other: Return -EIO on invalid fan RPM
      platform/x86: lenovo-wmi-other: Expose fan sensors without Fan Test Data

 Documentation/wmi/devices/lenovo-wmi-other.rst |  5 ++
 drivers/platform/x86/lenovo/wmi-other.c        | 67 ++++++++++++++++++++++----
 2 files changed, 63 insertions(+), 9 deletions(-)
---
base-commit: f5982feac39a9181dfacf83bd3ee93b6ec79c14c
change-id: 20261211-fix-lenovo-wmi-other-ro-fans-1bc993a6fa85

Best regards,
--  
Vladyslav Karpenko <karpenkovladyslav227@gmail.com>

