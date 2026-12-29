Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF050606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 03:55:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nxzJqrPU;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=NCeL1b5G
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=e9k/3hHQCNMaIzYpc2afY4hypQl4Dnz8WCA1yacgthw=; b=nxzJqrPUe6PmPA8J3Au3s9gjNp
	oUSS4uCGnzhifWWuj73qd6D7a9KSqbVgNHdD+pqci+Hc8dRScq7bY1TNDUXpaJg0t8ghKbxatUFGo
	slEUX032YE2XdsWcBLhwCIl3X5NNZAquwJU5An96bSHOC1uT0mdPmSsdKDdqGr4qHabcdzXNKsSEt
	IVmPryfPiD3xeQsYsWpN+0+MeNg3bfcFoby2bPeqwkurT5CtWyRc9Om6RqjXckXzSukJAmn375+Dl
	0kQ+MXpha78U7rKy4jG2kXVUbAywFSxMK3B2w3CMaVGVD3a6Xupc6M7xqG2wlq1FxgnCs8RUV48df
	hgmmBLyw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiOJF-00000003NEO-3YQc;
	Tue, 29 Dec 2026 03:55:37 +0000
Received: from mail-pl1-x62b.google.com ([2607:f8b0:4864:20::62b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiOJ2-00000003NBb-3sW8
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 03:55:26 +0000
Received: by mail-pl1-x62b.google.com with SMTP id d9443c01a7336-2f715e64388so35358625ad.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 19:55:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1798516524; x=1799121324; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=e9k/3hHQCNMaIzYpc2afY4hypQl4Dnz8WCA1yacgthw=;
        b=NCeL1b5GENXqjx51VcIZACydhVk+Ynb9bIph9RYjN6eMyJvieN/fubjY38f+89Hfql
         AsNzd4BsSOs98l6IBCLtxUl7MrsvJX0G/aZRSzFMZYWiWdB7ME31N7H+pJddvAoxGo6G
         brp/XGluOC90Oc/UpB1FpvjpCmE505LIqLELDvsugq6tStE9JGxTcRLzhqYow+mJwP4l
         i/DOu6g33FoGj4dZAHiN7QeyGYPv3NUKE2VUqxCaXjm+syWERDychmNDqpK9fOmHG1eo
         nQwW99dQdm1GwMqohUfbsJaqWU91H7GKTbVVWDYG3XWXXi+pyuQv//cs2AemO0ZaTt0L
         eLnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798516524; x=1799121324;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e9k/3hHQCNMaIzYpc2afY4hypQl4Dnz8WCA1yacgthw=;
        b=ImAR+RHgOXJTRHcYgNEn7wUMPsdL6wnh3hgtxXhKqQY3ZYshT+2IUbw1OxqVVIM+3m
         u3IRhDR1HatbGkL9fM6nEh/FUy46KjAt4UkpCekKvwn3qL4Mu1nyFEElwNOMycYxQhmf
         zVm944t9pzSlTqjHzAFyORU3YF8V3UAvSn1cwkjJe02I8lsigetArfnYeH/Ws/roytZW
         /mqMTgWowZlrbKCDCDhbONGoJB7xv2f/sXROvvFt3ba0y46ArtDCb81JFXBYkVrvcakW
         +R7C5nl574FSlNHhwvkaCQBNgAFNhUY+/0ULoDj+Yo5OZxhy/cpCAp34xpDDCj1UQGLX
         GCCg==
X-Forwarded-Encrypted: i=1; AL+hErGDJsgmfVtvn0TpxX/fjagjFmFdne6iOdd2bXtFnWgaOOL45QIeIOYDkXfveK3/ZyrLRfzXlH0Lx6M20POrmkQO@lists.infradead.org
X-Gm-Message-State: AB4q+uHUa1Iekey79rjKYs318Ib0iTPvgzo4jmRFsTt3JozVGX5ARNc9
	CORlNa4zQCvGk//YN2h/HhrGP0ac+A2Bj/VXdtb8RfK0vgUbj/87tY8g7hMdOeXkJTk=
X-Gm-Gg: AZFdTZfAjoKBpVLwEHRqJGs5nQcjkL4NreAY3XSmk3vVMGFDLDqJ05AmbrnbtUx2IN/
	yUfexY4Dtv0oTKAK3oxJqlNf+FkgQUpEtpxVwSuo5PV62lFqnht0dpCRFTBE5J8WDxOoAT2BspK
	iu6di5gNCL3AbPj258OqKPjMldePkYTM/m41ZZwp02OO3pwPMySZXDr9OPcIcZzqfTGiyCUsJd4
	qu8Rb59CesHQlJ2cBRcrubllO7szp/PTpm/0bpCAzdyUZ01/Jl031ZxThdsL8XR3lThmd+Bx1XS
	zL5oHdsweXp5MH9/9gQ0GdNg3z6rmnekZE8aw9ktkB0x6TCA2dkiRjJFIKG+Ri3QMt3Zzldv+8J
	3MQMpTGIekNk5SaSnQOIhOkfYnkwuEIarH+X8l3JApbTw5L/l0NEoz47ruAAk7UR5IM2obXpzkZ
	e35SrbmKMfLVbgx+8phE43rDqiZZjLIuTrlNjnUzpjfh/8IbIUifDvD5k8uKD572X3ayefGj9Ya
	UgJE6uUuKu33QeDR1wABOY9CfL/XVJshaVPuhMAD8Utz2BDusdcjjDnEj5p9jemugFVkWRhpalz
	BHY5ZYJsSyoztO9IwUqCeTKqz7DUfG2MYMGqwZ89UFqJ/SCQI3JXvThrkeOcnwpOQCQuKYpAV/W
	hGEouePJs0jrUxRNkejWKm93YN7utqvVuU9E=
X-Received: by 2002:a17:90a:e7d0:b0:3b9:b5d0:5eca with SMTP id 98e67ed59e1d1-3bbbbad05e1mr18254651a91.60.1798516523851;
        Mon, 28 Dec 2026 19:55:23 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3ba0f1dd4a6sm50649421a91.10.2026.12.28.19.55.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 19:55:23 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Ryan Chen <ryan_chen@aspeedtech.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Tan Siewert <tan.siewert@9elements.com>,
	Jacky Chou <jacky_chou@aspeedtech.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	linux-clk@vger.kernel.org,
	linux-aspeed@lists.ozlabs.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] clk: aspeed: ast2600: Fix swapped PCIe reset bit mapping
Date: Tue, 29 Dec 2026 03:55:23 +0000
Message-ID: <20261229035523.2429806-1-william@wkennington.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_195524_965276_782C470A 
X-CRM114-Status: GOOD (  14.85  )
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In the AST2600 SCU040 Reset Control Set Register #1, the PCIe reset
output and output-enable bits are:
  - bit 21: PCIe device PERST# output enable (active-high)
  - bit 20: PCIe device PERST# output control
  - bit 19: PCIe RC SSPRST# output enable (active-high)
  - bit 18: PCIe RC SSPRST# output control

Commit d3d04f6c330a ("clk: Add support for AST2600 SoC") swapped the
output-control (*_O) and output-enable (*_OEN) IDs in
include/dt-bindings/clock/ast2600-clock.h (21/20 and 19/18) while
clk-ast2600.c mapped reset IDs directly 1:1 to SCU040 bits. As a result,
a DT referencing ASPEED_RESET_PCIE_RC_O (19) as documented in
Documentation/devicetree/bindings/pci/aspeed,ast2600-pcie.yaml toggles
bit 19, which drivers/pinctrl/aspeed/pinctrl-aspeed-g6.c already uses as
the PCIERC1 output-enable bit, instead of the reset output bit 18.

Translate the four swapped PCIe reset IDs in clk-ast2600.c so the
existing ast2600-clock.h values remain intact as DT binding ABI,
matching clk-aspeed.c and reset-aspeed.c where reset IDs are mapped to
hardware bits in the driver. Keep the existing *_OEN macro names
unchanged for ABI compatibility even though SCU040 bits 19 and 21 are
active-high output-enable bits, and translate both pairs so no two IDs
alias the same register bit.

Tooling disclosure: Analysis, patch drafting, and changelog text were
assisted by Gemini and reviewed by the submitter.

Fixes: d3d04f6c330a ("clk: Add support for AST2600 SoC")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
Changes in v2:
- Leave include/dt-bindings/clock/ast2600-clock.h untouched (preserving
  DT binding ABI and dropping the *_OEN -> *_OE rename) and remap the
  four PCIe reset IDs in drivers/clk/aspeed/clk-ast2600.c instead, per
  Krzysztof Kozlowski.
- Dropped Ryan Chen's Reviewed-by from v1 since the fix moved from the
  binding header to the driver.
- Added tooling disclosure per Documentation/process/generated-content.rst.
- Note for downstream trees (and stable backports): Aspeed's SDK tree
  carries a downstream header swap (commit 77459a9770ff); trees with that
  change must drop it and rebuild DTBs against mainline ast2600-clock.h
  to avoid double-swapping.
- Note on merge context: this shares one adjacent context line in
  aspeed_g6_reset_deassert() with the pending patch "[PATCH v2] clk:
  aspeed: Add dummy read after reset deassert and clock ungate" (merges
  cleanly with git am -3).

