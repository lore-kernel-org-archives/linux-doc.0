Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798262665;
	b=GNCyUgS3jdfPsMyz7cOu2GpgYtPlnKK1UekXQDjRIfZSKQfYYcfYfzlkaHNn7+RGwiBh
	 NkZ+zv64aNdMMWGmEDqV8PmLcJDsy1N9ddEoqbhUdDQsrltPSRLTiJ3JJnpupPCEJfCtm
	 3C/uthhXJLdfnAFZMC6G5+A5b+lpNiRg7+AYUUGurMMxOOfBXanmNwYTH76+s6P/1yx35
	 pQzkw0WznG22/YYjgoynXxtGrC2sekyiapwplyaZ66qonwyqwczGWzT0x+gxZgzSn+E68
	 CLdz1SnVOxWbwLOIuMwCz2Mqdsl+hWtVwRk+u4YpNTF2V1XT/OTAElAUvjMuAIxKpKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798262665;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=T4hvroXDSdBlDkZOEtRIaog+EhrA6TLrrpako2YKym8=;
	b=QXPzNIOCpArdXZfWKOkeygEpl+Me7N157Cw8vSAkv9qAvFwl3VdeFoqx6EltR6EYKMjU
	 VekjBz6BNwKvTr03Yksj4bLsiJifuIMv1DaRyGBYl9G8pyrPKeEfIbu8w40jK5TznHNBb
	 3Xle4kHjG7IXQf2uCJ4nYVw02yGzZrvA1NfsKU3JqyRZ8zlbKiPPchpeFiRrNEkM87vPm
	 jIKFuuN9QhUFscYo8ld9XrVHHXOKYOidUc4gP74fjsBNo9gnJJBH/dV5gozHV+y6Oa1ne
	 sT0UaG4G/65vRPeeT9/v46N0+wFe86rvKgvAN1yUYiUpRNqrAsVvsgnQD9f46nHq/Wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J4+6actQ;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 700AC606A33F
	for <linux-doc@vger.kernel.org>; Sat, 26 Dec 2026 05:24:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 700AC606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J4+6actQ
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b9c1371301so1749817a91.3
        for <linux-doc@vger.kernel.org>; Fri, 25 Dec 2026 21:24:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798262664; x=1798867464; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T4hvroXDSdBlDkZOEtRIaog+EhrA6TLrrpako2YKym8=;
        b=J4+6actQOir27dQxJfIsTJsaECaAzGSUAQXC//5GbZWk2ccFdXi9QlIP0HAI99ihn6
         r1nhV3jHSwNVvvWjD4AdUbAN5a5ZEiR0pkZWGB81CWj/yuFB94vnxRoQkcVzMkC2j7RA
         rQyuY/l9ZKd80GLOfzyzYAfBK2buj5CvSod/3Tz4sLVOt9qy4aWsR+c95OghGva2gh5+
         HupDNZx924vEmrAoGZKVyxn7+nTWMEbBAweAajJYOekhwqZqe0lwkM0VaXYleUBXJqao
         U88xWymGXPziYxqwVzMXxJ4/RQaWUmNFyEVDVVyQyy9FpSEFfCSaqHzC5lwqAgedFqru
         pPPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798262664; x=1798867464;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=T4hvroXDSdBlDkZOEtRIaog+EhrA6TLrrpako2YKym8=;
        b=AP7/LL/3hWHCvFJvqUEnZBqKfuW448Xt3Nxw7nrRe35Ohwi5UkPcWeF4iBXam89pAR
         xKPl4jt1awzo1UreO5rUhmJY0kDRVx+FI6tUxfBOKh0pVkeyWew3iWQiG9VlaG2DNUXo
         NARhvHF3Ak07EkEFPZS+AJbQSE3DWxJAuifg93ypTdNqPEZ0e+QyfgBQwrMEv1xeM5rt
         yPRaLPMY4BBU2mP0aWBcL6Saijs3zLG+yPhp3euJv+Oh7/c4sPlGUNV0QzpJrpJEbVtt
         oa+uOpTfbuxIa6ehQmqlcnYGoZoSQ7msBiaUpSFOsWKV4Ynj0DwsTJi+TfEtGwFfMk8p
         lKeA==
X-Forwarded-Encrypted: i=1; AL+hErHVo3A/WVGfdmAdEd4WHedQf0mUBbk6xe2KxP4dVxiY9zTbeFb9KAEhBcU/sPgFf7il/MOtE17b4u4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFF0QbHE70vcCPMYfvqWxdChelXklL8wScKS28g2ZTPZvoHxqUM
	g1ZnRw8VAA2l5X53wF1cu4TTasBvC20c7UGKPUN62yma4M5fxYL52kTI
X-Gm-Gg: AZFdTZe4MFA3nwGjHqybpP9VpQkOdSNx8zYsWW25tREgFoWXZtLwJSuR1H6g6Ya4Ocp
	0zwoLcaWu2Icb23nT0csY02PS7BKgHDQnnFYnCzVT3iDjQ/0ZK7pUZd/Sab92dqFNOSDY6yBmIO
	O3Vqg/czH9MEPShTdC32kcecAcYcFSom/MryFnDXinvJDhSg3jSPpZqTP/LtiReNV7ih+Q085J2
	sByXPwriP8V2d+AQbFE4Zy/8TEzIRyqiqeOpOkZ4E+GQm9wiqxmbmCWIx6ezz7hnl0IwqoaeQc9
	UFai+7jv1wudlvLHMJN11wa/ZhySWYfNescyAV3cMJszcDhqf4oihFBrP1933KqWr8O7IzVWL/D
	Z6eu02ksbkROIct3JGaEn9m34mAhhGoajJL33jXOqDiXE9bdh811hy9N4B5PJ/PpxhUwunWXMRk
	aHEcsf670gzKRg3MApGXsl+pJAQ+QC+lW8FpTPUiUicsLzp2ms0799cHbzlzdeb3MbAGC7zyZLL
	su2IyDhVPRz60UEQ4XpZI5aV5t5u5zrKo/EF4ueNlZ3rbJhia0OyeiNy7a0kHjeS99TVT6i0cFa
	3ljJX8GsusglK3XFxZczdian7uqIsKJt9nvdoyBcNxjbnXqF/RyztXH3TNK3JKm6x9aDF7A/jMq
	quZJe2x+d2QKxEhPycdA0Ln+iDs1aP2mZVQ==
