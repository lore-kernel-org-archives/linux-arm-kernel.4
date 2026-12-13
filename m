Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA291606A329
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 17:56:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0gwpSprr;
	dkim=pass (2048-bit key, unprotected) header.d=wichering.eu header.i=@wichering.eu header.a=rsa-sha256 header.s=fm3 header.b=cGXvzblE;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=DVIRtz8Q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=yFck8QbUEVM0p/euOAKIfFoA4y2ELa15tDZ2WjXrYzQ=; b=0gwpSprrO3+N3b4xOn4b3ELNtm
	rGvl47FH6PMpWS2mm08ABzIiz+L9Kfbn5UCa7c6VkMuFK+qi916C2SVMvuR25Up1dd5QOJR7pl+2a
	iKkldIam+B/i400EmlRuju9tPojLzlnReQZ4oME14rojMWyrHJ3Yy8VhGE/a2TxcgKF5zql5oyyUO
	y2Ivjhi0+e3NUPNK2CPj+lV//5xlJTGB8M7SBEAOGQ3kpdARTkNIb4ZxiIFcreChIZQ6JfUNQ0Nd+
	BUHam4Eqx2+O7LRDlv+uEhvSpuI3P17adi6zqQWchaIMok/zY4pvQMSyjiW1qdjlj2xxiyYc4KygA
	dendKJBw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcnoL-00000005Uik-1ox5;
	Sun, 13 Dec 2026 17:56:37 +0000
Received: from fout-b8-smtp.messagingengine.com ([202.12.124.151])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcnoH-00000005UhM-3q7S
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 17:56:35 +0000
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfout.stl.internal (Postfix) with ESMTP id 08F111D0021F
	for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 12:56:29 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-02.internal (MEProxy); Sun, 13 Dec 2026 12:56:29 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=wichering.eu; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to; s=fm3; t=1797184587; x=1797270987; bh=yFck8QbUEVM0p/euOAKIf
	FoA4y2ELa15tDZ2WjXrYzQ=; b=cGXvzblE0FOa+zAZ5eHXEDXnn/Brz+EiJsx6q
	bC6UjpDd+j+8gWWUkL4fS7JIoeyigIkWa646rCPqmVX+gTPoFngZmf8B+ywG1xI6
	anvOtO8E7lX9qqIxnnrtLmgtYX2bfCR6/kHU6J2FM+mGYlQb0cYhgIi6XqkmMGRm
	Qbmgww7IEl8PUNSY9mmH1myMHEuJA8UxaC5TGk0hONZwsAavRoUt9FNGqZ2T2dX5
	GvCv4h3mFFyMi2bMhwng4iTC2ySVS5rPSIZ0iO5OACqXOLJyDw6NKyLayMshjDxp
	x1GJgEDzfcVgL19tue8qj5AsPJumFFiLKNR+5oM4MMj8gpKVA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797184587; x=1797270987; bh=yFck8QbUEVM0p/euOAKIfFoA4y2ELa15tDZ
	2WjXrYzQ=; b=DVIRtz8QEmwLcGA1nfFJmJAAL5UNR+K2/Z4x93ozPbqZ/sOr9/U
	UeyBpnGsr1G4qcDaSi0m3hi6aJM2g4Va0Wqcd/M5xJrVKSnY8oId7CzPtzbFsQaZ
	M5p921yH/TW+jwkONsplsRIx5puQE9X60LspbQbuHzELI7D/tFW+k91crgL/jdAT
	543K0T7RW2eTLhPD+wcdLQmhd0vLx3I29/N/yNOPAuxuGZ8QwF4bHNYHkfMv+SEW
	xpDEGhvP98xva5SAHtbwAoMSEQfMvZy+id53/HTSbghaDcYkiRs0mL/2ygrBZGO2
	efWehlNdFsd353aoFInhLGqg3080cwmf7Yw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=wichering.eu a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797184587; d=wichering.eu;
	mf=PGNvcm5lbGl1c0B3aWNoZXJpbmcuZXU+;
	rt=PGxpbnV4LWFybS1rZXJuZWxAbGlzdHMuaW5mcmFkZWFkLm9yZz4=;
	s=fm3:rsa-sha256:lHZQA65ToNpy8VKxn/CxwBidZMFjMW2MVH7OfW0eM1S79nI
	RD2kN/mEX4RNCh7vVTTlJDE+4GdprSLn8sJ5k4THardFm/4rNg78nSa33HVANTM+
	wWCfBNZ/BZHcATHITgIt1T2o9o2ZTgwREQgbxMpJvFWSrN1HjqN8M7s87x254Ldj
	iLscB5cJuYwgBAPKCqmw6pdZLObzXHDavMW8Nt7GPxULHzIJlwzjrbt39oF5w1fk
	YOUGYtfNZTLTiBtqpeNKt6LPCmo64aunemDiJS7JiCIOAnoY117S0vWvEw98R/0L
	MlxJtr5aL+erFtsn5yhRYFMATthU7NNRsFNSljw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=9;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:TmGdDNU0IB9orvoH8Fjo+I9260/PLpYGfJnjSgNWT8Y=:T1P0AtvAcQ9eJr+c8SKbDLtSEv9qUrfrzptw28BFGbY=;
