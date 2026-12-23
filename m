Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B466F606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 14:35:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qLtOMM5E;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iZyZfBX/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=jHeW3bN+BSib3GriW/J21ntOG6oMy3L9gWE0/PI5gSc=; b=qLtOMM5E/MElxYGEoCv7cgE59g
	5cleCkW+IUtOAFwi/9bJG7ya/R7Ez8+4K0OrR3RfiIBIZjzeyNVBXcwwe59X54Z+HVT7Nz9rcrxBw
	3FQsiwZAmOGea3FWr3iO7fMvkN+csLmIopdUD9KLI6KypFCJahjMBjxzLBcTxYJlHhgYgT1kFuxdI
	/A0ogeLNV25tHouHFqfixUgtxN5uWKPaaFPBnsuEtbMsb9qRUtgKSUD8bibHY1w1Oz29dn5c5j7Ng
	NPat9NUzuEVrBFrzqRs9wLZ4mvy0I7woJsompudoxxz6/b/BTwbzrMSpheSVdmEJMZ/hzHD7O+xxw
	+PZad48g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgNQr-0000000DeCs-3ETF;
	Wed, 23 Dec 2026 14:35:09 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgNQq-0000000DeCa-2h21;
	Wed, 23 Dec 2026 14:35:08 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C430B6013A;
	Wed, 23 Dec 2026 14:35:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 72C981F000D9;
	Wed, 23 Dec 2026 14:35:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798036507;
	bh=jHeW3bN+BSib3GriW/J21ntOG6oMy3L9gWE0/PI5gSc=;
	h=From:To:Cc:Subject:Date;
	b=iZyZfBX/+JoYlBAZb/dF/Eel9w++LZwrcqOu7/XwaOuSu2DG09N/bItoKAx7N6YsH
	 Hesqmnm7UeC7zZdNB9BR4QH5Oh1XzyqMwbyrwGRvBdbcWG8hQGUz1wt7eGm5YzqTre
	 M2u3UDh+x3HOZcHzXSatRFiAxATlCl56CZV9HNrriK+E/hZmEjWfUDWRu+YNHRwY0Z
	 fSAdzt3zuzs6ZjvkXqjfjk8XWVRMTMg37Jf7/leojFlQJ5LWYCe8V8zUQIOgFsAKku
	 CNEr/JZHAhCCpaDtbZvLyzYxU6BtIkQGaMETJVhuCDUc14B3J4Rb2CDS9T73IB6mkc
	 UgsV2sZGBX42A==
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
	Casey Fitzpatrick <casey.fitzpatrick@timesys.com>,
	Christer Beskow <chbe@kvaser.com>,
	Cunhao Lu <1579567540@qq.com>,
	Henning Colliander <henning.colliander@evidente.se>,
	Jakob Unterwurzacher <jakob.unterwurzacher@theobroma-systems.com>,
	Jimmy Assarsson <extja@kvaser.com>,
	kernel@pengutronix.de,
	Kvaser AB <support@kvaser.com>,
	Laurence Culhane <loz@holmes.demon.co.uk>,
	linux-can@vger.kernel.org,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Martin Elshuber <martin.elshuber@theobroma-systems.com>,
	Max Staudt <max@enpas.org>,
	Oliver Hartkopp <socketcan@hartkopp.net>,
	Pavel Skripkin <paskripkin@gmail.com>,
	Philipp Tomsich <philipp.tomsich@theobroma-systems.com>,
	Sebastian Haas <haas@ems-wuensche.com>,
	Vincent Mailhol <mailhol@kernel.org>,
	Wolfgang Grandegger <wg@grandegger.com>
Subject: [PATCH v4 00/10] can: Fix locking, lifetime, DMA bounds, and URB teardown bugs
Date: Wed, 23 Dec 2026 14:33:45 +0000
Message-ID: <20261223143500.2034586-1-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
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
X-Spam-Status: No, score=-15.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

These issues were reported by Sashiko.

This series fixes ten bugs across CAN drivers covering delayed-work
re-initialisation, DLC/frame-length validation, locking around mode
changes, USB URB anchoring and teardown ordering, DMA buffer bounds
checks, and RX DMA buffer double-free prevention.

