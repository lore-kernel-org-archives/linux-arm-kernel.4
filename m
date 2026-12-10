Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3224C606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 23:50:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Zw+wl2WX;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=QPUxCOgs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=3pqxCVh/lC5fyvOGsZMs5c0ofp63VxYtVRlCtjsQXPs=; b=Zw+wl2WX97n9nc
	M6E2QOdlPfcLbmeNoorptFEt+hnqerZg7qFRnIDbwjgoj0FBc7nz5Hi6nVY2dfc+dQWxjkJYT/IlD
	lGDtX4F8j2VfrDwhaXKBU9sBjTNZXCG19yUlg1p0HUsuNa9RMOq9Q+oRyL0ONjgVgD2o5A/3xgioi
	UZfRpATm2W4CLLRTEf+QoJD7PK1ME5kz/YcuyPgqDCbGbsQYX50zYtCcHGP21TjEEXHWDgxwJTElp
	3nquRobR30VRbbB2H5Hd0fqletJ48QZ4CE4eCOG41k1Z/uJH6IThdvYMJ5I/A69Q1mRfUBWKKVvD8
	D4gCeH4hn40UI7nxdHdQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbnuU-0000000Gt2u-42EM;
	Thu, 10 Dec 2026 23:50:50 +0000
Received: from mail-pf1-x461.google.com ([2607:f8b0:4864:20::461])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbnuN-0000000Gszj-3sK5
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 23:50:45 +0000
Received: by mail-pf1-x461.google.com with SMTP id d2e1a72fcca58-8dfd7870927so124498b3a.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 15:50:43 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796946643; x=1797551443;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3pqxCVh/lC5fyvOGsZMs5c0ofp63VxYtVRlCtjsQXPs=;
        b=YDLW8OR7W3+MVsrju7Gh2mzmX9nBdmPelgeQQifhgNhgekJlIYQSP8Xfif17lclJwD
         HbpVRDNDYFeyk/d0/hZ240/EOxHbnqXUsI84Vc7nMQ8NFy5GHa1hvtJ+dhtt7OALdFXu
         ekkFHt0ifcdufTPQvPfKsLAXP/tGv/3hhYEKqCfGV3W/f+dQLXVNlNKK10dooP5VytIa
         HC3Dlyui/TJGtJR/EkCHzDKxmeB/8ocSwbGiLGEjpjwCz/UCrfMF6LYV03hKMkSXUOcD
         wZU1EBZC2d9bBsaKerWXMdVvqVc+4O3xXxEpq4ljoZYBEeQNIky+Xzq5BLn+UXqel2aj
         yWDg==
X-Forwarded-Encrypted: i=1; AL+hErH5qXpAA52K3zwTpOspQzL+6E9QpTmx5ZuGjw9BWSXi2F9qfqWK5ejs8/Wg4Cl7kdy3e556W0cAJgqHAMEZJLKZ@lists.infradead.org
X-Gm-Message-State: AB4q+uFKJ3goeRHBg1usWGdJMU9/3pTT7/1Wt1/F+HI1kitiDKFrTjkf
	v0MofUskWb2W0aB/RBdrabS34jQNmgRO/9YCeEy65rGHsab6H+nZPeDdauLBCCYn/lZJ96aYutE
	bppC68mj2C3dCz2nDxfazYy78nbLmfH3onIDSHRE9BVaZEFxm8jINNx2qt4EDIqsW/uJ3nal0tP
	D+2zsYvwROAta/iT86F3JWc+kZim3OWk1dnrkw9LteY3UC6bC5Sq3lGPryXdW8GaDTft7XqL1qw
	mfbLefvShDFlF+uw2a4KXnGkgJei2PuPn4=
X-Gm-Gg: AZFdTZfuHFEg65Xuz/ekBR88/TqZu11pRUvBKFEMaz+XvQSJVCEsTdp66humTKuZtO7
	UF9fnA8xNKK6vVGq9Zzf43es5ngCDx0HKGTqeKYEiF+Nvo/J6FJead6w2Te6bodVhlJzMbgatBP
	8W2AU0pfXZZkWmexrZYMM6A2pa/aT0bfal+/ahNRL+fHlLuBktonbI7yQdBH+dfIuJg+zQIJ4dT
	BdffjPNzlE6J1CgTx/Zy9M2KRrZDMcNzUdnNvPKcbaZC0+wfabfRZWDwHtJiS94uWj6Vgof+wxc
	WZwgSP47wlqlLjhmf4fSgSOESqZzeAc9PxOehz1toNiZW39DrJW5Wv7I1jvdPVWQSYUPimyoMs8
	yRM+rptGdv4obkb24hYRtKC5aeUiLk22fHlm09zs3kdvgbf7Yf52AEK3VC9xIR6/c
