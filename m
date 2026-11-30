Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC11D606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 03:24:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Nk8SdbV7;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TE+12+zZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=6KuAacuQ3TofdjXUjO0odKsMeoKMHrjeoapAwfXqd0E=; b=Nk8SdbV7AiU2x8Y/KsqFJUQHvM
	8/L0P6y9g2PWeFUfE4OjTGdFZybxWZzsiQgxRyA+OlO6LmEDEBt5PEssc8UMqZxp9GL2Q3PJkQ1/9
	n3jm17nvtoAOFIaA3ppmwrMRYDWCMnh4iir3/lxY+tRq3bOi/nPP9mMM3ENjMRFpW3yPW1R7Nosgm
	6rvxBy+CqAa0YX5w5h51mpwuUuqjZ1St0D7I7kg6b0nMsxv6aYWjlPxb0+BwAnaJjkZ1tHgNZAoaZ
	en8fHFZ1fTqj160wSUh6uoLzPZj1Xdfo1V4RqawGz+hJZnUAUVNYKZkuMNmfa91Ekw4SKJuKIKz0q
	Bi6DHGIQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXrzw-000000035Wp-0T2t;
	Mon, 30 Nov 2026 03:24:12 +0000
Received: from mail-pg1-x529.google.com ([2607:f8b0:4864:20::529])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXrzp-000000035V9-0v39
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 03:24:06 +0000
Received: by mail-pg1-x529.google.com with SMTP id 41be03b00d2f7-cd61cef87f1so4539945a12.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 29 Nov 2026 19:24:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796009044; x=1796613844; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6KuAacuQ3TofdjXUjO0odKsMeoKMHrjeoapAwfXqd0E=;
        b=TE+12+zZgXhoP3z2NKPs+Q2d967xN42uTKZAISripYaMYu6Qd6+/jIQ7Ye9hMTUSum
         gj7NlxSblcUMZWE1QmG+eFTjOOyyJ2RHo+MJT1Op/rPrigQXvB9z9MzMOlR6sHYuBZbY
         s1t5sbhPigI5bh42jYJN/J6eYwQbrQ6vNzWNs+70jXJxrPbU2l/dJTyrpjkLBDLF8leG
         Zy2hYXx1bRWUcpAyo1HNpCN2iO8XkzPxPnQHO1tdFlaSJKDSDBqPnPm+tefz05frspfP
         MAcbVGzKaZRR+angGDh8NjvjnnATr+IbUVSkTKDln66VWrBVrkTRr4fVsfFCJd1OLU4R
         fnBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796009044; x=1796613844;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6KuAacuQ3TofdjXUjO0odKsMeoKMHrjeoapAwfXqd0E=;
        b=YURykNJjSgXBhLaN22vujSW++Jy4ZbswBD/OyPsAd1wrCx7B50I/SjsnXrUmIbluuc
         f5LjBJx2h5pbCSrxvpdajqteFUzSezDpA/kcWB3sypHa+0YSyB82pCwyti6kKvm7VV6S
         kDIy/StuDXb/omyMca1JHbLghEnFF7RYg1Gz1sYZn7rtV/cVNPoZX+nv7LPHSfEWrguE
         4+OnzItW8l+IAfQrHqDCOc7Yo9Nj9dI4HPReb0Q3ASDhhF6vkj/DsuCgAIL1FAikW8E9
         lQule8amC5UNLuXtm4VKPvyrgsHPwj0/6tOypC1YutJU4G755t79c6lWtmi4FD8uDgan
         pSRw==
X-Forwarded-Encrypted: i=1; AL+hErGbMVkZIjsht9LYIR4sLWKr3OJDvXTCoHrgHNf8WathyMfoBM/brvjVmtXDMAsZCZSRHv/0FzF56qsLVrnxtKHg@lists.infradead.org
X-Gm-Message-State: APuU4Z/kcjTCN7EYql5MHA46RZZKxaX7e0+/F6fVrRYUnwXoGZ26Jn8p
	wGeZ/i1wlF2JW0XOb6joCY6/NddK3tvOyvnIE7J9DPgU0EVEMSkT2uhI
X-Gm-Gg: AZFdTZdkr7ObLXAJbIFobtKqwIzoiYeymUTYgqhHKwbAQmG9MNziuu3fvP4PGfyGsbD
	1rBV+KQdzGOFdUBXkvkO3mfvQdvfgr8QlMQNr1P5PxA3CnToTk2/zKXCNj0YzIYhjdPPy8ee92Z
	zx8BXOm/qreq0GfxQSuNZO7IewCZXU9XS9k75yFriz6KqTkv5w6PNTIikSWhWqyI3tm2MwW6VBi
	R5qlylBapzXUGQl8zfZ1FBSFXqJlURmfuh31kDXWspgHk3W5mzK9LX2HBHitQDlGJuJ214hBGlE
	SdblFLl7sbPCuAy++tTF72kXTdVLcg5O2WXXU7uBjBZmjQ+Ppk7i8kjvxUhCyF5desjkRi/xGXW
	W9vFR+izVCSjPSUaXwnCgMCLLFztloqqVQk0Kkk2M9Zah76S0H8JCSILfPAJDsNutaTyZkEAhs7
	XL148RSWpHFr5r0tdUbDoOE+rmo0t98HFpMJ03qBh+b4PfhKc21qOFqy8XiF3ztrZNEnbz+8oJ0
	/CwOJUchfKMbG+KpdQJBCB5Y1L5hwSaHfnpTonfPQaPsN1E4/wzvyXVjPOBKVuYpCldNYh/xuex
	1BQRzvaf5hyTPqQChjImsOJqN+UL/jfPHGPCM7KVPfI6pknbYr++X21BNl1xB2wywdJa5yRimaP
	G5Eub8HnLPQW712IvcRTf+79MMoHI1hn+
X-Received: by 2002:a17:90b:17cd:b0:3ac:9599:a689 with SMTP id 98e67ed59e1d1-3b41c9d3111mr27576241a91.34.1796009043920;
        Sun, 29 Nov 2026 19:24:03 -0800 (PST)
Received: from localhost.localdomain (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b409330ae8sm53207150a91.7.2026.11.29.19.24.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 19:24:03 -0800 (PST)
From: Zi-Yu Chen <zychennvt@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>,
	linux-i2c@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Cc: Jacky Huang <ychuang3@nuvoton.com>,
	Shan-Chun Hung <schung@nuvoton.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Zi-Yu Chen <zychennvt@gmail.com>
Subject: [PATCH RESEND v12 0/3] i2c: ma35d1: Add support for MA35D1 I2C controller
Date: Mon, 30 Nov 2026 11:23:43 +0800
Message-Id: <20261130032346.1720769-1-zychennvt@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_192405_270259_D29591A5 
X-CRM114-Status: GOOD (  20.44  )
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Resending the v12 series for review.
No changes since the previous submission.
The Sashiko AI findings were addressed in the previous discussion.

This series adds support for the I2C controller found in the Nuvoton
MA35D1 SoC. The driver supports controller and optional target mode
and runtime power management.

The implementation has been tested on the Nuvoton MA35D1 SOM board.

Signed-off-by: Zi-Yu Chen <zychennvt@gmail.com>
---
Changes in v12:
	- Synchronize IRQs while initializing transfer state and issuing START.
	- Clear wake-up control if enabling IRQ wake fails.
	v11: https://lore.kernel.org/r/20261001075101.489660-1-zychennvt@gmail.com/

Changes in v11:
	According to Andi's comments:
	- Prefix the remaining timeout macros with `MA35_`.
	- Handle errors returned by `i2c_slave_event()` by sending NACK when the
		target driver rejects a request.
	- Use `dev_err_probe()` consistently in probe error paths.
	v10: https://lore.kernel.org/r/20260921083753.1109826-1-zychennvt@gmail.com/

Changes in v10:
	- Handle enable_irq_wake() return value in suspend.
	- Correct clock divider mask and maximum limit to 10-bit.
	v9: https://lore.kernel.org/r/20260807060400.2047517-1-zychennvt@gmail.com/

Changes in v9:
	- Centralize SI handling in the interrupt handler.
	- Fix target mode comments.
	- Initialize the target transmit byte.
	- Add reset_control_deassert() during probe.
	v8: https://lore.kernel.org/r/20260804084806.1846570-1-zychennvt@gmail.com/

Changes in v8:
	- Remove rpm_put avoid duplicate processing.
	- Add synchronize_irq wait for interrupt to finish before i2c->target = NULL.
	- Add ma35d1_i2c_restore_idle() to handle bus errors or spurious interrupts.
	- Change return types of TRX helper functions to irqreturn_t, returning
		IRQ_NONE for unhandled status codes.
	v7: https://lore.kernel.org/r/20260727081859.1737223-1-zychennvt@gmail.com/

Changes in v7:
	- Disable IRQ before clearing i2c->msg.
	- Support	CONFIG_PM=n, and simplify runtime PM setup accordingly.
	- Remove redundant register access in runtime suspend/resume callbacks.
	- Defer clearing i2c->target until after pm_runtime_put_sync() in ma35d1_unreg_target().
	- Enable interrupts alongside I2C enable in ma35d1_i2c_reset().
  v6: https://lore.kernel.org/r/20260720030616.1067660-1-zychennvt@gmail.com/

Changes in v6:
  - Patch 2 (driver):
		- Removed dynamic IRQ toggling helpers for simpler interrupt management.
		Based on Sashiko AI Feedback:
		- Added zero-length read quirk.
		- Set i2c->msg to NULL on timeout to avoid use-after-free.
		- Cleared hardware registers on target unregistration to release the bus.
		- Protected suspend-path register writes with a spinlock.
		- Validated clock-frequency to prevent division-by-zero.
		- Removed incorrect I2C_M_IGNORE_NAK handling.
		- Corrected a comment typo in the receive data path.		
  - Patch 3 (dts):
    - use a generic functional name audio-codec@1a
  v5: https://lore.kernel.org/r/20260630012106.3616821-1-zychennvt@gmail.com/

Changes in v5:
  - Patch 2 (driver):
    - Add spinlock protection for MA35_CTL0 register access.
    - Add NULL pointer check for i2c->msg in the ISR.
    - Use devres-managed cleanup (devm_add_action_or_reset) for runtime PM.
    - Use pm_runtime_force_suspend/resume() for Controller mode 
      system sleep.
    - Control I2CEN bit enabling/disabling via runtime PM.
    - Refactor arbitration lost handling in state machines.
    - Remove unsupported I2C_FUNC_PROTOCOL_MANGLING flag.
    - Clean up readl_poll_timeout() parameters, retry loop, and
      unused macros.
  v4: https://lore.kernel.org/r/20260610030208.2020275-1-zychennvt@gmail.com/

Changes in v4:
  - Patch 1 (dt-bindings):
    - Update example interrupt number.
  - Patch 2 (driver):
    - Remove redundant spinlocks and fix 'irq' type to signed.
    - Fix target address recovery in ma35d1_i2c_reset().
    - Refactor IRQ handler for multi-msg reads and NACK/IGNORE_NAK.
    - Fix timeout UAF via explicit IRQ disabling during recovery.
    - Drop IRQF_SHARED and fix PM paths in probe/unregistration.
    - Limit suspend/resume wakeup logic to target mode only.
  - Patch 3 (dts):
    - Add missing i2c0 node to dtsi.
    - Switch SoM configuration from i2c1 to i2c2 with updated pinctrl.
    - Add nau8822 audio codec node under i2c2 on the SoM board.
    - Drop redundant i2c0 alias and clean up dtsi property ordering.
  v3: https://lore.kernel.org/r/20260512073953.564323-1-zychennvt@gmail.com/

Changes in v3:
  - Fix minor DTS formatting issues (whitespace, missing newline)  
  v2: https://lore.kernel.org/r/20260316063726.41048-1-zychennvt@gmail.com

Changes in v2:
  - Overall:
    - Rebase on linux-i2c/i2c-next
    - Switched terminology from "master/slave" to "controller/target".  
  - Patch 1 (dt-bindings):
    - Simplified description and fixed 'reg' size in example.
  - Patch 2 (driver):
    - Modernized using devm_*, generic device properties, and FIELD_PREP/GENMASK.
    - Optimized power management by moving clock control to runtime PM.
    - Simplified code by removing redundant .remove(), .owner, and inlines.
    - Added dev_err_probe() and default bus frequency handling.
  - Patch 3 (dts):
    - Moved i2c aliases to board dts and reordered nodes alphabetically.
  v1: https://lore.kernel.org/r/20260302020822.13936-1-zychennvt@gmail.com

Zi-Yu Chen (3):
  dt-bindings: i2c: nuvoton,ma35d1-i2c: Add MA35D1 I2C controller
  i2c: ma35d1: Add Nuvoton MA35D1 I2C driver support
  arm64: dts: nuvoton: Add I2C nodes for MA35D1 SoC

 .../bindings/i2c/nuvoton,ma35d1-i2c.yaml      |  63 ++
 .../boot/dts/nuvoton/ma35d1-som-256m.dts      |  20 +
 arch/arm64/boot/dts/nuvoton/ma35d1.dtsi       |  72 ++
 drivers/i2c/busses/Kconfig                    |  13 +
 drivers/i2c/busses/Makefile                   |   1 +
 drivers/i2c/busses/i2c-ma35d1.c               | 800 ++++++++++++++++++
 6 files changed, 969 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/i2c/nuvoton,ma35d1-i2c.yaml
 create mode 100644 drivers/i2c/busses/i2c-ma35d1.c

-- 
2.34.1


