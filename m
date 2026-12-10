Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 282BA606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 23:48:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=amzVkXdB;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mFUoxKV2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=+cFO3+gl67GlHL8p5S6vIgrXfR1/tVkjrFND2MnRBG8=; b=amzVkXdBuvVbcsjY3bompUaQXK
	4uK7YUd1wQHuGLuZAigRmp06ZpK7KCJQPSEWNcbi44LdzZKVxus6us79WABnw/QBFnhCwUwo2Wyb8
	P1ah+GYxGeeYUhMdWlRVYjpKTknIJDKUuHqzYTub/ZvQ8YNuHjIOmF5O2sVZeQgU8MVN2NuuwoUlY
	RZ6WQADK0sG3j0mYMjh+OQTnuSotEKZE6PodC59Ahw62g3hwoGywjcPc/w8G+7Y8JL1OTmrjZvpqn
	UoNKVJ168eB93u96g6CCU4G8MBKmkrky9He3CXiIEODlFM6RTGefkOwAQ4/YehuRi0YTOeeE6oDw5
	tKUGZqgQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbnsT-0000000GsZB-3kvC;
	Thu, 10 Dec 2026 23:48:45 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbnsR-0000000GsYb-3eDW
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 23:48:43 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E97BA60215;
	Thu, 10 Dec 2026 23:48:42 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796946522;
	b=AB58CuZ0Xr7bybF5MncSEHSqNhIvFoC7snoDC3TElBKzGdqNcCUVM9MGA8iykh0npx5Y
	 nFtJDsQV8cImZVDfhSS9trFsO4mGplQA13+IUybVHMq5ub6chIPDVDij/vebiEyp6HORW
	 DrAkmqNUYCdhuv6CWFn9x542C7voKoUGOp+aH+8TvzhQUPALz9XCU+Jay0f3+Ezjzerr7
	 JdOJygTuBicvyUwFjYHtNw8MAB2mm2vlNNlFeg6I072cB2Y913fXgfE7Avcvj013ew5eB
	 Rj/+6PbYAH9so4wpqHSLHPy4JRaFrKGuJbETN2LroCBdSFS62oj4ybK2orX2uJ4paLQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796946522;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=+cFO3+gl67GlHL8p5S6vIgrXfR1/tVkjrFND2MnRBG8=;
	b=c14iKKYT26+y3vagAe7IUwr01ep6863xsQ70az+CREtBUpxEtsKZXPX2RrPSzLsJG0Ps
	 LevVIitV4rsrLaGjPmHfzGbRlWZE2/JfFOZlQiyvlAfYbUbORK6KqouFcUUTwMaPU2ecd
	 +Ir5JOHNtPrExFltd0llAWiOd4Py5vy15dH4q92VqRK7WUm6234724G1sDmhPv8NbYLRc
	 skLfxmsTC5zd82tOvkaLkcKppCCxlZOSdVpQZS441mtQTTOees3SrvUPzp/E0PGtex9+3
	 eVfpu1Ee5aGQQs5o2KwTyrTXIPO6+WuXlYy3NU0I9dZjOT/JcyFROK0gSajdT3LUqcA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AAA011F0092B;
	Thu, 10 Dec 2026 23:48:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796946522;
	bh=+cFO3+gl67GlHL8p5S6vIgrXfR1/tVkjrFND2MnRBG8=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=mFUoxKV2jFtRK8SDsdSFAoKRHXPlNObDTv9DS9b16vjhfjCGO7+s0WF2W7iY7fSRL
	 8IWlAqe150wOso+Ph5ASM8+roxhmDhOr4o+wQMPsu0Kn0M+hezQXYDsnXrtm0bnsV1
	 /ETs/g3wRIiGh4ic/CeYvdxt/cJ1NSbl2spQrqONNSIXQySsfpg6PfU4W9uZ+gSfrI
	 loBw8z5wMHwebaI39l0pHTPKg7es0O3OuC+o5PVY5fgYbMcyl2Y1ALQ03dQZOgz+dU
	 NyQrIikNBQHcUG68KGorbD8vRYITKG1lArWbtpc2DjHh4nB+i7NDq7kjemtymDl3sG
	 uN7Zq4TE5NR0A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0B76952391;
	Thu, 10 Dec 2026 23:48:41 +0000 (UTC)
From: Vincent Jardin via B4 Relay <devnull+vjardin.free.fr@kernel.org>
Subject: [PATCH v9 0/2] lx2160a: change the pad muxes through the RCW
 override
Date: Fri, 11 Dec 2026 00:48:35 +0100
Message-Id: <20261211-for-upstream-lx2160a-rcw-pinmux-v1-v9-0-9a25ae5b2aa0@free.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAFM6G2sC/5XSS24DIQwG4KtUrEtlXga66j2qLhwwDVLzEJNMU
 0W5e5msZrKaSGx+Fp9tzFUM3CoP4v3lKhqPdaiHfQ/x9UWkLe2/Wdbcs9CgUSkwshyaPB+HU2P
 ayZ+LVggkW/qVx7rfnS9yVNKoEilHn1NA0aFj41Iv9yKfXz1v63A6tL97zVFNt0/x/YAEQkUxG
 O+t/SiN+a00MeGjfh7UHTREGQLCJoYH0MzBsAo0HXQEgKaoTJGXoJ2Byq4CbQeZS2ICRHJuCbo
 56FaBroNZW1SITBbjEsTnQexg2eTE1qEjl5agn4N+FeinN8xeg4oeUD90GObguqWEaWRQm9R/j
 YtmtpTb7fYPXUxOTAkDAAA=
To: Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, imx@lists.linux.dev, 
 Vladimir Oltean <vladimir.oltean@nxp.com>, 
 Ioana Ciornei <ioana.ciornei@nxp.com>, Linus Walleij <linusw@kernel.org>, 
 Vincent Jardin <vjardin@free.fr>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796946520; l=7509;
 i=vjardin@free.fr; s=20260525; h=from:subject:message-id;
 bh=k5BeH1XfEyzST5zwY+H5AobW7fzwo7boKruClwCuskM=;
 b=M5HbPmYqf1VJiSHz9L0QuuDtciDrU5nDcaoaHKg5bHT4p4O41q+NDWlLSUxglHEswv1ixM8n2
 XKarWb/MnFYAFLfo8Lsrdmdg0OiI6avg+0YXK7esedFVsV4wHVbXt8z
X-Developer-Key: i=vjardin@free.fr; a=ed25519;
 pk=hppgLeFpGpKOi7LNwGEZ4jOYofJCoGd4Jf1ltAabiLw=
X-Endpoint-Received: by B4 Relay for vjardin@free.fr/20260525 with
 auth_id=871
X-Original-From: Vincent Jardin <vjardin@free.fr>
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: vjardin@free.fr
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-24.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The LX2160A muxes its IIC, XSPI, SDHC, UART, IRQ and EVT pads from
fields of the RCW. They are read-only in RCWSR12..14 of DCFG, and are
changed at runtime through the override registers in the DCSR view of
DCFG, which read 0 until written.

