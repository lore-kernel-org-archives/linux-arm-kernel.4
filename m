Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE180606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 09:57:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jdMop7NM;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h7Tgdy5Q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VMNDo9lJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=CLAZEBWZf7+BuYfJue2cT9RIIPaspDhDHP0xvQ5AUgg=; b=jdMop7NMJPTghn
	d042ftAKXwZUp7SsBgR843IamIXAiqVv27JOZFWpA5mFebpeEoojuGjLtxS/ncNpbSEWMHfamPju9
	EWEG0mkpWsx+weznAQ2+aTpq7YnTZ3SFJvxlRjGjEapd2ySoxrVhr6AGDSjUJfoOBlRFypgGuXBM5
	2f1GpXMSESawPQm3gEq5WwqTX1zE07bvIXHW+amWq0sGC7pOVaNboSXRS4GydPLfawbwk6ckMl1Q6
	cNZgmI2Fr+03RrBJXScBaD+PvQF8AjM3tg6tawX3by7adiLkd8csbxXTPb/CMqimN7uA7ZUVTCwoL
	ZHqgErywrTV1XXbo9G6A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUiB-00000001umN-23M8;
	Fri, 18 Dec 2026 09:57:15 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUhv-00000001ucn-3Zyy
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 09:57:01 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7PrDs2852069
	for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 09:56:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	CLAZEBWZf7+BuYfJue2cT9RIIPaspDhDHP0xvQ5AUgg=; b=h7Tgdy5QA2t3iC/V
	u6hjV5QcjM+lPflzujBEkyI7vo/UzYt+rQOdUospQ4zQrqX64nHYMuGhvF4N+8vI
	bFJJ3KfzQRX4c2JRMN0IIxMcyCUhNqDNmMg0MSUiTXG+1IefTF2d35+9p7LE9qyW
	CFyfGZWrQ7YwF5vC/ex86Lca2VkAOIs0u/gcxEfuqbF8AAEq7bHCdEm7XNcHjXGX
	N+H/767129OnqqxQff3aWgHWB71mFR6ywoQq10MjsNW9vXzml2yBo5dX5dZD22XQ
	FJLYMFrLiv3LSAWk0BcDAYrbY2VDMPPLH+U/AZOlXVuwUn6OA6O6kz8kYi9Pwtwl
	uC/0XA==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfb8u6e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 09:56:58 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f04053e460so17384075ad.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 01:56:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797587818; x=1798192618; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CLAZEBWZf7+BuYfJue2cT9RIIPaspDhDHP0xvQ5AUgg=;
        b=VMNDo9lJC0qJpKRmmWiTHa3zD6D0Yg31VA4AHFvhQy0yQQ8NojxtPmA+UENHB1Dmit
         uT+d61WTbJwDYpl/7aM0Ajydx7zIOkJsIQm1W+IRRLylxCKkEu5fU+H1wx/9sKZOpzfS
         rE+4xdI9YjaDn/cwfyv774yZZod/bkgCUpze0RrO3T9nIOQdb22NFXnmyxCM//xqgNnF
         I6eppEUaIIEOwycHZvBFMiSqICREvKQXU5YgzCjvepq/Q7Sw5RxnX5UQrOY9WFQD/bS2
         um6/fmDXMVghmRJFUtVQyYs6cctG4Ir9SdiXdZJBxrHzZ2rVIdz/3h7VUBu4YgoLLrib
         ekCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797587818; x=1798192618;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CLAZEBWZf7+BuYfJue2cT9RIIPaspDhDHP0xvQ5AUgg=;
        b=MH2J7ZMj1aUN678Mkx9rgE67CJ2NJV5Zr96nQrOlIuP4uR8g8PKzw1B869QkgViyEC
         AyJ6Jy+7C2sdzAYxySJTiaCFyB+zKmikv7BlAkPRHyn+/RcxPSFk85GoJ4LrzijsPCeN
         Hr/KnRUAYhuUyTccd6JjJGH+nqOhLYBV2y0f/zdoHiH2/7vCKphc0GWT9D0fvRFXcBl0
         2arkU15yhmgz+FT955pjbi2dNQK6S4D6zsavZJZF6PatZ1Cc/dXirJw4yOZq9TPXxMD0
         mOwEggiVx7awZzWwyqm0nEomVv/5+8kZd3yBARPrEO+3MoFMQFeJmCk0L+ksWqbAq4qo
         UPzQ==
X-Forwarded-Encrypted: i=1; AL+hErFf0GD4YErLBAk8nH3KnolZTAZP2YQe6Zcn6tMXB85Gi/2/WvDWUJJzFTU8dk/hJ2VxGu7a6KAT+a6KUgTikc9N@lists.infradead.org
X-Gm-Message-State: AB4q+uEfPv9C2uBeDDapwUHzBUYLVMRPDBMh0D6jXdsOcAM/YsLYWN1Q
	FVn/FMzOTZgtThMOHQuZ723IP1BbjE59oKZJtKC7VTN2KjbjxR5CjHRyELE/oQJ+K1xtKOm2vCw
	NZg1OqBqA+Ape+A3WkAhVEPoZioyq/r2o53/1KEc+zz2+wwpmeQUn5tkHblAOHxykazgafk6v9F
	uagw==
