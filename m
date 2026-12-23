Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6055A606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 20:23:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VqlsN0Su;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MmVdPTFO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=RdzYfr46OidJyadz9Yi8hh1LOKtub5vxUE+owTTMosc=; b=VqlsN0SuLe6uIJ
	eMY3PDhDLxCvWojADhMWbYP+sabABAaKxd9s6JGnsQQ42hheHTXojKveuZQMvV9FrZOCGRtf+YlYj
	yYm6s0fhTsnqmgnV3Ia5ZmiAcwv8etlptZ4i9+MxALfgviAVDUnxBlCg4qlZC2rF0gAHR+8+hkbLW
	PYLH/E6IbHvF5NTR8hFLnk/GSVFpYNh885kChy7DQZdp04aBpAaT0aw2liO6N1mft0Y9C8dRiVJNW
	q+dOgnpUSPlOYCdVAcJ3xk0n+ctxRFSjyZpWhj8RrRT67xM5P9QGd/yDyCUHzXNKs75RE5ShTkOXt
	NSJfMKPtT3FwZs47TCjA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgSrZ-0000000E4wB-2R8G;
	Wed, 23 Dec 2026 20:23:05 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgSrY-0000000E4vz-1fjL
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 20:23:04 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8AF6D60D9A;
	Wed, 23 Dec 2026 20:23:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F4D41F000D9;
	Wed, 23 Dec 2026 20:23:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798057383;
	bh=RdzYfr46OidJyadz9Yi8hh1LOKtub5vxUE+owTTMosc=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=MmVdPTFOMkXEfS2/BdkNEZMV0Oi1o68Sx5PdejMY9cWm3aoDA6cSYaB975l2TtZkM
	 WGmzQt65LGWnxz4q0T8iQWTaDpWhjqMUiqsBQ42sQXplO942lW84tlgortD7yUIZnM
	 7BHm1NFRjoByPHE0Rkb39KKv7ZuuRu/509Dlhqm6wqIrwsPmaOWYaWFZRHBe/EJ5vp
	 pt3JkGND/wndX3atS0JYJH3W+K+kODYuk6GyKag3arM9hDl026ZPa94JXfylUBhdcw
	 fUGnyyKmKdDJgwSCXZ0TtYFAO21SWzk7uD9b6zZpTYqtwfHhS6u9dGKLlPsx5Fopvy
	 mgjQfpCJJ4ehQ==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id E59293B82974;
	Wed, 23 Dec 2026 20:23:00 +0000 (GMT)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] spi: xilinx: Fix broken PM suspend/resume
From: Mark Brown <broonie@kernel.org>
To: tumic@gpxsee.org
Cc: Mark Brown <broonie@kernel.org>, Michal Simek <michal.simek@amd.com>, 
 =?utf-8?q?Martin_T=C5=AFma?= <martin.tuma@digiteqautomotive.com>, 
 linux-spi@vger.kernel.org, linux-arm-kernel@lists.infradead.org
In-Reply-To: <20261130163715.4835-1-tumic@gpxsee.org>
References: <20261130163715.4835-1-tumic@gpxsee.org>
Date: Wed, 23 Dec 2026 20:23:00 +0000
Message-Id: <179805738005.962067.7921125647846401361.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1022; i=broonie@kernel.org;
 h=from:subject:message-id; bh=ZjUUJjfaQkFZiQrsAJ8Ii3jeDYg3+/4J7rf6XeN67uA=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLJ1dJdMvFA915//35WLM+6dv2xWmGuZkrnggmUH1/Err
 5zjSzKFO0pZGMS4GGTFFFnisrhf1pe8XsN3cGEbzBxWJpAhDFycAjCRlD0MfwXaI206ktO5mE4+
 qjSX0nSyC/nHJNasMquzXjQvxHEzA8MfjpVtR5brdW0OYHX/4C0WsPd5ovrlSXmTglYacXGsEJv
 NCQA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB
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
X-Spam-Status: No, score=-10.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Add the missing PM suspend/resume callbacks that properly reconfigure
> the xilinx spi HW on PCIe suspend/resume.

> This is required in cases where the HW is on a PCIe card connected using
> one of the Xilinx PCIe cores (e.g. XDMA) like in the case of the Digiteq
> Automotive FG4 grabber card (mgb4 module).

> +static int xilinx_spi_suspend(struct device *dev)
> +{
> +	struct spi_controller *host = dev_get_drvdata(dev);
> +	struct xilinx_spi *xspi = spi_controller_get_devdata(host);
> +	void __iomem *regs_base = xspi->regs;
> +
> +	xspi->write_fn(0, regs_base + XIPIF_V123B_IIER_OFFSET);
> +	xspi->write_fn(0, regs_base + XIPIF_V123B_DGIER_OFFSET);

This should call spi_controller_suspend() to shut down the message queue
before we touch the hardware.

> +static const struct dev_pm_ops xilinx_spi_dev_pm_ops = {
> +	SET_NOIRQ_SYSTEM_SLEEP_PM_OPS(xilinx_spi_suspend,
> +				      xilinx_spi_resume)

Does this avoid -Werror with CONFIG_PM_SLEEP=n?

-- 
Mark Brown <broonie@kernel.org>

