Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5464606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 12:04:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=U/yON66+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=zLpcBPHRZvUoCwT8GiUWBJgsPFSmYqjdHbdSngwn09Y=; b=U/yON66+uflfrSWsEeUlAZbEtp
	4B+q9IydVO8GYAgW/pyoGifBbje4NxaAGhRpnQR6KzPk2ROTfkueu69M/znP1gx9OB9WKxyV1PvMh
	wsPF8bkoBuOCu0y6kPMrbiS3UFO8FcGJExWtNV7rbvpdxJR7huZQ47fXujCqGxBpfMQqzyyITpcXD
	XL+KwSBdnhANikXv/CrHgQoY7jw0kutNHRfEQgU3x05z3HbDJJytGEVTZP9bfoisJPGvLNnRBCuSp
	uCyNeVePSmuTs6kHXq/xxKl5HcoQSbBdfrq13y7PYLC7LXrN8sHWj7q7pgdef2ZOoK4YzlN2o2q49
	MGiY+c/w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeAE8-0000000Gftn-3wzj;
	Thu, 17 Dec 2026 12:04:52 +0000
Received: from mail.aspeedtech.com ([211.20.114.72] helo=twmbx01.aspeedtech.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeADy-0000000Gfkp-47iV
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 12:04:46 +0000
Received: from TWMBX01.aspeed.com (192.168.0.62) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.39; Thu, 17 Dec
 2026 20:04:37 +0800
Received: from aspeed-fw03.aspeed.com (192.168.10.13) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server id 15.2.1748.39 via Frontend
 Transport; Thu, 17 Dec 2026 20:04:37 +0800
From: Cooper Huang <cooper_huang@aspeedtech.com>
To: Mo Elbadry <elbadrym@google.com>
CC: Chin-Ting Kuo <chin-ting_kuo@aspeedtech.com>,
	=?UTF-8?q?C=C3=A9dric=20Le=20Goater?= <clg@kaod.org>, Mark Brown
	<broonie@kernel.org>, Joel Stanley <joel@jms.id.au>, Andrew Jeffery
	<andrew@codeconstruct.com.au>, Ryan Chen <ryan_chen@aspeedtech.com>, "Billy
 Tsai" <billy_tsai@aspeedtech.com>, <linux-spi@vger.kernel.org>,
	<linux-aspeed@lists.ozlabs.org>, <openbmc@lists.ozlabs.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 1/2] spi: aspeed: Iterate HCLK dividers from fastest to slowest during calibration
Date: Thu, 17 Dec 2026 20:04:23 +0800
Message-ID: <20261217120423.2075873-1-cooper_huang@aspeedtech.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <1797369397.series_1_spi_aspeed.01.elbadrym@google.com>
References: <1797369397.series_1_spi_aspeed.cover.elbadrym@google.com> <1797369397.series_1_spi_aspeed.01.elbadrym@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_040443_030690_1DD23954 
X-CRM114-Status: GOOD (  15.94  )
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

Thanks for working on this, and for the detailed analysis. Stopping at
the first good divider is the right fix, and we have the same change in
our tree.

On Tue, Dec 15, 2026 at 09:16:38PM +0000, Mo Elbadry wrote:
> In addition, on AST2400/AST2500 (aspeed_spi_calibrate()), a subsequent
> failing faster divider leaves its last failed sweep value in the timing
> register after a slower divider already succeeded. On AST2600/AST2700
> platforms where aspeed_spi_ast2600_calibrate() performs a full 2D
> HCLK/DI delay sweep, calibrating every slower divider performs 2x-4x as
> many calibration sweeps (1-3 redundant divider sweeps) during controller
> probe and delays kernel boot unnecessarily.

I think the description of the register problem could be a bit more
precise. The last failed sweep value is written to the field of the
faster divider, which is not used afterwards, so it is harmless. The
actual problem is the field of the slower divider: both
aspeed_spi_calibrate() and aspeed_spi_ast2600_calibrate() start from
fread_timing_val = 0 and write the whole timing register, so the sweep
of the faster divider clears the field that was just calibrated for the
slower one. If the faster divider then fails, the slower divider is
used with a zero timing field.

This also affects AST2600/AST2700, not only AST2400/AST2500. I could
reproduce it on an AST2700 EVB (HCLK 200 MHz) with spi-max-frequency
set to 100 MHz on both FMC flashes. HCLK/3 passes, then HCLK/2 fails at
every point, and the driver ends up with:

  ctl 0x406c0e41 (HCLK/3), timing 0x000000fd

The HCLK/3 field is 0x00 (hcycle 0, no DI delay), which is a point that
failed in the HCLK/3 sweep, while that sweep had selected 0x9c. With
your patch the same board ends up with timing 0x00009c00, as expected.

Would you mind updating the commit message along these lines in v2, and
adding the following tag?

Fixes: eeaec1ea05c0 ("spi: aspeed: Calibrate read timings")

With that, please feel free to add:

Reviewed-by: Cooper Huang <cooper_huang@aspeedtech.com>
Tested-by: Cooper Huang <cooper_huang@aspeedtech.com> # AST2600 EVB, AST2700 EVB

Thanks again,
Cooper

