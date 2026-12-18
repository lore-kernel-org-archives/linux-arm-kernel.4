Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BB8B606A33C
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 09:58:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QU2LeZCD;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=paVOHImi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JkBEbVXy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=xkJvpoP9VczVQmnNsy9t25dw3aHvfqoFQGFBkltcm7w=; b=QU2LeZCDlW+aRQ
	JNs30+cnIaryWOPzJFMgo6NBPulffsipm+TWM/W8pe79DKX7N6FdGvR6elWYNHWB7Js1cz74TaucJ
	581WUcO2qiZG6bEvxJrlKoZAgRSZPXAz+awCfGRqAEuscBWfRq4hqws0y2nIBC+D6iloyuhY6HPsT
	Zbd/4CYyWIw5LRR1mwQk3CjiFAG4q0hycSWGJxlOLoxlnGDb+3bi7TNv3zSWQMtjnyf2/rqF6QhQg
	7qYfMyzRjlumAxPgr8Tf+7arxN0nP1s/Ehs4DbJxhgrQ1dyTOaonw2CxN6NovFV7UhoPgJ734+owe
	2MYt+UiMTGGVx7Lb2b6A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUit-00000001vXB-0nfh;
	Fri, 18 Dec 2026 09:57:59 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUiS-00000001v68-2t50
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 09:57:49 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QfOf3767996
	for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 09:57:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xkJvpoP9VczVQmnNsy9t25dw3aHvfqoFQGFBkltcm7w=; b=paVOHImiLyrpkqVV
	TUA2w4F9/zgNRTwlE+Yu7uq0SPqNNJJarnGbufZQ2ewTL3RzcAY2LjprnHjt1TSb
	MdmLyN9CkvRko9zaYyQlyCTYNEPRMB0psNd5H3Fg+Mfledfvu1ffh3cNu+Iha+Us
	5Eq6YQJy0vkCHeFjxIc0Xq6yyG5MxnAPpV1Ic81wsRhLekRRSqIXJt1iWvTUS/5z
	g66KbqWIpOLFKResVn8eX3IGnU+0Zp4f2mH/y/SMp7EVBoepLkr1bkxv+e6doGua
	d3c42o4xgT9dBzj4NXAVeGcMLRXgTl1BrgRr8s716e23M0eh1XfyxTmMUeaXqX/6
	dP4ong==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmj90v5pm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 09:57:32 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f04580de55so14365815ad.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 01:57:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797587851; x=1798192651; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xkJvpoP9VczVQmnNsy9t25dw3aHvfqoFQGFBkltcm7w=;
        b=JkBEbVXy1+568UB3ZmoKrNDUE3JnjhL43hlsmy4byF9fE3nSdN150iGtbp4SHN+qdC
         hI71k4jdtDrzhH+N9Z24gjHORvvQddZtLn3OO7uT9HoatvCMkIIcD9IGbwXTZvPZLE/1
         dlwpgNHe9tPVNOu6t0oCYKcnZBaoUL9HdkTNFOlab7SXwl77be0SRwPP4xLr6xbSQU7T
         q+UTv86HPYEKxO45mnzKDLO2u6UDkKSDwUZ75h6zoXkkr/jXbuziG5qT0fEsACi0v82Z
         wd6XKIx+LywkbQfqz5k1jTrmBflPcIT6oqj7Ja073QdjWaLMQqcICzx02fyoDQDoo2eH
         mjnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797587851; x=1798192651;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xkJvpoP9VczVQmnNsy9t25dw3aHvfqoFQGFBkltcm7w=;
        b=fF7VvQ5L1TIJQcl+gdubOrgDAjUh0czWs8JsbTJ7N8XCWu3VcwI5hymnX9PAXrx+Q2
         GQ32OuSNNqDSlQhhAqOOQr8oKGHB7DRfM+Y/dmSDlKTfbpRlJjjy8R1AKQXxUcHFE0N3
         pGLqLJ3yiEX2NFxVXDICaHHMbgr7yUPpOk/ZZCCc+VQcgOwwPbMk57VG0ioNMe+CXYOn
         OGqic/4Ei49m8sJcKGljhMETdlFooinjcqThtOYHRe53WjdovFn276aqbcrgrqMUNQtQ
         ZWWAULevRmBg/3a4v4PYgTiiLWZ2PLr+VC90navqGtsUgTJSTWGfiaNRipPkvwCHXcwx
         LMSg==
