Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797580016;
	b=39FxY28aV315h5yEMlFY6qWLs4cQCxNvNV/NAD6whgOQD8LXdMyUPyKakJ4tLCgGcl5g
	 HLBTeZbHb2Zy2cB1kZdvoLn+EscE37UPwqJTKStPfG9C83P4rqCW81X+m9/6Lr6Iw9JIU
	 IbWMCialb0EiOoah71JBrBjZG06PzV/rKWPvNUVF/TSVyPjbdJv/hv3bag9trXjXP7bXM
	 I9hmArsC0MWGSlBemu8aSIeXN841INfYCsEHhq56f2+zed6XmZOv46jSmy9nGe7Bl6qlc
	 bRrq/StkhcZTLWwbFFUIqurH0Rv3BBtP7mQL87+Mu2f3eGhUb/v1G9sVHtnVjNDIOFg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797580016;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+WSG9REBRipMPECDuwbsxcgiH/AlR+LcE6pK5XYvHlQ=;
	b=StzZGmu/Ri/3M6TFtZNB2KL5fy2Mut44/plJau8LG2JDVgkWKSCJvAvTcJPWsoJGoN1Y
	 PED7jXP1Uy085lV9J1tZ6vBrseLuvyoUtfB4O4Vubf+e98pV6xZOqQgY0SdRGwPUfzO/F
	 u0Y5vAJ+e4zDr8eJpLnaYJbbNTlB7mukO4QTkSPZw3Ko4zxOM068TKyuHG11JgLgG13zY
	 Fd67o6xbWDusCOKpaOaxz0HLd3Geyq3YWPV+AOsONqrz4cF0lkr6otsrV9wG9u7LavEbb
	 cVydPUPUpgy5wP76Pe9YZefZFgJEZESdERT0fOmCVYXgX/KtUU7mjPBfiuGYzKVEB5Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="ghEIz/bv";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF1F0606A689
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 07:46:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF1F0606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ghEIz/bv
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b5ffcf160dso1450495c88.1
        for <linux-doc@vger.kernel.org>; Thu, 17 Dec 2026 23:46:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797580015; cv=none;
        d=google.com; s=arc-20260327;
        b=mEClFJvMn0mYkWQqic849wPEQRPUs757MKHIWJ3mhgsS1PLx8PR6286ZxvluvMH4Qn
         89A2/13k24PQTBb9TzhV8LfbzTw1L5QXhSu9HnHqyOjCllF13wFugTVvMAoY/FHR6ANI
         kaoJjceYweO+pL9HMGCZ0anVG87WNaC0Qodl/VSnPFZcz3BGKf+pQmKx4F0gqPIhJYSQ
         MjGarleBrAcT662IdJecg/E4fEv4NNrWYq0+zKYx4NhKbDoxx9576PL3mcfFtGAP1oeK
         m9rKdV/XuzZiIrswU+SshgczLT/sc0FEJN/0C2SmCuxx4PBBPYa+/lA0rO7WsWSxDndP
         rIsQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+WSG9REBRipMPECDuwbsxcgiH/AlR+LcE6pK5XYvHlQ=;
        fh=6eZvzILQKuyscVvIdQikUbqT3pHLYtys2/vk0lre3pg=;
        b=l4SXQD9zK0A9AncArE9dF1jvU79h+P2ZXAgyIA+A0aClOlnyOMXdBykxWZV2TD3bMk
         +8NTM8Pm1ZLBIr5+CBF33ugLsJFexT2ajBACrbDxvVppaDea4K38XhLeC0pNVR6qezGP
         BwbxPcIMkhf+Px39r4EY+14E5CpdGGvdUTJJkkIDzw6pRZywxwqHkcOVYKH4pU0J57KC
         R8AKTbq/U97zHYdGtYU1dQbQoCkZZiw5aF5SHtP06m4MTnrVVlCylTa487itc+/27j7C
         yFzCvxr++1U47D3dT3dWErEDKuTffDtUYsxn4wfXPkH/YpSsqDC1o9hv1SC9tnREOtGr
         9rwQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797580015; x=1798184815; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+WSG9REBRipMPECDuwbsxcgiH/AlR+LcE6pK5XYvHlQ=;
        b=ghEIz/bv888wvC70EHT+1Jbd3wnv3CIeMew+0pWFXEj0RsWoyxt95wLulJfJO76W5S
         re2hVx3CGaI8Kcc+ls4i1pbJcn83gXcwwxPmr4y2dxepz6xJgrYQKjW1d3KynekDWBl4
         llNz8F4qkGEbycc79ZZ1hmLzZyh6qZFXboYRhs+tAefVn8m6m8vP2UZhcvRXw89/v9/G
         F9enGGlPzoLAK/DOdahpGHykG5YidnsGxAa2dyUXx6WkYStpDgn4lGiknc4Wvuht22kX
         wcDTW8HTrlicQ8IAVM8nm2YFqNvyDjlx4Z1DN1jbm/WchGZnJAFmOT3QH/hDyzycyO/w
         q4hQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797580015; x=1798184815;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+WSG9REBRipMPECDuwbsxcgiH/AlR+LcE6pK5XYvHlQ=;
        b=XCEd4fqRhYt06OoOHnh+ziosM0x6VFpdc9fCDDWeNBaCQD10HDXaGYQ5CypB7tUJyY
         63QfZh6ccgBVkLzAzb2epn7ucK12gqKdpdo8NkMYlpWaeFrDuMBUoutnGtLuYSqiZsxr
         ct+NIq+zTtyDKHUPxK+DoY4YdrGCOrhH1fqgiTogFWh+lCpLqr60+DPehbmHU6DKbsTe
         2R+RyPmlu3bDJm/ujxivs382crAZGQ/KRoMMlb4+ntpz1FuO7v73TlQlw31dGlrf6oYT
         rUflqf4SiRgKPbY6KuXeT6WheNn8Z21kMc59Or3yUDbVGXgn01ZazNTUzn1DLTmvagq5
         qsTg==
