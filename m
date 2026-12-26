Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99893606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 08:06:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=F9tx9RYJ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eq56QhzQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=INGzRWdTwuLRa6jpMsBeo9Z/b3T45rIUgweJPrJGBf8=; b=F9tx9RYJ8kevPs
	IQei7Q/sHd0u2p0q/r75CBcjGpZOqEV+wRXveWg1P8Pu/Fa+fXHoazzvsuLh667W2Wt24uVFgDtfc
	yGd1M9acD1ijSh4NS8hq4Nc+jcCs4j4Kbk/IACcF6T74c/aTbvRROHBB0gZ8Iv3mDb2/YnTWj+rwk
	JYzkOGviphGO0XTvQIJYMmgp1hJHyiE3P21gScmKxiB6oTgr891YTFJE4ee5R8cnwzzFuFZQ1qZlX
	UZwqgsnYG2n09yWIadbi/GmhXTgwEbaZJx/CtwyfKS/YbQ+3gyRawhxh/i4AZZbfhYD00QbwjkRHZ
	8wJ+80ZBIpSqmubXPMZA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhMmo-0000000H8Yi-0Eyq;
	Sat, 26 Dec 2026 08:05:54 +0000
Received: from mail-wm1-x32f.google.com ([2a00:1450:4864:20::32f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhMmG-0000000H8QI-3Cp4
	for linux-arm-kernel@lists.infradead.org;
	Sat, 26 Dec 2026 08:05:23 +0000
Received: by mail-wm1-x32f.google.com with SMTP id 5b1f17b1804b1-4bdbf05de88so28233135e9.2
        for <linux-arm-kernel@lists.infradead.org>; Sat, 26 Dec 2026 00:05:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798272319; x=1798877119; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=INGzRWdTwuLRa6jpMsBeo9Z/b3T45rIUgweJPrJGBf8=;
        b=eq56QhzQytfn/207AYW6TmiptcCuhPkTwh2wqKQs5nmQDFkTix91VIwcTb3nUCmBo1
         ubinNSyxdoSUhTlLjdUqL/PxNWmgTLH1MEj3THGtglHXR10/Fl+4BhKBGE/V42SHJE2C
         /O27q1xGnyiu/Af8rk1CuXxMnOCwTvd0CYnR/zRlLPcNp32u32s1XZqUi5XLZtPCIQ3x
         I2PAdDZrhE5daUhAfwFq8rlHDM7uwFuaNqdXN9FBh8dPvO6UH3Z0JSg9FNxhdkET41rm
         1j70spqdPKM+kMLIQfrFY9yi8SIlfyEsNyzMb59CXIooMzLG82Zo3a92+8dkkJX79QUV
         N+yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798272319; x=1798877119;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=INGzRWdTwuLRa6jpMsBeo9Z/b3T45rIUgweJPrJGBf8=;
        b=QzDS7WUDpv+1KObkChwWKViyk7ke0xSJ/QCEj9UG117meaqPdapOnbJ6NzR+oymA7j
         0yuf2TZLNoOmaztzLewqpw/QhQTKV3GYa2Z9QXFDGD0t8704WlVhcrcfhb+hMUPsBJxX
         eQ5buDYycyzRGHF/9XisN7J+hV21jRy4Tg3dkKW9C1TWam13UqCamRJ2nmIJRrvHg/I0
         NhrqYM91rbyDA2+F4vg5CkKyO997bKvQ0fal2ASmrDBQK8rDbcUidDJGGdp1alqoEG3D
         o3Q5YfTg1LIpzc5vT5giPWxTFoMTK3oRkm5ct7hQjdxXQ/psXncJOdbeb2nSlZ6SDMEW
         535g==
X-Forwarded-Encrypted: i=1; AL+hErHq8BCz+KUDQakG42/knwAzE44ai8woYfRyLhTvEoPrZgyFeqgxKrEKmhHyzS9jCAv16Lw4WGDwBIx1celyR2sN@lists.infradead.org
X-Gm-Message-State: AB4q+uHVVg6IHXCF2/LtgNqiDq2zFupQ8nLIkjctIjbXXLgC43bIZPAm
	tNHuF68BJXADRlGLSIvyLiIEVcp0crRXyNyN6llIX4B/FskGFYa42+A=
X-Gm-Gg: AZFdTZermwHyaQZd5aSJWjyHkmJWUPcf47wgo93FLWeogpdVUHagHDZ9hev+19S7Vlm
	OYkrY/ItLuodLE4BO6DeeuYcM39tqL1Hk6p9No7zJxgPQl8tnBvk+ktCW5hQKq298xUt//gAUPF
	RxwDZiNdFopknXMIJGs3A+BCdArJt9MNNBEWCaX5k+n0eP8CDhGCnsBpCPGD40nY0dz8rdaqe88
	uGPFrU2pBdwwtkfruxf9PsC2deX1RrSY7QcljaoOKTl0XeuXSawGrYCTxRBXjBzQvDDXypGhJ9k
	305qZkqMJYHick7PglGXwHMwuczjGfnGpWol0gApnN2sEOmzrGHrBjeJBtRxBMtSASmQtqQmvlt
	FQSGJiXc/LpeqLCX5OUCx5Co2kuscBKNDNqnEylRJJonZQLq28yjI1Fd04JJjih+LK3xFHRQrYE
	k+D1lZnnb35o/kN+t3AcWspHRXOhw5y8CDdNFkaN3wRGZdfretyJ2Gl8xxtyUnSlxknhk+6p8dW
	qQWiN9DkqhRrCMy2VyE2qtY7aKVc2tiLgk/nETf3t88YCmt+urKct0gE+NHj/TXjQAgYT748nBZ
	GbbAy7NjU8e5FthE6aWNQ5og7C+vzoxIoPr15YIGBFrfdQWbhoNlu4Im8d4XR64N3w0z7XY5CmG
	sgU/c7U8P9cTid/7l8IWqNT//Sjfkrw==
X-Received: by 2002:a05:600c:3e19:b0:4bd:b783:56d8 with SMTP id 5b1f17b1804b1-4bdcf8b913bmr218045555e9.26.1798272319020;
        Sat, 26 Dec 2026 00:05:19 -0800 (PST)
Received: from localhost.localdomain ([151.57.14.6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb95c42e5sm374582695e9.10.2026.12.26.00.05.16
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 00:05:17 -0800 (PST)
From: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
To: =?UTF-8?q?Sven=20P=C3=BCschel?= <s.pueschel@pengutronix.de>
Cc: Jacob Chen <jacob-chen@iotwrt.com>,
	Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	kernel@pengutronix.de,
	Detlev Casanova <detlev.casanova@collabora.com>,
	Michael Tretter <m.tretter@pengutronix.de>,
	Guangshuo Li <lgs201920130244@gmail.com>
Subject: Re: [PATCH v2 14/17] media: rockchip: rga: move video device to the master
Date: Sat, 26 Dec 2026 09:05:07 +0100
Message-ID: <20261226080509.60007-1-pavone.lawyer@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20260916-spu-rga3multicore-v2-14-23aa2cb74e61@pengutronix.de>
References: <20260916-spu-rga3multicore-v2-0-23aa2cb74e61@pengutronix.de> <20260916-spu-rga3multicore-v2-14-23aa2cb74e61@pengutronix.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_000521_151682_49DDB363 
X-CRM114-Status: GOOD (  17.45  )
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Sven,

On 2026-09-16, Sven Püschel wrote:
> +	v4l2_m2m_release(rga->m2m_dev);
> +	video_unregister_device(rga->vfd);

By this point the cores are unbound and m2m_dev is freed, but a job may
still be running and files may still be open. rga_remove() in 7.4 has
the same kind of problem, and there I could reproduce it.

On a ROCK 5B+ (RK3588), unbinding the driver during a 4K stream
leaves the program in D state in v4l2_m2m_cancel_job(), because the
interrupt is freed before the job ends. The log also has

  rockchip-pm-domain fd8d8000.power-management:power-controller: failed to set idle on domain 'vdpu', val=0

and a few minutes later disk writes were blocked too.

I first tried the small fix, v4l2_m2m_suspend() under rga->mutex before
freeing the interrupt. The hang is gone, but it isn't enough: with
init_on_free=1 the board froze. The console log I have starts later and
only shows RCU stalls. One CPU stopped answering during the test, a
second one about two minutes after it. It doesn't say where they were
stuck.

From reading the code, when the running job ends, the context is queued
again if it has more buffers. Then m2m_dev and rga are freed, and closing
the file takes job_spinlock and does a list_del() in freed memory.

So I think the driver has to wait for the running job, and m2m_dev and
rga have to stay allocated until the last file is closed, for example by
freeing them in v4l2_device.release.

I have only read v2, not run it. I can test a new version on RK3588.

I worked on this with the help of an LLM (Claude), which also ran the
tests on my board.

Regards,
Francesco