X-Forwarded-Encrypted: i=1; AL+hErHqQa1PDF/9svEX1LUhnrszg6TycSlGNUoW5I+UOWJWYw/y20hIEhxtwRy7CMAuA5GgeIZmkGL7IwOCTopN8uvN@lists.infradead.org
X-Gm-Message-State: AB4q+uG0GvQHl+BTbTEEX5oiFXcLlxuo74kYDIg8D4CAheds0aotg8yv
	lSWrgsP9hxyKGMVQrlrANdOYrDezFIh7GM036NbAZa1bynNWX6ezDovu3arrFdEfwhpjMGzVvci
	BqQFFTPP/aXLfAfkQ3ZmP+nmEdfIGZcx90JkXQLJpAw55YcqhxKBcisOIpeM0WeW8xL20zPLBoB
	g6pQ==
X-Gm-Gg: AZFdTZeEkpjtFsSE04uoyuEhcaRxxTxUaV0BxRgsgoy0+mxJQtYJVc7UB9umL/qcNXZ
	gb7p++BPyd3b6EOSslRStemEgVhUM7PYq13MBvEJhlepc4vElDHInVev30NJPfx0fzQULO3o5Dd
	ZcYrOdhkHPHMK/4zGLBfoO4wUyNcW/i5I6wZSr5jOtnkkTorhkxHkeMetRs4dQ+ixdLuqkxVKgg
	mQjFA7QH+2I4GBX8Mt6bcfmhUNoBA2Kn9AW1lP+jfCUvgp/hPy+x9VdRk15WI8mZ0zAV2C0whT7
	rlnpOk7wACGs/Nw4t0kzXzMFi1sb7PkWXhs3eHMPcUamFbNpYdFvBFf/F910kwSVvSPvQhtsO6c
	AkqdKmeHwiChFwc2kFZL6t2gLaqit2Vq9z3Fo6bu0CcfNx1kGVy6s6vQZvL3lFx4RCvc+zR/ciV
	U3EuwZQg12ROyu
X-Received: by 2002:a17:902:d988:b0:2ef:ee3d:895a with SMTP id d9443c01a7336-2f548fefc9fmr38555815ad.59.1797587851151;
        Fri, 18 Dec 2026 01:57:31 -0800 (PST)
X-Received: by 2002:a17:902:d988:b0:2ef:ee3d:895a with SMTP id d9443c01a7336-2f548fefc9fmr38555575ad.59.1797587850589;
        Fri, 18 Dec 2026 01:57:30 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f52901d98fsm66469815ad.14.2026.12.18.01.57.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:57:30 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 15:25:53 +0530
Subject: [PATCH net-next v6 10/10] net: stmmac: qcom-ethqos: add QCS615
 EMAC support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-shikra_ethernet-v6-10-c0f7e076b0b3@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797587759; l=2581;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=v/1PihsJc5hcQ5NNN4iqj50G36r7ZJQG1++NE/maVUI=;
 b=IENjx1iG8w0mEfYP2WQpVJmbgawmF5Br9bcTPzpO451hXIi+iC91a5Etar48ghvk3Q67kg0d9
 pYmgv3G6ZkZBIQ4RMGeNB+AGsT5jjXT23WLJGJYLRQsZq0gmwId7SEs
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-ORIG-GUID: Efev4Kw1ho8oMxJdAIYOIlbhUJDeHP84
X-Proofpoint-GUID: Efev4Kw1ho8oMxJdAIYOIlbhUJDeHP84
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX6Fg/e8/1U5ee
 wUnbLm2Z6yS8nYGYFb76SuRV65gYT1VIxbm7Gj1Kq2VcDoHqrHKWCgj8let9L6yHTn6AhEQWtWl
 Imi7pZM6uIAS1XKUsZRWhXtRIdwRpNjS2u3OX/17u7uKL9Up0CpqrHvkCCufnLG6AEvPaWYL4aG
 wF6QOJPDv6jUyZFOfZTErvaIc6kROT0MF54A/Va9kSnKUbRFthFamYHFgxJHM5hoby0xr3FBOCr
 /wWdMdFpGuxfYu62s2lOsM7S6udMtXml0M7thTKc+MjGYeupn8lMOlcXUqFO8iZSzn5dSXnb44F
 JnguTBTRTk7xR6LcqLukO9bfT6R71cWb6qcsfeIFbBE6a5ZY8+sPd9JdmXox8pFo9ZVvz5MY5K0
 nMw17DrPkOrjlCirbqDgGZTDtBbO5O1M3lstSTWMLCzzXWpbRtY5wQFrN8LPaFRSg5VjYX6Zgfy
 +hMhGEh9ZILVezjbGGw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX+7njQFURFlFR
 Mpncmo5WgbUAQDA8xw6HG3vF7ULcAuYV7GQ1/gXeZsTLCD/o2N6HrkP2D0385vaIB2GiBjbDeue
 0Hxo2YS2msFJifzoUCAlGtDT2WfObU0=
X-Authority-Analysis: v=2.4 cv=HpzjiETS c=1 sm=1 tr=0 ts=6b25038c cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=xWMM28fyptsBQFLFCwEA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 malwarescore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180039
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_015733_232963_5A84E23E 
X-CRM114-Status: GOOD (  18.12  )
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

QCS615 (Talos) uses an ETHQOS controller which is extremely similar to
the QCS404 version, but unlike QCS404 its RGMII clock source supports
the 25 MHz and 2.5 MHz rates used at 100M and 10M with PHY-managed
delays.

Add a dedicated qcom,qcs615-ethqos match and descriptor and enable
phy_managed_delays so rgmii-id uses the DLL-bypass configuration. The
descriptor supports RGMII_ID and does not use the QCS404 POR table.
Other RGMII modes produce the shared probe warning; their initialisation
is not implemented by this descriptor.

The bypass sequence has been tested on three QCS615 board designs,
two with a Micrel KSZ9031 PHY and one with a TI DP83867 PHY. The
existing compatible binding and qcom,qcs404-ethqos fallback remain
unchanged.

Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
v5: clarify the dedicated descriptor's RGMII_ID support and POR
omission. Other RGMII modes are covered by the shared probe warning.

v4: this is a new commit which ensures that the phy managed delays only
affect actually tested hardware (Shikra and QCS615).
---
 drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
index 73ae0797ada6..144dfadb5afa 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
@@ -249,6 +249,13 @@ static const struct ethqos_emac_driver_data emac_v2_3_0_data = {
 	.setup = ethqos_hlos_setup,
 };
 
+static const struct ethqos_emac_driver_data qcs615_data = {
+	.rgmii_config_loopback_en = true,
+	.phy_managed_delays = true,
+	.has_emac_ge_3 = false,
+	.setup = ethqos_hlos_setup,
+};
+
 static const struct ethqos_emac_por emac_v2_1_0_por[] = {
 	{ .offset = RGMII_IO_MACRO_CONFIG,	.value = 0x40C01343 },
 	{ .offset = SDCC_HC_REG_DLL_CONFIG,	.value = 0x2004642C },
@@ -1117,6 +1124,7 @@ static int qcom_ethqos_probe(struct platform_device *pdev)
 
 static const struct of_device_id qcom_ethqos_match[] = {
 	{ .compatible = "qcom,qcs404-ethqos", .data = &emac_v2_3_0_data},
+	{ .compatible = "qcom,qcs615-ethqos", .data = &qcs615_data},
 	{ .compatible = "qcom,sa8255p-ethqos", .data = &emac_v4_0_0_scmi_data},
 	{ .compatible = "qcom,sa8775p-ethqos", .data = &emac_v4_0_0_data},
 	{ .compatible = "qcom,sc8280xp-ethqos", .data = &emac_v3_0_0_data},

-- 
2.34.1


