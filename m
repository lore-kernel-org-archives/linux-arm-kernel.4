Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED284606A33D
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 03:19:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AWrT1RSa;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lITc/krz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=UmDOOzSLfJOdIGA17lYQDdTsBrYD5iogB0e3Ec4mYMA=; b=AWrT1RSaBM5XSpu6/qhhoeRYAp
	1jKemSTCzWqxF7eLHN0/jE7bXiUlW2Oc3W/NU0AR61hpsSo6/krdxwpSkesGO0wc0oE6B8Mwv7vv+
	EOfv7mz2h0VUJiCJ4cWsSaoEqmR5Q6zlC2zgC/eeQYfKPyzZSoiMeDmwz2kIe/cmNUpwrcG+Nwumw
	ODe9bCTrFXEn79qpAcr7bR4BFBOU7F24zjie1Ph74jsdn4hkLd4QFggkVzjlCeNm7TOCybNWf1p6y
	TJvtnVxDhBCsqqfFsS1RKDB9PM6yXgvSMgx+iG2gx4FLAgtR6Iqx+Lx4Gt536PUSFY0XouEzs7Om0
	GjqW3h9Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZJpG-0000000GUOG-3TLi;
	Fri, 04 Dec 2026 03:19:28 +0000
Received: from mail-pg1-x52d.google.com ([2607:f8b0:4864:20::52d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZJp9-0000000GUKO-2NXU
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 03:19:07 +0000
Received: by mail-pg1-x52d.google.com with SMTP id 41be03b00d2f7-ce1280d1c5eso13890a12.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 19:19:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796354342; x=1796959142; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=UmDOOzSLfJOdIGA17lYQDdTsBrYD5iogB0e3Ec4mYMA=;
        b=lITc/krzkwRYDXrlhN8Hzdj0g0zf7wyzUoMBj5kxjuIdi5CLZSCnMwfL8dyxwcjFDK
         mC1tRvUgNfLHe43L6kQZo2IQiPOctdrr5e4yTl289+gZ+Lly3ICPQHWerFCWOT3ztmGS
         mYZVi4SajKKxfIa9nGvA1eRmiD28cGTBuCQrG0NoGwWkz3E0nt8/BaU3kVMjj1pUsjAF
         pNltN+/FiqQDHZK8AJ80SW85hxyQnhVX0W/6OqrRLvWSYdIJuYFf4ZuP8TsN1lIe4GfE
         plu4AWxOOWS7KD0LnI0wygdrb+QlYFWsOJEck8gWapSFEoV6X3c4H3fUS+92QjXyYOxN
         RUPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796354342; x=1796959142;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=UmDOOzSLfJOdIGA17lYQDdTsBrYD5iogB0e3Ec4mYMA=;
        b=wV3111zoUDrGIe8ncxAYGPMCCs0BYocAV+mDkBW48cDRThraNA7sve6h27F6Xax9Ae
         njhyiWPrb1Tn6sV8ZBBCx/E9J9nNXTyMK9+EnQwlSHPPRZqHetsGQ7UixcbXxca4bdjD
         4s2iv/cqQhH/vDo/GQ9PKlM088ujOHNjsggSzt+Wr5tpAbw1MAuaSy2a6/IzabFqrOwQ
         vkyxZYzEUBiNFZgu99SzuBek4GrnUnkEBAHl9zCSEz/XaN5lfBrgtIh9kguOc68frvVl
         oS6b2nN++Y7fMlSx38zmOlDquT2F9t/mGMIgn6vS4zjQZAEADWfS/LyN8+MvtHA7ix58
         aPRg==
X-Forwarded-Encrypted: i=1; AL+hErGlY+5lD8ekzC8RI1vbP9GX5hgP0qmgxWZyBqWsSUSxLnLAq8w7rFYGU+MRd5UIzNM+d1ORi2zfhnHGYs2QBYYO@lists.infradead.org
X-Gm-Message-State: APuU4Z9RyPR22OMY0EZ3yXkss0qvddSrcgIfT8U5zNuJ7xBD/msCwMFO
	iuIuC34G07kU9eTOMDdTqaWtS4DiTH4/PH3e+nMqqM1SPHzwsQKWLgOM
X-Gm-Gg: AZFdTZe4UkCHJ/A+bI7Uq85Z07S3cDc4ZbU6Q4kQ3/vTNdQZE9nNfvZRLKBnhTz1NZh
	IPQM+K/0frPr3q6cyOY4uidqAabp7qVN8gjPsTkAtGUv05Y+73/oOONoMuynjb6Z3RoFp43TQk4
	9uvVZOn1mnUqdg2yc+fq8NA2+fkL3O7Hn9CAx7XENpKj36397imjamiEQHGeAgvQHGuQ/Rf4zCg
	Bhs1RiLdVGfwwXf2/6ICROYOMnDv1d9QOB7AbXibjxsmC0nXz/1prfRV9uPhnh/U4tJ8nj5ghBJ
	izhR+Xal0/NVyUyNcJuqUbyuA2j0hwIn5EoRFMFgStbxr3FygM3PEw7NwKmUf6n1F6ie9tQFgdb
	6lct7AH3x6gP71PlhkW8w4ZddmA3Vj1UQKjeoCoWeJbKwZ+YyzfB1C816I/sX4Q8PqXOB4Pggsa
	FepZFnDJsRnjBJZIULzTB4u2JZzU06LkQT1syrSrbMKW1AUZOxeXMO5ABQhKQGmNfxKLcvPAZLf
	XQAq8yMA7aEOjWMRKwmwYomNIzV9aHjvRcWyHH9t85mYN9cMP894XCi4T8UQDpQqv29EOXhvGIf
	nRIMXGDu3UyAwl10n+Pl85IzrjkdKFl1V+2bJAjMvDrDScd1uh2NVFt8T/Jau7e7awgl6GLKnZ7
	z8MQdhc3urUDZyrbgX+pZ
X-Received: by 2002:a17:902:e546:b0:2f0:7d6d:4a09 with SMTP id d9443c01a7336-2f1b9eb7cadmr11556905ad.1.1796354341796;
        Thu, 03 Dec 2026 19:19:01 -0800 (PST)
Received: from [127.0.1.1] (211-23-39-77.hinet-ip.hinet.net. [211.23.39.77])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791a308sm3316285ad.28.2026.12.03.19.18.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 19:19:01 -0800 (PST)
From: Jason Yang <jason98166@gmail.com>
Subject: [PATCH v9 00/10] phy: rockchip-samsung-dcphy: Add the MIPI D-PHY
 receiver
Date: Fri, 04 Dec 2026 11:18:50 +0800
Message-Id: <20261204-dcphy-rx-v1-v9-0-fad1cfe7f536@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIABoxEmsC/23PTWrDMBAF4KsEreuiGcn6yar3KF2MR1IsaOJgF
 5MQfPcqWTS2UtDmDXyPp5uY4pjjJPa7mxjjnKc8nErwbzvBPZ0OscmhZIESjbQITeBzf23GSzN
 D4ym1NqkYUvCiiPMYU7482j6/Su7z9DOM10f5DPfr/z3lyUYndoolM7H/OBwpf7/zcBT3nhnX1
 mwtFsvJMytNGpBqq57WgdxaVSxhwJbRU0hcW72y9WZdbALrrVEalQq1bf8sSKg2t8VGozrtI3U
 RX6x5Wqg3m2KDcdARyk6Zl//atXVba4t1IQIFYkVW19atLNqtdcX6EFJM3iPCZvOyLL90fkd1S
 gIAAA==
X-Change-ID: 20260721-dcphy-rx-v1-9af57f3edfd9
To: Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
 Guochun Huang <hero.huang@rock-chips.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: Michael Riesch <michael.riesch@collabora.com>, 
 Sebastian Reichel <sebastian.reichel@collabora.com>, 
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
 Quentin Schulz <quentin.schulz@cherry.de>, linux-phy@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Jason Yang <jason98166@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796354337; l=10375;
 i=jason98166@gmail.com; s=20260721; h=from:subject:message-id;
 bh=FtHFlxhDBATlTEM+9+jGH92Hxhk8JnWjMpG3pscB+Qo=;
 b=DXMH7gEyi0vZ6zmii7vzYHUFCK+Nh232aSX/YDt9ClRBXKibttaR512Ov1NmbhYjrGyPDmR5W
 suDu+pEj0RhDlQd2jF5hzCRVlu44+0B4RM1BPqfm1vCerYWaWfXq+wB
X-Developer-Key: i=jason98166@gmail.com; a=ed25519;
 pk=xQmD001Q/ooHl39PxyQtusbUQmgbOsSfpFryRVWZ/k4=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_191903_637907_11AC39A7 
X-CRM114-Status: GOOD (  28.45  )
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Samsung MIPI D-/C-PHY block on RK3588 and RK3576 has a transmitter
for DSI and a receiver for CSI-2. Both can be used at the same time.

Mainline only supports the transmitter and models the block as a single
struct phy. The PHY core refcounts power_on() per struct phy, so the
receiver cannot be powered independently of it, and the single
devicetree cell selects the mode, so the provider cannot tell which of
the two a consumer refers to.

This series registers a struct phy for the PHY transmitter and one for
the PHY receiver, and implements the D-PHY receiver. As suggested in
the v5 review, the single cell of the binding now selects the PHY
transmitter or the PHY receiver. The cell values are the new generic
PHY_DIRECTION_TX and PHY_DIRECTION_RX constants. The PHY transmitter
and the PHY receiver cannot run in different modes. A phy-type property
of the PHY node therefore sets the mode of the whole block, D-PHY by
default.

  1/10  adds PHY_DIRECTION_TX and PHY_DIRECTION_RX to the generic header
  2/10  changes the single cell of the rockchip,rk3588-mipi-dcphy binding
        to select PHY_DIRECTION_TX or PHY_DIRECTION_RX, adds phy-type for
        the mode of the whole block, and keeps PHY_TYPE_DPHY and
        PHY_TYPE_CPHY as deprecated values
  3/10  unwinds the PHY transmitter power-on when the PLL fails to lock
  4/10  always writes the rate-dependent registers of the PHY transmitter
  5/10  moves the block-level setup (APB reset, BIAS) to runtime resume
  6/10  explicitly requests exclusive reset controls (no functional change)
  7/10  names the transmitter helpers and ops (no functional change)
  8/10  takes the PHY mode from phy-type and the PHY from the cell, and
        keeps the deprecated cell values on the PHY transmitter
  9/10  registers the receiver's struct phy, takes PHY_DIRECTION_RX in
        of_xlate() and implements the D-PHY receiver bring-up
  10/10 adds the MIPI CSI-2 receiver nodes on RK3588 and connects them
        to VICAP

10/10 has to wait for 1/10 to 9/10. It uses PHY_DIRECTION_RX from 1/10,
and the csi nodes need a PHY driver with receiver support.

Compatibility
=============

In 2/10 and 8/10, the old cell values PHY_TYPE_DPHY and PHY_TYPE_CPHY
remain valid as deprecated values. They select the PHY transmitter, so
existing DTs keep working on a newer kernel.

New DTs following 1/10 and 2/10 are an ABI break on an older kernel. The
older kernel ignores phy-type and takes any cell value as the mode of
the block. A DSI node with PHY_DIRECTION_TX therefore gets no display,
and a CSI-2 node with PHY_DIRECTION_RX gets no camera.

In 10/10, the dsi nodes keep PHY_TYPE_DPHY, which older and newer kernels
both accept. With the csi nodes disabled, the display therefore keeps
working on either kernel.

The csi nodes in 10/10 have no older value to keep and have to use
PHY_DIRECTION_RX. Enabling csi0 or csi1 therefore needs a PHY driver
with receiver support. Since v7.0, a CSI-2 host driver probes the csi
nodes. An older PHY driver then gives the CSI-2 host the PHY transmitter
that drives the display. The camera gets no frames, and the display can
stop working as well.

Testing
=======

Tested on an RK3588 board, with a DSI panel and an IMX219 camera on
DCPHY0, and an LVDS panel behind a DSI-to-LVDS bridge on DCPHY1.

  - The PHY transmitter and the PHY receiver run at the same time: with
    9/10 and 10/10, both panels light from boot, and the camera stream is
    shown live on the DCPHY0 panel.
  - The two can be powered independently: the DCPHY0 panel is turned
    off and back on during a 1200-frame capture, and the capture
    completes.
  - The PHY receiver does not need the PHY transmitter: with dsi0
    disabled, the camera alone brings the block up and streams, which
    relies on 5/10 moving the block-level setup to runtime resume.
  - Existing device trees keep working: with a single PHY_TYPE_DPHY
    cell in dsi0 as before this series, the DCPHY0 panel lights.
  - The DT of 10/10 keeps the display working on an older kernel: with
    the csi nodes disabled and without this series, both panels light.
  - The new cell works for the PHY transmitter: with PHY_DIRECTION_TX
    in dsi0, with and without phy-type = <PHY_TYPE_DPHY>, the DCPHY0
    panel lights.

No WARNING, underflow, "Internal error" or Oops in dmesg in any of
these.

Not covered: the receiver of DCPHY1 (tested by Quentin Schulz on v6),
the 3- and 4-lane receiver paths, and RK3576. 3/10 and 4/10 fix states
found by reading the code. Those states were not reproduced on
hardware.

This series was prepared with Claude through Claude Code:

  - It checked the driver against the vendor driver and the TRM.
  - It drafted the code. I reviewed and reworked it before committing it
    to my tree.
  - It checked the wording and spelling of the commit messages and this
    cover letter.
  - After I ran the basic pipeline tests, it generated more test cases
    and ran them on my board.

---
Changes in v9:
- New 6/10: use devm_reset_control_get_exclusive() for all four reset
  controls instead of devm_reset_control_get(). (Philipp)
- Keep the Reviewed-by tags on 7/10 and 9/10, as the changes there only
  follow the getter change of 6/10.
- Link to v8: https://patch.msgid.link/20261127-dcphy-rx-v1-v8-0-9ddfef99221d@gmail.com

Changes in v8:
- 1/9 and 2/9: drop the Tested-by tag. (Krzysztof)
- Link to v7: https://patch.msgid.link/20261118-dcphy-rx-v1-v7-0-8de1adac3a74@gmail.com

Changes in v7:
- Collect the Reviewed-by and Tested-by tags. Keep them on 6/9 and 8/9,
  as the changes there only rename and move fields as Michael suggested.
- 6/9: also give the PLL helpers the tx_ prefix, and move the master
  reset and the PLL state, which only the transmitter uses, into
  struct samsung_mipi_phy. (Michael)
- 8/9: put the receiver-only and the transmitter-only fields of struct
  samsung_mipi_phy in a union, and move the slave reset there as well.
  (Michael)
- 8/9: use a single space before = in the receiver's phy_ops. (Michael)
- 9/9: restrict the commit message to what the patch does and how it
  affects an older kernel. (Michael)
- Thanks to Quentin Schulz for testing v6 and for pointing out that the
  U-Boot SPLL fix is merged.
- Test with mainline U-Boot v2027.01-rc2 and drop the note about the
  SPLL fix.
- Link to v6: https://patch.msgid.link/20261110-dcphy-rx-v1-v6-0-d681ba20b36a@gmail.com

Changes in v6:
- Rebase onto phy/next (v7.4-rc1).
- Collect the Reviewed-by tags on 1/9 and 6/9.
- 2/9: move the mode from the first cell to a phy-type property.
  (Michael, Heiko, Rob)
- New 3/9: power_on relied on the APB reset, which 5/9 moves to
  runtime resume, to clean up after a PLL lock failure. (Sashiko)
- New 4/9: power_on also relied on that reset to clear the
  rate-dependent registers, found while checking power_on for 3/9.
- 5/9: keep BIAS_CON4 with the other BIAS writes. (Michael)
- New 7/9: support the new phy-type and direction binding of 2/9.
- 8/9: merge v5's 5/8 and 6/8. (Michael)
- 8/9: trim the comments and name the magic numbers.
- Drop v5's 7/8: the dsi nodes keep PHY_TYPE_DPHY. (Michael, Krzysztof)
- 9/9: use a single PHY_DIRECTION_RX cell in the csi nodes.
- Describe the ABI break of new DTs in 2/9, 9/9 and the cover letter.
  (Rob, Krzysztof)
- Drop the Assisted-by tags.
- Link to v5: https://patch.msgid.link/20261016-dcphy-rx-v1-v5-0-e63b49eabe2d@gmail.com

Changes in v5:
- Rebase onto phy/next. The runtime PM fix this series applied on top
  of is now commit 261e84f9278f ("phy: rockchip-samsung-dcphy: Enable
  runtime PM at PHY core level"), so it is no longer carried here.
- 1/8: use PHY_DIRECTION_TX and PHY_DIRECTION_RX instead of
  PHY_TYPE_DSI and PHY_TYPE_CSI. (Michael)
- 2/8: use PHY_DIRECTION_* for the second cell and rewrite the
  description.
- Drop v4's 5/7: it has no benefit over the switch, and it moved a
  DC-PHY shared function into a D-PHY helper. (Michael)
- 5/8: rename protocol to direction in of_xlate() to follow 1/8.
- 6/8: use a switch in the receiver's power_on() and power_off(), as
  the transmitter does.
- New patches 7/8 and 8/8: switch the RK3588 DC-PHYs to two cells and
  add the MIPI CSI-2 receiver nodes.
- Link to v4: https://lore.kernel.org/r/20260821-dcphy-rx-v1-v4-0-f1797634233d@gmail.com

Changes in v4:
- Put the second cell back: the first cell selects the mode, the
  second the transmitter or the receiver.
- Drop the private use count and mutex; the runtime PM usage count
  does the same job.
- New patch 3/7: move the block-level setup to runtime resume.
- Split v3's 3/5 into 4/7 and 5/7.
- of_xlate() rejects a mix of D-PHY and C-PHY consumers.
- The runtime PM probe-order fix is now a separate patch [1] that this
  series applies on top of.
- Bryan O'Donoghue's Reviewed-by from v2 is not carried over; that
  patch was rewritten.
- Link to v3: https://lore.kernel.org/r/20260810-dcphy-rx-v1-v3-0-a2d25c29adfc@gmail.com

---
Jason Yang (10):
      dt-bindings: phy: Add PHY_DIRECTION_TX/RX definitions
      dt-bindings: phy: rockchip,rk3588-mipi-dcphy: Select TX or RX, add phy-type
      phy: rockchip-samsung-dcphy: Unwind power-on on PLL lock failure
      phy: rockchip-samsung-dcphy: Always write the rate-dependent registers
      phy: rockchip-samsung-dcphy: Move block-level setup to runtime resume
      phy: rockchip-samsung-dcphy: Explicitly request exclusive reset controls
      phy: rockchip-samsung-dcphy: Name the transmitter helpers and ops
      phy: rockchip-samsung-dcphy: Support the new phy-type and direction binding
      phy: rockchip-samsung-dcphy: Add MIPI D-PHY receiver support
      arm64: dts: rockchip: add the dcphy mipi csi-2 receiver nodes to rk3588

 .../bindings/phy/rockchip,rk3588-mipi-dcphy.yaml   |  18 +-
 arch/arm64/boot/dts/rockchip/rk3588-base.dtsi      |  68 +++
 drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c  | 663 +++++++++++++++++----
 include/dt-bindings/phy/phy.h                      |   3 +
 4 files changed, 636 insertions(+), 116 deletions(-)
---
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
change-id: 20260721-dcphy-rx-v1-9af57f3edfd9

Best regards,
--  
Jason Yang <jason98166@gmail.com>


