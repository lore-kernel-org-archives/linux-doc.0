Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796647290;
	b=izErYJYW1NifzlzgPiEf6UDexuHtUaUq9UZ2V+8Tnb4AjHbawL5gqxjWyKZZ8NfWG2ua
	 1OsGeuSwk8aGJdbSWT8oTtgsHSJQhmsC0O9rRidFXWz11BVTGRjhI7kP3PKf6xchws/6J
	 Ho5gzzSo8aVbbdG7FYW9MI8odm7rZgiaUacRJTc5Q/O8xXu15sPSahWgrEUCpUk/oJQ6Q
	 ZV4MYAGwY5/CzHTO2HhXBjqyrCrEDrLfZJyan0M0F4e6aK0iLK5VZp7/yuEss5bOBn6E2
	 sgIyILwYnNw2lp+idCpP3Nn9a1KdsVIPbXoUYMTLEUJkm0UJFKiS2qLxnbypAI6WcZw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647290;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Dppf6rhfhEPdWZbqD/Ev89W87ODKSPhv6iAtJUgIdqU=;
	b=uAT2CNy4ajPOI5Sybb1i+gnUflOmLXDipSi2IGsw+3UHbyBAiXrnAS3Ln1cSxgdEF5Eh
	 NT5YNhO/lNgxjSNxvZORmhkmIESaMu/zMrLsAn9rtWSv2FiogJmdLK21ntNhFcVXPMexo
	 /Xahb3F2kBJVa/kmz8/YF1O5sLDGGT4IbjWF1Wnkqm63PeMENOSOAri5/cNixvsVZOjze
	 JSISnumzqMLurP/At6XPfc+EyO7PJ6kKqB0Lx/eJqqgF/2X5N079YhbdAZx/gjFXS7IGL
	 P+IjEEOEoDMsDxemBIuL7HvvejPvSuoyn4sEh2VAMzSmz/NxJihy5d8+lV2eOJRoCQw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=szeredi.hu;
	spf=pass smtp.mailfrom=szeredi.hu;
	dkim=pass header.d=szeredi.hu header.i=@szeredi.hu header.a=rsa-sha256 header.s=google header.b="JspzT/IK";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.44
