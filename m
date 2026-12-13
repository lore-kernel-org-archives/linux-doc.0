Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161839;
	b=ZNMmPzZuR+n8hZG3di9i2mw9Dm9eSOY4ZGoNHRn8uXLHMsjKugxrtsULXaySoRKg/aHk
	 SLlRZU8vULwkxShUSzKPJWjuBTgjOWjPzShLRSkCgLuRfKToEIbcBmEJv/LZtz/SuMAES
	 n+HFx2zOEDP+Zsa1PJN6KZxFosxFDeNYZF96dFCJSVYz34bsllJHi0FbxjTVkbMKNv1Pp
	 FTNQcebxDgw1OwRf4iqEHla6SfyuC7uVDhqvRoyN1cyunNYPePyuzK3IgkrsWrn9NLj4j
	 9oJA7xWGyEtiyKGSwVG+4pVpRJ9DkxUTctBT+dtn9Yoct230XcAmawVFBnZ83No1qaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161839;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Bi9hsfWswbzqIrf7hvtvqB/rHauDCS6iGhkOLb3JRWQ=;
	b=CUpmKtm12Bsrpy+bqMtaZBgMqmSb/0ngCOCykDeqHBdGnQ6evOZa8s1UtlglVMQBV9b+
	 KTRiNli5zLmT7AattyVSq+TWiTjvw6rG9wtUOS52bpwyJH3V0BXjzJ8INo8NaNhsmfUXg
	 LGg9pbqhFyyN8zA9csalB801mBLIUEu7XA38PcVwxwkH8VRtwPCx+n8EvNMBV70rxBlTQ
	 621AEOuQmU7mvZRLcetgeKU128u4mkLK8acrEcxDM5JqQv0MYcJwTRALoKufQu+VmKuLF
	 fII/5JMwxjZW74jgGS43PEibODagxl4k68tyB9D/dwGVJTlEBRZ5OMQW/361/6JtXmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Htxcbtmo;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 109A8606A329
	for <linux-doc@vger.kernel.org>; Sun, 13 Dec 2026 11:37:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 109A8606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Htxcbtmo
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso1803410f8f.3
        for <linux-doc@vger.kernel.org>; Sun, 13 Dec 2026 03:37:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797161837; x=1797766637; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Bi9hsfWswbzqIrf7hvtvqB/rHauDCS6iGhkOLb3JRWQ=;
        b=Htxcbtmo1FKJXVFEvA/RUyjffSV0WSCAaBdRlTlh2cux8E50bAhK9KDwKCQBhaTotq
         0Hxha51l0JueVemFNVPeYYsD7w+Sb3AUt/Q6n7s83+AUVuV44SriSR4zaiamy90JzUDT
         O5Z2cOqvQNpF4cmL+8h7i3B9AFTAxtlXOw0TKmqdQFglxUzGvi1VXwJyIPv6cX2c3u7T
         EztvSYbj/Vjk2xC1bhdE8J6lEwMztdaZJ2RWT9QWpknotjF1Ap5yCDIMX01ukTKva/o7
         oSIjA+8oQdgMTBLCkskjWt7YRkNIbc1B5t6clpc4ojcm1rQfNlWKYssKJSdOUN4S8IFI
         Uuew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161837; x=1797766637;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Bi9hsfWswbzqIrf7hvtvqB/rHauDCS6iGhkOLb3JRWQ=;
        b=eLTrrDhUexoEsJxU6bq7oFMOY8Wcbe67wyoPWxLHjCVTBTRgZMiXdWv4ngmPc0oaFG
         ZtSlUT70dYYY4CZHV/ruZ4SRSkkaNNe5wSwZp6L9VOh1Oj9fQO3amoOHSkDQzSvTUcvv
         vC2CRQHi0nhsgLdcxvjEicfga6po+FuLkEClSoyOy0UN2+gxrIbZMmfJewG5MAN+HCh5
         yd3v3mnN9VsrkPZ5b5AthVV7/WnC3Hku7MJuF+2MWhjV0SwDKnyzdTVEtzl2UJZnQo3B
         tsknYd6akat2VeX1Lkzfm1QQcnXl5O68ob+8nTeQWy/Rgm41GLH8CC6VTIJ+ROwD5spg
         aDCQ==
