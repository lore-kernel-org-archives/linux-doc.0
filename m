Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798693416;
	b=lRkxonXUYjPujK2IkmTWUZ1yxXqXOYWHnjIKKDhqlxteQT9cn800H5tQX952jJ9ZDOWP
	 oMPqCGeW88/vwPJIYoKnHhl8ONQDnQFUwG+gauNhg52YHE1QRFqaFnwhzDHzIHogb96MF
	 fSTUn6NOY35szOdzaxz9ySuNGyHub42TcGXx6NgfEW/ZGN1pMPwTMZu6WYdpLrnBC4SfN
	 NYCCeTLUlwIBNORmHS9lMhGNxPrf8HYs0FOrzyPZn0/ufbQ4/MFs15z8i3XLDc3z0flGw
	 q9W6lEpC2rQsQO/NCGbGnaMGTSoVB59BvViYdAIQboIsij7VMDYSoIegl/zF+dpdK4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798693416;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3dblkerOBJyVJ9zHeZ7MEkf4bXXI/cn3Hzgo0uD2fCs=;
	b=RzqEwAhhiGhY1nChG5URGURdtXFzZd6FjL5zz22I5MKJyZCWBXDw/lzm8/ON7p3t4EGo
	 2hzI4wfygfod3KV2RjjxafUEtuH/yaM8/MjUUMi3TsAJtCAwWgqPyeEHfH7eY34aDpGWz
	 XSsb3vgidHMqbti+pF7J+yQ7sCkSqzE/k8icVVhJI8WIISrdzu9ldWZtmvs9TbYXMPxH3
	 6MlHuXLu1VVckjmNt+Y3HxzNu1DhznuTwg17YQD+q+iHJjB2IK5dr86e+J7fKUUJUyuRF
	 mHFRPkuT5Gsk22kc+yKfFvKy7CWdUYnK2RO7y2q2f6qnUhxiUcJQ1xgHmK5YoX8VFdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bAPd07Lh;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10FCA606A686
	for <linux-doc@vger.kernel.org>; Thu, 31 Dec 2026 05:03:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10FCA606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bAPd07Lh
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3bbdb234b1fso3325870a91.3
        for <linux-doc@vger.kernel.org>; Wed, 30 Dec 2026 21:03:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798693415; x=1799298215; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3dblkerOBJyVJ9zHeZ7MEkf4bXXI/cn3Hzgo0uD2fCs=;
        b=bAPd07Lh3erO/rbD3C0OBT8D+QwGA3LePjq6kqGajUyxGONnIoZ2WDeKINFbEmeqQn
         /UQdwCFj6eqftuOjvUYUbNzAPqjp1rx3RvdlhkedhSFIlSe1O+l5GmJT0nLE6JdG/bQN
         LCAHY748dnQXipt4HSDyh9Q6GP4F56XI8GSlwe3NHP5Zr25sKe4PLyLmkw/gwNa9WBk2
         njKGLKelgHmWwi5opqsxCFxqRL9XbyCvLxm3KaeM0lm0B15HU9bFeZLLk4aCltUiTN44
         9Rmxq0CKEmvnE3wlz0vO1gNzNvqNF1NFF8lVjgnLuuqWceXAs5Srge5TxgTtoBENQJML
         8/QA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798693415; x=1799298215;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3dblkerOBJyVJ9zHeZ7MEkf4bXXI/cn3Hzgo0uD2fCs=;
        b=MOXkKr5zLDdVTcXZ+Gw/iXgGAoiG0B/fUlH2FKZhIWdeIZYBojVtL+C+a4VkJDEwIW
         BP9l8Cx1RQjGoHvycbP9X+87Fh3zF0e9GydjyAB3yPIr7k9AxScdH8L1U4/yL5aZiIOr
         AGKKjN/0WjJMo2uF133lszflZp0nWSZGRv2WjkdA1rsyA54eB715TN+EDfs3DJc/MWzf
         5h2hDm04yQtkLMwuUUoU7iGObFzbTPwzjtHtZ1OWBczrWHDivjD1AbgVGYIKT+lLpKao
         u4/eyGFFzb7lFm/p/EryY/KFtkFAHDKJuxvZLCWOVaa08IP9enur1rVCed2Nv1qOCTXF
         PH0A==
