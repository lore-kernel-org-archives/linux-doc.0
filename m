Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796982251;
	b=zv0zZ3p28AacevLwcuCcuw6zkaFcD0mVKcCPt2OfjYOPvmfsOKITfcMmu5E3esdF4qke
	 2HveV9Ghm9HI7GmcOllEDU0uVRjgChvtEJ/MqyW63u/SqpgDO5qr76ZT/JtG9XPw1dXRz
	 +DYGnO67A3zWnaQqNqYXpD4IP2slijWIB4J16u+iomuKX8pOMFPCzIpCcJF9QC9SBZSXQ
	 sd6KnHxkmiPKRw0CSrnHsIPiI9GfhoF1iOKgsvGCoDWKb1eZD7HIIn5i/g1eEMC2bY4DG
	 talL47P2j2SnF6pHD+1jh+klsg7DoN5Uvnr+Zc+VbyxQeKjdf2OYxp8yRC+d+VehE7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796982251;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=zQ3fAYsAZ4owbS+sV2S3vWv6QOExL4p3GQlFtrS+Wug=;
	b=oI13V2Azc2FNoJFzCC4py2d2nNVBHs3Xe4nSqv4HFNPQrYCAFuJUtidjOYXGR3mBm2p/
	 rlhgkXVulToEXYb8A6v+hXSgM3yZpRSFRar8KDRsj8L1qAfmvrVK4y1TdudaD6E95VWJ7
	 3z/iEstICuNzJDzABjvPnj3F47JhuK0spTbBi31FAmy7CGMmWr/ZOhRammvAAKRslcCem
	 +f0/JRUYSwkE4BMI5fEbYVFJoLZ4/4r7eKWktMSDKmxvcKwOX4JvhEcBfceznS0iN8TrB
	 fAnqOLyVwAmvxBMGhtLR16XguAtg59lEVpvO4g0jgbuzMoaoMmHWPecIAw7FR0aGBBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VKU2UE+y;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BAD1606A6AB
	for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 09:44:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BAD1606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VKU2UE+y
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-ce14e15a4b4so195819a12.1
        for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 01:44:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796982246; x=1797587046; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zQ3fAYsAZ4owbS+sV2S3vWv6QOExL4p3GQlFtrS+Wug=;
        b=VKU2UE+yIfFcOWiAiCgZBcQqnIP1Yleawlwg37nmk84TXCQa3kw0BXVh6pMczN2CoW
         VQ4Cwv3V1zNQ1xuJCYBwj6ovYq2+skbzR1G0u8/kqoVE9uoVadW5lu/38IDlA/fQl2NZ
         yrczOurVVg3PMH6Bxt9Dq/nLesEMOuu5etq54rnw59qNVQsVbT3Yw1DMjoZ7xFPAwAvh
         fZMBa72YTrb6H7XosZbmJgLyWKl0NALYSM9mjK4MBzFCeBODjiUE5MdCVs4FzcIvcJPG
         qYUCnRsP3EzipDFcJIRzKeUk1XrgJK0IAF6qie8DXrsuoc3/5jdJc3wdgue9GvuxOa8N
         ilKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796982246; x=1797587046;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zQ3fAYsAZ4owbS+sV2S3vWv6QOExL4p3GQlFtrS+Wug=;
        b=i4LxST9/xXf1aKHUWss/4sE21Fnzl+LVuYY8/7Op8wwPsuVsEyEO5WjV/gqxAS4X5h
         t54/TbXDdlUdA3iQBVqw3E8lu0AwlaD/eAAyKi4uW/0UV0dvg9zC+kOK0KyEsuWaYs65
         dWzBLjIkGwSx+rp8CaL5OeknIJ4S67r4G0ZNs5B6xVE7z6C/3o9KwMUtsv8JpufLaZ1k
         12HgKWQAbeAzULAePOyknT2EX+shFF/0kwkhVhATlx0RXQHpUmJ1GUouvPfoq8wneBY9
         kPPvhf3Q+uIbZzBZ7leSNRHLOQFyoFxd2LDJ4nj5k+rhjtPGWcZOms46GCm5X11QxIzp
         ysKg==
X-Gm-Message-State: AB4q+uEyBwpwrOLdWh+rjLW3K/ff5wVxDg/9kNSjQQ1IZZmaUjOOVC03
	pfh4vpdMi86B57/Mm66t6CVbAeKxl6A6Cn5H+lwVV0RyzDlPoY8vzB4f3VeOfAEx6MA=