X-Received: by 2002:a17:90b:58f0:b0:3b5:c6b9:7de6 with SMTP id 98e67ed59e1d1-3b8ba8131a3mr549768a91.51.1796946642904;
        Thu, 10 Dec 2026 15:50:42 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com ([144.49.247.127])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b8bf4f4560sm102377a91.8.2026.12.10.15.50.42
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 10 Dec 2026 15:50:42 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-544019b1831so5266611cf.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 15:50:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796946641; x=1797551441; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3pqxCVh/lC5fyvOGsZMs5c0ofp63VxYtVRlCtjsQXPs=;
        b=QPUxCOgsXSo5opI6uN8XUOD19yS+FIkPbGIzrM3ZGYsxPcgG2ayyifzZVKKQ3qr9FS
         Q6mTV8k1tST5glkj89jBh33EXGFepOyjl4wM4tCZVhFVGp/+Ftd4UhIedwWKlTYwj6d4
         rhuJvGmaM++tHTJTTi93l2AvaoY1QW0Y5r+hA=
X-Forwarded-Encrypted: i=1; AL+hErHhoBTifw67UCZpOE7dYcTrq4vU5mkHfOnkVAIuBxUVLU7PHxdIfnQ3xbG+tpTWIcLSfx4uNy3Y1kQwyPkFcMTm@lists.infradead.org
X-Received: by 2002:a05:622a:454:b0:55c:a5d2:c1d5 with SMTP id d75a77b69052e-55e991b48e5mr21112921cf.12.1796946641191;
        Thu, 10 Dec 2026 15:50:41 -0800 (PST)
X-Received: by 2002:a05:622a:454:b0:55c:a5d2:c1d5 with SMTP id d75a77b69052e-55e991b48e5mr21112651cf.12.1796946640708;
        Thu, 10 Dec 2026 15:50:40 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e9a761f12sm4799201cf.12.2026.12.10.15.50.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 15:50:39 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: soc@kernel.org
Cc: Sander Speetjens <sander.speetjens@gmail.com>,
	Stefan Wahren <wahrenst@gmx.net>,
	Guenter Roeck <linux@roeck-us.net>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Alex Guo <alexguo1023@gmail.com>,
	Safocl Stollmannovic <safocl88@gmail.com>,
	Peter Robinson <pbrobinson@gmail.com>,
	Tomasz Unger <tomasz.unger@yahoo.pl>,
	Gregor Herburger <gregor.herburger@linutronix.de>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	Jai Luthra <jai.luthra@ideasonboard.com>,
	Umang Jain <umang.jain@ideasonboard.com>,
	Paul Elder <paul.elder@ideasonboard.com>,
	Kieran Bingham <kieran.bingham@ideasonboard.com>,
	Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
	Dave Stevenson <dave.stevenson@raspberrypi.com>,
	Dom Cobley <popcornmix@gmail.com>,
	Phil Elwell <phil@raspberrypi.com>,
	Alexander Winkowski <dereference23@outlook.com>,
	Juerg Haefliger <juerg.haefliger@canonical.com>,
	Manuel Ebner <manuelebnerli@mailbox.org>,
	linux-arm-kernel@lists.infradead.org,
	arnd@arndb.de,
	khilman@kernel.org,
	bcm-kernel-feedback-list@broadcom.com
Subject: [GIT PULL 4/5] Broadcom drivers changes for 7.5
Date: Thu, 10 Dec 2026 15:50:19 -0800
Message-ID: <20261210235020.1277655-4-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210235020.1277655-1-florian.fainelli@broadcom.com>
References: <20261210235020.1277655-1-florian.fainelli@broadcom.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_155043_973805_A048238F 
X-CRM114-Status: GOOD (  15.66  )
X-Spam-Score: -2.9 (--)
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
X-Spam-Status: No, score=-24.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,INCLUDES_PULL_REQUEST,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://github.com/Broadcom/stblinux.git tags/arm-soc/for-7.5/drivers

