Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796078434;
	b=vleHGVVY9O0PDemHNf68OsKqBBc0WrQiqzndfh8OU6mwP+/HDytTmF2FUDyZU2a4sZB5
	 6nbMf0Cv9FyvsHhojD9Rp5E5kukR733h4fC7rRK5beTotijiI8Om8dEPP3Y4YwkS9agLO
	 qNWHVTfTiKRwGz4ONvFTZKH78BZCqMUrnhvDJYt0vZslWdluG25f49Vx3d0wxQS/uDwib
	 qAQEzjnLc+K9TQWk9G/NdxUmmGU4g0HrIh6J48/5GVYS8Opewh7LUsw7oOgHyhHZrzFQ0
	 YxtxA6bnXUoO3sr68ifoMv3M4QxuOM91PyTRARx4AizedyUXoXV2glpl4IVuT0gYiWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796078434;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8G8smYH4Y7LoV2oBlziDvIdwLCw9WLSumuJ1Bp8fppI=;
	b=5VKvc1sHa8Ju8YFg0azVJIB/Iezwl6dx6df+6F102gqo+/zYPY734HHyguMOV07+BGUk
	 doVJLvD419xEOgB/YSI3HFznhhQB96eaIZbyvhXh97JqNjLVr+0sY3CwmZqOfU5LCwiji
	 GAWhe4keU6z11K12bfj9MYR8UKzCAsw312myfPhvdnX6HINbxzZFjIOm2t2c2UP01Vett
	 HOah9L21wWU/8Rxw0coiFrwC0Zpdk20QuoTtyAKiNunDhEzs2g7/WpCmEchxbbEO7nK93
	 T5cs04F8cxDvqhyKYMpM04jn8sVbO55M5pL2d4XvbM0UmyrRCoHAyfijHtRVaOJ6axA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mgMg8bDm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R2uanBxV;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3844C606A325
	for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 22:40:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3844C606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mgMg8bDm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R2uanBxV
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUKQDPE486536
	for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 22:40:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=8G8smYH4Y7L
	oV2oBlziDvIdwLCw9WLSumuJ1Bp8fppI=; b=mgMg8bDmSvS9h/75+ry0r3hwfXG
	g77l1lRGD4LuSqVx6p4roR1Q29MDswrd/9eqdTgREvvdx0/5ZXgpT9ev9ZsN+t3I
	5xFqfsfu0vA+ajVUltLfaDBGTkwRlcuev5BigGhWswIuTZ5Od8cdI4mTloOJQk04
	OQa2LxI17hf1iE3+uLsfy369xlaUHPXSir+u9c3Dr+UeEaTviJG0BI6uzRRr5ioQ
	qlvcW7FlP85E7iteCV9KRyI9OhaH6YXOEpjmlg811lo9O2QniFURUHnFk0IuHxyh
	1DG63cq9I/td4OC5UGfwdz0adqqurWZ+LbAYxblppkZuggh37lzPYZvt92w==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j97xyjqak-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 22:40:33 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-949b0d322fbso1485055785a.3
        for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 14:40:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796078432; x=1796683232; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8G8smYH4Y7LoV2oBlziDvIdwLCw9WLSumuJ1Bp8fppI=;
        b=R2uanBxVTvBG/NsyaRmdMYuBXs/8T2PPm61g/Dj0UwyDXNeKNE6HLjrjicCfaJ9awV
         L0hOZc3Q8tBrfqyOZBkv/u1+qDOxHHPWfpcthTo5rDdEtdJu/OZvcIjUDuEV8Ay6ndhW
         o873s7um2msO3nwvVltPp1O8jLmIe9GOeHL1oatGvtkpnTcSUWOGuje1/Egp2UiYcOAx
         mf9qtJsgaew2/KH9OElqdQCzfcXaRXAFhsROEXHYEPsCMYk9GpftBJNJcfMWDz8OmyCd
         HgboamgoqXci3PULvgIwyKeCdc0pFfF2i2kwhvjgnfjKl3+MwRWOGHuZXQDuAl2hb+qJ
         ho+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796078432; x=1796683232;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8G8smYH4Y7LoV2oBlziDvIdwLCw9WLSumuJ1Bp8fppI=;
        b=RjXVuwRNSA1sc0LtdloHxGutLUDk97wSNAfT93//dM/+xfjGxcOMUnbQE0nzCLqqme
         qPyPIv8ZHUbflL/+P13pqqXHJhSxUfvccJ9Vm5DtSP2tekrba+7R29akItT9L+aI0CSm
         29e4o0Q9IVofcM4rAQVkxQEHWE4tR9+zI1FwwOFrkMDb5r1+EvnUz/rhDtsH0VHm7+Ty
         EVE2MrCKmK3/g2bykiGnOKP2NUdqTzzu+f1rwXnPe0WbkJ9csWsps2phlw0u6YscYSdI
         G9d6VZX4xIBr9aM/rN9spsic47sRVohpKtZFqxGSmYsvjpjMcUb/zQTpP/9Jb5OeHH4g
         K81A==
