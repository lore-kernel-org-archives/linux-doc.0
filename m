Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556856;
	b=Lp+AqZuGecZqqhhUpVkgi8QyPFCVDmATMosGY83qhFqYSyloeW7ByT9R5mMIjVYI1nyd
	 wAKlHONpFet+zyryIDBAp34w8HnaQ6pi8tYePMbPbjLU+zHiF49tlaP/r1RebpPxOzFK9
	 YuxdTQgLYUjORi258TrZ2Vkl5uxXXDPjEI2gQtjloIl/2trAzg27WTK8ML8UbBSoWDfnz
	 NSzIBg+CITvu7LTbv+cCO4h9T+IHsPfTjnZenEIDIsmKQ1NaubDZHZFGQPOCQ0ZpLHmEz
	 bQUgy9YFoJZ8WVVcjE+oeVJBjHoBz6TN3+1oDsg7UfjTfGXuVNuqGRs1Nc16ZCxhgRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556856;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=6DrMOyKJys6pxCRuyPIA01Ceev0+MRkDZpAN+xzj0NQ=;
	b=EVqVaJSg5T7qhcT3E+OyS1ijgyIIHzuSfFtY9JgSDBIqeJsQ9nYGLZmIvWsBRf+HUIuL
	 dLX+acyHBotAoPLegGQpAGOljwyEEcub9Fzz4hZqkB6ODQNahOVgMoTj16vNJLxRRelSQ
	 p6dvcVVm2a0mSrfg615taltp2KQmUH+1K6yM9XwFCbrCk8zAkrYkBdZPZPTHSu7YMUjWX
	 Rn9R6iKA9BtzCYx6utXCpWs4+vADbthw8tcXcK05aZ5qAyiFLEBVV5IDH6Ow1tYTGBFdp
	 zT8rmhG66BZ2jVFnXPvkjNvgMhzKMRFdEpDwKN0U1da7HHbGh/RHTfJhHJIeEKWuFqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FLmzBGWz;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA2CF606A31F
	for <linux-doc@vger.kernel.org>; Sun,  6 Dec 2026 11:34:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA2CF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FLmzBGWz
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so4072798c88.1
        for <linux-doc@vger.kernel.org>; Sun, 06 Dec 2026 03:34:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796556855; x=1797161655; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6DrMOyKJys6pxCRuyPIA01Ceev0+MRkDZpAN+xzj0NQ=;
        b=FLmzBGWz1gA8T0uG0M+oiO4cwAd3dRXzIuSCyd4iNV60BR2M4rtBd/EvHG+g2tcTHn
         qD8tvdwzDjf5OSLrzrEP0JpRmDBLnT3WCxPfQxE3IDICy9xxOssRml5WqKyiMTZf7tGQ
         jK9wHUSXJeozU9S9RKTN7xVUp2s8EEZZxikyW4YELYqRz4WKNOnVb+fVvs3aytxOWd1z
         hmlTQVVvyTJTmj2RJRAL1S8UU0cVu/3gxYu/fb46GM/F6PFQK5I1xbTJrDTnUermkH3a
         eje7LI7V2vQn+toi1N80yARf4G7ooLunx5SEuHB92I/VTO/bnslIlmvKghfU+WjMBiTx
         ohrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796556855; x=1797161655;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6DrMOyKJys6pxCRuyPIA01Ceev0+MRkDZpAN+xzj0NQ=;
        b=vrSzqNnGcb3eGt+noKNEBkt63xn1OeTgNvcmVTlZg+wyKC39vQM5yNMvK0ivieQnCy
         jlNNnePcJzZZAA/ekfZdFIEPFqYoZxqNpbF6OcssfUchO/kUfpDPhqTRIAtqJwwXsawc
         W0V7F2umd6zRqeJ/X+GKIknUYvme5jXxZUi2TEKvTDfx4sBhoo3uqZsU4/MUpyW+NtGr
         bIvZ3DeIW6j5OIQNc+M1xvv1N0Gmo3Daaru4q9WA8ZFITm6Hqck1gTSsd56u8NhOLQjx
         wfulr6iDG4dhGgK/HQyllTzXbeG0a2v3+VYZzkBeZEkwPVFDAqV8hLG4bVroMePApYRh
         sg5Q==
X-Gm-Message-State: AB4q+uEvNLIekHbwz9WVRqngLrKnqW8VHpEwUh+g3XOt4XnTxX7TnnM3
	4HpHfe80lCXBPrGdf1Gh0N5dUmiAM0M9v+Kz9ts9l+IT/kgRv0bvthVFQSV3oKQPA/D5dQ==
