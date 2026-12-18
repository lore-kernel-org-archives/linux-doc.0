Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621365;
	b=A37bDY7IJJeBp7yrAxSJT2sOvW6tADQITlXY+bdy7/tHDcsO7VUc04CfiypNLyaCAi57
	 hSzBZkJP5IHfQJDu3aWvcOUINSsS8ALM6z6dad/PJ6CgiCDYJrr+21ri0kLSyWa+tMD5T
	 UACEzMZOslJq7rexkha6uYURaxMVfXtakxfOAZUdO3tOe/hkRlL2M9SeuuYs4RlSmSgpD
	 a75AUpmsdDCcFxiWYo1KvynNEMSugEmUIG/gsPGsdaagUeh0LV6J7piK+k7ysN6+0z7e0
	 1IIsM7gDCEgS3L1vT3o5QIPfoCzBIlWR1EmgKP4R6ZhlTcPeCQb8D5BEiu/n9xzLivA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621365;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=DCyF+fJM0KKu+bBLUS6JlN2waMZheMRW2zvpJz6ZPfI=;
	b=kd8yIUSSgBgMjvAuaQNdHuBoaxdjSC+WnOi0D652pVEDNQSBR4yV6afi9s+CuCVBf8Zv
	 VIweObv5Dlpzyp3w7iSpJki/DrnG5gRJdvIO/6cy6mrYzSDWh1lId9yOnO2jtmUuyLNpb
	 EFnDfJJ7c7dlYI0JWu+Ipvqq+mXNDQtQYTWu89hFVwzS8dNXWiGCqxBYYeCcRsel+bddD
	 Wz8iKJL/kErJzKdlatALTdMQXWaE8Hd+ZqoQ9hVVWKcF+E+ECHcRg3+vD8BzuuLVJfMz6
	 Ui+r6mXLc606pVhPtQteNFiSvSQ3mdOJbejuq43doRtL2INz2lSFWRzLzvDL+ZpOteA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="oh/1kQjm";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E78F1606A69D
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 19:16:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E78F1606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oh/1kQjm
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-94de109e147so125842285a.1
        for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 11:16:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621364; cv=none;
        d=google.com; s=arc-20260327;
        b=YyLghxVSCYp3Aq7miOo2Jn3pTr4zbNdwvSW+ucnua2F3ZaQyT9E7r50h9OSfwpmQ2x
         QJSPTYJE6FOQgmxaOTFH+/0evqSIHYWyYZ1ATK53swLY/91FFMevw0gtwm5PH8okqZAk
         seg0EEYXghOURUY3WYnlKdkgRx+rukYCHJSnaGgBhcNrM7mEkYTTAbBl37JEfDQmgrlc
         Af77FH7MgCqp3PWkc4BrajLropt5mevexEMX0hoqRAKAjdHn5NPpjRBwuV5aSiFbA38k
         Gl5m2eWdXcL6weQ7R+TT4uSkz7OadBPeBgolc3WG9fDRXIulCUxEMMONw59TAZ/DXD3l
         723A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=DCyF+fJM0KKu+bBLUS6JlN2waMZheMRW2zvpJz6ZPfI=;
        fh=IshlRzuA5dwILV+dsCfA+GBUZcG+BdTD6FEdWZKIEtU=;
        b=g+QSpXprX6DR/zCqt0VJJgaMYCisdaTLdsWXwS+ITXXNiXp02DsOTwaZklpAuq4ZG6
         51olYVy9vkRLbfmHYKQaXikCiOm9bB796c7JELjz5X0BBUxOyGVvNUEpyGNPqkx7sOVs
         M4YyuIGl0QJbelMKB8tgqc4PVYZaTV+mjO52JwExpI5F7Jkb4LFu4oX8w/OK/GnrHN/n
         1TCLntqT43EaDCUzs+oRva00GmhgbOEkq7ywd/GRSdewKCVJ3nQfAYM9XPPPxVdln1Qg
         MZFOmexlu0kklNMRLHSxo0CV3PZPq7rFXfmqzDDYt5bchdOI6I9lI3UjOhNW8IHitBK2
         1CjA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621364; x=1798226164; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DCyF+fJM0KKu+bBLUS6JlN2waMZheMRW2zvpJz6ZPfI=;
        b=oh/1kQjmjPC2q2QzyDwgAguWrYtzubPAh+FpbYZdUgDozy5It4i8p6xaxrC91A1efQ
         qKtHzDdxIzxA+vXvvrVNRhqhek9znlkOMZ7dpvr7IXYKsTUFPVOFo/i9ad0qGb/R77BB
         2zVSYsye2ZtFzHaesJBtwNgXdFRtaoggnDTOXhyZZoXxzaI8m+HxUeEvRCYy5kwFqvoG
         07uelbPRC+5o/pzE/BvFAcW7G+GQWVP95ms3RlR1nopmokjA0wrQfYucinJ26URnbs1c
         FM4vycAbWpAqP0UBlSCHgjFs5ob7OHOuJuWM6awUMcZaTWQyOyh6CgLeLp/mdAuMj1KC
         TVzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621364; x=1798226164;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=DCyF+fJM0KKu+bBLUS6JlN2waMZheMRW2zvpJz6ZPfI=;
        b=nzsiUGG0jJ3GiwgYINCntu0+OJ5z2X9fQahhEI3SB0ceCFR5N6fixNU0LIQOI3+hVG
         OBXZx1eiKOJNjowQlpaPH0ZJLlqwHvHknPsQp73WpajY6vfuosZDTEZAq3A4dArsiXhG
         Xj4RQXmx17PIYhQhbv29+dmtyAh6zo1qVP0GM3Dy34YgRcG8FXEdHBTNkSI96yP5HXoE
         h410vhkolwuGntE6GSbmCmV3JaYgeeJ7g9jyUrU/ikA68lECs4qZYRHhchLzTHndOK+M
         ita9wxUObWeTKHH0UCScA+DX/NtyVMDxAgItQNQYmHxssKmWbEGco4YefPIe3SYuh1ZM
         r8bw==
