Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796982864;
	b=nPgob2L68Ipxovw7dVvXjmZUFjd7OiM2eSYrOgDmiQ/f3kQdmjOcFOHrkkKaPL7LqPgu
	 T1YFLJM3MTMbW81VViWXbmTkxwFRJNxogchedjGDXiZTh+KP8Aw1UeH+rT+3rb7h20xsi
	 emf0xc+ZrrEwQKp9HOBkeyCOHJn52ZfQUD7ypGeO+eyxdEshzP3cmBdHY8f2ytAASf6se
	 kSQNLy4eU+JC3zdMMQgtf4TPgzMUsuyJAT+lUA/zeYjti3YqkiL52I6x/uUV8SA417ECs
	 8JGTffXtiaJdHECwa39ksYSKynVDSQ8iU3hAtxvNifm2v/MNiw7BmExrfoP4ONq1lFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796982864;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=JMySeHVLDH33UI+uD6FtwTa/hhloeokxwi4JYHIZSfE=;
	b=KTQigatsvOlX1/NdhrDSsVtW0N7fNjdyCRlLz1rFEIPPw/o0pyNi3R+hc3SJn1YTmfxZ
	 DVlpWxR+0QD8B0e62a9wZbBpcq0rua3qeKksjuCzSpHIv+jyLmgNH/51ckTyk7gOKQF3e
	 RCDVCgTFkaSl91nj56h+JNhtr3FHgPqDE2tOQD2qZIWY8yvmCSM5P62j6lvLG28Qk3ReH
	 KjU/Ijq0DaNzi3zhi2pjwZf3GOJnAY2EMPACK+tZYwde0z59kCso6i/HfWhfsv5qxrO68
	 ZEQSHoQA0oJEAbD5yWWmlxyTAsZCaORUK1p3SzIsIRFFSEujbb0X8HXP1BQpKjyKMhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SrcFDbts;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9874B606A327
	for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 09:54:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9874B606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SrcFDbts
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f0213202fdso4185425ad.3
        for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 01:54:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796982862; x=1797587662; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JMySeHVLDH33UI+uD6FtwTa/hhloeokxwi4JYHIZSfE=;
        b=SrcFDbts12UdX4dI93tJlADmj7rXJ+xs97cbqjR78sujxI81Qp/fc1uA4DGB+jqSM8
         heYYkHgH9LPAyuNP5FzjrSEBzsH0Ur07Ge26+s5bLg3nT1qt3xJ+IlYlzFaChMWsmju/
         AuRI85V+EXfzXmE5if7g5JPIpjhGDplDV29hJqP2NC/gotLWxuc/s9YT6lK/No5sMAMV
         VB6/mW5b0eNy+uTuIEjy01rCefJ0LQqvTeog3vA+CvvD4RpYrF197/HjVVzIxiYKJY0K
         CicgJN8+ZcECzMmkUJClr0ts4T1+3qnCEDmu0DgcScKHX41pIPid8rLl9+2Ld3oRlezx
         xmmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796982862; x=1797587662;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JMySeHVLDH33UI+uD6FtwTa/hhloeokxwi4JYHIZSfE=;
        b=mulESjWsu7ZWKzrMup1I/1c8AvbOX+71rGML48D9C8AdoLOTPHEKCFFQ9QMX9i8lfb
         4n+wySEbl5mTJ6QVM4XNrWDA1OsYzYQgQ2ykETJQW21VhOSh95848SjvV/h1kpeS3KzM
         NLGqUfUOMCmCNiPVUBqMEJZN7dmEF4rWZWAGDOmC7vlJq4A8MJm/1b4I5rPOpGOu2aKI
         QYyTULfDNv7rPOmGdvhSTxwLvlbK/ZA/Olno0+VBp3XZa7oGeDFF+6OdMU8e85jO/23X
         EoqBcr2Y08/bvoJNHkvlj23bM3EdNV3z5tvkwFEHxL82QNOli0hyoJDa8YQYvuakddgt
         V1aw==
X-Gm-Message-State: AB4q+uG+sXLg8cCeRNWcAtyueVkkuiBQC4GUO+mIy3fKaGRidCagB0XW
	G7hw3zHXDy6TRSG87UTwWeLbgfZTa1NQCZL7PLITXOmvNoEW8KBLWpwyNZr7ZPgQ6OM=
X-Gm-Gg: AZFdTZcjmNC7pmmsXtDLikgPjpwjm2xRsBrVdbpljd2Lxcnb5Z1hyANWafi1KTRtEZf
	ykJqNgldl2NdUdeXG9IVxkl7SN0L+FKkxDHTuJ+o25V7tszN16glZDQVx3lt89PJPTuVQptv7pG
	Rc9w4jmewk0TalP25bngywqgzP4+kG5KZ8E+kpukiif1y2jMyTr7IHOMMip06fNPyzr7lP4UiWe
	TueOM8mgAbQYNxHjdV/SelxrgtIxGWvnyCI3kvnKaoCVB1Agw72axzVgqQGbrJtvhkguwr0Qihz
	ZQWbHzRqveD/ak+cMZeXrIZDbKCAoP2nM/4YGUUZwO3TO1XF3v7jaFoSY+p271ItNh9lAkMeNOn
	p7BMEvMLok5e/y5AXvndeTuduWThdYTo4gZohCV8m2BVlQy4W+VYM5Mr2Kk9SzSfvQtLOal8bxu
	HaSCXRUiTxYTB3vkw/YFED/tPHD7lf3mbGZPg758hMYC/IYj3f52ysbZuglFTT1Q56JqigNJW0O
	rtZHljDZfF8oN3uJjBBptugTNUFOe5Tr9aMMrskDj/hDunf4f+9GSoeetjVI8IQ9DiYlC8YBYk8
	kpBiBB7+VXkoYTq56Mip1D/5vzFDxCwBXkXU7Yxy6RVWWb7gZVz2Nl0eYca6KM2jEkv3fwmaTT6
	C/X3/dydlo2085WvXfpbvvmnYrnMHDNqHahM=
