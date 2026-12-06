Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89641606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 02:15:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HulnGSdu;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hgP1Eoek
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=+mnkn7zPmHBZDe3hkl+s4i1dPcccozTC3tsbZ0P95iE=; b=HulnGSduvaiQIE
	i3dpagg5WplZ+z2A+FbmudByiTrBIHb/xNWzUueEwvYxb8t7P1mKZstgekREaLLKLkzUl/PEEDMin
	li8cuysTJmiim0A+OSAgw+mPiaU156y4ivSV6RKpyLOMMxnKus7wY8hCaJK4E3PNJXe9G2lnpYnFJ
	1X2+YQX0/jhoib2QzvtPG8PnbzntUKwG7JXQAi0aZXwlypsLJe7uI8fGCa1ZRQltplfRvXO4C54KI
	HenOivvqWBLwbgOs/89sMJhuIy9+ZF3KS8grNF1I+IclFu0Z9aCs42a6/tO0T5k1a30ay/dk2E2Di
	wA3b8RxCbLeoDuf67rXA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa1mr-000000037kf-37JZ;
	Sun, 06 Dec 2026 02:15:37 +0000
Received: from mail-dy1-x1329.google.com ([2607:f8b0:4864:20::1329])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa1mp-000000037kH-1DcZ
	for linux-arm-kernel@lists.infradead.org;
	Sun, 06 Dec 2026 02:15:36 +0000
Received: by mail-dy1-x1329.google.com with SMTP id 5a478bee46e88-387486ad5abso3604222eec.0
        for <linux-arm-kernel@lists.infradead.org>; Sat, 05 Dec 2026 18:15:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796523334; x=1797128134; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+mnkn7zPmHBZDe3hkl+s4i1dPcccozTC3tsbZ0P95iE=;
        b=hgP1Eoek9ndNBjMVa2K3NVytDBXPbtI9fRiumfRz4jbVgjYKt+Rtw8mvSMeyJF1hnq
         IXoyI/l7E57/sbhvQJCCD8Rvk5NLC9ZGOavyejEUeH4Xt1f9oqs6w0/lnaPHnyVaZoS3
         e8hsa9h02XoIagcPUmL/TBMje6UaFbbHzWM1wdlpJct8XPO0+4B5jX0k0uJmZZsnrh3U
         +/Exi29PSC7EwyP1bM9m87tH/lS9PxnIccRqa6lhCk8zDXvId/c9uJ56u41pbBlr6xTu
         y6GwSUBXQ6Vd/fM+CHEC8c/MNmNiwkvp6kr48pkzj+Tqt7tMpaPujeJtcV0Ab0DEYjuW
         Ck8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796523334; x=1797128134;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+mnkn7zPmHBZDe3hkl+s4i1dPcccozTC3tsbZ0P95iE=;
        b=ktjig0fYOtF+kFwa79vHCNtDjyxT5N8x3rWRFMwRFifgS721za8u1fGDsWVKEYDMVg
         Ge08c4xor1ND7Dd4vfegzMu6J1Q7dvLnZ7BVGPuJzH+cqXy8J+IGGLvEU+As0JxVMphs
         G7jWw6j/EB7GUfw8tq/TkBqIn0ea+7DUx8GQHCuwWuqP6bRroDYFm/YlUAKHMiIBddBT
         3GBeAiz4IZZYKt2jqSCeDLMYifebQ4fy8eN85Rqxhtv+WJEK2EkxHhE7QaRJO908bqlY
         RiPtU+VR2RUa6/Mla1n+SHxmGJsQJUE95qsbTN4mK567QHkEVEBIbd/l2s5AyWfeB3pp
         oUKw==
X-Forwarded-Encrypted: i=1; AL+hErHCDA7u1+x6xtkquEUlHbKCwNmeJf43myd+i9RhxaKdWtJ/b6KeeXSAGSCXdKULSzXkwTOPWF0Ak209SDD3p5sv@lists.infradead.org
X-Gm-Message-State: AB4q+uFm/kH8JmXa3om8soqL7TTsADFv6kXC8BES6Iw3+Bq7WSLer22V
	x3BKZVyVvnhA0XY250Yfd6C1UQVCBK0gbQOsPgYhmCocgCU06SFKg7c=
