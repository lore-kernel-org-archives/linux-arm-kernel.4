Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 771A2606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 01:51:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KWevGjDZ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YQll6elX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=TmDEHkvqE1PSzHFZe5CcndrX3y0opmYCCKs9ZgsXXEo=; b=KWevGjDZt9DxSz
	NPRTPyReXSIR83ZqqQtqtDNxx8SKGS0bJxpWHH4jzXzCbTe1j2wfzzpz1tYBzZ4f7ZLSdkCU+FeUN
	NdKKfbqwl1WHsydM1Z//52pEfUXu+Ew/t7JrU7cCbmhdETRVE6iFhpDxknRGE66JeLgV/G+PXtCEL
	KhWJdoe6RExbd2vcm9Zi1LKpR7ctBZT8A7KmxztN6w4RtJFDW7pYjj5TYI3905K3uZjkOCDqAcuCT
	u2H/owu5mmB8CtX2xUy+1+XrJehdRoYHiEf5iYYKpGchixr3yzMQoH6OnvpMY/GH1Ac6ZoIKpgC4w
	3kUMDuIGGtPOdU/1sfeg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhGwY-0000000GuPq-2scr;
	Sat, 26 Dec 2026 01:51:34 +0000
Received: from mail-dy2-x00.google.com ([2607:f8b0:4864:36::])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhGwQ-0000000GuMy-1Jc5
	for linux-arm-kernel@lists.infradead.org;
	Sat, 26 Dec 2026 01:51:28 +0000
Received: by mail-dy2-x00.google.com with SMTP id 5a478bee46e88-327b1d5824fso2944103eec.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 25 Dec 2026 17:51:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798249885; x=1798854685; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TmDEHkvqE1PSzHFZe5CcndrX3y0opmYCCKs9ZgsXXEo=;
        b=YQll6elXDF8WbunvJI3jngQcg/bRInvuOkLiEHxVqIj/OXcAeUJevemNojMb7W2h3b
         ggSteMFwqq5qZQo617dwaSg8+PwWOMsC5Pzz15XztdYG4atSZtR9M5u9HprRnS5QGIMC
         fc0tnz5AKxa+u+9XnUfDy2JbXmEehLy7J2tY4sUqVSmrQ5dLbC9lYkylrKx6Svreo1by
         Cyi8XQN602REKTG6c+tJrtfSNEq0L5Z+IJvPYzWz/8jlKampi35iK+kV5Xrzpx8TEndZ
         mT8b1nJuBxkZzhaqy/fINZPzmm0YU5e+COw3Dr1S+3xCvXMU6h7NPXmJovHGkuwsaEGj
         4fRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798249885; x=1798854685;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TmDEHkvqE1PSzHFZe5CcndrX3y0opmYCCKs9ZgsXXEo=;
        b=s2i378pRJgBjWDJmEx1/McRtv8W/C2rg4XYBozcC482TCk38dwszUGe0OTcK30Iz67
         XAYxhD/6u9883ULTMCHimdtnfkPxgaLsxe4XRDF4zNEpux9CnH1fj084qfyfLrg0rMf+
         tUmPiOvhrqnzy7HtZA0nT9zmd6Er9d+zdLUIGA2Yp/bfZhByLG36AK5DveSNNUKYncq/
         jhHbWUWhIJr/3Wsjzh+PKWE01Bej4203D2OJvIuGU0e8jo1XK5o5SGOcUONCq6S8iQ5H
         Jxx+hqQbbII/GnbAdlTEA/BkvhiJpLUpRN08Oya9DTxriqwDvVh0lpRy6+5LsVW1YkQz
         cXKQ==
X-Forwarded-Encrypted: i=1; AL+hErE23c2HG0HT5ne+O7X2wtpdGSNyowQ/78HcncG/sUK6Eht931syMj+kTPA6+w9ncZajaI7kVF5lFovzh0mIt5to@lists.infradead.org
X-Gm-Message-State: AB4q+uE/xkqsSRt8KcI69YCmX/5VWKUaC21xqHHVihFeRI15N2SFHH0U
	8uCd6YoNgn11tpRLuasjeWXkWf+alTPOsQ1bCNpS+l9B0/1Xg9+0Kf5V
