Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B56C5606A686
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 16:59:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sEe7FAn1;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CZEDx2KQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=8ljWqDQt2iWp7c2DlonLIPKxdl9r46leqfocjEK4eyA=; b=sEe7FAn1TSsWw0W9vpDazt8rM8
	gT/I/JZ3Bc0sOAZ0VHOhPTaEI9maaOBA1nHMFK1T+PzBCGzrQy4eIxhuFAWoFcgdEzTULjw2sypuI
	JlwDc/psFJJOSTeGRs/oV5YBSaHJmZlTJs13LPlX6Jyk1Vhy+FJJlxEThahuNzxqYKOFnPkXXmgfc
	sRbE69dx6KN7hV94jTSM00wwt8u9tE4NtPFzPV9wya2SNaYyE5UKmuNfQl6teWCKjz8uyyLu2lcUr
	xe+Gf2EVRE9eG+84oN//CzQw3tr3C36pzR/HjR8WHEnsEc8iZ++chj7/v3mee23+eGXHzRpYnoVAh
	O3kGUGng==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xac3c-00000006bC2-3RBk;
	Mon, 07 Dec 2026 16:59:20 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xac3b-00000006bBf-2otL;
	Mon, 07 Dec 2026 16:59:19 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0BA5440537;
	Mon,  7 Dec 2026 16:59:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 88EBD1F0093B;
	Mon,  7 Dec 2026 16:59:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796662758;
	bh=8ljWqDQt2iWp7c2DlonLIPKxdl9r46leqfocjEK4eyA=;
	h=From:To:Cc:Subject:Date;
	b=CZEDx2KQu0ZbUqQmEsWwO7ZyhnA81DEiIjEIay5NUH04WZXmL/wp+CjBG17IZpZhR
	 JARCRvrqotpN9ydYmg7/LSLiBubwY4ZOIVOluyO/SSY2EEGYGqC9kv6HMm0sDc2gl+
	 Mx5k7xLIcG1+gsSPKqfwcrOhTzevkJyhXPjErjM6q+BqAHPPymiY/TFRkcodFAqciT
	 7iL6EmfMH0BU/QialcUW7EM1ui/Vv8FmmZzcpGEN20llsmPkg2W+85pmlGdmaGqDlx
	 roOWfiw6V6AHxnL6ReLYEu3kDfjwMBZkvXwGnWtseRVuzB7VUYvXmL6uVbtMZM5s1z
	 m22FDsPN3p1lQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Jacky Huang <ychuang3@nuvoton.com>,
	Shan-Chun Hung <schung@nuvoton.com>,
	linux-arm-kernel@lists.infradead.org
Cc: linux-kernel@vger.kernel.org,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Alan Cox <alan@redhat.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Dongliang Mu <dzm91@hust.edu.cn>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Hemanth Selam <hemanth.selam@gmail.com>,
	Ingo Molnar <mingo@elte.hu>,
	Jingchang Lu <b35083@freescale.com>,
	Jiri Slaby <jirislaby@kernel.org>,
	Ke Zhang <m202171830@hust.edu.cn>,
	linux-serial@vger.kernel.org,
	linux-snps-arc@lists.infradead.org,
	Michael Walle <michael@walle.cc>,
	Mika Westerberg <westeri@kernel.org>,
	Stefan Roese <sr@denx.de>,
	Vineet Gupta <vgupta@kernel.org>,
	Yegor Yefremov <yegorslists@googlemail.com>
Subject: [PATCH 00/10] serial: Fix 10 critical and high bugs across serial drivers
Date: Mon,  7 Dec 2026 16:58:17 +0000
Message-ID: <20261207165913.619240-1-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

These issues were reported by Sashiko.

This series addresses ten critical and high issues across ma35d1,
8250, fsl_lpuart, and arc_uart, grouped by driver.  The fixes cover
alias bounds, clock validation, IRQ locking and sysrq handling,
console section mismatches, IRQ hash locking, GPIO and DMA pointer
teardown, port array cleanup, and ARC UART removal and error paths.

Cc: "Ilpo Järvinen" <ilpo.jarvinen@linux.intel.com>
Cc: Alan Cox <alan@redhat.com>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Dongliang Mu <dzm91@hust.edu.cn>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Hemanth Selam <hemanth.selam@gmail.com>
Cc: Ingo Molnar <mingo@elte.hu>
Cc: Jacky Huang <ychuang3@nuvoton.com>
Cc: Jingchang Lu <b35083@freescale.com>
Cc: Jiri Slaby <jirislaby@kernel.org>
Cc: Ke Zhang <m202171830@hust.edu.cn>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-serial@vger.kernel.org
Cc: linux-snps-arc@lists.infradead.org
Cc: Michael Walle <michael@walle.cc>
Cc: Mika Westerberg <westeri@kernel.org>
Cc: Shan-Chun Hung <schung@nuvoton.com>
Cc: Stefan Roese <sr@denx.de>
Cc: Vineet Gupta <vgupta@kernel.org>
Cc: Yegor Yefremov <yegorslists@googlemail.com>

Lee Jones (10):
  serial: ma35d1: Validate serial alias index in ma35d1serial_probe()
  serial: ma35d1: Set and validate uartclk for port 0 in probe
  serial: ma35d1: Hold port lock across IRQ handler and fix sysrq
  serial: ma35d1: Remove __init from ma35d1serial_console_setup()
  serial: 8250: Hold hash_mutex across serial_link_irq_chain()
  serial: 8250: Clear uart->gpios on unregister and registration failure
  serial: fsl_lpuart: Clear DMA channel pointers in
    lpuart_dma_shutdown()
  serial: fsl_lpuart: Clear lpuart_ports entry on probe error and remove
  serial: arc_uart: Implement remove callback and clear membase on
    failure
  serial: arc_uart: Avoid storing ERR_PTR in port->membase

 drivers/tty/serial/8250/8250_core.c |  9 +++++++-
 drivers/tty/serial/arc_uart.c       | 29 +++++++++++++++++++------
 drivers/tty/serial/fsl_lpuart.c     | 10 +++++++--
 drivers/tty/serial/ma35d1_serial.c  | 33 ++++++++++++++++++-----------
 4 files changed, 60 insertions(+), 21 deletions(-)

-- 
2.56.1.915.g69d5ec7298-goog


