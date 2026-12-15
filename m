Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7984606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 10:46:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tyjLmUTq;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DZMjGKNZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HqVWaFQs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=oCUOvxr6BN0ho76+wsrma3TqzY4bEb3eSiS8sEJkAuo=; b=tyjLmUTqNDMgVS
	w66Pt4wadpXZqTPUUPYcEhMRXzB5z1ADaE0a8KSGtE3uW5/POJTDBBWU4yCUMsgHHE+VSodrhh8KN
	uDSFnQ/GLUPtV+QBjSA+eZj90hXWtua9QNIJYp29I1sRUzUhgDXbEbc+G0bb2H5CBve9eql2iUPSk
	ZaqbfssbqrON1Glc6T5ekGUbOpQ5MlvdrsgBsqbbllJz+7HYO43MqEZcuf1gAKKAwRuUd0fNPY7rQ
	bDXisea1TjTf85M30AHrK3EHuFEgAKYeuWcM8yIf5Dyed0E6CvLvynMC1E+RXXAIzDWCQISLvYfR6
	OqhSckxwlPEalGUURLoA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQ3C-0000000AExw-2Vyw;
	Tue, 15 Dec 2026 10:46:30 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQ33-0000000AEtO-0A6q
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 10:46:22 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFAFJdv1465266
	for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 10:46:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	oCUOvxr6BN0ho76+wsrma3TqzY4bEb3eSiS8sEJkAuo=; b=DZMjGKNZt36WWk9M
	pY1UH1ynhlzsL/fHVg/11JtzJUYPLk7vLWKtSEYt8tL07yo8yvZF2H+BNoaEUj3o
	9HUZeu8AhIiMNuV0+tttCnII44xObycsENFFz17rQpSZopE5zwjft5S4xHXtfFkI
	mz6Fu2JL/AY+m22AKbQSVcvwyuklsK55p9v4VanFj0lEXiMyi55iDvLIrqdOkgdv
	IgNM1fdOtmslSY62ogxOcTO7kPEu7zFVSz8zJmAstPaYxfSIXL0Zbcd/MbjJA1TV
	SLCdUD4vzn03ISFsH+MQ8G40U7tCHnk5URaIBpR4n5ZjdzA8avsXIC2zXY1bdWD6
	Uqh4ww==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjxy41f65-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 10:46:20 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7d2cba05824so381652137.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 02:46:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797331579; x=1797936379; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oCUOvxr6BN0ho76+wsrma3TqzY4bEb3eSiS8sEJkAuo=;
        b=HqVWaFQsud9LTxFOQZ3wdCTx/XRowrIoLT7QjxlhXuyGEpOuUGW2T+IxmvBjKR+oAq
         2R3pO+tEPvM0fCre6kL8dZZcGJTFElacj2lGQV8OTdC5zcvHECBA83xt1RpH2e5GmHM0
         lR1xA4r8BG3jNBcWPDhv4VYAk+Iv8297puadKyAvXP0FcPFWSYVIPx0yYPjbR+EzkUkv
         0yMP+hRUN7ZJYuhO5LtWamk1cxjsCvJ2IwFNM2cKY7C2m7eJvL3UVv0xKIMubm2OIn0o
         k5Cx6AnAGaaEXyqT5cs9D360gMhGz7dXBIuruK+L+mZwm/pCByOioeDS51QOHbFa4JC9
         7VNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331579; x=1797936379;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oCUOvxr6BN0ho76+wsrma3TqzY4bEb3eSiS8sEJkAuo=;
        b=v0eylTnbuxntRfF3OiSC49RwjcsZ3HVZaHxunNxYcs/sfPD4aPWm6N2cKAOUyjBHUi
         578ZW/oDczwsGG1rb0MWX73qs8TKX1qaFCsc+7IoiZjiUza1kTMN2JUhywJ06QBvUNzr
         o/5gnFDjxe8mMYPHDg4pDQdkQDRyw5dCoqXBOTClvs/QtE1O1X5WcAPM5A+XqUCZl1jl
         Db38/y45wA4xbf/01xTFsixxBQTaKWdw+k2J6YjQDHfAdWjO9FognS+0orWuPNNsVVxM
         U0bAB99YIPmmOwCIxmxl3sJR7L3/xtL6t3ig+JhjdVfJEomeEvGWn45ifqiTT2GNe5yw
         bmDg==
X-Forwarded-Encrypted: i=1; AL+hErG7w2rnwWkVhdpeKtMCut7ooxGUTi7iz3llzXqnoZZH8WzBFhV1YbsEpHGDOhEBsmMhWD9e3Cy0nwEnvrDW3Qc4@lists.infradead.org
X-Gm-Message-State: AB4q+uGtxpx2olIRCfMtUIjCZipdpyMEvXyCzpLV5bONA9YELWTysCFA
	vCkVNq4Zu2tMp8hFW8DazzFtOxVwjO2ymWJ9DovIcDaXyRMrObg9F3Exkr+KwFZszcP/m42j0xL
	T1cHS+GrBUFy5on4XcRocskpHxhXOODC3Tu1NJEslAlTLoh4KAX6lX65dQ1YAAhQ23qHw11LjqY
	+4ZQ==