X-Forwarded-Encrypted: i=1; AL+hErGs/5LIFjIkGrp5k1cqh7w0f2JM+yqHWgy4I3vA+3g29iq0wm95tAtHZQwAsnwBfdzR5ewzbzlE970=@vger.kernel.org
X-Gm-Message-State: APuU4Z+v7/nYoJLEq2tXqDex+aBsFbA4A3AGmAqz8uZMqjxgR47YfXdE
	tlWD8WjRSOCCCewU3LWY4JYGj6jaRH71YtmW+rMBRnBB2focxCqRGTu0wT2l3vXR5kO8piO2pSD
	qw5/xv1fiFCGkLBpvo2D/z+c1QwQqUORxWbbRLTwn9wxeR425cDIuST7ioAxnfTs=
X-Gm-Gg: AZFdTZc5twMwioks6S4qnpUjKdGObQ6HEJCInnb6ZSltUN2umjscosr+bLcvf9BEUIe
	DLFbAf9FGveMfsJWg/beYhBDLTtRZ9XBVA+dK21J4z73LzL/h0V2NVmQTQc9YGSvsbIzhLnM0dt
	OQJpivd06sRUW1T/ZO08E6jMx1ORnLyGGfWv6U9gGa5yR7PXA8vRxTzkPgX8cI+fD0GvuvdymHJ
	+dYiMdVBr2RbCETmXz6RYHQmv+pIkPo4s03SKqDcRZ6yI9DMCD8JyYdCqAXnl1HvG34XEdKPupT
	QbdBpTU/PZBLwy9zWQ58/35ERMgyRlZWRNNLgZcrbBlWYNgqA/O7p7ny7rIoHn0gmLu8cNDxvI+
	gMPdj2xASLxYfC1RMbyuWxeD/LOFnqMHA3rK0/ZNe3/Y7iLu85DmybpqHNijovqgq
X-Received: by 2002:a05:620a:2a0f:b0:93f:2aa8:c550 with SMTP id af79cd13be357-949ba95df8cmr6336865885a.26.1796078431799;
        Mon, 30 Nov 2026 14:40:31 -0800 (PST)
X-Received: by 2002:a05:620a:2a0f:b0:93f:2aa8:c550 with SMTP id af79cd13be357-949ba95df8cmr6336858685a.26.1796078431050;
        Mon, 30 Nov 2026 14:40:31 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb42absm66697503f8f.1.2026.11.30.14.40.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 14:40:30 -0800 (PST)
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Bard Liao <yung-chuan.liao@linux.intel.com>
Cc: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Sanyog Kale <sanyog.r.kale@intel.com>, Mark Brown <broonie@kernel.org>,
        Jonathan Corbet <corbet@lwn.net>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        alsa-devel@alsa-project.org, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: [PATCH] soundwire: stream: add multi-direction stream lifecycle API
