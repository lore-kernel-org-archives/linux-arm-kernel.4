Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45260606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 01:51:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=j+MdWQtT;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nvyk2oMV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=afCZRV26crGGO4we7ASNI4Z/5cCnQw7ESvyp7B4oxTA=; b=j+MdWQtT3ULkVCLQdLnY4Er4GK
	rgV7X0XalBJmlb5posTQuaRlJF8OLP9vpYDc2NmlI+/DdVGojX8temCxDCUjbqW2U7jm2oMNLWpnp
	gc3Pxd2Q8T+osu6yTjy6+d0yWHBovylhgcOJyZxpVKBdbOUGdn9X8tMlJieWIk3W20oRmal5fv9iH
	hjL+0VoAc1TUgzZTUUrNu8ZtVanZZA6N0GDa66MV8/GMaTxqsoP5ZUc78VpHjlI0roISGvxZO7QlM
	6bnbrGYgeigOwpG+9COTDcvJN/aDaFRiP4T8BKrjb/gcFICv5XI10oF5fl3ERPmPwIhrPspRc+1mx
	f9MkMGDg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhGwP-0000000GuMo-0ZZL;
	Sat, 26 Dec 2026 01:51:25 +0000
Received: from mail-dy2-x08.google.com ([2607:f8b0:4864:36::8])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhGwM-0000000GuM6-0UVQ
	for linux-arm-kernel@lists.infradead.org;
	Sat, 26 Dec 2026 01:51:23 +0000
Received: by mail-dy2-x08.google.com with SMTP id 5a478bee46e88-3678f64d078so4915476eec.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 25 Dec 2026 17:51:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798249881; x=1798854681; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=afCZRV26crGGO4we7ASNI4Z/5cCnQw7ESvyp7B4oxTA=;
        b=Nvyk2oMVb0jm5Z+7J0kHrMt1esYkeP/iW2iv2It2jUbwr0tWW7mmrdiBrYD3DRWkFA
         /6R4JI+bbovN6baUiduxNxMU0yU5YSnJ8OjZPqPLMTm3qG4wWLSfBUB5xXgXpRMEfvaR
         gSgkhszcFulWERp0ecuyVrZWh2DpD/Q5Xsz6vMWbaQSkp4Qg5eQgm9iLkmFKMqORyBQb
         v9OEOIAZ5ND3Sup2WawpiScSZr52RW8I+rnFt3/5draz7V6l4gdPI72PpuGY353gMGkj
         uLZEzFHhmBN8gwaEs+NDx6QSxTMXOKxc22MHm7f7BNUEGK3tPbSlnx7fer+BXw/kpvBD
         jG0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798249881; x=1798854681;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=afCZRV26crGGO4we7ASNI4Z/5cCnQw7ESvyp7B4oxTA=;
        b=BL0xjsiPR6BsW7aI1HK5CTjlJTwEvcXCtXwgcypflqQYS8+LTMvgIYN+RrUahGRPXS
         UoIzgwFaOqVCI8hF6kv6TLVzygBRfCrv9LrXusZRO+En2kUXAqCKkCEdH5SR/f3Vmpg2
         6qOpHGvDSta4ecjrfKgODpWPXiXMrTYinUZWyGEqLhU9+OdRogHoyKbup6bmIVCe0kjf
         A2iu/INGIn+bFULDN7erASTd4nbSySTjhN2731LQaeoJc277xsyaDT7ixm2C5pS2XBle
         WamVwkSM/D0w712jURm5S+Q51ZGQAZMA7c6Jn3bdWocAQFhvdc+CQ7aX6UoywiL6efWv
         V7wQ==
X-Forwarded-Encrypted: i=1; AL+hErEaj4SxFFku9U1YWxw1p7ctbHT6ImgPROaOQ4u3tI2rsD/CN+Ap2U9I+sfe8sDcv37j/kuLn+k5AxDwzJxjhy7B@lists.infradead.org
X-Gm-Message-State: AB4q+uH/eFEurwpVyRwmUevDjdh0stOsRBWHqJMuGxERzhULarTYG+sc
	3WvVQfs5tghs29iUvjg4FL3FTUKG6wUpU8WQdRZizNEw6zePDImRwDRb
