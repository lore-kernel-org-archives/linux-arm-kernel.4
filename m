Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB05F606A687
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 07:48:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SrSgMhMY;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eP7YfOPe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=JkNOP+18ovBRy6JG/nmhcda/hJXluU0j8Qho3j82HM8=; b=SrSgMhMYpS/+20
	VyYzCrvEqWk9P6ctCoQpccCvEejTrsDyx8ADCO0vSrY6PPiXL7fU3lJ4KhYrI6gtEBhcJV7VqD59O
	SBy6QzxzTiR6/a0UqFpRuGOEY1astvI43qVVmWJYUDDAyuDwstwJAzWtive0OTBGkAry7Iw3vVUqr
	SABfQvccHuIJZWqD5KBMfiOA5aCq/AkGDZX+1ctlF0YpoUjKGENNstjJgT+DOx4VNPd20KuhS5zLq
	FFO70WngoxchNh1veJVVUfu7adZorXQOyesmKTp8Vlczd7PikRv1aUg5Aics2cuJRTudfp2HoRri1
	pRNJaZ4eUfPPSQxvsfzA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0nN-00000006YZ9-2IOp;
	Mon, 14 Dec 2026 07:48:29 +0000
Received: from mail-qv1-xf2d.google.com ([2607:f8b0:4864:20::f2d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0nK-00000006YUn-2oyt
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 07:48:27 +0000
Received: by mail-qv1-xf2d.google.com with SMTP id 6a1803df08f44-921e822b7f1so37531976d6.3
        for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 23:48:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797234505; cv=none;
        d=google.com; s=arc-20260327;
        b=P9UbCWD0W0dJ3z7zq2E8OTKhrRqQvUaAMyFzkWNRC2PBeOY6/VswsfWwgpZumbCsQ0
         YQt6lPJYWhWuyrqdobgagVFzJs0Q95pJHs53zgAM1IQ7LujYMLsR5/E7o6b4mRGlY40S
         9tKIzYEQUMN3Qzqz99tazzJsfJT4ej/XDmG6TtRvFFog1kVajLNpxxqbLiv/3WBrXorO
         X1q5E2JI/JTyoOql94R+HBGBVZjNVutZIkwYx3W7uIwIDm510qgCPeWU1W9LBphDhxtE
         3m+U5hjJ47UOfeg160DMbK3ZuO/3zlu6LsQIUyDDOlejZhTTpByoE6OWqFGeOnWSCR9H
         tE3g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=JkNOP+18ovBRy6JG/nmhcda/hJXluU0j8Qho3j82HM8=;
        fh=fXU75Hawebmb0lg3wwODvyR9EaNpQ0piZ0tWH/Vw1cQ=;
        b=BEeV+eeglPDk7/629k7Ej64HGySPRNgr2T6mO+jfvASIOl4/gnvZeW1iEvQfysPlhK
         D+yHQ4V/zOkIHI5F6tuw/ee5BhINDBVN+DRBvAe5x1Urfp8Y4qWWpncigx7XVuVZIxVL
         jm2pxbC6jw1qmMZv5fCbWC0xse3XwATpawIKPBoNhfp0kc79+YbWMmBG6KkNhu/fakP8
         jw0vhKOCSIHgd+sPOrEKncT0YxQdvkP7QXUn/Iq1OAfG+WoTbDga7FL8Y0Hrlp4cIz7Z
         xX/Ctxsp4XsKqRWnoulcVJwCEosOR3G+Ij2jiJDBQUTZkkyUxGmPqCKNR/cyrc/6vfPR
         I9hQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797234505; x=1797839305; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JkNOP+18ovBRy6JG/nmhcda/hJXluU0j8Qho3j82HM8=;
        b=eP7YfOPeGwKE1oqtyDm2qzKPsz6ts50l7GU1lo5yl83dPHT0tu9WrAG1/VJXXHmb2f
         Cmqk5VvUWpsAQ3bmsxnJVKXQ3El0biwF1BfnamRcI3/dWblVZ8+O/vxzQM2GPmgDQHRS
         lqSJmIC2HCd6cktKnW0X5zeygUoBd0BuWF2LCQa7fzvSCb5UMKGQm+CVgzlcVyInzTmB
         vgL442KgQzQb+xHBGsS1e0n21MaNdw0gs5Lwbgj+VFXTrHEn/mXkCV5Y7qCWhCvEA9cC
         ME7MVXr7NyOEik3LgDZC6LDeLwPUld5/eayVGTAn1MllHTLHjyxzUOrGKRAviJsxSSbM
         QJRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797234505; x=1797839305;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JkNOP+18ovBRy6JG/nmhcda/hJXluU0j8Qho3j82HM8=;
        b=iJfNWYBIYVJr4ZYUe9R5kHairYUOl+CATXsQN+vP6QiLTCFWlfwEjg+Kd0AM73VydU
         Bu4SiveURT6ovSb56aCiL6M6D+Yk2ONf1tgWtZ4gM9W48glcianSZCcPu2U6mogp6/k+
         Yfz2E2N/XHl2C9gg0k4gQqSIaVytV1NcgKWo75UIpBIIQglhPKlqmWehcsDurMAmpTat
         7luk+vB8V1vt4dZkG9K/qAjfZWm50HDCpFM0EGzFV3DvHCNNCNHeMs5nL54U19F7ZV6g
         25pnB0t5Sdr1XUP4kW6XWX9XI/6CZfSqmsFHiRxsNs+Yx4sU+Nzb8d/yr4w8bpNBwjph
         noAg==
X-Forwarded-Encrypted: i=1; AL+hErFzFa7vhJ/Olapta/SKGfaMeueJAiCb692iCqVzwmrGA7G6pcqS4fGpMur7RZjiRcoy8l0yIgS3ZhXQKATFGU2u@lists.infradead.org
X-Gm-Message-State: AB4q+uHFkbOQH7rSJUT87T6L1zrKL7yGp6OOJaXSzwH9TSGDzKTnrVfE
	NubMUApE3oJvg5trYx1q1iArnwPhpecxUF5sBzpa1DyeQ/blFj0JNNsA7Yt7Ca4QF9+PdjarODB
	Wl/8qZd/0g3AlanEwd6whOfqSEo+vFqI=
X-Gm-Gg: AZFdTZfEA5TE35tBSgknOLShw50iEDl2ZGmYTwrrArtdtcBQn2IexaPa/nZv0MFjwMm
	T9m5n+bqUKlMip387K32r6Hsgp2m2R4ZxwlmqF2ab43Gar9jXBOT2d8CHkwuY9Z/YTKpuAWTA3X
	AcWk6zaVnINDJ7bBWa5aJq+LWiiWdDTDs+mkoe6D6FUeyfDSuctOzxB7HJE5QqfrZoH8/vyd1n1
	6kj2z+ttBSXa/xM6bxLddn5zE5JcXox/rj/BETHFDSxJVbNiJpJxu/biCXQ5duPcnz6ai8QeFSy
	mA71rfjgL9SkYhKJjwMPhWAsIIRE/JijEY4ErPMVXw1gtYwxAgd0RqFLwQB11zPUG8Y9ogPY9/5
	6BztBjrrb0IPf2F2kBadR0qnSbf52cN0fJpO1j8vqCUylWNY9cmcP74hqUA==
X-Received: by 2002:ad4:4eaf:0:b0:921:d6f3:2a91 with SMTP id
 6a1803df08f44-923f5d15c94mr112988006d6.6.1797234504725; Sun, 13 Dec 2026
 23:48:24 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261210123421.2340826-1-zxyan0222@gmail.com> <20261213112220.533100-1-cyyzero16@gmail.com>
In-Reply-To: <20261213112220.533100-1-cyyzero16@gmail.com>
From: zhu xin <zxyan0222@gmail.com>
Date: Mon, 14 Dec 2026 15:48:14 +0800
X-Gm-Features: Aa3M54oguiG3gEeJhs-cQ7zrWpd0tmsPrkFK7Zq7ejWoCMarnyeSNIq29k4325U
Message-ID: <CAP7veTJmm+sB-K1FMiUmmNgK3jea4oVFg6qHE_rs7qFiTDfxOA@mail.gmail.com>
Subject: Re: [RFC net-next 0/3] ptp: zero-syscall PHC time read via
 shared-memory mmap
To: Yiyang Chen <cyyzero16@gmail.com>
Cc: alexandre.torgue@foss.st.com, andrew+netdev@lunn.ch, chenhuacai@kernel.org, 
	corbet@lwn.net, davem@davemloft.net, edumazet@kernel.org, jstultz@google.com, 
	kuba@kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com, 
	maxime.chevallier@bootlin.com, mcoquelin.stm32@gmail.com, mlichvar@redhat.com, 
	mohd.anwar@oss.qualcomm.com, netdev@vger.kernel.org, pabeni@redhat.com, 
	rdunlap@infradead.org, richardcochran@gmail.com, rmk+kernel@armlinux.org.uk, 
	sboyd@kernel.org, skhan@linuxfoundation.org, tglx@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_234826_731308_1FE81476 
X-CRM114-Status: GOOD (  28.44  )
X-Spam-Score: -0.8 (/)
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
X-Spam-Status: No, score=-2.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

 Hi Yiyang,

Thanks for the detailed and very helpful feedback.

> One of the challenges I encountered was the relative frequency
> offset between the PHC and the system counter.

You are absolutely right.  The mmap scheme interpolates assuming the
PHC and the system counter advance at the same rate, which is not
true.

> Whether the existing auxiliary POSIX clock infrastructure in
> mainline could be a good fit for this use case.

I agree it is the right approach.  It reuses the existing timekeeping
and clock_adjtime() infrastructure, phc2sys can steer it to the PHC
with both phase and frequency correction (no discontinuity), and
applications read it via vDSO with no syscall.  I verified this on an
arm64 board: CLOCK_AUX0 reads at ~44 ns via vDSO, and clock_adjtime()
with ADJ_FREQUENCY / ADJ_OFFSET / ADJ_SETOFFSET all work.

So the shared-memory mmap ABI proposed in this RFC is not needed and
I will not pursue it further.

Thanks again for pointing me in the right direction.

Regards,
Zxyan

On Sun, Dec 13, 2026 at 7:22=E2=80=AFPM Yiyang Chen <cyyzero16@gmail.com> w=
rote:
>
> Hi Zxyan,
>
> Interestingly, I have been exploring a very similar approach at
> work and ended up implementing a shared-memory-based solution
> for fast PHC reads.
>
> > - Is the fixed 10 ms default refresh period sensible, or should it be
> >   derived from the PHC/counter drift?
>
> One of the challenges I encountered was the relative frequency
> offset between the PHC and the system counter. While periodically
> refreshing the base timestamp helps limit the extrapolation error,
> it does not compensate for the frequency offset itself.
>
> This may introduce time discontinuities when the base timestamp
> is refreshed, resulting in either forward or backward jumps even
> when the PHC itself advances continuously.
>
> Similar to the current proposal, my implementation does not
> compensate for the relative frequency offset either, as the small
> discontinuities introduced by each refresh are acceptable for our
> internal use case. However, for a general-purpose interface in the
> Linux kernel, I think this is an issue that needs to be addressed.
>
> I suspect that addressing this properly would require some form of
> frequency estimation and clock discipline, which might introduce
> considerable complexity if implemented in the kernel.
>
> This made me wonder whether the existing auxiliary POSIX clock
> infrastructure in mainline could be a good fit for this use case.
>
> Auxiliary clocks provide independently adjustable software clocks
> with vDSO support for fast userspace reads. With the auxiliary clock
> support in phc2sys, an auxiliary clock could be synchronized to the
> PHC through both phase and frequency adjustments, while applications
> could read the synchronized clock without a syscall.
>
> It seems that this approach could achieve similar goals by reusing
> the existing timekeeping and clock synchronization infrastructure.
>
> Thanks,
> Yiyang

