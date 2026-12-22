Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13BFF606A33B
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 17:22:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xeU3pVWO;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AAA3F654;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LmpqHKH2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ClPQe/yLwwjae7d/hgV3Gz1AQ+9neyTFRg/1CUc7t+Y=; b=xeU3pVWOrpZuys
	t/MJazO8rhGRJh+QJRcVgtrM7EELbe0+2OWt8AFKuqIJxVxu9VKVYUArr70Kf6/jNJYbKAitgOczx
	H+nqrH/r4WBEXBS8B9jPcZMrHQPAXpXkAHOero9KCbjQOUSP26JVMcJg7Bzd4OE9/SKAO7rGxwtht
	4q8A35Zka23JGsr3PK4Oa+S/URnb6hp/nKqpw93VV93qM9EV1f14LthaVo83I4Bd1R0m2kch2q6d3
	c6KywXSkLqRXvsfT8lhHgbIFFXbTFjvaw/8HsoY8Erovu28st028NSAoD5BwlCFHdekYfms7DL00h
	5LsPXAOzILwKy+aswEuQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg3ZR-0000000BDam-3Ibr;
	Tue, 22 Dec 2026 17:22:41 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg3ZG-0000000BDRt-3Ubl
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 17:22:35 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMH4a8t833724
	for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 17:22:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ClPQe/yLwwjae7d/hgV3Gz1AQ+9neyTFRg/1CUc7t+Y=; b=AAA3F654A47oUp7t
	vG0lWqPTKt4Wr1jFotcUs2M9ix2/t445rGJNj2u//TSjiQCRTqLGV4PG09I3+Du3
	n45+KZxOKfAgSyZAhNZ6TME4s9UE0nNenYtrnAhONvghBp7eBwlHhiPBgJycbd72
	KWW8yGtXYkTecMtrh7el08D3QphoVoJJmx/bgHnJ2YBVq5wVqCI1qO680nZfGPWm
	xlCBPe3vKGXXkAdn98rNuyo+mIZa+m4s/J+DE9j1L1T/yf+VRnY8bindXIaUV4cw
	1XIMEh4uGYor+o5XwQGH7RR1I1zobnwhZFm8tG9BscgDS87WqaqfJvQ2cFeM9RL4
	1FexdQ==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqm1tj8m8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 17:22:30 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f59742e5d1so9976605ad.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 09:22:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797960149; x=1798564949; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ClPQe/yLwwjae7d/hgV3Gz1AQ+9neyTFRg/1CUc7t+Y=;
        b=LmpqHKH2SbLLMAcwu2ANfc76uDcnmUgXLk5fyPKCRORBx3pTP6gf5ZVsQGnL54mc8c
         6THwJQ6ukaD3jbK6TObhTQ6Aq3fzigzT0biFvLCdSHoRayIDqoC2lE5FVpBh+LBm/Pi8
         HJSYka68xYnXnp2AP/jyG34kTM62Cc8CMPUTkr4Z6N9JTcHgew/Al11p9j7XXnlvLzgV
         ZO0Q2ELpnnOOulqWFssnADl/iGZupUx3ajZmLna+BVZGWj/I2KWL//AmfZ1BLz82rt/E
         Ni7IFqKt7Wq+f8wrB+/bwU5+ZWxhOFLejMzdeqZBq56+jb+H5Wumsf6aJ/qtjsIKsJom
         h5qQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797960149; x=1798564949;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ClPQe/yLwwjae7d/hgV3Gz1AQ+9neyTFRg/1CUc7t+Y=;
        b=svpt3ED3/AF4Ccvw5yGw8TDXaIomNsYROtIlxcG0hEcZDmQTGfMc9eQrDAzHEvCanv
         71JUcFUAx/AO5J0NwZLWgTz7p017KFd0nRT6ip2USy7o7dHBdwvpdEAZrMY9VxXDAnpL
         E6gu9gGY+x81omMGGC/cwejAEOSmPOKaXIa3FTKXbLXbc08vg4+m1XIbn+4uZppyo506
         9HQUVV1kkx28RcN+pMR/XrQcxqT9B8buvNGQ12+g6PRFulixGZkAs7xNVCPSQRPuaXxT
         9PfZbWcWgB4QDZ89gL+80Qch3WyIhEM2YDjMqEJjnmYu8GQYcwJjLfajSH63VcQH8j9D
         DaaQ==
