Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556868;
	b=iguPApFf1xrylKPJYD0/Ui4RDAWU8VAwZ9Oa8FtuzxLP73iR5nycFikFUTehu2+9WL67
	 23Tzjkz2mF7fuR6DZmGyjMvKYWv7bqndqaIsq25foNXY+Ds/czwvZVW+iY0+uT9P/Ch1X
	 uQqv4+CTA4ZA5LvywlJmoQ1zB9eTVEZvM1OgWizXN6pUsZg2TcUpgEhCqGPCgjltCf3+S
	 wkj20Gspy7+kYP/CV4CVOPRd4/hQe8oPdvyLnQTSYXcfqlbpxTeQeXaChikaWLoWzZdUd
	 n/SkwKnQ0GbN1BbvPzKYiKla7iaKGq+N5QkON5KGPVLJyhFeLUfU8bt1utMGH1FxX4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556868;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=xYx3P7Z5Zq6zmrnRW9EzXVwo9VlB3ocJGvMUaBPucwU=;
	b=SSYWW3p1hnZZfjxC09GxSkQC1/DaBLBWY+ykJpZu8lxk96oAhthuVRtPut1nc66tBgjO
	 kSCo596RwufOskedsLK6TOjX2Te8Um5FtmiWX8VQLnzFf4mNKbP6zsGL2EzT+8BHfpb6O
	 JX+bCigyPqeSZUzDDfP6b/3Q7ZfRBWL+nl+4ev0NLMDFvtlK6B0fAzV0v3kDYIWvOJlIs
	 /XibrWf0utBPdtbPvq6+hfk3z9PYTp1DWF19IExchaDKuzdyPagX542LkhhNpW0wAoFZD
	 wq3lCzV445Fbtxg5V8Yrg3V2Rk4v9Ejc0BiAz0AGnWhIjlO9wJpxBuRHHfEiH2tgKoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mqVSGnUm;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAE99606A31F
	for <linux-doc@vger.kernel.org>; Sun,  6 Dec 2026 11:34:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAE99606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mqVSGnUm
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38692f62b22so5128397eec.0
        for <linux-doc@vger.kernel.org>; Sun, 06 Dec 2026 03:34:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796556867; x=1797161667; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xYx3P7Z5Zq6zmrnRW9EzXVwo9VlB3ocJGvMUaBPucwU=;
        b=mqVSGnUm7tf6DNDrCLlzHmpHHOIhDxCkQ2W1063iDL3yYxklcr/3yZMOhBdI2aYF0g
         vNL2LrLgfA2tO1BQOqMTpiALkO0nyyHRlbfbYH9ayivdAZLUW12WhSXkAdAIa7RT8HJl
         vE1HUiY790EianCSpq5dOhpqQNbrZjggFqa8fCJEl+Ehrqm7m9zu4vBUyyLGsApNX6ME
         0NABBVA01BYo341MNtpXCzffH66fYDy3LrvyY2Nhz8babi3C6xwNtTUVUFWIWrH3/Mzy
         cs5yrafntCgLf5tLIn9XVAc2tDyEVLQC3pgKAP6jejeM+V0OB87UP8xTYfrheKb70XGA
         G0ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796556867; x=1797161667;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xYx3P7Z5Zq6zmrnRW9EzXVwo9VlB3ocJGvMUaBPucwU=;
        b=t9v2PHsYXZIwq6p2ohE+XntaSaeF00IMnpotVmRTXTErb/w8x6l1Vx30ecUi0Sgk/P
         fS8gxeiw6gMgw0PFIX/0yKVwFBDkt5WtlECPekGu2KLvoCsJGSq2N4iDeeuXBaKqV0Vp
         ntB1gEM+K+bH+3MHJvlbF/ke9hkUEO2sgva6nAO5O6VrgowlBD6aEZ4HanzRWb28ugtW
         yXtq/FkT966t0FAodCinAgV+C5HflGZnZVzgODBZIWtvi8cji90D9GRXfb58Qmcm2WCM
         8zxsnk27TDMlYqmjP0eJ1TbeqHEw/WGRRGqs1L4Y3QN8SLpWylet2FhKiBvb8F8YdLk/
         kFjA==