Date: Mon, 30 Nov 2026 22:40:17 +0000
Message-ID: <20261130224018.20359-2-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130224018.20359-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261130224018.20359-1-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA5MSBTYWx0ZWRfX7o6VR62i/VJ0
 ctARsqtm9/trg1e72m6iNimp+iu3GK3kM5xSsKHxYRXUwjpuyHmoHlK58geyiSS1s7cgSYrpJ8k
 wZZlGkssgMgf3MiUN2lfaGE7aldHAJfUFP6okhk4spJVBE2JAf7Ot9ZjKsKuqlUtLRkmc92vfuL
 2+8WZCbWjwod2qsa20SiwkYtWMgtdD8tjJk3JRPIzZhv7vfzzzM1j6Z/yF6eZnxVjl1UQSQ1Pk3
 cp2pDQu6XOyusAIDNp24mOEeyYKtn2wt8KmUC965SSy0cuarf3Um1nufdNjUnXRDH4PpoSlldiE
 BhKFnfg5+wNHufaGnnIH145/AerOtCUGiMyW97KIvhvMpCP1DmSPDYZCGzoSjzvCfLAgGhkIv0i
 KY9Mia2gy5/KysXg8yy2IWv3Drv/JcnEgbaN/57FkE3NPfxzTQeLstxbuCgji3CZoYh/EZGcNEI
 Px3eub3yKE74DAU3S/w==
X-Proofpoint-ORIG-GUID: 8Fj2hxMDJ1UuIWvE1K71NlMrp-CZoCM_
X-Authority-Analysis: v=2.4 cv=PscG/AM3 c=1 sm=1 tr=0 ts=6b0dfb61 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=b_-vVuZpxMNaxh346j0A:9 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA5MSBTYWx0ZWRfX93mTIpjlkDrF
 LKcDvDmVtENA/hiYIXYfYwtuPif/QjtvFKvZ0in5M3sRMIHAAdelH6JZ+6V5uy6ZLVBVC4DeVZQ
 /NR3me459GsOq2XcQ+zOzNSCmkchga0=
X-Proofpoint-GUID: 8Fj2hxMDJ1UuIWvE1K71NlMrp-CZoCM_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 impostorscore=0 adultscore=0
 clxscore=1015 spamscore=0 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300091

Add sdw_multi_direction_stream, a lightweight group that aggregates one
or more sdw_stream_runtimes that share a lifecycle on the bus.  New
entry points:

  sdw_multi_direction_stream_alloc / _release / _add
  sdw_prepare_multi_direction_stream
  sdw_enable_multi_direction_stream
  sdw_disable_multi_direction_stream
  sdw_deprepare_multi_direction_stream

A multi-direction stream group with a single constituent behaves
exactly like the direct sdw_prepare_stream() path, so callers can use
this API unconditionally without having to branch on how many
directions a dai_link uses.

Groups with more than one constituent currently iterate the per-stream
primitives with all-or-nothing rollback on prepare/enable errors.
This already gives callers a uniform API and well-defined failure
semantics but still triggers one bank switch per constituent stream.

The follow-up step is to split _sdw_prepare_stream() and
_sdw_enable_stream() into "params" and "commit" halves so the group
can program every constituent stream's bus parameters first and then
trigger a single do_bank_switch() across them.  That is left out of
this change to keep the diff reviewable and because it touches the
SoundWire core state machine; it can land on top without changing
the public API introduced here.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 Documentation/driver-api/soundwire/stream.rst |  43 ++++
 drivers/soundwire/stream.c                    | 184 ++++++++++++++++++
 include/linux/soundwire/sdw.h                 |  37 ++++
 3 files changed, 264 insertions(+)

diff --git a/Documentation/driver-api/soundwire/stream.rst b/Documentation/driver-api/soundwire/stream.rst
index 58b05f2d0b0e..c8f593f2ee4f 100644
--- a/Documentation/driver-api/soundwire/stream.rst
+++ b/Documentation/driver-api/soundwire/stream.rst
@@ -518,6 +518,49 @@ typically called during a dailink .shutdown() callback, which clears
 the stream pointer for all DAIS connected to a stream and releases the
 memory allocated for the stream.
 