X-Forwarded-Encrypted: i=1; AL+hErH+ZSAu11gjz0DtbbtpKJuWXNtZXNTrOG70L/VI8OfQ/2NBvaHN22sW75dluDkx1OWHRSJIEXVwsr0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFubv28sI0QOGZEwOAqLS0O0saRismSr/If/xjBXsiLar0OVvJb
	8nFdR4FgYvj4U9wOYRDGku01c/o4i9GFmX7ECvcsdl8uokGeMKklm4/VlpiPEiPBDfDB3UfHRtj
	N6Fg8RwJ11IQLfa3SwvUkE+xOljIKaAGZRsottU+pVx5qNxnyJ/49FGE3
X-Gm-Gg: AZFdTZeMvRMjZ1zd1aksGjqPYr/tV4+4cmyZc3oBYoFQUTfFFsPpKqI82kUQcyAuuSj
	Dyoem97JWiY/0mmats6gVmB17fwFerIyvyksRYdlthC/b4R6iNYPs4s//ms/5liPI6etkrX8TAV
	wbBemLylbTMrTxrAWuCZ5DoCFNqStAtTUdoKLM5dp1kHGgMkI8mO3zgUHnWvHRtoVRjgrwRP/DD
	y0/5kkus1IrRGLKy6xqCxjH7H+oxFOJrSpamoYZtPCIGzqW/uTg5O3mtGHwVQu4EKXBe2ccLMb1
	k1OxJh7FRs/iBGlBFLj006rIMjflE46FJQVzdzbFBjIzKwJ5/PW9zdFCN0yhQBY/dLSuV/b6B52
	IRJkJZ1zJKiFsNCp4tQPK/k60O4Sq4qYYwLfCDWYeAu9zN5khlizrlMnE3jffZ8iiLGmaA0RpHQ
	yxSsVw3DrprsZpUhc5lqQ8wucUlojkgYUtaQ==
X-Received: by 2002:a05:7023:d20f:20b0:1b7:8073:c15e with SMTP id
 a92af1059eb24-1bc0a8e448dmr4300377c88.17.1797580013569; Thu, 17 Dec 2026
 23:46:53 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218040430.20125-1-suryasuresh9876543@gmail.com>
In-Reply-To: <20261218040430.20125-1-suryasuresh9876543@gmail.com>
From: Alexander Potapenko <glider@google.com>
Date: Fri, 18 Dec 2026 08:46:16 +0100
X-Gm-Features: Aa3M54paQE0v3BAS8y0GBX8BCCVkvPeQjULvrosRTfZgmqE8xDWX64rwV6j2N0w
Message-ID: <CAG_fn=VNYfEWom+k3uiLDryExE63LoyWqPUg+rBFPESwD5cg2g@mail.gmail.com>
Subject: Re: [PATCH] docs: kcov: fix typo in kcov.rst
To: Surya K S <suryasuresh9876543@gmail.com>
Cc: Jonathan Corbet <corbet@lwn.net>, Andrey Konovalov <andreyknvl@gmail.com>, 
	Dmitry Vyukov <dvyukov@google.com>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, kasan-dev@googlegroups.com, 
	workflows@vger.kernel.org, linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 5:05=E2=80=AFAM Surya K S <suryasuresh9876543@gmail=
.com> wrote:
>
> Fix typo where remote coverage is misspelled as remove coverage
>
> Signed-off-by: Surya K S <suryasuresh9876543@gmail.com>
Reviewed-by: Alexander Potapenko <glider@google.com>