X-Received: by 2002:a17:902:cf4a:b0:2e9:4175:3065 with SMTP id d9443c01a7336-2f47b59a41amr24424725ad.4.1796982861853;
        Fri, 11 Dec 2026 01:54:21 -0800 (PST)
Received: from codespaces-0b46bb.ktkhmpmw22vebpok31ngjx2qsb.ix.internal.cloudapp.net ([23.97.62.117])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d990f52sm13549745ad.31.2026.12.11.01.54.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 01:54:21 -0800 (PST)
From: =?UTF-8?q?L=C3=AA=20=C4=90=C3=ACnh=20Qu=E1=BB=91c=20H=C6=B0ng?= <bobitanoshi2014@gmail.com>
To: linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?L=C3=AA=20=C4=90=C3=ACnh=20Qu=E1=BB=91c=20H=C6=B0ng?= <akirasumeragi699@gmail.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>
Subject: [PATCH v2 09/10] docs/translations/vi_VN: fix Sphinx errors and list summaries in process index
Date: Fri, 11 Dec 2026 09:53:32 +0000
Message-ID: <20261211095342.53762-9-bobitanoshi2014@gmail.com>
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

Fix an RST emphasis markup error in submitting-patches, drop a duplicate
label from the disclaimer, and add howto, coding-style and
submitting-patches to the process index so Sphinx no longer reports
them as orphaned.

Signed-off-by: Lê Đình Quốc Hưng <bobitanoshihung20140502@proton.me>
---
 Documentation/translations/vi_VN/disclaimer-vi_VN.rst  |  2 --
 Documentation/translations/vi_VN/process/index.rst     | 10 ++++++++++
 .../translations/vi_VN/process/submitting-patches.rst  |  2 +-
 3 files changed, 11 insertions(+), 3 deletions(-)

diff --git a/Documentation/translations/vi_VN/disclaimer-vi_VN.rst b/Documentation/translations/vi_VN/disclaimer-vi_VN.rst
index 81e9a5c57036..c09a46c9367d 100644
--- a/Documentation/translations/vi_VN/disclaimer-vi_VN.rst
+++ b/Documentation/translations/vi_VN/disclaimer-vi_VN.rst
@@ -1,7 +1,5 @@
 .. SPDX-License-Identifier: GPL-2.0
 
-.. _vi_disclaimer:
-
 Lưu ý về bản dịch tiếng Việt
 ============================
 
diff --git a/Documentation/translations/vi_VN/process/index.rst b/Documentation/translations/vi_VN/process/index.rst
index 63c60a51840c..e637ba37d9c9 100644
--- a/Documentation/translations/vi_VN/process/index.rst
+++ b/Documentation/translations/vi_VN/process/index.rst
@@ -36,6 +36,16 @@ Công cụ và hướng dẫn kỹ thuật cho nhà phát triển nhân
 
    programming-language
 
+Tóm tắt và bản dịch một phần
+-----------------------------
+
+.. toctree::
+   :maxdepth: 1
+
+   howto
+   coding-style
+   submitting-patches
+
 Các hướng dẫn về chính sách và tuyên bố của nhà phát triển
 ----------------------------------------------------------
 
diff --git a/Documentation/translations/vi_VN/process/submitting-patches.rst b/Documentation/translations/vi_VN/process/submitting-patches.rst
index 752bbd43de6f..bd5dfd8b69f4 100644
--- a/Documentation/translations/vi_VN/process/submitting-patches.rst
+++ b/Documentation/translations/vi_VN/process/submitting-patches.rst
@@ -673,7 +673,7 @@ nhân, oops, v.v.) đặc biệt hữu ích cho những người tìm kiếm tro
 tìm bản vá phù hợp. Văn bản nên đủ chi tiết để khi đọc lại sau nhiều tuần, nhiều
 tháng hoặc nhiều năm, người đọc vẫn nắm được lý do **vì sao** bản vá được tạo ra.
 
-Nếu bản vá sửa một lỗi biên dịch, không nhất thiết phải đưa vào _tất cả_ các lỗi biên
+Nếu bản vá sửa một lỗi biên dịch, không nhất thiết phải đưa vào *tất cả* các lỗi biên
 dịch; chỉ cần đủ để người tìm kiếm có thể tìm thấy bản vá. Giống như ``summary
 phrase``, điều quan trọng là vừa ngắn gọn vừa mô tả đầy đủ.
 
-- 
2.56.0

