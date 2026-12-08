Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 383DE606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 18:24:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lZXGV3mU;
	dkim=pass (2048-bit key) header.d=wkennington-com.20260707.gappssmtp.com header.i=@wkennington-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=fvuTvZXS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=X2kVNyMjXDEQRqNPNaaBVhgCWoxwclcqUNkFbfyXl0I=; b=lZXGV3mU4HIUMxsdndOl02fLG5
	JjltQXc8YuJoAsfv99JGQ3XpjNNh0y4NxlGgectrfEYjCuoWPEWK/FhsKvXm/RUegJ1ehHbGeuN4D
	xYSe7zNHDsSw2EsxOLrN3xJGpLWC1T8qX5osof4uMTQO1trUBtjiiHU/VPQS0jC0B6OC9riNr7/u8
	arY9hbXxs/G/wGlz52YjJWIRxgjMIdQcLoDCViQNVLQ864wnLE2V3wRpDYiEWooaEsdFgKJcGBsSP
	Q1gSLCtxLvbJH4662UNEEdoUx3mr0pI7yjGJ0TiAej/va3sWRIT2ri6VMqzxDHYm03odsC6nbbXRQ
	yvjmK2bg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xazrH-00000009xmS-0hyw;
	Tue, 08 Dec 2026 18:24:11 +0000
Received: from mail-pf1-x432.google.com ([2607:f8b0:4864:20::432])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xazrD-00000009xkp-3ulL
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 18:24:10 +0000
Received: by mail-pf1-x432.google.com with SMTP id d2e1a72fcca58-8b68e59ab33so103564b3a.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 10:24:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington-com.20260707.gappssmtp.com; s=20260707; t=1796754247; x=1797359047; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=X2kVNyMjXDEQRqNPNaaBVhgCWoxwclcqUNkFbfyXl0I=;
        b=fvuTvZXSXBm20cZokbQh/E1iq/EnYQtv7GNd1nltBgLjwFB87V+GS+kz/7AqdVD56v
         q2Mw0LkR7QKsmboPjGkt0yEDRZIfTXXOUyMhJtJDGnlQEOvvYGdi61+SllRgJ4t9PH0O
         4rtZsPNmA2aTOiOQ7q2QczHDmrXm1QfKwOrQixcoCSPpIw8UpZW+j8/4QUyvaS113ZI/
         Dls4PAhyDpiJB0POlG5zyPt+jCP8tt8Elno7sf1DFY3Z/adaHTKSiYrNaa0+DCKMIUz4
         jVPnPx4vs/K+IWyGkM2I0cel245/9yFCXzZIenDl1flXI3xhl0PtcRt8zJLjP3tdpIPP
         sYzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796754247; x=1797359047;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X2kVNyMjXDEQRqNPNaaBVhgCWoxwclcqUNkFbfyXl0I=;
        b=nsTaPfj7zolQ+Uct5JIYUDNGOnHGRHBw0jGh92EgMo8ObKF2YWLmihojOvVEMJaA4m
         DUcMMUugramWf2vUyKtdvFzPKLPOQMH1d8pFiKD13mXUJKBYHwbqSHZRf3vxZ+QnDPCE
         kmSh69jHjaQIuWFkrtrm3Pb6vKLs9hGJAHptlJK2fRsYthof7+z3PmagcIJRqs8fD1xN
         BQi7o0gCaQDPbrXVIiPh+/82AcPVt1m7Wns6JY59lVKjJ+CMcZ70JMA5OXm2DFkLz2G3
         REdbdJJ2pFhBb+SMno4KGV6j1esMtEMta3Yz6/JKutSayhrHqW20eRnl8a9Fbjk3ImsQ
         y8OQ==
