Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556850;
	b=37Z1n1wyvHsCNtiObzhSgmq7jolLi3k/Z3tevHOrBQ166kHloIADyhkb7W9u2u6iJNYp
	 ZzczA6YRk+45HSl9+/LPyhVKW+BDh4dhJZlUiVFtbe9sLPu+CkaYrcYLESWGm4+ozuOqx
	 EzH3zjrFiOg1CFlftDR1fQAKztyL66ntQ3TwOWUfJ71mwoWb5R/Z9NempAHplCSFFEWQS
	 HpHTc/h8wA2++cuw1YsGAEMRrkyCzJbtXtrZJRdHHKI3XBj5l1nShVlTbduxAm1tWufe7
	 9RxS3OyC0nF0EBR4pyYPGs/51h+igSWcLBmKkGuAmnfQc8IJDAY1wK5RExBzJHm49zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556850;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=ilRIoJfw0n+fvZJ0vsVlFLvvyPo8m3Oy7r80T40ztNg=;
	b=h8rBhZuP33qLd1SzZYEltvFwljGw14fFp/Ng7qy9Fdyn7v/pGjkWtQqDWx0IFX/T8tyK
	 jtsYOE7ECehvibfvuqbp6LQZMd/9pn4Z7KJuFY6s5zJpL9Xs90uqZ0rL70K2PxGvN1sZs
	 ij/T4ewzn9pbryBkjxK4z3FSvGSgcQS5EKMUuRJvrPSRZSRrKVZpEwRrEklPuERkeo0lH
	 /DEB3yyVgphlXFfDe4gaORYXGClhUcKssqLGOSYZo7zxUjxeFYyxovyC0vV3ACVsXCuq7
	 WIyM4IZ4WlaJzDIw7baTBZR05dmVVJ0im0Ke6MyDpreo1/WHBoTO7kca/Twpb2vaCgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TkQU6j8B;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95838606A330
	for <linux-doc@vger.kernel.org>; Sun,  6 Dec 2026 11:34:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95838606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TkQU6j8B
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-3874cf7625cso3003708eec.0
        for <linux-doc@vger.kernel.org>; Sun, 06 Dec 2026 03:34:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796556849; x=1797161649; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ilRIoJfw0n+fvZJ0vsVlFLvvyPo8m3Oy7r80T40ztNg=;
        b=TkQU6j8Bjp2oDjMnQo+jnKgOtBgh4iGeOCI/hecA3apK67ZBW8ZvUoO9RgFfeJXJhf
         E25sxqn01v3w33FXOH33sjV9dEPlyLpSW+VXNtWykx+t13h8GrtpEPPvo6cPsSh/LzJF
         q7vYWFaNMSt5c6R/VXwiJ4auE3IHpuhInsYK0974qOxNFyhlcLd4fc1va3MHOdANakwM
         kiDI/uzEvmKmQHRZUelP538S5INSEGWzxYPtNlSZnQBsuaAu9LUSS6Jl71wWWMenve38
         LhxG+jf5WlDU0Fbp6zyxshDpkRWCn6TMTuKAJPupzc2qr0sCpm53S1CVPpcavzrISKIu
         jPVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796556849; x=1797161649;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ilRIoJfw0n+fvZJ0vsVlFLvvyPo8m3Oy7r80T40ztNg=;
        b=Eloervk4ogIbXQ+GXtTpAQCY1wbAY7KrlcBHrg3zwRGv0McFKcD9vTRtWiN6/VmuFX
         1XgD+T2iDJo49Vgss2jpz7zyURjXuMge1HL/cZOGHrwUHdYV9iEr+n8UDEVH55Kfdtom
         7vWTvIFRO27CQQr/5W/+E0YKPi+pMNZlo0RI/b2UE9A5BbQn1jFaDE5U1Ibzw2AEGMAy
         kussz7+/8XW64VlE3xlUAU2C2NrYMmOCwNbYauI1Hz+ftDfV4NMjTm4rkFWWz861afb1
         rcLwKLdmPC3g70OTJDL5J/Jys0RykvevN/YRaRHWhw9kroQO9hknaHFQZhZJMfhmZrou
         /9wQ==