X-Forwarded-Encrypted: i=1; AL+hErHDi7f0r2+JoZvXslJuyQIpXDucMR5BdqS7vEQIv+HE8uUqPXl1SpeXaFm5rq85GJk9VO8BNUDAAug=@vger.kernel.org
X-Gm-Message-State: AB4q+uH9yjMe2UtOpZCbaA8c+Z/9kzKX8WxrlYuFwK+cK4c9d59Xz39t
	0ZmroNCYRhUva8ch391Y4ZLqL+vNCUEjzMOkxyCSBY2sDxUnguhAetQCS2epCzCUNZgrMWHTzJL
	9k84QYKynO6A2tE+IGev9qaMy/86MOHVmIkWLXzN1
X-Gm-Gg: AZFdTZc+TubPsFuiexDA4vvgmSZRI/ucsBJt9bEWdegWrWEsKtmsliu+w0d6cGplsE1
	JR9QUyzSvqV44qDuW0joZrb3nl04j6U9Xjo1UzxHPZ+DmXQb6jRhYA27BbfvXZLrJvTHBMep8Pp
	sV/4o/UmIZHcaDFLELJxWOe7jSA+QUKdKkqHs/XV1RQqIDh+DkSKkT9PJ6SFBd7RyV0amPLF1mh
	4047Of9aiWD2vOR/+bMdJhgKQHDlv4ABzd6YoOi+GrbIv6AhPGyRm65GYsjbOX7JtbiaUPsfDlv
	mxScD2swUnMNhP74DgFtDAaOKPcvLcRP9x6KQaTDh4S0zqjm9QL8fq1LxXc+G33o2EHXP62wova
	VUOHDBDO0N2IydiB82y8wJstBGsfQJukILe/xXveDe3wb7txOmjHYB/2C6VALwd1tjW0SvyHDcu
	AjQyFFTnmOA5U3DwjdqgzBfkUBMTV4Xdy2
X-Received: by 2002:a05:620a:2106:b0:94c:4b62:e70 with SMTP id
 af79cd13be357-95156b97496mr146437785a.0.1797621363397; Fri, 18 Dec 2026
 11:16:03 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:16:02 -0800
In-Reply-To: <20261218-vkms-all-config-v8-7-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-7-009c1c59b71a@bootlin.com>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Mark Yacoub <markyacoub@google.com>
Date: Fri, 18 Dec 2026 11:16:02 -0800
X-Gm-Features: Aa3M54osjmX5uOA1ibfvM29rxypjfMoVkm-acRKaqRwbOdkaZnFEhUveUDIXnd4
Message-ID: <CAC0gqY4rgMJvVAQoj81VMTzp8rVymEn8L+nTrJf5wXrqD4SoVg@mail.gmail.com>
Subject: Re: [PATCH v8 07/42] drm/color-mgmt: Expose drm_get_color_range_name
To: Louis Chauvet <louis.chauvet@bootlin.com>
Cc: Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Melissa Wen <melissa.srw@gmail.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, jose.exposito89@gmail.com, 
	Jonathan Corbet <corbet@lwn.net>, Oarora Etimis <oaroraetimis@gmail.com>, 
	Harry Wentland <harry.wentland@amd.com>, Lucas De Marchi <demarchi@kernel.org>, 
	=?UTF-8?B?VmlsbGUgU3lyasOkbMOk?= <ville.syrjala@linux.intel.com>, 
	Randy Dunlap <rdunlap@infradead.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, Miguel Ojeda <ojeda@kernel.org>, 
	Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <nick.desaulniers+lkml@gmail.com>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
	Luca Ceresoli <luca.ceresoli@bootlin.com>, Kory Maincent <kory.maincent@bootlin.com>, 
	sebastian.wick@redhat.com, victoria@system76.com, 
	thomas.petazzoni@bootlin.com, dri-devel@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org, 
	Simona Vetter <simona.vetter@ffwll.ch>, llvm@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

Hi Louis,

On Fri, Dec 18, 2026 at 19:27:56 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> drm_get_color_range_name can be useful to print debugging information.
> Export it so it could be used from VKMS.

Looks good to me.

Reviewed-by: Mark Yacoub <markyacoub@google.com>

Thanks,
Mark
