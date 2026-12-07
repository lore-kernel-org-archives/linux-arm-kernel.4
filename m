Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8951C606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 10:02:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=42tqus8W;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MTOV7sWX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SyNwSY3H
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=E1ic4WmHZIis4hPdgYPmlgbhYLzWQTR7NE/ISctY8tQ=; b=42tqus8WaA03xd
	RGG7fFa3Wzc+Q7bhqrmdRnKri8JjbVClEkWHOnrBepha9ui6sCdNSujYAjbRcJoUOwv6iRGl3hxhB
	6jzBy4+AuEm/cWuTH2xJE2050Rj8DRBhaWyZo6V1j/eCO4+pYgF3REbI33h80CcYcRD4trmteYVP2
	QP5Us2bHH355btG4mDCoxmkwouDcSKQy+HA195A1WKMnY2lCBQKC6ZQvHlGsf+Wy5qw0xqJWUfr10
	bLtvPGlDq8CsGYflyiLS/2zqDJRdBVoqR2KKYsltXfHHtYFxQQtJ6z1YY1knfN6JyuP7MY1H+KWmv
	Ud9/FG4Ld+TkoSJqKSbQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaVY6-00000005BN5-2Dgp;
	Mon, 07 Dec 2026 10:02:22 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaVY0-00000005BKB-2Myg
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 10:02:18 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76jseW2839540
	for <linux-arm-kernel@lists.infradead.org>; Mon, 7 Dec 2026 10:02:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	E1ic4WmHZIis4hPdgYPmlgbhYLzWQTR7NE/ISctY8tQ=; b=MTOV7sWXoOlFVVL+
	+si2R5jnh1pH5V/9x4oX1shuJpQy+I5XzEaLVBYT47HTKYqD2S8nybweQBlAmSiU
	GODMGb4zthxbmYJadWqAm0+9mDKYHsq8zeSd8ke+l/+AKJ/Sb1hS/Ei/7Bky8iPb
	QLOP4jM6l/aVQxPj7S+/jjb+1UOEHpLjpEIPNAUFhCFSgp53B6az1VgyNUDIu0kh
	ccF2lCFM2Jsx1Ltzyk0PhILHk7I2MRIkQp/EusojGIjbobBXXiyz4hWrkeHV0dUd
	tbnIHMnLwJCXUOxBiYxe2CLHusk6bGR98bjIa9jQniZXt/crQRR5GuodVXoeIhRO
	BidsBw==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbk56tbd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 10:02:16 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7d2ecff433dso2686689137.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 02:02:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796637735; x=1797242535; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E1ic4WmHZIis4hPdgYPmlgbhYLzWQTR7NE/ISctY8tQ=;
        b=SyNwSY3H+NAA4bhxv8wM+ciajGTfvdMWMSNF94OCeljboWaEWcIcS2E1zzUKuSUi1i
         rHa1pa+mpKs0poorZ1RhvaYpupn1Ftzjo8FNE6HFGf/pQ6VJtxfyqdw8HAiaeQFgHbRx
         /batCgLHsAy4oIovYM1cel+bLPCZXeD3Z/v8JBmHprUr1E7CKXrnf261NSAQEGkLEXW7
         /10yM6/l0vp1WCsXuK+6/ZyMsp3CtnpkTPfNE29rK2hBjE1unHKEnDE6Yq9pmUUqrqNk
         SvHIHj4abfEYiDHyam1b9NSl3XbD++mxUDvQOBafeM0VyfEkS6uQjvapHnyWo4+JRa02
         D0/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796637735; x=1797242535;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E1ic4WmHZIis4hPdgYPmlgbhYLzWQTR7NE/ISctY8tQ=;
        b=IoyJvT1t8/nq2clZmcKOyQsG/5ETK/Q/SKJohBF3gXsOjeIOhCpy8/UMAAmnyMakMf
         UdE/5l82tGqvR2L4h/qQVZzXxEzIEtxcfcAkxfzr5xaYrFPFhBBfsHvi9MPjAkIjDCy9
         /9cyMsJGCX6ZPPziTbYiSwNpIzu/a9n67Hx1IIGyGSLp3EMrs1KWt9/SbHzdq8czQ0uL
         xkSLs+dox4rBkH38k5Hiyl7uzMZYeZJryMgwvgp/afrMsTEZ4wrRuw18WFGYp123sIHS
         8CPPoDngmBvnSDx3pPd7n1pd/IdPA3PqSYMqyT/1ZwWW7PT5ecbms8d/giprn4gVtrER
         0lGA==
