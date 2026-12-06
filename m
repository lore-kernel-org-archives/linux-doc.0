Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556852;
	b=m9YR2UTP7yEMYM37e5OtlRS+sHmUGgmr62UqfCIwMKCGF1N+tXjXsN3snnk0MTDYytxV
	 YmIO49gOC7r07a7KjiETnUAfHQD86bTt/bp0jW8Ze0TEqpX6lW/z0q/SULnEjr//80C8X
	 ZIaPOnMZutHeGc+FAoibX+eFcZPY5IOKKx9bBnRAyPpzdUKEMS+7q+PomSVyse+qZEGWG
	 xuu/iM/0mQDgA7z0IORVitQz8dcUCYWex148rBIMd/lckUOjCbkBVpmmIKlGjlr7bnHDj
	 OxxjDLCLfmA2rocVPLfsJjNk3wmOMMCwSsTB/hhI9+xkSKWe931A11L22AsQn6+0jFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556852;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=Y/joJUyGAuSb5flOVA3dPZiKA6oJPV2Iny5qxdFNaGM=;
	b=3ohVmXP54yjfz2XXkX4tzFBspa+rGlESnpEYndC7LfsM6zvQMFmxMxlIYDYew+lCjEV3
	 nHZkeJOs783lXJeTpIg2hmlddgRpMbhD1AN0+gaA5hJX/NmJ4Wz8Mi2+/WpHy48Ml4Ala
	 jXkSTEEj5caDmMYdipJQHMnxf/weam3UQpLz3XIKdCNqerY2FcfyOvEHTxMJlRZnxooxF
	 WXECmNv0FyDl7zNxlN8gq/w/ufELjtRw1PtbjpGXiWMjsZJzALZ1SY0xNpvnH5LkvUW60
	 CoiTiZBhX25ExXsf8E4SkeceKr9GcZL4qQw7OYxu8eoKdyZZjf/3zjn5O+WP9OjryfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gEUt6Jkj;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B032606A321
	for <linux-doc@vger.kernel.org>; Sun,  6 Dec 2026 11:34:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B032606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gEUt6Jkj
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38699cf08dfso3551534eec.1
        for <linux-doc@vger.kernel.org>; Sun, 06 Dec 2026 03:34:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796556851; x=1797161651; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Y/joJUyGAuSb5flOVA3dPZiKA6oJPV2Iny5qxdFNaGM=;
        b=gEUt6JkjIhnSJ5/z7WJJFWWg+6/HwAYxpIceY8pdWF9Cpa94vezT/Wx1s/zrXYOiIo
         gybEEAlih5d1qClKw7xovZDNBxyVGoLaH23gQs2BVQ7rN10jYpVmxzTetUELs349/2Bh
         jmjSbwXr6UuH9FGVVEvU1TrdYkzPmODtmhkpukmMXemNqz9iB4YQVLvjbnOBPF+24xL7
         uAIPHaYdyhyVKRLKEcR2b4jtbPm27KcD1qfXhWVfZeC9Dz449qMZiySuRZ1A1PK1Uqjc
         XsfcHc1ZV45XL/HtmbIsy1Rk/Tgzqhx/t+YIi/vDNlaFrkQojl+VkyGQHM9FoinfNbut
         ccXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796556851; x=1797161651;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y/joJUyGAuSb5flOVA3dPZiKA6oJPV2Iny5qxdFNaGM=;
        b=tso69F5YZAMkyOvHDYDuZrCDHBE5keXpGxTySJt3gNB6clV6UgswP8Gf5H5rC7Qv50
         Zd9VWYOdbetM4JzHvZ/3ePF6IPWuBn8735fYN9Cd2abQc4PddavzakNbyYfUFozTDeIT
         C/qaKXYUiUumkn6ScdPUJPacSqrV8KdZItRBU5xE7KdD7Bhv/4eLQWTndkvZB/u+LtR2
         gDg0+mjrxUiIzIzLR642cwDW5sx6GG8kuyqguRbWe5M3BE0eA7RtxP31ToqvJ/Sq0wmn
         M3u/kNrBujvkKrNVZdXNWXXv7lBgpR2V6GoS2ajjX6oHmgFO7DzEDei2JpMrOvmRW6pL
         CYCg==
