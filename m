Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796982829;
	b=q5wZl9IcRcjLe1JGH9tcbL5lJtgKg0PHQgyWKlkq8pPO/Af4M7LHqNkXOEw6QUPmv4YO
	 qGeUgAK8E0i6jJ83FZy9BsGxER6LvM/SiduauOziNi8nA/oC/VpyxELZUbPM6SjvsoqLh
	 +C6q46ZLcwbbBGbl3gS16kQ0cefU1PtwKaonYT4cA9D7siyT+J2CLxC03KNj+culo/SMt
	 MUtHVHEoL/4/zWi4PlKo0vqxi1vf4qCtIC2C2d6nabXfAB3Je18AAldYB2SqHdlESeF2S
	 +LQI0I5hfUgp8mQCmNPix3P3G6XRba8aehBwBig/Bcv0n2J4Ncx9qEk9QSmyd+TsIng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796982829;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=W0Zh2vwDIlR6551P8dJ1FpGsmjIC0eKKf3yZonnBJUo=;
	b=akpSrjFfdfZHxo5kYXAjn5rhCQZczyTeYI2zK7CDLlpnyKtzezambpeQz8IddE7qDv8a
	 +uREOpPCVYDRpTqS0KdKMdUbNKSljjehFru3ZxtTIgwx2/+suZVptIeZEaicq/8KVbJSb
	 lBHiyvhXi22hpMVwKpfvzRQ8WS0lTgeAuDR4jn81jsGEvDyX2O4QyzOZZ5jlybHIfpVe3
	 ypV/EovhtBGt5TkoUuPt8YrwENK/Uw/0dSiXGRsBCGmuRZUeQ9sKoeUwzvsdRDp5sTx9Z
	 7NVmeA2PHBCa6AnSYJN0DpkHT5BKmy5f0fsjC4ZBmiesTkrdBZubvKgw3TJccL4qteQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xXSGl36D;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79C13606A33E
	for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 09:53:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79C13606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xXSGl36D
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f05b465cd1so3721615ad.3
        for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 01:53:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796982828; x=1797587628; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W0Zh2vwDIlR6551P8dJ1FpGsmjIC0eKKf3yZonnBJUo=;
        b=xXSGl36Dc9yLufPmmXIsW4zOu54pZeDYd9oKapJawkxytHTh54TbhJG+Od/JJ23Khm
         KzyuZ+llCh5EOxaKInJTD9NAVFf4X/7zG5DP8RFM4oOYQaaRUvX2HCGUKt8Q8H2SwR3a
         wS9GOutTlaxB+9hNjLjPDN1O7mCl89JflvnwgvIj6e4vcj0/clvc8wORwVJElXmHVQIf
         M9Ry19EHwVF5N/HkjYK57FVGRFSHJnT3EC4qPpjTsJ94N5pMz725mLgLYO5wE949bOQR
         EnOqSMYiDuhHmv6VGd+A+HDPgb5krckaBYEKsO+TMP/MkC9Ne9JVaTqGy94P6MOeWC+V
         m2tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796982828; x=1797587628;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W0Zh2vwDIlR6551P8dJ1FpGsmjIC0eKKf3yZonnBJUo=;
        b=iu7RVgvy+SB1++uoirLapT0ZgXl/01BL0Z8rgP3OIrF0luzp0tBfW1SvLwrnktkm5o
         zp7z8A/CBNQEIulkaUGApKaUmUF6QkHDVnwhNCGIJ5m+wcVNvQ1+HOBIEihuubBHh5yf
         0KpVmj+K3ttgm2b5xjC2qCpcEylXi32wHpH7REZYdcw8yMFGXKkh6hcsCixcY3lVN4Hm
         V2QNkc/PG7M8SFzQ8gVgxbfifoCdq+1FL4AhWvhcVqKapl2iPOl02yHtoQ4Huj5pu7DD
         LJCoj6oGNJFhKcwveIZZ1THJqquNtMb0pkyes5+KFpyOKTYpAfI9+i3SYSIuyHn/Hu09
         dqng==
X-Gm-Message-State: AB4q+uHMA6UXt9KgozJ8is8JgL1auxJtU+58cpfwzxnQHXlxaqL8dGK7
	378CEtTclfoZsAa2LzUyPuBugcirmhpsCcJm2hrhXp/yr/05cvYJLzRpIgN0i5idvIQ=