X-Gm-Message-State: AB4q+uGcvYfLdkrF1O2rPNeY1skAOU+4Pj+ZF+8mZocQ/eeP0faVc1ss
	kmNvE2SV0sgofMUfy2YnI/Cn2rfS1kVCfzv7fY8meaH4XIIimgsqbn9SDHVSF9jPZoBGuQ==
X-Gm-Gg: AZFdTZcTfWkZ0d1HBAnwP5MIYxxPTd6Lo7AUW4lzpmWX+uG6s8BVucmWuR+infgNnwX
	HtY4+P7fNtU+/A+s4EjFh57hjk9RFhgT0d4PtMnytEptfX2xAqSK2fk1gtUGq4C/Whw/HEjX8Or
	ajWsAcQimZFRCa7m+atelgcwljuchvKMv7hSxw4KfueT/ej3ejBRUg9hx0lrrp+7gsoitHSQYwE
	a4wX0oj5A4U4RtGWMa5tgMI+hxTh40AgK/cg8ly1qrOTDSa04rJvFM2UKBW9LtIiWRFkbeycQg2
	YEJDP1FUZUj3On0GDmGLUBklNZY0sB60Blg5ZkSCnRvMDZFnxUNizl+RsRJhNltOtU+1K3mBJsA
	7vWQlXEXbPxJKTqMADlbTgUPZ870MzWTihZdNgBbJp1ZA0h7FrYYmVMuskHpHCdG8Lt+MxvCEU2
	u0i4Zasg+1/+lbwKJVnMvJ2zfvw5vP6LZFQaQrsXBrhJhsVJ/A5g374WOBlEqBJ0DVwWaQQtm1k
	20wFe7dHHegGk8wHeZU6MPr9awJMd6OJQXrS9nk/3c78X31rUxfWcoQ50WrgynpFGduO9ePEs5z
	LCMA310hpVOM6TV5oJbOB1Gxef87/R+RI0uVbptj/NdSLiFfn2ulrte0Dme8rjpG81N73OthEc8
	hu13uy9gzpARaRaQqSUh1HauAigQy5sMO101S3tqXTsCSB9YRdrOam3fK+YglKeCGV8rYvhQnpS
	O18JV4RfU3kdEHZw==
X-Received: by 2002:a05:7301:d811:b0:386:9d31:2d18 with SMTP id 5a478bee46e88-38751e4df27mr6810306eec.0.1796556848479;
        Sun, 06 Dec 2026 03:34:08 -0800 (PST)
Received: from cs-138426738514-default.asia-southeast1-b.c.k3a175a5f60fae8ea-tp.internal (232.152.240.35.bc.googleusercontent.com. [35.240.152.232])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5e7dsm32832815eec.19.2026.12.06.03.34.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 03:34:08 -0800 (PST)
From: bobbyshop-vui <hqm.langtiengnhat@gmail.com>
To: linux-doc@vger.kernel.org
Cc: corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	Claude <noreply@anthropic.com>,
	bobbyshop-vui <akirasumeragi699@gmail.com>
Subject: [PATCH 02/10] docs/translations/vi_VN: translate first process/ documents
Date: Sun,  6 Dec 2026 11:33:22 +0000
Message-ID: <20261206113354.3916-3-hqm.langtiengnhat@gmail.com>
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

Add Vietnamese translations of development-process,
programming-language, code-of-conduct and conclave, plus a process
index listing the translated documents, and link it from the vi_VN
index.

Co-Authored-By: Claude Sonnet 5.5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_01CY6mfC1JEHRmRrfMEH1SAH
Signed-off-by: bobbyshop-vui <akirasumeragi699@gmail.com>
---
 Documentation/translations/vi_VN/index.rst    | 10 ++-
 .../vi_VN/process/code-of-conduct.rst         | 86 +++++++++++++++++++
 .../translations/vi_VN/process/conclave.rst   | 39 +++++++++
 .../vi_VN/process/development-process.rst     | 19 ++++
 .../translations/vi_VN/process/index.rst      | 45 ++++++++++
 .../vi_VN/process/programming-language.rst    | 60 +++++++++++++
 6 files changed, 255 insertions(+), 4 deletions(-)
 create mode 100644 Documentation/translations/vi_VN/process/code-of-conduct.rst
 create mode 100644 Documentation/translations/vi_VN/process/conclave.rst
 create mode 100644 Documentation/translations/vi_VN/process/development-process.rst
 create mode 100644 Documentation/translations/vi_VN/process/index.rst
 create mode 100644 Documentation/translations/vi_VN/process/programming-language.rst