X-Gm-Gg: AZFdTZe9kxXSas1av46dDw+B4kxf0j6tVdVP81CeUnUvQPi9hbgZqwQLBTYq2A7Nrkv
	h0lgEe3htI96xJF/kCHUYaREBU6WHJepM094+Z0TtKAn4NC0gCwaDC8T1cg7d5y1hxKbr0FGlV3
	q8S1dF39k+Men1rbD+L0THzKv2FVfder/a3dRG2kgLzfg3aOTrZ4Uy+VYGKMdFH+Qnuc6Lf5s9/
	7TKpotQdEOfp1cdfEQsUwyH57dQXHIsghDGujM9CI+fuM/2xZKSDQjfDe0DCAVqEA1evkvuunul
	y7+zykh+eDYU5P19Lj2849zReDuGbB0z1L9bCzQjITHdFa9qwcsNNwmrqxtkzeHSqEs3zmLAdJH
	mNrlhogDcvmNQ4915HsXEPFg6lkqOkDIwoguqWWva3CVGOEzVfAo4GOLsRq13EcXqB0kEOLI9TU
	0=
X-Received: by 2002:a05:6102:f82:b0:7db:142f:23a5 with SMTP id ada2fe7eead31-7db8e1b1131mr4454018137.33.1797331579469;
        Tue, 15 Dec 2026 02:46:19 -0800 (PST)
X-Received: by 2002:a05:6102:f82:b0:7db:142f:23a5 with SMTP id ada2fe7eead31-7db8e1b1131mr4454001137.33.1797331578949;
        Tue, 15 Dec 2026 02:46:18 -0800 (PST)
Received: from localhost ([130.25.106.143])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e51e8a1sm2896496f8f.17.2026.12.15.02.46.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:46:18 -0800 (PST)
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 11:46:02 +0100
Subject: [PATCH net-next v3 2/3] net: stmmac: selftests: program the RX
 filter synchronously
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-stmmac-rxc-clock-fix-p0-v3-2-1abd8c0394ad@oss.qualcomm.com>
References: <20261215-stmmac-rxc-clock-fix-p0-v3-0-1abd8c0394ad@oss.qualcomm.com>
In-Reply-To: <20261215-stmmac-rxc-clock-fix-p0-v3-0-1abd8c0394ad@oss.qualcomm.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Chen-Yu Tsai <wens@kernel.org>,
        Jernej Skrabec <jernej.skrabec@gmail.com>,
        Samuel Holland <samuel@sholland.org>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Russell King <linux@armlinux.org.uk>
Cc: netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-sunxi@lists.linux.dev,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Authority-Analysis: v=2.4 cv=c4Y+0h9l c=1 sm=1 tr=0 ts=6b211a7c cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=S00WxFU/ru2S6GfaO9xsmw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=RlGpcuvizu8YOXPi07cA:9 a=QEXdDO2ut3YA:10
 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-ORIG-GUID: 7TE6xHmQMljOjsvnpC9n9IhvvkzwEAs_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MiBTYWx0ZWRfX+4TnRGp5WY6Y
 HOG5+xRSykQDnphC+xufBhqdI2YPdR1mrjZLMkfn5v/pRznVqRqaHcF3yKetofJFh5B2tdSrDuJ
 oo2SF0PcnYjanwnHQL4GN9MHy7h2cx1BeZbzmhANDrci2aNkX/CJngvTfOKgnvop6Ctw3/cm3RY
 PlaYX1ZgOTbRZLDZEjq/8WWhnmaYNbJWhMnaQrexE+bpThSBY8fyS/G/uvVFqxSPWwkCdX4inY7
 jHs8J0QuwKJAr38ir/8TlZo7zym1qCXsLSw4a8o2iUScQ87ee1fWRJvktoBh0qdv9ATNaKp12SW
 JpZCdOS+T7K7Fg+icfaXH7ztgOTxLjldzhFHNSA1rgQTe2rYFMCs/sxCdGfGe417TJTyvcgJ1/n
 le8seZWTMPo5++KXDJM2wO9qqBLvTqpfUnxwoWbqpOfle5QycDbKQFYFp5ET2XA8sK0t1RQw0uO
 H+TKydMUlwHvyZ9Sxww==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MiBTYWx0ZWRfX+Chxf4+xpYk9
 TIrUygcKwE3xDofXjzGSJq0/Qn3RLNudAOhrNGQ2ZXCR/QrTm/V/PJzKaT9DCRNDKdzBak6Q5I3
 qBsFd7uvKUkrZuz1ME+fmOM+nToJVKc=
