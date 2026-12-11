Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796982223;
	b=Zn2oEMYW72nfqboyubuLJYUxldqIiVHWM7tsRcIs3MynPK+fn04ewswlivOM4ZHcgqwZ
	 yWC+S8W4Qrk7PcvTk8Er73i0OOuKx9W5zUejkNchWT4dyRfXQx0IHhXmBGteKxD4M2ZRv
	 x7odmqRFtgMK+cNjJ4MHt3FAT4C5YdMjDS/e9hr6+SrdOHtYxsTlO6XhswwWWBDnjZUD4
	 EMN1esM0ehhe3Fy5YHHVavWXzNPqRRqxe9SfFkSiWYG/ljpwatQGJ4f46kMKE9jI6gE59
	 mPDdq+EMnxxOIoCxl4hKY+O7YtUh/5KsjgPYgc8sDKKQkY+u15I01injvsYi0nH/9vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796982223;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=V6EdLP/BB8Mm80OL+AA6cD2stFffIIbm4z4H4K3hUTk=;
	b=PXPMGBwl52A2eCXiRwLRygGdfHsuUwhHJUk7Z46y6XoxanaRrLTaYuNKorX2bqwpnA2o
	 77158h8SCDrMUYwS8WU4aBavZffo+PwZWKloCQwTDWfRqF+29FaHRcXGg3E0+SXpI6d+f
	 XibzPCEWT1dtiLl4juOW08C6Teep7EN0+nENH094UCgIC6YWpU+wnD/+bXNLZOG4Gg+vv
	 gQT5JSJoKNqwC8Em/wLXu1nW7KbalDNxYgGfETsDNt5PETUaVeVeWeQzshFKx5K7Xo13v
	 PSvUoEp51ciqVh7Amzjn6onRbE3dycRE5JwTH9pPq5bwZwLMhl/PvdYIpktoxjBGwIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z++9abTs;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B51F5606A6AD
	for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 09:43:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B51F5606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z++9abTs
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b58cdb9088so262309a91.0
        for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 01:43:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796982213; x=1797587013; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V6EdLP/BB8Mm80OL+AA6cD2stFffIIbm4z4H4K3hUTk=;
        b=z++9abTsgIvPnboxeQq8ECJR0LKOhQFOBKxXmDs125d3KIRFNP1gVgtI8Dgt3iN9WX
         lczaLFdHiHQaSLQ0So/XAP2xyBkFuh4VST9WWS/ElEXfVLQ3IUvmSesifwn1p+seOZZs
         wZS+LJqbRXzM8eq+WKnuw1DlU41fw4C5PHUB8kesToh5GcevGsgg864VZiwBz//1MEE/
         rqjji9mQ5JviCT7TuZ1ZbbmvUOaR3EfLMlDSF1VHxMaJfcLcs4VZl/uRcY9u/M128Q38
         oEnr4CctStCmcCL52Ogdo5jUCEFtDYKGdU6UDVWol7Ly0+gSbONIhTfTuhilUmvRK4wv
         fyfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796982213; x=1797587013;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V6EdLP/BB8Mm80OL+AA6cD2stFffIIbm4z4H4K3hUTk=;
        b=lOsguc4cx/FbXYdQMkAZ2EXKqrkmPO/z8V+D6JiXHzOZpaM418Uhp81d5INyWYIBcr
         UxKD8QmkiV445f38lX9Yzsjxv2GYEstzYRgooj1Plz+XEILtc8pnjQ2WQMvM3wzvC8qY
         7UTQp9oTsr7qwW3L6mwRMsv/LXepKq8KshNzWC2o6aQlAi206sIBgiiVf6vmjPKM5f/O
         j+Y5nOmQfRk9i3KIsAJ5hJdDiJsSaSG9zAk/DfnpulZDQrroZOmIEWOsev0a5Wb0FaH/
         L49eB7cj/y5JUlf59awn5WR+EUphlee3a9VxvohuKaXgXkQy6eaU1Pk3ynE/6mbomX55
         b4jw==
