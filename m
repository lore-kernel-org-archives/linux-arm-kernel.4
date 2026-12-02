Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 843E5606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 09:22:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FAEyHB/y;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=bBOC0oNh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=iAcL0eBjYWNpnHbWZQ6VO/WAUzmkSRxtC23eokbed8M=; b=FAEyHB/ytSN5EN
	e1VKF3yVvC7x6wU6mlGnAvpFdQKmrRhSj+cqiTM7GCHhpBg+NdjGEplEaMAJHyv6M1Gjfw+zDIuM9
	dLFxwmGx0OhOGs8KZHhcvVa+bKQoaf+OomXLlG0UuTiqRlvz4ipXIRO3bGFmdSFS4bDjrS7T1K9hb
	8I/zG+yrphd9lGvpu8WEOwM3l/b6006llXHOxfr3hgfvu3Y1vjcudyBKDuse1SQE7haiVh42V/O40
	GEmfAwW2R/zax++1pj4rnimP7kADiUseQcx+s6toN758qfBTBf9yjbgNW85IYz2mJ7PULKjwEdyQi
	oT8iI7/6V3VtmNbTsStA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYgY0-0000000AoV9-25cM;
	Wed, 02 Dec 2026 09:22:44 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYgXy-0000000AoTW-0kXD
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 09:22:43 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 3348BC01332;
	Wed,  2 Dec 2026 09:22:51 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 44E086075F;
	Wed,  2 Dec 2026 09:22:40 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 07F1111EA147E;
	Wed, 02 Dec 2026 10:22:33 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796203359; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=iAcL0eBjYWNpnHbWZQ6VO/WAUzmkSRxtC23eokbed8M=;
	b=bBOC0oNh36e27l4p3U6rBLpKIdLsm/ucLtpO+mKR92v+vmoCN05Eu0AtlCRiCu/p4/lamv
	n4IJf8oszwRr6zM4Ac6bnliJjeLuu1HVm7LTFGoBMhIWSZN3NOivFH7X8MXccpqzo1/BKh
	W3dacKckvHb0ZNey+8qQiH3tN1GGAUBz+xccYFPdVQuMhVUOcfiy4zDwycm+sdAiHCRquX
	GIYAU9zPMdgwhPairkPhyKQoSRKQAkyzLYg6MlXZl2MGkiUGj0dIaUCcf0vpcXmyLN1LFB
	x2ZdnMH1uwTis2nVdGIuPGf3yY7twDYpLyGhQcPcu6IsWwndYXTRbf69PoEs2g==
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
To: Inki Dae <inki.dae@samsung.com>, Seung-Woo Kim <sw0312.kim@samsung.com>, 
 Kyungmin Park <kyungmin.park@samsung.com>, 
 Yige Jiang <yigejiang86@gmail.com>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, 
 dri-devel@lists.freedesktop.org, linux-arm-kernel@lists.infradead.org, 
 linux-samsung-soc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
In-Reply-To: <rc-b1-20261110-vc-19-b220c856ecbb@gmail.com>
References: <rc-b1-20261110-vc-19-b220c856ecbb@gmail.com>
Subject: Re: [PATCH] drm/exynos: hdmi: put bridge reference on probe
 failure
Message-Id: <179620335370.894022.18067755472303910799.b4-ty@b4>
Date: Wed, 02 Dec 2026 10:22:33 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_012242_371521_A1F174BA 
X-CRM114-Status: UNSURE (   7.54  )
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Thu, 26 Nov 2026 13:58:53 +0800, Yige Jiang wrote:
> hdmi_resources_init() ends with hdmi_bridge_init(), which takes a
> reference on the next bridge with of_drm_find_and_get_bridge(). That
> reference is only dropped in hdmi_remove(). When hdmi_probe() fails
> after hdmi_resources_init(), including the -EPROBE_DEFER returns for
> the DDC adapter, the PHY and the syscon lookups, the reference is
> leaked, once per failed probe attempt.
> 
> [...]

Applied, thanks!

[1/1] drm/exynos: hdmi: put bridge reference on probe failure
      commit: 766c402ebe98abf355319ee2fbbaf205f8be5814

Best regards,
-- 
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com



