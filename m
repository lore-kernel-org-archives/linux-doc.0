Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797465262;
	b=a+UYjhTJ99zS2VXpgdOWdd3I0eN3d2ihfW78kfSyb7gDCBY+qfhLLuvjM49eUjcC1+WB
	 L1571MA4/OYZ9cp94BiRSNPz/uNYqds43WdPrsqfSNDA2Ox+otx+XVQVBeULSzfEPb/oU
	 kAKCxusdIzGcN3wypRs6qhgtnXM6IRI3w65ztFGg5nGtjX1OaNlPSQjH13N0q+C+HX7V3
	 +ITbNc3YKyFHHIEC1JvTIy/SMbx9s+VEHqqgKl7P5pllY6yGX4KotY0+VSbqRF2fs4XBV
	 69D9mZidl5/XjdPKAS8WaJKibtEsJ5HFjl3bEVDJf4v3BbcT41KeOS6lxv9XyrkEjxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797465262;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=mUfd9+N+Qk4rLbfeEh4CRqAlrDT3oYb9HYu9HbFFWwY=;
	b=NvQN97UI2nkV500e3AJnB9eyFqN2khcX+JaHDuk9U3L6/IA44R52UWBrp2M+qfln7GtM
	 zh/klDIWxFMktM9vg9mMJCCKrNnq2YaUr9DzSK0eJ/cNzQ/d/4TnwXzzkxRMDCKUOkcNK
	 AI+y2O9wSuUdXhHemDNuECetjSKuRzOrFmCnbEctLVzS77FJn/SgO7jWKM1c/2YvB++uo
	 rHF06/5d3jBpi8vK1DcthSA9+7Vv7GPi9HvCxqAMVQaWIP8ETrtFbpiJMl9to3vj9uoVs
	 VR/WwOecD/mAqCUJPZIDeWgf3LBaMoYK5NQGslQ4Yj/eQNcDMhuo6L5ndBJ5bUb6cEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=p82xZzjY;
	arc=none smtp.remote-ip=209.85.160.198
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB774606A31D
	for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 23:54:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB774606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=p82xZzjY
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-5602d358163so2900011cf.1
        for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 15:54:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797465261; x=1798070061; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mUfd9+N+Qk4rLbfeEh4CRqAlrDT3oYb9HYu9HbFFWwY=;
        b=p82xZzjYRAj6tKQRLml/VVgsolioExiA+oo0pZNlwMsepO5nncLlXENDZ+fmB1LDrI
         kpN446LYNaoKcvyidJ/2AY281F3wDss9b+Hz/c25dgYrnr1y8S4DkILuwrS48AXufVrt
         eq+hsOJr618mPppAhLdT0Te9HJgYcyQTDuL1CFI8/HtgT2BLEJtHM3xVIjX3h/Zb/A4x
         zZeEq4vUMOIZ3SLqo4+/Nbsr9/I9INMcDcdQlpeaTmpbOZ3W+0S558cBiPX3IKeAZ1M5
         rluVFfpqu2zmcPFI8s/xS73dwM3jQgsplC/9OdaIXNMQi45ruJJF/JoW4u0St72N8AXK
         0vYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797465261; x=1798070061;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mUfd9+N+Qk4rLbfeEh4CRqAlrDT3oYb9HYu9HbFFWwY=;
        b=sclJsPzhxTqMUiq0bhjdcHmpPIFWGwC4d3k6GfKWsw5Zi910zd27mW3rmuLdA+zIyT
         y+dLgG0RbsIHBo0EEyJjGN+peVqH0QOACFLfx3WpNItd81chkPVe0pOKmKWwI/eHJNh5
         4EIDOh5h4WCmwT9Nuzb2MSB2rzNcvsXr/PLFcG+m4J42q3/5/7uLV6NrcUg2dn1ai1Kx
         Q7Wq1aY5LrRm9naIc0Dh4LpGbnROPl4xmOjQaiVG1FZJdn5x2/rET60B8LJXjXL37VYc
         fyOSGQOiklFwmltFnO/ok4/eqO8JeuKNxPlqETfecIV2DjgwC9KhcxkuzlukVz/yte+H
         g6Dw==
X-Forwarded-Encrypted: i=1; AL+hErEHED0A1sKSxf/jpUN8opnLwBZsEHmTu7TJUWtCaxKTKJST5HgNbZVl4+hwmL4Z+kJ+czH9Ua/seGI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGLz77LqTYDOhWNP7XUVVB0pvCG6W7QpAukbsgjd6iosNc93xHr
	GRQsRThwHUbCCMkzRM9VGhmNs3p93HPodiyynupu0ArOrkFQrqn245VyFE1IBfZEKtMpsYG98lE
	LK0KmC2B22A==
X-Received: from qtbr22-n2.prod.google.com ([2002:a05:622a:e456:20b0:55e:ac48:19b1])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:622a:e9ce:20b0:560:2009:6b1d
 with SMTP id d75a77b69052e-5603ffb4bd4mr49819211cf.62.1797465260451; Wed, 16
 Dec 2026 15:54:20 -0800 (PST)
Date: Wed, 16 Dec 2026 18:54:19 -0500
In-Reply-To: <20261216075109.3546801-1-poros@redhat.com>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207120849.1074905-1-poros@redhat.com> <willemb.22ba7af449c65@google.com>
 <20261215095452.3030986-5-poros@redhat.com> <willemb.29c24fa1ebc7f@google.com>
 <20261216075109.3546801-1-poros@redhat.com>
Message-ID: <willemb.2d67bfc82993b@google.com>
Subject: Re: [PATCH net-next v7 00/14] dpll: add a simulated DPLL device driver
From: Willem de Bruijn <willemb@google.com>
To: Petr Oros <poros@redhat.com>, Willem de Bruijn <willemb@google.com>
Cc: Petr Oros <poros@redhat.com>, netdev@vger.kernel.org, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Shuah Khan <shuah@kernel.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Jani Nikula <jani.nikula@intel.com>, Vadim Fedorenko <vadim.fedorenko@linux.dev>, 
	Arkadiusz Kubalewski <arkadiusz.kubalewski@intel.com>, Jiri Pirko <jiri@resnulli.us>, 
	Ivan Vecera <ivecera@redhat.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, linux-doc@vger.kernel.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="utf-8"

Petr Oros wrote:
> On Tue, 15 Dec 2026 20:32:58 -0500, Willem de Bruijn wrote:
> > The only concern with this is that until now this requires two hardware
> > devices, while this series opens it up to pure software. And with that
> > no doubt to syzkaller reports.
> 
> Agreed, that is the part that changes. With this series alone it still
> takes one hardware device. Two dpllsim instances cannot share a clock
> id, the second live write fails with EEXIST, and every other DPLL
> driver in the tree needs its hardware. It turns into pure software with
> the netdevsim support of the follow-up series, which is the combination
> I ran.
> 
> > I'm not opposed to a small follow-up to avoid a full respin just for this.
> > WDYT?
> 
> A follow-up works for me, thank you. I will send the "depends on m"
> line for dpllsim as soon as the series is in, so that it is there
> before the netdevsim patches.

Sounds great.
