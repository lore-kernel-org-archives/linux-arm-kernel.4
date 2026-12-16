Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58D25606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 09:44:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JNQt3A54;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cG7Q4nPE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:Mime-Version:Date:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=w83MKPg0A/CKPbOuOfdFAmMIx3UrF8xXhrhiyiSpak8=; b=JNQt3A543Vj/yV1CJ3kvqDkBcA
	WjzxsZUBypRffWnekZ/rdiWZCEhPuNqugQOAUzZT+x33S+eZY1DD2cKH42gTXctUIwUTVovkI/sIr
	Rv/iL4sLVgbaF2FTCsy+M2hlUEVzWLxSwKn9FAO7qjaeDsc4DIZ2n5vio6LlmnUlF2lvYfFSPGgJA
	xf8B44hAHbqUYbRL3brNb2M19Lsb5/DdZYbk4bi4Dv+7+ASYBOwz78zSd2FMy8Z0XX9EIo+8GsiAD
	R50x6aUqNSrFCZMmnwfZrEscyiu9QNBnd34RNXCGsBDQ/y7YZEibBoP31qEUgpYhMssnbAogmq/U2
	wbBiA07w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlYH-0000000DBFL-0cvt;
	Wed, 16 Dec 2026 09:44:01 +0000
Received: from mail-oo1-xc47.google.com ([2607:f8b0:4864:20::c47])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlYE-0000000DBEk-193Y
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 09:44:00 +0000
Received: by mail-oo1-xc47.google.com with SMTP id 006d021491bc7-7206decfbf9so428492eaf.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 01:43:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797414236; x=1798019036; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=w83MKPg0A/CKPbOuOfdFAmMIx3UrF8xXhrhiyiSpak8=;
        b=cG7Q4nPE29etccSQKYcDG/FS0wsNBfQZA1H4LcHrMcYnVewFRvKhOyylN6gTGvOYDN
         LnRcSa1pvQoPCRqKk2ammXsj59o7qPCg3uIuPMiHRAbtEtgor49MRQI0/Mf+y8+2LVSQ
         ylO5GEqW1YQmpPmfjUDIG2F/bUObYViPO8dyinV1Wqj6UHa17c/xG5YcxSiJuMCHCACq
         9HyzDkpE6o54jtxcR29jx7HyVraZCDONTLLD99axZxDS0bI5bvtjbHdHX4lJWT381GNA
         J7TDyDx93ZOD/C4oKTVQwqCoZY74RLFaQZoIjpaUor0GzIsBvsCiV9nEriAIhHhX2WCm
         6cxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414236; x=1798019036;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w83MKPg0A/CKPbOuOfdFAmMIx3UrF8xXhrhiyiSpak8=;
        b=MbE2rrR/AdtU18wgMuRGWg4CzKvewDSthHA9/hJR765Hj9RcnvsV8sY0d5H2RH26vU
         cNEH2ptpfSrqYD3UHxBQ0fLtaIfqlMRUupVDvdpfS2FNlR0kgm6djvzrDek8uwdEXNDB
         vwcmqzrlQxiW4dzgB5ryPjEfJFIg2wTxBRxqCFH7jwOT39tL19wYlZvG+cByW4mh84+h
         7Iet16FI49HSOSPeMItgktDg/RfXTtbOtg4b0JrZZUit7P9FjXbhpxEmPwPXmYhwzIKa
         9bHiUbPlfX13ih/LrQcc2ZrLdUcdN7eUwnkWIjFwRZw5zhk0PNNVOyv/u8FN2GglDbcm
         42sg==
X-Forwarded-Encrypted: i=1; AL+hErH1cHRhQuI3euONcmYWUyKqUvWEXEG0vaQxnrSnh7tDjRXluLGF1W6h5jIZ/1XsQPTon5l7O0bPv2musTXY05Xm@lists.infradead.org
X-Gm-Message-State: AB4q+uGNhRNnDAzo0Ow3UC2ljqblEJYZjLwNjr6bre5+x7b69iKkuJUe
	13VV+95GOXvMiXONTwx3m6wa2WaPE7B0TpPgHH9fDMJZHmdS9RbvHhN9fyCG9iacIEDiU97PFBT
	fwBEVhz499W7Zn1vlf2nNdATPZ8gAYr1+uQ==