X-Received: by 2002:a17:90b:3c02:b0:3b9:736f:d6ed with SMTP id 98e67ed59e1d1-3bbbaed25acmr9287091a91.2.1798262663707;
        Fri, 25 Dec 2026 21:24:23 -0800 (PST)
Received: from localhost (144.34.225.111.16clouds.com. [144.34.225.111])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6afb7besm36519064a91.4.2026.12.25.21.24.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 21:24:23 -0800 (PST)
From: Lai Jiangshan <jiangshanlai@gmail.com>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Will Deacon <will@kernel.org>,
	Boqun Feng <boqun@kernel.org>
Cc: Waiman Long <longman@redhat.com>,
	Matthew Wilcox <willy@infradead.org>,
	David Gow <david@davidgow.net>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Len Brown <lenb@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	kunit-dev@googlegroups.com,
	linux-doc@vger.kernel.org,
	linux-acpi@vger.kernel.org,
	Lai Jiangshan <jiangshan.ljs@antgroup.com>
Subject: [PATCH 1/6] list: Add list_entry_safe()
Date: Sat, 26 Dec 2026 13:24:11 +0800
Message-Id: <20261226052416.87131-2-jiangshanlai@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261226052416.87131-1-jiangshanlai@gmail.com>
References: <20261226052416.87131-1-jiangshanlai@gmail.com>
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

From: Lai Jiangshan <jiangshan.ljs@antgroup.com>

list_entry() expects a pointer to an embedded list_head. Passing NULL
to it does not in general yield NULL, since container_of() subtracts
the offset of the member.

The compact list helpers in the next patch use NULL to indicate an
empty list or the end of a walk. Add list_entry_safe() to handle a
possibly NULL node pointer, following the convention of
hlist_entry_safe() and rb_entry_safe().

Test both cases with a list_head at a nonzero offset and check that
the pointer expression is evaluated only once.

Signed-off-by: Lai Jiangshan <jiangshan.ljs@antgroup.com>
---
 include/linux/list.h  | 13 +++++++++++++
 lib/tests/list-test.c | 16 ++++++++++++++++
 2 files changed, 29 insertions(+)

diff --git a/include/linux/list.h b/include/linux/list.h
index 90954c94f18ed..965d7979521ab 100644
--- a/include/linux/list.h
+++ b/include/linux/list.h
@@ -652,6 +652,19 @@ static inline void list_splice_tail_init(struct list_head *list,
 #define list_entry(ptr, type, member) \
 	container_of(ptr, type, member)
 
+/**
+ * list_entry_safe - get the struct for a possibly NULL entry
+ * @ptr:	the &struct list_head pointer or NULL.
+ * @type:	the type of the struct this is embedded in.
+ * @member:	the name of the list_head within the struct.
+ *
+ * Return: NULL if @ptr is NULL, otherwise the result of list_entry().
+ */
+#define list_entry_safe(ptr, type, member) ({ \
+	auto __list_ptr = (ptr); \
+	__list_ptr ? list_entry(__list_ptr, type, member) : NULL; \
+})
+
 /**
  * list_first_entry - get the first element from a list
  * @ptr:	the list head to take the element from.
diff --git a/lib/tests/list-test.c b/lib/tests/list-test.c
index f54facdb77ce7..fa70341aaaaef 100644
--- a/lib/tests/list-test.c
+++ b/lib/tests/list-test.c
@@ -575,6 +575,21 @@ static void list_test_list_entry(struct kunit *test)
 				struct list_test_struct, list));
 }
 
+static void list_test_list_entry_safe(struct kunit *test)
+{
+	struct list_test_struct item, *entry;
+	struct list_head *nodes[] = { &item.list, NULL };
+	int i = 0;
+
+	entry = list_entry_safe(nodes[i++], struct list_test_struct, list);
+	KUNIT_EXPECT_PTR_EQ(test, entry, &item);
+	KUNIT_ASSERT_EQ(test, i, 1);
+
+	entry = list_entry_safe(nodes[i++], struct list_test_struct, list);
+	KUNIT_EXPECT_NULL(test, entry);
+	KUNIT_EXPECT_EQ(test, i, 2);
+}
+
 static void list_test_list_entry_is_head(struct kunit *test)
 {
 	struct list_test_struct test_struct1, test_struct2, test_struct3;
@@ -811,6 +826,7 @@ static struct kunit_case list_test_cases[] = {
 	KUNIT_CASE(list_test_list_splice_init),
 	KUNIT_CASE(list_test_list_splice_tail_init),
 	KUNIT_CASE(list_test_list_entry),
+	KUNIT_CASE(list_test_list_entry_safe),
 	KUNIT_CASE(list_test_list_entry_is_head),
 	KUNIT_CASE(list_test_list_first_entry),
 	KUNIT_CASE(list_test_list_last_entry),
-- 
2.39.5 (Apple Git-154)