X-Gm-Gg: AZFdTZcjpdoWZn8JOcnjfKco7r81R78wHDPbSKMt6eklhk/8QSXyB3aDLCId85LOehP
	SW5753nm3a5yWvwrU7MMj+7wfCUjrVGh85dlOoBDpmeDlYtTxv1sTTv94+jJA0pPwsZERj3FMK1
	iMt8Iv476RqJYaQnGEiEFWJ2jF3zCOqKNCNjZ/X8jVitX3nbVqDJIq7o3SygDH5sFZjbXfVSWLQ
	yMmKnK0N6iT/cJHho7BmhT+c4Tx7LNSA9zG6cGLM1bqyvUwhcht+uGqKy7pZFK1DJ2QPYrdzXfq
	rY8scV11TeoD5lw+ay2zdHwA/OodDgX4MoxJF9zr5d6T4gQiWTwgWy0LP5cVZ9Bhej1hbD5MYww
	5NUDD2mvJD0T/pigMPwtAhTT8vN8nFUamUVtjD4TR2ZiNd4HjOlxo1J5sJQVMKPNdE9qxuihNwy
	8lFwRxgkGhiQAgQHqV6884VHHguGEDxYPO2hIqtuGswWkUm+lZt8mNrrediK+zhnemryhnx+OCB
	M7Teav1VrpZd16+IOdYuYZbEHqvD2bb5ZTGtW5wi/8mNwdu/D8/Jl4wSwI9m17y9hOrj2qOzEvM
	zgZSnYpY3duubeY8aEVvsnkGKX7czqVOzkkRmuysOYihxaz/5aFLDWRDQ3VVE3WON2C7Mu6BY7/
	w
X-Received: by 2002:a05:7301:4195:b0:38a:5951:97b7 with SMTP id 5a478bee46e88-38b148088d0mr21192994eec.2.1798249885076;
        Fri, 25 Dec 2026 17:51:25 -0800 (PST)