X-Forwarded-Encrypted: i=1; AL+hErHVDrOAxx0kQUoN5iidO736ZZCYliBoKqmvv1JUTKBtGIpt+xV/2DjRTGZ3IrHef7o6ogZPPiuaA+A=@vger.kernel.org
X-Gm-Message-State: AB4q+uG7q3AkpziC4WnEcSokax279Y0mSXLiheY2+9SulETff3JOdttr
	xXaGuSYjtqqYvyjO+a9k71vKReN/iMoqwzXjqjOTbMAj1Kb2Rij7/GWQ
X-Gm-Gg: AZFdTZcMQPC3todqLZvVChQJK85WF6zjudjh+lM7kO0aO4mQBqZTe17URpGdUXj+YiB
	NnTS+2ypEgjsCv3g67DM5Sx2hqnNx/dYhpBpn4foX0VwVDdPx9PJ0Ewa2LLexdUvC509pMizAQp
	oW6ugbaVPHU8VJaP3OrEbLA4k9m9rFtSLXWZaeOGxKPDjjHvvP1h6jNfRWP9jTspFV9RLZTg0cs
	mWfiluHGCdxBnAnabcRnOH5SG9jqo7pDNdbyk3LR7YMJ3ME7VMtatCUzFkpz8XlJH0iK39Tlv55
	GuncvfxcUCjAwAgHI4Rzr3bJR30q6XNEE+hLeR+23lL1KNBjqIlQV9jMHtNhsAK6KHizU/h47RY
	sh0hWrOwCZ4DDnbhhnDHVTHiO1XtAuQ1qebn8TvQxYXFyiO6zC5u8BnuiNKwxeYYPwrPwHuC2/G
	bfrgJ8gcESf0eKxFSDg0IO0ZQ/U2mPjVGJVGvQ0mfzwxdt6TIo2WYPE4AjzJB/kcss0PS4cTuN0
	iqqhpNB0j6xzWXzttKt/i+ZZNBJHFwFVStEpGMMK6Px40Tnd8g2/0VUIuCHqTY+mpamCa+KfT0o
	frTC7QnwCkuKOobGYBgZhfReOnZay9toZfEmYKvTUsnsjf15/r6fLeLQQjBGdTbxac8NCZ67UWB
	ZVXP+OWXskRAbbPIQt2+CycV+gzcDoVdCtfIPt9VzQfeAS8cy3CYOW4tAAvtx2dv563vG1N1B+R
	JJ9hZEhzGYksoAuS8vVrKqGKpZgl8jvohPRf02DafXXiIez41M4f3fllpa2iWcCTWgFOG22Hfdt
	M/DGRMWrENvZL9DYj2QlxuyrfSsbZdV/w==
X-Received: by 2002:a17:90b:2d87:b0:3bb:c80a:b76f with SMTP id 98e67ed59e1d1-3bbc80ab94fmr22314069a91.45.1798693415191;
        Wed, 30 Dec 2026 21:03:35 -0800 (PST)
Received: from desktop-ukjw9at.dns (ec2-18-136-141-157.ap-southeast-1.compute.amazonaws.com. [18.136.141.157])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd1ef9af6sm25463690a91.1.2026.12.30.21.03.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 21:03:34 -0800 (PST)
From: Bin Luo <luob87709@gmail.com>
To: hch@lst.de,
	sagi@grimberg.me,
	kch@nvidia.com,
	cel@kernel.org,
	kbusch@kernel.org,
	hare@suse.de
Cc: john.fastabend@gmail.com,
	sd@queasysnail.net,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	corbet@lwn.net,
	linux-nvme@lists.infradead.org,
	kernel-tls-handshake@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 1/2] net/handshake: pin consumer module across TLS handshake callbacks
Date: Thu, 31 Dec 2026 13:03:16 +0800
Message-ID: <20261231050317.452-2-luob87709@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261231050317.452-1-luob87709@gmail.com>
References: <20261231050317.452-1-luob87709@gmail.com>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

TLS handshake completion callbacks (args->ta_done) run in tlshd's
preemptible netlink syscall context.  When a consumer is a loadable
module (such as nvmet_tcp, nvme_tcp, or sunrpc), unloading the module
after completing or draining handshakes can race with tlshd returning
out of the completion callback and unmap module text while it is still
executing.

Capture THIS_MODULE automatically via macro wrappers around the
tls_*_hello_*() submission entry points and add an hp_cancel hook to
struct handshake_proto.  When the caller is a loadable module, take a
module reference on submission (returning -ENODEV if the module is
already unloading) and release it from built-in net/handshake code only
after ta_done() returns, on successful cancellation, or on
error/destruction.  Update the handshake documentation and KUnit tests
to cover the new hp_cancel and early-error hp_destroy paths.