X-Gm-Gg: AZFdTZcM+N/ZJvP2OFP9RkPO+ciGWZU4yY5dgn66nvHoG68s0yofhhgPrz8AzIaDwz+
	eNgxcQuzZVAzHDR1F+444BGPr3PR3rASL7wVoRDBorA8F9j8DMOm5j9lCmfGWZwHEz1yxBnzF5c
	iSacfE8r18dxbI9i2ZhgQEdWO3IGNdIzjVTlmSZPeavVBx2YYnjoH0GXuE5PCY5Cnm0LWsp42Vm
	paBLtMm7Fd6BGQhc/ioMuTE0lrcR7xC3eIfvp8fe8PaRueKJdddxgPLRMwgXdGJQ7n7iHrcR+UQ
	7/KiLwF64K/zr43bhXaXtJXY9gB1CAxfvSNzakwuml6TkidEwyXX7I5InXTg/jNk1LG6dschrlQ
	IhdlRwXq1LHDThyIVDFzkRR34rVQxDoAXiFIztTt5wyHTwZGQrsFvlEmFOk+dC5OYPuiQU/ggF7
	tisu+aye/5xiCd
X-Received: by 2002:a17:902:d4c1:b0:2ed:29a5:7828 with SMTP id d9443c01a7336-2f548b69f85mr48098755ad.11.1797587817879;
        Fri, 18 Dec 2026 01:56:57 -0800 (PST)
X-Received: by 2002:a17:902:d4c1:b0:2ed:29a5:7828 with SMTP id d9443c01a7336-2f548b69f85mr48098445ad.11.1797587817326;
        Fri, 18 Dec 2026 01:56:57 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f52901d98fsm66469815ad.14.2026.12.18.01.56.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:56:56 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 15:25:49 +0530
Subject: [PATCH net-next v6 06/10] net: stmmac: qcom-ethqos: set initial
 RGMII link clock to lowest speed
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-shikra_ethernet-v6-6-c0f7e076b0b3@oss.qualcomm.com>
References: <20261218-shikra_ethernet-v6-0-c0f7e076b0b3@oss.qualcomm.com>
In-Reply-To: <20261218-shikra_ethernet-v6-0-c0f7e076b0b3@oss.qualcomm.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Andrew Davis <afd@ti.com>,
        Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        Richard Cochran <richardcochran@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Giuseppe Cavallaro <peppe.cavallaro@st.com>,
        Jose Abreu <joabreu@synopsys.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797587759; l=1578;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=Q4CC/jsFOoJCCbmovqUWM2FWM3MYuIPA9ncYg2gBbsg=;
 b=BGX+0k9bT1DeswL6050YNOm7G8158+QnXM5W+Rnb4oNj+oYX7qqUJ25pvJWQkO3VChYQmRqd9
 v/sHRCigf4UDbYBu5MPILZEkUZFr3Gc5IX1ue9NHnKb5I/h4XtehoJc
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-GUID: xJIwjTVUbnl4d6wOL4zOOD9k-zcLjZBS
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfXxM9n0lVTYvdo
 pmDQkBQ1jAMQu8DnWrglhJH0WwGq1FH14eL1p7okzh7W6tIdcTvABWIFgAYuQYtNamKMo/O69dG
 dKpmCKRJUA7IAHcUDRfM3hfsPCXuWfw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX1altKouXHkHo
 pdZ9Xx2Ke8a5fnJSfusJjxVZCKjQ2oXC1uI9VBeLlDuO26b2aAvObrgA39U9hgH/bXqvIQO2834
 zdGdykMBf1CzHsme1FQ0GpvNij+6tP2ysmLbl5AvCzcYfWDw+dNNg8s5+V8VUQqKMMY2HhvsGZd
 jNEZ3DYKi7t8Bi3r3r66i5siaurYnmVRNluIU0x4KkCjT+R8abjLFg/cYOw8AYdX0dmInXQT8w0
 7FNxLeRE1yGEV44qMQLrjMYVRkkQ4MbK0ZPNBoJDtz+SAFJAFEyZVZyM9H5Uclq5/Rz/htASqHI
 sVH1bad9O8ys9czkPyFOwlc5XhJzji8z1S9IL+SqRZZx0OiEZ59hOpM+LUwY3WBTVS3yOV/u9M1
 9u0/o70jesQ4wPNKwRdl74p8F9dGaMs4/q27Q3mutLX1JzPK4E+Ff1lmon2ZV1DO1r5SdvfPB3g
 RrQYF3tpAFjuxGCGgAA==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b25036a cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=P-IC7800AAAA:8 a=EUspDBNiAAAA:8 a=pwD1iIOGdNV7nma60yEA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22 a=d3PnA9EDa4IxuAV0gXij:22
X-Proofpoint-ORIG-GUID: xJIwjTVUbnl4d6wOL4zOOD9k-zcLjZBS
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180039
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_015700_033144_53B43F06 
X-CRM114-Status: GOOD (  18.25  )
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On probe the RGMII link clock is initialised at SPEED_1000, which
translates to a 250 MHz source clock even when no PHY link is present,
drawing unnecessary power.

Initialise at SPEED_10 instead; set_clk_tx_rate updates the rate once
a link is established.

The DLL locking is not affected by the current clock rate. This has
been confirmed with actual hardware testing as well as the fact that
the existing code performs the DLL lock first before changing the clock
rate when the link speed changes.

Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
v4: add some details in the commit message to address concerns raised
by Sashiko.
---
 drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
index 3d9117481639..48864b9b06ff 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
@@ -828,7 +828,7 @@ static int ethqos_hlos_setup(struct qcom_ethqos *ethqos,
 	if (ret)
 		return ret;
 
-	ethqos_set_clk_tx_rate(ethqos, NULL, plat_dat->phy_interface, SPEED_1000);
+	ethqos_set_clk_tx_rate(ethqos, NULL, plat_dat->phy_interface, SPEED_10);
 	qcom_ethqos_set_sgmii_loopback(ethqos, true);
 	ethqos_set_func_clk_en(ethqos);
 

-- 
2.34.1