v1: https://lore.kernel.org/r/20261222205600.1-1-william@wkennington.com

Testing:
- Compiled drivers/clk/aspeed/clk-ast2600.o with W=1 KCFLAGS=-Werror on
  ARCH=x86_64 and ARCH=i386 (GCC 15.2.0) and ARCH=arm and ARCH=arm64
  (GCC 15.1.0), 0 warnings.
- The SCU040 bit 18/20 mapping itself was verified on AST2600 hardware
  with v1 (PCIe RC link up, downstream NIC traffic with 0 errors); this
  v2 driver-side remap has been build-tested only so far.

 drivers/clk/aspeed/clk-ast2600.c | 26 +++++++++++++++++++++++---
 1 file changed, 23 insertions(+), 3 deletions(-)

diff --git a/drivers/clk/aspeed/clk-ast2600.c b/drivers/clk/aspeed/clk-ast2600.c
index 5ae7b775812f5..218343291c738 100644
--- a/drivers/clk/aspeed/clk-ast2600.c
+++ b/drivers/clk/aspeed/clk-ast2600.c
@@ -377,11 +377,31 @@ static const struct clk_ops aspeed_g6_clk_gate_ops = {
 	.is_enabled = aspeed_g6_clk_is_enabled,
 };
 
+/*
+ * ast2600-clock.h swapped the PCIe reset output and output-enable IDs relative
+ * to SCU040 bits 18..21; translate them here to preserve the DT binding ABI.
+ */
+static u32 aspeed_g6_reset_bit(unsigned long id)
+{
+	switch (id) {
+	case ASPEED_RESET_PCIE_DEV_O:
+		return BIT(20);
+	case ASPEED_RESET_PCIE_DEV_OEN:
+		return BIT(21);
+	case ASPEED_RESET_PCIE_RC_O:
+		return BIT(18);
+	case ASPEED_RESET_PCIE_RC_OEN:
+		return BIT(19);
+	default:
+		return get_bit(id);
+	}
+}
+
 static int aspeed_g6_reset_deassert(struct reset_controller_dev *rcdev,
 				    unsigned long id)
 {
 	struct aspeed_reset *ar = to_aspeed_reset(rcdev);
-	u32 rst = get_bit(id);
+	u32 rst = aspeed_g6_reset_bit(id);
 	u32 reg = id >= 32 ? ASPEED_G6_RESET_CTRL2 : ASPEED_G6_RESET_CTRL;
 
 	/* Use set to clear register */
@@ -392,7 +412,7 @@ static int aspeed_g6_reset_assert(struct reset_controller_dev *rcdev,
 				  unsigned long id)
 {
 	struct aspeed_reset *ar = to_aspeed_reset(rcdev);
-	u32 rst = get_bit(id);
+	u32 rst = aspeed_g6_reset_bit(id);
 	u32 reg = id >= 32 ? ASPEED_G6_RESET_CTRL2 : ASPEED_G6_RESET_CTRL;
 
 	return regmap_write(ar->map, reg, rst);
@@ -404,7 +424,7 @@ static int aspeed_g6_reset_status(struct reset_controller_dev *rcdev,
 	struct aspeed_reset *ar = to_aspeed_reset(rcdev);
 	int ret;
 	u32 val;
-	u32 rst = get_bit(id);
+	u32 rst = aspeed_g6_reset_bit(id);
 	u32 reg = id >= 32 ? ASPEED_G6_RESET_CTRL2 : ASPEED_G6_RESET_CTRL;
 
 	ret = regmap_read(ar->map, reg, &val);

base-commit: b8fd42bc9aa0277d658e13ec485df7eabf04772e