X-Gm-Gg: AZFdTZfx1loNX+IM7qGvGiTPFX2313sOthV2xGntBZhkejDhliG4LygRBRnkUeRR4mk
	a5x0HXC0Rbpq4w88GvgBwudSqtuBi5COsuz2Y6OZlwDrC1hTjCW6ZdkGGwtljqB9QzBNhibJYWU
	kECql5NgfbxIt8oQBGIjqc3PZ2cHMC4UVZwTwn7kKHgQo2WzTg8zduNqY5c5No5G7HTJOTphdrA
	HH3PBmizN2M/dvrvPGFT0Y3kgeOatyLlmWDVUwJpVv00iKmToU01AD2umyjBRuRw/anaOdw80/U
	I0vxSNv68lYnUabCofHM3h/+oOc8MuO7AEdfTFYl+og2UbZPl77itd0/9e1UEv302RBKwnQdoUN
	74byiLUh8onU25dYmdVrx8vWalVTm3COTF2V35BAxLHqQrgrLY1EfSPbtT9yJb2HUIUdxLbfD/c
	1Hh7+eRQ+pySHXVzHjvnlApW0mIWZTaHHxviwgpvu3btYN6UUfpwmZQtoTsP1y5paxVyQ4V2GXx
	ofZ4/p6rzMT+qAz64fBVnEPsjiAX4gKcxRSZw0CUB2Nca4Tza/EfrVmSTnTB5wlCTn7qhi9C0h4
	YQMgAdVYSBepthCQl12yGlExUtDqPGnwiXcoakMa+wm/7vAooAvAwvVLdp8qRsM6wHmVLcSfS/u
	fvUyUc2UpN4igfQv1qfOxe4Li49z1HcCFGD0LJd3TPMovP76/susNgg9C
X-Received: by 2002:a17:90b:4f4a:b0:3b4:c9f8:abce with SMTP id 98e67ed59e1d1-3b8ba820717mr1687187a91.35.1796982246419;
        Fri, 11 Dec 2026 01:44:06 -0800 (PST)
Received: from codespaces-0b46bb.ktkhmpmw22vebpok31ngjx2qsb.ix.internal.cloudapp.net ([23.97.62.117])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf488d69sm2722140a91.6.2026.12.11.01.44.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 01:44:06 -0800 (PST)
From: =?UTF-8?q?L=C3=AA=20=C4=90=C3=ACnh=20Qu=E1=BB=91c=20H=C6=B0ng?= <bobitanoshi2014@gmail.com>
To: linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?L=C3=AA=20=C4=90=C3=ACnh=20Qu=E1=BB=91c=20H=C6=B0ng?= <akirasumeragi699@gmail.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>
Subject: [PATCH v2 09/10] docs/translations/vi_VN: fix Sphinx errors and list summaries in process index
Date: Fri, 11 Dec 2026 09:43:15 +0000
Message-ID: <20261211094327.45605-9-bobitanoshi2014@gmail.com>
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

Fix an RST emphasis markup error in submitting-patches, drop a duplicate
label from the disclaimer, and add howto, coding-style and
submitting-patches to the process index so Sphinx no longer reports
them as orphaned.

Claude-Session: https://claude.ai/code/session_01CY6mfC1JEHRmRrfMEH1SAH
Signed-off-by: Lê Đình Quốc Hưng <bobitanoshihung20140502@proton.me>
---
 Documentation/translations/vi_VN/disclaimer-vi_VN.rst  |  2 --
 Documentation/translations/vi_VN/process/index.rst     | 10 ++++++++++
 .../translations/vi_VN/process/submitting-patches.rst  |  2 +-
 3 files changed, 11 insertions(+), 3 deletions(-)

diff --git a/Documentation/translations/vi_VN/disclaimer-vi_VN.rst b/Documentation/translations/vi_VN/disclaimer-vi_VN.rst
index 81e9a5c5703..c09a46c9367 100644
--- a/Documentation/translations/vi_VN/disclaimer-vi_VN.rst
+++ b/Documentation/translations/vi_VN/disclaimer-vi_VN.rst
@@ -1,7 +1,5 @@
 .. SPDX-License-Identifier: GPL-2.0
 
-.. _vi_disclaimer:
-
 Lưu ý về bản dịch tiếng Việt
 ============================
 
diff --git a/Documentation/translations/vi_VN/process/index.rst b/Documentation/translations/vi_VN/process/index.rst
index 63c60a51840..e637ba37d9c 100644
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
index 752bbd43de6..bd5dfd8b69f 100644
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