X-Gm-Message-State: AB4q+uFE5KhvEkwL02APnvXvyo1HRbS+erRevNAuAEH13HzrqjxFDvyJ
	84VJbBd9u1Go8p1qHgZDXq3tTRBaMyoGaCCJHrvB0Zm33/+2DaZZ4FaAsTKW4rJLhgFBvQ==
X-Gm-Gg: AZFdTZfgbiLLZ/M1ieE9rKAPG3prtVKBZKULMH63NhhyylFT6CBq7aYiVtj3Sf0XzjW
	Y/2PlUKNS7iu0OMh3CCQ1Ng1r5BaFPGKkpzf1pofvJfSel2DtPycJJJqf0agEnNc9/7mkz46lfF
	wFdEt0+TBnStuVIaJXsANJoRS39ojQ0/BEOKBbO5QcVX9AcQcPuyCkSkTz/pSfK4MBTcsv01TnA
	xjHvfwAMfZyA3k6fD5HuC/WwGIKj6Z5DdfKYONP7+hL4nJkkuxVXiHklmhxnzFx6dRs4yRRE9Zx
	rWAU6mWmoO36GxhaBhBi+3UnKYTMH4mpa2AS/yBkCZkcFUmXmukC2HSxRa80bbPghHoDFrX8evz
	SHyc/Gqep72MLcwwo/OtVKbsj5vR/6U3JzFHg+6ii02/SC8WWScvauvIvm7t+D9JVc0AvFAego8
	vbUZ9tLyCqGUOw88odkHuSL1lq6a940+qlirzVfSb7XuHzKgXiQUWgJ/mewxaOL9kCZ8o+hmJAU
	2nPjFsmLzQpiNwVpF3YeFRfZZUS7QQNYgWTAKYFEFTrpQxz2cp0alRZY+21m1wv2i3Mgx5RUTVR
	FfirqgNjfXh+/NEkfIz19vOXx9/vH1YNhUtrH7Ox9CQCXYq9QQIs0nQkcBOp1R7UbWB+zlU786G
	JGjlSS/sOnmBQPHbgc/0XWpWc3BwjtaUVyLm6rTraXl1odVD+4iyLKqt49ApnB/P/qcs5pMWDgG
	atfqkB7rmC3CJLvA==
X-Received: by 2002:a05:7301:4d0e:b0:387:1be3:2c1b with SMTP id 5a478bee46e88-387521958e9mr7298789eec.15.1796556866827;
        Sun, 06 Dec 2026 03:34:26 -0800 (PST)
Received: from cs-138426738514-default.asia-southeast1-b.c.k3a175a5f60fae8ea-tp.internal (232.152.240.35.bc.googleusercontent.com. [35.240.152.232])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5e7dsm32832815eec.19.2026.12.06.03.34.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 03:34:26 -0800 (PST)
From: bobbyshop-vui <hqm.langtiengnhat@gmail.com>
To: linux-doc@vger.kernel.org
Cc: corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	Claude <noreply@anthropic.com>,
	bobbyshop-vui <akirasumeragi699@gmail.com>
Subject: [PATCH 10/10] docs/translations/vi_VN: point cross-references to Vietnamese documents
Date: Sun,  6 Dec 2026 11:33:30 +0000
Message-ID: <20261206113354.3916-11-hqm.langtiengnhat@gmail.com>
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

Link to the Vietnamese versions of translated documents (labels and
paths), keep English targets for documents not yet translated, and
prefix programming-language citation names with vi- so they no longer
clash with the English citations in the global Sphinx namespace.

Claude-Session: https://claude.ai/code/session_01CY6mfC1JEHRmRrfMEH1SAH
Signed-off-by: bobbyshop-vui <akirasumeragi699@gmail.com>
---
 .../vi_VN/process/coding-assistants.rst       | 10 ++---
 .../vi_VN/process/coding-style.rst            |  2 +-
 .../vi_VN/process/generated-content.rst       |  4 +-
 .../translations/vi_VN/process/howto.rst      |  6 +--
 .../vi_VN/process/programming-language.rst    | 42 +++++++++----------
 .../vi_VN/process/submit-checklist.rst        |  4 +-
 .../vi_VN/process/submitting-patches.rst      |  8 ++--
 7 files changed, 38 insertions(+), 38 deletions(-)

