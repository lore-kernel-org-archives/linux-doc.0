Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796982235;
	b=kuiU3U1ckyUNhZX09WNSwdQ87fnECqbQEQ4A8onaW4Y2d4gxnnVcJxTrxE3xentSC75j
	 eQnqJNwr+6BRVVA6VAANXnfMq7adelKEgJ7QbIl0DqFauC/Ld3vSESJkDJgYlb8IZsIln
	 am8xrpMCzy47a7yA36dfkTM9iTImvd8FiQeZNFNWBSKi+eD9JVvO/JLrSNzVtOFJNocJ1
	 8DygOwOcIcEVsjeapx0TczEVOFeSb5a+whwcK+SNfXZpUzLmH6cvYYskpbLZQoV3Pw+Y4
	 NWejSn6xWQCIcDmULJkZvcyAUMP+gQo79QXk0NR8VxBCY673h6NkBolyyjq+ZImTwbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796982235;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=DkQE9EHMNOXXKliOd/htPbWVuvf4qC0jQgydSgIcKbY=;
	b=4uBHyXVS/KtkJfMzqInbL9ojqIBGdj2MZU+oagtdFInUxrJEp1UKub/MlDWhBg3M9aqs
	 frZOWfvByhqVV/JZxR/zq4DX86cZly/WMGDKF1dibNsK4JYGCvjsC+LvWmiSzcWyv2Qvi
	 54Y+aHmVLyKgvwesPmeypW7BHU0yw8wUlY6fyaQzhXcyrWqsZqmKJ1ESoLcTvfeadi178
	 prj7blF9MfbqjoIf2i59tbj/Wql8wN9NQNP7Y4rO9L/dNEo4UoBzUUDX0eb7ls/RhPa8K
	 DnUK5wiNr3RqakifiSHLiJAA2ZLNLvnOgfGDvoB8EzYdumDQcuBZ8lBhewkKiQyM43w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LhHmEQp8;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EDF4606A6AB
	for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 09:43:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EDF4606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LhHmEQp8
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b59eb092f9so674602a91.1
        for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 01:43:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796982232; x=1797587032; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DkQE9EHMNOXXKliOd/htPbWVuvf4qC0jQgydSgIcKbY=;
        b=LhHmEQp89sWCY/gEIbZ/dDeyplOE3KWLa1VBMaCVVZ8TG6CxU4tOWdZKbzVVEH9rbQ
         nGTJY/Qs9Byvx42lmmgdbs7deFx3g+7Jcg0GCqmZMk74UZM1x/lYPShbLQzfNokr/Zu8
         dI2jrRQYEBG9Y0t1mHEhp6DrLOKz2LmI/ZlhoVg/CCJ/kHc0XZdNqH48yZNBN4Nxqg4X
         TvxfaeCXj9KHIZRADHEgejyqtM38sbwPu+EFQ7XsyqWl2eGyOVD0nC9gytiTYjBTsDeF
         yACsi5SojswGKywf1hPn1EX+w6dekTwOQwHPPSXafGnh5RoPNq9/UuDmSqCHw89IuWQE
         E9jA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796982232; x=1797587032;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DkQE9EHMNOXXKliOd/htPbWVuvf4qC0jQgydSgIcKbY=;
        b=v6WnCTkZt26lYk5kNOFjX7qjntdyi8HNzS3DOnnnHgw23NS5p+B/Vayl+QiW+E8WmZ
         PWkI5fBU84vTC4Xjgwcy3q/6jLFgTvcmAStMnrRL8X/5IQ4br6m0JkgEVLRSJ7YzC05a
         RbeDBsL38Zws3nxiIGvfX4isH/lcV4s4CgoTH4sgyKZaW+btNXSvmIRNEuyUJ+Pm3xde
         CxigG5JMp5Zv25QFMeLbSOf+Oq+99TBwfSCuNoYekw5BXBcAOOS8bt2NHjBl12gl0zsC
         +OqbvR4ZT21f9RinDFu4GYsdgSnkXz46oLEJQ82GwsiXRtePLy/5ozldQmoinJLjl4p+
         qR9A==
