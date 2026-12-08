Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6033F606A338
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 14:37:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FLq+QS6p;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kDF9hqGb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=SokaykeNd2q0FwcfC3iKGW+VuksJhpC7+c6+v2ly65c=; b=FLq+QS6pL9W65U65LnJ059wUso
	oGm2SP41xXs9LJ0OSxw4JHhRt3Mbp3IQwujrf1m2hENJtd2q9yGX0dncha3mQsbDD+GUt1IDnCTd9
	Y9fdQ6y6r3J0NeQuWC/W75hiiW9urPLeYZGgRZfNISNH0X3hI2vTbng/INwXQPrfM6tW9ECe4DNlo
	RCuomV5O+u0OKd2mfnRDksRSZUmkyi9W5tuIMebJz9Cr3aIYS6sbJmJyTcU8PVdXppG6hKGV6gFo8
	ELNlXu9QTwaPczmC+eE6tQOk20MJF432aOFFM+LHZLyALyvvYP1bDz3BGJ6T2kAy1tOfvK6N4XWHw
	J7z2OT5Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xawK4-00000009Fbh-2tkG;
	Tue, 08 Dec 2026 14:37:40 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xawK1-00000009FbN-1lH6;
	Tue, 08 Dec 2026 14:37:39 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D5B3443480;
	Tue,  8 Dec 2026 14:37:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C9A141F0092B;
	Tue,  8 Dec 2026 14:37:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796740656;
	bh=SokaykeNd2q0FwcfC3iKGW+VuksJhpC7+c6+v2ly65c=;
	h=From:To:Cc:Subject:Date;
	b=kDF9hqGbsPoYW63+Mdj7pAFspC7TC3kimyeJpAkE75JIQsf0AdbarBYxmf4+ZCrcH
	 ObXTtHPsflbw5j7CO/XVAc9DhCm/yBLT7Gcpz8LgdDBvybEMTtXKMzEtREVJi5oGdG
	 sPt7H+TktQSPe53XuaFrZYYtuieH2gxLyYskFxCoLXpwqM+05WLS3TqPP+lj2n31Kb
	 59uZaVUbhZpSKNnXKl+9Hwx6Ms3mHeg0j+N29yIw8NY7tZ1WlOkmDuQPc1AfTgHc3M
	 fH/8HLCl7pvC8v58dCVBVnCE5ZvC8CA1WmJVvtxf+70FhNvV4gL1hXKQVMgHIozA8V
	 cy5B+n6+AbrlQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Heiko Stuebner <heiko@sntech.de>,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: linux-kernel@vger.kernel.org,
	"Software, Inc" <source@mvista.com>,
	Alex Marginean <alexandru.marginean@nxp.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Asmaa Mnebhi <asmaa@nvidia.com>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Breathitt Gray <vilhelm.gray@gmail.com>,
	Grygorii Strashko <grygorii.strashko@ti.com>,
	Jan Kotas <jank@cadence.com>,
	Janusz Krzysztofik <jmkrzyszt@gmail.com>,
	Jason Cooper <jason@lakedaemon.net>,
	Jianqun Xu <jay.xu@rock-chips.com>,
	Keerthy <j-keerthy@ti.com>,
	Laurentiu Tudor <Laurentiu.Tudor@nxp.com>,
	Linus Walleij <linusw@kernel.org>,
	linux-acpi@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	Mary Strodl <mstrodl@csh.rit.edu>,
	Mathias Nyman <mathias.nyman@linux.intel.com>,
	Michael Walle <michael@walle.cc>,
	Mika Westerberg <westeri@kernel.org>,
	Peter Korsgaard <jacmet@sunsite.dk>,
	Rosen Penev <rosenp@gmail.com>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	Song Hui <hui.song_1@nxp.com>,
	Thomas Petazzoni <thomas.petazzoni@free-electrons.com>,
	William Breathitt Gray <wbg@kernel.org>
Subject: [PATCH v2 0/9] gpio: Fix 9 critical and high bugs across GPIO drivers and gpiolib
Date: Tue,  8 Dec 2026 14:36:20 +0000
Message-ID: <20261208143729.732005-1-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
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
X-Spam-Status: No, score=-14.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