Since commit 8a1365c7bbc1 ("arm64: dts: lx2160a: add pinmux and i2c
gpio to support bus recovery"), fsl-lx216x.dtsi drives the override
registers with pinctrl-single for the I2C bus recovery. Its first pin
state clears every other field of the word: a board whose RCW programs
a non-zero pad mux loses those pads at the first I2C probe.

The bindings, the fsl-guts exports and the pinctrl driver, patches 1 to
4 of v8, are applied to the pinctrl tree for v7.5 [1]. The two patches
left are for the i.MX tree:

- patch 1 moves the pad muxes of fsl-lx216x.dtsi under DCFG, which
  gains its DCSR view. Labels and pin node names stay, so no board
  file changes, and the pinctrl-single node is removed
- patch 2 notes above i2c6 and i2c7 that their pin states, and so
  the bus recovery, work only while the other bus is disabled: IIC7
  and IIC8 share one field

[1] https://lore.kernel.org/all/CAD++jL=UmhmFCZye9B8a8mqZ5UfnaERPPBo+XE8qEz7_MWKC2g@mail.gmail.com/

DTBs built before patch 1 keep their pinctrl-single node and behave as
before. There is no Fixes: tag, since patch 1 depends on a new driver.
I did not believe it should be backported then.

It was tested on a Nodebox v3 (LX2160A) whose RCW muxes XSPI1_A_DATA[7:4],
SDHC1 and IIC5 are not set with the defaults, so I was able to confirm:
 - with pinctrl-single the first I2C probe cleared those fields
 - with this series RCWSR12..14 read after boot exactly what the RCW and
   the board's pin states select
 - all I2C controllers come up with their recovery states and a
   forced bus recovery on IIC1 (multi-master enabled for the test)
   changes only that field
 - RCWSR27 reads what the RCW selects for EC1, EC2, USB_EXT, GTX_CLK
   and SDHC1_DS. Selecting SDHC1_DS again from debugfs is the first
   override of that word, and keeps its other fields

Thanks to Vladimir Oltean for many comments and for pointing at
fsl_guts_rcw_rmw() when I tried to prime the override registers
from the RCW instead:
https://github.com/nxp-qoriq/rcw/pull/8

Signed-off-by: Vincent Jardin <vjardin@free.fr>
---
Changes in v9:
- Patches 1 to 4 of v8 are applied to the pinctrl tree (Linus Walleij)
- Rebase patches 5 and 6 on imx/dt64, now they are patches 1 and 2
- Patch 2: add the Reviewed-by of Vladimir Oltean
- Link to v8: https://lore.kernel.org/r/20261118-for-upstream-lx2160a-rcw-pinmux-v1-v8-0-d01bc837593e@free.fr

Changes in v8:
- Patch 6 keeps the pin states of i2c6 and i2c7 in fsl-lx216x.dtsi
  and comments each node that they, and so the bus recovery, work
  only while the other bus is disabled, instead of deleting them: a
  board that uses one of the two buses keeps its bus recovery
  (Vladimir Oltean)
- dt-bindings: the function/group constraints are listed per group, in
  the order of the RM and of the driver tables, instead of per
  function: one rule per RCW field. (Vladimir Oltean)
- pinctrl: set .suppress_bind_attrs, as the other drivers of
  drivers/pinctrl/freescale do: unbinding with a hog on the node read
  freed group descriptors (Vincent J, code reviews)
- Patches 2, 3 and 5 are not changed, apart from the tags: Reviewed-by of
  Vladimir Oltean on patches 2 to 5, Acked-by of Christophe Leroy on
  patch 3
- Link to v7: https://lore.kernel.org/r/20261117-for-upstream-lx2160a-rcw-pinmux-v1-v7-0-5d7201970629@free.fr

Changes in v7:
- dt-bindings, pinctrl: add the clk-out function, encoding 0 of
  CLK_OUT_PMUX, so debugfs shows clk-out instead of 0x0. Rev. 1 of
  the Reference Manual marks 0b000 as reserved in the field: its
  revision history says "Updated 0b000 as reserved" and removes the
  CLK_OUT configuration section, while table 19 still lists
  000 (CLK_OUT) (Vladimir Oltean)
- dt-bindings: the description says that a group is one RCW field and
  that some functions carry two controllers at once, such as i2c on
  sdhc2-data74 for IIC7 and IIC8 (Vladimir Oltean)
- New patch 6: drop the I2C bus recovery of i2c6 and i2c7, which share
  the SDHC2_DAT74 field (Vladimir Oltean)
- Tested on the Nodebox v3: debugfs shows clk-out, i2c6 and i2c7 have
  no recovery state while the other I2C buses keep theirs, and the
  eMMC on the SDHC2_DAT[7:4] pads still runs 8-bit HS400
- Link to v6: https://lore.kernel.org/r/20261115-for-upstream-lx2160a-rcw-pinmux-v1-v6-0-fbdce4565a5c@free.fr

Changes in v6:
- pinctrl: the driver is no longer specific to the LX2160A, so that
  other Layerscape SoCs can be added to it: pinctrl-layerscape-rcw.c
  (suggested by Vladimir Oltean)
- Patches 1, 2 and 5 are not changed
- Link to v5: https://lore.kernel.org/r/20261115-for-upstream-lx2160a-rcw-pinmux-v1-v5-0-d246166ea469@free.fr

Changes in v5:
- soc: fsl: guts: the exports become fsl_guts_pmux_read(),
  fsl_guts_pmux_override() and fsl_guts_pmux_override_supported(). guts
  lists the pad-mux fields of the LX2160A and refuses any other field
  or register, so the serdes fields cannot be changed (Vladimir Oltean)
- dt-bindings, pinctrl, dts: add the EC1, EC2, USB_EXT, GTX_CLK and
  SDHC1_DS pad muxes of RCWSR27, the second reg of the node (Vladimir Oltean)
- Patch 3 is reworked: drop the review tags, new round of review is
  needed (TBC, from Christophe Leroy and Frank Li)
- Patch 1 gets a reg, 5 groups and 4 functions:
  same drop the the Reviewed-by of Rob Herring and Frank Li
- Patch 2: its description names RCWSR27 too, I assume the
  Reviewed-by of Rob Herring can remain
- Link to v4: https://lore.kernel.org/r/20261114-for-upstream-lx2160a-rcw-pinmux-v1-v4-0-eefcea066a55@free.fr

Changes in v4:
- pinctrl: MAINTAINERS with imx@lists.linux.dev
  FUNC and GROUP macros with LX2160A_PMUX_ prefix (Frank Li)
- Add the Reviewed and Ack tags of Rob Herring and Frank Li
- Patches 1, 2, 3 and 5 are not changed
- Link to v3: https://lore.kernel.org/r/20261108-for-upstream-lx2160a-rcw-pinmux-v1-v3-0-5a0063f1da9e@free.fr

Changes in v3:
- dt-bindings, dts: the pad-mux child is bus-addressed like the
  clock-controller child of the LS1028A dcfg: its reg is the RCWSR12
  to RCWSR14 window, under #address-cells, #size-cells and ranges on
  the dcfg node, the override registers stay the DCSR view of the
  parent (Krzysztof Kozlowski)
- cover letter: patch 4 cannot be applied without patch 3 (Linus Walleij)
- Patches 3 and 4 are unchanged
- Link to v2: https://lore.kernel.org/r/20261103-for-upstream-lx2160a-rcw-pinmux-v1-v2-0-3aad0860b984@free.fr

Changes in v2:
- dt-bindings: list, for each function, the groups, so the
  schema refuses the associations the driver refuses (Frank Li)
- Patches 2 to 5 are unchanged
- Link to v1: https://lore.kernel.org/r/20261103-for-upstream-lx2160a-rcw-pinmux-v1-v1-0-0a61a9837744@free.fr

---
Vincent Jardin (2):
      arm64: dts: lx2160a: describe the pad muxes as the DCFG RCW override
      arm64: dts: lx2160a: note that i2c6 and i2c7 share their pad mux

 arch/arm64/boot/dts/freescale/fsl-lx216x.dtsi | 385 ++++++++++++++------------
 1 file changed, 212 insertions(+), 173 deletions(-)
---
base-commit: ee632742ae09863a6c0f2d6b12c3d20fd93fa255
change-id: 20261103-for-upstream-lx2160a-rcw-pinmux-v1-31f9ad97dc86

Best regards,
-- 
Vincent Jardin <vjardin@free.fr>