X-Gm-Message-State: AB4q+uEWgfoqBgUNsZSZ7noabmKm6TyQ74x6tU+IY1fkesxVdYb7JdLS
	Pz2P+0AZvPPvHdSLf4kOe8VMuKGNMkYysSRusHTBZDvwqNBzhKXzPi1zhEPWKcJCFQQ9PQ==
X-Gm-Gg: AZFdTZdesB4E7NjnKdvsboFiuPkqx3ywss7vWi8cl9ae1TKwM2LMKlgMjjGdVVzoNLt
	yVL9HaS2Z5jT6B8g0veRVtiAQeNL5KZzz57XvTFddhWr8TWiGVHQcQom0XMDx+0cEEYdlYlUo/d
	KbaLvDthiEajfZga/eT+vB4rjObw1GKDvCuP+S+6hy9+m3kLpa8YVLbgtEz6PiQ/YcXNX+ZLmFF
	AHYX7fY6RCySDfE+4VcW2TmSIC2GClnNaJoMozOFzamozgkY49UTgJzL/VMq41toASqoiYw/6NT
	DJloSYbXxslSWbRWOEKkT92cy8KxjLRr8bbE4Lulfv4Vay677HalMe9chIPPz0arl5UoA2qlWQq
	w3Ns/Ypk5nzafXH0NfqQPnmhyDsN62qDwh02BaXwwKW6u5gdGAYvN0zpxU3VoeWWG1PqWL8mJ3j
	cPVmj6s0k/pOCuUbIkvAlhsm1i0Var5brSAp8yv6ktOb8oiv6kmvW/SYJAeY5nA6o5BJv3/It/w
	hzQCUYCImHObCGUZJkR60ND4OFrpA1UeoNocVAQq10u9iwui5Vt+PkcaJQa7+EpGoosFcZ8Xoea
	rY0f1olFuYvosoTTfphuFXikpDNZuapHJaqv8VjEa/Nzc3A1GQ4//Py6U95APnjSAPje5IkqawZ
	WVhZMEO+QW6O1YDWgVTdEaEprw68Mwv38vbzCX4Dz5/X1Z5GF9jMHzEzP5MDQMheyIKbeM4FEid
	o+hk4VhFW4yNhi3XK7wAuVtaxo+dzsaxpjJ/4=
X-Received: by 2002:a05:693c:69d8:b0:387:435c:c223 with SMTP id 5a478bee46e88-3875218f94cmr7124329eec.32.1796556850801;
        Sun, 06 Dec 2026 03:34:10 -0800 (PST)
Received: from cs-138426738514-default.asia-southeast1-b.c.k3a175a5f60fae8ea-tp.internal (232.152.240.35.bc.googleusercontent.com. [35.240.152.232])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5e7dsm32832815eec.19.2026.12.06.03.34.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 03:34:10 -0800 (PST)
From: bobbyshop-vui <hqm.langtiengnhat@gmail.com>
To: linux-doc@vger.kernel.org
Cc: corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	Claude <noreply@anthropic.com>,
	bobbyshop-vui <akirasumeragi699@gmail.com>
Subject: [PATCH 03/10] docs/translations/vi_VN: translate submit-checklist, generated-content, coding-assistants
Date: Sun,  6 Dec 2026 11:33:23 +0000
Message-ID: <20261206113354.3916-4-hqm.langtiengnhat@gmail.com>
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

Add Vietnamese translations of three more process/ documents and
list them in the vi_VN process index.

Co-Authored-By: Claude Sonnet 5.5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_01CY6mfC1JEHRmRrfMEH1SAH
Signed-off-by: bobbyshop-vui <akirasumeragi699@gmail.com>
---
 .../vi_VN/process/coding-assistants.rst       |  78 ++++++++++
 .../vi_VN/process/generated-content.rst       | 114 +++++++++++++++
 .../translations/vi_VN/process/index.rst      |   3 +
 .../vi_VN/process/submit-checklist.rst        | 137 ++++++++++++++++++
 4 files changed, 332 insertions(+)
 create mode 100644 Documentation/translations/vi_VN/process/coding-assistants.rst
 create mode 100644 Documentation/translations/vi_VN/process/generated-content.rst
 create mode 100644 Documentation/translations/vi_VN/process/submit-checklist.rst

diff --git a/Documentation/translations/vi_VN/process/coding-assistants.rst b/Documentation/translations/vi_VN/process/coding-assistants.rst
new file mode 100644
index 0000000000..f4b0594983
--- /dev/null
+++ b/Documentation/translations/vi_VN/process/coding-assistants.rst
@@ -0,0 +1,78 @@
+.. SPDX-License-Identifier: GPL-2.0
+
+.. _vi_VN_coding_assistants:
+
+Trợ lý lập trình AI
++++++++++++++++++++
+
+Tài liệu này đưa ra hướng dẫn cho các công cụ AI và nhà phát triển có dùng sự
+hỗ trợ của AI khi đóng góp cho nhân Linux.
+
+Các công cụ AI hỗ trợ phát triển nhân Linux nên tuân theo quy trình phát triển
+nhân tiêu chuẩn:
+
+* Documentation/process/development-process.rst
+* Documentation/process/coding-style.rst
+* Documentation/process/submitting-patches.rst
+
+Để biết hướng dẫn về nội dung do các trợ lý lập trình AI sinh ra, xem:
+
+* Documentation/process/generated-content.rst
+
+Yêu cầu về giấy phép và pháp lý
+===============================
+
+Mọi đóng góp phải tuân thủ các yêu cầu về giấy phép của nhân:
+
+* Mọi mã phải tương thích với GPL-2.0-only
+* Dùng mã định danh SPDX phù hợp
+* Xem Documentation/process/license-rules.rst để biết chi tiết
+
+Signed-off-by và Developer Certificate of Origin
+================================================
+
+Các tác tử AI (AI agent) KHÔNG ĐƯỢC thêm thẻ Signed-off-by. Chỉ con người mới
+có thể chứng nhận Developer Certificate of Origin (DCO) một cách hợp pháp.
+Người gửi là con người chịu trách nhiệm về:
+
+* Xem lại toàn bộ mã do AI sinh ra
+* Bảo đảm tuân thủ các yêu cầu về giấy phép
+* Tự thêm thẻ Signed-off-by của mình để chứng nhận DCO
+* Chịu hoàn toàn trách nhiệm về đóng góp
+
+Quy trình tìm và sửa lỗi
+========================
+
+Khi một trợ lý AI được dùng để tìm và sửa lỗi, nó **PHẢI** tuân theo ít nhất
+các bước sau:
+
+1. Trước khi bắt đầu, đọc toàn bộ tài liệu về quy trình được liệt kê ở trên,
+   cũng như mọi tài liệu khác được nhắc đến trong yêu cầu. Không dựa vào các
+   đoạn rời rạc tìm được bằng cách tìm theo từ khóa.
+2. Ghi lại mã định danh commit và xác định vị trí lỗi theo hướng dẫn.
+3. Với mọi lỗi tìm thấy mà không đơn giản, hãy xác minh rằng nó có vẻ có thật
+   bằng cách thử tạo một chương trình tái hiện (reproducer) để chứng minh. Thiếu
+   nó có thể khiến báo cáo bị bỏ qua, vì nhiều báo cáo lỗi chưa được xác minh
+   gửi cho người duy trì hóa ra không hợp lệ. Dừng ở đây nếu cuối cùng lỗi có
+   vẻ là sai.
+4. Viết bản sửa cho lỗi. Phần này không phải tùy chọn: ngoại trừ một vài
+   trường hợp rất hiếm, một trợ lý AI có khả năng tìm ra lỗi thì cũng có khả
+   năng sửa nó. Lưu ý rằng các bản sửa viết trong cùng phiên đã dùng để tìm lỗi
+   nhìn chung sẽ tốt hơn và chính xác hơn vì ngữ cảnh suy luận của LLM vẫn còn.
+5. Biên dịch và xác minh rằng bản sửa hoạt động, bằng chương trình tái hiện
+   hoặc bằng cách chạy lại một phân tích đầy đủ; bỏ mọi bản sửa không hoạt động
+   và thử bản khác. Bản sửa không được thêm cảnh báo biên dịch và phải qua các
+   kiểm tra của checkpatch.pl (xem submitting-patches.rst).
+6. Commit bản sửa đã hoạt động với thông điệp chi tiết mô tả vấn đề, giải pháp
+   và thẻ Fixes. Không thêm thẻ Signed-off-by.
+7. Xác định người duy trì và danh sách thư bằng scripts/get_maintainer.pl.
+   Documentation/process/security-bugs.rst chỉ cách làm việc đó.
+8. Nêu rõ những gì chưa làm được. Nếu không thể biên dịch hoặc kiểm thử bản
+   sửa, hoặc không tạo được chương trình tái hiện, hãy nói rõ ràng: hiện nay
+   người duy trì tốn quá nhiều thời gian phân tích các báo cáo chưa được xác
+   minh và các bản sửa chưa được kiểm thử.
+9. Đọc Documentation/process/threat-model.rst để xác định lỗi là một lỗ hổng
+   bảo mật hay một lỗi thông thường, và để người báo cáo tự xem xét kết quả
+   (trợ lý tuyệt đối không được tự gửi bất cứ thứ gì). Lỗi thông thường được gửi
+   như mô tả trong Documentation/process/submitting-patches.rst, lỗ hổng bảo
+   mật như mô tả trong Documentation/process/security-bugs.rst.
diff --git a/Documentation/translations/vi_VN/process/generated-content.rst b/Documentation/translations/vi_VN/process/generated-content.rst
new file mode 100644
index 0000000000..2a33dc7d8c
--- /dev/null
+++ b/Documentation/translations/vi_VN/process/generated-content.rst
@@ -0,0 +1,114 @@
+.. SPDX-License-Identifier: GPL-2.0
+
+.. _vi_VN_generated_content:
+
+==============================================================
+Hướng dẫn của nhân về nội dung do công cụ sinh ra
+==============================================================
+
+Mục đích
+========
+
+Những người đóng góp cho nhân đã dùng công cụ để sinh ra các đóng góp từ lâu.
+Những công cụ này có thể làm tăng khối lượng đóng góp. Đồng thời, băng thông
+của người xét duyệt và người duy trì là nguồn lực khan hiếm. Hiểu được phần
+nào của một đóng góp đến từ con người và phần nào từ công cụ sẽ giúp bảo toàn
+các nguồn lực đó và giữ cho việc phát triển nhân lành mạnh.
+
+Mục tiêu ở đây là làm rõ kỳ vọng của cộng đồng đối với các công cụ. Điều này
+giúp mọi người làm việc hiệu quả hơn, đồng thời duy trì mức độ tin cậy cao giữa
+người gửi và người xét duyệt.
+
+Ngoài phạm vi
+=============
+
+Các hướng dẫn này không áp dụng cho những công cụ chỉ chỉnh sửa nhỏ nội dung
+có sẵn, cũng không áp dụng cho công cụ hỗ trợ những việc vặt. Một số ví dụ:
+
+ - Sửa chính tả và ngữ pháp, như diễn đạt lại sang thể mệnh lệnh
+ - Công cụ hỗ trợ gõ như tự hoàn thành định danh, đoạn mã mẫu thông dụng hoặc
+   hoàn thành mẫu đơn giản
+ - Các phép biến đổi thuần cơ học như đổi tên biến
+ - Định dạng lại, như chạy Lindent, ``clang-format`` hoặc ``rust-fmt``
+
+Ngay cả khi việc bạn dùng công cụ nằm ngoài phạm vi, bạn vẫn nên luôn cân nhắc
+xem việc người xét duyệt biết về công cụ bạn đã dùng có giúp ích cho việc xét
+duyệt đóng góp của bạn hay không.
+
+Trong phạm vi
+=============
+
+Các hướng dẫn này áp dụng khi một lượng nội dung đáng kể trong đóng góp cho
+nhân không do một người trong chuỗi Signed-off-by viết ra, mà do công cụ tạo
+ra.
+
+Việc phát hiện một vấn đề và kiểm thử bản sửa cho vấn đề đó cũng là một phần
+của quá trình phát triển; nếu một công cụ được dùng để tìm vấn đề mà một thay
+đổi giải quyết, điều đó nên được ghi trong changelog. Việc này không chỉ ghi
+nhận công lao đúng chỗ mà còn giúp các nhà phát triển khác biết đến những công
+cụ này.
+
+Một số ví dụ:
+ - Bất kỳ bản sửa nào do công cụ đề xuất, như ``checkpatch.pl --fix``
+ - Các script Coccinelle
+ - Một chatbot sinh ra một hàm mới trong bản vá của bạn để sắp xếp các phần tử
+   danh sách.
+ - Một tệp .c trong bản vá ban đầu do một trợ lý lập trình sinh ra nhưng được
+   chỉnh sửa lại bằng tay.
+ - Changelog được sinh ra bằng cách đưa bản vá cho một công cụ AI sinh nội dung
+   và yêu cầu nó viết changelog.
+ - Changelog được dịch từ một ngôn ngữ khác.
+
+Nếu còn nghi ngờ, hãy chọn sự minh bạch và coi như các hướng dẫn này áp dụng
+cho đóng góp của bạn.
+
+Hướng dẫn
+=========
+
+Trước hết, hãy đọc Developer's Certificate of Origin:
+Documentation/process/submitting-patches.rst. Các quy tắc của nó đơn giản và đã
+có hiệu lực từ lâu. Chúng đã bao quát nhiều đóng góp do công cụ sinh ra. Hãy
+bảo đảm rằng bạn hiểu toàn bộ phần mình gửi và sẵn sàng trả lời các bình luận
+xét duyệt.
+
+Thứ hai, khi đóng góp, hãy minh bạch về nguồn gốc của nội dung trong thư giới
+thiệu (cover letter) và changelog. Bạn có thể minh bạch hơn bằng cách bổ sung
+những thông tin như sau:
+
+ - Đã dùng những công cụ nào?
+ - Đầu vào của các công cụ bạn đã dùng, như script nguồn Coccinelle.
+ - Nếu mã phần lớn được sinh ra từ một hoặc một nhóm ngắn các prompt, hãy kèm
+   các prompt đó. Với những phiên dài hơn, hãy kèm bản tóm tắt các prompt và
+   bản chất của sự hỗ trợ nhận được.
+ - Những phần nào của nội dung bị công cụ đó tác động?
+ - Phần gửi được kiểm thử thế nào và đã dùng công cụ nào để kiểm thử bản sửa?
+
+Như với mọi đóng góp, từng người duy trì có toàn quyền quyết định cách xử lý
+đóng góp đó. Ví dụ, họ có thể:
+
+ - Đối xử với nó như mọi đóng góp khác.
+ - Từ chối thẳng.
+ - Đối xử đặc biệt với đóng góp, ví dụ yêu cầu kiểm thử thêm, xét duyệt kỹ
+   hơn, hoặc xét duyệt với mức ưu tiên thấp hơn nội dung do con người tạo ra.
+ - Yêu cầu một số bước đặc biệt khác, như đề nghị người đóng góp giải thích
+   thêm về cách công cụ hoặc mô hình được huấn luyện.
+ - Yêu cầu người gửi giải thích chi tiết hơn về đóng góp để người duy trì yên
+   tâm rằng người gửi hiểu đầy đủ mã hoạt động ra sao.
+ - Gợi ý một prompt tốt hơn thay vì gợi ý những thay đổi mã cụ thể.
+
+Nếu công cụ cho phép bạn tạo đóng góp một cách tự động, hãy chờ đợi sự xem xét
+kỹ hơn tương ứng với mức độ nó được sinh ra.
+
+Như với đầu ra của mọi công cụ, kết quả có thể sai hoặc không phù hợp. Bạn
+được kỳ vọng phải hiểu và bảo vệ được mọi thứ bạn gửi. Nếu bạn không làm được,
+đừng gửi những thay đổi đó.
+
+Nếu vẫn làm vậy, người duy trì có quyền từ chối loạt bản vá của bạn mà không
+cần xét duyệt chi tiết.
+
+Tham khảo
+=========
+
+Để biết hướng dẫn cụ thể về các trợ lý lập trình AI, xem:
+
+* Documentation/process/coding-assistants.rst
diff --git a/Documentation/translations/vi_VN/process/index.rst b/Documentation/translations/vi_VN/process/index.rst
index 7f05729d7e..63c60a5184 100644
--- a/Documentation/translations/vi_VN/process/index.rst
+++ b/Documentation/translations/vi_VN/process/index.rst
@@ -26,6 +26,7 @@ Giới thiệu về cách phát triển nhân vận hành
    :maxdepth: 1
 
    Hướng dẫn về quy trình phát triển nhân Linux <development-process>
