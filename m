Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796427756;
	b=VL1Jtx3cGHk2n431grZ+2cZplz3mdI1hprJPHWaifIN9MJ6H1YlNMcD9hwnArifV7QuJ
	 jGcb2oimLBVqUFzIdPyQFZErQwGa5GKfllvV9ZPOWIKTfblTBFAIRHvwqRT9Ce+tNAVOc
	 9Y+PfId9my6J0jKTV8+tl3K8Fx1CygVquWqbWvplDGoagGayer7NbpUgDz8YspjmxUxWo
	 gIpEDZr7JachPBKQM3DVTUsTRGcfYZz3MfZ9j2kzxYeUk46a41AsdoIhK5ky63VOj5KaM
	 sqZe6NIKuHrLgRLVzakNmqcx/PAv2TDnrmpYD1J4sdixhMdvPJllkfiaxkupz9qZdUA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796427756;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Bl+Qi2K2HqXhE6xYHkctvTWNOWu/6Cv592qLsh7rcjg=;
	b=MhIJxUYFzXvit+Z578uAsyfJ8Wu3L2BNq23z3PwgECeh/EBZ/9hmNxaI6fWFpt/UjwF6
	 WzIAMTlm+FshwjWfCJnrprMhHu3nE+6aJL+4CKOmjnGK8VP8OMcs2HiX3KSANcFtlo01V
	 lVT8IbMcqvpg4N4BdTclCf5cOoPpHghlTlNOKFsA+M1iKeVQI7S4RWoEiPojX9pWkMGAW
	 ZsJY5Qd2HQJmwB4Vuuo28eRtQzzXrw8ucdNwXw7ebJRtPaZ6ok0m44N8Cc5B4a+a47w4g
	 LiLY7DsQj6krvl1pNsH5bIQFB+I4wl9zErP2Zw4JvyJ8AVCqObhEjYpHjhwQFtS2/FQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="U/K0IASH";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E319606A332
	for <linux-doc@vger.kernel.org>; Fri,  4 Dec 2026 23:42:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E319606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=U/K0IASH
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4a42b34e930so1261141f8f.2
        for <linux-doc@vger.kernel.org>; Fri, 04 Dec 2026 15:42:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796427754; cv=none;
        d=google.com; s=arc-20260327;
        b=XRltAR9no0zzCsArGozuMRLHV90359T+DHmU1AKwV0T9bE4b4o3mchCoMOTVaPJ7CK
         q7m4lL71ztH+igTgTsIReyFCoa3CPl6LnpbwO0KvCmbQkqbtFKwedT2xsqaalqs6m+Mk
         UI9REw/KZqnJMQPg3vlrlhekia2OZaRxy7hoEtWaj4vDgsJFbpxI3AwmVEAdW3oKY6kS
         dHbN9Mj4FGzADgLfljEN2tP3aM/NQEKGQpoXs5m/dOdSxvyAP/PIQhbmgCSvyZNdHpPP
         5t5QlW8bgpJGuj9l9YZ4oL++RHdiKZ+3wlxRM5COCIvUHm9UAQ32L9Xs0JzcFwC2IV9g
         PzTw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Bl+Qi2K2HqXhE6xYHkctvTWNOWu/6Cv592qLsh7rcjg=;
        fh=Vy6QZniFh2rUHfSErykmeZ1QO8ghznarGRmC8ve9p40=;
        b=f5HiOWwC6iZajp1ys1IOjhyU1+oAcDCursgI8PID0TiKipWTDzU/vOtusGtcWFUG9H
         WbBQdmvT2/ENJ1au9xuIeazb/FTYwP2WsEcNJvAkBkhEcvEQoE3wUgOuiS/FwLCQsFHN
         BmBITaWdyOp2MILbnsjjtWrd6idi09CsfcEl2yvzxxu+OEKd9cXlE8l2fNjgkangexVw
         wHBH2GJnO7AIQi3g7GnVeG6/7eH7PeglPAJNw+/PvdMzKnj/tc1dFCCNbUZY9PfYRebm
         J90P+9xVHrBfWaYy+BAzyaxGPGu3CxbuiUYfHIcuUVWpsmFMwushwJcIJv/FakL8CtE6
         fk4A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796427754; x=1797032554; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Bl+Qi2K2HqXhE6xYHkctvTWNOWu/6Cv592qLsh7rcjg=;
        b=U/K0IASH02Z+d3durQbpfpi9df1Iz/bq++xa8HAe9YFpOqSwIsInPFj5tAxOlXy+YJ
         WAt9n/CPJaeUY828hGY3QDvKugVCaorrYvZxlASXf9S6llI0aeWjmfbFSqtK+cot5ZP2
         e6OvaSu3PROLff01i9Obp8cl+1iihaWfTwHCszZY1BRM0NfxO0uyWlvh965jtsxPVmn/
         G5Fd4oqGH5gem4895QZInbzz6yiuAdb1fbX71lLSJwk/1Mg6UtB1IrzFAu8Bh5LFsBcd
         A7jDinUuLxpGM0PmZInbfpEp8bCazYxA+PcIyqpV3lYfoz+5pguxneH9cIBsggU7HmzC
         SyNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796427754; x=1797032554;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Bl+Qi2K2HqXhE6xYHkctvTWNOWu/6Cv592qLsh7rcjg=;
        b=IPoeE8FfuDkS+Hed3Az7zuYuvkOshAlIoj3yRrH8q58CNwUC7gZ6JHvlMWpyHmEZzP
         ujec5JMJCi8ECO+DPSD2mIon8kyQg316OozWbQMz9WzwPH2LbDbpwUMs9gDABEP912/9
         y7eTB4lBcwUFnXDEexVUlEJywaV5oTZBvfM1T6nr6Tn/lK73SIEOwSdCTRLLezVVPQSW
         No4A4rmAsm9W88a7vGpJ2oxtvzpgmByhhD4VBzuLwaPX1o5kYRkLcwofqEjXn1wy2jty
         Bu445X0EWK6IDh8U5/vcOVexAd7v2+QY5Il0XLyJ+1lMv2xnRtVYEsx+s+5bPZu5SIhT
         DDPw==
