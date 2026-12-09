Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7F66606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 12:11:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oaYHkCyi;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=TEUgG5en
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Ek5d1CxJ4eGItB8zh9ePxjXZ+FJFc/6kvCz1S9rKtmU=; b=oaYHkCyiLS7p8BiHBD28pPsfrh
	q8/DfGDR6rLT9xtqPxGOnJ3XhAUodNYWBpn5/eO17vrXMsq/Ryiu6TxvIgnPagSZoGnRkMG1bJl4o
	15rOH3IHxf8BH6XY7CVRgfWb8XMth05IIpIoEyfJY1L3zCnBiLyApiJ1YaDKrf53SaEOssEbHlDSI
	YqP/n5WH7xOOKcH79w+FiBEy9NKZ7txgfs6GlBbCAMIBtPw+Y1k0eubU/T+OlW4fPRGtSI6gBcEu8
	PolfTREiLMKSRHhXvvuNA33ckQ/Ip3RdWKW+F4SlLyS41K7fb9Awr48uBGp5yanRzzaQwW+LVtBYP
	mSDoKIzQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbGVn-0000000Bx7c-1YKI;
	Wed, 09 Dec 2026 12:11:07 +0000
Received: from mail-pj2-x04.google.com ([2607:f8b0:4864:39::4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbGVi-0000000Bx6K-0rm2
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 12:11:05 +0000
Received: by mail-pj2-x04.google.com with SMTP id d9443c01a7336-2f138cc0a18so3099175ad.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 04:11:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1796818261; x=1797423061; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ek5d1CxJ4eGItB8zh9ePxjXZ+FJFc/6kvCz1S9rKtmU=;
        b=TEUgG5enzQLddPJyRxv1MbBa59wHG7SCsy/zhPs4IvjEf0OYLGjJXEHJyXSmMRDuOU
         AW/b6o1r2Sl+LNzy2/yp+1txU3lNM+ynGeHHIMIxRGN5ILQ2IuWM9HbWXL58MktownvI
         hvircuhkCgipSC+VC/S5TJcMqDInnviZ2UHOGRKk10Hn5aQObY0JYwg//EK1/KWaoui4
         Qwla2tXHu2aFv2yLgYUnWO4UPX1cED0uZCWyXReZMRX9s3+gg12Ri4we41Aajv/Uebos
         MRaQ0XBlbmn7gM9KJWA/Hl2ttZD4IOQ2Nxl5MneHK+uAnp2FOUgGUMR6kPJTnk2ynip+
         S8Eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796818261; x=1797423061;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ek5d1CxJ4eGItB8zh9ePxjXZ+FJFc/6kvCz1S9rKtmU=;
        b=jOZ3LlaGNF/jSPivevq5VUjZzlq60VaShk5wU7MrgYqMnN7tDJeamU1YtSXs3M4w5u
         o/oxe3/9fFGkNHAKirXkMc8l32VrGjS4W3xD54LSwvEsRAt77/oPhXmXWthY8CUOiPsG
         cNX+pKpg/C2ogDk9Tj70x4lK6xDEXmn0M46rvlU/mo1WZNIzNfRtr1nnyqLbTRwlhCLD
         dsMaCW962TGgc2ixhqqHjKCDm2ad7PeP7NFWrEUiu37PGk6oepvYmPh5twSWyDvSizwp
         tzFdw8GeJiBTPVcqShVD5iW1iVoBcIl7NkadHsaohrsJzpU0hWPcpCaRxs9wiIUyD3mD
         nn8A==
X-Forwarded-Encrypted: i=1; AL+hErG80+L2gxoPZ7Abac33Alna8Z/bXoWRPRTfli9xHrwC4PAfiybcfVycoeLmqRRCsrFEo9ReX/K3nMHNQweEO/FF@lists.infradead.org
X-Gm-Message-State: AB4q+uHy+X5sD/KPIfRMwCvjWCuwPIjsaEvWOvZEf++SG3Ouu4FdxMZs
	1fnX+3RfW0piAZ9ws/CIkPTcqM42Thk29PVUpsViiutJnJW94VL0TKgIoBV614zmvw==
X-Gm-Gg: AZFdTZeQzCzJZBh/MteCelVQpFZVutZsd5/z2j7GsrHtg1AxsaWYbvkEa8L7Otyu+4o
	Cqol9HT4u4D3wZ5w5e6Gz2ZkVT8rU5IietuXVIGfM18QKSwqIzKdreGXWoRO/RfFP9TvNgAdkOx
	TQFBv4Ymy2dpSXzxPCI95Zy7O2q1mcn/AFQESJCP3GxCLV/H5bt+SFoJu4MTrpt/TPy6Ec/GD75
	mar5rKYxXL4/tAGajSli9m13QK9PzR+/P4jz1uWSezZDtwcQxUaTT0PS5nDrvvSwtGOZmL1ZxbU
	k7qWfP2f+4aXWxquptJ+EtXOI629IfaMpZy6pEhLbalI7aw7SYiHqaNGRyhCD9IoZqhbRAz3hSq
	T0yiSNrI2z5MdYIKybOXlWPZetndey70o3xGsT0tZ70/ZOTb+SN0JA7d5rvfs+AzTDlJ9B/wW4P
	wQF6Fxycqd8aF5Q70YGIVSi3LuZrQAe3kVAwxHXIDkurM3MdELzs6t2Akk2cu4odS3Z1Sq/CjAl
	ChTULP1AOzrA57ljIRRpD0w6k/o0cjXrcr+y5NG2K/dsHYWvt0DsWjpdJnSalGm3ONkzr8DaQIY
	FVV+baFoAStlBfF4ogJVZRnR420Vyu3ktYR2Fu+kgYLuFwL0aFmTyqUO1uscV/D7clVCKv/of4q
	A8VIgdOKYgePoIlUR4K8=
X-Received: by 2002:a17:902:e891:b0:2e5:c563:c0dc with SMTP id d9443c01a7336-2f42c54d72dmr27745935ad.42.1796818260903;
        Wed, 09 Dec 2026 04:11:00 -0800 (PST)
Received: from cantal.lan ([58.136.231.126])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c555bsm15436875ad.28.2026.12.09.04.10.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:10:59 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>
Cc: Zxyan Zhu <zxyan0222@gmail.com>,
	Rohan G Thomas <rohan.g.thomas@altera.com>,
	Nazim Amirul <muhammad.nazim.amirul.nazle.asmade@altera.com>,
	netdev@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH net-next] net: stmmac: dwmac-socfpga: complete cross-timestamp on ATSNS
Date: Wed,  9 Dec 2026 19:10:54 +0700
Message-ID: <20261209121054.695949-1-jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_041102_343219_37DE3B93 
X-CRM114-Status: GOOD (  29.57  )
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Zxyan Zhu <zxyan0222@gmail.com>

On Agilex 5, PTP_SYS_OFFSET_PRECISE can time out if an external
timestamp channel is enabled or disabled while it runs, or while the MAC
is sending many packets with hardware timestamps. It can also report
success with a device time that is not from its own snapshot, if a
channel is enabled or disabled while it runs. This has been the case
since commit fd8c4f645496 ("net: stmmac: socfpga: Add hardware
supported cross-timestamp").

The Agilex5 smtg_crosststamp() handler polls XGMAC_INT_STATUS for TSIS
to learn that the auxiliary snapshot is latched.  TSIS is a transient
status bit, cleared by any read of XGMAC_TIMESTAMP_STATUS, so the poll
is racy in two ways: a stale TSIS from an unrelated event satisfies it
before the snapshot is latched, leaving *device unwritten while the call
reports success, and a concurrent reader of XGMAC_TIMESTAMP_STATUS can
clear it and make the poll time out.

The FIFO level is also reported by the ATSNS count in
XGMAC_TIMESTAMP_STATUS, which reading the register does not disturb.
Poll ATSNS instead of TSIS, after waiting for the PTP_ACR_ATSFC FIFO
clear, so a stale ATSNS cannot satisfy the poll before the new snapshot
is latched.

Hold aux_ts_lock across the whole sequence, including the check that
refuses the request with -EBUSY while a channel is enabled, so the
PTP_ACR mask programming cannot disarm it and a concurrent request
cannot disarm the internal trigger before GPO0 is toggled, or flush the
FIFO between the poll and the drain loop.  The lock is held across the
SMTG register reads as well, so a concurrent PTP_SYS_OFFSET_PRECISE
cannot retrigger GPO0 while they run.  The internal snapshot trigger
is disarmed on the way out, including the error paths, so it does not
stay armed in PTP_ACR after the cross-timestamp.

On a Terasic DE25-Nano, PTP_SYS_OFFSET_PRECISE was called in a loop
while an external timestamp channel was enabled and disabled in a loop.
With this patch, no call timed out or returned a wrong device time:
39380 calls succeeded, and the 30522 made while the channel was enabled
failed with -EBUSY, as intended. Without the patch, 2181 calls timed
out, and 12454 of the 12456 calls that succeeded returned a device time
that was not from their snapshot.

Signed-off-by: Zxyan Zhu <zxyan0222@gmail.com>
[jjc: commit message: described how to reproduce the problem on hardware; a few small changes for clarity]
Tested-by: James Clark <jjc@jclark.com>
Signed-off-by: James Clark <jjc@jclark.com>
---
This is patch 1/3 of Zxyan Zhu's v10 series
(https://lore.kernel.org/netdev/20261109134506.2794160-1-zxyan0222@gmail.com/),
sent on its own with his agreement. The code is unchanged from v10. I
added to the commit message a description of how to reproduce the
problem on hardware, and made a few small changes for clarity.

Patch 2/3 of that series is left for Zxyan Zhu to send separately,
since it fixes a bug in the generic auxiliary snapshot handler, which
is not specific to XGMAC.

Patch 3/3 of that series is replaced by "net: stmmac: xgmac: deliver
external timestamp events"
(https://lore.kernel.org/netdev/cover.1796744156.git.jjc@jclark.com/),
which fixes bugs that prevent external timestamps being delivered on
XGMAC and was sent to net-next. Since enabling and disabling an external
timestamp channel only becomes a likely scenario once timestamps are
delivered, this patch is also sent to net-next.

I used an LLM coding assistant to help prepare this patch.

 .../ethernet/stmicro/stmmac/dwmac-socfpga.c   | 52 +++++++++++++++----
 1 file changed, 41 insertions(+), 11 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c
index 76922cbc4526..ccdaa117ff8d 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c
@@ -304,13 +304,15 @@ static int smtg_crosststamp(ktime_t *device, struct system_counterval_t *system,
 	int i, ret;
 	u32 v;
 
+	mutex_lock(&priv->aux_ts_lock);
 	/* Both internal crosstimestamping and external triggered event
-	 * timestamping cannot be run concurrently.
+	 * timestamping cannot be run concurrently: the PTP_ACR mask
+	 * programming below would disarm an external channel.
 	 */
-	if (priv->plat->flags & STMMAC_FLAG_EXT_SNAPSHOT_EN)
+	if (priv->plat->flags & STMMAC_FLAG_EXT_SNAPSHOT_EN) {
+		mutex_unlock(&priv->aux_ts_lock);
 		return -EBUSY;
-
-	mutex_lock(&priv->aux_ts_lock);
+	}
 	/* Enable Internal snapshot trigger */
 	acr_value = readl(ptpaddr + PTP_ACR);
 	acr_value &= ~PTP_ACR_MASK;
@@ -337,8 +339,21 @@ static int smtg_crosststamp(ktime_t *device, struct system_counterval_t *system,
 	acr_value = readl(ptpaddr + PTP_ACR);
 	acr_value |= PTP_ACR_ATSFC;
 	writel(acr_value, ptpaddr + PTP_ACR);
-	/* Release the mutex */
-	mutex_unlock(&priv->aux_ts_lock);
+
+	/* Wait for the FIFO clear, so the poll only sees snapshots from
+	 * this trigger.
+	 */
+	ret = readl_poll_timeout(ptpaddr + PTP_ACR, acr_value,
+				 !(acr_value & PTP_ACR_ATSFC), 10, 10000);
+	if (ret) {
+		acr_value = readl(ptpaddr + PTP_ACR);
+		acr_value &= ~PTP_ACR_MASK;
+		writel(acr_value, ptpaddr + PTP_ACR);
+		mutex_unlock(&priv->aux_ts_lock);
+		netdev_err(priv->dev, "%s: Failed to clear snapshot FIFO\n",
+			   __func__);
+		return ret;
+	}
 
 	/* Trigger Internal snapshot signal. Create a rising edge by just toggle
 	 * the GPO0 to low and back to high.
@@ -349,10 +364,17 @@ static int smtg_crosststamp(ktime_t *device, struct system_counterval_t *system,
 	gpio_value |= XGMAC_GPIO_GPO0;
 	writel(gpio_value, ioaddr + XGMAC_GPIO_STATUS);
 
-	/* Poll for time sync operation done */
-	ret = readl_poll_timeout(priv->ioaddr + XGMAC_INT_STATUS, v,
-				 (v & XGMAC_INT_TSIS), 100, 10000);
+	/* Poll ATSNS instead of the transient TSIS: the ATSNS count is
+	 * the FIFO level and is not cleared by reading the register.
+	 */
+	ret = readl_poll_timeout(ioaddr + XGMAC_TIMESTAMP_STATUS, v,
+				 FIELD_GET(XGMAC_TIMESTAMP_ATSNS_MASK, v),
+				 100, 10000);
 	if (ret) {
+		acr_value = readl(ptpaddr + PTP_ACR);
+		acr_value &= ~PTP_ACR_MASK;
+		writel(acr_value, ptpaddr + PTP_ACR);
+		mutex_unlock(&priv->aux_ts_lock);
 		netdev_err(priv->dev, "%s: Wait for time sync operation timeout\n",
 			   __func__);
 		return ret;
@@ -364,8 +386,7 @@ static int smtg_crosststamp(ktime_t *device, struct system_counterval_t *system,
 		.use_nsecs = false,
 	};
 
-	num_snapshot = FIELD_GET(XGMAC_TIMESTAMP_ATSNS_MASK,
-				 readl(ioaddr + XGMAC_TIMESTAMP_STATUS));
+	num_snapshot = FIELD_GET(XGMAC_TIMESTAMP_ATSNS_MASK, v);
 
 	/* Repeat until the timestamps are from the FIFO last segment */
 	for (i = 0; i < num_snapshot; i++) {
@@ -375,9 +396,18 @@ static int smtg_crosststamp(ktime_t *device, struct system_counterval_t *system,
 		read_unlock_irqrestore(&priv->ptp_lock, flags);
 	}
 
+	/* Disarm the internal snapshot trigger, so the PTP_ACR mask does
+	 * not stay armed behind the software state.
+	 */
+	acr_value = readl(ptpaddr + PTP_ACR);
+	acr_value &= ~PTP_ACR_MASK;
+	writel(acr_value, ptpaddr + PTP_ACR);
+
 	get_smtgtime(priv->mii, SMTG_MDIO_ADDR, &smtg_time);
 	system->cycles = smtg_time;
 
+	mutex_unlock(&priv->aux_ts_lock);
+
 	return 0;
 }
 

base-commit: 05827910a89999b962ed9ac21026b881b3f11c24
-- 
2.56.1