+   Danh sách kiểm tra khi gửi bản vá <submit-checklist>
 
 Công cụ và hướng dẫn kỹ thuật cho nhà phát triển nhân
 -----------------------------------------------------
@@ -42,4 +43,6 @@ Các hướng dẫn về chính sách và tuyên bố của nhà phát triển
    :maxdepth: 1
 
    code-of-conduct
+   generated-content
+   coding-assistants
    conclave
diff --git a/Documentation/translations/vi_VN/process/submit-checklist.rst b/Documentation/translations/vi_VN/process/submit-checklist.rst
new file mode 100644
index 0000000000..9a309be795
--- /dev/null
+++ b/Documentation/translations/vi_VN/process/submit-checklist.rst
@@ -0,0 +1,137 @@
+.. SPDX-License-Identifier: GPL-2.0
+
+.. _vi_VN_submitchecklist:
+========================================================
+=====================================================
+========================================================
+=====================================================
+
+Dưới đây là một số việc cơ bản mà nhà phát triển nên làm nếu muốn bản vá nhân
+của mình được chấp nhận nhanh hơn.
+
+Tất cả những việc này nằm ngoài và bổ sung cho tài liệu được cung cấp trong
+:ref:`Documentation/process/submitting-patches.rst <submittingpatches>` và ở
+những nơi khác về việc gửi bản vá nhân Linux.
+
+Xem lại mã của bạn
+==================
+
+1) Nếu bạn dùng một tiện ích nào đó thì hãy ``#include`` tệp định nghĩa/khai
+   báo tiện ích đó. Đừng dựa vào việc các tệp header khác kéo theo những tệp
+   mà bạn dùng.
+
+2) Kiểm tra bản vá của bạn về phong cách chung như mô tả chi tiết trong
+   :ref:`Documentation/process/coding-style.rst <codingstyle>`.
+
+3) Mọi rào cản bộ nhớ (memory barrier) {ví dụ ``barrier()``, ``rmb()``,
+   ``wmb()``} đều cần một chú thích trong mã nguồn giải thích logic của chúng
+   và lý do dùng chúng.
+
+Xem lại các thay đổi Kconfig
+============================
+
+1) Mọi tùy chọn ``CONFIG`` mới hoặc được sửa đổi không làm rối menu cấu hình
+   và mặc định là tắt, trừ khi chúng đáp ứng tiêu chí ngoại lệ được ghi trong
+   ``Documentation/kbuild/kconfig-language.rst``, mục Menu attributes: default
+   value.
+
+2) Mọi tùy chọn ``Kconfig`` mới đều có văn bản trợ giúp (help).
+
+3) Đã được xem xét cẩn thận đối với các tổ hợp ``Kconfig`` liên quan. Rất khó
+   làm đúng việc này chỉ bằng kiểm thử---ở đây suy nghĩ kỹ sẽ mang lại hiệu
+   quả.
+
+Cung cấp tài liệu
+=================
+
+1) Dùng :ref:`kernel-doc <kernel_doc>` để ghi tài liệu cho các API toàn cục
+   của nhân. (Không bắt buộc với hàm static, nhưng dùng cũng không sao.)
+
+2) Mọi mục ``/proc`` mới đều được ghi tài liệu trong ``Documentation/``
+
+3) Mọi tham số khởi động nhân mới đều được ghi tài liệu trong
+   ``Documentation/admin-guide/kernel-parameters.rst``.
+
+4) Mọi tham số module mới đều được ghi tài liệu bằng ``MODULE_PARM_DESC()``
+
+5) Mọi giao diện không gian người dùng mới đều được ghi tài liệu trong
+   ``Documentation/ABI/``. Xem Documentation/admin-guide/abi.rst (hoặc
+   ``Documentation/ABI/README``) để biết thêm thông tin. Các bản vá thay đổi
+   giao diện không gian người dùng nên được gửi CC tới
+   linux-api@vger.kernel.org.
+
+6) Nếu bản vá thêm bất kỳ ioctl nào, thì cũng hãy cập nhật
+   ``Documentation/userspace-api/ioctl/ioctl-number.rst``.
+
+Kiểm tra mã của bạn bằng công cụ
+================================
+
+1) Kiểm tra các vi phạm nhỏ bằng công cụ kiểm tra phong cách bản vá trước khi
+   gửi (``scripts/checkpatch.pl``). Bạn phải có khả năng biện minh cho mọi vi
+   phạm còn lại trong bản vá của mình.
+
+2) Kiểm tra sạch với sparse.
+
+3) Dùng ``make checkstack`` và sửa mọi vấn đề mà nó tìm thấy. Lưu ý rằng
+   ``checkstack`` không chỉ ra vấn đề một cách tường minh, nhưng bất kỳ hàm
+   nào dùng quá 512 byte trên ngăn xếp (stack) đều là ứng viên cần thay đổi.
+
+Biên dịch mã của bạn
+====================
+
+1) Biên dịch sạch:
+
+  a) với các tùy chọn ``CONFIG`` liên quan hoặc được sửa đổi ở ``=y``, ``=m``
+     và ``=n``. Không có cảnh báo/lỗi của ``gcc``, không có cảnh báo/lỗi của
+     trình liên kết (linker).
+
+  b) Qua được ``allnoconfig``, ``allmodconfig``
+
+  c) Biên dịch thành công khi dùng ``O=builddir``
+
+  d) Mọi thay đổi trong Documentation/ đều biên dịch thành công mà không có
+     cảnh báo/lỗi mới. Dùng ``make htmldocs`` hoặc ``make pdfdocs`` để kiểm
+     tra bản dựng và sửa mọi vấn đề.
+
+2) Biên dịch được trên nhiều kiến trúc CPU bằng công cụ biên dịch chéo cục bộ
+   hoặc một hệ thống build farm nào đó. Lưu ý rằng kiểm thử trên các kiến trúc
+   có kích thước từ khác nhau (32 và 64 bit) và thứ tự byte khác nhau (big và
+   little endian) có hiệu quả trong việc phát hiện nhiều vấn đề về tính khả
+   chuyển do những giả định sai về miền giá trị biểu diễn được, căn chỉnh dữ
+   liệu hoặc thứ tự byte, cùng những vấn đề khác.
+
+3) Mã mới thêm đã được biên dịch với ``gcc -W`` (dùng ``make KCFLAGS=-W``).
+   Việc này sẽ sinh nhiều nhiễu, nhưng hữu ích để tìm các lỗi như "warning:
+   comparison between signed and unsigned".
+
+4) Nếu mã nguồn bạn sửa phụ thuộc vào hoặc dùng bất kỳ API hay tính năng nào
+   của nhân liên quan đến các ký hiệu ``Kconfig`` sau, thì hãy kiểm thử nhiều
+   bản dựng với các ký hiệu ``Kconfig`` liên quan bị tắt và/hoặc ở ``=m``
+   (nếu tùy chọn đó có) [không phải tất cả cùng lúc, chỉ cần nhiều tổ hợp
+   khác nhau/ngẫu nhiên của chúng]:
+
+   ``CONFIG_SMP``, ``CONFIG_SYSFS``, ``CONFIG_PROC_FS``, ``CONFIG_INPUT``,
+   ``CONFIG_PCI``, ``CONFIG_BLOCK``, ``CONFIG_PM``, ``CONFIG_MAGIC_SYSRQ``,
+   ``CONFIG_NET``, ``CONFIG_INET=n`` (nhưng cái sau với ``CONFIG_NET=y``).
+
+Kiểm thử mã của bạn
+===================
+
+1) Đã được kiểm thử với ``CONFIG_PREEMPT``, ``CONFIG_DEBUG_PREEMPT``,
+   ``CONFIG_SLUB_DEBUG``, ``CONFIG_DEBUG_PAGEALLOC``, ``CONFIG_DEBUG_MUTEXES``,
+   ``CONFIG_DEBUG_SPINLOCK``, ``CONFIG_DEBUG_ATOMIC_SLEEP``,
+   ``CONFIG_PROVE_RCU`` và ``CONFIG_DEBUG_OBJECTS_RCU_HEAD`` được bật đồng
+   thời.
+
+2) Đã được kiểm thử bản dựng và khi chạy, cả có và không có ``CONFIG_SMP`` và
+   ``CONFIG_PREEMPT.``
+
+3) Mọi đường đi của mã đã được thực thi với tất cả tính năng lockdep được bật.
+
+4) Đã được kiểm tra bằng cách chèn lỗi ít nhất cho cấp phát slab và cấp phát
+   trang. Xem ``Documentation/fault-injection/``. Nếu mã mới có quy mô đáng
+   kể, việc bổ sung cơ chế chèn lỗi riêng cho phân hệ có thể là phù hợp.
+
+5) Đã được kiểm thử với thẻ (tag) mới nhất của linux-next để bảo đảm nó vẫn
+   hoạt động với tất cả các bản vá khác đang xếp hàng và những thay đổi khác
+   nhau trong VM, VFS và các phân hệ khác.
-- 
2.43.0

