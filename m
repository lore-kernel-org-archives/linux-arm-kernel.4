Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ADAE606A6BC
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 16:57:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Y8epreQF;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C/mu2iuB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Vj8/V70QMVKXdnnkVO8RYHrYK9IbGa19i6HQBIcOkbY=; b=Y8epreQF7LdM6Z1cJ1ryB0LZj1
	Gi5OYyV56VwyjEGMAHl8npVLVjoDIdDVx6szWD9Obo22V5mfc9Kg7nzn+LrByT3L7VyAjwW9WE0F3
	1qi3y9JikeykXms9LitSsyYlMdOi66y2i5uBA4HxTt5wVfcoWovAjB4PB47PsUZlZVVXK2e2U0eTV
	raUqs5ra66i8VcnAcnsVjKNid+faKAFDPDaDR7dvlaSXekKkQHyunpQKACaZnaFTUvqC7sA5dnyGs
	mUarPa1C9Gdh29B8uXoJQG6gNdmjKUM6r8cJ2FBX/lA/Ld2ytpGBL5xPsA+LRtyaKLb1rfZhYQEyE
	WtKw73Kg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfghj-00000008bkK-0IZg;
	Mon, 21 Dec 2026 16:57:43 +0000
Received: from mail-oo1-xc36.google.com ([2607:f8b0:4864:20::c36])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfghg-00000008bjN-35mE
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 16:57:42 +0000
Received: by mail-oo1-xc36.google.com with SMTP id 006d021491bc7-730d908d5bdso1008661eaf.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 08:57:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797872259; x=1798477059; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Vj8/V70QMVKXdnnkVO8RYHrYK9IbGa19i6HQBIcOkbY=;
        b=C/mu2iuBfY7eM1BYKrKbURwznmSpp0Uib2XdqtVmfSdGqmGaAHIu6nbdydPIjsEvjR
         RMoiA+HDNFhys0tnA4Gd5FiorIp8aI3jfWidzIEYTV2itggGWZb5jlvjcq0eRL5wo4Vf
         UanqDecdKw1BbQy1+vnVApNPKYeibURwCxm9caPy7r2us4ha0UvfzPMwqkMfOrBOt1YN
         9twLEdSTADTASElt34rgu+cSfXs9e6fhSFwkeOOTlNkwyhQGeWRRKL+pptYweXZRtX1y
         nXIdtieuWB+Ut5/TyI2lseflAO01g6U5XbF0FXAnTSdwQr3eOIhAtC3Z2yqARvepycrh
         AK3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797872259; x=1798477059;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Vj8/V70QMVKXdnnkVO8RYHrYK9IbGa19i6HQBIcOkbY=;
        b=f4EpJ1CeK+2LEgrZE4q19Golex1HbeHxvJgKyxEGGCz2ZwOguQxuTDQh0FNMBckuez
         7w4MNkAwUFDwKs0iuvIVJx9cwIWKZc6V8rWqsxvThuhWgzv0N0jk9IH0tTJQIxlE4p5B
         qbYVnDFbglGQVgvEE+Ogn+w6uEXn1e0nLUMGzduM4yETmRPLAmsKSRHewNj4U0Oz9GgG
         Euq3A2Ze87TOIrsAmNRW32Een8S6uSBK+hu+aOkimjrVBIj5a2LhtMhxPZWVDUd8J/6N
         1VwOHu5g7y7nt+zl1J0DGGj9L36oMUxQxiG27oJf3l4heDWANuT/33oqTUwepXf1uIn7
         0ElA==
X-Forwarded-Encrypted: i=1; AL+hErGKPLP4zAdvFFZ9AIp5dXjUpz8C6h5Ox4kOZrG86TXoB5kEGtui6qhOpsF+N56ecXS9hLPjLIudOW2Ezl4bJXYM@lists.infradead.org
X-Gm-Message-State: AB4q+uG6MzFRit9941flNpsoMbfifUNF5FArmKEoX1LDBA7+51DHzLqA
	mZ/PiBty5PZ4hQAsi1kq9A5n9pBkXGsA4bNo3/dI/KkWs2NHYIK3/M6T
X-Gm-Gg: AZFdTZdQjusCjxexW7U3V8hM4szFDd1MbBIb77mFLq+YjY+/Wk1idSnnFIk6E05T6uH
	rt08zMJdOwfnHA000dZKy+kyueqioRDZ1mLsBBWxkIbiwzFO1Un5I1GuuKKz/seC1OadycneFif
	XKxHEFa3Q27p7mVz2LLve2GqDgbX7wuBpLjbDwAO6gQlHftk/wecuFcibR1ZJkRhYqOC+wJGX4P
	l6crgOeCcJuu19mh2ZUWGL1gFfRbjj8a3bCH8PUvxNCcds2ex57UkigEvgDam0UkPV0n++wpl95
	l0jL+LW+vZrMcQ4nnyTgAkFmOsfLrtC377u0JH++/7MlkT4EKBIoifFbTgE0P/vuviafHhjSVIZ
	L7OsjBQCk+19q8AL7PVRDEC+H7h/LjaIlK+zl0HwFIuY6yQ1mD7uIKiKPWXI3g+1HFqhBWiLlyD
	fEfVwi+AWFRAYaoqZEdA4SYV0lAS3XOhL6r/2rvUOZlW//i8cAJcnFoR8pO+D7NctfHrAoQ/XbM
	OnUGz5iiRGHkdNRke/22A7vxtOd8QMMSFjDS9a0AYClrORatjtSZHJbBacm6tt6uHlG+KwzlN8w
	7Nhqydg/ynGM8PZ+1kK5ieU5dDg6QYHvIs5ETelWLzzqROldlvxk1T0Jyn23qZ9Xqctde8Qrmnc
	/qp5uXxsgKVKH
X-Received: by 2002:a05:6820:f027:b0:71d:88e8:ca27 with SMTP id 006d021491bc7-72ec8675480mr5877361eaf.81.1797872259193;
        Mon, 21 Dec 2026 08:57:39 -0800 (PST)
Received: from hp ([71.12.40.102])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e683e5a62sm5685590eaf.7.2026.12.21.08.57.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:57:38 -0800 (PST)
From: Tim Michals <tcmichals@gmail.com>
To: Jassi Brar <jassisinghbrar@gmail.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	linux-sunxi@lists.linux.dev,
	linux-remoteproc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Tim Michals <tcmichals@gmail.com>
Subject: [PATCH v4 0/7] Add Allwinner A523 message box and XuanTie E906 remoteproc support
Date: Mon, 21 Dec 2026 10:56:54 -0600
Message-ID: <20261221165702.2096171-1-tcmichals@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_085740_793921_5427A8D0 
X-CRM114-Status: GOOD (  32.42  )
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds a driver for the message box of the Allwinner A523,
A527 and T527 (sun55i) and a remoteproc driver for their T-Head XuanTie
E906 RISC-V core, with bindings, DT nodes and KUnit tests.

v3: https://lore.kernel.org/linux-sunxi/20261101185735.762559-1-tcmichals@gmail.com/

Changes in v4 (details in each patch):
  - Message box binding: allwinner,tx-done-irq is dropped; it chose
    driver behaviour, not hardware (Krzysztof, Sashiko).
  - Message box: TX done always uses the receiver bank's write
    interrupt; the 1 ms poll mode is removed. A message for a full FIFO
    is held and written from the write interrupt, so send_data() no
    longer returns -EBUSY and the core never keeps a message it has
    not handed over. The write status is cleared and the interrupt
    armed in the same locked section as the FIFO write, and a channel
    is never re-armed once its shutdown has started (Sashiko).
  - Remoteproc: the vring work takes rproc->lock and runs only while
    the core is running, as stm32 and imx_dsp do; reported on v2 too,
    v3 did not fix it (Sashiko).
  - Remoteproc: the crash interrupt is removed from the driver and the
    binding: the A523 has no line for it (Krzysztof, Sashiko).
  - Remoteproc binding: the memory-region description says why the
    regions are optional (they depend on the firmware, not on the SoC)
    and which layouts are valid: none, or the vring and buffer pool
    first (in DRAM or in an E906 SRAM), then dram and trace, in that
    order. v2 and v3 did not say it (Krzysztof). Note that when the
    vring and buffer pool sit in an E906 SRAM, the DT memory-region
    and vring descriptor addresses are host physical addresses (mapped
    to the E906 address space by the firmware).
  - Both drivers: <linux/mod_devicetable.h> dropped (Uwe).
  - Remoteproc: system sleep is refused unless the core is stopped, no
    boot starts between suspend and resume, a reset error from stop is
    returned, and the vrings of up to four virtio devices can be
    kicked (Sashiko).
  - Remoteproc: depends on PM, as the power domains need it (Sashiko;
    the kernel test robot reported a KUnit build error without it on
    v3). KUnit: __force on the __iomem casts (Sashiko).
  - KUnit: the tests move to drivers/mailbox/tests/ and
    drivers/remoteproc/tests/, and the remoteproc test symbol is renamed
    SUNXI_RPROC_KUNIT_TEST.
  - Both drivers and their tests: lines wrapped to 80 columns where a
    clean break exists.
  - Rebased on next-20261218.

Notes for review:
  - The remap register (0x07010364, PRCM) is shared with the DSP: bit 1
    shares the 512 KiB SRAM A3_2 with the E906's subsystem, bit 0
    belongs to the DSP. The driver maps only this register and
    read-modify-writes bit 1, which is safe while no other Linux driver
    writes it. It can move to a syscon or the R-CCU, or SRAM A3_2 can
    be described through the sunxi SRAM driver (allwinner,sram), if
    preferred.
  - Message box: the mailbox core does not tell a controller when a
    blocking send times out. A message held for a full FIFO can then
    still be sent after the client got -ETIME, and its TX done can
    complete a newer request. Closing this needs a change in the core.
    The remoteproc driver does not block on sends (tx_block is false),
    so it is not affected.
  - System suspend with the E906 running is not supported: sleep would
    cut power to the core and its SRAM, so the driver refuses it with
    -EBUSY until the core is stopped.
    The message box has no PM callbacks, as sun6i-msgbox: the receive
    interrupt enable and the write threshold are set when a channel is
    started (at remoteproc probe), so a sleep state that powers off the
    block would need a resume handler. After suspend to idle with the
    E906 stopped, the E906 starts and exchanges messages; suspend to
    RAM was not tested.
  - Merging: patches 1, 2 and 6 are for the mailbox tree, 3, 4 and 7
    for remoteproc, and 5 for sunxi. Patch 5 needs the bindings in
    patches 1 and 3.

Testing on a Radxa Cubie A5E (A527), Linux 7.1 PREEMPT_RT and PREEMPT
with the same driver and test files:
  - KUnit under UML with DEBUG_SPINLOCK: 66 results from the 60 test
    cases (one case runs 7 parameters), all passed.
  - KUnit on the board, built in and as modules: 35 and 25 test
    cases, all passed.
  - System sleep: refused with the E906 running; with it stopped, a
    real suspend to idle woken by the RTC, then start and 2000 rpmsg
    pings without loss.
  - PREEMPT_RT: rpmsg ping and stress (100k messages, 16 in flight)
    from DDR and SRAM, message box unbind/bind, 100 remoteproc
    stop/start cycles; no errors in dmesg.
    The same with PROVE_LOCKING and DEBUG_ATOMIC_SLEEP: one report, in
    virtio_rpmsg_bus.c and not in these drivers (get_a_tx_buf() takes a
    mutex in a wait_event_interruptible_timeout() condition).
  - Every slab allocation in remoteproc start, stop and probe and in
    message box probe failed once (fail-nth): each error path in these
    drivers unwinds, and the next attempt succeeds.
    In remoteproc probe this also hits a bug in the core: when
    device_add() fails, rproc_add() calls put_device() and drops the
    only reference, so rproc_char_device_remove() then uses the freed
    rproc and the driver's rproc_free() puts it again (kobject_put()
    WARN on a freed kobject). next-20261218 has the same code. A patch
    that removes that put_device() can follow, if wanted.
  - PREEMPT with PROVE_LOCKING and DEBUG_ATOMIC_SLEEP: the same rpmsg,
    unbind/bind and stop/start runs; no lockdep report. Unbinding while
    a program polls an rpmsg endpoint can hit the WARN_ON(!ept) in
    rpmsg_poll(): rpmsg_eptdev_poll() checks eptdev->ept before it
    takes ept_lock.
  - On next-20261218, each patch on its own: W=1 with GCC 16.2 and
    clang 21.1, as modules, no warnings. On 7.1 also built in, and on
    next-20261218 as COMPILE_TEST on 32-bit ARM (clang).
    dt_binding_check clean; dtbs_check (Cubie A5E) introduces no new
    warnings (one pinctrl warning, not from this series, remains).
    checkpatch --strict: only the MAINTAINERS note on 1 and 3 (the
    entries come with the drivers in 2 and 4 and cover those files).
  - sparse (C=2) clean on the new files.

Tools: Claude Code (Anthropic) helped review the code against the v3
comments, write the KUnit tests, run the board tests and draft commit
messages. Every change was reviewed by the author, and all tests above
ran on the author's board.

Thanks to Krzysztof Kozlowski and Uwe Kleine-König for reviewing v3,
and to Krzysztof Kozlowski, Chen-Yu Tsai and Rob Herring for v1 and v2.

Tim Michals (7):
  dt-bindings: mailbox: Add Allwinner A523 message box
  mailbox: sun55i: Add Allwinner A523 message box driver
  dt-bindings: remoteproc: Add Allwinner A523 RISC-V remote processor
  remoteproc: sunxi: Add Allwinner A523 XuanTie E906 driver
  arm64: dts: allwinner: a523: Add message box and remoteproc nodes
  mailbox: sun55i: Add KUnit tests
  remoteproc: sunxi: Add KUnit tests

 .../mailbox/allwinner,sun55i-a523-msgbox.yaml |  136 ++
 .../allwinner,sun55i-a523-rproc.yaml          |  152 ++
 MAINTAINERS                                   |   17 +
 .../arm64/boot/dts/allwinner/sun55i-a523.dtsi |   47 +
 drivers/mailbox/Kconfig                       |   28 +
 drivers/mailbox/Makefile                      |    3 +
 drivers/mailbox/sun55i-msgbox.c               |  607 +++++++
 drivers/mailbox/sun55i-msgbox.h               |   95 ++
 drivers/mailbox/tests/sun55i_msgbox_kunit.c   | 1403 +++++++++++++++++
 drivers/remoteproc/Kconfig                    |   29 +
 drivers/remoteproc/Makefile                   |    2 +
 drivers/remoteproc/sunxi_rproc.c              |  905 +++++++++++
 drivers/remoteproc/sunxi_rproc.h              |  128 ++
 drivers/remoteproc/tests/sunxi_rproc_kunit.c  | 1328 ++++++++++++++++
 14 files changed, 4880 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/mailbox/allwinner,sun55i-a523-msgbox.yaml
 create mode 100644 Documentation/devicetree/bindings/remoteproc/allwinner,sun55i-a523-rproc.yaml
 create mode 100644 drivers/mailbox/sun55i-msgbox.c
 create mode 100644 drivers/mailbox/sun55i-msgbox.h
 create mode 100644 drivers/mailbox/tests/sun55i_msgbox_kunit.c
 create mode 100644 drivers/remoteproc/sunxi_rproc.c
 create mode 100644 drivers/remoteproc/sunxi_rproc.h
 create mode 100644 drivers/remoteproc/tests/sunxi_rproc_kunit.c


base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
-- 
2.53.0