X-ME-Sender: <xms:Stwea-3crU5Ke15P-v-FY3DCoIr9Qx47vzmd6V1f0-C7YU_rlG_wsw>
    <xme:Stwea7cTNWyorBMtZBsPgz4mHsZWuINsGFaDbtIJGiom22uGyn5Am_XJJ7xPYT1Tp
    HH284fHH9ne5ost7TRw2gMX-Vj4NMApRC8zLIaxl6iC9_EfBU0N4XY>
X-ME-Received: <xmr:Stwea9Buyk0UtBMALF5vw5O3wLK0O9d3W0ydMhmuFrCkrpdWpL8USpzSHU3jnAbCfI7lvAkxT594xCdMuQwQAriW>
X-ME-Proxy-Cause: dmFkZTEWIyXmrP7Fuu57IYhJYRhZmJi5+DeX0xQQ3aeUNfwsxNlVdvSHOh5jPcFdLfC++E
    R0Zfly2c0nYt0iYYvPBiVivBMDnxNruLsS4lBimaWPBiTDzBqboigbLdheTHILCueXBvVB
    2SWFJ2WiVkSVXnrUyakHWNp+HsyQMrG/mLUhKu3f5ZlGrz91P75/ZSMGYb8nvbbs3Se7Tx
    PaBg+Eu99O54eemFmPUsP4Q854eFTCjVR/1Ue6BPKPyA0WN3CK8lkRXW6VgnMS/A3knbvz
    AqXTopymS0Ew3DO9K8KnKtiRFRWfCNUE/0ecXCYen6Tb+1fVvHEDvkobtkE6XJcbQr7iWW
    weO68YQ59mjClI6cq7juVzoqiQSg7lA/uGznmKDc4wx1V096gPtmCesJ8jYEbSL3r58loi
    blIkA9YdJY6HZgLUbRgc+Q/JAO4BZ1s8T232fN2bhdoCCXCvtutMAIKAFXdyomD5uUCMDG
    mSRDumDmZwnxbW22pkgxSi2X3nlmYvstvZuXf220D0WhzDKrhj8VzMm/6xDHAIzh9I7SNp
    xWnUHJgssoeUMKklk5H2NB42Zgqu3Wnc4huGfVAxGjejHfynrMxCe92kmpPESBiVBUSPw2
    Ej42MBnlO6HWHpPrYHWM/8/q0FwGCgrXAdDVNbGxBhZN1pG+fVCqhUKKVZXg
X-ME-Proxy: <xmx:Stwea68y56GomqGup_imlJWdF63wRvCT-cJti5no9QjDRMAhcNGZHg>
    <xmx:Stwea5rTeLaTIE1JScZLJMtIQBvIcSD5_buufAAcSO6lVPEeCGe9uw>
    <xmx:Stwea8HnMBFgdZ7V6RDFOeijLwtZY18fCWEg2Sa3K-8LKSigKqOYhQ>
    <xmx:Stwea1-D2aaHuzgLJaLaLA5UTeVWDr8K7vk78TB11L_w2FZFPHNBLg>
    <xmx:S9wea_ReyyEUNIehRAgDApEAjStHd7IdjPwn1lrr8xbNuzdupiqWp4WA>
Feedback-ID: ib5f648d1:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 13 Dec 2026 12:56:23 -0500 (EST)
From: Cornelius Wichering <cornelius@wichering.eu>
To: netdev@vger.kernel.org
Cc: me@ziyao.cc,
	g.nespolino@gmail.com,
	maxime.chevallier@bootlin.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	mcoquelin.stm32@gmail.com,
	alexandre.torgue@foss.st.com,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] net: stmmac: dwmac-motorcomm: reset the controller on resume
