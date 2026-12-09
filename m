Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796798208;
	b=nHe9p8Wx7zEijl5QGj+ubCjIPkSDrs/70SkYsTP3s57C2fqDwvwj9QoDp22596azT9We
	 AEs6USWRdiI4NanpBWEDrya2C6BRpa4746HpzwJBuQy6YZ1deJmn2Olpddf+pBxf4/snI
	 EV19CJvezyv/MdN3OAsWsf5rDoxmZbUTDUwX8bTsjbK6si9jlRIYR1RP74/+GtIsOjwXI
	 ON4JZrWA9w1sp1WQAFbJ/gQs3xXDrGfDeQJ/mZoJuwRR22281af/WNoOSWtxQ9eWjHcem
	 B1Ix4oamlf0Y//eioAMZY0wMTXmX6JwTetqb7SdQTFMRU0xOQE5JtgFP/Pa+UQRwK2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796798208;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:To:Cc:X-Mailer;
	bh=yvY3QvBXJsZ9hoCaufQo3QNHIHdgOY0WEhNtTriI3j0=;
	b=I3eYn8fnFk0mSG8juvESZSvCFC50NxiarvX2/CVteoBgkuVjwcB3ba3uJLBVkeOPU2yF
	 LoWyo2JD/UmzInRJahHLYl1LYUj2Z4l7PAc6vohLjoRVkMOruQf4jGt9nDLOS+7wTSMD6
	 5+8cKBV3gr5FkOreFeKGU1zbsRHqiYQ+rMyM8x0C8UXrxP/ggG4rlOgAqo5TeD8c9IDiW
	 LMCgc6EH/tjdY8RYZJ59vgUW1QYxIOoEA/FPMgX2J2OTbw6IwhxTFkU5iaSm5gmE9UZrD
	 aChu7Pw6yjuNywtfLslWUS8xzouxZOy4uCTqDPvJ2sno3BfVxegoAWLYpNoPoPdqE5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lg3HUaIm;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF0B2606A31D
	for <linux-doc@vger.kernel.org>; Wed,  9 Dec 2026 06:36:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF0B2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lg3HUaIm
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb6886d30aso4374265e9.3
        for <linux-doc@vger.kernel.org>; Tue, 08 Dec 2026 22:36:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796798206; x=1797403006; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=yvY3QvBXJsZ9hoCaufQo3QNHIHdgOY0WEhNtTriI3j0=;
        b=lg3HUaImKJPIoMbtk6a/3lWDPDIdHCbql1/7//END623VUvvdjowQbhqI2BzCYN3Iu
         1Q9tHdnA8Zuk/r8CJPV4KEATZxTqliwrmAzrq6lypHb10AnqJ59PADxKenjCEMZiBu99
         msFwcay5Da0tWE+g15JNOLjYJAXO4Uj4tc+HZikjFwxXhJ5Jyec6sSGoHlDQvq3ZNshH
         /0SgCd68XTeSvScdbXLRpflhJA2ub7XUYfqxEkI1UMDB/Rz5Uj2y8WuzsHjs+dTetLQa
         yPZs64jvWSO+j9+s6mF5EMB7g23g7Zgo/6fzg20v3ACz1nAORTPnyxx9PSg6LtjDTFQh
         PfwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796798206; x=1797403006;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yvY3QvBXJsZ9hoCaufQo3QNHIHdgOY0WEhNtTriI3j0=;
        b=w+yuywW/aneVzJwVVBtPYJST04a+7omVO6iqvYegTNg2gZ3PDTS5vEBHpoS08bxS9j
         et3hhIin7q0u99aAAM5CT8GYJLzFbUfUjabollTEuGhKLTCnKuiDlWAT6Hbw6xu2jmb3
         /CVl9QnZg3XYmyBYELvjzgxVMQ+EhCedYMJczHA7BGW9Q9gW5O05Ku4oX5uF5O/+hsTP
         6lb3gxHb5S+i/owg/6yNLjO/UIULwXldhEyUJQjumhLsryGXlLX06dTkG+y7ig+8rrRj
         rTpzffK0l13uqoW3j+1RMStriZRjI4LontXjKN5eyH7rM/hQnQgdWsMSqSnSGV+V7Aox
         GBRg==
X-Forwarded-Encrypted: i=1; AL+hErF/SwuesLf7iB8zUallwgqslGhyvRZTZuJR4aZGv5y/D/R3p8l/ir9U0ezBXwJjR2hncc10fMsdsU4=@vger.kernel.org
X-Gm-Message-State: APuU4Z90zEXmA3Viu+IDpTh2Wp8Azo8GEo14X4CcQ54/3ggjMti8/Hzr
	dOPcbywYVhjmfU2NizL+b92BxCGVhLV2ZuSb9ogz2NJ9N4hg2+9mZQL4JUhWC5N7xUs=