X-Gm-Gg: AZFdTZegDyZJaKwfZZnxgQ1zvlhrSoR18ntDPlBpBCYdeggoF7PyfdN3onC1AQvg3aB
	l9nTC4vq5wxW8pnjNOd/hkr2fGD43MOkOaQ3azuo7XmMJuf15KMAQ9qyxllPMJLcqEGDTcnaYge
	twE5eIIGV4ez69cFdaItZTTZ6LiXYPAi5VXDQ28xbHo03Vsgv5yLT/UO09JwQ9X6EjAHcU991L3
	8P7fHGpctbZxLOw3nVY7JSd9/7uJ7fRYrFUd/6kTR1WBy2sarP/AzufdZM+cHKx3y+AUm7DegsN
	ySYXEvblkKC9mCAYTBj9GhEG0XAqq0Rf0gQ5VWOwwBuYHjgKnVSmv2EubTfWc5sLo20FsU804Xl
	sKjek1xAa1IyU4+EMDN71HBHvw66SePKwsGPsExpxmaWV9OfJR7rfmIZrXAQtsylASotUoU3LUs
	brt3+udXzXSGv5PPnWjt2wUn98vzbj1BYsogXZimiYj52My+ry/KC1vbU3E+TrQaXNlbXJ8fynf
	lcE2+ngvtTZk0hBAmCJTjCQcgzJaT25JXJ/+T5IGuMyyzZQLCa38PHaiC8yScr/R4Stufxl/qne
	WO/jdrdeCb9JrmM2T8VIqlNLJtzZrn0FUarQ6IG+oqQW/yFMYJpp9c3Ctq8l800=
X-Received: by 2002:a05:7300:ac82:b0:386:b621:d8ec with SMTP id 5a478bee46e88-3875218f90fmr8161032eec.19.1796523334091;
        Sat, 05 Dec 2026 18:15:34 -0800 (PST)
Received: from at-Standard-PC-Q35-ICH9-2009 ([117.99.50.232])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38751f0f658sm28483047eec.0.2026.12.05.18.15.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 18:15:33 -0800 (PST)
From: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
To: linusw@kernel.org
Cc: andy@kernel.org,
	antoniu.miclaus@analog.com,
	asahi@lists.linux.dev,
	atharvatiwarilinuxdev@gmail.com,
	bp@alien8.de,
	brgl@kernel.org,
	dave.hansen@linux.intel.com,
	dlechner@baylibre.com,
	j@jannau.net,
	jic23@kernel.org,
	lenb@kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-iio@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-rtc@vger.kernel.org,
	linux@roeck-us.net,
	mfd@lists.linux.dev,
	neal@gompa.dev,
	nuno.sa@analog.com,
	pv4k@odayny.com,
	rafael@kernel.org,
	sven@kernel.org,
	x86@kernel.org
Subject: Re: [PATCH 05/14] iio/accel: add driver for apple SMS
Date: Sat,  5 Dec 2026 21:15:22 -0500
Message-ID: <20261206021522.5225-1-atharvatiwarilinuxdev@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <CAD++jLnvvFTbeoLuX4-Pjjn8=weLJK0y1O6bC9MXZP7uSUSCKw@mail.gmail.com>
References: <CAD++jLnvvFTbeoLuX4-Pjjn8=weLJK0y1O6bC9MXZP7uSUSCKw@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_181535_337841_B6983647 
X-CRM114-Status: GOOD (  17.33  )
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

> I see there is a precedent for free-fall and shock detection being reported
> like this in the ADXL372 driver.
> 
> Still I'm a bit confused: is it *crystal clear* to a userspace consumer what is
> going on here?
> 
> Have you (or anyone else...) considered just adding IIO_MOD_FREE_FALL
> and IIO_MOD_SHOCK_IMPACT? Wouldn't that be easier to understand
> that this dubious use of IIO_MOD_X_AND_Y_AND_Z and
> IIO_MOD_X_OR_Y_OR_Z?
> 
> (Really a Jonathan question but I wanna raise it, perhaps existing
> drivers like ADXL372 would need to be changed because two wrongs
> don't make one right.)
> 
> The orientation thingy I don't fully understand, we usually deduce orientation
> from gravity and a mount matrix translating it such that you can see what
> way is "down".
> 
> Yours,
> Linus Walleij

I did some variations of what you're suggesting in the previous version of the driver:

https://lore.kernel.org/all/20261029085504.3547-6-atharvatiwarilinuxdev@gmail.com/

But Jonathan said that I should use IIO_MOD_X_AND_Y_AND_Z instead of custom interrupts, so I removed it.

And as for your orientation question, I can't really tell you because I don't know either.
The names were taken directly from the macOS driver,
and when testing I wasn't able to get an orientation interrupt at all,
so I can't really tell what it means.

