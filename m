Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA04E606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 12:05:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cmLCUaoN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=zkBx8id7bKINgupqWcMHDtQD8bxQkeg4gg/HVmjziDs=; b=cmLCUaoN3ZgJVQDoCtE0yJVvuc
	8fbIUkbxm3B4Tq0ZGZmfSGTnld5+ZMFZ3M0hYfM9XCfiuDN7smKy2Y9XJh2M9opVmsAUQD3Lkepzv
	tkFdacYI/xmfWuuJw+92/0Esal3tXr6Md4r7Yjslq0GHu8QfUedV5nYav1LjoiAETIrNwKzqW5N0E
	JFNlzRRkQVwOBzxKQWik9wu0sneEigsGkwx6Tmn1Tvw+1AJm4Vd8he2RCrn5V2U15JrjIX/xoK+Lm
	xb3jWS4VaBurZu0aAq7HqmtULIELf+JOXo3Nf8F/JJ1LcowfsiOk9iuaoyF5xARBdxgCRH6U6PzYC
	NRvDmaFQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeAEI-0000000Gfyp-0IWL;
	Thu, 17 Dec 2026 12:05:02 +0000
Received: from mail.aspeedtech.com ([211.20.114.72] helo=twmbx01.aspeedtech.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeAE8-0000000Gfri-0Sli
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 12:04:55 +0000
Received: from TWMBX01.aspeed.com (192.168.0.62) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.39; Thu, 17 Dec
 2026 20:04:50 +0800
Received: from aspeed-fw03.aspeed.com (192.168.10.13) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server id 15.2.1748.39 via Frontend
 Transport; Thu, 17 Dec 2026 20:04:50 +0800
From: Cooper Huang <cooper_huang@aspeedtech.com>
To: Mo Elbadry <elbadrym@google.com>
CC: Chin-Ting Kuo <chin-ting_kuo@aspeedtech.com>,
	=?UTF-8?q?C=C3=A9dric=20Le=20Goater?= <clg@kaod.org>, Mark Brown
	<broonie@kernel.org>, Joel Stanley <joel@jms.id.au>, Andrew Jeffery
	<andrew@codeconstruct.com.au>, Ryan Chen <ryan_chen@aspeedtech.com>, "Billy
 Tsai" <billy_tsai@aspeedtech.com>, <linux-spi@vger.kernel.org>,
	<linux-aspeed@lists.ozlabs.org>, <openbmc@lists.ozlabs.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 2/2] spi: aspeed: Avoid 10x repeated reads per grid point during AST2600 2D sweep
Date: Thu, 17 Dec 2026 20:04:48 +0800
Message-ID: <20261217120448.2079539-1-cooper_huang@aspeedtech.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <1797369397.series_1_spi_aspeed.02.elbadrym@google.com>
References: <1797369397.series_1_spi_aspeed.cover.elbadrym@google.com> <1797369397.series_1_spi_aspeed.02.elbadrym@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_040452_158861_C340F56A 
X-CRM114-Status: GOOD (  14.73  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mo,

Thanks for this, the boot time saving is very welcome.

On Tue, Dec 15, 2026 at 09:16:39PM +0000, Mo Elbadry wrote:
> aspeed_spi_ast2600_calibrate() evaluates all 6 * 17 = 102 combinations of
> HCLK cycle delay and DI input delay, calling aspeed_spi_check_reads() at
> each grid point. Because aspeed_spi_check_reads() performs 10 consecutive
> 16 KiB memcpy_fromio() reads (160 KiB per point), a single HCLK divider
> sweep reads up to 15.94 MiB (16.71 MB) from SPI NOR over AHB MMIO
> synchronously during probe, adding hundreds of milliseconds to boot time.

On real hardware the saving is even bigger than that, as the current
code takes seconds per flash. It might be worth updating the numbers in
the commit message, and the measurements below may help.

I tested this series on top of v7.4-rc7 on an AST2600 EVB (FMC CS0 and
SPI1 CS0) and an AST2700 EVB (FMC CS0 and CS1), both with HCLK at
200 MHz and spi-max-frequency set to 50 and 100 MHz, one boot per
configuration. With a debug patch printing the 6x17 pass/fail grid of
each calibrated divider, I compared 16 KiB x 10 (current code) with
16 KiB x 1 (this patch) point by point:

  - Only 1 of the 1020 grid points differed, and the same point also
    changed between two boots with the current code.
  - The point selected from the grid was the same in every case.
  - The 10-pass verification never failed.

Calibration time per flash, current code -> this series:

  AST2700 EVB,  50 MHz: 2.72-2.81 s -> 0.23 s
  AST2700 EVB, 100 MHz: 3.67-3.75 s -> 0.38 s
  AST2600 EVB,  50 MHz: 2.02-2.18 s -> 0.19 s
  AST2600 EVB, 100 MHz: 3.12-3.26 s -> 0.15 s

So a single read per point works well on both SoCs.

[...]

> +	while ((calib_point = aspeed_spi_ast2600_optimized_timing(6, 17,
> +								  &calib_res[0][0])) != 0) {

[...]

Given the results above, I wonder if the verify-and-retry step is
needed. It only checks the point that is about to be programmed, which
already passed the scan, and it never triggered in my tests. Dropping
it would keep the change a bit simpler, but I'm fine either way, so
please feel free to keep it if you prefer.

With the commit message updated:

Reviewed-by: Cooper Huang <cooper_huang@aspeedtech.com>
Tested-by: Cooper Huang <cooper_huang@aspeedtech.com> # AST2600 EVB, AST2700 EVB

Thanks again,
Cooper