X-Forwarded-Encrypted: i=1; AL+hErGlt25MdAY76ms0EEpZQzMQfK7ZoBezHWGpDTrQ+dadUvaMdiyY9rwb+t2Joqga83d7iz9qyaNBzgoihx2s+GO5@lists.infradead.org
X-Gm-Message-State: AB4q+uGbCBtlngg1XxIhXyi3Mwlfp3JGzOj+i7FZ1mAjVDUetnc7XLme
	7GHHtdhDx+fE/dbRkclsGuN7uJBUuJlV+D7yqks7g1q9PCU9Hljh5z+uFEe9t36TY4Ac5OZuTj3
	j62uTVKiLww6sP8UGWVCG2WRXNdM42D7cul7At/HbQul09hehYRwuDbj38URKYWKhW8/kRPDV4C
	Ubbg==
X-Gm-Gg: AZFdTZdGecWuzZq7CEmhG49fbJNflrbPis9PiYrSyrbPjY/LrtFwufQjlM7lMODle2h
	9HWDKMNwhxMDwEotmm/osa2W5dw1gauxxu/fhxRi/+JOaBExjTgNSeYVxWFOB1BWd7H4WVAn01p
	uQE9boa99iQHWqoLqwD5jX8GOozqJVjHPJD0PdOKGz/hSEYms9I/tdCRF9QeIDnHCpQd4/sj8Pc
	UdAAIejWZ8wRyHHsqfRlW1zPEJGJ1HN0jXKfVos1i5ZB5/sUFUb4/qXjpXMpHekmfHbVDRnU/bl
	IpMoy/2H15l9shjpfVsjLvPMjSrOdf+k/HGDzx6Xl+r/m6Aw0qN3r7PuDwYNtiMqtL9BCiHorE/
	p1sAN2vCI3xqZA1nhPP8KjY5haaMl4TODoT0eFpDSCSrLj9cOJFo/3VRtuuetc1XqkME1uXaXnW
	KPwZQsGseKxtVomw==
X-Received: by 2002:a17:90b:4c92:b0:3bb:ad97:4c25 with SMTP id 98e67ed59e1d1-3bbbbbd0e86mr2469416a91.67.1797960149186;
        Tue, 22 Dec 2026 09:22:29 -0800 (PST)
X-Received: by 2002:a17:90b:4c92:b0:3bb:ad97:4c25 with SMTP id 98e67ed59e1d1-3bbbbbd0e86mr2469385a91.67.1797960148586;
        Tue, 22 Dec 2026 09:22:28 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6afbecfesm14187433a91.17.2026.12.22.09.22.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 09:22:28 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 22:49:57 +0530
Subject: [PATCH RFC net-next v2 11/11] net: stmmac: qcom-ethqos: Add
 Qualcomm Nord support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-qcom_xpcs_nord_emac-v2-11-8c0578d96f8a@oss.qualcomm.com>
