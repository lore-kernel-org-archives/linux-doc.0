Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798052921;
	b=oMTkkZ9lmAtm85XykN6VMhn913eCBLgwC3dAvhSzCyCEu/TfL9aYYfbltUaATg1X8kxA
	 dj0UJBInsCUu5GwNI3T3fF+5LdoltuW2DIW5fqnCYqUuxKccz1tbzy66cu64BWOHIKtkG
	 0KNdUM/iNqOQL2P+dnv7viXOQjCWWmFH2UcUIRPhZ+3HNrHH/yqhZF2nk2bMNDw9EKqVk
	 Ys/nK4JfQmf6gW/A7QmY9ELUG5LzViLZirb2wE2KnRZYoiDRPvcqn5GHAKMqz8ANNeh8s
	 eM/oGW6e6pxJsaJzaTjYiYAMFy6iL/ntwo8Od9EMGVM55lnA+bAaLvwvWXWqgybr28A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798052921;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HK0fin5RrICFFXt6PW8ntMpFDXFm+D4SQ7wUKmF7jPw=;
	b=s9rZo0Y8gqJuECMzUuigO+YQiRwhqkDOC6FcRVkxUHzxgepcO47JMUMe+5Sbb0y5RUui
	 wKEoCGv9ZuP3zZEjVUG5gnu0x/dkdxELvqcV85bb/ddZmDFNpCav3//+PokT/idCNl+Wp
	 t6nTZvQPVP7Xmljkb/1RSJcz/NIcZ4oynjOdp0yFrQNTT9SPRY5Q7dFMvmiTdXion8yUV
	 GBr6aijm6OhNwWcuNq4HcCBdtvrdmjzPFsHE+TdwuyMp/1S+Pb3bqc5HztTRU+P+GAai6
	 VmoIT/rUKmEGCUXobyztOzwsay2aMB/kBL947D2xC+lgSbvRjSJAeMPotDFIlf22UcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xyd2VZPh;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3B14606A31A
	for <linux-doc@vger.kernel.org>; Wed, 23 Dec 2026 19:08:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3B14606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xyd2VZPh
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4efb90d8790so1444156f8f.0
        for <linux-doc@vger.kernel.org>; Wed, 23 Dec 2026 11:08:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798052919; x=1798657719; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HK0fin5RrICFFXt6PW8ntMpFDXFm+D4SQ7wUKmF7jPw=;
        b=Xyd2VZPhQxUtQ4vH61a7U3lA6V94yU0VYunNhme+QHKk8apBfkrYwoPBYpM41zpDwV
         PhROj8U7fme4xsZhY1FOl7XsaF0/DzS1t4oHmCLfF+zMy8W/4sY9D8wB7sa3HFR/cezX
         00IVK2mMckbl0N15nqMMBaTsLMK3IFsEfPpnIaoc9PGeCuPctRE5BJ8rdrgZPvLCVyCu
         ud8T/9bhRIObkGJms1TW+3zoShZP6nRMPoHf+T374uIdr/hiNjjJZwyV7CBgee4Ywidq
         d3aacFilZkENftXU+FYhreiZF3QU1CCE46uQqPlU65OqDLWFcRIwtviKhICpCasWN23j
         2MtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798052919; x=1798657719;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HK0fin5RrICFFXt6PW8ntMpFDXFm+D4SQ7wUKmF7jPw=;
        b=kBUYO6o9QsribgHatgr56Gn8Bluzx9tZGMWu50xAMsoDQS9w1zxeBa/6GfyyJsb/m8
         v9/TjLyKbgVrA4bipVO1QLxXFJ53IOcn0/vMHlgOA5o4diQfACQyJiEexiFlXHT4AXzf
         MtlwBsVJW4jSEY6CfiaryoAqhv6NbFzkvAC6toD0dZmTld+z3HNsp+5xS1LaXcZvmRNf
         EIk/PNQLqV4n0wV/gOgpOlNUH17XpVhDNnCzJYU2x41WNzdUreBWyDKApq2uU5ExQxgt
         kvL/I3GPHuw4lQGavwNJo1LtSDWrAmFAKX9RbNQ0jK+0hzZgRaaCnpKrAlRzU7+JRPQ8
         6pNw==
X-Forwarded-Encrypted: i=1; AL+hErF37vtvCDWWAhkYtNeZ0XBJL7AyGtqJaLQJH1MkRWX2zfl5n2A41TVEkHryqpykX3MKkWfIEU5SOWw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGowvC0PPFR27dNrWV+7BTX2cPTalXr8UBAQ0brK3EnYQ651een
	TBlzUveDQaOJyySCaDg3g/fVE5JlsjzDs8Yb0Z46IsOC+TLvQkywyyT2
