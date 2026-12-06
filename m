Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556847;
	b=bSFOgabV4Bf9nCUvrjYOc6o0pdE0AQsh6+RPPzQ94DZKoa4EOb+/xmOmnU74Ri/sDEm/
	 FEH+U5l3Rhy+bh6aLRNN2aYxYv5YzKjNAkruYeEHbpyFPgGipT5f7VdO+PTKaYvE2GL45
	 jSU6SrFjDxK1aq5KQMZ3WR/B/IrYZTnCUSQVXhIdgA2g7x2i8MmLahn6r3AntKJSf69d9
	 3uIBouXp+1a0KY7beEoA47Wg16ioyoom7bXeAzLNsVe7KCHE+qe87IfBrrXd2iT0w3ZU0
	 VetCZsl/rPx2DKqVDBDIRpd3gVjimTfvfTWrYGWn2oe6N/KQ/XiEbJ3MZFYL6tD83ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556847;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=5mW4OVH+m+Yt4NasbeIajp+v95JA6DEGomyD7t9H7Jg=;
	b=Vz0zrBuv2ljh4PePZH2h2L4vTNOcqa1YCP7ZV9DP3+koev/zJ0dsM9FPr/XRxBOKoAl4
	 teGmSeBWG8wSk8eA9VLd1FIMbXkJ0G6MzpMtGUBicCjhrH97FimB82n3ITPe+qvHcCY/w
	 Wdm2Pe7zSob5iM+0qi+tlsIxoTkNc0U2+w90rFkfkPIh9UN+2yMgzB6gJ20hWdfo21rG/
	 +HSXSXsw2FLxIs+5Xn3ev+Kxhe89c70cuY/2J2bwE3zV68Sbtv7tOf772lIX6ps9pITCt
	 0qzKHTtTAclwIQcwpB825jH1mZ5R3FUZbrFMRUxTMOatRNmKl53yYqbftTTqdYK6EOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wLz+GvdV;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4754C606A324
	for <linux-doc@vger.kernel.org>; Sun,  6 Dec 2026 11:34:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4754C606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wLz+GvdV
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-386d1859e1cso2354385eec.0
        for <linux-doc@vger.kernel.org>; Sun, 06 Dec 2026 03:34:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796556846; x=1797161646; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5mW4OVH+m+Yt4NasbeIajp+v95JA6DEGomyD7t9H7Jg=;
        b=wLz+GvdVebPdM6+ih2dpfQft15maCHRmYBdgJERkDvzzCBNka7lcR4clB21p8xTPsH
         b+ra3hGP5uAqbD2CNn5XskMycQ/cBxHo+iJ1Ae8CXivyhhAFRbJ77f+qCS6WCoUT5GdT
         ujT0zuJTIhSvCAldg83P2Kh5gVcVhS8mFPL/YxnxWUjxq1W/Z/YNhhriRZ+wutEMKJf+
         PnXcejbwPxJhuDXIsYyzIR4roo84yS5TZOElNApFZ/I8BawookM3L5yb6kRmH+eEC5yF
         cjS3Sgvs5lCKVmSBgvG0CzKz/ERiqFGqXUFnqWBaFkJY8xkYgNMq0QKD23n0lgT3Q9K4
         +f9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796556846; x=1797161646;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5mW4OVH+m+Yt4NasbeIajp+v95JA6DEGomyD7t9H7Jg=;
        b=Jrm79OL2g6NrPk7qhNv/h1okOb2DWBe3zBcEXJOthUDj4DFc3NYPMydBmLMAqGafLy
         87PEtnpdq3rOz5UbjsIu8ADGMi7rfN9TtRqkEGww9riyCMgT0GQWTMuR0Dwwfdo2NaZw
         BZtBicX5XcA4XlSoSRKVWUr7cqoTseCYGBaf4QygJnm9rub77sk36wawIgZrIHPOAzQn
         lIXly3kmlmu7VdJIZlmTLritdN1og2B9QFWyWHzXm6sER16XF0HZWi6zUubBVzWf6kud
         /npo6M14xPk9XAGYi1QyZkmMANE5SB27bgnelz8GhmhjEtlC8A8Yb0LrE6U3PmUTLqmO
         gLOA==