These issues were reported by Sashiko.

v1 => v2:
 - Rebase onto next-20261207
 - Drop gpio-regmap patch (duplicate of Michael Walle's earlier submission)
 - Rewrite gpiolib: acpi fix using scoped_guard(srcu, &gpio_devices_srcu) and __free(gpio_device_put) per Andy Shevchenko
 - Rework gpio: mvebu chained IRQ teardown and drop Stable tag per Andrew Lunn
 - Rework gpio: mpc8xxx to mask GPIO_IMR and guard mpc8xxx_irq_unmask() before free_irq()
 - Collect Acked-by tag from William Breathitt Gray

Cc: "Software, Inc" <source@mvista.com>
Cc: Alex Marginean <alexandru.marginean@nxp.com>
Cc: Andrew Lunn <andrew@lunn.ch>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Arnd Bergmann <arnd@arndb.de>
Cc: Asmaa Mnebhi <asmaa@nvidia.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>
Cc: Breathitt Gray <vilhelm.gray@gmail.com>
Cc: Grygorii Strashko <grygorii.strashko@ti.com>
Cc: Heiko Stuebner <heiko@sntech.de>
Cc: Jan Kotas <jank@cadence.com>
Cc: Janusz Krzysztofik <jmkrzyszt@gmail.com>
Cc: Jason Cooper <jason@lakedaemon.net>
Cc: Jianqun Xu <jay.xu@rock-chips.com>
Cc: Keerthy <j-keerthy@ti.com>
Cc: Laurentiu Tudor <Laurentiu.Tudor@nxp.com>
Cc: Linus Walleij <linusw@kernel.org>
Cc: linux-acpi@vger.kernel.org
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-gpio@vger.kernel.org
Cc: linux-rockchip@lists.infradead.org
Cc: Mary Strodl <mstrodl@csh.rit.edu>
Cc: Mathias Nyman <mathias.nyman@linux.intel.com>
Cc: Michael Walle <michael@walle.cc>
Cc: Mika Westerberg <westeri@kernel.org>
Cc: Peter Korsgaard <jacmet@sunsite.dk>
Cc: Rosen Penev <rosenp@gmail.com>
Cc: Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>
Cc: Song Hui <hui.song_1@nxp.com>
Cc: Thomas Petazzoni <thomas.petazzoni@free-electrons.com>
Cc: William Breathitt Gray <wbg@kernel.org>

Lee Jones (9):
  gpio: davinci: Validate ngpio against MAX_REGS_BANKS in
    davinci_gpio_probe()
  gpiolib: acpi: Hold gpio_device reference in
    acpi_dev_gpio_irq_wake_get_by()
  gpio: mvebu: Clear and synchronise chained IRQ handlers on unbind
  gpio: rockchip: Unregister gpiochip on pin-range lookup errors
  gpiolib: Avoid undersized array bitmap in set fastpath
  gpio: mlxbf2: Embed context save registers to prevent suspend NULL
    dereference
  gpio: mpc8xxx: Drop stale remove callback and mask IRQs before
    free_irq()
  gpio: mpsse: Allocate DMA-safe buffer in mpsse_write()
  gpio: pcie-idio-24: Fix COS_ENABLE_RISING bit definition

 drivers/gpio/gpio-davinci.c      |   6 +-
 drivers/gpio/gpio-mlxbf2.c       |  14 ++--
 drivers/gpio/gpio-mpc8xxx.c      |  54 ++++++++++------
 drivers/gpio/gpio-mpsse.c        |  12 ++--
 drivers/gpio/gpio-mvebu.c        | 108 ++++++++++++++++++++-----------
 drivers/gpio/gpio-pcie-idio-24.c |   2 +-
 drivers/gpio/gpio-rockchip.c     |  12 ++--
 drivers/gpio/gpiolib-acpi-core.c |  15 +++--
 drivers/gpio/gpiolib.c           |   5 +-
 drivers/gpio/gpiolib.h           |   2 +
 10 files changed, 147 insertions(+), 83 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog


