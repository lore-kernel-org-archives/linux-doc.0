Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795890466;
	b=psc7v667/9q1I4s70Wk6arc6uXYsnEcV4ym2tTQVZQQywodPPlRm8MliI9WSB2hgup3W
	 uy9z+iu1S6Ro+Z1G812/q3Fst8t2kq66qf5HOVTNSmiy8Uv1XBRuQTK8ZhjuuhNPsCTA2
	 q4IV469gPavCQKz0TBxm42LFCJ7ONnIXe4Qp1Ar0NPlfCbGT8admN/RsIokbffRFN19El
	 Jw2Q50xdfz+MYGehSuCW0DX5kCOQYQXVQL9hi9TR4jkfbyXs+HbCzUphOvVw8exRquIA5
	 FlgjXfccxlGSAZ7h7dQLukBOpA9/aZu4CtryJqyFcUCx9bzDN2pIekArc1fdycCqHUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795890466;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=ji8YvKUnqc3QlN3IMEkRMM13/1cufKSw6J6/E2JLJ8g=;
	b=JWjB3r2b1EJl7SHRkmbYVCBwmcvpTmYLBajdC9YGOkz+O4ebE/MV0RgBQQy/+vfvuWRs
	 7XOl5/6CvD82vj3Mmr2rOoBHT+mAnpJPPRylVxSwHLjxwyvx5pP+2pJz2reuPJOmPqEOw
	 hju7II7eTT2tKxvCnyJ5S3mehmPuxuDQUvWMMLQxea3rzNajOgVkyL+KoI+KAFB4yBqMS
	 cj098vTB9ensLiB4RecVvrEsXR6xzQjQz0eJT8P2g5zo9JQpg88m3dr7rO7MxD9hdArcU
	 6fTtmNy/nGD+JjgF5dKTU4wiL9/D35VBi3i1kPkSEy/h8+mmJlJmcoMeLziQP0XKVoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=p59gn6sn;
	arc=none smtp.remote-ip=209.85.128.169
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19568606A683
	for <linux-doc@vger.kernel.org>; Sat, 28 Nov 2026 18:27:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19568606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=p59gn6sn
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b51389f58cso98082077b3.3
        for <linux-doc@vger.kernel.org>; Sat, 28 Nov 2026 10:27:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1795890465; x=1796495265; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ji8YvKUnqc3QlN3IMEkRMM13/1cufKSw6J6/E2JLJ8g=;
        b=p59gn6snDi4Z+USAirQGRE2djkuu81gHB+S1neXc2ZbGDGV3YZS3wA6wdtQHORvxTH
         Fxf5a02Ejwsem67qW8RClKwLaXfGiJ9Lkb3pdMIYD9U6sADBIPGITtCUyaXV8RU7/uIn
         BGWts8MnCjxhRfuM+vo+jAkzYkaO6uFNZhbHo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795890465; x=1796495265;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ji8YvKUnqc3QlN3IMEkRMM13/1cufKSw6J6/E2JLJ8g=;
        b=rybn2aKLqUo/CVMkqFJeDj/AU4sQTri3QcsEZXKOgBaUV2kYgSRynFtubOHNei6ZMo
         DC/P5eIe04+yTlFNgo5KnwcmKuN5V+Do8Q9GtU+BdJLV+CE9iEDR1+2iqDYSWS35zPOq
         xBrQ2czpzDHXUbBhGO0C8jKaMhIv7cTDF4jG94JwbCC/+37ky+xSgOy239JpMaWMTLsl
         HaR8iyHOIM+Ju9T9oG3iO0VpQNI09PWSPWWWgJdy8+QlLeOI6ab82tjE51Thbzr+cnrV
         9PeiYHxA3XLHm4s9srte2PNn3oF7QwihQlag2h0b0Ru/bmJZAYVCBtXvW9xBNRBwojwO
         MbVg==
X-Forwarded-Encrypted: i=1; AL+hErGZ0oxG8WW3Ajiss910Vfeu8QdJarCmXXI99RNteezi2xt02A9cmYM12NPpumBHuNCSi9drRNZGw0Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z/8ho+caDl4iZAKW0DmZsg70tYIJnm5EfWEZ5QDtHXwYs0WU0KC
	5tCHb9zJVtwb8JwzGnDs+IAE6/58xHtvMtJRFmRsR7/EUcX2C605cokEU/umM+fePrQ=
X-Gm-Gg: AZFdTZc2QGXLsxAnm+IOvB5rsaIP9EnDcpfLk6sUsRqD8BDrS1a9KUj3mpyhRsT3UPA
	fbdBuHVLg5gnhr+Qs2ycr/o6Y6oGMozjJTBi5s5F6oGVwH0nDbQu/YcI7jBaJU5OG3fegU3fKDb
	/xzEwq3+R2DqANrsC1fbkc46rgoB7NiJN36n2+PdfT/A9fg6MRhVi9YesSdPgY6Fas1DAqIk3mR
	7q6NBSNV+5u0c76Iv1uhjx/Ka0FrNPL2jgTC5hO7BuJYmGIXH//0p6YlgxXuIzyFg+4lfmbL8Ny
	PEpVnluFGoNGBFJuCv2eBfzxTzCPPiX+yBymShlg5Y62tzmJKMvaAapgCyPu0vPAmj7N7Xn3BOn
	Q9cn+iAi26tg6SrhGhdRDquuSkcWWrVVqB/IaQ/iVAWdpj+Zvh0d7IKQzwaoXUNvT7ny/tNjOcL
	3KK0W78Pw8g4LT48rN0qrhJaw7wjmi2+Mj8D7hLoQEgtzZOdu4k6o/7hJ4/t8IPkeJbCFYwHRPv
	B8gVTm+FWn6V3VqlgV21AiLO48Fx+wDCahDRA6zRrGZFbWjvPySJfYXz1Br4mF0iqzylNsePqYJ
	GXo5AUcRdXHaTzIulqd2Hj5c109GOC2PZ8+5XRscQ7Ywt4vCsqLKD7ld9i/hcMHSIbKYZFPjA+X
	uPK5mtnQmopufB+YjCa8ty24kYc5yBABtb41rVDNbVG7yBcwonK68blo/TgZx39YCyQqBFoXdaK
	e5Uoo9+NlUJozm1C4U8QqDs5jmr0p9Y+cb0vCFpJbZg0hcGx5bPdB73YGsMMtf1cLmce7mK9MC0
	La1F2OyK+j0hhp540WJZO8=