References: <20261222-qcom_xpcs_nord_emac-v2-0-8c0578d96f8a@oss.qualcomm.com>
In-Reply-To: <20261222-qcom_xpcs_nord_emac-v2-0-8c0578d96f8a@oss.qualcomm.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Serge Semin <fancer.lancer@gmail.com>, Andrew Lunn <andrew@lunn.ch>,
        Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        Richard Cochran <richardcochran@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Giuseppe Cavallaro <peppe.cavallaro@st.com>,
        Jose Abreu <joabreu@synopsys.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
        Eric Dumazet <edumazet@kernel.org>, Heiko Stuebner <heiko@sntech.de>,
        Eric Dumazet <edumazet@kernel.org>
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Zhangfei Gao <zhangfei.gao@oss.qualcomm.com>,
        Jitendra Vegiraju <jitendra.vegiraju@broadcom.com>,
        linux-rockchip@lists.infradead.org,
        bcm-kernel-feedback-list@broadcom.com,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797960026; l=12979;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=BN+2nwhCr/I6GGXB09+ky1ip2lPzNKgEwWlUrk5pHZk=;
 b=/gYomwim/mRacSDR1CsAnVZbtRmblYE8Ecjzq6DfaaJaCpdc+578Ibaq1WlMW8rcaib5K7o87
 MjyMfdEGpZBAqX6VJOqSXTSfLX16aV3+qILC/GRlOUPHxzZ76Fic95a
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA1MyBTYWx0ZWRfX89ar0BV3tBw0
 tGroIwK2UN7RxkNCWE/kgMrU6VLMTX25VhTI4zx5aHLvUnFishjkZ1UGH8IIGwUrt0XYz7tywIq
 fTQMqCb1U5mSZHnV8WvEc8ZgXQOyf+Y=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA1MyBTYWx0ZWRfXxRl+XpHj6g2+
 hDjxgz0c0TtOMUoANvkhhv0kQGKFgJ6RiqQTHa5uS+jGUmzxNAWpNDj/JGJ5fobisgNqTFb6/fl
 rwsiuN69+o/dKwReBc8PBWqfDEcx6kteO9i13IWTujmJlbUXsDzG4+rnbX7zHQG9304qzyWzCHD
 sihaHfMp/kamyHoLcms1+rb9M9LkmJ3EOwOkXb12BYVwyHsshRaSK4drUgGiAxURvW80b57q5/5
 y73pkXXH9W8BBHbYTfX4YTJw+6V1SoHyK7IR4JVYLAVO/Rn6fGvewI4dN0VK/Bzo2nTWUv7/ZzQ
 ny6ncD3nwY4CusqcwELtsTdwholQNXD5c9p2QjSR1oCZcCgsKqaFIR4KWDDdlsf5WsfheMuVKVX
 EQlUtMF0cPQ2pxim0TkByH/5ej1O7ZBJpwa3fniJFX7VzSwCTN+CUJiKDZS8pjrjjWld4wYfjML
 cCfxQtx5QskPwjcdZIQ==
X-Authority-Analysis: v=2.4 cv=FpuQbGrq c=1 sm=1 tr=0 ts=6b2ab1d6 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=W1Kl1fOvpwHinUpCIZkA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-GUID: oeSgRnr0GyBd0j9SUKR3hyg_YhtYYMMn
X-Proofpoint-ORIG-GUID: oeSgRnr0GyBd0j9SUKR3hyg_YhtYYMMn
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_05,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 bulkscore=0 adultscore=0 malwarescore=0
 spamscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220053
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_092230_936751_6C0A919F 
X-CRM114-Status: GOOD (  20.95  )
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNWANTED_LANGUAGE_BODY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Qualcomm Nord provides two ETHQOS controllers based on the Synopsys
DesignWare 25GMAC IP.

The Nord integration uses platform-specific MTL queue, DMA channel and
timestamp register addresses. Add the Nord platform data, describe its
register layout and configure the wrapper for the negotiated USXGMII
speed.

Add the platform-specific loopback control needed while the MAC is being
initialized, and configure the Ethernet SerDes for USXGMII.

Disable EEE since it results in an unstable datapath with the AQR113C
PHY on the Nord RRD platform.

Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
 .../ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c    | 182 ++++++++++++++++++++-
 1 file changed, 177 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
index 8ae1fe3beffd..11fe754de03b 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
@@ -24,8 +24,14 @@
 #define RGMII_IO_MACRO_CONFIG2		0x1C
 #define RGMII_IO_MACRO_DEBUG1		0x20
 #define EMAC_SYSTEM_LOW_POWER_DEBUG	0x28
+#define RGMII_IO_MACRO_SCRATCH_2	0x44
 #define EMAC_WRAPPER_SGMII_PHY_CNTRL1	0xf4
 
+#define RGMII_IO_MACRO_BYPASS			0x16C
+#define EMAC_WRAPPER_SGMII_PHY_CNTRL0		0x170
+#define EMAC_WRAPPER_SGMII_PHY_CNTRL1_V4	0x174
+#define EMAC_WRAPPER_USXGMII_MUX_SEL		0x1D0
+
 /* RGMII_IO_MACRO_CONFIG fields */
 #define RGMII_CONFIG_FUNC_CLK_EN		BIT(30)
 #define RGMII_CONFIG_POS_NEG_DATA_SEL		BIT(23)
@@ -33,6 +39,7 @@
 #define RGMII_CONFIG_GPIO_CFG_TX_INT		GENMASK(19, 17)
 #define RGMII_CONFIG_MAX_SPD_PRG_9		GENMASK(16, 8)
 #define RGMII_CONFIG_MAX_SPD_PRG_2		GENMASK(7, 6)
+#define RGMII_CONFIG_MAX_SPD_PRG_2_V4		GENMASK(9, 6)
 #define RGMII_CONFIG_INTF_SEL			GENMASK(5, 4)
 #define RGMII_CONFIG_BYPASS_TX_ID_EN		BIT(3)
 #define RGMII_CONFIG_LOOPBACK_EN		BIT(2)
@@ -78,6 +85,27 @@
 #define RGMII_CONFIG2_RX_PROG_SWAP		BIT(7)
 #define RGMII_CONFIG2_DATA_DIVIDE_CLK_SEL	BIT(6)
 #define RGMII_CONFIG2_TX_CLK_PHASE_SHIFT_EN	BIT(5)
+#define RGMII_CONFIG2_MODE_EN_VIA_GMII		BIT(21)
+#define RGMII_CONFIG2_MAX_SPD_PRG_3		GENMASK(20, 17)
+
+/* RGMII_IO_MACRO_SCRATCH_2 fields */
+#define RGMII_SCRATCH2_MAX_SPD_PRG_4		GENMASK(5, 2)
+#define RGMII_SCRATCH2_MAX_SPD_PRG_5		GENMASK(9, 6)
+#define RGMII_SCRATCH2_MAX_SPD_PRG_6		GENMASK(13, 10)
+
+/* EMAC_WRAPPER_SGMII_PHY_CNTRL0 fields */
+#define SGMII_PHY_CNTRL0_2P5G_1G_CLK_SEL	GENMASK(6, 5)
+
+/* EMAC_WRAPPER_SGMII_PHY_CNTRL1_V4 fields */
+#define SGMII_PHY_CNTRL1_USXGMII_GMII_MASTER_CLK_MUX_SEL	BIT(4)
+#define SGMII_PHY_CNTRL1_RGMII_SGMII_CLK_MUX_SEL		BIT(0)
+
+/* RGMII_IO_MACRO_BYPASS fields */
+#define RGMII_BYPASS_EN				BIT(0)
+
+/* EMAC_WRAPPER_USXGMII_MUX_SEL fields */
+#define USXGMII_CLK_BLK_GMII_CLK_BLK_SEL	BIT(1)
+#define USXGMII_CLK_BLK_CLK_EN			BIT(0)
 
 /* EMAC_WRAPPER_SGMII_PHY_CNTRL1 bits */
 #define SGMII_PHY_CNTRL1_SGMII_TX_TO_RX_LOOPBACK_EN	BIT(3)