X-Forwarded-Encrypted: i=1; AL+hErFAjtz4yUB4Dlv5i7KImrzPd4pMLfvWwEYquAgpcFdUrVqXcGpfSFzc/JsVa/BPubUnzOocIqlVxZ8jdEkb2rkB@lists.infradead.org
X-Gm-Message-State: AB4q+uGtYKTBfVLr3IBbupdcQX61SQ8vfuOHmAWji2mkDKOma33LM817
	h5HnTFdV4Yl7b1TT9OtKhVdiGja7DRUUh9BH6hZ6tl5P0NKQGXS8Jh4uAnP4Ib3XaDo=
X-Gm-Gg: AZFdTZevd27luKI3lVTzTTyOvmnbLlM/2WU8z9sm4f/Rc65WYLh8vkDzSGgVk79cMsG
	vn3KQL/PRmsZZRdFh0EaZ7lZSvs1Vwv2u3r99+RbSgTqE0jD6Q6/+6I241z3PaWb027UZtDd6Rq
	YSS5kgRJBUuCSeUDuiWIutYbb7FXW/PhxLN9XCyqTB4NTr2SynM23pgj8zUXanI/DtCZq3wTZe8
	fOi0mSb8PkUQ2yjkoLHMmTbOdTS9uTjo2HKQPCy7gsNSOezP5zjwmQSI1QWBpZg1xxFkoBXvk3Y
	/k/x2T40IjiJ2cjKyXsPbAavYLcUOKpQ/Ntp8dAIx+8UdtcMQ4fP2EWSHmsX+EEdxy5ZMKj7oj+
	0U2UjZc8IFH7xf4n0dml0DZaFdUVen9Fidgmph0E17cO/YGLrS5xVlrI64AJitXX4s0OJQNFM4U
	lFM4XtUMZbNxbE9VKA4q/tbu9TSIfC1Qm2ZMkL7a3LbkPCKq5I90qtSTLujgaCfpwNEpWozHV0V
	jM17JmixTH0kGabUG+TwByfxip8V09emgY+TOuQUoHJYXYZ60vd4WlCw/PjVsOq24ETwelU2f1N
	tlfNprHMlUXmlgn0Cio3KIq0aXyYlZGBLUMA1cdhmSsPs2k6Ug6SDTmT8QVuEKifFkEXxBkX10T
	yJ8xwF2Fgpg6b1Q==
X-Received: by 2002:a05:6a00:8012:b0:89f:7ac5:9d4f with SMTP id d2e1a72fcca58-8e4fb5bc1e5mr410753b3a.2.1796754247010;
        Tue, 08 Dec 2026 10:24:07 -0800 (PST)
Received: from wak.c.googlers.com.com (246.21.127.34.bc.googleusercontent.com. [34.127.21.246])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4f88fcef6sm231503b3a.1.2026.12.08.10.24.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:24:06 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Corey Minyard <corey@minyard.net>
Cc: Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Avi Fishman <avifishman70@gmail.com>,
	Tomer Maimon <tmaimon77@gmail.com>,
	Tali Perry <tali.perry1@gmail.com>,
	Patrick Venture <venture@google.com>,
	Nancy Yuen <yuenn@google.com>,
	Benjamin Fair <benjaminfair@google.com>,
	openipmi-developer@lists.sourceforge.net,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	openbmc@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	"William A. Kennington III" <william@wkennington.com>
Subject: [PATCH 0/5] ipmi: kcs_bmc: Fix probe, remove, and unbind handling
Date: Tue,  8 Dec 2026 18:23:59 +0000
Message-ID: <cover.1796754196.git.william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_102407_982251_67E3B631 
X-CRM114-Status: GOOD (  14.10  )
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series fixes probe, remove, and unbind handling in the BMC-side KCS
drivers. The problems were found while making it possible to unbind the
NPCM KCS device at runtime and have the hardware stay quiet afterwards.

Patches 1 and 2 fix the kcs_bmc core. Both device drivers request their
shared IRQ before kcs_bmc_add_device() initializes kcs_bmc->lock, and a
failed client add_device() leaves the device on kcs_bmc_devices with
earlier clients still registered against memory that devres then frees.