X-Gm-Message-State: AB4q+uEOmlcgJf0Kh8pWOSiidjcamT+mlzMhUzFb0NCOmjXS0Dq/t7kZ
	6p1YR38iVEr/VRiJfH8tLxIQI9VI58piu+JONbGivfUU2w6zcibpi8ecXIdAiQc7Yuo=
X-Gm-Gg: AZFdTZfElkI2K/2sSPbjPeAGNBI8W4bhNgnocrPnZzwfYnOd+7gkWldjXaqz5eUMyJ2
	GktXPzV8jkbLAS8YR5ntzBJ+hgeboE+4czTBfsIChWKZZhGAKitIqrhBC2tuvX7yk5oSp6a39GL
	APovmRyRDkTjbbJUdD6gT6ryGTqnhadE348015hVjMiB5bEJdYzkQoVt/xujz2Q/Uj/hbgXEfSy
	BZGiS7s/+QJ7lMuyMeczCYAWQzdhIr91XQja2OqT23PD7bmXX/YRJGSPEOPsIKkQSzerZuB0Pvu
	jjwLkh2IjZDBBJEfEO78cXSJI5DCRlWcuiYuC5AqWOxmfZHKh3X47LtwD2M/c9I6WI7yvzt6ued
	sRCvoJD4Rv701Zv8mJ3KtbRjt5NzAD97AYhEwZLMuQS+pmRqqwkM8INfwXvv6n3wxNK+X8UxrZf
	VCTqV8juDIQbi/sXp6sifUip+Svvj+BeSZ6qTuTeXsxCpfcpsVpwHtXlBe3mPTBOqdrasaGvWd5
	ZtmxnARY2oDnFFwRXnNXsV0IYPZlpdLZqqVe6++BioDnHX6UaCuPkMLNCTAJlrTQmbceNK205Dr
	ZqNeb8YznsOXra+y1GZW5Sx1hmbuiBrWWrvpNSs6E2D930rIkOoNACYsBI8B8zaoTKxoLITRiGH
	R5BnWV2lznYDVyYpitXOelu2jT53CvEUbn6A=
X-Received: by 2002:a17:90b:41:b0:3ad:7f4d:2839 with SMTP id 98e67ed59e1d1-3b8c2f27092mr671336a91.14.1796982231477;
        Fri, 11 Dec 2026 01:43:51 -0800 (PST)
Received: from codespaces-0b46bb.ktkhmpmw22vebpok31ngjx2qsb.ix.internal.cloudapp.net ([23.97.62.117])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf488d69sm2722140a91.6.2026.12.11.01.43.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 01:43:50 -0800 (PST)
From: =?UTF-8?q?L=C3=AA=20=C4=90=C3=ACnh=20Qu=E1=BB=91c=20H=C6=B0ng?= <bobitanoshi2014@gmail.com>
To: linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?L=C3=AA=20=C4=90=C3=ACnh=20Qu=E1=BB=91c=20H=C6=B0ng?= <akirasumeragi699@gmail.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>
Subject: [PATCH v2 05/10] docs/translations/vi_VN: add maintainer and MAINTAINERS entry
Date: Fri, 11 Dec 2026 09:43:11 +0000
Message-ID: <20261211094327.45605-5-bobitanoshi2014@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261211094327.45605-1-bobitanoshi2014@gmail.com>
References: <20261211094327.45605-1-bobitanoshi2014@gmail.com>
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
Signed-off-by: Lê Đình Quốc Hưng <bobitanoshihung20140502@proton.me>
---
 Documentation/translations/vi_VN/index.rst | 8 +++-----
 MAINTAINERS                                | 6 ++++++
 2 files changed, 9 insertions(+), 5 deletions(-)

diff --git a/Documentation/translations/vi_VN/index.rst b/Documentation/translations/vi_VN/index.rst
index 626061b968a..9d7b6801dea 100644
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
index adb803905de..c5af93e1c7f 100644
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

