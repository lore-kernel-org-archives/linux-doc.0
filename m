Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043361;
	b=IRQP7UnkQV6iH8n+1n8WgtCPMgQDIVOswjYq1VRE2F2ZBsnmGFu1rVLdq9t54ZoqZN4y
	 oF4J7R1EyHBqYoXYx2SCyl20/ic/oivSMa87CzRPmV3fQ5y1BYT4Ra3+C0ivdtC+XAYUh
	 7je6ldACFG92ev1K6QUjDxXdU5czmANGgF/agytyYfjDj7bOSIWPDeSm1dWp/o791CvdN
	 pHHcRMlTfYyvrApGWeHxPgAL9YjCT6Xu3KZ5FWg40gkybeZN2pCjq6Cz8g/O1u1fISvhx
	 23Hi9hK+ZJpDWRxjO2oskOt2FceLEx88Y32BAN3S5mVwXTK1V6dr2UQAAUMiVg+hQqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043361;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=5VpZmLsY0AR9D5+9nolz44ebXrVtzXazwol1LfNDNM0=;
	b=3sL3AtopLMl7qDVQI+aZ/WB+unKl/Ug8uRFBl8LU/IOr53Z68ZjG+uRRvU41i8fKLFIT
	 X77qAG4mvxVBYnN+Dyo5uOHfwTGaLSukmOltwT8aUwyh5QMEPffovMi49ZbcfwWZbWcYh
	 /+NwcGhYNLLpiTvPoWyWmjdl7cfW0RcS1shyu+xDH001M8ABDs5RPnkRq7bcmOtPVWWlJ
	 8af3kK6w4h83AiweSs3SxH3oQbDpMm9AyqNjhkeieC9s8wdUg1amn3X+oEIR4/gpmzGxe
	 vbr1hKQzp8aqUmjuv2akA+4TyWHKWiWg1KGHeyX61WwN2ub63TQyQCm8COESip+2IYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=U7GxRsD3;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 898BD606A33C
	for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 12:56:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 898BD606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=U7GxRsD3
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb606491faso54454395e9.3
        for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 04:56:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796043359; x=1796648159; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5VpZmLsY0AR9D5+9nolz44ebXrVtzXazwol1LfNDNM0=;
        b=U7GxRsD37Y4q87nzeoiHcfPpbFDoP4YLn62d4w9xGDX5d4gJc9Jc+MqquJPoRgBw/h
         CrUKUM1StONv99ObtVFqeXjKQBW2N0mjxhWicd9y4FE77/C/1SCylP+cDCKcHDBRLZjO
         oUfg3PgIc7ohR/ONHszfrThPk2QaGUzad5P4ThsmTUA0blfzSCX/19hq6HBE1v2WAE+u
         +mJbKC124cAv84ChggNTlAxYSadBXkQtkyVk+tNAzrunoRMuBPiGhgQjsK+RudmjjWrY
         7ti7PXs/UseEMTuLG13VtWYX5ZKsf97Ehub0J2d4wmvSxtLb+s8aPIJ37Fdi1AriYa1b
         19NA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043359; x=1796648159;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5VpZmLsY0AR9D5+9nolz44ebXrVtzXazwol1LfNDNM0=;
        b=tP3LRgVyczK4xtlVwTssfjjCPJWF5Q/lu/yZpxWmQWVhxsm6by6meha33csiz3jaxy
         xCi1TQCA3Yz0ySvolgXnV+L3SSo+ys+Y4J0fsGWycwPs3mw1Z5N0wBTvfx33hOHtPxEj
         mlKlmNf7oGO9j8ebYwuX4G5sC+uGNgoewVMZYCGJ/d5tygFTrPOPwssVsfZr38Kgey2A
         USKGfQA6BZtsdzve7Klua/eAOT4kPCydG/VISh/db/awgSpX7aIAXbKK9LHcVgCKP0jY
         p7d3AXsFa6Rcybd1bxCc+kivaQcJhM4Y6kaY/M3oPB5KdXNzO/9sZ0chhVVER1bE2nmK
         uRXQ==
X-Forwarded-Encrypted: i=1; AL+hErG3uH5zLVuWbHRiJsEzbaQAJJXoIAK6u9IGuZ7kV+WgFNhlF1oXadosyYnSmg/JoQ74PD++Fc/jTKI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/ihspGxcPnrcga6a5RWFAuWexBJXGzBk/VuKXBBA0h1Y8uvm9N
	qpyU7a40xGrDgEoVo3ZGXLHlPKSB7foiEOS0giD1TL2njq5HFsO77iAlgDfC+sKmypA=