Received: from server.lan ([103.213.4.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1f6b7ad0sm24112674eec.12.2026.12.25.17.51.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 17:51:24 -0800 (PST)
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
Subject: [PATCH net 2/3] net: pcs: xpcs: fall back to VSMMD 1 for PMA ID
Date: Sat, 26 Dec 2026 09:51:09 +0800
Message-ID: <20261226015110.3693417-2-coiaprant@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261226015110.3693417-1-coiaprant@gmail.com>
References: <20261226015110.3693417-1-coiaprant@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_175127_576285_18293A76 
X-CRM114-Status: GOOD (  22.38  )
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

The PMA/PMD ID is read from MMD 1 device ID registers (MDIO_DEVID1/2).
Some integrations do not implement the standard PMA/PMD MMD at all, and
instead expose the same ID in the Vendor-Specific MMD 1 (MDIO_MMD_VEND1)
at DW_SR_VSMMD_PMA_ID1/2.  This is the standard DWC XPCS layout: Intel's
DWC XPCS documentation, Rockchip's RK3568 TRM and NXP's SJA1105/SJA1110
XPCS register maps all put the PMA ID in VSMMD 1 reg 0/1, with the OUI
in bits 31:16 and 15:10 -- identical to the standard PMAPMD DEVID1/2
layout.

The Rockchip RK3568 glue driver models its vendor register bank as
MDIO_MMD_PMAPMD and remaps standard PMAPMD accesses onto it.  When
xpcs_read_ids() reads MDIO_DEVID1/2 (reg 2/3) from that remapped bank,
it lands on VSMMD_DEV_ID1/2 rather than the PMA ID registers at reg
0/1 -- the wrong registers, off by two.  The standard PMAPMD on RK3568
is not wired up, so there is nothing valid at reg 2/3 in the first
place.

Fix this properly: keep the standard PMAPMD path as-is, and add the
same fallback the PCS ID read already has.  If the standard PMAPMD
reads back 0x00000000 or 0xffffffff, retry from MDIO_MMD_VEND1 at
DW_SR_VSMMD_PMA_ID1/2.  The fallback condition uses the assembled
32-bit ID, matching the PCS path: it triggers when both DEVID1 and
DEVID2 read as 0x0000 or both as 0xffff.  A single register reading
0xffff with the other returning a valid value is left alone.

Existing XPCS users are unaffected, because none of them enter the
fallback:

 - Intel mGbE (dwmac-intel) reads a valid PMA ID from the standard
   PMAPMD.
 - Wangxun TXGBE reads its OUI from the standard PMAPMD and matches it
   against DW_OUI_WX; it never reaches the fallback.
 - Meta FBNIC reads its PMA ID (MP_FBNIC_XPCS_PMA_100G_ID) from the
   standard PMAPMD.
 - NXP SJA1105/SJA1110 pre-initializes info.pma via platform data, so
   the final assignment is skipped regardless.

Only RK3568, whose standard PMAPMD is not wired up, enters the
fallback.  Its VSMMD_PMA_ID registers reset to 0x0000, so the resulting
xpcs->info.pma is 0 -- no quirk in pcs-xpcs.c matches it, so behavior
on RK3568 is unchanged.  The wrong-register read introduced by the
glue driver's fake PMAPMD mapping is gone, and the core now follows the
DWC XPCS spec for PMA ID fallback.

Even if some future integration has garbage in the VSMMD_PMA_ID
registers and enters the fallback, the chance of that garbage colliding
with one of the two PMA ID quirks in pcs-xpcs.c (WX_TXGBE_XPCS_PMA_10G_ID
or MP_FBNIC_XPCS_PMA_100G_ID) is negligible.

Fixes: b9e7cb89aac8 ("net: pcs: xpcs: add Rockchip RK3568 platform glue driver")
Signed-off-by: Coia Prant <coiaprant@gmail.com>
---
 drivers/net/pcs/pcs-xpcs-rk.c | 10 +++++-----
 drivers/net/pcs/pcs-xpcs.c    | 22 +++++++++++++++++++++-
 drivers/net/pcs/pcs-xpcs.h    |  7 +++++++
 3 files changed, 33 insertions(+), 6 deletions(-)

diff --git a/drivers/net/pcs/pcs-xpcs-rk.c b/drivers/net/pcs/pcs-xpcs-rk.c
index e0057545329a..fe6aee5b6382 100644
--- a/drivers/net/pcs/pcs-xpcs-rk.c
+++ b/drivers/net/pcs/pcs-xpcs-rk.c
@@ -84,7 +84,7 @@ static int xpcs_rk_write_reg(struct dw_xpcs_rk *pxpcs, int dev, int reg, u16 val
 #define ROCKCHIP_MMD_MII1	2
 #define ROCKCHIP_MMD_MII2	3
 #define ROCKCHIP_MMD_MII3	4
-#define ROCKCHIP_MMD_PMAPMD	6
+#define ROCKCHIP_MMD_VEND1	6
 #define ROCKCHIP_MMD_MII	7
 
 static bool xpcs_rk_mdio_addr_validate(int addr)
@@ -95,8 +95,8 @@ static bool xpcs_rk_mdio_addr_validate(int addr)
 static int xpcs_rk_mdio_read_remapping(int addr, int dev)
 {
 	switch (dev) {
-	case MDIO_MMD_PMAPMD:
-		return ROCKCHIP_MMD_PMAPMD;
+	case MDIO_MMD_VEND1:
+		return ROCKCHIP_MMD_VEND1;
 	case MDIO_MMD_VEND2:
 		break;
 	default:
@@ -124,8 +124,8 @@ static int xpcs_rk_mdio_read_remapping(int addr, int dev)
 static int xpcs_rk_mdio_write_remapping(int addr, int dev, int reg)
 {
 	switch (dev) {
-	case MDIO_MMD_PMAPMD:
-		return ROCKCHIP_MMD_PMAPMD;
+	case MDIO_MMD_VEND1:
+		return ROCKCHIP_MMD_VEND1;
 	case MDIO_MMD_VEND2:
 		break;
 	default:
diff --git a/drivers/net/pcs/pcs-xpcs.c b/drivers/net/pcs/pcs-xpcs.c
index a1f7817b571a..2e40d0fb3fe0 100644
--- a/drivers/net/pcs/pcs-xpcs.c
+++ b/drivers/net/pcs/pcs-xpcs.c
@@ -1376,10 +1376,30 @@ static int xpcs_read_ids(struct dw_xpcs *xpcs)
 	if (ret < 0)
 		return ret;
 
+	id |= ret;
+
+	/* If Device IDs are all zeros or ones, then PMA/PMD is not
+	 * implemented in the standard MMD.  Fall back to Vendor MMD 1,
+	 * which has the same PMA ID register layout.
+	 */
+	if (!id || id == 0xffffffff) {
+		ret = xpcs_read(xpcs, MDIO_MMD_VEND1, DW_SR_VSMMD_PMA_ID1);
+		if (ret < 0)
+			return ret;
+
+		id = ret << 16;
+
+		ret = xpcs_read(xpcs, MDIO_MMD_VEND1, DW_SR_VSMMD_PMA_ID2);
+		if (ret < 0)
+			return ret;
+
+		id |= ret;
+	}
+
 	/* For now we only record the OUI for the PMAPMD, we may want to
 	 * add the model number at some point in the future.
 	 */
-	id |= ret & MDIO_DEVID2_OUI;
+	id &= DW_PMA_ID_OUI;
 
 	/* Set the PMA ID if it hasn't been pre-initialized */
 	if (xpcs->info.pma == DW_XPCS_PMA_ID_NATIVE)
diff --git a/drivers/net/pcs/pcs-xpcs.h b/drivers/net/pcs/pcs-xpcs.h
index 929fa238445e..36351c0ea9c6 100644
--- a/drivers/net/pcs/pcs-xpcs.h
+++ b/drivers/net/pcs/pcs-xpcs.h
@@ -24,6 +24,13 @@
 #define DW_PSEQ_ST			GENMASK(4, 2)
 #define DW_PSEQ_ST_GOOD			FIELD_PREP(GENMASK(4, 2), 0x4)
 
+/* SR_VSMMD */
+#define DW_SR_VSMMD_PMA_ID1		MDIO_CTRL1
+#define DW_SR_VSMMD_PMA_ID2		MDIO_STAT1
+
+/* PMA Identifier */
+#define DW_PMA_ID_OUI			0xfffffc00	/* OUI Portion of PMA ID */
+
 /* SR_MII */
 #define DW_USXGMII_FULL			BIT(8)
 #define DW_USXGMII_SS_MASK		(BIT(13) | BIT(6) | BIT(5))
-- 
2.47.3


