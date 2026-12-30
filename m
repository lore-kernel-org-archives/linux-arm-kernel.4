Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EB11606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 20:19:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FUmOZQAh;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qcBjr0Ik
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:MIME-Version:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=hGimBQC3szVCz1qWfdMrSbmELREjwWlvTvBy1HWTu1g=; b=FUmOZQAhT+vDtWhFUT1B0Ep3jt
	tRPrhM96SYhQPBzYc3AIN59vqbQdiR4ldhXf15KPqKCgF6cSwqKIMeC2FJFR9myws5RO8YqIO1Gt7
	dDHUlyTxGTrTILJ8UFHw8PnQs7K+Kqsjo0GXinfTXDNowGJyVxBVYuIOYeiBAP9YQhcbkWBGLqCHi
	93DBvPvef/FqNtyHduuUPmVFDwtEyd97ZKSffhPkpZZ00OpaRYn7DgaG+oOZGVxfbUMR+ZJcUIdzl
	uFAYHMrLEHAfcLVlqaA9furl9fZsTFfY/9yzAgFBdKgC5Xtt4CJtgrx5pOH/Dxr7rQqiKZWlMNnwP
	NZjGD+Bw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj08K-00000006MCJ-3iXI;
	Wed, 30 Dec 2026 20:18:52 +0000
Received: from mail-oo1-xc2d.google.com ([2607:f8b0:4864:20::c2d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj08H-00000006MAr-3fyv
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 20:18:51 +0000
Received: by mail-oo1-xc2d.google.com with SMTP id 006d021491bc7-716b58a4365so4012928eaf.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 12:18:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798661928; cv=none;
        d=google.com; s=arc-20260327;
        b=Hh9zr85BKNGaC06H6l+hMA1xSu3wnj4nJ+gdacafXKPErpgddxq05mTsIHMrVB123r
         vO81nYY63ywmOnl+IfNwp1b3nJ/0TOcuK65bJ0OY8zArB4ltWo6KSAzJCH8VJuqsuxxe
         xq+nJ6xNn6xkjWcMCqZBjHAR7YxGzYjQLln7Gvc1aX1kxWiGk1GEfo/P0AXv+HzcwdVA
         2IJy+LOkz2jFXmd3i+1U9IBPAuEbNO8vDfPi/qAsaJ3XJYiCI70m96TID9hl2hIxlwMp
         pCW+ScJtXMhyujNfhpmSKTFlVsVYwrDIWFETQBLSDsaT3GVQjCn0JqPScpqadsS8xzz1
         IA+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=hGimBQC3szVCz1qWfdMrSbmELREjwWlvTvBy1HWTu1g=;
        fh=43X6Yc6Lewm8dHcrf4agyLmVkpfceWlasPCDea/4qq0=;
        b=mWBFKqdwjDVffVCrifDqj9PV4EZvcAlXTQ+nSTHJRfbO59EzZ4k8LQVuyP/as4HUyA
         miTnwUw9Q7+D7dKMz6og94Cg5yVEy6VRrYDUtvLZVJy934yypfYeTX59KrsfDPfVB1Wp
         Kknt1H2ccF780GmhaOpXV9W6B0GxMSFnbRP6WkLbtAQZEif6dDJocdg+GH6Lccv1OrHb
         Xm3t9bVQ5gFLYS10fJiJv/TcrgEWayfUZnq7lqSdFq4PyC21G6dDBP2E5TA9G11E+Cy/
         0s2QUM/fg8OE810sxMlem8x5c4/zLhLv6wU/cl65jGVqqxyzQaRUNYQ/Uec+t2HrqRxR
         XJtQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798661928; x=1799266728; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hGimBQC3szVCz1qWfdMrSbmELREjwWlvTvBy1HWTu1g=;
        b=qcBjr0Iklhv/i3sq4oH7aLCyPrulPo9I9BajP6Vcr5tmGrd3k5+qKLHhJEfM06+/aq
         Q9qIpe3iex2AxJqO9HBXQfos4U+h76So38ybHTHlEX9mVQ2uFTFa3ap3wVzocIVxT6Zx
         NW5V/rkzr0avjeGffCG9eppb4gdpi26qE3+gVUrDd9e88yjhuApU74iYm7qjs8FMl32D
         z1EPVOd1DFi4fdfH3m04069bfddAZ76n2I+eFLp3FtBiZplAu5z4O4r3XXmn+q9R2+b0
         Sw3oCsUYyrZTVQJWB2FJL5S2xr3DnY39M5PsuEfLwv8+3wtAke/Vdqc8WaBoD2tqWyAf
         Fukw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798661928; x=1799266728;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=hGimBQC3szVCz1qWfdMrSbmELREjwWlvTvBy1HWTu1g=;
        b=AkzFmipJFiE1Bo9Uxw77jSItnLJk6DMKBgGl3bWIDYz5GFBbJGYfJ1p/heSg1T9rJV
         OPYhQWbrLU6+3hzvDHcneKv/0yBi7JLt40BCdNrbjdvH9hkXlpSM7XDDwcMKMml6QjPW
         VBilxRCbYPHkRDtkjreu0fIUoD7n5/fM3jxGKr3SYxmAeQBfbm+5p6VMty2XTltOIBzO
         +HDRAtUjVVP37ePAPymbbkArqhSc4krUkfYhYvMyQ6RA+DafAfFUXKSUe2UZ8J4izW0s
         sFIqZXhB8rUb27mjuB60tGu1wzXMgArM0oaq7DBYKQtFrV1n8pOVOORG8ffr97lAqe74
         HEeA==
X-Forwarded-Encrypted: i=1; AL+hErEXolePbT+GRVR0xfHdrUWKxItYx7zXdI2xT3FrW7kphZBh+RE+kCD3/yN0M5lc0W/890d7GPPgepdHkkyAgBC3@lists.infradead.org
X-Gm-Message-State: AB4q+uFYsjjM5TK/fpU2SoW1MMlPxD0HnYTvQDOAFdhLuceCq/LcooEt
	HFfRzu5z6gLN5hWW0vSMIN/Hi78ZlVO19ziaH2dB2JM5siXFGX3ywP8FK9RRvURXraDhQbl6mO2
	BE64FeNySo47BP88hAz1LZCUKUCbEJsydnxQX
X-Gm-Gg: AZFdTZdDctLFdb/Gv2UtxpKdWO4Ym6g6lpEWNOzET3FBEN0Xpi2nsZkJbvlJPWxWvJ2
	LqLQOX7arm8BGJxexXgc7T88T8ZR0IWdMJEOjKWyfb5k/3RWlPKVcSjcPvaMTE9kfNGlSzBaMX6
	kXCSdbfUSHGw9WcMIrV0DqkdB4L1odl9V1WtwO7nnNddCLBYHliy03E6q2DJrk8Zq/Yzg5hqoSi
	uR5Bm2IOwIX7LM8tewxw2OO2/BYA5/ATEHNX3+Yk40juYEgUIsMdpG6HPnlijVPsoLv7bGjzRzz
	vHqXEd55PtIuyK6ABXrCzh5at76X0AKR6GIHmfU/cR0+v2oLnM312xD5N2wCIwlQZp0mmPfPvx+
	l4+YR1qUePhD/5qrB8c/ouRoJci+PlaVg0BLYtJ74i1Wikn0Rt/k5RPiEXWZg/draZooPXAHFwH
	1wXqBUrZWYJ7iEz8mESA==
X-Received: by 2002:a05:6820:907:b0:740:3e63:3629 with SMTP id
 006d021491bc7-7403e633ce3mr18874013eaf.5.1798661928426; Wed, 30 Dec 2026
 12:18:48 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Jassi Brar <jassisinghbrar@gmail.com>
Date: Wed, 30 Dec 2026 15:18:37 -0500
X-Gm-Features: Aa3M54r4cwMwpC8hf2IQDQPk4ylQLRFf_cmQjUJY6U42UM49ce3lygCTt4nPnh0
Message-ID: <CABb+yY1t0BJa9OHo767XM3gegKfR9y6dj4jtcrZmHwt5_Lk64w@mail.gmail.com>
Subject: [GIT PULL] Mailbox changes for v7.5
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Linux Kernel Mailing List <linux-kernel@vger.kernel.org>, 
	linux-arm-kernel <linux-arm-kernel@lists.infradead.org>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_121849_933006_1CBC2998 
X-CRM114-Status: GOOD (  14.61  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Linus,

The following changes since commit 0c2bc7e77f8a46125d6da37a048612fe7dd4be24:

  Linux 7.4-rc7 (2026-12-13 14:02:06 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/jassibrar/mailbox.git
tags/mailbox-v7.5

for you to fetch changes up to 378d1cd62e071d086eec9aa9a0a480d432861fcd:

  mailbox: marvell-mhu: add Marvell MHU driver (2026-12-20 13:02:54 -0500)

----------------------------------------------------------------
mailbox: updates for v7.5

- core: add and document direct synchronous transmit API, allow
   #mbox-cells = <0> without custom xlate, match mailboxes by fwnode,
   serialize mbox_free_channel() against double shutdown, only reset
   txdone_method to POLL when supported, and downgrade missing mboxes
   property log to debug
- amd: add PL Mailbox soft IP controller driver and DT bindings
- apple: add DockChannel FIFO controller driver and DT bindings
- arm-mhu: initialize channel registers before controller registration in
   doorbell, and fail mhuv3 frame init if devres cleanup registration fails
- bcm: fix potential use-after-free during removal in bcm-flexrm and bcm-pdc
- google: add Laguna MailBox Array (goog-mba) driver and DT bindings
- marvell: add MHU driver and DT bindings for OcteonTx/OcteonTx2
- mtk-cmdq: wait for GCE to execute chained jump before completing tasks and
   apply mminfra_offset to error resume address
- pcc: complete transfer with -EIO on platform error and release probe
   resources on failure
- qcom: remove IPCC IRQ domain via devm to avoid ISR use-after-free, skip
   of_node_put() on phandle parse failure in IPCC, select REGMAP_MMIO for
   APCS IPC, and add MSM8952 APCS and Camano IPCC bindings
- riscv: convert SBI MPXY to direct synchronous transmit and validate shmem
   bounds in message send helpers
- sun6i-msgbox: switch to devm for clock and controller registration and
   synchronize IRQ during channel shutdown
- ti-msgmgr: return -EIO on queue error in ti_msgmgr_send_data() and use
   unsigned IDs in ti_msgmgr_of_xlate()
- zynqmp-ipi: fix CPU hotplug state and SGI error-path cleanup, drop
   redundant percpu IRQ disable, and put parent DT node after reading buffer
   resources
- misc: convert open-coded subsys_initcall()/module_exit() to
   subsys_platform_driver() across drivers

----------------------------------------------------------------
Aditya Choudhury (1):
      dt-bindings: mailbox: qcom-ipcc: document the Camano
Inter-Processor Communication Controller

Alexandre Rapaille (1):
      mailbox: Don't log an error for a missing mboxes entry

Anup Vishwakarma (1):
      mailbox: Serialize mbox_free_channel() to prevent double shutdown

Ben Levinsky (2):
      dt-bindings: mailbox: Add AMD PL Mailbox IP
      mailbox: Add AMD PL Mailbox soft IP controller

Breno Leitao (1):
      mailbox: pcc: Complete the transfer when the platform flags an error

Douglas Anderson (5):
      mailbox: Only reset txdone_method to POLL if controller supports polling
      mailbox: Allow #mbox-cells = <0> without specifying a custom xlate
      mailbox: Find a matching mailbox by fwnode rather than device
      dt-bindings: mailbox: Add Google Laguna MailBox Array
      mailbox: goog-mba: Introduce the goog-mba mailbox driver

George Cherian (2):
      dt-bindings: mailbox: add Marvell MHU
      mailbox: marvell-mhu: add Marvell MHU driver

Guangshuo Li (2):
      mailbox: bcm-flexrm: Fix potential use-after-free during removal
      mailbox: bcm-pdc: Fix potential use-after-free during removal

Jason-jh Lin (1):
      mailbox: mtk-cmdq: Add mminfra_offset to the error resume address

Jassi Brar (3):
      mailbox: add direct synchronous transmit API
      mailbox: document direct synchronous transmit
      mailbox: convert RISC-V SBI MPXY to direct transmit

Jiawen Liu (1):
      mailbox: arm_mhuv3: fail frame init if cleanup cannot be registered

Lee Jones (8):
      mailbox: qcom-ipcc: Skip of_node_put() on phandle parse failure
      mailbox: ti-msgmgr: Use unsigned IDs in ti_msgmgr_of_xlate()
      mailbox: riscv-sbi-mpxy: Validate shmem bounds in message send helpers
      mailbox: qcom-ipcc: Remove IRQ domain via devm to avoid ISR use-after-free
      mailbox: sun6i-msgbox: Use devm for clock and controller registration
      mailbox: sun6i-msgbox: Synchronise IRQ during channel shutdown
      mailbox: arm_mhu_db: Initialise channel registers before
controller registration
      mailbox: ti-msgmgr: Return -EIO on queue error in ti_msgmgr_send_data()

Michael Reeves (2):
      dt-bindings: mailbox: apple: Add DockChannel mailbox
      mailbox: apple: Add DockChannel FIFO controller

Muzaffer Kadir (1):
      dt-bindings: mailbox: qcom: Add MSM8952 APCS compatible

Olivia Wen (1):
      mailbox: mtk-cmdq: Wait for GCE to take the chained jump

Peng Fan (1):
      mailbox: Convert to subsys_platform_driver()

Pengpeng Hou (1):
      mailbox: qcom-apcs-ipc: select REGMAP_MMIO

Prasanna Kumar T S M (3):
      mailbox: zynqmp-ipi: Fix CPU hotplug state cleanup
      mailbox: zynqmp-ipi: Fix SGI cleanup on request_percpu_irq() failure
      mailbox: zynqmp-ipi: Remove redundant percpu IRQ disable

Sudeep Holla (1):
      mailbox: pcc: Release probe resources on failure

Zhu Jun (1):
      mailbox: zynqmp: Put the parent node after reading buffer resources

 .../bindings/mailbox/amd,pl-mailbox-2.1.yaml       |   71 ++
 .../bindings/mailbox/apple,t8112-dockchannel.yaml  |   88 ++
 .../bindings/mailbox/google,lga-mailbox-array.yaml |  271 +++++
 .../devicetree/bindings/mailbox/marvell,mhu.yaml   |   61 +
 .../bindings/mailbox/qcom,apcs-kpss-global.yaml    |    5 +
 .../devicetree/bindings/mailbox/qcom-ipcc.yaml     |    1 +
 Documentation/driver-api/mailbox.rst               |  346 +++++-
 MAINTAINERS                                        |   19 +
 drivers/clk/clk-rpmi.c                             |    3 -
 drivers/irqchip/irq-riscv-rpmi-sysmsi.c            |    3 -
 drivers/mailbox/Kconfig                            |   45 +
 drivers/mailbox/Makefile                           |    8 +
 drivers/mailbox/amd-pl-mailbox.c                   |  378 +++++++
 drivers/mailbox/apple-dockchannel.c                |  367 ++++++
 drivers/mailbox/arm_mhu_db.c                       |   19 +-
 drivers/mailbox/arm_mhuv3.c                        |    7 +-
 drivers/mailbox/bcm-flexrm-mailbox.c               |    4 +-
 drivers/mailbox/bcm-pdc-mailbox.c                  |    3 +-
 drivers/mailbox/goog-mba-trace.h                   |  115 ++
 drivers/mailbox/goog-mba.c                         | 1193 ++++++++++++++++++++
 drivers/mailbox/mailbox-xgene-slimpro.c            |   13 +-
 drivers/mailbox/mailbox.c                          |  191 +++-
 drivers/mailbox/marvell_mhu.c                      |  233 ++++
 drivers/mailbox/mtk-cmdq-mailbox.c                 |   63 +-
 drivers/mailbox/pcc.c                              |   45 +-
 drivers/mailbox/qcom-ipcc.c                        |   33 +-
 drivers/mailbox/riscv-sbi-mpxy-mbox.c              |   39 +-
 drivers/mailbox/sun6i-msgbox.c                     |   73 +-
 drivers/mailbox/ti-msgmgr.c                        |    8 +-
 drivers/mailbox/zynqmp-ipi-mailbox.c               |   49 +-
 drivers/pmdomain/riscv/riscv-rpmi-device-power.c   |    3 -
 include/linux/mailbox/apple-dockchannel.h          |   31 +
 include/linux/mailbox/goog-mba-message.h           |  104 ++
 include/linux/mailbox/riscv-rpmi-message.h         |   17 +-
 include/linux/mailbox_client.h                     |    9 +-
 include/linux/mailbox_controller.h                 |   42 +
 36 files changed, 3759 insertions(+), 201 deletions(-)
 create mode 100644
Documentation/devicetree/bindings/mailbox/amd,pl-mailbox-2.1.yaml
 create mode 100644
Documentation/devicetree/bindings/mailbox/apple,t8112-dockchannel.yaml
 create mode 100644
Documentation/devicetree/bindings/mailbox/google,lga-mailbox-array.yaml
 create mode 100644 Documentation/devicetree/bindings/mailbox/marvell,mhu.yaml
 create mode 100644 drivers/mailbox/amd-pl-mailbox.c
 create mode 100644 drivers/mailbox/apple-dockchannel.c
 create mode 100644 drivers/mailbox/goog-mba-trace.h
 create mode 100644 drivers/mailbox/goog-mba.c
 create mode 100644 drivers/mailbox/marvell_mhu.c
 create mode 100644 include/linux/mailbox/apple-dockchannel.h
 create mode 100644 include/linux/mailbox/goog-mba-message.h