X-Proofpoint-GUID: 7TE6xHmQMljOjsvnpC9n9IhvvkzwEAs_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0 priorityscore=1501
 adultscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150042
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_024621_093384_F92A3239 
X-CRM114-Status: GOOD (  18.13  )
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
X-Spam-Status: No, score=-20.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

After the switch to ndo_set_rx_mode_async(), the rx-mode update triggered
by dev_{uc,mc}_{add,del}() is deferred to the netdev work, which runs
under RTNL. The selftests run with RTNL held (ethtool -t), so the
deferred update cannot run before the loopback checks: the MAC filter
tests (hfilt, pfilt, mcfilt and ucfilt) time out, and an address removed
in a test cleanup stays in the hardware filter for the following tests.
The flowctrl test is not affected, since dev_set_promiscuity() already
programs the filter synchronously.

Make stmmac_set_rx_mode() non-static and call it after each address list
change, so the hardware filter is up to date before the loopback checks
and before the next test runs. RTNL is already held by the ethtool core,
as stmmac_set_rx_mode() requires. The rx-mode update queued by the core
still runs once RTNL is released and reprograms the same filter, which
is harmless.

Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
---
 drivers/net/ethernet/stmicro/stmmac/stmmac.h           | 1 +
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c      | 2 +-
 drivers/net/ethernet/stmicro/stmmac/stmmac_selftests.c | 8 ++++++++
 3 files changed, 10 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac.h b/drivers/net/ethernet/stmicro/stmmac/stmmac.h
index db5d144adbc9..d682c5dc3d83 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac.h
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac.h
@@ -425,6 +425,7 @@ int stmmac_get_phy_intf_sel(phy_interface_t interface);
 int stmmac_resume(struct device *dev);
 int stmmac_suspend(struct device *dev);
 void stmmac_dvr_remove(struct device *dev);
+void stmmac_set_rx_mode(struct net_device *dev);
 int stmmac_dvr_probe(struct device *device,
 		     struct plat_stmmacenet_data *plat_dat,
 		     struct stmmac_resources *res);
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index 10ad63211c1e..38d34d6d47d8 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -6341,7 +6341,7 @@ static int stmmac_set_rx_mode_async(struct net_device *dev,
 	return 0;
 }
 
-static void stmmac_set_rx_mode(struct net_device *dev)
+void stmmac_set_rx_mode(struct net_device *dev)
 {
 	struct stmmac_priv *priv = netdev_priv(dev);
 
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_selftests.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_selftests.c
index df696e2c1528..4e07752ea9e2 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_selftests.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_selftests.c
@@ -621,6 +621,7 @@ static int stmmac_test_hfilt(struct stmmac_priv *priv)
 	if (ret)
 		return ret;
 
+	stmmac_set_rx_mode(priv->dev);
 	attr.dst = gd_addr;
 
 	/* Shall receive packet */
@@ -636,6 +637,7 @@ static int stmmac_test_hfilt(struct stmmac_priv *priv)
 
 cleanup:
 	dev_mc_del(priv->dev, gd_addr);
+	stmmac_set_rx_mode(priv->dev);
 	return ret;
 }
 
@@ -665,6 +667,7 @@ static int stmmac_test_pfilt(struct stmmac_priv *priv)
 	if (ret)
 		return ret;
 
+	stmmac_set_rx_mode(priv->dev);
 	attr.dst = gd_addr;
 
 	/* Shall receive packet */
@@ -680,6 +683,7 @@ static int stmmac_test_pfilt(struct stmmac_priv *priv)
 
 cleanup:
 	dev_uc_del(priv->dev, gd_addr);
+	stmmac_set_rx_mode(priv->dev);
 	return ret;
 }
 
@@ -711,6 +715,7 @@ static int stmmac_test_mcfilt(struct stmmac_priv *priv)
 	if (ret)
 		return ret;
 
+	stmmac_set_rx_mode(priv->dev);
 	attr.dst = uc_addr;
 
 	/* Shall receive packet */
@@ -726,6 +731,7 @@ static int stmmac_test_mcfilt(struct stmmac_priv *priv)
 
 cleanup:
 	dev_uc_del(priv->dev, uc_addr);
+	stmmac_set_rx_mode(priv->dev);
 	return ret;
 }
 
@@ -757,6 +763,7 @@ static int stmmac_test_ucfilt(struct stmmac_priv *priv)
 	if (ret)
 		return ret;
 
+	stmmac_set_rx_mode(priv->dev);
 	attr.dst = mc_addr;
 
 	/* Shall receive packet */
@@ -772,6 +779,7 @@ static int stmmac_test_ucfilt(struct stmmac_priv *priv)
 
 cleanup:
 	dev_mc_del(priv->dev, mc_addr);
+	stmmac_set_rx_mode(priv->dev);
 	return ret;
 }
 

-- 
2.56.1


