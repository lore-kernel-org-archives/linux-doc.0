Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796982848;
	b=fLfvG2qSU1uzG801wyOaWGUAJ2Jr/Qrdio5Oh71UMdrm+5mL9a9Mv+Vd4igZgR/AlahA
	 GG8NsyJ2I5ND6t9jH4275i5YFAerv6PtWDhSFt6jCyy+JGh8MWrWWO0S99Cy6rYbvwLw3
	 P+j/m4+inylHNRLuzkhF7qHNQlRVuehOcL7tjIn0l5YukvzmI4/vQ2GiriP9gk+eYeWED
	 D8FJdk7lEDQg+K8aEo6ADKEMTv3P2D9NzpDbWYVqVD+ac7H2TgDxrC9OUpwm5Q81oVGSk
	 NlBmdwVigDscZdb53dyjASkw9544VsQ6a5779dpUIHRtjstzBHNDT/XK547nl/7V8Zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796982848;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=hQxHeHlFyxoOGoZeANO3TfrV/6aYGcQumUffuS3gj+g=;
	b=jEF3iL+5Cu3tOQJmWTdNQffkb3T61aSviX5/zvAezkoCrdhxZ+pXt/ja6Td+tmTDYaKE
	 nEI3Bt+Ke11Os0wNjAsQQHAUZo5kt3izl/73it5m44Jq3aR/PM35zomzf86PbhGtZU4lK
	 KA8AOSRM0TL5QSA0iC2Wmdkw8pBiZk2BrB5886+fKEXTzeSg1Yz2HbMHsSwrU9HF4ajE6
	 HhTObnw4yvnyYcOwCTjOXM8UBJBP1GK5VhM70YoOpzR0AM/dCRek3ms+v7rbmndy8BUpg
	 SaoMOWyy7Ox3LlsJDHuFS197xDcfp+Ki2yXQdwo8sBNC+O5a3luW4HFzmWc9O7/GTjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lnPjf4UC;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60D29606A681
	for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 09:54:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60D29606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lnPjf4UC
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f02b9c1f6fso3012355ad.0
        for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 01:54:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796982845; x=1797587645; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hQxHeHlFyxoOGoZeANO3TfrV/6aYGcQumUffuS3gj+g=;
        b=lnPjf4UCBitLU9Dx3Mc2CBUQSShCyRfjSSsAnPK8PCMk499PpM9ijhqAAW6ZJsh9ma
         8UutNcpDCaB01QBEUOy5w9iOT6fPhYWHnoK8fse20VXpCdhUJutPguV2YUGkIIF+d1TQ
         2636HLLowPGNlX1Ah6r4RcuJVYQSQoegM9Kkd7KnWedmli6j4k0kIegC0ofNr5VZZooB
         9lK+O48YOPpfugN3NgM00QTxutREiy3XasgHz3/lwkwImP/bAk54mNtnyFzwR0WpxIVG
         ywBFC++x4dc9bEtCDEcAQ4S2rwYWdpIqAoLHUf8Jp2ftdphlK9Cno+BVo5RIJkh03Iol
         a9aQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796982845; x=1797587645;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hQxHeHlFyxoOGoZeANO3TfrV/6aYGcQumUffuS3gj+g=;
        b=OyRssCU0cnkbjI8eJl4d2pluHSvprBrJkAk50GGl9KKnVWHvHi4GDMBx8W0jKgcgTU
         nTnCzL3icsdUcOj8Cwap59/HzZQIU3BS35Gms5k3Z1T5AI4QfthqhhSZ9zodz776Dx0q
         Xg+bH7V1H4rDhrTqmqSYyZ3gJha6VruP8K0DwBQUES9JiPlviPkUB3lhZA9UI27WMwC+
         A09oXOyErx1xZhzS4akK3Y79SLSA+lxjkdBP7v3yOgSzmjdLEb9jUcwd8anYiDoD4SOB
         u3dv+X0oiE5/0qtObJ026bN3K271aBVuqyqbuvZ4ggSH2U2cO+4Y9JlcdTZFdMcbCYyq
         afEQ==
X-Gm-Message-State: AB4q+uE6nu1Wl1xhGCpacGdDlkRwqYuZ5EIVvkd3VKYMY35FcYF37hpB
	WB7+sVXZthw3Cy4JL/waWJqc3xdYizewUXJwq0xmXMb93m/0gkXr1k6+YJSMOyqPKIM=
