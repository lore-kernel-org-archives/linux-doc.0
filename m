Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796765833;
	b=KPoHBaWg+iI5DgakLaK1TXjdKVagBvpNSmnFVGS5F/ZvXMOIQe6MbLEhYdjS1eUy80Tb
	 v5pXheCKtZPZ8YAq9rCG9dw5t3TPUZrF01A61ZKNeJMbB+97aFaPxnOdWvN2QlmRIt9fo
	 osTEGMSCxcSgMzp/dEo/lwqwXJYJ82sAAdB3TkV4H6d/r04ytjkR+FE/uilYPNb3Wzq8I
	 Vr/M70RDFdy7sumf3lUIvvl2QjDdgE5KRUKak+ebe/YdFz85kep7Eet/cfcLsBrFyTuOY
	 4UGjdX1DbLvH+4F3gEmWK6efBEj8j+DDoWGDXkQqkT+7hBRLyP9NTpUUWkEL391kkrw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765833;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=odFdfWFJPpjP5V//7IIK9DtkfjCud4qL3Gwk4JyPrKY=;
	b=qOR5R2yJzxjZONA6980Ofrk5MRVbBqZw2oF58brXnb6NQXHTsMcpOJDvaKCjkNFqYHrv
	 Zk/BRqb7kURmuHEhqmuv9KNh7+AbkLObRs9qHYFFUMkIs7zNLNOSnXbultTb6c6vZr9K+
	 xmVDaNGhwXhh2XFj5MvVlY6ucHX9qdlUXQhuq4vSuuqynh51VIGCjoGmagdU2lkdLLgO1
	 bRDvRRItiEPBH04Oy94NA+2ZRlKOR3mrZK8301LGIhfc2nF6ou/q3Rf6IW1VYlk9io7cS
	 WJpogIWBWRDNZ+CWuyBgaEBDxExnfiy4OJDS89n7mU85I4xbgNqNduIJbUhZvGxK76Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b="IyPLt/Xk";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 162D1606A335
	for <linux-doc@vger.kernel.org>; Tue,  8 Dec 2026 21:37:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 162D1606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=IyPLt/Xk
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f3f8e00920so1476325ad.1
        for <linux-doc@vger.kernel.org>; Tue, 08 Dec 2026 13:37:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796765832; cv=none;
        d=google.com; s=arc-20260327;
        b=E55qcCkMyv6aAHI9cr5tIAY/hPLIq7X2gIxwf2lSb8THEbwPzr7W5wvO4SeBbRjN/t
         7XQO04hX9TyY/TFthA0IfUKksnkLNPkh2oeyllQ25dRzNpdAQcakQ6CzbtU5Y4fGt7x2
         IKWH2OvShh9ffg2GVFYSm4+wDUA5bz+X6MEG1Gk7fdmtpze5Yp4aF5u+GLpcOhBDHbD6
         eq4MKSW9AHNUVg1q2hKBCVwhCU1qkzPEbLJ/Q2xTaSYq+0cXGCWUNns7yNAJtWsEmw5k
         VhExXftlHyLqPJxhY27s9aWJSHO73S7/BBMvYMW+e+EWG/FVQRoDfCU1dA5fNQC8KE3z
         WMwA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=odFdfWFJPpjP5V//7IIK9DtkfjCud4qL3Gwk4JyPrKY=;
        fh=lX5osm0DvTflvGTWUynTmUrbyB8WhqylCa77tzo5j7g=;
        b=U0F86PaSEhcAzdqveBbHeOBd4mdB10YK31Tthh4OsV7GhJQs/VEkERPMZuvCic+8Nk
         4zFNDPfYwPohTo42bCFN4dGSkv2zZ2ZFtZCzZqwiwE3tFTM/pPbDGVp2i3/EQSWo50FA
         9sFJIWVpVGWpimposcpdBK5HPXyEI77iqc4cN6L/uWulk3kBUlnHky1Oh11AmzmGYvN5
         2zaP4rv1DW36a+ywjU6u8GSRcdch29BpvL5bwx2Q5SkFLxhAjMpV177d1fMfFK29mXbj
         H4ALBSENZwbAud5uiSjo/FjSVGeTSy/YWJfotu5RkZjlWHZRhbZm3Lfv/8lBxUVL2kbv
         HQMw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796765832; x=1797370632; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=odFdfWFJPpjP5V//7IIK9DtkfjCud4qL3Gwk4JyPrKY=;
        b=IyPLt/XkbFncc3z5CqaiXhMaoLvcXYfSaeJ+5FwLNgP1bHOMA/hSndNmNax9RYzl/t
         IvTf1x37vV5tnpfTuCHKzY7AilyS+4ymUp4pTiLmGFFOWNIzNGX8ENnio6p9f6OInsKi
         jdHGc5OJ6ShJe1+vQhB5DdQ9hiLtuKc6Ui7KEKcPMh8k4slVeNrzvobKkPr0ix9B9Y/y
         mUlyMXnnAmoe6qFrxon7a5Av4j1bCBIbNZw+5DTMbIdrDtvFeWyM3WVsxwWRJ7b2TgAX
         YvtEqkcyxhLPZtklb/TzFkYR4KJ9FZjxHk7OFFCj15dj0LsR5RARK8oOiO2OudynQADO
         BtJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796765832; x=1797370632;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=odFdfWFJPpjP5V//7IIK9DtkfjCud4qL3Gwk4JyPrKY=;
        b=OwDLae1KH6qVpqtPK3D0R8f1FT88UY6wkAjOGO3zGsX1w8wQ2RAmmtmdpB0LNhMPLa
         YUw6xGgmDuNSjbjxvbAx+TeJw7KSJwIxepNus/6iy//j1dgAKqBcgsVdDWChPPy8HCi+
         R0urcyCL4MkXripgtIcpfWjOi288InpNW0HywDtzbOHERTFt2TabBxnfxrhXGp9dpJKx
         qa1DGNDtN8o+/G8PpudHsxpZHOUGYi3+dyJDTrThmM8xavTl2ZEGBQQQ8Kd9hbf2klwl
         vpBWOgdjr2s2rDaTwZqFXrJFmCg3FifqVgAlxd+RCgF4YyXPUOXcIf7TCtLEnBbp2ciO
         nxTQ==