for you to fetch changes up to a2227d693bb80e4aed6e5f9293e4a8722db7ca8f:

  hwmon: add Raspberry Pi PMIC driver (2026-12-07 10:15:13 -0800)

----------------------------------------------------------------
This pull request contains Broadcom SoC drivers changes for 7.5, please
pull the following:

- Sander adds the Raspberry Pi PMIC hwmon driver along with the firmware
  ADC property tag and its registration on Pi 5, and cleans up the
  Raspberry Pi firmware driver (child device tracking, barrier
  documentation, style fixes)

- Gregor adds reboot mode support to the Raspberry Pi firmware driver
  along with the binding update

- Jai and Dave update the VideoCore vchiq/vchiq-mmal drivers: adding
  driver data helpers, Bayer and gray formats, ISP parameters and stats,
  moving headers to include/linux, VideoCore shared memory (vc-sm-cma)
  support and zero copy, and sending data to MMAL ports

- Peter adds the BCM2712 revD compatible check to the Raspberry Pi
  firmware driver

- Alex adds checks of the required IRQ lookup results in the BRCMSTB
  GISB driver

- Safocl removes duplicate extern declarations in the BRCMSTB SoC driver

- Tomasz fixes a vchiq kernel-doc Return section

----------------------------------------------------------------
Alex Guo (1):
      bus: brcmstb_gisb: Check required IRQ lookup results

Dave Stevenson (5):
      platform/raspberrypi: vchiq-mmal: Reset buffers_with_vpu on port_enable
      platform/raspberrypi: Add VideoCore shared memory support
      platform/raspberrypi: vchiq-mmal: Use vc-sm-cma to support zero copy
      platform/raspberrypi: vchiq-mmal: Support sending data to MMAL ports
      platform/raspberrypi: vchiq: Register vc-sm-cma as a platform driver

Gregor Herburger (3):
      firmware: raspberrypi: reorder rpi_firmware_property_tag enum
      dt-bindings: raspberrypi,bcm2835-firmware: Include 'reboot-mode.yaml'
      firmware: raspberrypi: Add reboot mode support

Jai Luthra (6):
      platform/raspberrypi: vchiq: Store audio device in driver management struct
      platform/raspberrypi: vchiq-mmal: Include missing headers
      platform/raspberrypi: vchiq-mmal: Move headers to include/linux
      platform/raspberrypi: vchiq-mmal: Support ISP parameters and stats
      platform/raspberrypi: vchiq-mmal: Support bayer and gray formats
      platform/raspberrypi: vchiq: Add helpers for vchiq driver data

Peter Robinson (1):
      firmware: raspberrypi: Add bcm2712 revD compatible check

Safocl Stollmannovic (1):
      soc: bcm: brcmstb: fix duplicate extern declarations

Sander Speetjens (8):
      firmware: raspberrypi: Add blank line after declaration in response_callback
      firmware: raspberrypi: Fix indentation of return statement
      firmware: raspberrypi: Add blank line after declaration in probe error path
      firmware: raspberrypi: Document memory barriers in property list path
      firmware: raspberrypi: Store child devices in struct rpi_firmware
      soc: bcm2835: raspberrypi-firmware: Add PMIC ADC property tag
      firmware: raspberrypi: Register PMIC hwmon driver on Pi 5
      hwmon: add Raspberry Pi PMIC driver