Date: Sun, 13 Dec 2026 18:56:22 +0100
Message-ID: <20261213175622.307949-1-cornelius@wichering.eu>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_095634_302673_D843CB1D 
X-CRM114-Status: GOOD (  16.64  )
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On a TUXEDO InfinityBook Pro AMD Gen10 with a YT6801, the controller
sometimes comes back from s2idle with a link (1Gbps/Full) but receives
nothing, so DHCP fails. About 95 to 115 seconds after such a resume, one
CPU gets stuck in stmmac_mac_interrupt() (NMI backtraces in
dwmac4_irq_status(), dwmac4_irq_mtl_status() and timestamp_interrupt()),
followed by RCU stalls and soft lockups until the machine is hard reset.

The dead RX path was reported before, and only a system reset of the
controller was found to recover it (see the report linked below).
motorcomm_probe() performs that reset, but motorcomm_resume() does not:
it only deasserts the PHY reset and calls motorcomm_init(). Unloading
the driver before suspend and loading it again after resume avoids the
problem, because that goes through probe.

Reset the controller in motorcomm_resume() as well. The stmmac core
reprograms the MAC and DMA afterwards. Move the delay needed by the
eFuse controller into motorcomm_reset() so both callers get it.

The failure reproduces with a loop of

  rtcwake -m no -s 60 && systemctl suspend

that checks whether the interface gets a DHCP lease after each resume.
On v7.3.6 this failed in 2 of 15 cycles without this change, and in
0 of 30 cycles with it.

Why the dead RX path ends in an interrupt storm on the MAC vector is
not understood. It has not been seen with this change.

Fixes: 02ff155ea281 ("net: stmmac: Add glue driver for Motorcomm YT6801 ethernet controller")
Reported-by: Giuseppe Nespolino <g.nespolino@gmail.com>
Closes: https://lore.kernel.org/netdev/CAKx9m6PywVwkirvkAtz144c-yg71c2+OcNYOTM4Bjtd8dF2PaA@mail.gmail.com/
Assisted-by: Claude:claude-fable-5-2
Signed-off-by: Cornelius Wichering <cornelius@wichering.eu>
---
 .../ethernet/stmicro/stmmac/dwmac-motorcomm.c | 23 +++++++++++--------
 1 file changed, 13 insertions(+), 10 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-motorcomm.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-motorcomm.c
index 42f0b11a7..6621c0ccb 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-motorcomm.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-motorcomm.c
@@ -167,6 +167,13 @@ static void motorcomm_reset(struct dwmac_motorcomm_priv *priv)
 	reg |= SYS_RESET_RESET;
 	writel(reg, priv->base + SYS_RESET);
 
+	/*
+	 * After system reset, the eFuse controller needs time to load
+	 * its internal data. Without this delay, eFuse reads return
+	 * all zeros, causing MAC address detection to fail.
+	 */
+	usleep_range(2000, 5000);
+
 	motorcomm_deassert_mdio_phy_reset(priv);
 }
 
@@ -195,10 +202,13 @@ static int motorcomm_resume(struct device *dev, void *bsp_priv)
 		return ret;
 
 	/*
-	 * When recovering from D3hot, EPHY_MDIO_PHY_RESET is automatically
-	 * asserted, and must be deasserted for normal operation.
+	 * The controller may come back from suspend with its OOB WOL logic
+	 * still armed, which blocks DMA interrupts: the link comes up but
+	 * nothing is received. Writing OOB_WOL_CTRL_DIS does not reliably
+	 * disarm it, only a system reset does. The reset also deasserts
+	 * EPHY_MDIO_PHY_RESET, which is asserted when recovering from D3hot.
 	 */
-	motorcomm_deassert_mdio_phy_reset(priv);
+	motorcomm_reset(priv);
 	motorcomm_init(priv);
 
 	return 0;
@@ -329,13 +339,6 @@ static int motorcomm_probe(struct pci_dev *pdev, const struct pci_device_id *id)
 
 	motorcomm_reset(priv);
 
-	/*
-	 * After system reset, the eFuse controller needs time to load
-	 * its internal data. Without this delay, eFuse reads return
-	 * all zeros, causing MAC address detection to fail.
-	 */
-	usleep_range(2000, 5000);
-
 	ret = motorcomm_efuse_read_mac(&pdev->dev, priv, res.mac);
 	if (ret == -ENOENT) {
 		dev_warn(&pdev->dev, "eFuse contains no valid MAC address\n");
-- 
2.53.0