X-Forwarded-Encrypted: i=1; AL+hErHS1oHtx5gM8Me21he7WGS5WlbjwRAdv5nLg5i+K3QLEKowZox4iu3VnCqjBPyQx4e65uZjmSgTgGo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEbmSFNUM0NRjFFQ+WqYoK9ruEBix208MtfcEX/+OO6UGB6ogBP
	CaxeIrN0BQunVUCWQ5VuvZtz7xoaaTf0LWxx7LQ1gypNuzJVnkHFsNtGMNPieX+Mfhg/Plaor6y
	7wN0vYHCMSbD9O5QmVnUHfAVW4mkCDt2GpTkTXcx/
X-Gm-Gg: AZFdTZeSoQvdyYBJiJQZcgAyc/tL6cB+FwOUUJEstbRaSt6GouNWyvQMdO3KrvpXRoI
	vUUHF69izkgDjszcvavIvmDm2nKVlTfrzbmvj5N+VM1gQZeoUDUcd1+TDVGtN75JMsDq/8HaPru
	bzbXplgBHIzk7u+OZ7L1TCYE2gLY3Hv7q33epQOYl4H8fbqSyENxHGUmGScfjJGm/2DWdBZ4wsx
	pqhPXyKSSB5kye0aM28e/5WsJaTLM1qZ8QlGsqVZ6NXdnm0IIxi9zVZaqnnUZUNS0BrA/M74O/B
	LsWV/7jFQCWMh+D23hycCbicwBtmM+iMJtUTaZxfWXLNMDzoJs5jc+0uGCPfKDjD5xMdt+m1J1o
	q5+bmUDiSXDpcjHD6/0SkgwnQxcoT19AsQI2iWwqQ99evimCxe2wKZnJ6Xb7Z20VCk8/YU190b1
	7HT8wk++RcHF9JyQjzPT+o67pnAiNtUH4mSLCsDKH+H1lHxeZKC2Hh824mLktmH4tzL7ZImAV7k
	rLWSKLymECMC3ZmMqv9dvYiNo8Ay1iyjP2N