Fixes: 2fd5532044a8 ("net/handshake: Add a kernel API for requesting a TLSv1.3 handshake")
Cc: stable@vger.kernel.org
Signed-off-by: Bin Luo <luob87709@gmail.com>
---
 Documentation/networking/tls-handshake.rst |  7 +-
 include/net/handshake.h                    | 29 +++++--
 net/handshake/handshake-test.c             | 55 ++++++++-----
 net/handshake/handshake.h                  |  1 +
 net/handshake/request.c                    |  6 ++
 net/handshake/tlshd.c                      | 93 +++++++++++++++++-----
 6 files changed, 145 insertions(+), 46 deletions(-)

diff --git a/Documentation/networking/tls-handshake.rst b/Documentation/networking/tls-handshake.rst
index 4f7bc10..2deda6d 100644
--- a/Documentation/networking/tls-handshake.rst
+++ b/Documentation/networking/tls-handshake.rst
@@ -100,8 +100,11 @@ certificate. Then, it invokes this function:
 The function returns zero when the handshake request is under way. A
 zero return guarantees the callback function @ta_done will be invoked
 for this socket. The function returns a negative errno if the handshake
-could not be started. A negative errno guarantees the callback function
-@ta_done will not be invoked on this socket.
+could not be started (including -ENODEV if the calling module is being
+unloaded). A negative errno guarantees the callback function @ta_done
+will not be invoked on this socket. For modular consumers, the
+tls_*_hello_*() helpers automatically pin THIS_MODULE until @ta_done
+returns, cancellation succeeds, or socket teardown destroys the request.
 
 
 To initiate a client-side TLS handshake with a pre-shared key, use:
diff --git a/include/net/handshake.h b/include/net/handshake.h
index 8ebd4f9..d7758b1 100644
--- a/include/net/handshake.h
+++ b/include/net/handshake.h
@@ -20,6 +20,8 @@ enum {
 typedef void	(*tls_done_func_t)(void *data, int status,
 				   key_serial_t peerid);
 
+struct module;
+
 struct tls_handshake_args {
 	struct socket		*ta_sock;
 	tls_done_func_t		ta_done;
@@ -33,11 +35,28 @@ struct tls_handshake_args {
 	key_serial_t		ta_my_peerids[5];
 };
 
-int tls_client_hello_anon(const struct tls_handshake_args *args, gfp_t flags);
-int tls_client_hello_x509(const struct tls_handshake_args *args, gfp_t flags);
-int tls_client_hello_psk(const struct tls_handshake_args *args, gfp_t flags);
-int tls_server_hello_x509(const struct tls_handshake_args *args, gfp_t flags);
-int tls_server_hello_psk(const struct tls_handshake_args *args, gfp_t flags);
+int __tls_client_hello_anon(const struct tls_handshake_args *args, gfp_t flags,
+			    struct module *owner);
+int __tls_client_hello_x509(const struct tls_handshake_args *args, gfp_t flags,
+			    struct module *owner);
+int __tls_client_hello_psk(const struct tls_handshake_args *args, gfp_t flags,
+			   struct module *owner);
+int __tls_server_hello_x509(const struct tls_handshake_args *args, gfp_t flags,
+			    struct module *owner);
+int __tls_server_hello_psk(const struct tls_handshake_args *args, gfp_t flags,
+			   struct module *owner);
+
+/* Use macros to avoid include chaining to get THIS_MODULE */
+#define tls_client_hello_anon(args, flags) \
+	__tls_client_hello_anon(args, flags, THIS_MODULE)
+#define tls_client_hello_x509(args, flags) \
+	__tls_client_hello_x509(args, flags, THIS_MODULE)
+#define tls_client_hello_psk(args, flags) \
+	__tls_client_hello_psk(args, flags, THIS_MODULE)
+#define tls_server_hello_x509(args, flags) \
+	__tls_server_hello_x509(args, flags, THIS_MODULE)
+#define tls_server_hello_psk(args, flags) \
+	__tls_server_hello_psk(args, flags, THIS_MODULE)
 
 bool tls_handshake_cancel(struct sock *sk);
 void tls_handshake_close(struct socket *sock);
diff --git a/net/handshake/handshake-test.c b/net/handshake/handshake-test.c
index 4b99acd..a9ebb2e 100644
--- a/net/handshake/handshake-test.c
+++ b/net/handshake/handshake-test.c
@@ -143,6 +143,27 @@ static void handshake_req_alloc_case(struct kunit *test)
 	kfree(result);
 }
 
+static struct handshake_req *handshake_req_cancel_test;
+static struct handshake_req *handshake_req_destroy_test;
+
+static void test_cancel_func(struct handshake_req *req)
+{
+	handshake_req_cancel_test = req;
+}
+
+static void test_destroy_func(struct handshake_req *req)
+{
+	handshake_req_destroy_test = req;
+}
+
+static struct handshake_proto handshake_req_alloc_proto_destroy = {
+	.hp_handler_class	= HANDSHAKE_HANDLER_CLASS_TLSHD,
+	.hp_accept		= test_accept_func,
+	.hp_done		= test_done_func,
+	.hp_cancel		= test_cancel_func,
+	.hp_destroy		= test_destroy_func,
+};
+
 static void handshake_req_submit_test1(struct kunit *test)
 {
 	struct socket *sock;
@@ -168,7 +189,8 @@ static void handshake_req_submit_test2(struct kunit *test)
 	int result;
 
 	/* Arrange */
-	req = handshake_req_alloc(&handshake_req_alloc_proto_good, GFP_KERNEL);
+	handshake_req_destroy_test = NULL;
+	req = handshake_req_alloc(&handshake_req_alloc_proto_destroy, GFP_KERNEL);
 	KUNIT_ASSERT_NOT_NULL(test, req);
 
 	/* Act */
@@ -176,6 +198,7 @@ static void handshake_req_submit_test2(struct kunit *test)
 
 	/* Assert */
 	KUNIT_EXPECT_EQ(test, result, -EINVAL);
+	KUNIT_EXPECT_PTR_EQ(test, handshake_req_destroy_test, req);
 
 	/* handshake_req_submit() destroys @req on error */
 }
@@ -187,7 +210,8 @@ static void handshake_req_submit_test3(struct kunit *test)
 	int err, result;
 
 	/* Arrange */
-	req = handshake_req_alloc(&handshake_req_alloc_proto_good, GFP_KERNEL);
+	handshake_req_destroy_test = NULL;
+	req = handshake_req_alloc(&handshake_req_alloc_proto_destroy, GFP_KERNEL);
 	KUNIT_ASSERT_NOT_NULL(test, req);
 
 	err = __sock_create(&init_net, PF_INET, SOCK_STREAM, IPPROTO_TCP,
@@ -200,6 +224,7 @@ static void handshake_req_submit_test3(struct kunit *test)
 
 	/* Assert */
 	KUNIT_EXPECT_EQ(test, result, -EINVAL);
+	KUNIT_EXPECT_PTR_EQ(test, handshake_req_destroy_test, req);
 
 	/* handshake_req_submit() destroys @req on error */
 	sock_release(sock);
@@ -331,7 +356,8 @@ static void handshake_req_cancel_test1(struct kunit *test)
 	int err;
 
 	/* Arrange */
-	req = handshake_req_alloc(&handshake_req_alloc_proto_good, GFP_KERNEL);
+	handshake_req_cancel_test = NULL;
+	req = handshake_req_alloc(&handshake_req_alloc_proto_destroy, GFP_KERNEL);
 	KUNIT_ASSERT_NOT_NULL(test, req);
 
 	err = __sock_create(&init_net, PF_INET, SOCK_STREAM, IPPROTO_TCP,
@@ -354,6 +380,7 @@ static void handshake_req_cancel_test1(struct kunit *test)
 
 	/* Assert */
 	KUNIT_EXPECT_TRUE(test, result);
+	KUNIT_EXPECT_PTR_EQ(test, handshake_req_cancel_test, req);
 	KUNIT_EXPECT_EQ(test, file_count(filp), fcount_before);
 
 	fput(filp);
@@ -371,7 +398,8 @@ static void handshake_req_cancel_test2(struct kunit *test)
 	int err;
 
 	/* Arrange */
-	req = handshake_req_alloc(&handshake_req_alloc_proto_good, GFP_KERNEL);
+	handshake_req_cancel_test = NULL;
+	req = handshake_req_alloc(&handshake_req_alloc_proto_destroy, GFP_KERNEL);
 	KUNIT_ASSERT_NOT_NULL(test, req);
 
 	err = __sock_create(&init_net, PF_INET, SOCK_STREAM, IPPROTO_TCP,
@@ -404,6 +432,7 @@ static void handshake_req_cancel_test2(struct kunit *test)
 
 	/* Assert */
 	KUNIT_EXPECT_TRUE(test, result);
+	KUNIT_EXPECT_PTR_EQ(test, handshake_req_cancel_test, req);
 	KUNIT_EXPECT_EQ(test, file_count(filp), fcount_before);
 
 	fput(filp);
@@ -421,7 +450,8 @@ static void handshake_req_cancel_test3(struct kunit *test)
 	int err;
 
 	/* Arrange */
-	req = handshake_req_alloc(&handshake_req_alloc_proto_good, GFP_KERNEL);
+	handshake_req_cancel_test = NULL;
+	req = handshake_req_alloc(&handshake_req_alloc_proto_destroy, GFP_KERNEL);
 	KUNIT_ASSERT_NOT_NULL(test, req);
 
 	err = __sock_create(&init_net, PF_INET, SOCK_STREAM, IPPROTO_TCP,
@@ -458,25 +488,12 @@ static void handshake_req_cancel_test3(struct kunit *test)
 
 	/* Assert */
 	KUNIT_EXPECT_FALSE(test, result);
+	KUNIT_EXPECT_NULL(test, handshake_req_cancel_test);
 	KUNIT_EXPECT_EQ(test, file_count(filp), fcount_before);
 
 	fput(filp);
 }
 
-static struct handshake_req *handshake_req_destroy_test;
-
-static void test_destroy_func(struct handshake_req *req)
-{
-	handshake_req_destroy_test = req;
-}
-
-static struct handshake_proto handshake_req_alloc_proto_destroy = {
-	.hp_handler_class	= HANDSHAKE_HANDLER_CLASS_TLSHD,
-	.hp_accept		= test_accept_func,
-	.hp_done		= test_done_func,
-	.hp_destroy		= test_destroy_func,
-};
-
 static void handshake_req_destroy_test1(struct kunit *test)
 {
 	unsigned long fcount_before;
diff --git a/net/handshake/handshake.h b/net/handshake/handshake.h
index da61cad..1c6b16e 100644
--- a/net/handshake/handshake.h
+++ b/net/handshake/handshake.h
@@ -61,6 +61,7 @@ struct handshake_proto {
 	void			(*hp_done)(struct handshake_req *req,
 					   int status,
 					   struct genl_info *info);
+	void			(*hp_cancel)(struct handshake_req *req);
 	void			(*hp_destroy)(struct handshake_req *req);
 };
 
diff --git a/net/handshake/request.c b/net/handshake/request.c
index ff739ee..fc660ae 100644
--- a/net/handshake/request.c
+++ b/net/handshake/request.c
@@ -256,12 +256,16 @@ int handshake_req_submit(struct socket *sock, struct handshake_req *req,
 	int ret;
 
 	if (!sock || !req || !sock->file) {
+		if (req && req->hr_proto->hp_destroy)
+			req->hr_proto->hp_destroy(req);
 		kfree(req);
 		return -EINVAL;
 	}
 
 	req->hr_sk = sock->sk;
 	if (!req->hr_sk) {
+		if (req->hr_proto->hp_destroy)
+			req->hr_proto->hp_destroy(req);
 		kfree(req);
 		return -EINVAL;
 	}
@@ -380,6 +384,8 @@ bool handshake_req_cancel(struct sock *sk)
 out_true:
 	trace_handshake_cancel(net, req, sk);
 
+	if (req->hr_proto->hp_cancel)
+		req->hr_proto->hp_cancel(req);
 	fput(req->hr_file);
 	return true;
 }
diff --git a/net/handshake/tlshd.c b/net/handshake/tlshd.c
index 7567150..733acf5 100644
--- a/net/handshake/tlshd.c
+++ b/net/handshake/tlshd.c
@@ -28,6 +28,7 @@ struct tls_handshake_req {
 	void			(*th_consumer_done)(void *data, int status,
 						    key_serial_t peerid);
 	void			*th_consumer_data;
+	struct module		*th_owner;
 
 	int			th_type;
 	unsigned int		th_timeout_ms;
@@ -85,6 +86,40 @@ static void tls_handshake_remote_peerids(struct tls_handshake_req *treq,
 	}
 }
 
+static void tls_handshake_put_owner(struct tls_handshake_req *treq)
+{
+	struct module *owner = xchg(&treq->th_owner, NULL);
+
+	module_put(owner);
+}
+
+static void tls_handshake_cancel_req(struct handshake_req *req)
+{
+	tls_handshake_put_owner(handshake_req_private(req));
+}
+
+static void tls_handshake_destroy(struct handshake_req *req)
+{
+	tls_handshake_put_owner(handshake_req_private(req));
+}
+
+static int tls_handshake_submit(const struct tls_handshake_args *args,
+				struct handshake_req *req, gfp_t flags,
+				struct module *owner)
+{
+	struct tls_handshake_req *treq = handshake_req_private(req);
+
+	if (owner) {
+		if (!try_module_get(owner)) {
+			kfree(req);
+			return -ENODEV;
+		}
+		treq->th_owner = owner;
+	}
+
+	return handshake_req_submit(args->ta_sock, req, flags);
+}
+
 /**
  * tls_handshake_done - callback to handle a CMD_DONE request
  * @req: socket on which the handshake was performed
@@ -106,6 +141,7 @@ static void tls_handshake_done(struct handshake_req *req,
 
 	treq->th_consumer_done(treq->th_consumer_data, status,
 			       treq->th_peerid[0]);
+	tls_handshake_put_owner(treq);
 }
 
 #if IS_ENABLED(CONFIG_KEYS)
@@ -271,19 +307,24 @@ static const struct handshake_proto tls_handshake_proto = {
 
 	.hp_accept		= tls_handshake_accept,
 	.hp_done		= tls_handshake_done,
+	.hp_cancel		= tls_handshake_cancel_req,
+	.hp_destroy		= tls_handshake_destroy,
 };
 
 /**
- * tls_client_hello_anon - request an anonymous TLS handshake on a socket
+ * __tls_client_hello_anon - request an anonymous TLS handshake on a socket
  * @args: socket and handshake parameters for this request
  * @flags: memory allocation control flags
+ * @owner: calling module to pin across the handshake callback
  *
  * Return values:
  *   %0: Handshake request enqueue; ->done will be called when complete
+ *   %-ENODEV: Calling module is being unloaded
  *   %-ESRCH: No user agent is available
  *   %-ENOMEM: Memory allocation failed
  */
-int tls_client_hello_anon(const struct tls_handshake_args *args, gfp_t flags)
+int __tls_client_hello_anon(const struct tls_handshake_args *args, gfp_t flags,
+			    struct module *owner)
 {
 	struct tls_handshake_req *treq;
 	struct handshake_req *req;
@@ -295,21 +336,24 @@ int tls_client_hello_anon(const struct tls_handshake_args *args, gfp_t flags)
 	treq->th_type = HANDSHAKE_MSG_TYPE_CLIENTHELLO;
 	treq->th_auth_mode = HANDSHAKE_AUTH_UNAUTH;
 
-	return handshake_req_submit(args->ta_sock, req, flags);
+	return tls_handshake_submit(args, req, flags, owner);
 }
-EXPORT_SYMBOL(tls_client_hello_anon);
+EXPORT_SYMBOL(__tls_client_hello_anon);
 
 /**
- * tls_client_hello_x509 - request an x.509-based TLS handshake on a socket
+ * __tls_client_hello_x509 - request an x.509-based TLS handshake on a socket
  * @args: socket and handshake parameters for this request
  * @flags: memory allocation control flags
+ * @owner: calling module to pin across the handshake callback
  *
  * Return values:
  *   %0: Handshake request enqueue; ->done will be called when complete
+ *   %-ENODEV: Calling module is being unloaded
  *   %-ESRCH: No user agent is available
  *   %-ENOMEM: Memory allocation failed
  */
-int tls_client_hello_x509(const struct tls_handshake_args *args, gfp_t flags)
+int __tls_client_hello_x509(const struct tls_handshake_args *args, gfp_t flags,
+			    struct module *owner)
 {
 	struct tls_handshake_req *treq;
 	struct handshake_req *req;
@@ -323,22 +367,25 @@ int tls_client_hello_x509(const struct tls_handshake_args *args, gfp_t flags)
 	treq->th_certificate = args->ta_my_cert;
 	treq->th_privkey = args->ta_my_privkey;
 
-	return handshake_req_submit(args->ta_sock, req, flags);
+	return tls_handshake_submit(args, req, flags, owner);
 }
-EXPORT_SYMBOL(tls_client_hello_x509);
+EXPORT_SYMBOL(__tls_client_hello_x509);
 
 /**
- * tls_client_hello_psk - request a PSK-based TLS handshake on a socket
+ * __tls_client_hello_psk - request a PSK-based TLS handshake on a socket
  * @args: socket and handshake parameters for this request
  * @flags: memory allocation control flags
+ * @owner: calling module to pin across the handshake callback
  *
  * Return values:
  *   %0: Handshake request enqueue; ->done will be called when complete
  *   %-EINVAL: Wrong number of local peer IDs
+ *   %-ENODEV: Calling module is being unloaded
  *   %-ESRCH: No user agent is available
  *   %-ENOMEM: Memory allocation failed
  */
-int tls_client_hello_psk(const struct tls_handshake_args *args, gfp_t flags)
+int __tls_client_hello_psk(const struct tls_handshake_args *args, gfp_t flags,
+			   struct module *owner)
 {
 	struct tls_handshake_req *treq;
 	struct handshake_req *req;
@@ -358,21 +405,24 @@ int tls_client_hello_psk(const struct tls_handshake_args *args, gfp_t flags)
 	for (i = 0; i < args->ta_num_peerids; i++)
 		treq->th_peerid[i] = args->ta_my_peerids[i];
 
-	return handshake_req_submit(args->ta_sock, req, flags);
+	return tls_handshake_submit(args, req, flags, owner);
 }
-EXPORT_SYMBOL(tls_client_hello_psk);
+EXPORT_SYMBOL(__tls_client_hello_psk);
 
 /**
- * tls_server_hello_x509 - request a server TLS handshake on a socket
+ * __tls_server_hello_x509 - request a server TLS handshake on a socket
  * @args: socket and handshake parameters for this request
  * @flags: memory allocation control flags
+ * @owner: calling module to pin across the handshake callback
  *
  * Return values:
  *   %0: Handshake request enqueue; ->done will be called when complete
+ *   %-ENODEV: Calling module is being unloaded
  *   %-ESRCH: No user agent is available
  *   %-ENOMEM: Memory allocation failed
  */
-int tls_server_hello_x509(const struct tls_handshake_args *args, gfp_t flags)
+int __tls_server_hello_x509(const struct tls_handshake_args *args, gfp_t flags,
+			    struct module *owner)
 {
 	struct tls_handshake_req *treq;
 	struct handshake_req *req;
@@ -386,21 +436,24 @@ int tls_server_hello_x509(const struct tls_handshake_args *args, gfp_t flags)
 	treq->th_certificate = args->ta_my_cert;
 	treq->th_privkey = args->ta_my_privkey;
 
-	return handshake_req_submit(args->ta_sock, req, flags);
+	return tls_handshake_submit(args, req, flags, owner);
 }
-EXPORT_SYMBOL(tls_server_hello_x509);
+EXPORT_SYMBOL(__tls_server_hello_x509);
 
 /**
- * tls_server_hello_psk - request a server TLS handshake on a socket
+ * __tls_server_hello_psk - request a server TLS handshake on a socket
  * @args: socket and handshake parameters for this request
  * @flags: memory allocation control flags
+ * @owner: calling module to pin across the handshake callback
  *
  * Return values:
  *   %0: Handshake request enqueue; ->done will be called when complete
+ *   %-ENODEV: Calling module is being unloaded
  *   %-ESRCH: No user agent is available
  *   %-ENOMEM: Memory allocation failed
  */
-int tls_server_hello_psk(const struct tls_handshake_args *args, gfp_t flags)
+int __tls_server_hello_psk(const struct tls_handshake_args *args, gfp_t flags,
+			   struct module *owner)
 {
 	struct tls_handshake_req *treq;
 	struct handshake_req *req;
@@ -414,9 +467,9 @@ int tls_server_hello_psk(const struct tls_handshake_args *args, gfp_t flags)
 	treq->th_num_peerids = 1;
 	treq->th_peerid[0] = args->ta_my_peerids[0];
 
-	return handshake_req_submit(args->ta_sock, req, flags);
+	return tls_handshake_submit(args, req, flags, owner);
 }
-EXPORT_SYMBOL(tls_server_hello_psk);
+EXPORT_SYMBOL(__tls_server_hello_psk);
 
 /**
  * tls_handshake_cancel - cancel a pending handshake
-- 
2.43.0