X-Gm-Message-State: AB4q+uG2OVzyjo6oMVAcrHFd6Gu1G6RpunqSub119ucs1Z2lL5uO3tu6
	8yvQxbGyl1ex+TTGeqRCeyVuqjUG+wx4dGVRcHSgRYSskQuiX7E0Bp2j3qn6Jqv+76k=
X-Gm-Gg: AZFdTZfm6B/3GESkzkpg6ODbNwkXLJ/mR143COU6WXUJRNH4X1f/CtsYDbbmDMNnat2
	jA4Sb4pN30Mh08uMaNvpBbYpKJNdC5lA1ofHZ5MOGKPWOvzVy3/e3nVH+5rPp0yRnTyurq8xDto
	9cwdEVwobIMv+qfwitEhKNDdK9nG2zZPu2PlAw6e3BBOIEntflbqBzDojAXYid2mcqIg33kfY3U
	IvLBjXsbGD1ehryAybGvWAqbqghQh/P1em6QzRDXC/C2GVo+arrXIpIaU9Nvn1If7xfmgFpysgW
	a6fxbqYFTe50xLM8r6aMxWuxYrgBuNZb3SZzwxBH5aQ00dlKNAYt5aG0385clGR9GzrivdAqZPx
	Pxx0sl90LhPHbN2Xxb7FCyMpBpEgAHvEU5ztGyyVD7Ac7+OH6svorrM/IQ3FseUwBIRS7AitBnn
	Av44GIawMPd7PVktK0Cbe2zZFzQ5AWhzLnYREU9/GPzG90hzyHVUzilj9sA9ayaJHvcTBUj2UYw
	wVQ6OXne8N60iruyaBr55m8A6LP/GRlk5YhmeK9okCfiRRxe2ISsxr0QSrVIHMtEZenQvcPBN3b
	mb1TO+bVZyoSncgxJdh2iw3S7AwvF9iczY4tEEjuzvDXjpRdvBMQIbTCMtm9QteXy+7CcrBguWJ
	2hLsr49vd/yPicWuW4h4tCkJmsJ3MD5jQbz0aPx7QgecdY7pAr+ZJGTGs
X-Received: by 2002:a17:90b:5628:b0:3b4:d22:85fa with SMTP id 98e67ed59e1d1-3b8ba6e281amr1642665a91.14.1796982212700;
        Fri, 11 Dec 2026 01:43:32 -0800 (PST)
Received: from codespaces-0b46bb.ktkhmpmw22vebpok31ngjx2qsb.ix.internal.cloudapp.net ([23.97.62.117])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf488d69sm2722140a91.6.2026.12.11.01.43.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 01:43:32 -0800 (PST)
From: =?UTF-8?q?L=C3=AA=20=C4=90=C3=ACnh=20Qu=E1=BB=91c=20H=C6=B0ng?= <bobitanoshi2014@gmail.com>
To: linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	=?UTF-8?q?L=C3=AA=20=C4=90=C3=ACnh=20Qu=E1=BB=91c=20H=C6=B0ng?= <akirasumeragi699@gmail.com>
Subject: [PATCH v2 01/10] docs/translations: add vi_VN skeleton
Date: Fri, 11 Dec 2026 09:43:07 +0000
Message-ID: <20261211094327.45605-1-bobitanoshi2014@gmail.com>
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

From: Claude <noreply@anthropic.com>

Register Vietnamese as a new translation language: add the vi_VN
index and disclaimer, link it from the translations index and add it
to the language list used by the Sphinx translations extension.

No documents are translated yet; the maintainer field is left empty
until a maintainer volunteers.

Co-Authored-By: Claude Sonnet 5.5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_01CY6mfC1JEHRmRrfMEH1SAH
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
index a03d4402b4f..dfefc89809e 100644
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
index b6d24f6f17d..821eb38c9ce 100644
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
index 00000000000..81e9a5c5703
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
index 00000000000..59c3a44afdb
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