+Multi-direction stream lifecycle
+================================
+
+Some dailinks run more than one sdw_stream_runtime that must come up
+and go down together on the bus: for example a WSA playback link whose
+V/I-sense capture ports have to track playback prepare/enable, or any
+multi-direction codec-codec link where the FE opens a single substream
+but the BE drives one runtime per direction.
+
+The SoundWire core exposes a lightweight group, sdw_multi_direction_stream,
+that aggregates one or more sdw_stream_runtimes and lets the caller
+drive the shared lifecycle through a single API:
+
+.. code-block:: c
+
+  struct sdw_multi_direction_stream *sdw_multi_direction_stream_alloc(const char *name);
+  void sdw_multi_direction_stream_release(struct sdw_multi_direction_stream *md);
+  int sdw_multi_direction_stream_add(struct sdw_multi_direction_stream *md,
+                              struct sdw_stream_runtime *stream);
+
+  int sdw_prepare_multi_direction_stream(struct sdw_multi_direction_stream *md);
+  int sdw_enable_multi_direction_stream(struct sdw_multi_direction_stream *md);
+  int sdw_disable_multi_direction_stream(struct sdw_multi_direction_stream *md);
+  int sdw_deprepare_multi_direction_stream(struct sdw_multi_direction_stream *md);
+
+A group with a single constituent is handled by calling the matching
+sdw_prepare_stream() / sdw_enable_stream() / ... directly, so callers
+sdw_prepare_stream() / sdw_enable_stream() / ... directly, so callers
+that may or may not need more than one direction can use this API
+unconditionally without branching on the count.
+
+With more than one constituent the primitives iterate the per-stream
+calls in insertion order, with all-or-nothing rollback on prepare and
+enable errors: on failure at step N the API tears down streams 0..N-1
+in reverse order before returning the error, so the bus is left in the
+same state it was in before the call.
+
+Current limitation: each constituent still triggers its own bank
+switch, so a two-direction group costs two switches on prepare and two
+on enable. The public API is final; a later change can split the
+per-stream primitives into "params" and "commit" halves so the group
+can program every constituent's bus parameters first and then issue a
+single do_bank_switch(), without breaking callers.
+
 Not Supported
 =============
 
diff --git a/drivers/soundwire/stream.c b/drivers/soundwire/stream.c
index eccb279ea662..84d349c6663f 100644
--- a/drivers/soundwire/stream.c
+++ b/drivers/soundwire/stream.c
@@ -1884,6 +1884,208 @@ int sdw_deprepare_stream(struct sdw_stream_runtime *stream)
 }
 EXPORT_SYMBOL(sdw_deprepare_stream);
 
