Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796982849;
	b=b47zln/sU4qoRWZzcurTqOVAqDIXGblj1Z5yAU07hQ6Kn889RCR361IxfvbuOxrbjPrD
	 kn+7nA121FEZgZ3GjR3+XB+pCJPjIx2o4A+GQxgySrDkAvrd0S73a02zWSae8deILa8vw
	 tgWL1C7MUVSlde8NHgJalMqrT7dBMqoXtjwYC5qTJRatxIYUbjau+LKL8xR/mw+0c0iiV
	 8olIeu2rzTWL73rK2RreC4ZubXOTbuO2/FbQr58qkmTFEOddBFMphTe7lhpEtY3w6vLG5
	 KKmvMwfGi6kURuxlrsZlziy7cSoQDqUoCdqfopMCuLvzpVJ6Y67Aqt5JNlzRjjA0wag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796982849;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=7I9DpLAVKsod0N+fCn61z6CvT6Ze1yeV6i8uqmuWg0I=;
	b=oAG5V0qWLGqoSh7Kfyd/Eh9r8RZQMc4fjAvCXjunY54Hde9cBCWuf52eSQeclezTuWs0
	 VCcBe3p8pefVqERii+er8bSAUOrFn2SdgRZofcWp7mRbDj9Y+Mmm8HAOQP+UtxEN1N7Hr
	 4qeVbuOmGyGbL7SRRN8pRsot9vuIw0zfUtASc8nbE3QvUYVknfiS18S0IZukOXN/rZlNF
	 cbC1/FM78M9nUNQrEsosqm2eU5jPo1d8d7MxDV0F0E+NKbM6NuEHuIhm1OXBq07c+Y5WT
	 XNQTlWUnh3Rxzz67ksqTuzHTFCyMT0F3ZAXbauDiPGQ8WMCWVUpdJ4FpQGiyXJKDdqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JFCC7bBE;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E34EC606A334
	for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 09:54:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E34EC606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JFCC7bBE
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f066274caeso4503665ad.2
        for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 01:54:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796982847; x=1797587647; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7I9DpLAVKsod0N+fCn61z6CvT6Ze1yeV6i8uqmuWg0I=;
        b=JFCC7bBEvCL4/DAKn70Weu8z6GHrhi/eMaC9dJhkky5nR8+zJpe+lq1vrmJevKxNu1
         bCa9P9Eh03jzmXAn949Z2R+rEikv+BW1nJOF5ox7eOhVEHqwn8hW5JfPA5UFSVQ8WDbT
         uiPuyhNOhPdfTl820193DhFi1Yimsl/raw8fxjlZ6ZKgLDR+aCpBHJM5bDdeMCGvu4uw
         Gv6Y33UtocmtQppTxx1soO5svntnALnnLhJtlT9OjgOexqoSUAZv7PQYfbbgSRAIVtuz
         xhK1LUIhyl4+N75Pz3x5+SmmiZ0oFgoJFB01elixx3WEmT6ZHbH0qoDdy9dW3sRC4ZvC
         FPfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796982847; x=1797587647;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7I9DpLAVKsod0N+fCn61z6CvT6Ze1yeV6i8uqmuWg0I=;
        b=FOPxaRHeNvcWHCVGAS8sZmQAohINFW5BmU6+ommcfORpJlsYmEPly07iZdyzXHft78
         bbsLNrFF2mcOqsLXHNRD4COoRZJ5stXOqfTJ4uDkLwcTh1npX+0AN8FuIyCiNOvn3bg2
         JgdqNAXkxQoDgmMM/H0473K2QAMNw8nVHM483GDGPlhjtpUpwolQppbT/kCQG1ApNO95
         FIxXooCz5VtoM3d8oRFEphwohUiMXzJ4hpB5I55Isu1yu6Co5GxU8OrbmEkA7nean50z
         AlOKCM/W78S/R7M2EYVddXjnMpbQS9lgLmT56/7R9mfWOtlbPyTadksdr9CIwcRZ7M8e
         RX5A==