X-Gm-Gg: AZFdTZedYVzmQDhiyYK4jDNhOqIdZmR9Z4/iH8QBAEJvU4lnG17Poq/gLj8kC/VF/A3
	A0MdCJUE7cx2MnO059yRi8A3V1SLs+2uFL2lTsistIBW+J9/myoz3zJNjaiX/D5pYbj8xIN4IBa
	9+aCYJpEWfGLPbDp4WyYZt8q/nc6be6tEnQqjPxi675dK+XGK4AVjIAoTq1Tn9IVRVaWcLYBpZ7
	tKgzzU2xeF6dE1u6M5OtSpniITfmkxPRWJJAY24hr1AO2VlnAbLJt8fM0bvvJFMfPONlPM60Kmv
	IKo1R439rrENdzBftdRMLAH7o74WojffLD9kj0Zu9lps01Ar93jhHJb8AFs2hFLc4fAkW/apVg8
	oLtJsSAmwEqjG2V98M9AE2oEr+EpNLcbnr1ME47f6+krpNufvEcDFnrAJ71LV6U8tVVHWDQ5mma
	T+3MPxlE2eQUG84sRSQXbbBI84ImPeIcM3HkY/r4oEZfanGx53KCYwQX452obu4ihzI/EzJQrSw
	oTcBveakzJ6Z2l3QmeXICPkFKCH61/yHvSGzI8dzK/8lD1kstUpmbUo9ZGll/qPcCJF9864f6er
	B+nFF+4KxcXBGO7+/v6tJcuoG9SJtbuU
X-Received: by 2002:a05:600c:5246:b0:4bb:6de4:2f7c with SMTP id 5b1f17b1804b1-4bb8881c5bdmr681726105e9.20.1796043358993;
        Mon, 30 Nov 2026 04:55:58 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b8429sm1458014745e9.14.2026.11.30.04.55.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:55:58 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 30 Nov 2026 12:55:13 +0000
Subject: [PATCH v5 01/19] perf cs-etm: Fix nVHE per-thread decoding
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-james-cs-unformatted-per-thread-fix-v5-1-f1bcc4d18c9b@linaro.org>
References: <20261130-james-cs-unformatted-per-thread-fix-v5-0-f1bcc4d18c9b@linaro.org>
In-Reply-To: <20261130-james-cs-unformatted-per-thread-fix-v5-0-f1bcc4d18c9b@linaro.org>
To: Leo Yan <leo.yan@linux.dev>, Adrian Hunter <adrian.hunter@intel.com>
Cc: Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Mike Leach <mike.leach@arm.com>, Leo Yan <leo.yan@arm.com>, 
 Will Deacon <will@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
 Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Suyash Mahar <smahar@meta.com>, Amir Ayupov <aaupov@fb.com>, 
 linux-arm-kernel@lists.infradead.org, coresight@lists.linaro.org, 
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Arnaldo Carvalho de Melo <acme@redhat.com>, linux-doc@vger.kernel.org, 
 James Clark <james.clark@linaro.org>, John Garry <john.garry@linux.dev>
X-Mailer: b4 0.16.0

pid_fmt is unset in per-thread mode because we don't need PIDs, so we
can't use it as a hint to determine which EL the host is running at.
That results in falling though to the next part where EL1 is treated as
guest, which is wrong for nVHE.

Fix it by only returning a guest machine when run from perf kvm where a
guest image would be provided, which matches existing behavior in other
parts of Perf. The exception is when pid_fmt shows that the host is
running at EL2 (VHE). Then EL1 is always a guest, so keep using the guest
machine rather than decoding guest trace with the host kernel maps.

Reviewed-by: Leo Yan <leo.yan@arm.com>
Tested-by: Leo Yan <leo.yan@arm.com>
Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/util/cs-etm.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/tools/perf/util/cs-etm.c b/tools/perf/util/cs-etm.c
index 303e16a54445..6f981ea53ca2 100644
--- a/tools/perf/util/cs-etm.c
+++ b/tools/perf/util/cs-etm.c
@@ -1102,6 +1102,20 @@ static struct machine *cs_etm__get_machine(struct cs_etm_queue *etmq,
 	if (pid_fmt == CS_ETM_PIDFMT_CTXTID)
 		return &etmq->etm->session->machines.host;
 
+	/*
+	 * If guest processing hasn't been enabled, also assume everything is
+	 * the host, unless the host is known to be running at EL2 (VHE).
+	 *
+	 * This matches Perf's guest handling in machines__find_for_cpumode()
+	 * etc where guest machines are only created and used when perf_guest is
+	 * set. This also guards against accidentally using guest machines when
+	 * pid_fmt can't be used as a hint (per-thread mode). With VHE, EL1 is
+	 * always a guest so keep using the guest machine to avoid decoding guest
+	 * trace with the host kernel maps.
+	 */
+	if (!perf_guest && pid_fmt != CS_ETM_PIDFMT_CTXTID2)
+		return &etmq->etm->session->machines.host;
+
 	/*
 	 * Not perfect, but otherwise assume anything in EL1 is the default
 	 * guest, and everything else is the host. Distinguishing between guest

-- 
2.43.0