X-Forwarded-Encrypted: i=1; AL+hErHFnWonb+Pdo7+oqi0vQR6EIt+oyueSq7vmCUuLb5PWZtyQHHYLA32gVdf5lQDHu98Gaqh5DGg/pzuzLqaGJLsN@lists.infradead.org
X-Gm-Message-State: AB4q+uGBbZsu6CjINDy1y8ysU0HCrOkTmjbs0vHN53DRUflip0sg++QQ
	G4q2AWv7B0yBpufZDsd1JVAGTqxd3Yg1J11Q1WM6yDvebZAY/jBGi9AJmf1RVlHgnfEMCq3Amya
	e1I9XR+SfyIb5S8PYR/gfdxK2uGx4amTJhgyj/Cbft4sOpBsggC9m+6Q4aar3wtNkN+KRYCk08x
	kmVA==
X-Gm-Gg: AZFdTZcED8+FOkGxlMXOQf74GzBoPXzmnFtOHSj9hAfNtvKEdfNTfZmR5cIrMLdsmfi
	w+Nf3XLJiA7XVzBUODuGcn9H8jfzJKMlWiIUG5QLQ1bgrgEN6w9YvuhoBOe0wDGuGLP27S+v8dQ
	sQwpY87Yf3S7ELzWmADmjYncgLGTzUstwLF2amVGSAZ+xc9f80pW3o4wVoZu7ZEZUYrgvR/AE0X
	kIPqxM7hbhVu2TzUvOAI7LIYN2AS18YD0Obo46LLfyhKCOV/8YCRL70ueUgZWyJAqf5ehjvpRYG
	KMtTsZ17DBFN2RB5vw1a31I2ugnEvKAl+PXMeTG+FhXIN9LCQIVtZqJ9LE9vhwCflLcir2uX/0t
	1jokTUzy9exNfNOr55EdqmsA3E8uKg8hgzdCbFkfd95nNCGdFDuLw7DiBYxXF+qk=
X-Received: by 2002:a05:6102:418d:b0:7b2:f3ff:6b34 with SMTP id ada2fe7eead31-7daec5430d8mr8806288137.1.1796637734960;
        Mon, 07 Dec 2026 02:02:14 -0800 (PST)
X-Received: by 2002:a05:6102:418d:b0:7b2:f3ff:6b34 with SMTP id ada2fe7eead31-7daec5430d8mr8806259137.1.1796637734430;
        Mon, 07 Dec 2026 02:02:14 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172f363b8sm22980848f8f.22.2026.12.07.02.02.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 02:02:13 -0800 (PST)
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 11:01:56 +0100
Subject: [PATCH net-next 2/2] net: stmmac: keep RXC running while accessing
 VLAN registers
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-stmmac-rxc-clock-fix-p0-v1-2-9ae54485710b@oss.qualcomm.com>
References: <20261207-stmmac-rxc-clock-fix-p0-v1-0-9ae54485710b@oss.qualcomm.com>
In-Reply-To: <20261207-stmmac-rxc-clock-fix-p0-v1-0-9ae54485710b@oss.qualcomm.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Chen-Yu Tsai <wens@kernel.org>,
        Jernej Skrabec <jernej.skrabec@gmail.com>,
        Samuel Holland <samuel@sholland.org>,
        "Russell King (Oracle)" <rmk+kernel@armlinux.org.uk>,
        Jacob Keller <jacob.e.keller@intel.com>
Cc: netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-sunxi@lists.linux.dev,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyOSBTYWx0ZWRfX6oVq4oWPJ5Rg
 evMLWoBnh8cUpHB+I2+Pq4m4LWvZsN/YFL4PL7/oTE7xWUymKk0BrUUZabBQ99IjumXY43wsBqW
 /zgB2oHJkUusHR/h4XdJq/t8QwdHyBA=
X-Authority-Analysis: v=2.4 cv=S51MU4sP c=1 sm=1 tr=0 ts=6b168428 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=u7bVImmEnezJjyx7w_YA:9 a=QEXdDO2ut3YA:10
 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-GUID: eabZQh4q44dY5SSbVpgHm7pDfbUy5eJ4