X-Gm-Gg: AZFdTZcwK5UXGekytM+OJA7T7ifJU5txy1cRbC72cwN2EZTYjejg+1jwuqXRDS0hKZy
	SqSIAVURQrlHYJp7V4+rv1IocKQAtcHdUFW823uMd/YgRbczDesPmn/10p8kSvBpyqn8eiDaKPd
	PNEGA56qca1R4ABQ3kBkgiePq80eDn4gbecUYjhcHH8sYqniwiEEB8l7yzOUPOkaUuCF4ioJEHj
	qyQRbhx1kNaRizxBM2nPtReRIcRBK4CnGtxBhwICghXbNU3HYxI60h4klcTu85JDQOu4Z71XpcQ
	B63V8Q9o2gMTW0/iPCUa4F1JjVt3gxrd3XojNCNRj0y8I2fmQff72JJ5FB2Ci99YaAQ4wlTLdWs
	/aILhcC+8dDTf0immHrVKHWfXfyyxQEV1UAV8sbgvPYhqA33ayrhcDLUlzlxvJME+9MlmmDu4/E
	pvcFIKW2kdfYwdQ4QQlJuDNtgw9YgcG530ic/JibL+bEZbEvDFG5AfVewVIUA+U79VdnLQxEqFd
	nYX08Xockzm+WnKbxxNKmL8phO5gghnQxoevqbLZW43AjV89sP2De1bCu4boG3c32lerV6BpqTl
	BHfHwJoaPKCbXPMwdMSIudsGF11IjDSgKR7wpOg3BEUVepjCsMtXAuElrw4Vx84DM0nSVYckqlu
	nw0GVkZwG4jWJQ1ORNtybezDuzDdRPYTG
X-Received: by 2002:a5d:6608:0:b0:4a6:bc53:246b with SMTP id ffacd0b85a97d-4f00dc052a4mr9954546f8f.30.1798052919009;
        Wed, 23 Dec 2026 11:08:39 -0800 (PST)
Received: from lorenzcoder.home (217-149-162-234.nat.highway.telekom.at. [217.149.162.234])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13e47cc58sm7632121f8f.36.2026.12.23.11.08.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 11:08:38 -0800 (PST)
From: Lorenz Barta <lorenz.b.barta@gmail.com>
To: Thomas Zimmermann <tzimmermann@suse.de>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>
Cc: David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	dri-devel@lists.freedesktop.org,
	linux-doc@vger.kernel.org,
	Lorenz Barta <lorenz.b.barta@gmail.com>
Subject: [PATCH] Documentation/gpu: todo: remove completed drm_simple_display_pipe item
Date: Wed, 23 Dec 2026 20:08:34 +0100
Message-ID: <20261223190834.102319-1-lorenz.b.barta@gmail.com>
X-Mailer: git-send-email 2.53.0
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

All DRM drivers have been converted away from

struct drm_simple_display_pipe to regular atomic helpers. Remove the

completed TODO entry.

Signed-off-by: Lorenz Barta <lorenz.b.barta@gmail.com>
---
 Documentation/gpu/todo.rst | 17 -----------------
 1 file changed, 17 deletions(-)

diff --git a/Documentation/gpu/todo.rst b/Documentation/gpu/todo.rst
index a437ae5c71..e6d36f8da0 100644
--- a/Documentation/gpu/todo.rst
+++ b/Documentation/gpu/todo.rst
@@ -29,23 +29,6 @@ refactorings already and are an expert in the specific area
 Subsystem-wide refactorings
 ===========================
 
-Replace struct drm_simple_display_pipe with regular atomic helpers
-------------------------------------------------------------------
-
-The data type struct drm_simple_display_pipe and its helpers were supposed
-to simplify driver development. Instead they only added an intermediate layer
-between atomic modesetting and the DRM driver.
-
-There are still drivers that use drm_simple_display_pipe. The task here is to
-convert them to use regular atomic helpers. Search for a driver that calls
-drm_simple_display_pipe_init() and inline all helpers from drm_simple_kms_helper.c
-into the driver, such that no simple-KMS interfaces are required. Please also
-rename all inlined functions according to driver conventions.
-
-Contact: Thomas Zimmermann, respective driver maintainer
-
-Level: Easy
-
 Remove custom dumb_map_offset implementations
 ---------------------------------------------
 
-- 
2.53.0