X-Received: by 2002:a5d:5d82:0:b0:493:f3f2:2241 with SMTP id
 ffacd0b85a97d-4d1e92857c1mr7194593f8f.23.1796427754097; Fri, 04 Dec 2026
 15:42:34 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204210253.215808-1-srinivas.eeda@oracle.com>
 <2026120508-duh-stole-5364@gregkh> <2026120528-operation-hangout-e1fd@gregkh>
In-Reply-To: <2026120528-operation-hangout-e1fd@gregkh>
From: Nick Desaulniers <ndesaulniers@google.com>
Date: Fri, 4 Dec 2026 15:42:23 -0800
X-Gm-Features: Aa3M54qMsIpXCL85b0Lzjdnq-7vo2X0aM4Cq7AQ_ZDC8ZnpR2PPYG8IpVjfjI7M
Message-ID: <CAKwvOdnysop8C30T69cpU3gqHy9CK766R7hetAeF+shY+xg9-w@mail.gmail.com>
Subject: Re: [PATCH] Documentation: embargoed-hardware-issues: remove Konrad
 from the document
To: Greg KH <gregkh@linuxfoundation.org>
Cc: Srinivas Eeda <srinivas.eeda@oracle.com>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Daniel Pereira <danielmaraboo@gmail.com>, Carlos Bilbao <carlos.bilbao@kernel.org>, 
	Avadhut Naik <avadhut.naik@amd.com>, Alex Shi <alexs@kernel.org>, 
	Yanteng Si <si.yanteng@linux.dev>, Dongliang Mu <dzm91@hust.edu.cn>, 
	Chen-Yu Yeh <chenyou910331@gmail.com>, Weijie Yuan <wy@wyuan.org>, 
	Todd Vierling <todd.vierling@oracle.com>, Will Deacon <will@kernel.org>, workflows@vger.kernel.org, 
	linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 3:27=E2=80=AFPM Greg KH <gregkh@linuxfoundation.org>=
 wrote:
>
> From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
>
> Konrad is no longer at Oracle, so remove him from the embargoed hardware
> document until someone else with kernel experience can be added from the
> company.
>
> Reported-by: Srinivas Eeda <srinivas.eeda@oracle.com>
> Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>

Trust is earned to be on this list.  Otherwise who exactly are we
reading into these issues?

Reviewed-by: Nick Desaulniers <ndesaulniers@google.com>