X-Gm-Gg: AZFdTZdoAWJNKBpIs2PfO6TbeMxEEYazZhz/coSP/uWRRUUznEAOSw2VvC76jkQYUUI
	Xo5fJokA9IabJq1YqD67CDe+E7d5KBzlAJFJA+qboLsjw9wQNVJnIDxnIiewlzYB4a3G0sLqcQj
	2BEn1BlosndEHom6EdQkRFJdMXymUqG//EKro0fj70InNODbVhD4bKqJcy8jdLZafGhs5TDCoBs
	HBs9YK1bQaQXNM1CIGpRa4BL5k0zZjRj0QcTc//geJ4Wn5lh2boBnoBx5XTsocpEp4M/pMVagTS
	MA6lOSz1WTe+gS3EwvU3eXNhLzmdbpkCG26vyYDFkQm3n0cFQWN6zlGGXu+r92cOIrUqEA9Rcl0
	/+cMrWyxpPIa3Ln5g1+p1UxssvOGyKx2iNrxCzIInZm4YONwtMLVIiqMhe54DB39rEQIYd2qd5P
	r3Jf7UKMdUEp/JhLpCyuqla3LhpBWpjgr+t3/7nuUhAk1lBi25pO1r0YzOEkilUzqqc3gmn+6sB
	PuQfpVn3zeWLxmLl9z/ymf2gZh3ChJxUMwi7pvZ+eGmX8wMKQmmCaL+daVakoxiEA0eZyHLmLuf
	r3Ac8cujMwUaDnB8wyWHnvRN0za/u/bhL5YsoQ==
X-Received: by 2002:a05:600c:8285:b0:4a1:e672:5721 with SMTP id 5b1f17b1804b1-4bc0ed2277cmr31815015e9.13.1796798205793;
        Tue, 08 Dec 2026 22:36:45 -0800 (PST)
Received: from [192.168.66.14] ([95.179.249.152])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029c81365sm4133837f8f.52.2026.12.08.22.36.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 22:36:45 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
Subject: [PATCH RESEND v4 0/2] drm/vkms: give every composer user its own
 switch
Date: Wed, 09 Dec 2026 07:36:36 +0100
Message-Id: <20261209-composer-v4-0-ca5df3773e80@gmail.com>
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
To: Louis Chauvet <louis.chauvet@bootlin.com>, 
 Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Melissa Wen <melissa.srw@gmail.com>, Oarora Etimis <oaroraetimis@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Liviu Dudau <liviu.dudau@arm.com>, 
 Rodrigo Siqueira <siqueira@igalia.com>
Cc: dri-devel@lists.freedesktop.org, linux-doc@vger.kernel.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2

The composer has one switch, shared by the CRC reader and the writeback
jobs, so either of them turns it off for the other.

Split it: vkms_output keeps a count of holders, and a get() raises it while a
put() lowers it, so the vblank reference is taken by the first holder and
dropped by the last.  The CRC source takes and drops one per open()/release(),
which the core always pairs; each writeback job keeps its own record.

Patch 2 keeps the lock over the frame accounting and the queue, so the state
the timer read is still the state it queues.

---
Changes in v4:
- vkms_composer_get() returns the error from drm_crtc_vblank_get() instead of
  a bool, and vkms_set_crc_source() returns it, so a failed take no longer
  looks like a successful open followed by a put() with no matching get().
- vkms_crc_parse_source() failing now returns before the composer reference is
  touched, instead of falling through to vkms_composer_put().
- the kerneldoc of @composer_users no longer claims a READ_ONCE() that patch 2
  removes.

Link to v3: https://patch.msgid.link/20261119-composer-v3-0-dd470a820303@gmail.com
Link to v2: https://patch.msgid.link/20261119-composer-v2-0-a935e9bae6be@gmail.com
Link to v1: https://patch.msgid.link/20261111-composer-v1-1-9d5fa94656f8@gmail.com

---
Oarora Etimis (2):
      drm/vkms: count the composer users
      drm/vkms: queue the composer work under the output lock

 Documentation/gpu/vkms.rst            |  5 -----
 drivers/gpu/drm/vkms/vkms_composer.c  | 39 +++++++++++++++++++++++++++--------
 drivers/gpu/drm/vkms/vkms_crtc.c      |  5 ++---
 drivers/gpu/drm/vkms/vkms_drv.h       | 29 ++++++++++++++++++++++----
 drivers/gpu/drm/vkms/vkms_writeback.c |  7 ++++---
 5 files changed, 61 insertions(+), 24 deletions(-)
---
base-commit: 97429bac371273886238bfcf63d78e7405cacb46
change-id: 20261111-composer-cc9620515bcd

Best regards,
--
Oarora Etimis <oaroraetimis@gmail.com>
-- 
Oarora Etimis <oaroraetimis@gmail.com>