Patch 3 fixes the Aspeed probe ordering and adds the missing unwind when
kcs_bmc_add_device() fails, including the OBE polling timer.

Patch 4 makes the NPCM driver quiesce the whole channel (KCSnCTL, KCSnIE,
KCSnIC, KCSnST, and a pending KCSnDI byte) before requesting the IRQ and
on teardown, and frees the shared IRQ in remove() instead of leaving it
to devres.

Patch 5 fixes a use-after-free in kcs_bmc_cdev_ipmi. remove_device()
frees the client state right after misc_deregister(), which does not
wait for open file descriptors, so a process holding /dev/ipmi-kcsN open
across an unbind keeps operating on freed memory. The state is now
refcounted, and file operations return -ENODEV once the device is gone.

Testing: the series builds with W=1 on arm64 with both device drivers
and both client drivers enabled, and was booted on an arm32 NPCM730G BMC
(v7.4-rc6, base 36727e33dc6a) where KCS channel 1 shares its IRQ with
npcm7xx-lpc-bpc. On that board we verified:
- Normal host-to-BMC IPMI traffic over /dev/ipmi-kcs1 before and after
  unbind/rebind.
- Sysfs unbind of npcm-kcs-bmc clears KCS1CTL IBF/OBE IRQ enables and
  KCS1IE (to 0x00), preserves SMIPOL with inactive output levels in
  KCS1IC, sets KCS1ST to ERROR_STATE with SMS_ATN cleared (tested with
  SMS_ATN set before unbind), detaches the shared IRQ handler cleanly
  while npcm7xx-lpc-bpc remains registered, and causes zero BMC IRQ
  activity when the host attempts KCS transfers while unbound.
- kcs_bmc_cdev_ipmi (patch 5): -EBUSY on second open, -EINTR on a
  signal-interrupted blocking read(), ioctls and close/reopen, unbind
  while /dev/ipmi-kcs1 is held open (blocked read() wakes with -ENODEV,
  blocked poll() wakes with POLLHUP|POLLERR, post-unbind read/write/ioctl
  return -ENODEV, close() frees cleanly, rebind restores /dev/ipmi-kcs1),
  and 20 concurrent close()/unbind + rebind race cycles (run both under
  live host KCS traffic and while quiescent) with zero kernel warnings.

An earlier 5.15 prototype of patch 4 was also tested on an NPCM845
board. Patch 3 (kcs_bmc_aspeed) is build-tested only, so testing on
Aspeed hardware would be appreciated.

Not addressed here: nuvoton-common-npcm7xx.dtsi maps lpc_kcs with a
0x40 byte region, which puts KCS3IE at offset 0x40 one byte past the
syscon regmap range. That predates this series and needs a separate
devicetree fix.

William A. Kennington III (5):
  ipmi: kcs_bmc: Initialize device state before requesting shared IRQ
  ipmi: kcs_bmc: Roll back registration on kcs_bmc_add_device() failure
  ipmi: kcs_bmc_aspeed: Mask IRQs before request and unwind probe
    failure
  ipmi: kcs_bmc_npcm7xx: Quiesce hardware fully on probe and remove
  ipmi: kcs_bmc_cdev_ipmi: Refcount state across open files on remove

 drivers/char/ipmi/kcs_bmc.c           |  14 ++-
 drivers/char/ipmi/kcs_bmc_aspeed.c    |  43 ++++---
 drivers/char/ipmi/kcs_bmc_cdev_ipmi.c | 157 +++++++++++++++++++++-----
 drivers/char/ipmi/kcs_bmc_device.h    |   1 +
 drivers/char/ipmi/kcs_bmc_npcm7xx.c   |  73 ++++++++++--
 5 files changed, 234 insertions(+), 54 deletions(-)


base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
-- 
2.56.1.987.g2ec0ab4260-goog