diff --git a/Documentation/translations/vi_VN/index.rst b/Documentation/translations/vi_VN/index.rst
index 59c3a44afd..626061b968 100644
--- a/Documentation/translations/vi_VN/index.rst
+++ b/Documentation/translations/vi_VN/index.rst
@@ -61,11 +61,13 @@ hãy bổ sung tên và địa chỉ thư điện tử vào trường ``:ngườ
 tệp này, đồng thời thêm một mục tương ứng vào tệp MAINTAINERS ở thư mục gốc
 của mã nguồn.
 
-Các tài liệu đã dịch
-====================
+Làm việc với cộng đồng phát triển
+=================================
 
-Hiện chưa có tài liệu nào được dịch. Khi có, các mục sẽ được liệt kê bên dưới
-theo cấu trúc giống tài liệu gốc.
+Các hướng dẫn cơ bản để tương tác với cộng đồng phát triển nhân và để công
+sức của bạn được đưa vào nhân. Hiện mới có một phần các tài liệu được dịch.
 
 .. toctree::
    :maxdepth: 1
+
+   process/index
diff --git a/Documentation/translations/vi_VN/process/code-of-conduct.rst b/Documentation/translations/vi_VN/process/code-of-conduct.rst
new file mode 100644
index 0000000000..028b47b515
--- /dev/null
+++ b/Documentation/translations/vi_VN/process/code-of-conduct.rst
@@ -0,0 +1,86 @@
+.. SPDX-License-Identifier: GPL-2.0
+
+.. _vi_VN_code_of_conduct:
+
+Quy tắc ứng xử Contributor Covenant
++++++++++++++++++++++++++++++++++++
+
+Cam kết của chúng tôi
+=====================
+
+Vì lợi ích của việc xây dựng một môi trường cởi mở và thân thiện, chúng tôi,
+với tư cách là người đóng góp và người duy trì, cam kết biến việc tham gia dự
+án và cộng đồng của chúng tôi thành trải nghiệm không có quấy rối đối với mọi
+người, bất kể tuổi tác, vóc dáng, khuyết tật, sắc tộc, đặc điểm giới tính, bản
+dạng và biểu đạt giới, mức độ kinh nghiệm, trình độ học vấn, địa vị kinh tế
+xã hội, quốc tịch, ngoại hình, chủng tộc, tôn giáo, hay xu hướng và bản dạng
+tình dục.
+
+Các chuẩn mực của chúng tôi
+===========================
+
+Ví dụ về hành vi góp phần tạo nên môi trường tích cực gồm có:
+
+* Dùng ngôn ngữ thân thiện và hòa nhập
+* Tôn trọng những quan điểm và trải nghiệm khác biệt
+* Tiếp nhận lời phê bình mang tính xây dựng một cách lịch thiệp
+* Tập trung vào điều tốt nhất cho cộng đồng
+* Thể hiện sự đồng cảm với các thành viên khác trong cộng đồng
+
+
+Ví dụ về hành vi không thể chấp nhận của người tham gia gồm có:
+
+* Dùng ngôn ngữ hay hình ảnh mang tính tình dục và có những lời gạ gẫm hoặc
+  chú ý tình dục không được hoan nghênh
+* Khiêu khích, bình luận lăng mạ/miệt thị, và công kích cá nhân hoặc chính trị
+* Quấy rối công khai hoặc riêng tư
+* Công bố thông tin riêng tư của người khác, chẳng hạn địa chỉ thực hoặc địa
+  chỉ điện tử, khi chưa được cho phép rõ ràng
+* Những hành vi khác có thể được xem là không phù hợp trong môi trường chuyên
+  nghiệp
+
+
+Trách nhiệm của chúng tôi
+=========================
+
+Người duy trì có trách nhiệm làm rõ các chuẩn mực về hành vi chấp nhận được và
+được kỳ vọng sẽ có hành động khắc phục thích đáng, công bằng khi có bất kỳ
+trường hợp hành vi không thể chấp nhận nào.
+
+Người duy trì có quyền và trách nhiệm xóa, chỉnh sửa hoặc từ chối các bình
+luận, commit, mã nguồn, chỉnh sửa wiki, issue và những đóng góp khác không phù
+hợp với Quy tắc ứng xử này, hoặc cấm tạm thời hay vĩnh viễn bất kỳ người đóng
+góp nào có những hành vi khác mà họ cho là không phù hợp, đe dọa, xúc phạm hoặc
+gây hại.
+
+Phạm vi áp dụng
+===============
+
+Quy tắc ứng xử này áp dụng cả trong không gian của dự án và trong không gian
+công cộng khi một cá nhân đại diện cho dự án hoặc cộng đồng của dự án. Ví dụ
+về việc đại diện cho dự án hoặc cộng đồng gồm dùng địa chỉ thư điện tử chính
+thức của dự án, đăng bài qua tài khoản mạng xã hội chính thức, hoặc đóng vai
+trò đại diện được chỉ định tại một sự kiện trực tuyến hay trực tiếp. Việc đại
+diện cho một dự án có thể được người duy trì dự án quy định và làm rõ thêm.
+
+Thực thi
+========
+
+Các trường hợp lạm dụng, quấy rối hoặc hành vi không thể chấp nhận khác có thể
+được báo cáo bằng cách liên hệ Ủy ban Quy tắc ứng xử theo địa chỉ
+<conduct@kernel.org>. Mọi khiếu nại sẽ được xem xét và điều tra, và sẽ có phản
+hồi được cho là cần thiết và phù hợp với hoàn cảnh. Ủy ban Quy tắc ứng xử có
+nghĩa vụ giữ bí mật về người báo cáo sự việc. Chi tiết cụ thể về các chính
+sách thực thi có thể được đăng riêng.
+
+Ghi nhận nguồn
+==============
+
+Quy tắc ứng xử này được phỏng theo Contributor Covenant, phiên bản 1.4, có tại
+https://www.contributor-covenant.org/version/1/4/code-of-conduct.html
+
+Diễn giải
+=========
+
+Xem tài liệu :ref:`code_of_conduct_interpretation` để biết cộng đồng nhân Linux
+sẽ diễn giải tài liệu này như thế nào.
diff --git a/Documentation/translations/vi_VN/process/conclave.rst b/Documentation/translations/vi_VN/process/conclave.rst
new file mode 100644
index 0000000000..bf5c4eada2
--- /dev/null
+++ b/Documentation/translations/vi_VN/process/conclave.rst
@@ -0,0 +1,39 @@
+.. SPDX-License-Identifier: GPL-2.0
+
+Tính liên tục của dự án nhân Linux
+==================================
+
+Dự án phát triển nhân Linux được phân tán rộng rãi, với hơn 100 người duy trì,
+mỗi người lo cho các thay đổi đi qua kho mã riêng của mình. Tuy nhiên, bước
+cuối cùng mang tính tập trung: các thay đổi được kéo (pull) vào kho mã chính
+(mainline). Việc đó thường do Linus Torvalds thực hiện, nhưng như bản phát
+hành 4.19 năm 2018 đã chứng minh, còn có những người khác có thể làm công việc
+này khi cần.
+
+Nếu những người duy trì kho mã đó không còn sẵn lòng hoặc không còn khả năng
+làm việc này nữa (kể cả việc hỗ trợ chuyển giao), dự án sẽ cần tìm một hoặc
+nhiều người thay thế mà không chậm trễ. Quy trình thực hiện việc đó được liệt
+kê dưới đây. $ORGANIZER là người tổ chức Maintainer Summit gần nhất hoặc, nếu
+không có, là Chủ tịch Technical Advisory Board (TAB) hiện tại của Linux
+Foundation (LF).
+
+- Trong vòng 72 giờ, $ORGANIZER sẽ mở một cuộc thảo luận với những người được
+  mời tham dự Maintainers Summit vừa kết thúc gần nhất. Một cuộc họp giữa
+  những người được mời đó và TAB, trực tuyến hoặc trực tiếp, sẽ được ấn định
+  càng sớm càng tốt theo cách tối đa hóa số người có thể tham gia.
+
+- Nếu trong 15 tháng qua không có Maintainers Summit nào, danh sách người được
+  mời cho cuộc họp này sẽ do TAB quyết định.
+
+- Những người được mời tham dự cuộc họp này có thể mời thêm những người duy
+  trì khác khi cần.
+
+- Cuộc họp này, do $ORGANIZER chủ trì, sẽ xem xét các phương án quản lý lâu dài
+  kho mã nhân cấp cao nhất, phù hợp với kỳ vọng rằng phương án đó tối đa hóa
+  sức khỏe lâu dài của dự án và cộng đồng.
+
+- Trong vòng hai tuần, một đại diện của nhóm này sẽ thông báo cho cộng đồng
+  rộng hơn, qua danh sách thư ksummit@lists.linux.dev, về các bước tiếp theo.
+
+Linux Foundation, theo sự hướng dẫn của TAB, sẽ thực hiện các bước cần thiết
+để hỗ trợ và triển khai kế hoạch này.
diff --git a/Documentation/translations/vi_VN/process/development-process.rst b/Documentation/translations/vi_VN/process/development-process.rst
new file mode 100644
index 0000000000..a0fb18fdfa
--- /dev/null
+++ b/Documentation/translations/vi_VN/process/development-process.rst
@@ -0,0 +1,19 @@
+.. SPDX-License-Identifier: GPL-2.0
+
+.. _vi_VN_development_process_main:
+
+Hướng dẫn về quy trình phát triển nhân Linux
+============================================
+
+Mục đích của tài liệu này là giúp các nhà phát triển (và người quản lý của họ)
+làm việc với cộng đồng phát triển mà ít gặp trở ngại nhất. Tài liệu cố gắng
+ghi lại cách cộng đồng này vận hành, theo cách dễ tiếp cận với những người
+chưa quen thuộc sâu với việc phát triển nhân Linux (hay thực ra là với việc
+phát triển phần mềm tự do nói chung). Dù có một số nội dung kỹ thuật, đây chủ
+yếu là phần thảo luận hướng về quy trình và không đòi hỏi kiến thức sâu về
+lập trình nhân để có thể hiểu.
+
+.. toctree::
+   :caption: Contents
+   :numbered:
+   :maxdepth: 2
diff --git a/Documentation/translations/vi_VN/process/index.rst b/Documentation/translations/vi_VN/process/index.rst
new file mode 100644
index 0000000000..7f05729d7e
--- /dev/null
+++ b/Documentation/translations/vi_VN/process/index.rst
@@ -0,0 +1,45 @@
+.. SPDX-License-Identifier: GPL-2.0
+
+.. raw:: latex
+
+	\renewcommand\thesection*
+	\renewcommand\thesubsection*
+
+.. _vi_VN_process_index:
+
+=======================================
+Làm việc với cộng đồng phát triển nhân
+=======================================
+
+Bạn muốn trở thành nhà phát triển nhân Linux? Chào mừng bạn! Bên cạnh rất
+nhiều điều cần học về nhân theo khía cạnh kỹ thuật, việc tìm hiểu cách cộng
+đồng của chúng tôi vận hành cũng quan trọng không kém. Đọc các tài liệu này sẽ
+giúp bạn dễ dàng đưa thay đổi của mình vào nhân hơn nhiều, với ít rắc rối nhất.
+
+Chỉ những tài liệu đã được dịch mới được liệt kê dưới đây. Các tài liệu còn lại
+có thể xem trong bản tiếng Anh tại :ref:`process_index`.
+
+Giới thiệu về cách phát triển nhân vận hành
+-------------------------------------------
+
+.. toctree::
+   :maxdepth: 1
+
+   Hướng dẫn về quy trình phát triển nhân Linux <development-process>
+
+Công cụ và hướng dẫn kỹ thuật cho nhà phát triển nhân
+-----------------------------------------------------
+
+.. toctree::
+   :maxdepth: 1
+
+   programming-language
+
+Các hướng dẫn về chính sách và tuyên bố của nhà phát triển
+----------------------------------------------------------
+
+.. toctree::
+   :maxdepth: 1
+
+   code-of-conduct
+   conclave
diff --git a/Documentation/translations/vi_VN/process/programming-language.rst b/Documentation/translations/vi_VN/process/programming-language.rst
new file mode 100644
index 0000000000..d6e5f9633c
--- /dev/null
+++ b/Documentation/translations/vi_VN/process/programming-language.rst
@@ -0,0 +1,60 @@
+.. SPDX-License-Identifier: GPL-2.0
+
+.. _vi_VN_programming_language:
+
+Ngôn ngữ lập trình
+==================
+
+Nhân Linux được viết bằng ngôn ngữ lập trình C [c-language]_. Chính xác hơn,
+nó thường được biên dịch bằng ``gcc`` [gcc]_ với tùy chọn ``-std=gnu11``
+[gcc-c-dialect-options]_: phương ngữ GNU của ISO C11. ``clang`` [clang]_ cũng
+được hỗ trợ; xem tài liệu về
+:ref:`Biên dịch nhân Linux bằng Clang/LLVM <kbuild_llvm>`.
+
+Phương ngữ này chứa nhiều phần mở rộng của ngôn ngữ [gnu-extensions]_, và
+nhiều phần trong số đó được dùng trong nhân như một điều hiển nhiên.
+
+Thuộc tính (attribute)
+----------------------
+
+Một trong những phần mở rộng phổ biến được dùng khắp nhân là các thuộc tính
+[gcc-attribute-syntax]_. Thuộc tính cho phép đưa vào ngữ nghĩa do cài đặt quy
+định cho các thực thể của ngôn ngữ (như biến, hàm hoặc kiểu) mà không cần thay
+đổi đáng kể cú pháp của ngôn ngữ (ví dụ thêm một từ khóa mới) [n2049]_.
+
+Trong một số trường hợp, thuộc tính là tùy chọn (tức là trình biên dịch không
+hỗ trợ chúng vẫn phải sinh ra mã đúng, dù có thể chậm hơn hoặc thực hiện ít
+kiểm tra/chẩn đoán lúc biên dịch hơn).
+
+Nhân định nghĩa các từ khóa giả (ví dụ ``__pure``) thay vì dùng trực tiếp cú
+pháp thuộc tính của GNU (ví dụ ``__attribute__((__pure__))``), nhằm phát hiện
+tính năng nào có thể dùng và/hoặc để rút ngắn mã.
+
+Xem ``include/linux/compiler_attributes.h`` để biết thêm thông tin.
+
+Rust
+----
+
+Nhân hỗ trợ ngôn ngữ lập trình Rust [rust-language]_ thông qua
+``CONFIG_RUST``. Mã được biên dịch bằng ``rustc`` [rustc]_ với
+``--edition=2021`` [rust-editions]_. Edition là cách đưa vào những thay đổi
+nhỏ của ngôn ngữ mà không tương thích ngược.
+
+Ngoài ra, nhân còn dùng một số tính năng chưa ổn định
+[rust-unstable-features]_. Các tính năng chưa ổn định có thể thay đổi trong
+tương lai, vì vậy một mục tiêu quan trọng là đạt tới trạng thái chỉ còn dùng
+các tính năng ổn định.
+
+Xem Documentation/rust/index.rst để biết thêm thông tin.
+
+.. [c-language] http://www.open-std.org/jtc1/sc22/wg14/www/standards
+.. [gcc] https://gcc.gnu.org
+.. [clang] https://clang.llvm.org
+.. [gcc-c-dialect-options] https://gcc.gnu.org/onlinedocs/gcc/C-Dialect-Options.html
+.. [gnu-extensions] https://gcc.gnu.org/onlinedocs/gcc/C-Extensions.html
+.. [gcc-attribute-syntax] https://gcc.gnu.org/onlinedocs/gcc/Attribute-Syntax.html
+.. [n2049] http://www.open-std.org/jtc1/sc22/wg14/www/docs/n2049.pdf
+.. [rust-language] https://www.rust-lang.org
+.. [rustc] https://doc.rust-lang.org/rustc/
+.. [rust-editions] https://doc.rust-lang.org/edition-guide/editions/
+.. [rust-unstable-features] https://github.com/Rust-for-Linux/linux/issues/2
-- 
2.43.0