X-Proofpoint-ORIG-GUID: eabZQh4q44dY5SSbVpgHm7pDfbUy5eJ4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyOSBTYWx0ZWRfXy+HBm5JxBTaK
 /6DUqLopuHid69J84liv/JklLmJBiaOFxDfxPbhafcffuQduOITG6eFNd9tX/DdoYfcJvUTIlo8
 FgTASxwm7WK+vmAGFwUqBueHQkArHXSK/cVQTV86f9o1w2EI/v14SjRk35yZyamx78or18G/+1u
 GDdz0ziczfrFfj8d/q3hkG1VoBM1AYTuv/ZMP2GX77AfvtLIvFGusvIyPmPqyL96qaqcH5e2KEm
 D/kZPbWBTS3A9wu4urhlsQdGJVzD327SwY52q/MxpbtsW0H8YWSzEj2lS8mB+kSQ+cD0V+bl+sb
 tCE0jZtjgENkGl6wuahsC3i5kig9tiqgJjrkJcr+JY1W4R4Wr2jH3ODgqprIcvU5mFESC+cokuR
 Mdrwq/vyCWWswvPDh7OUjqPyH2pEcjl/amgR2eFyUX883GXqx8QpL9DObDoTxeeu6BZ9fkxCHAW
 +N9p1wduDE4d/kJFBsg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 phishscore=0 priorityscore=1501 suspectscore=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070029
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_020216_625120_E4BFEE70 
X-CRM114-Status: GOOD (  21.02  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The DesignWare MAC needs the receive clock to be running when the VLAN
filter registers (MAC_VLAN_Tag_Filter, MAC_VLAN_Hash_Table and
MAC_VLAN_Tag) are accessed. The PHY may stop RXC during EEE LPI, so a
VLAN add or delete issued at that point can time out and leave the
hardware filter out of sync with the software VLAN state.

The VLAN callbacks were left unguarded (with FIXME comments) because of
the assumption that they could not sleep. They are in fact invoked in
process context under RTNL - both vlan_vid_add()/vlan_vid_del() and the
NETDEV_{C,S}VLAN_FILTER_{PUSH,DROP}_INFO notifiers hold RTNL - so the
PHY RXC clock-stop can be blocked there with
phylink_rx_clk_stop_block()/unblock().

Block clock-stop around the VLAN hash update, the per-VID filter
programming in stmmac_vlan_rx_add_vid()/kill_vid() and the restore done
from open/resume. Also hold a single block across the whole
stmmac_hw_setup() so that its VLAN, RX parser and RSS register writes are
covered, instead of the two narrow windows around the DMA reset and the
VLAN mode setup.

Fixes: 4218647d4556 ("net: stmmac: convert to phylink managed EEE support")
Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
---
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c | 42 ++++++++++-------------
 1 file changed, 19 insertions(+), 23 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index 3a00e4a01394..ed60da4d3387 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -3769,15 +3769,13 @@ static int stmmac_hw_setup(struct net_device *dev)
 	/* DMA initialization and SW reset */
 	ret = stmmac_init_dma_engine(priv);
 	if (ret < 0) {
-		phylink_rx_clk_stop_unblock(priv->phylink);
 		netdev_err(priv->dev, "%s: DMA engine initialization failed\n",
 			   __func__);
-		return ret;
+		goto clk_unblock;
 	}
 
 	/* Copy the MAC addr into the HW  */
 	stmmac_set_umac_addr(priv, priv->hw, dev->dev_addr, 0);
-	phylink_rx_clk_stop_unblock(priv->phylink);
 
 	/* Initialize the MAC Core */
 	stmmac_core_init(priv, priv->hw, dev);
@@ -3790,14 +3788,13 @@ static int stmmac_hw_setup(struct net_device *dev)
 		ret = stmmac_rxp_config(priv, priv->hw->pcsr, priv->tc_entries,
 					priv->tc_entries_max);
 		if (ret)
-			return ret;
+			goto clk_unblock;
 	}
 
 	/* Initialize Safety Features */
 	stmmac_safety_feat_configuration(priv);
 