Tomasz Unger (1):
      platform/raspberrypi: vchiq: Fix kernel-doc Return section

 .../arm/bcm/raspberrypi,bcm2835-firmware.yaml      |   9 +
 Documentation/hwmon/index.rst                      |   1 +
 Documentation/hwmon/raspberrypi-pmic-hwmon.rst     |  49 ++
 MAINTAINERS                                        |   8 +
 drivers/bus/brcmstb_gisb.c                         |   6 +
 drivers/firmware/Kconfig                           |   2 +
 drivers/firmware/raspberrypi.c                     | 118 ++-
 drivers/hwmon/Kconfig                              |  11 +
 drivers/hwmon/Makefile                             |   1 +
 drivers/hwmon/raspberrypi-pmic-hwmon.c             | 298 ++++++++
 drivers/platform/raspberrypi/Kconfig               |   2 +
 drivers/platform/raspberrypi/Makefile              |   1 +
 drivers/platform/raspberrypi/vc-sm-cma/Kconfig     |   9 +
 drivers/platform/raspberrypi/vc-sm-cma/Makefile    |   5 +
 drivers/platform/raspberrypi/vc-sm-cma/vc_sm.c     | 813 +++++++++++++++++++++
 drivers/platform/raspberrypi/vc-sm-cma/vc_sm.h     |  64 ++
 .../raspberrypi/vc-sm-cma/vc_sm_cma_vchi.c         | 513 +++++++++++++
 .../raspberrypi/vc-sm-cma/vc_sm_cma_vchi.h         |  64 ++
 .../platform/raspberrypi/vc-sm-cma/vc_sm_defs.h    | 304 ++++++++
 .../raspberrypi/vchiq-interface/vchiq_arm.c        |  13 +-
 .../raspberrypi/vchiq-interface/vchiq_dev.c        |   2 +-
 drivers/platform/raspberrypi/vchiq-mmal/Kconfig    |   3 +-
 .../platform/raspberrypi/vchiq-mmal/mmal-vchiq.c   |  92 ++-
 drivers/soc/bcm/brcmstb/pm/pm.h                    |   6 +-
 .../linux/raspberrypi}/mmal-common.h               |   8 +
 .../linux/raspberrypi}/mmal-encodings.h            |  67 ++
 .../linux/raspberrypi}/mmal-msg-common.h           |   0
 .../linux/raspberrypi}/mmal-msg-format.h           |   0
 .../linux/raspberrypi}/mmal-msg-port.h             |   0
 .../linux/raspberrypi}/mmal-msg.h                  |   0
 .../linux/raspberrypi}/mmal-parameters.h           |  86 +++
 .../linux/raspberrypi}/mmal-vchiq.h                |   1 +
 include/linux/raspberrypi/vc_sm_cma_ioctl.h        | 105 +++
 include/linux/raspberrypi/vc_sm_knl.h              |  76 ++
 include/linux/raspberrypi/vchiq_arm.h              |   9 +
 include/linux/raspberrypi/vchiq_bus.h              |  10 +
 include/soc/bcm2835/raspberrypi-firmware.h         |  23 +-
 37 files changed, 2720 insertions(+), 59 deletions(-)
 create mode 100644 Documentation/hwmon/raspberrypi-pmic-hwmon.rst
 create mode 100644 drivers/hwmon/raspberrypi-pmic-hwmon.c
 create mode 100644 drivers/platform/raspberrypi/vc-sm-cma/Kconfig
 create mode 100644 drivers/platform/raspberrypi/vc-sm-cma/Makefile
 create mode 100644 drivers/platform/raspberrypi/vc-sm-cma/vc_sm.c
 create mode 100644 drivers/platform/raspberrypi/vc-sm-cma/vc_sm.h
 create mode 100644 drivers/platform/raspberrypi/vc-sm-cma/vc_sm_cma_vchi.c
 create mode 100644 drivers/platform/raspberrypi/vc-sm-cma/vc_sm_cma_vchi.h
 create mode 100644 drivers/platform/raspberrypi/vc-sm-cma/vc_sm_defs.h
 rename {drivers/platform/raspberrypi/vchiq-mmal => include/linux/raspberrypi}/mmal-common.h (85%)
 rename {drivers/platform/raspberrypi/vchiq-mmal => include/linux/raspberrypi}/mmal-encodings.h (64%)
 rename {drivers/platform/raspberrypi/vchiq-mmal => include/linux/raspberrypi}/mmal-msg-common.h (100%)
 rename {drivers/platform/raspberrypi/vchiq-mmal => include/linux/raspberrypi}/mmal-msg-format.h (100%)
 rename {drivers/platform/raspberrypi/vchiq-mmal => include/linux/raspberrypi}/mmal-msg-port.h (100%)
 rename {drivers/platform/raspberrypi/vchiq-mmal => include/linux/raspberrypi}/mmal-msg.h (100%)
 rename {drivers/platform/raspberrypi/vchiq-mmal => include/linux/raspberrypi}/mmal-parameters.h (88%)
 rename {drivers/platform/raspberrypi/vchiq-mmal => include/linux/raspberrypi}/mmal-vchiq.h (99%)
 create mode 100644 include/linux/raspberrypi/vc_sm_cma_ioctl.h
 create mode 100644 include/linux/raspberrypi/vc_sm_knl.h

