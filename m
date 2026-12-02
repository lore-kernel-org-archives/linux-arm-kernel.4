Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA960606A322
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 09:35:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=u+ytOZf4;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D/37nBpB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=kwK2eZ3oEv1cCjRxRn5vlMfMqydRKOjgDtJqvwE0WKM=; b=u+ytOZf4A83ielwytDd6XGFjBn
	RYcloVMo0eeqflBL4cokp2z8mjFSdcvzbRxVAzPi3CdCM3DhzgRdg1hAFuE3fpODgRwiqeQHX8h/V
	caniE8CveRHGsZtNTzP2XvxWMQLlHEXLNph3DXqwWgZ4CcyZZLMsVQ1DCp5/E73ZmCV3GflePsoel
	cH9cv1BrRV80bPHBz3pPmdLA295xLKWUn/a4mdqqCj90yvrL+SOYviHC9VU2kTlwXW7EZTwjB6bWo
	7zbLiEnCYp3HmXYg6mXYjWjQBt5rdvDtWq1Hn/MZH1TqiwgtuCOVJo6lq1q+mR3ki7rvzre0/zr+y
	vr3YtCGQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYgja-0000000ArEq-26ME;
	Wed, 02 Dec 2026 09:34:42 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYgjY-0000000ArEX-3aMw
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 09:34:41 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E07D7626CF;
	Wed,  2 Dec 2026 09:34:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 37DC31F00899;
	Wed,  2 Dec 2026 09:34:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796204079;
	bh=kwK2eZ3oEv1cCjRxRn5vlMfMqydRKOjgDtJqvwE0WKM=;
	h=From:To:Cc:Subject:Date;
	b=D/37nBpBKB3oUL2nNn1/48TUFmU4xvEUSINjIgeBdX0H/596H0cmlDye+lwovNxG9
	 2xZj4pnz6mBu6WjUTmA/nXrLl5NLmjOI2tDbGMW2Vj0iX75nUY2QAGlkGy71RYsdCQ
	 UkX3KktQo0gFMweb+uxV5VwrNG/OyCy6GVukjvIqJigS+ntSDye43mg5evH+PlYbL0
	 /dS8lxUzq3fBSVC7VV9pTcMMI80Fdbw2Q+8hdurLCWW7Lq3K+wJY73iO5EUl43GqRb
	 ztgFUkXwQoi0NbJYhReNGSxRkBmudi9ucrEW9U0FcAT2KpXKaXrFGHrZHMDaALBeYj
	 xsMKpA6Xa8I9Q==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org
Cc: linux-kernel@vger.kernel.org,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Aneesh V <aneesh@ti.com>,
	Benoit Cousson <b-cousson@ti.com>,
	Boris Brezillon <bbrezillon@kernel.org>,
	Christophe Kerello <christophe.kerello@foss.st.com>,
	Claudiu Beznea <claudiu.beznea@tuxon.dev>,
	Grant Likely <grant.likely@secretlab.ca>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jean-Jacques Hiblot <jjhiblot@traphandler.com>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Joseph Lo <josephl@nvidia.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-tegra@vger.kernel.org,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Nicolas Ferre <nicolas.ferre@microchip.com>,
	Patrice Chotard <patrice.chotard@foss.st.com>,
	Santosh Shilimkar <ssantosh@kernel.org>,
	Thierry Reding <thierry.reding@kernel.org>
Subject: [PATCH 0/8] memory: Fix Critical and High issues reported by Sashiko
Date: Wed,  2 Dec 2026 09:33:47 +0000
Message-ID: <cover.1796203994.git.lee@kernel.org>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

These issues were reported by Sashiko.

This series addresses all open Critical and High severity reports in
the memory controller subsystem, rebased onto mem-ctrl/for-next.  It
fixes a devm lifetime use-after-free in of_update_property(), timer
teardown and re-arm races during suspend/resume, child depopulation
ordering, REQ2ACK bitfield and divide-by-zero bugs, AMCR bitfield
shifting/masking, __fls(0) undefined behaviour, and stale invalid
custom_configs pointers.

Cc: Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: Alexandre Torgue <alexandre.torgue@foss.st.com>
Cc: Aneesh V <aneesh@ti.com>
Cc: Benoit Cousson <b-cousson@ti.com>
Cc: Boris Brezillon <bbrezillon@kernel.org>
Cc: Christophe Kerello <christophe.kerello@foss.st.com>
Cc: Claudiu Beznea <claudiu.beznea@tuxon.dev>
Cc: Grant Likely <grant.likely@secretlab.ca>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Jean-Jacques Hiblot <jjhiblot@traphandler.com>
Cc: Jonathan Hunter <jonathanh@nvidia.com>
Cc: Joseph Lo <josephl@nvidia.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-stm32@st-md-mailman.stormreply.com
Cc: linux-tegra@vger.kernel.org
Cc: Maxime Coquelin <mcoquelin.stm32@gmail.com>
Cc: Nicolas Ferre <nicolas.ferre@microchip.com>
Cc: Patrice Chotard <patrice.chotard@foss.st.com>
Cc: Santosh Shilimkar <ssantosh@kernel.org>
Cc: Thierry Reding <thierry.reding@kernel.org>

Lee Jones (8):
  memory: atmel-ebi: Use non-devm allocations for of_update_property()
  memory: tegra210-emc: Stop timers on suspend and prevent training
    re-arm
  memory: stm32_omm: Depopulate child devices before disabling clocks
  memory: stm32_omm: Fix double FIELD_PREP() and clamp for REQ2ACK
  memory: stm32_omm: Avoid division by zero in req2ack calculation
  memory: stm32_omm: Shift and mask AMCR value in stm32_omm_set_amcr()
  memory: emif: Avoid __fls(0) and underflow in of_get_ddr_info()
  memory: emif: Clear invalid custom_configs in get_device_details()

 drivers/memory/atmel-ebi.c               | 40 +++++++++++++++++-------
 drivers/memory/emif.c                    |  6 ++--
 drivers/memory/stm32_omm.c               | 29 +++++++++++------
 drivers/memory/tegra/tegra210-emc-core.c | 37 +++++++++++++++++-----
 drivers/memory/tegra/tegra210-emc.h      |  2 ++
 5 files changed, 84 insertions(+), 30 deletions(-)

-- 
2.56.1.911.g883d8bcb20-goog


