Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77DE7606A331
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 13:49:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aiAU/yLz;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OFrE9IeM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=j2Hrg0HAUa659awyY26bVWkYsL8rIvgWfwFzH7gQwT8=; b=aiAU/yLzMEdvQavdtvTGOiSncW
	7R05AMQCxP+uIBPFgoadTPUB/c7os5iZzFx09zz6qAqGwz9yBZQkdTX5VPUWJ/+MJNKSdP8oxwDZN
	tR6AUFjgfSvhy4DOjWiver61dJjmzm+o+8XR6kBjTihDasNRQVbql8SlxHo3zgFVIo93iSp1QRDsH
	Fp11m5ZPZMHzrjMW01PgmVq9l0n7NscUVEa5R7bHKCO2Cb1/MZiX08k5oVx5Bj/62JsOHN+VCQMEG
	RWpEhBeDMduMIlMkKGeNslk/q+8HckxPxLi4JCX7Eobz4B23fWrmr3fhnKBjWLzEolPJKmbMJlVQk
	De/7ISYg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc0zi-00000000qYY-3Cnh;
	Fri, 11 Dec 2026 13:49:06 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc0zh-00000000qYL-2sDA;
	Fri, 11 Dec 2026 13:49:05 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1600342D9D;
	Fri, 11 Dec 2026 13:49:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DEE211F0092B;
	Fri, 11 Dec 2026 13:48:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796996945;
	bh=j2Hrg0HAUa659awyY26bVWkYsL8rIvgWfwFzH7gQwT8=;
	h=From:To:Cc:Subject:Date;
	b=OFrE9IeMNf3atfhvQqWCR8TvNZOdk6fkttUK/z+i4ivuwGHcJxKBWkwVimxIH7H3H
	 Xjsu0GwESQCOo8VDDOcJDUdxtKQifzZ9XZhJb6uahSISi7jm2d1oD5LEOx6pmtZNZ5
	 yUN2SfsaJEH/xiQ+G3rkTmiRTa8VX0ZCPXOpulYuTwkLdzfCWjZk03SNRanVyJ7kTg
	 SpT1DAFZuqLJHwtEvdb6NrDCh+MsNRGTcX8vjM9tz8Jxm+lhJW96VB+aR/Bzh0wnxU
	 BGHKe8Odqpk6HlcOVXHfhunt6PiyUS77Z8X0EH3QtYBM/zgm1wmrp90zPDtNObveRy
	 KG9I7qCBIuLXQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Heiko Stuebner <heiko@sntech.de>,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: linux-kernel@vger.kernel.org,
	"David S. Miller" <davem@davemloft.net>,
	"Ji-Ze Hong (Peter Hong)" <peter_hong@fintek.com.tw>,
	"N. van Kempen" <waltje@uwalt.nl.mugnet.org>,
	Akshay Bhat <akshay.bhat@timesys.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Casey Fitzpatrick <casey.fitzpatrick@timesys.com>,
	Christer Beskow <chbe@kvaser.com>,
	Cunhao Lu <1579567540@qq.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Henning Colliander <henning.colliander@evidente.se>,
	Jakob Unterwurzacher <jakob.unterwurzacher@theobroma-systems.com>,
	Jimmy Assarsson <extja@kvaser.com>,
	Johan Hovold <johan@kernel.org>,
	kernel@pengutronix.de,
	Kvaser AB <support@kvaser.com>,
	Laurence Culhane <loz@holmes.demon.co.uk>,
	linux-can@vger.kernel.org,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Martin Elshuber <martin.elshuber@theobroma-systems.com>,
	Max Staudt <max@enpas.org>,
	Oliver Hartkopp <socketcan@hartkopp.net>,
	Pavel Skripkin <paskripkin@gmail.com>,
	Pengpeng Hou <pengpeng@iscas.ac.cn>,
	Philipp Tomsich <philipp.tomsich@theobroma-systems.com>,
	Randy Dunlap <rdunlap@infradead.org>,
	Sebastian Haas <haas@ems-wuensche.com>,
	Vincent Mailhol <mailhol@kernel.org>,
	Wolfgang Grandegger <wg@grandegger.com>