X-Gm-Message-State: AB4q+uGkWQEM4oXgBnZ+YfLeO4jNiqO8YlBb/WQk1h/ednJRr8j5J582
	/q5/Z/Y0lVaP/Thjr87a0aBEFApPQXd5tWtuYyx7dPXvrcbefUajo9+ShUT5jewX
X-Gm-Gg: AZFdTZcrADLNh7d+fHDJuFMxXcoa4v4kg7EOuNSkSYKAQF/O+OX+CPyzSjlVlRLf1r3
	Np+/mRQpFa/F9mOzJ5J/CGZqnndKQpcPLjLyyA7LpDoWHNLPK6Zrl8KBxiG4/ew2gH1AjcUGrFj
	TVoi/F/IrvTpfYGam18iLmHjgUiDKWi7bvwOT0gAc6NPoZOmzqev5SwdJb6eSxzIyVAcY3OQsvR
	dAiBFY/DwLlOVypd0JFT4UqY03jSkuJq09/GpJXQZsyGsJJTnS/na3Cwjv3p1mSgALozIGVoCU9
	8MJldVMZUfukHt4QhV8P1dSo2Oz1mjePp/53CiRcWcOdo+t2SgWDGRjLIT1lK+xBoyXwradnv0C
	MfETA2WeBfvwRH7TB40qAUkxVJlky4+NNMNG5cx0n9UXRjdh9moVWWhJDuy2/oj7340OffzGZ1X
	gIb/3S4KrK7zA/NR5osqFhVv87Lm/esdK3FtJrUNT5+noRO7l0dhsE4K7uyBcJ3Svs+iZOcSZEw
	1bejMS0mx0r9SseqL0rVrnbjPftQP2+bcsW0x9xk2vIjB1wdUF9KO10u/aW0IH+DmGsTKpPG9B3
	twJ2y212QRFkQjbxX9MO8QCo8qoMCxWP8ZTCoOE1nik+lWr9uaCjBT/yrraZiAtcKj/ZuVdD/E8
	y/vgVCv/3RLBgf2pOFXhrKyJIXfgqoWLdJmRMEy9xYMsKoQoXeQxC5ZDmBZXucnsz2Hoz7sIxXV
	5oqixFAmhtNEtprg==
X-Received: by 2002:a05:7300:81:b0:386:b4f1:dab0 with SMTP id 5a478bee46e88-38742bbf464mr9685959eec.1.1796556846216;
        Sun, 06 Dec 2026 03:34:06 -0800 (PST)
Received: from cs-138426738514-default.asia-southeast1-b.c.k3a175a5f60fae8ea-tp.internal (232.152.240.35.bc.googleusercontent.com. [35.240.152.232])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5e7dsm32832815eec.19.2026.12.06.03.34.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 03:34:05 -0800 (PST)
From: bobbyshop-vui <hqm.langtiengnhat@gmail.com>
To: linux-doc@vger.kernel.org
Cc: corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	Claude <noreply@anthropic.com>,
	bobbyshop-vui <akirasumeragi699@gmail.com>
Subject: [PATCH 01/10] docs/translations: add vi_VN skeleton
Date: Sun,  6 Dec 2026 11:33:21 +0000
Message-ID: <20261206113354.3916-2-hqm.langtiengnhat@gmail.com>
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

Register Vietnamese as a new translation language: add the vi_VN
index and disclaimer, link it from the translations index and add it
to the language list used by the Sphinx translations extension.

No documents are translated yet; the maintainer field is left empty
until a maintainer volunteers.

Co-Authored-By: Claude Sonnet 5.5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_01CY6mfC1JEHRmRrfMEH1SAH
Signed-off-by: bobbyshop-vui <akirasumeragi699@gmail.com>
---
 Documentation/sphinx/translations.py          |  1 +
 Documentation/translations/index.rst          |  1 +
 .../translations/vi_VN/disclaimer-vi_VN.rst   | 10 +++
 Documentation/translations/vi_VN/index.rst    | 71 +++++++++++++++++++
 4 files changed, 83 insertions(+)
 create mode 100644 Documentation/translations/vi_VN/disclaimer-vi_VN.rst
 create mode 100644 Documentation/translations/vi_VN/index.rst

diff --git a/Documentation/sphinx/translations.py b/Documentation/sphinx/translations.py
index a03d4402b4..dfefc89809 100644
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
index b6d24f6f17..821eb38c9c 100644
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
index 0000000000..81e9a5c570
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
index 0000000000..59c3a44afd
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
2.43.0