X-Gm-Gg: AZFdTZe2iQPBqjfgk/lJdnT3/JAcEu7Zm0/9MC+Ilj6b8G090W/tJoZxnsf0sKJcdWc
	3KrehnjcrBrcYyRH+TUT6iBnOrL+5lOCCb6B4kxVwuNGQ1akTjMK3DiNas2xfn2UQbR+w1NLZfL
	HWx+o+lRC+V/reRzwnDW7ErVvD0CuzzXBeG7rY14eAnCzwgaj5tlkhAgzBUFBMnfMsRMr/Q056r
	ELVHOQBAz7UGx08ZL96uTuP+aahVGxoh3oA3gHcAXWMb6fijL68pqSu/j2jYVNtQU+KTkZ7NpN1
	D+VyQDehKNkOI2py5psmXUnJj4kH/9vMEnozQgMH3lQWx/QhiNhUUsLljpE6wdLxN0wEQDeyvM4
	IdRRoplMZZzy1U5vZLQAGiBEpJOqYoImKI5vNbhYsbpbftnSm91rA/3Yx+UMIYqc1VLQAsPxVNi
	u5mi6yEBUwLIacZmKqk8LsIeosvHSYjJmtN2m4LkDkHa+7AvnriXXsWAFjLtFFlSpkVcarVondj
	PYIvWC8+WbAA5qHSo/i1b/QYicRG3f8G2whdB/oMv8GQETyHavWp+DirFHw4LHQxkOb+0nlOIAT
	aA33w9h7ZLNOJvQ/VtXeGMU1ExQvKdrmBIu9CWXZk48YX+oms/aKQVMRy8kyntcSPac7xLDQccu
	4bXcNugB3zpZMwBn4ewu+y8s2XH4grVQsOguj5qvxHMt/zWXYxOnoRt4T7nHuTvk7GD9ef2sA8b
	egaxk4AXSXywXTbWU=
X-Received: by 2002:a05:693c:2183:b0:386:5adb:ac25 with SMTP id 5a478bee46e88-38752186620mr8023525eec.22.1796556855192;
        Sun, 06 Dec 2026 03:34:15 -0800 (PST)
Received: from cs-138426738514-default.asia-southeast1-b.c.k3a175a5f60fae8ea-tp.internal (232.152.240.35.bc.googleusercontent.com. [35.240.152.232])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5e7dsm32832815eec.19.2026.12.06.03.34.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 03:34:14 -0800 (PST)
From: bobbyshop-vui <hqm.langtiengnhat@gmail.com>
To: linux-doc@vger.kernel.org
Cc: corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	Claude <noreply@anthropic.com>,
	bobbyshop-vui <akirasumeragi699@gmail.com>
Subject: [PATCH 05/10] docs/translations/vi_VN: add maintainer and MAINTAINERS entry
Date: Sun,  6 Dec 2026 11:33:25 +0000
Message-ID: <20261206113354.3916-6-hqm.langtiengnhat@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261206113354.3916-1-hqm.langtiengnhat@gmail.com>
References: <20261206113354.3916-1-hqm.langtiengnhat@gmail.com>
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

From: Claude <noreply@anthropic.com>

Co-Authored-By: Claude Sonnet 5.5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_01CY6mfC1JEHRmRrfMEH1SAH
Signed-off-by: bobbyshop-vui <akirasumeragi699@gmail.com>
---
 Documentation/translations/vi_VN/index.rst | 8 +++-----
 MAINTAINERS                                | 6 ++++++
 2 files changed, 9 insertions(+), 5 deletions(-)

diff --git a/Documentation/translations/vi_VN/index.rst b/Documentation/translations/vi_VN/index.rst
index 626061b968..9d7b6801de 100644
--- a/Documentation/translations/vi_VN/index.rst
+++ b/Documentation/translations/vi_VN/index.rst
@@ -10,7 +10,7 @@ Tài liệu nhân Linux bằng tiếng Việt
 
 	\kerneldocCJKoff
 
-:người duy trì: (chưa có; xem mục "Đóng góp" bên dưới)
+:người duy trì: bobbyshop-vui <akirasumeragi699@gmail.com>
 
 Đây là trang gốc của tài liệu nhân Linux bằng tiếng Việt. Bản dịch hiện còn ở
 giai đoạn đầu và chưa đầy đủ. Các mục chưa được dịch sẽ được bổ sung dần.
@@ -56,10 +56,8 @@ Anh, bạn có thể nhờ người duy trì bản dịch giúp đỡ.
 Đóng góp
 ========
 
-Bản dịch tiếng Việt đang tìm người duy trì. Nếu bạn muốn nhận vai trò này,
-hãy bổ sung tên và địa chỉ thư điện tử vào trường ``:người duy trì:`` ở đầu
-tệp này, đồng thời thêm một mục tương ứng vào tệp MAINTAINERS ở thư mục gốc
-của mã nguồn.
+Mọi đóng góp cho bản dịch tiếng Việt (bản dịch mới, cập nhật, sửa lỗi) xin gửi
+tới người duy trì ở trên, đồng gửi danh sách thư linux-doc@vger.kernel.org.
 
 Làm việc với cộng đồng phát triển
 =================================
diff --git a/MAINTAINERS b/MAINTAINERS
index 2f49dfb82f..69506db15e 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -29566,6 +29566,12 @@ W:	https://linuxtv.org
 T:	git git://linuxtv.org/media.git
 F:	drivers/media/test-drivers/vidtv/*
 
+VIETNAMESE TRANSLATION
+M:	bobbyshop-vui <akirasumeragi699@gmail.com>
+L:	linux-doc@vger.kernel.org
+S:	Maintained
+F:	Documentation/translations/vi_VN/
+
 VIMC VIRTUAL MEDIA CONTROLLER DRIVER
 M:	Shuah Khan <skhan@linuxfoundation.org>
 R:	Kieran Bingham <kieran.bingham@ideasonboard.com>
-- 
2.43.0