X-Gm-Gg: AZFdTZdUcyZYogv5mUgpJUufVynXzuAAuXZbYdxJos7I9rV7qDzD9/aklWX21BPfa6Q
	Z6IofAJH6UWwUGqtdrOLf7f+U2DPEzwF/UcIg41hePrs9A0j4QhVPkeomY1fKL8R/QySD0+3uIr
	9cZGCfkIlgL7KnfuMexqCiCYWQTxHyM45naG6Fuiw+ykUccQBfK9UhuCKRI2U409Oylmx+2GfNI
	Uigyi2oyx3xHouIQb2zXXnjx5ZUX9OUCcFScW/D9R0iJtxLMVtrJQJ1eVofiJJuHlPVpF8Kt3iy
	aM+f9E3rguE7ChTqUucpgYgvx/L3vkPs/sBavXLLiwncgLDuhsqJ0LJDm7iEuQSxPcujKMaXrzv
	IjCbynBmU9pDhr0/kYylpNocmhhArFZ3KixcSXZL7dxX+gLVxphvEB4Kw9nRbk8XAnFwahnLPXw
	KEx6rJcWA2r46bfsTr2J8nv3Zo1kIZBD8cMXT95YVwxUEOhZbb9nYrZTNBBdqdzrvCKsd3Oio/A
	WVRWESc/oxQWhfUozoPMB4yLfLWqiiBrpkWYNOYLh/G1+Uxcir6i9UPj9J9aHa7oosd1vJpj5Et
	W0E2u2EUzZ+Y11euINV+eBoZthtUN9oK9Gl8Vv89yB5yuAcf9fMLX/X8s8164WeA0rTGSZt2Cf/
	J00Zmg3M11wCu5YQ4PIUr1NAFA3Cf5YHB3/c=
X-Received: by 2002:a17:903:124f:b0:2df:9556:6848 with SMTP id d9443c01a7336-2f47b585069mr23008595ad.4.1796982827786;
        Fri, 11 Dec 2026 01:53:47 -0800 (PST)
Received: from codespaces-0b46bb.ktkhmpmw22vebpok31ngjx2qsb.ix.internal.cloudapp.net ([23.97.62.117])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d990f52sm13549745ad.31.2026.12.11.01.53.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 01:53:47 -0800 (PST)
From: =?UTF-8?q?L=C3=AA=20=C4=90=C3=ACnh=20Qu=E1=BB=91c=20H=C6=B0ng?= <bobitanoshi2014@gmail.com>
To: linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	=?UTF-8?q?L=C3=AA=20=C4=90=C3=ACnh=20Qu=E1=BB=91c=20H=C6=B0ng?= <akirasumeragi699@gmail.com>
Subject: [PATCH v2 01/10] docs/translations: add vi_VN skeleton
Date: Fri, 11 Dec 2026 09:53:24 +0000
Message-ID: <20261211095342.53762-1-bobitanoshi2014@gmail.com>
X-Mailer: git-send-email 2.56.0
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

Register Vietnamese as a new translation language: add the vi_VN
index and disclaimer, link it from the translations index and add it
to the language list used by the Sphinx translations extension.

No documents are translated yet; the maintainer field is left empty
until a maintainer volunteers.

Signed-off-by: Lê Đình Quốc Hưng <bobitanoshihung20140502@proton.me>
---
 Documentation/sphinx/translations.py          |  1 +
 Documentation/translations/index.rst          |  1 +
 .../translations/vi_VN/disclaimer-vi_VN.rst   | 10 +++
 Documentation/translations/vi_VN/index.rst    | 71 +++++++++++++++++++
 4 files changed, 83 insertions(+)
 create mode 100644 Documentation/translations/vi_VN/disclaimer-vi_VN.rst
 create mode 100644 Documentation/translations/vi_VN/index.rst

diff --git a/Documentation/sphinx/translations.py b/Documentation/sphinx/translations.py
index a03d4402b4f1..dfefc89809e4 100644
--- a/Documentation/sphinx/translations.py
+++ b/Documentation/sphinx/translations.py
@@ -27,6 +27,7 @@ all_languages = {
     'ko_KR': 'Korean',
     'pt_BR': 'Portuguese (Brazilian)',
     'sp_SP': 'Spanish',
+    'vi_VN': 'Vietnamese',
 }
 
 class LanguagesNode(nodes.Element):
diff --git a/Documentation/translations/index.rst b/Documentation/translations/index.rst
index b6d24f6f17d1..821eb38c9ce6 100644
--- a/Documentation/translations/index.rst
+++ b/Documentation/translations/index.rst
@@ -14,6 +14,7 @@ Translations
    ko_KR/index
    pt_BR/index
    sp_SP/index
+   vi_VN/index
 
 .. _translations_disclaimer:
 