> ---
>  Documentation/process/embargoed-hardware-issues.rst           | 2 +-
>  .../translations/pt_BR/process/embargoed-hardware-issues.rst  | 4 ++--
>  .../translations/sp_SP/process/embargoed-hardware-issues.rst  | 2 +-
>  .../translations/zh_CN/process/embargoed-hardware-issues.rst  | 2 +-
>  .../translations/zh_TW/process/embargoed-hardware-issues.rst  | 2 +-
>  5 files changed, 6 insertions(+), 6 deletions(-)
>
> diff --git a/Documentation/process/embargoed-hardware-issues.rst b/Docume=
ntation/process/embargoed-hardware-issues.rst
> index 2c244a6d1463..70141a35336e 100644
> --- a/Documentation/process/embargoed-hardware-issues.rst
> +++ b/Documentation/process/embargoed-hardware-issues.rst
> @@ -302,7 +302,7 @@ an involved disclosed party. The current ambassadors =
list:
>
>    Canonical    John Johansen <john.johansen@canonical.com>
>    Debian       Ben Hutchings <ben@decadent.org.uk>
> -  Oracle       Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>
> +  Oracle
>    Red Hat      Josh Poimboeuf <jpoimboe@redhat.com>
>    SUSE         Jiri Kosina <jkosina@suse.cz>
>
> diff --git a/Documentation/translations/pt_BR/process/embargoed-hardware-=
issues.rst b/Documentation/translations/pt_BR/process/embargoed-hardware-is=
sues.rst
> index ae1fda0880cc..e4db834162db 100644
> --- a/Documentation/translations/pt_BR/process/embargoed-hardware-issues.=
rst
> +++ b/Documentation/translations/pt_BR/process/embargoed-hardware-issues.=
rst
> @@ -306,7 +306,7 @@ A lista atual de embaixadores:
>
>    Canonical     John Johansen <john.johansen@canonical.com>
>    Debian        Ben Hutchings <ben@decadent.org.uk>
> -  Oracle        Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>
> +  Oracle
>    Red Hat       Josh Poimboeuf <jpoimboe@redhat.com>
>    SUSE          Jiri Kosina <jkosina@suse.cz>
>
> @@ -359,4 +359,4 @@ adiciona =C3=A0 lista. Ap=C3=B3s a inscri=C3=A7=C3=A3=
o, o assinante receber=C3=A1 e-mails da lista d
>  e-mail que s=C3=A3o assinados com a chave PGP da lista ou com o certific=
ado S/MIME
>  da lista. O cliente de e-mail do assinante pode extrair a chave PGP ou o
>  certificado S/MIME da assinatura para que o assinante possa enviar e-mai=
ls
> -criptografados para a lista.
> \ No newline at end of file
> +criptografados para a lista.
> diff --git a/Documentation/translations/sp_SP/process/embargoed-hardware-=
issues.rst b/Documentation/translations/sp_SP/process/embargoed-hardware-is=
sues.rst
> index 7d4d694967c7..8625f8b019db 100644
> --- a/Documentation/translations/sp_SP/process/embargoed-hardware-issues.=
rst
> +++ b/Documentation/translations/sp_SP/process/embargoed-hardware-issues.=
rst
> @@ -281,7 +281,7 @@ revelada involucrada. La lista de embajadores actuale=
s:
>
>    Canonical    John Johansen <john.johansen@canonical.com>
>    Debian       Ben Hutchings <ben@decadent.org.uk>
> -  Oracle       Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>
> +  Oracle
>    Red Hat      Josh Poimboeuf <jpoimboe@redhat.com>
>    SUSE         Jiri Kosina <jkosina@suse.cz>
>
> diff --git a/Documentation/translations/zh_CN/process/embargoed-hardware-=
issues.rst b/Documentation/translations/zh_CN/process/embargoed-hardware-is=
sues.rst
> index c90ecb557811..edbb10a65fdf 100644
> --- a/Documentation/translations/zh_CN/process/embargoed-hardware-issues.=
rst
> +++ b/Documentation/translations/zh_CN/process/embargoed-hardware-issues.=
rst
> @@ -185,7 +185,7 @@ CVE=E5=88=86=E9=85=8D
>
>    Canonical    John Johansen <john.johansen@canonical.com>
>    Debian       Ben Hutchings <ben@decadent.org.uk>
> -  Oracle       Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>
> +  Oracle
>    Red Hat      Josh Poimboeuf <jpoimboe@redhat.com>
>    SUSE         Jiri Kosina <jkosina@suse.cz>
>
> diff --git a/Documentation/translations/zh_TW/process/embargoed-hardware-=
issues.rst b/Documentation/translations/zh_TW/process/embargoed-hardware-is=
sues.rst
> index 611247c816f4..a16e05d9800c 100644
> --- a/Documentation/translations/zh_TW/process/embargoed-hardware-issues.=
rst
> +++ b/Documentation/translations/zh_TW/process/embargoed-hardware-issues.=
rst
> @@ -222,7 +222,7 @@ CVE=E5=88=86=E9=85=8D
>
>    Canonical    John Johansen <john.johansen@canonical.com>
>    Debian       Ben Hutchings <ben@decadent.org.uk>
> -  Oracle       Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>
> +  Oracle
>    Red Hat      Josh Poimboeuf <jpoimboe@redhat.com>
>    SUSE         Jiri Kosina <jkosina@suse.cz>
>
> --
> 2.56.1
>


--=20
Thanks,
~Nick Desaulniers
