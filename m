Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3CB5606A333
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 12:05:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=W3hd96/1;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=SOXcRZpf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:Message-ID:Date:References:In-Reply-To
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ezLcURP0gdcCq3Ml0GobBgURnklWQcPB/gmY0nqSdX8=; b=W3hd96/1MYINLZ+DvmZCuTP6Aj
	I4y6eW9xjQGaFlLp2l3BwBf2UmkMKghDGUNg4YodOhIfO2H8vJzheYRx1dvZPk2LZA0gXIzoYjmDh
	G/i1kKGhWDq5q2/a7PuKjb4ct6CgEg2tpEtzZ/CLFFL8R2biou/HWJvU5PEGXwCJ4JqjVKRh9A234
	vSMTDn/RKWTVZFfocOL/YQ034oFFn9I+qouc1aEp80Dw1FNvciPoYBGpbI0dmeyReluQSdkFaI2nQ
	RzsIg2QgDZf5YXc5l89PbT0MV/vr5KCy4VXLnaH/OTEwvizAHn4jW+/RcObuvFYDxd88h06Wl3h+R
	Mk9BZ4tA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfycq-0000000AbFu-2vZC;
	Tue, 22 Dec 2026 12:05:52 +0000
Received: from m16.mail.163.com ([220.197.31.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfycm-0000000AbFW-0QOW
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 12:05:50 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=ezLcURP0gdcCq3Ml0GobBgURnklWQcPB/gmY0nqSdX8=;
	b=SOXcRZpf/QZ5/Xui0QgwIy+6TKTid8fIh73JZ1kGTwEve1dFdglin5F38yrDJm
	/QQ3GyFU7BuVimiPp3sEDYwqKOgm0QMegJZAfQu/CRWDy3+FH+iQhGgrhTKMzQpe
	ed5FXzdPPH5HfZT5v2XR85JQjalnTzeZaMaqtTFbrwD30=
Received: from WIN-TOG0NDEIICD.localdomain (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgDHSTaQZypraXHWNQ--.59225S2;
	Tue, 22 Dec 2026 20:05:37 +0800 (CST)
From: Shirong Zhao <shxzhaosr@163.com>
To: Hyeonjun Hong <hyeonjunhong330@gmail.com>
Cc: Andrzej Pietrasiewicz <andrzejtp2010@gmail.com>,
 Jacek Anaszewski <jacek.anaszewski@gmail.com>,
 Sylwester Nawrocki <s.nawrocki@samsung.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>, linux-media@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v3] media: s5p-jpeg: fix zero-sized downscale rectangle
In-Reply-To: <20261221085721.203830-1-hyeonjunhong330@gmail.com>
References: <20261213023013.36-1-shxzhaosr@163.com>
 <20261221085721.203830-1-hyeonjunhong330@gmail.com>
Date: Tue, 22 Dec 2026 20:05:37 +0800
Message-ID: <179794113719.17.5450668276437355578@163.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: PigvCgDHSTaQZypraXHWNQ--.59225S2
X-Coremail-Antispam: 1Uf129KBjvdXoWrXFWDtw4xtw4kuF48XFyUGFg_yoWxWwb_ur
	WDt3W7Ww1YqrZxJw1fKF13Crs3XrWj9as8ZF4qqr10yrn5WFsrurZYgw4xu3W8W3y0grWY
	yryqqw12y34xujkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IUj9qXtUUUUU==
X-CM-SenderInfo: hvk06xhdrv2qqrwthudrp/xtbC7hFjoWsqZ5HkVwAA35
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_040548_645117_A616A64F 
X-CRM114-Status: UNSURE (   5.71  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Hyeonjun,

Thanks for catching this. You are right: EXYNOS3250_DEC_SCALE_FACTOR_8_8
is 0x0, so ctx->scale_factor is 0 after open(), not 8; the v3 commit
message sentence about a plain S_FMT immediately after open() was wrong.

The S_FMT path still matters: after a parsed header has set out_q and a
compose rectangle has raised scale_factor to 4 or 8, a later JPEG header
reporting width/height 0 or 1 updates out_q while scale_factor stays
above 2, so a subsequent CAPTURE S_FMT(YUV420) can still build a
zero-sized rectangle.  I have sent v4 with the corrected commit message
and comments; the code changes are unchanged.

Thanks,
Shirong