v3 => v4:
 - Rebase onto latest linux-next
 - rockchip_canfd (patch 1): move rkcanfd_timestamp_stop_sync() to the
   start of rkcanfd_chip_start() before rkcanfd_chip_set_reset_mode() so
   any re-armed timestamp work is drained before asserting reset
 - can327 (patch 2): clarify the non-RTR line-length check wording in the
   commit message (no code change)
 - f81604 (patch 5): clear priv->clear_flags after cancelling
   clear_reg_work on the f81604_set_normal_mode() error path
 - f81604 (patch 6): remove the redundant initial f81604_set_reset_mode()
   call in f81604_close(), clear priv->clear_flags after cancelling
   clear_reg_work, and serialise f81604_set_mode() against open/close
   with a state_lock mutex and closing flag (initialised to true in
   probe and held across f81604_start() in f81604_open(), returning
   -ENETDOWN when closing or !netif_running()) so a racing bus-off
   restart worker cannot interleave open or leave carrier up during close
 - kvaser_pciefd (patch 7): advance pos by the validated nr_words
   matching the Classical/FD payload bounds check and document the
   can_cc_dlc2len() Classical CAN clamp in the commit message
 - ems_usb (patch 9): clarify the commit message to cover both
   disconnect-after-close and partial-restart double-free paths (no code
   change)

v2 => v3:
 - Rebase onto latest linux-next
 - can327 (patch 2): note -ENODATA error return accurately in the commit
   message (no code change)
 - f81604 (patch 6): align commit message with the teardown sequence and
   still enter reset mode in f81604_close() unless the device was
   disconnected (-ENODEV)
 - kvaser_pciefd (patch 7): bound DMA reads using the Classical/FD frame
   length while preserving the existing can_fd_dlc2len() word stride
 - ucan (patch 8): replace non-existent netdev_warn_ratelimited() with
   if (net_ratelimit()) netdev_warn()

v1 => v2:
 - Rebase onto latest linux-next
 - can327 (patch 2): fold Reviewed-by from Max Staudt
 - hi311x (patch 3): expand commit message to document both
   close_candev() reorderings in hi3110_open() and hi3110_stop()
 - f81604 (patches 5-6): pass a register_urbs flag to f81604_start() so
   URBs are registered only on open (not bus-off recovery) after
   controller reset, guard f81604_start_xmit() and f81604_set_mode()
   with netif_running(), and order f81604_close() as netif_tx_disable()
   -> f81604_unregister_urbs() -> close_candev() -> cancel_work_sync()
   -> netif_tx_disable() -> f81604_set_reset_mode()
 - kvaser_pciefd (patch 7): use can_cc_dlc2len() for Classical CAN
   frames (when KVASER_PCIEFD_RPACKET_FDF is clear)

Cc: "David S. Miller" <davem@davemloft.net>
Cc: "Ji-Ze Hong (Peter Hong)" <peter_hong@fintek.com.tw>
Cc: "N. van Kempen" <waltje@uwalt.nl.mugnet.org>
Cc: Akshay Bhat <akshay.bhat@timesys.com>
Cc: Casey Fitzpatrick <casey.fitzpatrick@timesys.com>
Cc: Christer Beskow <chbe@kvaser.com>
Cc: Cunhao Lu <1579567540@qq.com>
Cc: Heiko Stuebner <heiko@sntech.de>
Cc: Henning Colliander <henning.colliander@evidente.se>
Cc: Jakob Unterwurzacher <jakob.unterwurzacher@theobroma-systems.com>
Cc: Jimmy Assarsson <extja@kvaser.com>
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
Cc: Philipp Tomsich <philipp.tomsich@theobroma-systems.com>
Cc: Sebastian Haas <haas@ems-wuensche.com>
Cc: Vincent Mailhol <mailhol@kernel.org>
Cc: Wolfgang Grandegger <wg@grandegger.com>

Lee Jones (10):
  can: rockchip_canfd: Initialise timestamp delayed work once in probe
  can: can327: Validate DLC and skip payload copy on RTR frames
  can: hi311x: Hold hi3110_lock across CAN_MODE_START in
    hi3110_do_set_mode()
  can: f81604: Anchor TX URBs to urbs_anchor
  can: f81604: Register URBs only on open and cancel work on start error
  can: f81604: Unregister URBs before close_candev() and cancelling work
  can: kvaser_pciefd: Bound DMA word index against DMA buffer size
  can: ucan: Validate error and RTR frame lengths in ucan_rx_can_msg()
  can: ems_usb: Prevent double-free of RX DMA buffers in
    unlink_all_urbs()
  can: ems_usb: Call close_candev() before ems_usb_write_mode() on close

 drivers/net/can/can327.c                      | 17 +++--
 .../can/kvaser_pciefd/kvaser_pciefd_core.c    | 25 +++++--
 .../net/can/rockchip/rockchip_canfd-core.c    |  3 +
 .../can/rockchip/rockchip_canfd-timestamp.c   |  6 +-
 drivers/net/can/rockchip/rockchip_canfd.h     |  1 +
 drivers/net/can/spi/hi311x.c                  |  7 +-
 drivers/net/can/usb/ems_usb.c                 | 14 ++--
 drivers/net/can/usb/f81604.c                  | 70 +++++++++++++++----
 drivers/net/can/usb/ucan.c                    | 38 +++++++---
 9 files changed, 137 insertions(+), 44 deletions(-)

-- 
2.98.0.rc2.307.g244b56dba8-goog