X-Received: from jagi13-n2.prod.google.com ([2002:a05:6639:4d:20b0:624:42b6:ddc4])
 (user=vamshigajjela job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:1e8c:b0:71a:fb0f:810b with SMTP id 006d021491bc7-71ff0dcef59mr964801eaf.29.1797414236313;
 Wed, 16 Dec 2026 01:43:56 -0800 (PST)
Date: Wed, 16 Dec 2026 15:11:41 +0530
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216094143.440240-1-vamshigajjela@google.com>
Subject: [PATCH v3 0/2] spmi: Add SmartDV SPMI controller driver and bindings
From: Vamshi Gajjela <vamshigajjela@google.com>
To: Stephen Boyd <sboyd@kernel.org>, Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: Doug Anderson <dianders@chromium.org>, 
	"=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?=" <u.kleine-koenig@baylibre.com>, Philipp Zabel <p.zabel@pengutronix.de>, 
	Peter Griffin <peter.griffin@linaro.org>, 
	"=?UTF-8?q?Andr=C3=A9=20Draszik?=" <andre.draszik@linaro.org>, Tudor Ambarus <tudor.ambarus@linaro.org>, 
	Jim Wylder <jwylder@google.com>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
	google-soc@lists.linux.dev, linux-kernel@vger.kernel.org, 
	Vamshi Gajjela <vamshigajjela@google.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_014358_342089_5C6DD4A5 
X-CRM114-Status: GOOD (  14.41  )
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-23.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds Device Tree bindings and a controller driver for the
SmartDV Technologies MIPI System Power Management Interface (SPMI) master
controller.

This IP is integrated in Google Tensor SoCs starting with the G5
generation (codename: laguna, canonically written as "lga",
"google,lga-spmi") to communicate with on-board Power Management ICs
(PMICs).

The controller supports MIPI SPMI v1.0 and v2.0 non-data bus commands
(RESET, SLEEP, SHUTDOWN, WAKEUP), register read/write, extended register
read/write, and extended register read/write long transfers up to 16 bytes.

Patch 1/2 documents the Device Tree bindings for the Google LGA SmartDV
SPMI controller ("google,lga-spmi").
Patch 2/2 adds the spmi-smartdv controller driver.

Changes in v3:
- Binding (google,lga-spmi.yaml & MAINTAINERS; dropped Krzysztof's
  Reviewed-by due to schema changes for re-review):
  - Relaxed "resets" from required to optional (Tensor G5 has two
    instances of this controller IP: one exposes a reset line to the AP,
    while the other has its reset managed internally by firmware; in v2
    only the AP-reset-exposed instance was considered when marking it
    required) (Doug Anderson).
  - Added optional "interrupts" (maxItems: 1) and "power-domains"
    (maxItems: 1) properties (Doug Anderson).
  - Updated example node to an actual Tensor G5 controller address
    (spmi@3a1b0000, reg = <0x3a1b0000 0x200>) and exercised interrupts,
    clocks, resets, and power-domains in the example (Doug Anderson).
  - Added google,lga-spmi.yaml under "GOOGLE TENSOR SoC SUPPORT" in
    MAINTAINERS while keeping "SMARTDV SPMI CONTROLLER DRIVER" for this
    third-party IP (Doug Anderson).
- Driver (spmi-smartdv.c & Kconfig):
  - Scoped Kconfig with "depends on ARCH_GOOGLE || COMPILE_TEST"
    (Doug Anderson).
  - Switched reset acquisition to
    devm_reset_control_get_optional_exclusive_deasserted() (Doug Anderson).
  - Replaced hardcoded prescaler in smartdv_spmi_config with max_scl_freq
    (2.4 MHz for google,lga-spmi, defaulting to the 26 MHz controller/MIPI
    SPMI limit) and compute prescaler dynamically from clk_get_rate()
    (Doug Anderson).
  - Lowered busy-poll timeout (REQ_COMMAND_TIMEOUT_MS) from 100 ms to
    10 ms (Doug Anderson).
  - Cleared stale command/error RW1C bits in IRQ_STATUS in probe() and
    after disabling MASTER_EN on transfer timeout (Doug Anderson).
  - Added defensive transfer length bounds checks (1..16 bytes), cleared
    RD_ERR_INDEX before reads, renamed __buf to buf, used
    guard(spinlock_irqsave)(), and aligned invalid-command log messages in
    read/write/cmd paths (Doug Anderson).
  - Logged sid, opc, saddr, bc, and irq_status on timeout and dropped
    trailing period (Doug Anderson).
  - Trimmed probe-only fields from struct smartdv_spmi and dropped unused
    platform_set_drvdata() (Doug Anderson).
  - Dropped "_MASK" suffix from single-bit BIT() register field macros
    (Doug Anderson).

Changes in v2:
- Dropped v1 patch 1/3 (vendor-prefixes.yaml) since no "smartdv,*"
  compatibles or properties remain in Device Tree.
- Dropped standalone and fallback "smartdv,spmi" compatible; use only the
  SoC-specific "google,lga-spmi" compatible and renamed the binding to
  google,lga-spmi.yaml (Conor Dooley).
- Dropped all seven "smartdv,*" DT properties and moved the per-SoC
  CONTROL register parameters into of_device_id match data
  (struct smartdv_spmi_config) in spmi-smartdv.c (Conor Dooley,
  Krzysztof Kozlowski).
- Dropped "clock-frequency" and free-form clock text; made "clocks" and
  "resets" required alongside "compatible" and "reg", and switched the
  driver to devm_clk_get_enabled() and
  devm_reset_control_get_exclusive_deasserted() (Conor Dooley,
  Krzysztof Kozlowski).
- Updated company name in descriptions/Kconfig to "SmartDV Technologies"
  (Krzysztof Kozlowski).
- Removed <linux/mod_devicetable.h> include and changed sentinel to "{ }"
  in smartdv_spmi_of_match[] (Uwe Kleine-Koenig).

Link: https://lore.kernel.org/lkml/20261115180147.1208082-1-vamshigajjela@google.com/

Vamshi Gajjela (2):
  dt-bindings: spmi: Add Google LGA SPMI controller
  spmi: Add SmartDV SPMI controller driver

 .../bindings/spmi/google,lga-spmi.yaml        |  68 +++
 MAINTAINERS                                   |   8 +
 drivers/spmi/Kconfig                          |  11 +
 drivers/spmi/Makefile                         |   1 +
 drivers/spmi/spmi-smartdv.c                   | 517 ++++++++++++++++++
 5 files changed, 605 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/spmi/google,lga-spmi.yaml
 create mode 100644 drivers/spmi/spmi-smartdv.c

-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

