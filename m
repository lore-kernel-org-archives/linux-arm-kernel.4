Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F3FA606A330
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 15:58:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lWTSh/G7;
	dkim=pass (2048-bit key) header.d=tomeuvizoso.net header.i=@tomeuvizoso.net header.a=rsa-sha256 header.s=google header.b=a2x8MVfi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=h73f9aEw+lLquwUtAZ2q9x/SMIeJ6lNhk+S3JtxMcSw=; b=lWTSh/G7QohTCK
	SG/fm6bJLe9cIfeMPErxWitNLKV2OSimJdwkqIiaTxyA30w+4sWJwB1ld2wOwz6G0NWMHL9AOu0Hp
	a3Jb6WdwgyZZJBTtTBuos9r8Rk+lphffsFflOh3DI6Q/elkYoMtBEoscnDqRoVUAsIkiUOkpSM7+h
	aHOMdM9Vxmy1hgzJrM8nZwN88Og8r/k4Cfl4hXOtWRcuJLUdsaCSI7I0SPRq2rvphsUGU0iRjJV45
	zmosKlQMfbo6ldI0F79qpgi4oMOAIn+iUNdFDXUfn+nxSxHylsCdRDNzDTb0X4WsZ3sugVMAvEQwg
	EJXjou2/qxOs6edD+Uww==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZVg1-00000000qbq-3FJm;
	Fri, 04 Dec 2026 15:58:25 +0000