X-Gm-Gg: AZFdTZeAuiDAOnemgC4FLH/gsj+W/n5z59eo99jt5QrxRMHtrQ0+z5bxWk+XsAygswC
	6fHeHtSI+twgEtcjyXe57jFOZ2EPULv+okoH06sgBoATtx+DcLAhq16SGWedsnU+wobEfdwFaGS
	PcfSSHy9voA14V+f9YdxmYlaQmtWzzoOhkWuvueFC73iPnKfBMFP18fwczTotUe3hUb/vv9JRO/
	qchIzH+du7S3UriLQBsFMloeASQ0bMx2h+JHSJpnJ3Q/UDpZcOsCPDi07KI/OMeOBhlmSj90968
	MKCmM3if3yJxuV7gUbEhZoS5pCOVdocQWg8XcCqHICxTKLvdsdUobX+YERd78cjPhG2T/P3B5X7
	z1900b8N5y8y873CcCQi7nA8SZhl8W+CZbw0y93z/Y7HFkp67Yl9AOV/u2nTMZKZmD0pCIhZzC3
	aSqp8IdgZbBPgsQ83X9oVr2LzMPz6I/p2PT9xpIWqzLC4oODAGfHX97x9eyC5c7ZVqyioGswTbw
	bfBkgsbfyYSAIfsiW6K+Ny336lyUra11L8kLIBUpIWqmOIWQa/AGzXB8d56KUIsQpXAcLArLg17
	ZehPCPtOBy+brnAhUV1wbR0ekV6ig+O3TLtGtzcpQoY7CclTlCoYdQpLJpfcsJ2Fp7qIh/UsMiU
	I
X-Received: by 2002:a05:7300:dc11:b0:387:4cfc:7ea0 with SMTP id 5a478bee46e88-38b181e75efmr16987176eec.2.1798249880698;
        Fri, 25 Dec 2026 17:51:20 -0800 (PST)
Received: from server.lan ([103.213.4.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1f6b7ad0sm24112674eec.12.2026.12.25.17.51.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 17:51:20 -0800 (PST)
From: Coia Prant <coiaprant@gmail.com>
To: netdev@vger.kernel.org
Cc: andrew@lunn.ch,
	hkallweit1@gmail.com,
	linux@armlinux.org.uk,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	heiko@sntech.de,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	florian.bezdeka@siemens.com,
	Coia Prant <coiaprant@gmail.com>
Subject: [PATCH net 1/3] Revert "net: pcs: xpcs: add ANRESTART support for SGMII link recovery"
Date: Sat, 26 Dec 2026 09:51:08 +0800
Message-ID: <20261226015110.3693417-1-coiaprant@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_175122_213418_A1E7A15C 
X-CRM114-Status: GOOD (  20.24  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This reverts commit e42329945d1613c2b41da9642b855f4612d8ea46.

The ANRESTART workaround was added to paper over the symptom of the
XPCS CSR clock (PCLK_XPCS) being runtime-PM gated: with the clock off,
the SGMII in-band AN result was not latched and the link would not
come up, so forcing an ANRESTART on every link-down happened to make
it work on RK3568.  The real root cause has since been fixed by keeping
PCLK_XPCS enabled unconditionally, and the workaround is no longer
needed for the platform it was written for.

It has now been reported to break link detection on Intel mGbE
(dwmac-intel) with an SGMII PHY behind the XPCS.  On such a system:

  intel-eth-pci 0000:00:1e.4 eno3: configuring for inband/sgmii link mode

with the cable plugged in at boot, the interface never comes up.  The
PHY reports link, but the XPCS does not, so phylink keeps the link
down.  Unplugging and replugging the cable brings the link up.  v7.3
works fine, and reverting e42329945d16 on top of v7.4 fixes it.

Two parts of the commit cause this:

 1. xpcs_config_aneg_c37_sgmii() now clears DW_VR_MII_AN_INTR_STS and
    sets BMCR_ANRESTART when phylink_start() configures the PCS.  If
    the PHY's copper link was already up (e.g. from firmware), the
    result of the last SGMII AN previously stayed in that register and
    the XPCS reported link up.  Clearing it, and the PHY not sending a
    new SGMII config word unless its copper link changes, leaves the
    XPCS reporting link down until the cable is replugged.

 2. xpcs_get_state_c37_sgmii() restarts AN on every poll that sees link
    down with ANCMPLT latched.  phylink_resolve() calls pcs_get_state()
    twice in a row when link is down, and a link-up result can land
    between the read and the clear, so it can be cleared before it is
    ever seen.

Revert the commit now that the RK3568 clock issue is fixed at the root.
The ANRESTART behaviour is actively harmful to other XPCS users and
should not be applied unconditionally.

Fixes: e42329945d16 ("net: pcs: xpcs: add ANRESTART support for SGMII link recovery")
Reported-by: Florian Bezdeka <florian.bezdeka@siemens.com>
Link: https://lore.kernel.org/all/DNRC2FBY4452.2BZXRJMCL6CTI@siemens.com/
Signed-off-by: Coia Prant <coiaprant@gmail.com>
---
 drivers/net/pcs/pcs-xpcs.c | 35 ++++++-----------------------------
 1 file changed, 6 insertions(+), 29 deletions(-)

diff --git a/drivers/net/pcs/pcs-xpcs.c b/drivers/net/pcs/pcs-xpcs.c
index dfdbde37538d..a1f7817b571a 100644
--- a/drivers/net/pcs/pcs-xpcs.c
+++ b/drivers/net/pcs/pcs-xpcs.c
@@ -765,9 +765,7 @@ static int xpcs_config_aneg_c37_sgmii(struct dw_xpcs *xpcs,
 	 *    DW xPCS used with DW EQoS MAC is always MAC side SGMII.
 	 * 4) VR_MII_DIG_CTRL1 Bit(9) [MAC_AUTO_SW] = 1b (Automatic
 	 *    speed/duplex mode change by HW after SGMII AN complete)
-	 * 5) VR_MII_AN_INTR_STS = 0x0 (Clear CL37 AN complete status)
-	 * 6) VR_MII_MMD_CTRL Bit(12) [AN_ENABLE] = 1b (Enable SGMII AN)
-	 *    VR_MII_MMD_CTRL Bit(9) [AN_RESTART] = 1b (Restart SGMII AN)
+	 * 5) VR_MII_MMD_CTRL Bit(12) [AN_ENABLE] = 1b (Enable SGMII AN)
 	 *
 	 * Note that VR_MII_MMD_CTRL is MII_BMCR.
 	 *
