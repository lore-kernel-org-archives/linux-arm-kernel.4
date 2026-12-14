Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 542B5606A327
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 14:54:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YBxVfKi7;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PqoO6+Cg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VyoFztjp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=A2oPmBNyAaj1ZBuyzISlb3O28+1rKa22ugq2zQ1fa0o=; b=YBxVfKi7Ke5KQ9
	aAXMEQJWCoHnBeOyiFBbDZK1+jYPV+HxHzPf8LjE05DPq07e9xN6otCrpPnvDTnUliHZ9vdXBUfZo
	OrLIqOTnq5/zsGXYGoUTCmCVMm3KBCQFLyf3KAYQTem7wDxXL0NCnQhXx+mRU1og0fTS05NLuVz5X
	N2YC++V+Ios5utQlhqABia0kQKpgNyllvP9GLIPV3mV6FbUzIX6uqSJueLEFcASg4BDpto7dpooLc
	okzUI4XvW/CbIqH/3cTArHx1BRwcg73vwsA6qNx30vlBI/yJbzWOq+J3hIDcceyDIoPffLHZW0F6p
	rWH+ggAQYKbMqS54OYVA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7RT-00000007unv-0rBJ;
	Mon, 14 Dec 2026 14:54:19 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7RP-00000007ulI-38Ef
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 14:54:17 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDkGHL063446
	for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 14:54:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	A2oPmBNyAaj1ZBuyzISlb3O28+1rKa22ugq2zQ1fa0o=; b=PqoO6+CgdHp6uYXC
	HT+8p8OhnxRLL/Qwm6hjDBLXMqa/OtGZAqtBR9k88TJOBmNW0Te3WFVvtynSNPOD
	gRPyDHziUd7cGUU3xba+YB1eNdwSxTT/bK+gqv1aHG983ZldhqATwDgDKpjwfbF+
	vhtim5BcNrbMX0hgSFtKTd4Vn5WXlKlYTpm0P4b2g7XjPlUWfpBceAdW1+GcE+Mf
	DRAnjbQPg4aZchRnH9AkqdxOW/GuJLMYwnRio/7V2PEnkScn7HbZYRho6G6CoPkG
	9vt6tUy09SoUnolyTCvpLy5NVAzNXaRhWz5iXmR0qLGbZz1yKtYusvTL0TKKZXEX
	Jbgp2g==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjegcgyc8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 14:54:15 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f4fa9a6f47so1337515ad.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 06:54:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797260054; x=1797864854; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A2oPmBNyAaj1ZBuyzISlb3O28+1rKa22ugq2zQ1fa0o=;
        b=VyoFztjpU5TDXrD0mrZ7xwmPoouVN7g5kTnQXAtoPlQE1s+dl1SrGzYZ6Vr5ejoWvl
         ktXrtnrz2F0UGCSA0cLPRLuWqmlykiIVWFpNPe+FLyqlSHiMe8ijBW9W+8NP9NjAydJW
         5l2EUVh5jVwA2KIJg8wEVnA5zTW3ldbdMtNMIVcqwdXDqcoIn/EScEhjyNWKxIm7yGUv
         3nNyxUSdzKqX08XOmkVWUSJSgIIdqTaOcU3QNbutp3yPSLYi52biS5DmNpPitPCGx3i1
         jtxT+93wPINqTfiHqcT6M+B9lIWlR37vhkBO7HRUzsJj58S3RlkoFtffCeCg7phIrYU8
         phuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260054; x=1797864854;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A2oPmBNyAaj1ZBuyzISlb3O28+1rKa22ugq2zQ1fa0o=;
        b=PQ2MHovCgJi+tUA+toLnkfQ7b+hDFXUC8QsJ6UA3BvWqAAFwjWKyzPA8HwiMfG6kTb
         BsBUaJB45+ib7s0xaK8Ne0t4x7rgsj0WZpAWiuP5oZ/2k3BeGuBkVM2IeO8bkN2Xl6A7
         K4/tPJkd6IXtI6dleS1K49E9V8/+ZeNKBy8ibP23Fx1FA4A45IZSRoXvEWbbsy7QxoAl
         e+oSYyySua3c182XTkBcGUgy+0KWXzPPtZnel71UE2ECqvQk0rr7cv9/0Hs5khhbgi6h
         wvoviezUC/d5HCNoIxcGE9aL1FZFidKh7RiyebCG3jjqFaBRH6lw7eRNVYYR/zIklfns
         Pfag==
X-Forwarded-Encrypted: i=1; AL+hErHdKcIbdi/zN/6mwNBn3+vQ3c2J8IXmAmGrbkx2S87YHelZ9/sFuM2jc2IIOAWx9AjErV1QxmgPQRWR8WgHU4YO@lists.infradead.org
X-Gm-Message-State: AB4q+uF7xtZJqrJslNtCk/si747cTK0AcbJ1q3P6yoYFe/RFA2uQapnh
	Y8rEsPtt/zvxWoEod0Sbv33BCq3Z0BlUpdMkmk1PKRUSZVjEEtA2uH88JpxQ18kY+EbClGxm/if
	vLfdPQO75Cpo+X1DpLQ2hH/10Xq/8/taZB0QHmFWf0fePFWSDoHV2QrcLuJiKPKfo5B+/kfBPLj
	Cx5A==
X-Gm-Gg: AZFdTZdNn/yLbAogmddSYTPvBOxjNt5m9ZEaaGA/DRHM2EaOpQaZV1pW5vN4SX3lZA/
	Xol1nh4nAsgNolj/AtjnqZ35Lpt4x1jceS1KLi03YUgagG83l1w8nWFm2WDP8j+9a7e/UYRP0Va
	wHyvOIGeAQpQs7hmu1VTKsBx+MTeW1Z0tN0mAl5nHPE1XmNvxBTlCHrMhT3JCDPSo9HgxxvgCMF
	LpM9+XgQ68frD4WlRqWwdmds0mCaaUskpPkJGXVyz12Y2z7UNF4mxB61sltxCsysONebqEE++5u
	cWUyVeL9A6D7bybwhx0d3HbUkpmrp5ZoXHZTsXyGKdUAo2tzApvit3J7NFDvWa9YSceRoynSnpk
	1nKsyJhOl+u0Vpo+jVQTvI3vgJ35FGt/++4O41yI6lj4gLsLbKN9U8W2p9TxTNqwAoAwKYop00b
	VFcMA=
X-Received: by 2002:a17:90a:e7cc:b0:3b4:139d:33ba with SMTP id 98e67ed59e1d1-3b8e03ed35dmr6070359a91.4.1797260054159;
        Mon, 14 Dec 2026 06:54:14 -0800 (PST)
X-Received: by 2002:a17:90a:e7cc:b0:3b4:139d:33ba with SMTP id 98e67ed59e1d1-3b8e03ed35dmr6070303a91.4.1797260053616;
        Mon, 14 Dec 2026 06:54:13 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b57f84bsm320236a91.11.2026.12.14.06.54.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:54:13 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 20:23:13 +0530
Subject: [PATCH net-next v5 06/10] net: stmmac: qcom-ethqos: set initial
 RGMII link clock to lowest speed
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-shikra_ethernet-v5-6-ea0221089a80@oss.qualcomm.com>
References: <20261214-shikra_ethernet-v5-0-ea0221089a80@oss.qualcomm.com>
In-Reply-To: <20261214-shikra_ethernet-v5-0-ea0221089a80@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797259997; l=1578;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=SZhdWkREp+gYqEenWqqnebY/A6g+ulHtjenTMoiKavg=;
 b=VOtmvfSIW3JeA0KRrEfdxB9dABqOL2CqB2Dg/7Y+DD1GMe4hox77N7PHLu6rlrlp9DuDPO6kD
 5/3SSpui19KC0b/QUKImI8s++g9eL5xvL9VT7X1tKpeBc+A0JqtM7/f
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-GUID: uTyfQd41Jd29xGcKGsTSsRrF9sW6w-c9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfX/BqRSStZ8zFh
 fe3SvNWhk+i1EoGM+s46qoopBbaNqsKCHWB9X6saSeaE5DP2nW2PP9exi9HlK15pFNpQtLI8JGC
 xglz2ebV3TCipn5jaKBtwMwDGENrJQeDUpGOOfDFa8OO8fwVmhfnyC4YzDQu5/3KPWUjjAlrtI0
 iHhrVEem4ZRgJN0v2LsrzNHzITDylICXlUuYzcG6sBFKGB4LuTL7mhPw4UfnfZeBMN/uf845hcx
 78Cn6pgS8ghY5zpvXqBqSbHZPSUprJjsJ+CglaBMF/sfFiQWvFy9X+rghHyTfHx2C+/hk1p4pWI
 ijP+FnJBjD3Wu/to3foR3HEyJS6Min2MXAPbEXHcTnqV2GdZ74w9B7kqoo/UREX9ZyIVLLmyIti
 ezcBL/k1K89RONKU+WpMEfGa3NcJj7EPJqksWlcmtj0ilftoqYLeLprqs/Cx9HYvc1B/hi4BWfM
 iaOYOQ4RVf9b+vS0r7g==
X-Authority-Analysis: v=2.4 cv=cssOAF4i c=1 sm=1 tr=0 ts=6b200317 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=P-IC7800AAAA:8 a=EUspDBNiAAAA:8 a=pwD1iIOGdNV7nma60yEA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22 a=d3PnA9EDa4IxuAV0gXij:22
X-Proofpoint-ORIG-GUID: uTyfQd41Jd29xGcKGsTSsRrF9sW6w-c9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfX3xVZhU6pBvdw
 c9IVINRA0Iio1VrgPxMudcb73vErZteKn4Am9CxSJwpw/nX9zqYSFe07odvlc09cJuJVKfajq0z
 whplvt2MDfEHcsEow8e+J3eUEqda2dM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 adultscore=0 clxscore=1015 malwarescore=0
 priorityscore=1501 impostorscore=0 lowpriorityscore=0 bulkscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140059
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_065415_821419_FC45C867 
X-CRM114-Status: GOOD (  17.98  )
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
index d14bfbcabbdf..3c5b0acbb2dd 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
@@ -829,7 +829,7 @@ static int ethqos_hlos_setup(struct qcom_ethqos *ethqos,
 	if (ret)
 		return ret;
 
-	ethqos_set_clk_tx_rate(ethqos, NULL, plat_dat->phy_interface, SPEED_1000);
+	ethqos_set_clk_tx_rate(ethqos, NULL, plat_dat->phy_interface, SPEED_10);
 	qcom_ethqos_set_sgmii_loopback(ethqos, true);
 	ethqos_set_func_clk_en(ethqos);
 

-- 
2.34.1