X-Gm-Gg: AZFdTZdDcLzezll3fd2xCekaKjIDSuLvQv/C67IkRqypNEi1Tun4fBZr+BQZrmJWn+S
	E5rixCmUtnk3HIbR5R60xz43XDRkxbPYy48enlDGYOuPxLRZlWY0kOf/BcecBBDLgnH5hAV1yl0
	FoLSwot6Yw6zlNSiDSPUYScVNd7yRVd3bXNJtrRUeHA0UHixssZ0Eg/qxc/86oiVpppt1bYeFV4
	CXMcO47c6Qnae+QFu5rrGEvr5BbAk5dUSkLPMhUI9xW7UlP/xH+A2WHDx2q5k7fJ+HwPjh90Uyc
	YfzVlJFi1UD8bC1Mm7JIKXqRxxUQ7pfJ3tbPg5P0wirhF8+iP35uhE2BSgTHIdAUpYK1ap25vsV
	0yfx6dSn/LL8UjiAmdqvMvayALLl3i2ynDCse82YgHXHkAHUbvvcLHXDzhB/2v0YyHf9zbjugo/
	+JpI7A2vtY7+SlyjanmUaDSihZwDJP0b6M7cNNn0FT1nxkBehKlH8dbzzHLiqL6GRShYAsTselZ
	xyNhAtbDQVfzw4JCIn1GTvqCxFYpdLjcf4eD1TKCU0Juo0ugV0wa8UMb6h30DghU4POub1fXzw/
	6dgpJ2bD1Pzda0IrJwaYVp0v4YjDXnWElzcl1adLYFA/twWTzxYrQ33IxzdjHvpoi0LpqVgQyaa
	oLpolC7k9hocDL8XNeZLW0rQLC5aCx5nrP4I=
X-Received: by 2002:a17:903:1c3:b0:2e9:528c:b9ea with SMTP id d9443c01a7336-2f486b755b7mr7116935ad.11.1796982844570;
        Fri, 11 Dec 2026 01:54:04 -0800 (PST)
Received: from codespaces-0b46bb.ktkhmpmw22vebpok31ngjx2qsb.ix.internal.cloudapp.net ([23.97.62.117])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d990f52sm13549745ad.31.2026.12.11.01.54.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 01:54:04 -0800 (PST)
From: =?UTF-8?q?L=C3=AA=20=C4=90=C3=ACnh=20Qu=E1=BB=91c=20H=C6=B0ng?= <bobitanoshi2014@gmail.com>
To: linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?L=C3=AA=20=C4=90=C3=ACnh=20Qu=E1=BB=91c=20H=C6=B0ng?= <akirasumeragi699@gmail.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>
Subject: [PATCH v2 04/10] docs/translations/vi_VN: fix submit-checklist title markup
Date: Fri, 11 Dec 2026 09:53:27 +0000
Message-ID: <20261211095342.53762-4-bobitanoshi2014@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261211095342.53762-1-bobitanoshi2014@gmail.com>
References: <20261211095342.53762-1-bobitanoshi2014@gmail.com>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Lê Đình Quốc Hưng <bobitanoshihung20140502@proton.me>

Restore the section title that was overwritten by the previous
commit and make the over/underline match its length.

Signed-off-by: Lê Đình Quốc Hưng <bobitanoshihung20140502@proton.me>
---
 Documentation/translations/vi_VN/process/submit-checklist.rst | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/Documentation/translations/vi_VN/process/submit-checklist.rst b/Documentation/translations/vi_VN/process/submit-checklist.rst
index 9a309be795a6..83208056ba58 100644
--- a/Documentation/translations/vi_VN/process/submit-checklist.rst
+++ b/Documentation/translations/vi_VN/process/submit-checklist.rst
@@ -1,10 +1,10 @@
 .. SPDX-License-Identifier: GPL-2.0
 
 .. _vi_VN_submitchecklist:
+
 ========================================================
-=====================================================
+Danh sách kiểm tra khi gửi bản vá (patch) cho nhân Linux
 ========================================================
-=====================================================
 
 Dưới đây là một số việc cơ bản mà nhà phát triển nên làm nếu muốn bản vá nhân
 của mình được chấp nhận nhanh hơn.
-- 
2.56.0