X-Forwarded-Encrypted: i=1; AL+hErFs1SAEFV+zKOWu+hvYp2jxzlh47jdiVf56Im93qIzabFwOAB/ooMu+VCd87HCUjVJt4Y/ordyITcE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFNjs+3jXjp+UrKargtiEwmR1DE+4HIW2Xy/KOHHKQsOvXtUjKI
	sNUS5M0bIOGiT0dcaJUD6UjX1Byx5vEk7Af1Ua4QWmSqr0NMnS1I32OkuGx2C/vNA2019BsMohp
	DU9ICig6kbcagdeMspbBre6GpjKOxui9x4N1ufB+p
X-Gm-Gg: AZFdTZc0Vepc+yazft0NZEp8uGMIjeV3hkA4aqf8q5ekMO6nbU8l0AL7M/v8iE6sGjj
	jD7UgAvJZCDDLlkr5lSxXyUXKyZLsGAh5l7ARxhGDpF05PkqfxjmajtVu7WV92TcQQnnvu661SN
	efrHz6xPcsOR2BQ/NffwMUOKDv4wfu1kIdsvvGD2in5yaa//XcUYR0aUJWHthXoOBPmFzM4dzAb
	gDnxTT8kjjg0angDpLBqySosJO0cL6bme+ZG1AkTzPzmnwfrdYN7sJzSnYLHwb3Ri5bussA4C77
	s3C5k03Hl454Zbo4Ef4DWU/vQ64MDUpfp3rM1mVUvPG+R+A8v6po9zucFeuHoRyEVtU+BPLcW0D
	D8dEnrn3ka9nqvQe1fINNaX44WZzP1F9AM0XC7/rVQ6Zax1aqQ/WgFhPTxF6UnBD1PPw2
X-Received: by 2002:a17:902:f291:b0:2f3:ff8d:10fa with SMTP id
 d9443c01a7336-2f42c58b877mr3098845ad.36.1796765832386; Tue, 08 Dec 2026
 13:37:12 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207144609.401439-1-roberto.sassu@huaweicloud.com>
 <20261207145329.405000-1-roberto.sassu@huaweicloud.com> <20261207145329.405000-9-roberto.sassu@huaweicloud.com>
In-Reply-To: <20261207145329.405000-9-roberto.sassu@huaweicloud.com>
From: Paul Moore <paul@paul-moore.com>
Date: Tue, 8 Dec 2026 16:37:00 -0500
X-Gm-Features: Aa3M54oQWLI2kT0fA5VcihjQJeV0x059coQjZHZFc4LAXIQBXjbZ8lO2rGtbJwo
Message-ID: <CAHC9VhQYLnBMFKHxnc29sOuMXbujCHX=v4UXx3nF0nB9iiT3Yw@mail.gmail.com>
Subject: Re: [PATCH v7 11/20] digest_cache: Populate the digest cache from a
 digest list