+/*
+ * SoundWire multi-direction
+ *
+ * The multi-direction acts as a lifecycle coordinator across multiple constituent
+ * streams.  Today the lifecycle primitives (prepare/enable/disable/
+ * deprepare) are implemented by iterating sdw_*_stream() on each
+ * constituent stream; this already gives callers a single API surface
+ * and a well-defined atomic rollback on error, but still performs one
+ * bus parameter recompute + bank switch per stream.
+ *
+ * TODO: coalesce the per-stream bus programming + bank switch into one
+ *	 pass across all constituent streams.  This requires splitting
+ *	 _sdw_prepare_stream() / _sdw_enable_stream() into "params" and
+ *	 "commit" halves so that params for every constituent stream can
+ *	 be programmed before a single do_bank_switch() is triggered.
+ *	 Left out of this RFC to keep the diff reviewable.
+ */
+
+/**
+ * sdw_multi_direction_stream_init() - initialise a caller-owned handle
+ * @md: multi-direction handle to initialise
+ * @name: identifier used in diagnostics
+ *
+ * For callers that embed the handle in their own state (e.g. dai_link
+ * drvdata) to avoid allocation on PCM hot paths.  The paired teardown
+ * is a no-op; callers must not invoke sdw_multi_direction_stream_release()
+ * on a handle that was set up with _init().
+ */
+void sdw_multi_direction_stream_init(struct sdw_multi_direction_stream *md,
+				     const char *name)
+{
+	memset(md, 0, sizeof(*md));
+	md->name = name;
+}
+EXPORT_SYMBOL(sdw_multi_direction_stream_init);
+
+/**
+ * sdw_multi_direction_stream_alloc() - allocate a SoundWire multi-direction
+ * @name: identifier used in diagnostics
+ *
+ * Return: a new multi-direction handle, or NULL on failure.
+ */
+struct sdw_multi_direction_stream *sdw_multi_direction_stream_alloc(const char *name)
+{
+	struct sdw_multi_direction_stream *md;
+
+	md = kzalloc(sizeof(*md), GFP_KERNEL);
+	if (!md)
+		return NULL;
+	md->name = name;
+	return md;
+}
+EXPORT_SYMBOL(sdw_multi_direction_stream_alloc);
+
+/**
+ * sdw_multi_direction_stream_release() - release a SoundWire multi-direction
+ * @md: multi-direction handle
+ *
+ * The constituent sdw_stream_runtimes are not freed; the caller still
+ * owns them and must release them with sdw_release_stream().
+ */
+void sdw_multi_direction_stream_release(struct sdw_multi_direction_stream *md)
+{
+	if (!md)
+		return;
+	kfree(md);
+}
+EXPORT_SYMBOL(sdw_multi_direction_stream_release);
+
+/**
+ * sdw_multi_direction_stream_add() - add a stream to a multi-direction
+ * @md: multi-direction handle
+ * @stream: stream to add
+ *
+ * Return: 0 on success, -ENOSPC if the multi-direction is full.
+ */
+int sdw_multi_direction_stream_add(struct sdw_multi_direction_stream *md,
+			 struct sdw_stream_runtime *stream)
+{
+	if (!md || !stream)
+		return -EINVAL;
+	if (md->num_streams >= SDW_MULTI_DIRECTION_STREAM_MAX)
+		return -ENOSPC;
+	md->streams[md->num_streams++] = stream;
+	return 0;
+}
+EXPORT_SYMBOL(sdw_multi_direction_stream_add);
+
+static int multi_direction_rollback_prepare(struct sdw_multi_direction_stream *md, int upto)
+{
+	int i;
+
+	for (i = upto - 1; i >= 0; i--)
+		sdw_deprepare_stream(md->streams[i]);
+	return 0;
+}
+
+static int multi_direction_rollback_enable(struct sdw_multi_direction_stream *md, int upto)
+{
+	int i;
+
+	for (i = upto - 1; i >= 0; i--)
+		sdw_disable_stream(md->streams[i]);
+	return 0;
+}
+
+/**
+ * sdw_prepare_multi_direction_stream() - prepare every constituent stream
+ * @md: multi-direction handle
+ *
+ * On error, any streams that were prepared successfully are rolled back
+ * (deprepared) so the caller always sees an all-or-nothing outcome.
+ */
+int sdw_prepare_multi_direction_stream(struct sdw_multi_direction_stream *md)
+{
+	int ret, i;
+
+	if (!md || !md->num_streams)
+		return -EINVAL;
+
+	for (i = 0; i < md->num_streams; i++) {
+		ret = sdw_prepare_stream(md->streams[i]);
+		if (ret) {
+			multi_direction_rollback_prepare(md, i);
+			return ret;
+		}
+	}
+	return 0;
+}
+EXPORT_SYMBOL(sdw_prepare_multi_direction_stream);
+
+/**
+ * sdw_enable_multi_direction_stream() - enable every constituent stream
+ * @md: multi-direction handle
+ *
+ * On error, any streams that were enabled successfully are rolled back
+ * (disabled) so the caller always sees an all-or-nothing outcome.
+ */
+int sdw_enable_multi_direction_stream(struct sdw_multi_direction_stream *md)
+{
+	int ret, i;
+
+	if (!md || !md->num_streams)
+		return -EINVAL;
+
+	for (i = 0; i < md->num_streams; i++) {
+		ret = sdw_enable_stream(md->streams[i]);
+		if (ret) {
+			multi_direction_rollback_enable(md, i);
+			return ret;
+		}
+	}
+	return 0;
+}
+EXPORT_SYMBOL(sdw_enable_multi_direction_stream);
+
+/**
+ * sdw_disable_multi_direction_stream() - disable every constituent stream
+ * @md: multi-direction handle
+ *
+ * Disables are best-effort; the first error is returned but all streams
+ * are walked so the bus ends up quiesced.
+ */
+int sdw_disable_multi_direction_stream(struct sdw_multi_direction_stream *md)
+{
+	int ret, first_err = 0, i;
+
+	if (!md || !md->num_streams)
+		return -EINVAL;
+
+	for (i = md->num_streams - 1; i >= 0; i--) {
+		ret = sdw_disable_stream(md->streams[i]);
+		if (ret && !first_err)
+			first_err = ret;
+	}
+	return first_err;
+}
+EXPORT_SYMBOL(sdw_disable_multi_direction_stream);
+
+/**
+ * sdw_deprepare_multi_direction_stream() - deprepare every constituent stream
+ * @md: multi-direction handle
+ *
+ * Deprepares are best-effort; the first error is returned but all
+ * streams are walked.
+ */
+int sdw_deprepare_multi_direction_stream(struct sdw_multi_direction_stream *md)
+{
+	int ret, first_err = 0, i;
+
+	if (!md || !md->num_streams)
+		return -EINVAL;
+
+	for (i = md->num_streams - 1; i >= 0; i--) {
+		ret = sdw_deprepare_stream(md->streams[i]);
+		if (ret && !first_err)
+			first_err = ret;
+	}
+	return first_err;
+}
+EXPORT_SYMBOL(sdw_deprepare_multi_direction_stream);
+
+ *  - A playback-only ASoC FE whose BE link carries both the audio stream
+ *    (RX direction on the wire) and a companion V/I-sense capture
+ *    stream (TX direction) that the DSP consumes; the two directions
+ *    share the same clock and must be enabled atomically.
+ *  - Companion-amp device-to-device (D2D) streams that mirror a host
+ *    stream.
+ *  - Any set of streams that need one bank switch rather than N.
+ *
+ * Each stream still lives in its own sdw_stream_runtime; the multi-direction is a
+ * lightweight container that coordinates the lifecycle.
+ */
+#define SDW_MULTI_DIRECTION_STREAM_MAX	4
+
+struct sdw_multi_direction_stream {
+	const char *name;
+	struct sdw_stream_runtime *streams[SDW_MULTI_DIRECTION_STREAM_MAX];
+	unsigned int num_streams;
+};
+
+struct sdw_multi_direction_stream *sdw_multi_direction_stream_alloc(const char *name);
+void sdw_multi_direction_stream_release(struct sdw_multi_direction_stream *md);
+int sdw_multi_direction_stream_add(struct sdw_multi_direction_stream *md,
+			 struct sdw_stream_runtime *stream);
+
+int sdw_prepare_multi_direction_stream(struct sdw_multi_direction_stream *md);
+int sdw_enable_multi_direction_stream(struct sdw_multi_direction_stream *md);
+int sdw_disable_multi_direction_stream(struct sdw_multi_direction_stream *md);
+int sdw_deprepare_multi_direction_stream(struct sdw_multi_direction_stream *md);
+
 int sdw_stream_add_master(struct sdw_bus *bus,
 			  struct sdw_stream_config *stream_config,
 			  const struct sdw_port_config *port_config,

base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