X-Received: by 2002:a05:690c:f05:b0:8b4:ddd4:d554 with SMTP id 00721157ae682-8b5204c5124mr96724677b3.65.1795890465281;
        Sat, 28 Nov 2026 10:27:45 -0800 (PST)
Received: from [172.20.0.3] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67e6aeb61d7sm2519488d50.3.2026.11.28.10.27.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 10:27:44 -0800 (PST)
Date: Sat, 28 Nov 2026 10:27:42 -0800
Message-ID: <3a8fbe6a8642b038635df1975ec4b77094049d64.1795857773.git.chris@chrisdown.name>
In-Reply-To: <cover.1795857773.git.chris@chrisdown.name>
References: <cover.1795857773.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 6/7] liveupdate: Expose the sequence number for consecutive
 live updates
To: Pasha Tatashin <pasha.tatashin@soleen.com>,
    Mike Rapoport <rppt@kernel.org>,
    Pratyush Yadav <pratyush@kernel.org>
Cc: Alexander Graf <graf@amazon.com>,
    Baoquan He <baoquan.he@linux.dev>,
    Jonathan Corbet <corbet@lwn.net>,
    Shuah Khan <skhan@linuxfoundation.org>,
    kexec@lists.infradead.org,
    linux-mm@kvack.org,
    linux-kernel@vger.kernel.org,
    linux-doc@vger.kernel.org,
    linux-kselftest@vger.kernel.org,
    kernel-team@meta.com,
    Breno Leitao <leitao@debian.org>,
    sashiko-bot@kernel.org
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Export LUO's live update sequence number, so that fleet monitoring can
compare hosts on their first live update with hosts that have been
through several.

We want this because some bugs, like memory corruption, may only show up
after several live updates in a row.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 Documentation/ABI/testing/sysfs-class-misc-liveupdate | 9 +++++++++
 Documentation/userspace-api/liveupdate.rst            | 1 +
 kernel/liveupdate/luo_core.c                          | 8 ++++++++
 3 files changed, 18 insertions(+)

diff --git a/Documentation/ABI/testing/sysfs-class-misc-liveupdate b/Documentation/ABI/testing/sysfs-class-misc-liveupdate
index 8c3814ee3d37..023961a42b29 100644
--- a/Documentation/ABI/testing/sysfs-class-misc-liveupdate
+++ b/Documentation/ABI/testing/sysfs-class-misc-liveupdate
@@ -24,6 +24,15 @@ Description:	read only
 		the underlying KHO handover.
 Users:		system monitoring
 
+What:		/sys/class/misc/liveupdate/incoming/liveupdate_num
+Date:		Nov 2026
+Contact:	kexec@lists.infradead.org
+Description:	read only
+		LUO sequence number passed by the previous kernel. Reads 0
+		if no LUO state was handed over, 1 after the first live
+		update in a sequence, and increments with each update.
+Users:		system monitoring
+
 What:		/sys/class/misc/liveupdate/incoming/sessions
 What:		/sys/class/misc/liveupdate/incoming/files
 Date:		Nov 2026
diff --git a/Documentation/userspace-api/liveupdate.rst b/Documentation/userspace-api/liveupdate.rst
index 39bbb91d0dd4..61c246371200 100644
--- a/Documentation/userspace-api/liveupdate.rst
+++ b/Documentation/userspace-api/liveupdate.rst
@@ -50,6 +50,7 @@ Monitoring
 
 Read ``/sys/class/misc/liveupdate/incoming/`` to monitor incoming
 sessions and file retrievals without opening ``/dev/liveupdate``.
+``liveupdate_num`` gives the LUO sequence number for the current boot.
 See Documentation/ABI/testing/sysfs-class-misc-liveupdate for the sysfs ABI.
 
 See Also
diff --git a/kernel/liveupdate/luo_core.c b/kernel/liveupdate/luo_core.c
index ba174e9aae03..3ca7b3875247 100644
--- a/kernel/liveupdate/luo_core.c
+++ b/kernel/liveupdate/luo_core.c
@@ -441,6 +441,13 @@ static ssize_t state_show(struct device *dev, struct device_attribute *attr,
 }
 static DEVICE_ATTR_RO(state);
 
+static ssize_t liveupdate_num_show(struct device *dev,
+				   struct device_attribute *attr, char *buf)
+{
+	return sysfs_emit(buf, "%llu\n", luo_global.liveupdate_num);
+}
+static DEVICE_ATTR_RO(liveupdate_num);
+
 #define LUO_INCOMING_ATTR_RO(_name)					\
 static ssize_t _name##_show(struct device *dev,				\
 			    struct device_attribute *attr, char *buf)	\
@@ -458,6 +465,7 @@ LUO_INCOMING_ATTR_RO(files_dropped);
 
 static struct attribute *luo_incoming_attrs[] = {
 	&dev_attr_state.attr,
+	&dev_attr_liveupdate_num.attr,
 	&dev_attr_sessions.attr,
 	&dev_attr_files.attr,
 	&dev_attr_files_retrieved.attr,
-- 
2.56.1

