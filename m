Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796005841;
	b=B4M8kCdwGH9LzrGckBdnupgaNXc3YCem9tEUykI5KwL+hiYqPHHJ2Rel5IhYhQzqVXkZ
	 ASjxKc9zVKtW3B5XQFS6kdfBsrDpzq5TfcuaTg+RgHiOvijJG2n+AQPeM/i1ib7gqRlX/
	 BFWBuLxof3zxVrkIo/y6bixJVN6G7NrIbxgyNJWFdx7Ie23UzLqb6Ow6K2sBx1juBxV6o
	 Rg0qBgO0z3Ex2MvRuy6tBoijsu5HZAY9xfExhgEwDQme40ZdcExmFCT6Y/1EFFYa+Fzfm
	 DRraB1k4lh1ATbb47o2h3pLLMI4yuzvKaLjQZcMzUzBiy9zN+bys38aVdw40XKx6k/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796005841;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VpU3VLMLWNv6zNMkFqzgjaAQqglVT2LJ7RyGNlycw0g=;
	b=wsltQm4w9ea+SPhFzG5G6uJ8KY4bVuKgUYrsQBjwy/SLj1lMBmcTr6uUx+aQEa316In1
	 R+RV4rYCpx4EVbIwj0A9KPLGZcDudWa4xoGT6NysQtO/czJEECcTWUrqBIa+VzB60QxI3
	 NHE/5If6+R/NtBomhalPsU/e0JuMnMKfQ/Fga6Q40rvrTEzcfAPLSLKhn/Dt6H0f/VT4r
	 fPQXaYF37dkteXQWTkY+FoYKx/ogkEheENi2QNGq31oSS9h87ezRyCr/zPMvx8Zcmt5tV
	 y0CcmnnBJtZs1+w4cduXVYCrURfe5mmOOJDxN5KCAj/+aYbsmBGDMif6vLY/wt1JjYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b="HH/lmm6N";
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15964606A31C
	for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 02:30:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15964606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=HH/lmm6N
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-cde827b7b95so3333238a12.0
        for <linux-doc@vger.kernel.org>; Sun, 29 Nov 2026 18:30:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796005840; x=1796610640; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VpU3VLMLWNv6zNMkFqzgjaAQqglVT2LJ7RyGNlycw0g=;
        b=HH/lmm6NJGw22AB0fLJGMVgGBe81CvPbYrfk5UDqjGAXWYFeAGn35Be2V+xc2hz13U
         yXKDg70vMDikhYAwopeE3hSNoL7TSAK7jOApXXvNdQKhh9fI9D2RdN94GH7UeJTNFPFZ
         6iD3DRjsg0hZ+szHzi6wPAyHT5KW147M293Kb3z9RMQxZQFuMJ4c/FU2FiBlXLJYLCQt
         sDLM8z+hwY3XmLh6VkIaQ7kdXBKfkyXrnBVyV4kpRVnuTE3F6UGiBzM962sFYOlasczY
         KO2RR9qduZzON3Vj/B7UsclrNiEJ72uWsfco3nXqP8yEMP2pQKQYIPsS52hTtKhX04DZ
         LLeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796005840; x=1796610640;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VpU3VLMLWNv6zNMkFqzgjaAQqglVT2LJ7RyGNlycw0g=;
        b=FyoO9I/8pIq7hX8yIPlM+ZLHm4yo62O9V1OBxIaHC+w8UIawp9WzhKAl9Wt0k+gWMl
         BDwI6EOzzmkpSsScw8vc8t9+xe92kZzHShB7pBBBgNqucv32PQRQE0rmQhTus9OcLXSi
         UgxtLrN0DLvuz+WhW/AP/l5gqBjcrthcyFLC1DOPEBtEa728DfuqLu0yIPBNYQ8wtUr7
         xhDaV2ZA8QTdLYET44MJ7m7Dbz77E9OkA0zWRXJsgYE6CxsiIW0h7y+2/7DYhSCbcQRx
         1TI50+mQmFLID2U/02cIvFBrLKLnxiTyKwBl2JO//oubenot7PeHWaPEQmA2c5AL85xB
         mQQg==
X-Forwarded-Encrypted: i=1; AL+hErGI38PmZxDy7kHnkAXtU+B7fthZdXvGwMfhKg/nWJlWVe6wT40B5kVmz2NIGLfa2PmVZ31u0KsM9h0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Cv2VGsSFtCnwYe5z55rUbeqlScwrMR+wh8DfLDaojCvOxnkhv
	NOWJdM3QoHjKoG7rMmNpuImE8WF2SsnMEOejYA0Gszr9ztf+tLWK4an1142epSkZIzw=