To: Roberto Sassu <roberto.sassu@huaweicloud.com>
Cc: corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org, 
	viro@zeniv.linux.org.uk, brauner@kernel.org, jack@suse.cz, mcgrof@kernel.org, 
	petr.pavlu@suse.com, da.gomez@kernel.org, samitolvanen@google.com, 
	atomlin@atomlin.com, akpm@linux-foundation.org, wufan@kernel.org, 
	jmorris@namei.org, serge@hallyn.com, stephen.smalley.work@gmail.com, 
	omosnacek@gmail.com, mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-modules@vger.kernel.org, linux-security-module@vger.kernel.org, 
	selinux@vger.kernel.org, linux-kselftest@vger.kernel.org, bpf@vger.kernel.org, 
	zohar@linux.ibm.com, dmitry.kasatkin@gmail.com, eric.snowberg@oracle.com, 
	linux-integrity@vger.kernel.org, pbrobinson@gmail.com, zbyszek@in.waw.pl, 
	hch@lst.de, mjg59@srcf.ucam.org, pmatilai@redhat.com, jannh@google.com, 
	dhowells@redhat.com, jikos@kernel.org, mkoutny@suse.com, petr.vorel@gmail.com, 
	lennart@poettering.net, kgold@linux.ibm.com, linux@weissschuh.net, 
	Roberto Sassu <roberto.sassu@huawei.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 10:01=E2=80=AFAM Roberto Sassu
<roberto.sassu@huaweicloud.com> wrote:
> From: Roberto Sassu <roberto.sassu@huawei.com>
>
> Introduce digest_cache_populate() to populate the digest cache from a
> digest list. Call it from digest_cache_init() if the inode is a regular
> file.
>
> It opens the file, adds a file/digest_cache pair to the digest_cache_file=
s
> xarray, so that digest_cache_from_file() can retrieve the digest cache fr=
om
> the file, and schedules a work to read the content (with new file type
> READING_DIGEST_LIST, so that it can be mapped to a new hook in IMA; for n=
ow
> handle it in SELinux and IPE). Scheduling a work solves the problem of
> kernel_read_file() returning -EINTR.
>
> Once the work is done, this function removes the file/digest cache pair
> from the xarray, calls digest_cache_strip_modsig() to strip a module-styl=
e
> appended signature, if present, and finally calls
> digest_cache_parse_digest_list() to parse the data.
>
> digest_cache_strip_modsig() does not verify the signature, it just preven=
ts
> parsing from failing due to the unexpected data. Data verification alread=
y
> occurred during the kernel_read_file() call.
>
> The -ENOMEM, -ETXTBSY, -EBUSY, -EAGAIN, -EINTR and -ENOKEY errors are
> considered transient and cause the INVALID_CLEAR flag to be set in the
> digest cache, so that dig_owner is replaced at the next
> digest_cache_create() call. The remaining errors are considered permanent
> and cause INVALID_KEEP to be set, so that dig_owner is kept in the inode
> mark and the population is not retried.
>
> Signed-off-by: Roberto Sassu <roberto.sassu@huawei.com>
> ---
>  fs/digest_cache/Makefile         |   2 +-
>  fs/digest_cache/internal.h       |  26 ++++++
>  fs/digest_cache/main.c           |  37 +++++++++
>  fs/digest_cache/modsig.c         |  67 ++++++++++++++++
>  fs/digest_cache/populate.c       | 131 +++++++++++++++++++++++++++++++
>  include/linux/kernel_read_file.h |   1 +
>  security/ipe/hooks.c             |   4 +
>  security/selinux/hooks.c         |   4 +-
>  8 files changed, 269 insertions(+), 3 deletions(-)
>  create mode 100644 fs/digest_cache/modsig.c
>  create mode 100644 fs/digest_cache/populate.c

...

> diff --git a/security/selinux/hooks.c b/security/selinux/hooks.c
> index 3f4a6ddee322..f294a47586e9 100644
> --- a/security/selinux/hooks.c
> +++ b/security/selinux/hooks.c
> @@ -4528,7 +4528,7 @@ static int selinux_kernel_read_file(struct file *fi=
le,
>  {
>         int rc =3D 0;
>
> -       BUILD_BUG_ON_MSG(READING_MAX_ID > 8,
> +       BUILD_BUG_ON_MSG(READING_MAX_ID > 9,
>                          "New kernel_read_file_id introduced; update SELi=
nux!");
>
>         switch (id) {
> @@ -4565,7 +4565,7 @@ static int selinux_kernel_load_data(enum kernel_loa=
d_data_id id, bool contents)
>  {
>         int rc =3D 0;
>
> -       BUILD_BUG_ON_MSG(LOADING_MAX_ID > 8,
> +       BUILD_BUG_ON_MSG(LOADING_MAX_ID > 9,
>                          "New kernel_load_data_id introduced; update SELi=
nux!");
>
>         switch (id) {

Instead of just bumping the BUILD_BUG_ON_MSG() test, we should add a
READING_DIGEST_LIST case to both selinux_kernel_read_file() and
selinux_kernel_load_data().  In both cases the code would be just
three lines, looking something like this:

  case READING_DIGEST_LIST:
    rc =3D selinux_kernel_load_file_file(file, SYSTEM__DIGEST_LIST);
    break;

... you would also need to add the "digest_list" permission to the
system object class, but that's a one-liner in
security/selinux/include/classmap.h:

  { "system",
    { "ipc_info", ..., "digest_list", NULL } },

--=20
paul-moore.com