-	ret = stmmac_rx_ipc(priv, priv->hw);
-	if (!ret) {
+	if (!stmmac_rx_ipc(priv, priv->hw)) {
 		netdev_warn(priv->dev, "RX IPC Checksum Offload disabled\n");
 		priv->plat->rx_coe = STMMAC_RX_COE_NONE;
 		priv->hw->rx_csum = 0;
@@ -3860,12 +3857,11 @@ static int stmmac_hw_setup(struct net_device *dev)
 
 	/* Start the ball rolling... */
 	stmmac_start_all_dma(priv);
-
-	phylink_rx_clk_stop_block(priv->phylink);
 	stmmac_set_hw_vlan_mode(priv, priv->hw);
+clk_unblock:
 	phylink_rx_clk_stop_unblock(priv->phylink);
 
-	return 0;
+	return ret;
 }
 
 static void stmmac_free_irq(struct net_device *dev,
@@ -7112,9 +7108,6 @@ static int stmmac_vlan_update(struct stmmac_priv *priv, bool is_svlan)
 	return stmmac_update_vlan_hash(priv, priv->hw, hash, is_svlan);
 }
 
-/* FIXME: This may need RXC to be running, but it may be called with BH
- * disabled, which means we can't call phylink_rx_clk_stop*().
- */
 static int stmmac_vlan_rx_add_vid(struct net_device *ndev, __be16 proto, u16 vid)
 {
 	struct stmmac_priv *priv = netdev_priv(ndev);
@@ -7129,12 +7122,14 @@ static int stmmac_vlan_rx_add_vid(struct net_device *ndev, __be16 proto, u16 vid
 	if (be16_to_cpu(proto) == ETH_P_8021AD)
 		is_svlan = true;
 
+	phylink_rx_clk_stop_block(priv->phylink);
+
 	set_bit(vid, priv->active_vlans);
 	num_svlans = priv->num_svlans + is_svlan;
 	ret = stmmac_vlan_update(priv, num_svlans);
 	if (ret) {
 		clear_bit(vid, priv->active_vlans);
-		goto err_pm_put;
+		goto error_phy_rx_clk_unblock;
 	}
 
 	if (priv->hw->num_vlan) {
@@ -7142,21 +7137,18 @@ static int stmmac_vlan_rx_add_vid(struct net_device *ndev, __be16 proto, u16 vid
 		if (ret) {
 			clear_bit(vid, priv->active_vlans);
 			stmmac_vlan_update(priv, priv->num_svlans);
-			goto err_pm_put;
+			goto error_phy_rx_clk_unblock;
 		}
 	}
 
 	priv->num_svlans = num_svlans;
-
-err_pm_put:
+error_phy_rx_clk_unblock:
+	phylink_rx_clk_stop_unblock(priv->phylink);
 	pm_runtime_put(priv->device);
 
 	return ret;
 }
 
-/* FIXME: This may need RXC to be running, but it may be called with BH
- * disabled, which means we can't call phylink_rx_clk_stop*().
- */
 static int stmmac_vlan_rx_kill_vid(struct net_device *ndev, __be16 proto, u16 vid)
 {
 	struct stmmac_priv *priv = netdev_priv(ndev);
@@ -7171,12 +7163,14 @@ static int stmmac_vlan_rx_kill_vid(struct net_device *ndev, __be16 proto, u16 vi
 	if (be16_to_cpu(proto) == ETH_P_8021AD)
 		is_svlan = true;
 
+	phylink_rx_clk_stop_block(priv->phylink);
+
 	clear_bit(vid, priv->active_vlans);
 	num_svlans = priv->num_svlans - is_svlan;
 	ret = stmmac_vlan_update(priv, num_svlans);
 	if (ret) {
 		set_bit(vid, priv->active_vlans);
-		goto del_vlan_error;
+		goto error_phy_rx_clk_unblock;
 	}
 
 	if (priv->hw->num_vlan) {
@@ -7184,13 +7178,13 @@ static int stmmac_vlan_rx_kill_vid(struct net_device *ndev, __be16 proto, u16 vi
 		if (ret) {
 			set_bit(vid, priv->active_vlans);
 			stmmac_vlan_update(priv, priv->num_svlans);
-			goto del_vlan_error;
+			goto error_phy_rx_clk_unblock;
 		}
 	}
 
 	priv->num_svlans = num_svlans;
-
-del_vlan_error:
+error_phy_rx_clk_unblock:
+	phylink_rx_clk_stop_unblock(priv->phylink);
 	pm_runtime_put(priv->device);
 
 	return ret;
@@ -7201,10 +7195,12 @@ static void stmmac_vlan_restore(struct stmmac_priv *priv)
 	if (!(priv->dev->features & NETIF_F_VLAN_FEATURES))
 		return;
 
+	phylink_rx_clk_stop_block(priv->phylink);
 	if (priv->hw->num_vlan)
 		stmmac_restore_hw_vlan_rx_fltr(priv, priv->dev, priv->hw);
 
 	stmmac_vlan_update(priv, priv->num_svlans);
+	phylink_rx_clk_stop_unblock(priv->phylink);
 }
 
 static int stmmac_bpf(struct net_device *dev, struct netdev_bpf *bpf)

-- 
2.56.1