@@ -97,14 +125,19 @@ struct ethqos_emac_driver_data {
 	bool rgmii_config_loopback_en;
 	bool has_emac_ge_3;
 	u8 dma_addr_width;
+	u32 flags;
 	const char *link_clk_name;
-	struct dwmac4_addrs dwmac4_addrs;
+	union {
+		struct dwmac4_addrs dwmac4_addrs;
+		struct dwxgmac_addrs dwxgmac_addrs;
+	};
 	void (*set_sgmii_loopback)(struct qcom_ethqos *ethqos, bool enable);
 	/* Fixed PTP reference clock rate, used on SCMI platforms where
 	 * firmware does not implement the clock protocol allowing linux to
 	 * query it.
 	 */
 	unsigned long ptp_clk_rate;
+	enum dwmac_core_type core_type;
 	int (*setup)(struct qcom_ethqos *ethqos,
 		     struct plat_stmmacenet_data *plat_dat);
 };
@@ -207,6 +240,18 @@ qcom_ethqos_set_sgmii_loopback(struct qcom_ethqos *ethqos, bool enable)
 		      EMAC_WRAPPER_SGMII_PHY_CNTRL1);
 }
 
+static void
+qcom_ethqos_set_sgmii_loopback_nord(struct qcom_ethqos *ethqos, bool enable)
+{
+	if (ethqos->phy_mode != PHY_INTERFACE_MODE_USXGMII)
+		return;
+
+	rgmii_updatel(ethqos,
+		      SGMII_PHY_CNTRL1_SGMII_TX_TO_RX_LOOPBACK_EN,
+		      enable ? SGMII_PHY_CNTRL1_SGMII_TX_TO_RX_LOOPBACK_EN : 0,
+		      EMAC_WRAPPER_SGMII_PHY_CNTRL1_V4);
+}
+
 static void ethqos_set_func_clk_en(struct qcom_ethqos *ethqos)
 {
 	rgmii_setmask(ethqos, RGMII_CONFIG_FUNC_CLK_EN, RGMII_IO_MACRO_CONFIG);
@@ -231,6 +276,7 @@ static const struct ethqos_emac_driver_data emac_v2_3_0_data = {
 	.num_rgmii_por = ARRAY_SIZE(emac_v2_3_0_por),
 	.rgmii_config_loopback_en = true,
 	.has_emac_ge_3 = false,
+	.core_type = DWMAC_CORE_GMAC4,
 	.setup = ethqos_hlos_setup,
 };
 
@@ -248,6 +294,7 @@ static const struct ethqos_emac_driver_data emac_v2_1_0_data = {
 	.num_rgmii_por = ARRAY_SIZE(emac_v2_1_0_por),
 	.rgmii_config_loopback_en = false,
 	.has_emac_ge_3 = false,
+	.core_type = DWMAC_CORE_GMAC4,
 	.setup = ethqos_hlos_setup,
 };
 
@@ -265,6 +312,7 @@ static const struct ethqos_emac_driver_data emac_v3_0_0_data = {
 	.num_rgmii_por = ARRAY_SIZE(emac_v3_0_0_por),
 	.rgmii_config_loopback_en = false,
 	.has_emac_ge_3 = true,
+	.core_type = DWMAC_CORE_GMAC4,
 	.dwmac4_addrs = {
 		.dma_chan = 0x00008100,
 		.dma_chan_offset = 0x1000,
@@ -299,6 +347,7 @@ static const struct ethqos_emac_driver_data emac_v4_0_0_data = {
 	.rgmii_config_loopback_en = false,
 	.has_emac_ge_3 = true,
 	.link_clk_name = "phyaux",
+	.core_type = DWMAC_CORE_GMAC4,
 	.set_sgmii_loopback = qcom_ethqos_set_sgmii_loopback,
 	.dma_addr_width = 36,
 	.dwmac4_addrs = {
@@ -323,6 +372,7 @@ static const struct ethqos_emac_driver_data emac_v4_0_0_data = {
 static const struct ethqos_emac_driver_data emac_v4_0_0_scmi_data = {
 	.has_emac_ge_3 = true,
 	.dma_addr_width = 36,
+	.core_type = DWMAC_CORE_GMAC4,
 	.ptp_clk_rate = 230400000,
 	.set_sgmii_loopback = qcom_ethqos_set_sgmii_loopback,
 	.dwmac4_addrs = {
@@ -344,6 +394,32 @@ static const struct ethqos_emac_driver_data emac_v4_0_0_scmi_data = {
 	.setup = ethqos_scmi_setup,
 };
 
+static const struct ethqos_emac_por emac_nord_por[] = {
+	{ .offset = RGMII_IO_MACRO_CONFIG,    .value = 0x00C04D03 },
+	{ .offset = SDCC_HC_REG_DLL_CONFIG,   .value = 0x2004642C },
+	{ .offset = RGMII_IO_MACRO_CONFIG2,   .value = 0x00222060 },
+	{ .offset = RGMII_IO_MACRO_SCRATCH_2, .value = 0x4c },
+};
+
+static const struct ethqos_emac_driver_data emac_nord_data = {
+	.rgmii_por = emac_nord_por,
+	.num_rgmii_por = ARRAY_SIZE(emac_nord_por),
+	.dma_addr_width = 40,
+	.flags = STMMAC_FLAG_EEE_DISABLE,
+	.link_clk_name = "phyaux",
+	.core_type = DWMAC_CORE_XGMAC,
+	.set_sgmii_loopback = qcom_ethqos_set_sgmii_loopback_nord,
+	.setup = ethqos_hlos_setup,
+	.dwxgmac_addrs = {
+		.dma_even_chan_base = 0x00008500,
+		.dma_odd_chan_base  = 0x00008580,
+		.dma_chan_offset    = 0x00001000,
+		.mtl_chan_base      = 0x00008000,
+		.mtl_chan_offset    = 0x00001000,
+		.timestamp_base     = 0x00007000,
+	},
+};
+
 static int ethqos_dll_configure(struct qcom_ethqos *ethqos)
 {
 	struct device *dev = &ethqos->pdev->dev;
@@ -524,6 +600,92 @@ static int ethqos_rgmii_macro_init(struct qcom_ethqos *ethqos, int speed)
 	return 0;
 }
 
+static void
+ethqos_fix_mac_speed_usxgmii(void *bsp_priv, phy_interface_t interface,
+			     int speed, unsigned int mode)
+{
+	struct qcom_ethqos *ethqos = bsp_priv;
+	unsigned int i;
+
+	for (i = 0; i < ethqos->data->num_rgmii_por; i++)
+		rgmii_writel(ethqos, ethqos->data->rgmii_por[i].value,
+			     ethqos->data->rgmii_por[i].offset);
+
+	ethqos_set_func_clk_en(ethqos);
+
+	rgmii_updatel(ethqos, RGMII_BYPASS_EN, RGMII_BYPASS_EN,
+		      RGMII_IO_MACRO_BYPASS);
+	rgmii_updatel(ethqos, RGMII_CONFIG2_MODE_EN_VIA_GMII, 0,
+		      RGMII_IO_MACRO_CONFIG2);
+	rgmii_updatel(ethqos, SGMII_PHY_CNTRL0_2P5G_1G_CLK_SEL,
+		      FIELD_PREP(SGMII_PHY_CNTRL0_2P5G_1G_CLK_SEL, 1),
+		      EMAC_WRAPPER_SGMII_PHY_CNTRL0);
+	rgmii_updatel(ethqos, SGMII_PHY_CNTRL1_RGMII_SGMII_CLK_MUX_SEL, 0,
+		      EMAC_WRAPPER_SGMII_PHY_CNTRL1_V4);
+	rgmii_updatel(ethqos, SGMII_PHY_CNTRL1_USXGMII_GMII_MASTER_CLK_MUX_SEL,
+		      SGMII_PHY_CNTRL1_USXGMII_GMII_MASTER_CLK_MUX_SEL,
+		      EMAC_WRAPPER_SGMII_PHY_CNTRL1_V4);
+
+	rgmii_updatel(ethqos, USXGMII_CLK_BLK_GMII_CLK_BLK_SEL |
+		      USXGMII_CLK_BLK_CLK_EN, 0,
+		      EMAC_WRAPPER_USXGMII_MUX_SEL);
+
+	switch (speed) {
+	case SPEED_10000:
+		rgmii_updatel(ethqos, USXGMII_CLK_BLK_GMII_CLK_BLK_SEL,
+			      USXGMII_CLK_BLK_GMII_CLK_BLK_SEL,
+			      EMAC_WRAPPER_USXGMII_MUX_SEL);
+		break;
+	case SPEED_5000:
+		rgmii_updatel(ethqos, SGMII_PHY_CNTRL0_2P5G_1G_CLK_SEL, 0,
+			      EMAC_WRAPPER_SGMII_PHY_CNTRL0);
+		rgmii_updatel(ethqos, RGMII_CONFIG_MAX_SPD_PRG_2_V4,
+			      FIELD_PREP(RGMII_CONFIG_MAX_SPD_PRG_2_V4, 3),
+			      RGMII_IO_MACRO_CONFIG);
+		rgmii_updatel(ethqos, RGMII_CONFIG2_MAX_SPD_PRG_3,
+			      FIELD_PREP(RGMII_CONFIG2_MAX_SPD_PRG_3, 3),
+			      RGMII_IO_MACRO_CONFIG2);
+		break;
+	case SPEED_2500:
+		rgmii_updatel(ethqos, SGMII_PHY_CNTRL0_2P5G_1G_CLK_SEL, 0,
+			      EMAC_WRAPPER_SGMII_PHY_CNTRL0);
+		rgmii_updatel(ethqos, RGMII_CONFIG_SGMII_CLK_DVDR,
+			      FIELD_PREP(RGMII_CONFIG_SGMII_CLK_DVDR, 3),
+			      RGMII_IO_MACRO_CONFIG);
+		rgmii_updatel(ethqos, RGMII_SCRATCH2_MAX_SPD_PRG_4,
+			      FIELD_PREP(RGMII_SCRATCH2_MAX_SPD_PRG_4, 3),
+			      RGMII_IO_MACRO_SCRATCH_2);
+		rgmii_updatel(ethqos, RGMII_SCRATCH2_MAX_SPD_PRG_5, 0,
+			      RGMII_IO_MACRO_SCRATCH_2);
+		break;
+	case SPEED_1000:
+	case SPEED_100:
+		rgmii_setmask(ethqos, RGMII_CONFIG2_RGMII_CLK_SEL_CFG,
+			      RGMII_IO_MACRO_CONFIG2);
+		if (speed == SPEED_100) {
+			rgmii_updatel(ethqos, RGMII_CONFIG_MAX_SPD_PRG_2_V4,
+				      FIELD_PREP(RGMII_CONFIG_MAX_SPD_PRG_2_V4,
+						 8),
+				      RGMII_IO_MACRO_CONFIG);
+			rgmii_updatel(ethqos, RGMII_CONFIG2_MAX_SPD_PRG_3,
+				      FIELD_PREP(RGMII_CONFIG2_MAX_SPD_PRG_3, 8),
+				      RGMII_IO_MACRO_CONFIG2);
+			rgmii_updatel(ethqos, RGMII_SCRATCH2_MAX_SPD_PRG_6,
+				      FIELD_PREP(RGMII_SCRATCH2_MAX_SPD_PRG_6, 1),
+				      RGMII_IO_MACRO_SCRATCH_2);
+		}
+		break;
+	case SPEED_10:
+		rgmii_setmask(ethqos, RGMII_CONFIG2_RGMII_CLK_SEL_CFG,
+			      RGMII_IO_MACRO_CONFIG2);
+		break;
+	default:
+		dev_err(&ethqos->pdev->dev,
+			"unsupported USXGMII speed %d\n", speed);
+		break;
+	}
+}
+
 static void ethqos_fix_mac_speed_rgmii(void *bsp_priv,
 				       phy_interface_t interface, int speed,
 				       unsigned int mode)
@@ -643,7 +805,8 @@ static int qcom_ethqos_serdes_powerup(struct net_device *ndev, void *priv)
 		return ret;
 
 	if (ethqos->phy_mode == PHY_INTERFACE_MODE_SGMII ||
-	    ethqos->phy_mode == PHY_INTERFACE_MODE_2500BASEX) {
+	    ethqos->phy_mode == PHY_INTERFACE_MODE_2500BASEX ||
+	    ethqos->phy_mode == PHY_INTERFACE_MODE_USXGMII) {
 		ret = phy_set_mode_ext(ethqos->serdes_phy, PHY_MODE_ETHERNET,
 				       ethqos->phy_mode);
 		if (ret)
@@ -686,7 +849,8 @@ static int ethqos_mac_finish_serdes(struct net_device *ndev, void *priv,
 	ethqos->phy_mode = interface;
 
 	if (interface == PHY_INTERFACE_MODE_SGMII ||
-	    interface == PHY_INTERFACE_MODE_2500BASEX)
+	    interface == PHY_INTERFACE_MODE_2500BASEX ||
+	    interface == PHY_INTERFACE_MODE_USXGMII)
 		ret = phy_set_mode_ext(ethqos->serdes_phy, PHY_MODE_ETHERNET,
 				       interface);
 
@@ -947,6 +1111,10 @@ static int qcom_ethqos_probe(struct platform_device *pdev)
 	case PHY_INTERFACE_MODE_SGMII:
 		plat_dat->mac_finish = ethqos_mac_finish_serdes;
 		break;
+	case PHY_INTERFACE_MODE_USXGMII:
+		plat_dat->fix_mac_speed = ethqos_fix_mac_speed_usxgmii;
+		plat_dat->mac_finish = ethqos_mac_finish_serdes;
+		break;
 	default:
 		dev_err(dev, "Unsupported phy mode %s\n",
 			phy_modes(ethqos->phy_mode));
@@ -977,8 +1145,11 @@ static int qcom_ethqos_probe(struct platform_device *pdev)
 	plat_dat->clk_csr = STMMAC_CSR_60_100M;
 	plat_dat->bsp_priv = ethqos;
 	plat_dat->ptp_clk_freq_config = ethqos_ptp_clk_freq_config;
-	plat_dat->core_type = DWMAC_CORE_GMAC4;
-	if (data->has_emac_ge_3)
+	plat_dat->core_type = data->core_type;
+	plat_dat->flags |= data->flags;
+	if (data->core_type == DWMAC_CORE_XGMAC)
+		plat_dat->dwxgmac_addrs = &data->dwxgmac_addrs;
+	else if (data->has_emac_ge_3)
 		plat_dat->dwmac4_addrs = &data->dwmac4_addrs;
 	plat_dat->pmt = true;
 	if (of_property_read_bool(np, "snps,tso"))
@@ -1007,6 +1178,7 @@ static int qcom_ethqos_probe(struct platform_device *pdev)
 }
 
 static const struct of_device_id qcom_ethqos_match[] = {
+	{ .compatible = "qcom,nord-ethqos", .data = &emac_nord_data },
 	{ .compatible = "qcom,qcs404-ethqos", .data = &emac_v2_3_0_data},
 	{ .compatible = "qcom,sa8255p-ethqos", .data = &emac_v4_0_0_scmi_data},
 	{ .compatible = "qcom,sa8775p-ethqos", .data = &emac_v4_0_0_data},

-- 
2.34.1