Received: from mail-qt1-x82f.google.com ([2607:f8b0:4864:20::82f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZVfy-00000000qaD-0jUV
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 15:58:24 +0000
Received: by mail-qt1-x82f.google.com with SMTP id d75a77b69052e-55d03bfd477so10355921cf.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 07:58:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796399897; cv=none;
        d=google.com; s=arc-20260327;
        b=gbh+EP21DUZ6AOBAa1hUswgJSAwSQ4DlbCi0oRyvT3FBLv6V2yXgpRhRThc6FQ+lPz
         H1YTzRoFgOHbHk8584EADVKQE7PiKI+vLvXAlb5/lsqKQEjCiA+lqUXyBNwoFPyVszdZ
         T9A+G6uT9k1OW69u65+o/DI5A6BYB56TprU+ywMdQdr4h89fRfAMMNijG8oPoMsKcbFy
         WbT1Nxcs1P7u7ZBj5mq875GGWpEt6a9AwEgCBdw0hUZA8Rok3/ADZMuSFpBQFLsPt6kq
         VnT5+UBWeqQjphPuHvKsBkUcFoQ32Nw9b4yMvkqdOuNPLaoxw0Q9jF9Zk7dXVrobNZ9A
         ZiqA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=h73f9aEw+lLquwUtAZ2q9x/SMIeJ6lNhk+S3JtxMcSw=;
        fh=1O5AgtIpCfJvOhEtjiFMGREScnKnljlt33/4uNXcf+8=;
        b=QKe/Ymko62iwq3fxf4sr4O9+ScK8lnfQxs0eUH/1UEL5rZxQR+t7aTtD/XJqCBgJqM
         ADPl7mW+cmv4fITss4A7n8pvEijUyVou5UH6JhJ0Gv3R24QfR70pocEIOopoy8S3u5rn
         mdYq9zuUTDxxDug4K9FsrgrC6ax7FGcZ5eUxLXqy9uy8UvuFqsEAFzhzDf71rfMCuH4Q
         zvm0+9ljhCjRUneTvXg/SH0hQwFiqynXE1EoKc+D+j2tZTAgpXku7ZJPqhLoL/uU9cx/
         LOjOCOBSx04Q3F3cqAX7M8YXxBvDmPbUSDrD8pTH/mnWfX8xgUb0KuyWHox/n2dx6Kyf
         gGtQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tomeuvizoso.net; s=google; t=1796399897; x=1797004697; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=h73f9aEw+lLquwUtAZ2q9x/SMIeJ6lNhk+S3JtxMcSw=;
        b=a2x8MVfiNOCVYmY+v7/awFp2sRaLkg8VhXtV3kIqcgPMxBTLbv39HcfJTxSFKzG0KI
         MkpXz3zk3sJRO487tBiwGHHW8677zDsA/4PvwljXSE1C6hFl2LcsSbd+xhEcwABqh435
         ccZB5w4hp56OYfWTHJBRN1T6qMT87YIkXYYOdt3/rkHqeMVsIyqfiagme/RM2x3H2v0V
         kcTBng5fALNxktjN0Xa8aur/Z4/WA2jc8gOp8IcIss6Gc5thEGKg0kQRUMIfqgBvFIRx
         XA49U/kU9kyBdpZglO3RT+EjkbBJq0mnhTiknkmd3jgsnX8JixrFKZHRnMX7yogOd+Fv
         117g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796399897; x=1797004697;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h73f9aEw+lLquwUtAZ2q9x/SMIeJ6lNhk+S3JtxMcSw=;
        b=Iar1EnAtrxyOxI+G1280KAc9197rUOLnHA2coF+2bHSnwKI21ZSYARqgaqizoQRk9f
         kSF2+XVbtblEx29ODV2Nrv58a61UH47in9vks/7Zplrb4JaNCA+3NK/3eVmqBUzOK9ZC
         gDE2Qvm4vYKKni1PC1zOkHeymazyRAjjBLwsp0FaiTyaJLCzJbQuZv6VC+BhyTKLlO43
         dYtDfu1pSOBWUTuHvaA19TXLrYT59Oasr0ddxm9EhgHuRE2rfM7Sv//b76Q/SWc1N4eJ
         sZ3ZCucRk4R0nZpNhOLQueQExYhCMmqGV7VOoPTspcTf3G5kgJxXXTpQX1h6gash/aKl
         /SIQ==
X-Forwarded-Encrypted: i=1; AL+hErGwEAoXvUSwthZD83wtOU5F/sPqlI63CJCatLkqZdbY25M4+0t/6Ivj0K+wdAnknvXa20wlBrmJdApDWaqbfz9i@lists.infradead.org
X-Gm-Message-State: APuU4Z+7pv5jGpczabOWOPupfYyVQ6ZPAyz4NSxDJDWzw9VNzPh+nO8r
	SESbi5iJkGoRMVwVbxQDedi9np8VEbqM+bSDbi0W9joywiyyAqyiDs2C1A6d7EHSiYakK8VCLcW
	xqI7tVhLRkr5hlVVBi2tha3L6NGQc9/1XsJytd1D/6Q==
X-Gm-Gg: AZFdTZfm6hLlBYYUgYjAGzxzKmpHu2Fdmemz01ROIiCFMAVgek3XB25aNVwMt2GusJR
	m2iSeoW68so0Nr0tuZ6/I1/ioODSPNL+r+QKw11l1htb1bP1p37OFChQ4FdtT+A6SPX1V5kSZrd
	+ql6L49rZk1t+Rl5lsZWnN7cCmUOAJb0NP5HhH6GSYyWWYKVMmlWrVpvsEcG+vnKpMi+3tUU4mu
	IwnHu6ny1MHRjZrWunbsw5fhuJChS8euWtWiAKRwwvou6uZAOpCjWBxY7wfOU5fUkwISCSx6v+7
	DgU5o8BUtQ904ZkOeHOTTT+urUVNPm6PjyLWaidSnSukmOLC6909RpwysimMpifr15473DeE7Lx
	fO7pIoyCeppCIFx60G4sgSh9nJdEsxwnHzQpiasY5/uN+AX5fHgcGGnEwsTepQb15s/IMGelSPK
	8mCEpfGJtq0c9KCQAisas=
X-Received: by 2002:a05:620a:2b8f:b0:93f:365b:42bc with SMTP id
 af79cd13be357-94a82809139mr350989885a.52.1796399897218; Fri, 04 Dec 2026
 07:58:17 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261204133116.22874-1-tanaselorena3@gmail.com>
In-Reply-To: <20261204133116.22874-1-tanaselorena3@gmail.com>
From: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Date: Fri, 4 Dec 2026 16:58:05 +0100
X-Gm-Features: Aa3M54o1fTYB8sTwoUSkHsnZWyWatqCl0JZA3jlPmtjr-Xc3J7nOfS8MPqEp8xs
Message-ID: <CAPsqS2SmDa4Ps5AqkMyJUZi8HYn-vrxUA93M50cYb3REq-1j=w@mail.gmail.com>
Subject: Re: [RFC PATCH] arm64: defconfig: Enable Arm Ethos-U NPU driver
To: Lorena Tanase <tanaselorena3@gmail.com>
Cc: bjorn.andersson@oss.qualcomm.com, dmitry.baryshkov@oss.qualcomm.com, 
	konrad.dybcio@oss.qualcomm.com, linusw@kernel.org, arnd@arndb.de, 
	luca.weiss@fairphone.com, ebiggers@kernel.org, michal.simek@amd.com, 
	sven@kernel.org, linux-kernel@vger.kernel.org, imx@lists.linux.dev, 
	Frank.li@nxp.com, daniel.baluta@nxp.com, linux-arm-kernel@lists.infradead.org, 
	Rob Herring <robh@kernel.org>, dri-devel <dri-devel@lists.freedesktop.org>, 
	s.hauer@pengutronix.de, kernel@pengutronix.de, festevam@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_075822_321339_31BD9D7E 
X-CRM114-Status: GOOD (  16.33  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Lorena,

[added i.MX and Ethos-U maintainers to CC]

On Fri, Dec 4, 2026 at 2:31=E2=80=AFPM Lorena Tanase <tanaselorena3@gmail.c=
om> wrote:
>
> Enable the DRM accel framework and the Arm Ethos-U65/U85 NPU driver
> as a module, used on the NXP i.MX93 board.

Guess you mean the FRDM i.MX 93 board? Please name it in the commit
message when you resend.

> Signed-off-by: Lorena Tanase <tanaselorena3@gmail.com>

Thank you. I think you can drop the RFC tag.

This will make it easier to test the driver, especially in DRM CI and
Mesa CI, which use this defconfig.

Acked-by: Tomeu Vizoso <tomeu@tomeuvizoso.net>

Regards,

Tomeu

> ---
>  arch/arm64/configs/defconfig | 2 ++
>  1 file changed, 2 insertions(+)
>
> diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
> index 331ff5827dd6..0565af5624e4 100644
> --- a/arch/arm64/configs/defconfig
> +++ b/arch/arm64/configs/defconfig
> @@ -1089,6 +1089,8 @@ CONFIG_BACKLIGHT_GPIO=3Dm
>  CONFIG_LOGO=3Dy
>  # CONFIG_LOGO_LINUX_MONO is not set
>  # CONFIG_LOGO_LINUX_VGA16 is not set
> +CONFIG_DRM_ACCEL=3Dy
> +CONFIG_DRM_ACCEL_ARM_ETHOSU=3Dm
>  CONFIG_SOUND=3Dm
>  CONFIG_SND=3Dm
>  CONFIG_SND_ALOOP=3Dm
> --
> 2.43.0
>