diff --git a/Documentation/translations/vi_VN/process/coding-assistants.rst b/Documentation/translations/vi_VN/process/coding-assistants.rst
index f4b0594983..259c0b9cc1 100644
--- a/Documentation/translations/vi_VN/process/coding-assistants.rst
+++ b/Documentation/translations/vi_VN/process/coding-assistants.rst
@@ -11,13 +11,13 @@ hỗ trợ của AI khi đóng góp cho nhân Linux.
 Các công cụ AI hỗ trợ phát triển nhân Linux nên tuân theo quy trình phát triển
 nhân tiêu chuẩn:
 
-* Documentation/process/development-process.rst
-* Documentation/process/coding-style.rst
-* Documentation/process/submitting-patches.rst
+* Documentation/translations/vi_VN/process/development-process.rst
+* Documentation/translations/vi_VN/process/coding-style.rst
+* Documentation/translations/vi_VN/process/submitting-patches.rst
 
 Để biết hướng dẫn về nội dung do các trợ lý lập trình AI sinh ra, xem:
 
-* Documentation/process/generated-content.rst
+* Documentation/translations/vi_VN/process/generated-content.rst
 
 Yêu cầu về giấy phép và pháp lý
 ===============================
@@ -74,5 +74,5 @@ các bước sau:
 9. Đọc Documentation/process/threat-model.rst để xác định lỗi là một lỗ hổng
    bảo mật hay một lỗi thông thường, và để người báo cáo tự xem xét kết quả
    (trợ lý tuyệt đối không được tự gửi bất cứ thứ gì). Lỗi thông thường được gửi
-   như mô tả trong Documentation/process/submitting-patches.rst, lỗ hổng bảo
+   như mô tả trong Documentation/translations/vi_VN/process/submitting-patches.rst, lỗ hổng bảo
    mật như mô tả trong Documentation/process/security-bugs.rst.
diff --git a/Documentation/translations/vi_VN/process/coding-style.rst b/Documentation/translations/vi_VN/process/coding-style.rst
index 507089e490..8a535995dc 100644
--- a/Documentation/translations/vi_VN/process/coding-style.rst
+++ b/Documentation/translations/vi_VN/process/coding-style.rst
@@ -8,7 +8,7 @@ Phong cách lập trình của nhân Linux
 .. note::
 
    Đây là bản dịch **một phần**: các mục quan trọng nhất của
-   :ref:`codingstyle` được dịch đầy đủ (mục 1, 2, 3, 4, 6, 7, 8, 14, 16 và
+   :ref:`vi_VN_codingstyle` được dịch đầy đủ (mục 1, 2, 3, 4, 6, 7, 8, 14, 16 và
    22). Các mục còn lại (5, 9, 10 đến 13, 15, 17 đến 21) hiện chỉ có bản tóm
    tắt ngắn trong tài liệu này; khi cần, hãy đọc bản tiếng Anh. Bản tiếng Anh
    là bản chính thức duy nhất.
diff --git a/Documentation/translations/vi_VN/process/generated-content.rst b/Documentation/translations/vi_VN/process/generated-content.rst
index 2a33dc7d8c..f0c406e8a7 100644
--- a/Documentation/translations/vi_VN/process/generated-content.rst
+++ b/Documentation/translations/vi_VN/process/generated-content.rst
@@ -66,7 +66,7 @@ Hướng dẫn
 =========
 
 Trước hết, hãy đọc Developer's Certificate of Origin:
-Documentation/process/submitting-patches.rst. Các quy tắc của nó đơn giản và đã
+Documentation/translations/vi_VN/process/submitting-patches.rst. Các quy tắc của nó đơn giản và đã
 có hiệu lực từ lâu. Chúng đã bao quát nhiều đóng góp do công cụ sinh ra. Hãy
 bảo đảm rằng bạn hiểu toàn bộ phần mình gửi và sẵn sàng trả lời các bình luận
 xét duyệt.
@@ -111,4 +111,4 @@ Tham khảo
 
 Để biết hướng dẫn cụ thể về các trợ lý lập trình AI, xem:
 
-* Documentation/process/coding-assistants.rst
+* Documentation/translations/vi_VN/process/coding-assistants.rst
diff --git a/Documentation/translations/vi_VN/process/howto.rst b/Documentation/translations/vi_VN/process/howto.rst
index 5bdc118fd2..2bb7116eeb 100644
--- a/Documentation/translations/vi_VN/process/howto.rst
+++ b/Documentation/translations/vi_VN/process/howto.rst
@@ -9,7 +9,7 @@ Tóm tắt: Hướng dẫn phát triển nhân Linux (HOWTO)
 .. note::
 
    Đây là bản **tóm tắt** bằng tiếng Việt, không phải bản dịch đầy đủ của
-   :ref:`process_howto`. Khi cần chi tiết hoặc có điểm chưa rõ, hãy đọc bản
+   :ref:`vi_VN_process_howto`. Khi cần chi tiết hoặc có điểm chưa rõ, hãy đọc bản
    tiếng Anh, là bản chính thức duy nhất.
 
 Tài liệu gốc hướng dẫn cách trở thành nhà phát triển nhân Linux và cách làm
@@ -45,9 +45,9 @@ Tài liệu gốc liệt kê các tài liệu bắt buộc đọc trong cây mã
   hình, biên dịch nhân. Người mới nên bắt đầu từ đây.
 * ``Documentation/process/changes.rst``: phiên bản tối thiểu của các gói phần
   mềm cần để biên dịch và chạy nhân.
-* ``Documentation/process/coding-style.rst``: phong cách lập trình của nhân.
+* ``Documentation/translations/vi_VN/process/coding-style.rst``: phong cách lập trình của nhân.
   Mọi mã mới phải tuân theo.
-* ``Documentation/process/submitting-patches.rst``: cách tạo và gửi bản vá.
+* ``Documentation/translations/vi_VN/process/submitting-patches.rst``: cách tạo và gửi bản vá.
 * ``Documentation/process/stable-api-nonsense.rst``: lý do nhân cố ý không có
   API ổn định bên trong.
 * ``Documentation/process/security-bugs.rst``: cách báo lỗi bảo mật.
diff --git a/Documentation/translations/vi_VN/process/programming-language.rst b/Documentation/translations/vi_VN/process/programming-language.rst
index d6e5f9633c..6f17cff7f0 100644
--- a/Documentation/translations/vi_VN/process/programming-language.rst
+++ b/Documentation/translations/vi_VN/process/programming-language.rst
@@ -5,22 +5,22 @@
 Ngôn ngữ lập trình
 ==================
 
-Nhân Linux được viết bằng ngôn ngữ lập trình C [c-language]_. Chính xác hơn,
-nó thường được biên dịch bằng ``gcc`` [gcc]_ với tùy chọn ``-std=gnu11``
-[gcc-c-dialect-options]_: phương ngữ GNU của ISO C11. ``clang`` [clang]_ cũng
+Nhân Linux được viết bằng ngôn ngữ lập trình C [vi-c-language]_. Chính xác hơn,
+nó thường được biên dịch bằng ``gcc`` [vi-gcc]_ với tùy chọn ``-std=gnu11``
+[vi-gcc-c-dialect-options]_: phương ngữ GNU của ISO C11. ``clang`` [vi-clang]_ cũng
 được hỗ trợ; xem tài liệu về
 :ref:`Biên dịch nhân Linux bằng Clang/LLVM <kbuild_llvm>`.
 
-Phương ngữ này chứa nhiều phần mở rộng của ngôn ngữ [gnu-extensions]_, và
+Phương ngữ này chứa nhiều phần mở rộng của ngôn ngữ [vi-gnu-extensions]_, và
 nhiều phần trong số đó được dùng trong nhân như một điều hiển nhiên.
 
 Thuộc tính (attribute)
 ----------------------
 
 Một trong những phần mở rộng phổ biến được dùng khắp nhân là các thuộc tính
-[gcc-attribute-syntax]_. Thuộc tính cho phép đưa vào ngữ nghĩa do cài đặt quy
+[vi-gcc-attribute-syntax]_. Thuộc tính cho phép đưa vào ngữ nghĩa do cài đặt quy
 định cho các thực thể của ngôn ngữ (như biến, hàm hoặc kiểu) mà không cần thay
-đổi đáng kể cú pháp của ngôn ngữ (ví dụ thêm một từ khóa mới) [n2049]_.
+đổi đáng kể cú pháp của ngôn ngữ (ví dụ thêm một từ khóa mới) [vi-n2049]_.
 
 Trong một số trường hợp, thuộc tính là tùy chọn (tức là trình biên dịch không
 hỗ trợ chúng vẫn phải sinh ra mã đúng, dù có thể chậm hơn hoặc thực hiện ít
@@ -35,26 +35,26 @@ Xem ``include/linux/compiler_attributes.h`` để biết thêm thông tin.
 Rust
 ----
 
-Nhân hỗ trợ ngôn ngữ lập trình Rust [rust-language]_ thông qua
-``CONFIG_RUST``. Mã được biên dịch bằng ``rustc`` [rustc]_ với
-``--edition=2021`` [rust-editions]_. Edition là cách đưa vào những thay đổi
+Nhân hỗ trợ ngôn ngữ lập trình Rust [vi-rust-language]_ thông qua
+``CONFIG_RUST``. Mã được biên dịch bằng ``rustc`` [vi-rustc]_ với
+``--edition=2021`` [vi-rust-editions]_. Edition là cách đưa vào những thay đổi
 nhỏ của ngôn ngữ mà không tương thích ngược.
 
 Ngoài ra, nhân còn dùng một số tính năng chưa ổn định
-[rust-unstable-features]_. Các tính năng chưa ổn định có thể thay đổi trong
+[vi-rust-unstable-features]_. Các tính năng chưa ổn định có thể thay đổi trong
 tương lai, vì vậy một mục tiêu quan trọng là đạt tới trạng thái chỉ còn dùng
 các tính năng ổn định.
 
 Xem Documentation/rust/index.rst để biết thêm thông tin.
 
-.. [c-language] http://www.open-std.org/jtc1/sc22/wg14/www/standards
-.. [gcc] https://gcc.gnu.org
-.. [clang] https://clang.llvm.org
-.. [gcc-c-dialect-options] https://gcc.gnu.org/onlinedocs/gcc/C-Dialect-Options.html
-.. [gnu-extensions] https://gcc.gnu.org/onlinedocs/gcc/C-Extensions.html
-.. [gcc-attribute-syntax] https://gcc.gnu.org/onlinedocs/gcc/Attribute-Syntax.html
-.. [n2049] http://www.open-std.org/jtc1/sc22/wg14/www/docs/n2049.pdf
-.. [rust-language] https://www.rust-lang.org
-.. [rustc] https://doc.rust-lang.org/rustc/
-.. [rust-editions] https://doc.rust-lang.org/edition-guide/editions/
-.. [rust-unstable-features] https://github.com/Rust-for-Linux/linux/issues/2
+.. [vi-c-language] http://www.open-std.org/jtc1/sc22/wg14/www/standards
+.. [vi-gcc] https://gcc.gnu.org
+.. [vi-clang] https://clang.llvm.org
+.. [vi-gcc-c-dialect-options] https://gcc.gnu.org/onlinedocs/gcc/C-Dialect-Options.html
+.. [vi-gnu-extensions] https://gcc.gnu.org/onlinedocs/gcc/C-Extensions.html
+.. [vi-gcc-attribute-syntax] https://gcc.gnu.org/onlinedocs/gcc/Attribute-Syntax.html
+.. [vi-n2049] http://www.open-std.org/jtc1/sc22/wg14/www/docs/n2049.pdf
+.. [vi-rust-language] https://www.rust-lang.org
+.. [vi-rustc] https://doc.rust-lang.org/rustc/
+.. [vi-rust-editions] https://doc.rust-lang.org/edition-guide/editions/
+.. [vi-rust-unstable-features] https://github.com/Rust-for-Linux/linux/issues/2
diff --git a/Documentation/translations/vi_VN/process/submit-checklist.rst b/Documentation/translations/vi_VN/process/submit-checklist.rst
index 83208056ba..3ab6296657 100644
--- a/Documentation/translations/vi_VN/process/submit-checklist.rst
+++ b/Documentation/translations/vi_VN/process/submit-checklist.rst
@@ -10,7 +10,7 @@ Dưới đây là một số việc cơ bản mà nhà phát triển nên làm n
 của mình được chấp nhận nhanh hơn.
 
 Tất cả những việc này nằm ngoài và bổ sung cho tài liệu được cung cấp trong
-:ref:`Documentation/process/submitting-patches.rst <submittingpatches>` và ở
+:ref:`Documentation/translations/vi_VN/process/submitting-patches.rst <vi_VN_submittingpatches>` và ở
 những nơi khác về việc gửi bản vá nhân Linux.
 
 Xem lại mã của bạn
@@ -21,7 +21,7 @@ Xem lại mã của bạn
    mà bạn dùng.
 
 2) Kiểm tra bản vá của bạn về phong cách chung như mô tả chi tiết trong
-   :ref:`Documentation/process/coding-style.rst <codingstyle>`.
+   :ref:`Documentation/translations/vi_VN/process/coding-style.rst <vi_VN_codingstyle>`.
 
 3) Mọi rào cản bộ nhớ (memory barrier) {ví dụ ``barrier()``, ``rmb()``,
    ``wmb()``} đều cần một chú thích trong mã nguồn giải thích logic của chúng