X-Forwarded-Encrypted: i=1; AL+hErH3S46irWkX3fkgNoZNHkbc35zR337Sr37YyW97dohUAHeEnw/PEOU98mBHauC4ZuXVhYmF7p1J4OU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEZm5a+fyZJ2uxOD3JanXHe2lxhiKHpzXWeoh1C03CZEynlTS4F
	4+9n5hQRrSgDhUpwxEOZCQasAW/LPSDlOTJ/wiNvH3fPkSBTTYoUyOkp
X-Gm-Gg: AZFdTZcHagJDr19qM/OL+c/ksCqYSKRW9J7OcD/U5AWzayHS6ZAdKccjIAZamCz9cfw
	t8+vUISfZI4I0qo/JMz8NMJj9n0/KMwgWUfm++Gt4MOnqYOk4Jo/UU3w4kJvbGtbfxC2xtQsYIU
	jvzm5UrpN4acYDS6jzvhKzn16MhgGM6PhiExkktYVQqw+px1XC8Z5/myn3r/QNAWYTtr66vK1Wu
	qi3SuY6oSZ/qFGhqL7ebNzm2aBEuwG4kSGOyRKogpHNEcUY00VFVue9Unsps1XnHbKW0EJpyvrk
	Nlvs2ZWgv25AhquqcJyd2Ii8DL3c0JLasH6YHaNGXrvbEc1S8J8HzzgCzAWWdRtvqzfbF9ZZhLB
	L3VgH/DpkjR29DkrK8LlRxcA3Ja5vC+t2laK0mMwFwXn8xs3FAUjFD4tspJ4mQK6ZQjJTJLWD5t
	dafFEI2beq8puqX7d+t+zHub1fqfy8EYzac1IBKoFvt56EoxmlIC3Xr3x8oU0wpV3iRGLhwthrN
	3/HHWDLF8Q3oZTFfZmf2DQmvla9E415fLnlDHB1y34fDv9KTOh9uJzhPJs3rHtJmbPFrwsG6iW+
	T4Qmdx0Sga5Vj5mzjSC4qivgVfZwTvTtlTk2FUCCc/idtjb20O/g2PSX+PVJEZ+UrA==
X-Received: by 2002:a5d:5886:0:b0:48d:db77:d124 with SMTP id ffacd0b85a97d-4e55710067amr5303313f8f.6.1797161837422;
        Sun, 13 Dec 2026 03:37:17 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d6439a1sm3590809f8f.54.2026.12.13.03.37.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:37:17 -0800 (PST)
Date: Sun, 13 Dec 2026 11:37:16 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Simon Schippers <simon.schippers@tu-dortmund.de>
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, corbet@lwn.net,
 skhan@linuxfoundation.org, rdunlap@infradead.org,
 akpm@linux-foundation.org, ast@kernel.org, daniel@iogearbox.net,
 hawk@kernel.org, john.fastabend@gmail.com, sdf@fomichev.me,
 j.koeppeler@tu-berlin.de,
 wang.zhan@official-ui-1649037318.cn-north-1.elb.amazonaws.com.cn,
 linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org,
 bpf@vger.kernel.org
Subject: Re: [PATCH net-next v9 4/4] veth: implement Byte Queue Limits (BQL)
 for latency reduction
Message-ID: <20261213113716.51f50737@pumpkin>
In-Reply-To: <20261213103051.48342-5-simon.schippers@tu-dortmund.de>
References: <20261213103051.48342-1-simon.schippers@tu-dortmund.de>
	<20261213103051.48342-5-simon.schippers@tu-dortmund.de>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Sun, 13 Dec 2026 11:30:51 +0100
Simon Schippers <simon.schippers@tu-dortmund.de> wrote:

> +				netdev_tx_completed_queue_batched(peer_txq,
> +								  1, 1);

With the current rules there is no need for that line break.

David