diff --git a/Documentation/translations/vi_VN/disclaimer-vi_VN.rst b/Documentation/translations/vi_VN/disclaimer-vi_VN.rst
new file mode 100644
index 000000000000..81e9a5c57036
--- /dev/null
+++ b/Documentation/translations/vi_VN/disclaimer-vi_VN.rst
@@ -0,0 +1,10 @@
+.. SPDX-License-Identifier: GPL-2.0
+
+.. _vi_disclaimer:
+
+Lưu ý về bản dịch tiếng Việt
+============================
+
+Tài liệu này được tình nguyện viên dịch sang tiếng Việt. Nếu có bất kỳ khác
+biệt nào giữa bản dịch này và bản gốc tiếng Anh (trong thư mục Documentation/),
+bản tiếng Anh là nguồn duy nhất được xem là chính xác.
diff --git a/Documentation/translations/vi_VN/index.rst b/Documentation/translations/vi_VN/index.rst
new file mode 100644
index 000000000000..59c3a44afdb5
--- /dev/null
+++ b/Documentation/translations/vi_VN/index.rst
@@ -0,0 +1,71 @@
+.. SPDX-License-Identifier: GPL-2.0
+
+.. _vi_linux_doc:
+
+===================================
+Tài liệu nhân Linux bằng tiếng Việt
+===================================
+
+.. raw:: latex
+
+	\kerneldocCJKoff
+
+:người duy trì: (chưa có; xem mục "Đóng góp" bên dưới)
+
+Đây là trang gốc của tài liệu nhân Linux bằng tiếng Việt. Bản dịch hiện còn ở
+giai đoạn đầu và chưa đầy đủ. Các mục chưa được dịch sẽ được bổ sung dần.
+
+Tài liệu, cũng như bản thân nhân Linux, luôn được phát triển liên tục. Mọi
+đóng góp cho tài liệu đều được hoan nghênh. Nếu muốn tham gia, bạn có thể đăng
+ký danh sách thư linux-doc tại vger.kernel.org.
+
+Lưu ý
+=====
+
+.. include:: disclaimer-vi_VN.rst
+
+Mục đích của bản dịch là giúp việc đọc và hiểu tài liệu dễ dàng hơn đối với
+những người không rành tiếng Anh, hoặc còn băn khoăn về cách diễn giải, hoặc
+đơn giản là thích đọc bằng ngôn ngữ mẹ đẻ. Tuy nhiên, xin lưu ý rằng tài liệu
+chính thức *duy nhất* là bản tiếng Anh: :ref:`linux_doc`
+
+Rất khó để một thay đổi trong :ref:`linux_doc` được cập nhật ngay lập tức vào
+tất cả các bản dịch. Những người duy trì và đóng góp cho bản dịch theo dõi sự
+thay đổi của tài liệu chính thức và cố gắng giữ cho bản dịch đồng bộ trong
+khả năng của mình. Vì vậy, không có gì bảo đảm rằng một bản dịch luôn được
+cập nhật theo thay đổi mới nhất. Nếu nội dung bạn đọc trong bản dịch không
+khớp với mã nguồn, hãy báo cho người duy trì bản dịch và, nếu có thể, đối
+chiếu thêm với tài liệu tiếng Anh.
+
+Bản dịch không phải là một nhánh (*fork*) của tài liệu chính thức, nên người
+đọc sẽ không tìm thấy ở đây thông tin nào khác với bản tiếng Anh. Mọi bổ sung,
+xóa bỏ hoặc sửa đổi nội dung phải được thực hiện trên tài liệu tiếng Anh
+trước. Sau đó, khi có thể, thay đổi tương tự sẽ được áp dụng cho bản dịch.
+Người duy trì bản dịch chỉ nhận các đóng góp thuần túy liên quan đến công việc
+dịch thuật (ví dụ: bản dịch mới, cập nhật, sửa lỗi).
+
+Bản dịch cố gắng chính xác nhất có thể, nhưng không thể ánh xạ trực tiếp một
+ngôn ngữ sang ngôn ngữ khác. Mỗi ngôn ngữ có ngữ pháp và văn hóa riêng, vì vậy
+một câu tiếng Anh có thể được diễn đạt lại cho phù hợp với tiếng Việt. Do đó,
+khi đọc bản dịch này, bạn có thể thấy một vài khác biệt về cách diễn đạt
+nhưng vẫn truyền tải đúng thông điệp gốc.
+
+Nếu bạn cần giao tiếp với cộng đồng Linux nhưng chưa tự tin viết bằng tiếng
+Anh, bạn có thể nhờ người duy trì bản dịch giúp đỡ.
+
+Đóng góp
+========
+
+Bản dịch tiếng Việt đang tìm người duy trì. Nếu bạn muốn nhận vai trò này,
+hãy bổ sung tên và địa chỉ thư điện tử vào trường ``:người duy trì:`` ở đầu
+tệp này, đồng thời thêm một mục tương ứng vào tệp MAINTAINERS ở thư mục gốc
+của mã nguồn.
+
+Các tài liệu đã dịch
+====================
+
+Hiện chưa có tài liệu nào được dịch. Khi có, các mục sẽ được liệt kê bên dưới
+theo cấu trúc giống tài liệu gốc.
+
+.. toctree::
+   :maxdepth: 1
-- 
2.56.0