diff --git a/Documentation/translations/vi_VN/process/submitting-patches.rst b/Documentation/translations/vi_VN/process/submitting-patches.rst
index bd5dfd8b69..871de0f702 100644
--- a/Documentation/translations/vi_VN/process/submitting-patches.rst
+++ b/Documentation/translations/vi_VN/process/submitting-patches.rst
@@ -10,8 +10,8 @@ khi có vẻ khó khăn nếu bạn chưa quen với "hệ thống". Tài liệu
 các gợi ý có thể tăng đáng kể khả năng thay đổi của bạn được chấp nhận.
 
 Tài liệu chứa rất nhiều gợi ý được trình bày ngắn gọn. Để biết chi tiết về quy
-trình phát triển nhân, xem ``Documentation/process/development-process.rst``.
-Ngoài ra, hãy đọc ``Documentation/process/submit-checklist.rst`` để có danh sách
+trình phát triển nhân, xem ``Documentation/translations/vi_VN/process/development-process.rst``.
+Ngoài ra, hãy đọc ``Documentation/translations/vi_VN/process/submit-checklist.rst`` để có danh sách
 các việc cần kiểm tra trước khi gửi mã. Riêng bản vá cho device tree bindings,
 xem ``Documentation/devicetree/bindings/submitting-patches.rst``.
 
@@ -174,7 +174,7 @@ Kiểm tra phong cách thay đổi
 ----------------------------
 
 Kiểm tra bản vá để phát hiện các vi phạm phong cách cơ bản; chi tiết xem trong
-``Documentation/process/coding-style.rst``. Không làm vậy chỉ khiến người xét
+``Documentation/translations/vi_VN/process/coding-style.rst``. Không làm vậy chỉ khiến người xét
 duyệt mất thời gian và bản vá có thể bị từ chối mà thậm chí không được đọc.
 
 Một ngoại lệ đáng chú ý là khi chuyển mã từ tệp này sang tệp khác: trong trường
@@ -820,7 +820,7 @@ Tài liệu tham khảo
   <http://www.kroah.com/log/linux/maintainer-05.html>,
   <http://www.kroah.com/log/linux/maintainer-06.html>
 
-* Tài liệu nhân ``Documentation/process/coding-style.rst``
+* Tài liệu nhân ``Documentation/translations/vi_VN/process/coding-style.rst``
 
 * Thư của Linus Torvalds về định dạng bản vá chuẩn:
   <https://lore.kernel.org/r/Pine.LNX.4.58.0504071023190.28951@ppc970.osdl.org>
-- 
2.43.0

