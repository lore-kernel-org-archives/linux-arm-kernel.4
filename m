Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F2A5606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 15:15:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DGY5h3Ye;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=XQ6wWO4E
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=h8E8cIN0gpCE8CcxPIdNvuE1+bC4Zxah5yrBKTYWoY0=; b=DGY5h3YeFJy9Xs
	6eJBdKbGP0UPUKd/+g7nPHrG5TEFRngsEQ4iuyEHK7+g6M8NaLA9ax6eFV7YH98GvYiQM8rAZW+66
	vRhfotOQRZtbpEKsTo9dDaVhZu27AjcevEZN4YFLpkS/KDKhOryDz+Q1qD4YyO5SR3/5WsBxzJmCZ
	3ztNhmDSx00m7vdsnrwY+PnNm16uxDJPiICm4A5Uhv3KaJG7QJU52QbiaU8+JGl0WaxRCCKaBzNiG
	mKr/n/mhC6+XAdJpvNj8pwY72h0qjE++juWMpXZM5qlgrd3yTgzXIm8DD9BwrT0QBCDT1UV49Oo2V
	gTwImDngONgM/B0mshsg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7le-000000080LZ-2bCc;
	Mon, 14 Dec 2026 15:15:10 +0000
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7lb-000000080Ky-3m2O
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 15:15:09 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797261305;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=h8E8cIN0gpCE8CcxPIdNvuE1+bC4Zxah5yrBKTYWoY0=;
	b=XQ6wWO4EeSuj4Scyivn09GaHQT5eRJ8chxTzb/ZuYyD7jSvYPDBffcsAewBZjF89QQg5ce
	mLe2gR5fHTv9xjxjhOTlyrbBHUstNR2Qbm8U8s1WNoU8uYMeIeNsooTuOBSSAkWrYm1nZJ
	rC7TU+WVUVa386M+EZ7Clt8jh0kCeGw=
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com
 [74.125.82.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-359-e-XPIzB3NSaXGRp_tspDjA-1; Mon, 14 Dec 2026 15:15:02 +0000
X-MC-Unique: e-XPIzB3NSaXGRp_tspDjA-1
X-Mimecast-MFC-AGG-ID: e-XPIzB3NSaXGRp_tspDjA_1797261302
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b5d5f27b91so4050735c88.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 07:15:02 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797261301; x=1797866101;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h8E8cIN0gpCE8CcxPIdNvuE1+bC4Zxah5yrBKTYWoY0=;
        b=wFbd5pur5KJs5x7mODG6SECRuoHBEY0ABXPUpHQjXKJLYXhoNx9lt8UNyvECEx+8rK
         rZEB5HgnBTELW/w0fMAgf5q3yeOlZRGVMSochvL7e7CW4/JRCpgsuo2fel2b1NRnSG8p
         WgUAW73h4HDRh2XmI+iqGFaIXyH2knBoEz69rrlj0l9rsbUpkZf4bdB4jBkRGBLfb1gn
         yan+sgz5IcXwnM8CZGXUnR7VJ3ghrEuoVUl0T0XtXzN/btlkoyDgWqXMEXtG5mXwggU2
         f9pQj/jVLA4loGjTmEohzHKijXLtt/NSlNSDtVYw3pUkmql933Ka8Wae1d6kS2O5nszr
         pFGw==
X-Forwarded-Encrypted: i=1; AL+hErFdU+O2uipWLQRXNPm1/DOcJzdM5qc6xL9FXAtuHDFKfHfm69Nlk5B0i0crwBHrJo3YGp6BhqSFi+lkVwBDEz+u@lists.infradead.org
X-Gm-Message-State: AB4q+uFTw2UeQrLINJHThZoqAcTiqpW+6DU0jNl8sv0uoTi1CveqIqPb
	+UW4+xrZCRDWPuxwlmOtQ4tIXPCgXVl2HWBisE/32U4Qwozqm0efIl+W4C3GZZGWhj1PD52dqHO
	25RGyOPkRdrG28Zbfi8V1L9iJzYjYVeDURcI8fRXlqK69nlM5QTfSJRoLl8PDNEZatOlHX5da7i
	f5qLCK14fQTus5YxMRbdkHZkhLh+QsGn4SUcqg2BgqUUTlimPWYRY=
X-Gm-Gg: AZFdTZc61gn+dKNdI37/McJjt41VbI/eS7VwPuJGccW/euCHpcMdBSfaDHV6M72/3Uv
	Iug2rG3KScOO3StnI8ARtyjratYaWp5LsVHNQHhWPqaKTHEw0FFFlMtE6flJ+5QbpUa160OuYju
	n9H9hGBDPxZJXaviJgIeLPnM4Osx4dqZXhkuW0ti8EPjyA9x1RU+QMR5WD194EucuNjr8=
X-Received: by 2002:a05:7301:1f01:b0:389:ab49:60cf with SMTP id 5a478bee46e88-389fc98a332mr7166522eec.30.1797261301525;
        Mon, 14 Dec 2026 07:15:01 -0800 (PST)
X-Received: by 2002:a05:7301:1f01:b0:389:ab49:60cf with SMTP id
 5a478bee46e88-389fc98a332mr7166503eec.30.1797261300839; Mon, 14 Dec 2026
 07:15:00 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <CAL2CeByu46f48j8O9=237fvhpPUCsKjOZkFuuHU3xrr3wVF5Eg@mail.gmail.com>
 <20261126161526.1745191-1-jhladky@redhat.com> <179717324358.1220243.9439684244441016182.b4-ty@kernel.org>
In-Reply-To: <179717324358.1220243.9439684244441016182.b4-ty@kernel.org>
From: Jirka Hladky <jhladky@redhat.com>
Date: Mon, 14 Dec 2026 16:14:47 +0100
X-Gm-Features: Aa3M54riM25WzMuux-k3CjEZccVusbkHAezp6Zm0D-4S3bUtyPc8zGDy-RLaKiA
Message-ID: <CAE4VaGDYcAWRrBbmdTJU=hduJ0XNgY0y1aqp6aMR=XwY59Tbgw@mail.gmail.com>
Subject: Re: [PATCH v4] arm64: clear_user: keep alignment padding out of the
 zeroing loop
To: Will Deacon <will@kernel.org>
Cc: catalin.marinas@arm.com, mark.rutland@arm.com, kernel-team@android.com, 
	kristina.martsenko@arm.com, luyang@redhat.com, dockseed@proton.me, 
	jmario@redhat.com, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: TgrOaxKY9GGYin_TgSATsoe03L_R_r9x79hb7nljiNg_1797261302
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_071508_009102_7FC04C6A 
X-CRM114-Status: UNSURE (   9.36  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.8 (--)
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 13, 2026 at 9:16=E2=80=AFPM Will Deacon <will@kernel.org> wrote=
:
>
> On Thu, 26 Nov 2026 17:15:26 +0100, Jirka Hladky wrote:
> > Commit fe59e0358d9b ("arm64: lib: Use MOPS for usercopy routines")
> > restructured __arch_clear_user() and moved the loop alignment inside
> > the function. In doing so, the loop label ended up in front of its
> > own alignment directive:
> >
> >       1:      .p2align 4
> >       USER(9f, sttr   xzr, [x0])
> >       add     x0, x0, #8
> >       subs    x1, x1, #8
> >       b.hi    1b
> >
> > [...]
>
> Applied to arm64 (for-next/misc), thanks!
>
Thanks, Will! Glad to see it picked up, looking forward to the stable backp=
orts.