Received: from mail-qv1-f44.google.com (mail-qv1-f44.google.com [209.85.219.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70519606A31F
	for <linux-doc@vger.kernel.org>; Mon,  7 Dec 2026 12:41:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70519606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=szeredi.hu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=szeredi.hu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=szeredi.hu header.i=@szeredi.hu header.a=rsa-sha256 header.s=google header.b=JspzT/IK
Received: by mail-qv1-f44.google.com with SMTP id 6a1803df08f44-921d59aa5d2so25149376d6.0
        for <linux-doc@vger.kernel.org>; Mon, 07 Dec 2026 04:41:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796647288; cv=none;
        d=google.com; s=arc-20260327;
        b=bwuvr49F9xhNmSDXpv6JGLU/Iz4rXu55DtIBd0d3rYQqiF9zxBlbWzUq+jirkIbUFG
         RyrOR5EMGF69gkIMftjsUAnqU/cSsw5MMn95DZRXSETLS9lXdg3Dy58KxYS8Z+7XFOal
         he3pbyj5fzF4nY5diZZRRcysnpf/BTEJJlwrEC+gUoqKtqCWaKb5oqHF50bV1Ef09+Zq
         vBSMkPDt3TtmrXGYIuK6RQ/trW38vyy/s01Ryyu77TEZpLLum1b5IOGz+Vk6Y3N6pR3F
         b5cxI0vZJhul+GQhgAC9+Ak/qD8Uc9X5qAaq7Jm/euBetQ/+M8r83xW58u79cN1jUmOo
         lk9Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Dppf6rhfhEPdWZbqD/Ev89W87ODKSPhv6iAtJUgIdqU=;
        fh=utND4r8yMzCLNvrZxVbdpIS7lbS6pv3wVZCnFxs8lRQ=;
        b=Ke/f6pk/hp4x1OWRnb8MUOy7wpDUfqAypc6X70QYqZnzskbvnL/3XG2LdXl6pZCs7r
         WLE2gdzGRNZwxx1tw4k3VmMT5DHeJKCLY9vgnDAgFGZSWDZ8fRkA228v9Zb/CVrE8oyj
         JcQk7/bQ1fPhMtTu2rnR4PMXK4m2/I1p7027PO1kI3E+/Q27M81vzvgp5A2xOe3ofhQH
         yVmlfMGgm1nKRZghC+5AHEcVV8TMUkyHimYyKYIRYvGxwqS9XcsTXkz7mC7DCW/c7p8v
         pHompITNmACaawTw8XZp0Uu4+N4KUsGHMKiphgzM5Cy5P38GEQGoeKxLSova6Q9CqBK4
         Npzg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=szeredi.hu; s=google; t=1796647288; x=1797252088; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Dppf6rhfhEPdWZbqD/Ev89W87ODKSPhv6iAtJUgIdqU=;
        b=JspzT/IKJbHzOyI0IJh2MA6yfwr93xM9zSNwRbVjVkLD6uNW1P3sVa7IJ+RAk6Hf0s
         6xkWHLVU5h/cvfzpUwnfwspXxirckRoNjSWyEaZOKeTZl9MxAWMoEU+BsN7zIm4UmKio
         6RKZqjol8fMQ3rt+dGFxI1myf/Q6FbXkIS3OQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796647288; x=1797252088;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Dppf6rhfhEPdWZbqD/Ev89W87ODKSPhv6iAtJUgIdqU=;
        b=IQulq1gKjrKxKva1DHeamCJ8C/mzJ5G5emKuclcayOeLzDuWeQry2+pviZ5uZ9nkDj
         PGf7XCowSC7SM0jh2rz9S7yVN6/u/lIhMtVEsydndiVI4uaTFcpxbZuXf1qtjh/YCw1S
         91TpdNwDoHACW/hSUigP+X10U7Tb8BQBYzawT9BZI7VgkzMOkLAE7qwqeewZV3VlSa7a
         B/rJ5oU3z2gpV2mBNS7pNu9Pg46+4Z3IDoQDwnq45QLbLxXAt+3mTub/TkhLz8bQZels
         BGRa8w1ZIop/EMjRFqtsEa6bxnarJBpvAcLautaCQ9ASugJsHiy7EEITfDYuioPEybEi
         wpow==
X-Forwarded-Encrypted: i=1; AL+hErFgz0cTiEmn8/wQoKDOqlPMs3iUPyyalFsR1z7MIEiWwFs9Gj6ZNry3aGbCuE5DlDsst9bfJxMiRKo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEBmn8ABtFPW5NUjGD5HKevKLbi/26+nImakwkoSMteyahvh9ZQ
	q3rcdHDbe0z/BIjgjmnuGEHRdr4NfijtaqMF89E2jnSLCps9ltrMQexQE+RzrqijVjp5eVgAj6i
	hqmLDdu92zvuUfnrIS6KSQpZO+finXb5xgDe3MDedgQ==
X-Gm-Gg: AZFdTZf4cUOvSBKdrQPK0T93fg/18BUlsA63/eahEKc3TDTB5ZfMVy/z/oWUBOCIIS0
	jszkgvjnf/lEr+Q/LKUvg5FhhLLSsjuf1/RjD89pLSl5HxRgsNf3ibZd65MBtxin2AOIKbeith7
	VJYwTRRrKrvd/3fJDXzWiZGw9s75j/NHladW27YdCorAjsKXCktIvyc8golYm4yDLnAbcNwd4Q2
	SYIAWoNMBFHiZbnh5TtpjYy/Wamw0/kDLVblh+gd6vML4ZrdukWpAJoRHKbLsvcauaMipDSfEpC
	83AMzvU+wwunwBjQPbGS1wpJzH8PNoDeUqMA3aDzc4nj1gXKq2rLSe/qAnSrBmYIfXo+bcNenQY
	FJtwzhkUKLWaP0WZwsfibJZ559nUBQp8hzlvrje2TlKlHeiZY/ZaGbMrhYqqWeIj6gPnD
X-Received: by 2002:a05:6214:85d0:20b0:922:1670:2f2f with SMTP id
 6a1803df08f44-92216702facmr41926876d6.55.1796647288461; Mon, 07 Dec 2026
 04:41:28 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-work-fuse-userns_sysctl-v1-0-80c8613af5f9@kernel.org>
 <CAJfpegufBQJLKXgTMvU07jBxp8=KatmcYvF4uGWy-4kxTDOj6Q@mail.gmail.com> <20261207-nahaufnahme-dezent-lehrstellen-4bd38b141ad7@brauner>
In-Reply-To: <20261207-nahaufnahme-dezent-lehrstellen-4bd38b141ad7@brauner>
From: Miklos Szeredi <miklos@szeredi.hu>
Date: Mon, 7 Dec 2026 13:41:17 +0100
X-Gm-Features: Aa3M54oVr8fstAvyfDwCT8bgupfMhAz0mQTt78N35iM9dW5pJOfoKtCZ6AOwPjw
Message-ID: <CAJfpegtjqzujppWVbXUfGpCkYyuGO5_+EdD+-c7T54hO4G8rzw@mail.gmail.com>
Subject: Re: [PATCH 0/3] fuse: allow to refuse mounts from user namespaces
To: Christian Brauner <brauner@kernel.org>
Cc: linux-fsdevel@vger.kernel.org, adrianvovk@gmail.com, 
	Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>, 
	Jeff Layton <jlayton@kernel.org>, Amir Goldstein <amir73il@gmail.com>, linux-doc@vger.kernel.org, 
	fuse-devel@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

On Mon, 7 Dec 2026 at 13:25, Christian Brauner <brauner@kernel.org> wrote:

> The thing is that I'm simply not clear how we can keep up with the flood
> of FUSE based exploits against both the kernel and userspace. This isn't
> at all theoretical. "hangfs" is basically an exploit primitive now
> everywhere.

Understood.  I just think this is

 a) too big a hammer, admins will set this, then realize legit uses break

 b) achievable with existing tools, (LSM, if plain permissions are insufficient)

Thanks,
Miklos