X-Gm-Gg: AZFdTZcQAIzjzk5ESRx7I555Ly6VfSQpcPkpHcCHKjR+OhSlV/NB0UJEldDOVrl9RCw
	g59ZYmq8MbivLbWdFTMk1CX6Jy2vkDbfJ3If0t+pSi41eaKpcMCc2+Y5jY8Va54lMrjIA7wQOLQ
	ZMbTHPffm9srwvu1hxeZ8a5w+kjKI6RFv4p8bJLKtY/7U8IwrrcEJMueO+1s2kIbdQVtsuROPRO
	WEayngYMzle0nqB0lg0G1HoacNYTwfnyKE0Z62Zg0rXGu7HyVR0n9y6TEKkjmWlxXu0Nu/CAbag
	/tht1E5/k3Gc6ULuk7Fez7Ql0z9/Zqf4C27g2a9mDVW8zGg78HOKvLaT0RSEqJVTXWYNNHy6x4b
	KLV1fUKcJiZqgK5wkod+iPgSDw1XpXo8NgAwaDJVfpLdUG8iewyDWxacSii5DI6ze9obN2gj2O+
	79d4Wn6j9FiecriWq0sj7UmQszDBUYu9P+mnseuOqCWsGbwq3xDGAsWw/Fq2Zj71EEWfLeW7x6t
	/dIMkiAcynNmBfT9W4PE2pXKhNhmyPx8RV+orzusDWgZUDdJ8/3gKp2uZ7xrCGCSk8Bwr5bmsjZ
	1qI1lZaG01xEKq26tYSDQb/5k3rarOPPnYn0a1d7+1hZTuGe+cQvf0cPBLp4YlWgafEw
X-Received: by 2002:a17:90b:2701:b0:3b4:184c:c20e with SMTP id 98e67ed59e1d1-3b41c7b6809mr28557514a91.4.1796005840346;
        Sun, 29 Nov 2026 18:30:40 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.228])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b495035339sm37055744a91.0.2026.11.29.18.30.32
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 18:30:40 -0800 (PST)
From: Yunhui Cui <cuiyunhui@bytedance.com>
To: tony.luck@intel.com,
	reinette.chatre@intel.com,
	ben.horgan@arm.com,
	Dave.Martin@arm.com,
	james.morse@arm.com,
	babu.moger@amd.com,
	fustini@kernel.org,
	tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	hpa@zytor.com,
	fenghuay@nvidia.com,
	shuah@kernel.org,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	x86@kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	linux-kselftest@vger.kernel.org,
	kunit-dev@googlegroups.com,
	linux-doc@vger.kernel.org
Cc: Yunhui Cui <cuiyunhui@bytedance.com>
Subject: [RFC PATCH 04/13] arm_mpam: Record PARTID narrowing capacity per MSC
Date: Mon, 30 Nov 2026 10:29:20 +0800
Message-Id: <20261130022929.71748-5-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261130022929.71748-1-cuiyunhui@bytedance.com>
References: <20261130022929.71748-1-cuiyunhui@bytedance.com>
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

PARTID_NRW_IDR reports the number of internal PARTIDs provided by an MSC
and is not selected by RIS, so every RIS in an MSC sees the same
capacity. Record the internal PARTID count when the first usable
narrowing RIS is probed and use it for the existing request PARTID limit
instead of reading the same register for each RIS. No functional change
is intended.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 drivers/resctrl/mpam_devices.c  | 25 +++++++++++--------------
 drivers/resctrl/mpam_internal.h |  1 +
 2 files changed, 12 insertions(+), 14 deletions(-)

diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
index 27abf60f4d675..e2791d5368765 100644
--- a/drivers/resctrl/mpam_devices.c
+++ b/drivers/resctrl/mpam_devices.c
@@ -1131,25 +1131,22 @@ static int mpam_ris_hw_probe(struct mpam_msc_ris *ris)
 		}
 	}
 
-	/*
-	 * RIS with PARTID narrowing don't have enough storage for one
-	 * configuration per PARTID. If these are in a class we could use,
-	 * reduce the supported partid_max to match the number of intpartid.
-	 * If the class is unknown, just ignore it.
-	 */
+	/* Cache the MSC-wide limit without probing unused resource classes. */
 	if (FIELD_GET(MPAMF_IDR_HAS_PARTID_NRW, ris->idr) &&
 	    class->type != MPAM_CLASS_UNKNOWN) {
-		u16 partid_max;
 		u32 nrwidr;
 
-		err = mpam_read_partsel_reg(msc, PARTID_NRW_IDR, &nrwidr);
-		if (err)
-			return err;
-
-		partid_max = FIELD_GET(MPAMF_PARTID_NRW_IDR_INTPARTID_MAX, nrwidr);
-
+		if (!msc->nr_intpartids) {
+			err = mpam_read_partsel_reg(msc, PARTID_NRW_IDR, &nrwidr);
+			if (err)
+				return err;
+			msc->nr_intpartids =
+				FIELD_GET(MPAMF_PARTID_NRW_IDR_INTPARTID_MAX,
+					  nrwidr) + 1;
+		}
 		mpam_set_feature(mpam_feat_partid_nrw, props);
-		msc->partid_max = min(msc->partid_max, partid_max);
+		msc->partid_max = min_t(u32, msc->partid_max,
+					msc->nr_intpartids - 1);
 	}
 
 	return 0;
diff --git a/drivers/resctrl/mpam_internal.h b/drivers/resctrl/mpam_internal.h
index 1f86cc158100b..90430bd208ee8 100644
--- a/drivers/resctrl/mpam_internal.h
+++ b/drivers/resctrl/mpam_internal.h
@@ -94,6 +94,7 @@ struct mpam_msc {
 	struct mutex		probe_lock;
 	bool			probed;
 	u16			partid_max;
+	u32			nr_intpartids;
 	u8			pmg_max;
 	unsigned long		ris_idxs;
 	u32			ris_max;
-- 
2.39.2 (Apple Git-143)