X-Gm-Message-State: AB4q+uFkGOfHu0+FnS5TgQpVCWtljpC2vy0r+x6tgxiCNdhMYdUYZUdg
	XfwQ4fEgDxlDdBsF769oe9azih46IeT5JPKMJxKccHrk0jU176SVxWoZTv0BlS1jmpc=
X-Gm-Gg: AZFdTZcWqKAk4mE51kSm/EdjWjkrHRJiVZWn2wtZbCXc7iThr79+tzc7g85RIPAADhr
	tZoLSn+2ktY8tIDHmvoHwjCc+B3sgv7AlSVDwKrMy2fr0XPGa/r8koblWVQqOtZoA3aP+VsL11s
	OSrbRxotPA9RS6r2bcnLcaPp8lbmvquk8BlQcgRT3CzdTGRKRGtBivXt5jfw7Gpbso6UcIMiQA8
	PEG6no/wuIMTuhaOJ5JVP8euGADMEwf9pEOAa8A5z7XmpmyvEj/Q2ICG7hrZx+0tM3l8HMUuMIc
	wtbGgA2mL8ZzdRhcbuZFsNH5TxD1OwgwQoPwSJYBo2RGc52YfMGPBZOnwFal1r2U89ptdVmuf2U
	sBKJwnDSyiI2JeyOaaatD6pJQ8/nvrkDSt801YdY9oLzKDN1cZY5ugvV0dmCnfGAvY126usArhE
	GahT6iN5R7AZ9YaoFj5WBdyyuJ3Ww+05xWuep7xlSEvzAUdXYqEi86spuH6C7H7S/zwAMDnRLfI
	lMDJLTp6XVXiVH795L08GoheUMKCrqoxcQKwgAju7+1Sr3Wogmx2BUyEMihRWI6vve/RrJVTCEy
	//PmHYD6anNdcF+vqmbTkAXe05i6dx4HfcyBhitz/ja63kvaRahpuQSq2yH014PATObUKqXwiT1
	osrbMARty+hnCukIQFGfUisdEEEgENxQG72U=
X-Received: by 2002:a17:903:b50:b0:2ed:29a5:7828 with SMTP id d9443c01a7336-2f47b7e7e4dmr22094945ad.11.1796982847262;
        Fri, 11 Dec 2026 01:54:07 -0800 (PST)
Received: from codespaces-0b46bb.ktkhmpmw22vebpok31ngjx2qsb.ix.internal.cloudapp.net ([23.97.62.117])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d990f52sm13549745ad.31.2026.12.11.01.54.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 01:54:06 -0800 (PST)
From: =?UTF-8?q?L=C3=AA=20=C4=90=C3=ACnh=20Qu=E1=BB=91c=20H=C6=B0ng?= <bobitanoshi2014@gmail.com>
To: linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?L=C3=AA=20=C4=90=C3=ACnh=20Qu=E1=BB=91c=20H=C6=B0ng?= <akirasumeragi699@gmail.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>
Subject: [PATCH v2 05/10] docs/translations/vi_VN: add maintainer and MAINTAINERS entry
Date: Fri, 11 Dec 2026 09:53:28 +0000
Message-ID: <20261211095342.53762-5-bobitanoshi2014@gmail.com>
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

Signed-off-by: Lê Đình Quốc Hưng <bobitanoshihung20140502@proton.me>
---
 Documentation/translations/vi_VN/index.rst | 8 +++-----
 MAINTAINERS                                | 6 ++++++
 2 files changed, 9 insertions(+), 5 deletions(-)

diff --git a/Documentation/translations/vi_VN/index.rst b/Documentation/translations/vi_VN/index.rst
index 626061b968af..9d7b6801dea6 100644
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
index adb803905dee..c5af93e1c7f7 100644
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
2.56.0