@@ -775,14 +773,7 @@ static int xpcs_config_aneg_c37_sgmii(struct dw_xpcs *xpcs,
 	 *	 SR_MII_AN_ADV. MAC side SGMII receives AN Tx Config from
 	 *	 PHY about the link state change after C28 AN is completed
 	 *	 between PHY and Link Partner. There is also no need to
-	 *	 trigger AN restart for MAC-side SGMII on most devices.
-	 *
-	 * Note: While the DesignWare databook states that AN restart is
-	 *	 not needed for MAC side SGMII, some implementations (e.g.
-	 *	 Rockchip RK3568) exhibit a timing quirk when integrated with
-	 *	 phylink and do not restart AN automatically when the link
-	 *	 comes back up. An explicit AN restart is required on those
-	 *	 parts to recover the link after a disconnect.
+	 *	 trigger AN restart for MAC-side SGMII.
 	 */
 	mdio_ctrl = xpcs_read(xpcs, MDIO_MMD_VEND2, MII_BMCR);
 	if (mdio_ctrl < 0)
@@ -829,14 +820,9 @@ static int xpcs_config_aneg_c37_sgmii(struct dw_xpcs *xpcs,
 	if (ret < 0)
 		return ret;
 
-	/* Clear CL37 AN complete status */
-	ret = xpcs_write(xpcs, MDIO_MMD_VEND2, DW_VR_MII_AN_INTR_STS, 0);
-	if (ret < 0)
-		return ret;
-
 	if (neg_mode == PHYLINK_PCS_NEG_INBAND_ENABLED)
 		ret = xpcs_write(xpcs, MDIO_MMD_VEND2, MII_BMCR,
-				 mdio_ctrl | BMCR_ANENABLE | BMCR_ANRESTART);
+				 mdio_ctrl | BMCR_ANENABLE);
 
 	return ret;
 }
@@ -1111,18 +1097,9 @@ static int xpcs_get_state_c37_sgmii(struct dw_xpcs *xpcs,
 		return 0;
 	}
 
-	if (state->an_complete) {
-		/* Clear AN complete status or interrupt */
-		ret = xpcs_write(xpcs, MDIO_MMD_VEND2, DW_VR_MII_AN_INTR_STS, 0);
-		if (ret < 0)
-			return ret;
-
-		/* Initiate the next round of AN */
-		ret = xpcs_modify(xpcs, MDIO_MMD_VEND2, MII_BMCR, BMCR_ANRESTART,
-				  BMCR_ANRESTART);
-		if (ret < 0)
-			return ret;
-	}
+	/* Clear AN complete status or interrupt */
+	if (state->an_complete)
+		xpcs_write(xpcs, MDIO_MMD_VEND2, DW_VR_MII_AN_INTR_STS, 0);
 
 	return 0;
 }
-- 
2.47.3