Subject: [PATCH 00/10] can: Fix lifecycle, bounds, and locking issues
Date: Fri, 11 Dec 2026 13:47:43 +0000
Message-ID: <20261211134857.3855305-1-lee@kernel.org>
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

These issues were reported by Sashiko.

This series fixes ten lifecycle, bounds-checking, error-unwind, and
locking bugs across the CAN core and drivers.

Cc: "David S. Miller" <davem@davemloft.net>
Cc: "Ji-Ze Hong (Peter Hong)" <peter_hong@fintek.com.tw>
Cc: "N. van Kempen" <waltje@uwalt.nl.mugnet.org>
Cc: Akshay Bhat <akshay.bhat@timesys.com>
Cc: Andrew Morton <akpm@linux-foundation.org>
Cc: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Casey Fitzpatrick <casey.fitzpatrick@timesys.com>
Cc: Christer Beskow <chbe@kvaser.com>
Cc: Cunhao Lu <1579567540@qq.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Heiko Stuebner <heiko@sntech.de>
Cc: Henning Colliander <henning.colliander@evidente.se>
Cc: Jakob Unterwurzacher <jakob.unterwurzacher@theobroma-systems.com>
Cc: Jimmy Assarsson <extja@kvaser.com>
Cc: Johan Hovold <johan@kernel.org>
Cc: kernel@pengutronix.de
Cc: Kvaser AB <support@kvaser.com>
Cc: Laurence Culhane <loz@holmes.demon.co.uk>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-can@vger.kernel.org
Cc: linux-rockchip@lists.infradead.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>
Cc: Martin Elshuber <martin.elshuber@theobroma-systems.com>
Cc: Max Staudt <max@enpas.org>
Cc: Oliver Hartkopp <socketcan@hartkopp.net>
Cc: Pavel Skripkin <paskripkin@gmail.com>
Cc: Pengpeng Hou <pengpeng@iscas.ac.cn>
Cc: Philipp Tomsich <philipp.tomsich@theobroma-systems.com>
Cc: Randy Dunlap <rdunlap@infradead.org>
Cc: Sebastian Haas <haas@ems-wuensche.com>
Cc: Vincent Mailhol <mailhol@kernel.org>
Cc: Wolfgang Grandegger <wg@grandegger.com>

Lee Jones (10):
  can: rockchip_canfd: Initialise timestamp delayed work once in probe
  can: can327: Validate DLC and skip payload copy on RTR frames
  can: hi311x: Hold hi3110_lock across CAN_MODE_START in
    hi3110_do_set_mode()
  can: f81604: Anchor TX URBs to urbs_anchor
  can: f81604: Cancel clear_reg_work on f81604_start() failure
  can: f81604: Cancel clear_reg_work after unregistering URBs on close
  can: kvaser_pciefd: Bound DMA word index against DMA buffer size
  can: ucan: Validate error and RTR frame lengths in ucan_rx_can_msg()
  can: ems_usb: Prevent double-free of RX DMA buffers in
    unlink_all_urbs()
  can: ems_usb: Call close_candev() before ems_usb_write_mode() on close

 drivers/net/can/can327.c                      | 17 +++++++++----
 .../can/kvaser_pciefd/kvaser_pciefd_core.c    | 17 ++++++++++---
 .../net/can/rockchip/rockchip_canfd-core.c    |  2 ++
 .../can/rockchip/rockchip_canfd-timestamp.c   |  8 ++++++-
 drivers/net/can/rockchip/rockchip_canfd.h     |  1 +
 drivers/net/can/spi/hi311x.c                  |  7 +++---
 drivers/net/can/usb/ems_usb.c                 | 14 +++++++----
 drivers/net/can/usb/f81604.c                  |  5 +++-
 drivers/net/can/usb/ucan.c                    | 24 +++++++++++++++++--
 9 files changed, 75 insertions(+), 20 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog


