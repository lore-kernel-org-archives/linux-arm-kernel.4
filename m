Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DD0A606A333
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 17:21:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eYvUUDMj;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eRFVbsuh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hDTkKAOp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=MgaICTvYm57fGLAzYpc1xq4e7mJHwVm5FSXF4QTrnGA=; b=eYvUUDMjvzBayK
	Tr1w5wcX9jnvzhkzzL2BonNN03WL8TRF93TIf2ThGS99tpK1Dl9g9ELm2rExTnpKdSOidLYB8m7aL
	pMMCgHr65YJUyxxPyaBJF5S0W7L/Ziz8YmoEeDJQBTaZRaKmqoxZFiEpj9z0sJRI8ZWd3vm7YNdW2
	Pjw8VEhmR2wKYN6kU1lwdmtxBflCDBzSxvKBfluQN1uMsjHFKhPO8D46cAN5mv0COhHIRhvF+P99I
	aKDjH9/JJR04IWMb4hKgWjtIdWR4ooTVblhzKpgk19NHIERgS7AJIEbhS5o1LYo0ei1258lz4mUMh
	OrLgaVIoIHJSEMmWMPvg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg3YC-0000000BCWh-0e1h;
	Tue, 22 Dec 2026 17:21:24 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg3Y8-0000000BCRc-150l
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 17:21:22 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMH4WFN3091731
	for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 17:21:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MgaICTvYm57fGLAzYpc1xq4e7mJHwVm5FSXF4QTrnGA=; b=eRFVbsuhmrPdIEgi
	QDBHcu8faaKVq7VOsLPbM0RQxdbNCclC+yiMOg/yZWHGfvzg2WwSXQelhl0So4b2
	IuKdn/5eaPAVF0uf8pI3kk5E8ua2+5g7IR5uSWN20TWGSy6TYWZfjzlGaB/9q42j
	JRg27jbeGJIn94uE1J1Btbgw8L8zCxbU0KDJfUeLWwsL+sXkoeIq4bJnfhfsOKY7
	zO/MpP9vNVM87UAelxiXEs5W1jWSm4D/G/GCRTuV39eL/veZRXtI3hqAhEgmeKkG
	X27edL3rolS3i6M6g5tgfbPnl7xHX2wTaVf9G/e/SDfzUZNHxlVwiE1+wIgPz4KD
	fYN0Hw==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqujj0gk5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 17:21:19 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b99151950fso1183293a91.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 09:21:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797960078; x=1798564878; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MgaICTvYm57fGLAzYpc1xq4e7mJHwVm5FSXF4QTrnGA=;
        b=hDTkKAOph/BGoXXIOI5ZDAmrnbSlqSdyIpR/mpF7DQkwxtur7rvDBPOCdEQ5bAIi5R
         SY4B1KyOrziivflmHA8ll7YwJGyRQY5fnDb8alKKSmnA41JpbE5thvyXjz9qKo/ztnBV
         e09syGcc5jiorL2R5zB8Ai/La4W3T7Ay0uGdvJrQVb/QJuhZ5LJgUIOUbGuFW5shJHkG
         i+bXpmTYEONl2kxb6YS4jnTmWdQTNcusDsONb6OkShM0imD70+xDmMqUfIFbiRioBTls
         T14qalyF/Ny4gZxiEmfyHTdrF+UJYDfvA6m9e3dG/BQcD9vyC3eOyRnXwsoTUB/UZgTM
         f/SA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797960078; x=1798564878;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MgaICTvYm57fGLAzYpc1xq4e7mJHwVm5FSXF4QTrnGA=;
        b=BVpACavazW5SHhBmzgHSkBUrHeL3cYQFaGZ7cSRaiWCkeHbW36agRpUgBPvoAL2Cd4
         zwIzdvois4AbHdt0VwGIdDyzWb1bmm5iH2cPEguMSCYnoAL+/u8K9gKcaMr9urbMhFj2
         JpQ2DwJQruPx7SpX0iz3s2zsQ37amMZfqwnKMFYqm0Xuqu/JtWJByi24kbdoJ8BmAMdG
         5s7MQ3zNhasufeQ6exqALF+WP+o+moUVonfH2R5JTy2P+kMLCb47NyuybEYalNtK62FP
         qiCBpnmPFJfbU0dbLGROTPNBXlTRvyg/v39WS+m4na2WheJ/Bnxlnuenv9vh/royngJh
         0xgw==
X-Forwarded-Encrypted: i=1; AL+hErGwxAOlbpOt7OpHbYHNWetYNhW0LXKl5yRjKsXuHIuHSqdbC2aMC7GkyK6k2Zh97SpQNA+TbnIUhp6qvPSxSA8h@lists.infradead.org
X-Gm-Message-State: AB4q+uGTVAfAaw8L4u0UKWkImQngb2z2XWOMX/AEiu4/U+e2IVvK7Lo9
	e4gZTEa3po2A4hD7rvo54pAYVPAxu2GHCyxc5g99obI1yw4ImpkjPfS9VjFuwgyyiKFKOSLYPcc
	aw0Qr1qxxhr48LFawXZdz3QEQYNio1+dcCr5VYCTeU99EUHwgllQoWnKvuAM1/BjZ+UUImKFkQo
	qvJA==
X-Gm-Gg: AZFdTZcf4gKKlD71cCQbeJ4oHYnvFYEfW4LoRqnkjn8+WBHDymjjo81e9JbRBb+XNC2
	3LC94fVDc31JqVQG2fFxr9x3PpRGf/LnXuGO6T6ZoJXEK3v5oYHep4kFAT8YOgNkMTAVWsEXGZL
	K9bTsTNULHVdxq5aFxih7NB8d0Ah3fs/SegeBh17hHH64fftbjDueeIbQDYSWUA96+stfOm9eyK
	sKdoAjhmF4s4oDMRvVARbxPkDjxBFcs1CF1xs5doMKBqeK9erz3/LMj1c97tJ6GOb9xvw8w8yEx
	1oUSf3uUidH78LO11Sy5F8eNk5A9o6AaQmxnIcAyz2WC3pBsw33gf9Alu/oCj15Ebrqv7ZkQZxV
	9m/8qc2kM/tz/qVwFuCDqpSHqf9pgg84fh8vEJmr6IZ/N+7RlgZDs+EqpkdswSBsDujs4u8Ps2P
	rVaL3DcaAH2xInkA==
X-Received: by 2002:a17:90b:2d86:b0:3b9:5b7b:d0a6 with SMTP id 98e67ed59e1d1-3bbbb482fa6mr2569904a91.24.1797960077744;
        Tue, 22 Dec 2026 09:21:17 -0800 (PST)
X-Received: by 2002:a17:90b:2d86:b0:3b9:5b7b:d0a6 with SMTP id 98e67ed59e1d1-3bbbb482fa6mr2569859a91.24.1797960077122;
        Tue, 22 Dec 2026 09:21:17 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6afbecfesm14187433a91.17.2026.12.22.09.21.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 09:21:16 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 22:49:50 +0530
Subject: [PATCH RFC net-next v2 04/11] net: pcs: xpcs: Support Clause 37
 USXGMII instances
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-qcom_xpcs_nord_emac-v2-4-8c0578d96f8a@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797960026; l=8884;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=IkqWlKyP9+uBttFlhZwk9dfERBKb59SFU/jFexZHXdU=;
 b=mhwu0IO+I5x9v6FiFnAMBfkiqgtR8AmBq5vxzL3imqghNBLCQkpihbKAP8HoD9BZ7EB3iks4B
 buZ+2m1Hdr3CrL0ughETNVn3wlmcuLBLSMs70IS4S1S+59Bj9cqAsF4
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Authority-Analysis: v=2.4 cv=O5OsLx9W c=1 sm=1 tr=0 ts=6b2ab18f cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=aij10-TR_1igEf0KujUA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-GUID: jc_IM1JhWlc4PpaCrUoubfU-aRWB9jtA
X-Proofpoint-ORIG-GUID: jc_IM1JhWlc4PpaCrUoubfU-aRWB9jtA
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA1MyBTYWx0ZWRfX7PwKLhF3AMIJ
 hfisqLtSmPnZFMEfzsWZNL+rXQWp5rbrYa4/XbTZh/s18r5gQEeSzbVP5DfZ3cFknlqS6/RC9U0
 tvmEYa6oyby3BBrE/BS1SbNeZPiBQm4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA1MyBTYWx0ZWRfXz9dg427zAzTg
 /qtUhaOvnlLKROj8iB+geryY6h2bRZ/cnDJ6LJAiWKMDG1GT+IGErozyvLiUzbsO0QGJrIJC5oM
 2ad5kexfAtP7pqzFvnymWQNBrzyN47fAjtGVpjRB4dUZTTDTyyIYXTg2w/Bk5YoIMcxQV3sKe5R
 lG1zKE+ozi5jFqvys4Emnh0iKjTMV2a1R/4oMgWzZloppfYEx2PRvJi72mfY6/N3ivTbTmhuqVu
 B9XpdRK8+wQg3yNuHWdCJt7Mpnd0UfmkLdcEyUVU9DyaE89+hKXBAm0RvVxV/RLMVNhSmbLmilL
 SE3aZrCpEVRWqansrksr5X2sS0ir164TeAi18WHLomdcHh4sG3QElCXBpP/a4JJxoXCdix2+KWz
 j5OY0x2/NLvpzkQjnNopXy6TRBfCJnOGLxHXeIeQph6UWUgwsBA0r+0S85uJ3HAuoRAGYThyg6Z
 KrRS5o7mQsNyHocL48A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_05,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 phishscore=0 lowpriorityscore=0 bulkscore=0
 suspectscore=0 spamscore=0 malwarescore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220053
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_092120_406428_EC0645C0 
X-CRM114-Status: GOOD (  25.50  )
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Some DesignWare XPCS integrations use vendor MII Clause 37 control and
status for USXGMII. Select that programming model with a platform flag
supplied by the provider and use a USXGMII-only descriptor without
applying the normal descriptor-list ID match. Keep Clause 73 users
unchanged.

Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
Again a change I am not very happy about. Please let me know if there's
a better way to use CL37 instead of the existing CL73 USXGMII
implementation.
---
 drivers/net/pcs/pcs-xpcs.c   | 141 +++++++++++++++++++++++++++++++++++++++++++
 drivers/net/pcs/pcs-xpcs.h   |  18 ++++++
 include/linux/pcs/pcs-xpcs.h |   1 +
 3 files changed, 160 insertions(+)

diff --git a/drivers/net/pcs/pcs-xpcs.c b/drivers/net/pcs/pcs-xpcs.c
index 3ecba4c57a9a..4fc0cd819064 100644
--- a/drivers/net/pcs/pcs-xpcs.c
+++ b/drivers/net/pcs/pcs-xpcs.c
@@ -288,6 +288,7 @@ static int xpcs_soft_reset(struct dw_xpcs *xpcs,
 	switch (compat->an_mode) {
 	case DW_AN_C73:
 	case DW_10GBASER:
+	case DW_AN_C37_USXGMII:
 		dev = MDIO_MMD_PCS;
 		break;
 	case DW_AN_C37_SGMII:
@@ -360,6 +361,54 @@ static int xpcs_read_fault_c73(struct dw_xpcs *xpcs,
 	return 0;
 }
 
+static int xpcs_config_aneg_c37_usxgmii(struct dw_xpcs *xpcs)
+{
+	u16 mask, val;
+	int ret;
+
+	/* Select BASE-R PCS mode. */
+	ret = xpcs_modify(xpcs, MDIO_MMD_PCS, MDIO_CTRL2,
+			  DW_PCS_TYPE_SEL, MDIO_PCS_CTRL2_10GBR);
+	if (ret < 0)
+		return ret;
+
+	/* Enable USXGMII before accessing the MII MMD registers. */
+	ret = xpcs_modify_vpcs(xpcs, DW_VR_XS_PCS_DIG_CTRL1,
+			       DW_USXGMII_EN, DW_USXGMII_EN);
+	if (ret < 0)
+		return ret;
+
+	/* Select single-port 10G-SXGMII mode. */
+	ret = xpcs_modify_vpcs(xpcs, DW_VR_XS_PCS_KR_CTRL,
+			       DW_USXG_MODE_SEL,
+			       FIELD_PREP(DW_USXG_MODE_SEL,
+					  DW_USXG_MODE_10G_SXGMII));
+	if (ret < 0)
+		return ret;
+
+	/* Disable Clause 37 AN before changing its configuration. */
+	ret = xpcs_modify(xpcs, MDIO_MMD_VEND2, MII_BMCR,
+			  BMCR_ANENABLE, 0);
+	if (ret < 0)
+		return ret;
+
+	/* Configure USXGMII per XPCS databook section 7.6. */
+	mask = DW_VR_MII_AN_CTRL_8BIT | DW_VR_MII_SGMII_LINK_STS |
+	       DW_VR_MII_TX_CONFIG_MASK | DW_VR_MII_PCS_MODE_MASK |
+	       DW_VR_MII_AN_INTR_EN;
+	val = FIELD_PREP(DW_VR_MII_TX_CONFIG_MASK,
+			 DW_VR_MII_TX_CONFIG_PHY_SIDE_SGMII) |
+	      DW_VR_MII_SGMII_LINK_STS;
+
+	ret = xpcs_modify(xpcs, MDIO_MMD_VEND2, DW_VR_MII_AN_CTRL,
+			  mask, val);
+	if (ret < 0)
+		return ret;
+
+	return xpcs_modify(xpcs, MDIO_MMD_VEND2, MII_BMCR,
+			   BMCR_ANENABLE, BMCR_ANENABLE);
+}
+
 static void xpcs_link_up_usxgmii(struct dw_xpcs *xpcs, int speed)
 {
 	int ret, speed_sel;
@@ -690,6 +739,7 @@ static unsigned int xpcs_inband_caps(struct phylink_pcs *pcs,
 
 	switch (compat->an_mode) {
 	case DW_AN_C73:
+	case DW_AN_C37_USXGMII:
 		return LINK_INBAND_ENABLE;
 
 	case DW_AN_C37_SGMII:
@@ -751,6 +801,16 @@ static void xpcs_pre_config(struct phylink_pcs *pcs, phy_interface_t interface)
 		return;
 	}
 
+	if (compat->an_mode == DW_AN_C37_USXGMII) {
+		ret = xpcs_modify(xpcs, MDIO_MMD_PCS, MDIO_CTRL2,
+				  DW_PCS_TYPE_SEL, MDIO_PCS_CTRL2_10GBR);
+		if (ret < 0) {
+			dev_err(&xpcs->mdiodev->dev, "PCS mode selection failed: %pe\n",
+				ERR_PTR(ret));
+			return;
+		}
+	}
+
 	ret = xpcs_soft_reset(xpcs, compat);
 	if (ret)
 		dev_err(&xpcs->mdiodev->dev, "soft reset failed: %pe\n",
@@ -976,6 +1036,11 @@ static int xpcs_do_config(struct dw_xpcs *xpcs, phy_interface_t interface,
 		if (ret)
 			return ret;
 		break;
+	case DW_AN_C37_USXGMII:
+		ret = xpcs_config_aneg_c37_usxgmii(xpcs);
+		if (ret)
+			return ret;
+		break;
 	case DW_2500BASEX:
 		ret = xpcs_config_2500basex(xpcs);
 		if (ret)
@@ -1193,6 +1258,57 @@ static int xpcs_get_state_2500basex(struct dw_xpcs *xpcs,
 	return 0;
 }
 
+static int xpcs_get_state_c37_usxgmii(struct dw_xpcs *xpcs,
+				      struct phylink_link_state *state)
+{
+	u16 speed;
+	int ret;
+
+	state->link = false;
+	state->an_complete = false;
+	state->speed = SPEED_UNKNOWN;
+	state->duplex = DUPLEX_UNKNOWN;
+	state->pause = 0;
+
+	ret = xpcs_read(xpcs, MDIO_MMD_VEND2, DW_VR_MII_AN_INTR_STS);
+	if (ret < 0)
+		return ret;
+
+	state->an_complete = !!(ret & DW_VR_MII_AN_STS_C37_ANCMPLT_INTR);
+	state->link = !!(ret & DW_VR_MII_USXG_LINK);
+	if (!state->link)
+		return 0;
+
+	speed = FIELD_GET(DW_VR_MII_USXG_SPEED, ret);
+	switch (speed) {
+	case DW_VR_MII_USXG_SPEED_10:
+		state->speed = SPEED_10;
+		break;
+	case DW_VR_MII_USXG_SPEED_100:
+		state->speed = SPEED_100;
+		break;
+	case DW_VR_MII_USXG_SPEED_1000:
+		state->speed = SPEED_1000;
+		break;
+	case DW_VR_MII_USXG_SPEED_10000:
+		state->speed = SPEED_10000;
+		break;
+	case DW_VR_MII_USXG_SPEED_2500:
+		state->speed = SPEED_2500;
+		break;
+	case DW_VR_MII_USXG_SPEED_5000:
+		state->speed = SPEED_5000;
+		break;
+	default:
+		state->link = false;
+		return 0;
+	}
+
+	state->duplex = DUPLEX_FULL;
+
+	return 0;
+}
+
 static void xpcs_get_state(struct phylink_pcs *pcs, unsigned int neg_mode,
 			   struct phylink_link_state *state)
 {
@@ -1226,6 +1342,12 @@ static void xpcs_get_state(struct phylink_pcs *pcs, unsigned int neg_mode,
 			dev_err(&xpcs->mdiodev->dev, "%s returned %pe\n",
 				"xpcs_get_state_c37_1000basex", ERR_PTR(ret));
 		break;
+	case DW_AN_C37_USXGMII:
+		ret = xpcs_get_state_c37_usxgmii(xpcs, state);
+		if (ret)
+			dev_err(&xpcs->mdiodev->dev, "%s returned %pe\n",
+				"xpcs_get_state_c37_usxgmii", ERR_PTR(ret));
+		break;
 	case DW_2500BASEX:
 		ret = xpcs_get_state_2500basex(xpcs, state);
 		if (ret)
@@ -1493,6 +1615,20 @@ static const struct dw_xpcs_compat nxp_sja1110_xpcs_compat[] = {
 	}
 };
 
+static const struct dw_xpcs_compat synopsys_xpcs_c37_usxgmii_compat[] = {
+	{
+		.interface = PHY_INTERFACE_MODE_USXGMII,
+		.an_mode = DW_AN_C37_USXGMII,
+	}, {
+	}
+};
+
+static const struct dw_xpcs_desc xpcs_c37_usxgmii_desc = {
+	.id = DW_XPCS_ID,
+	.mask = DW_XPCS_ID_MASK,
+	.compat = synopsys_xpcs_c37_usxgmii_compat,
+};
+
 static const struct dw_xpcs_desc xpcs_desc_list[] = {
 	{
 		.id = DW_XPCS_ID,
@@ -1529,6 +1665,11 @@ static int xpcs_identify(struct dw_xpcs *xpcs)
 	if (ret < 0)
 		return ret;
 
+	if (xpcs->flags & DW_XPCS_USXGMII_C37_AN) {
+		xpcs->desc = &xpcs_c37_usxgmii_desc;
+		return 0;
+	}
+
 	for (i = 0; i < ARRAY_SIZE(xpcs_desc_list); i++) {
 		const struct dw_xpcs_desc *entry = &xpcs_desc_list[i];
 
diff --git a/drivers/net/pcs/pcs-xpcs.h b/drivers/net/pcs/pcs-xpcs.h
index bd99de569833..dd39774639d1 100644
--- a/drivers/net/pcs/pcs-xpcs.h
+++ b/drivers/net/pcs/pcs-xpcs.h
@@ -12,6 +12,9 @@
 /* Vendor regs access */
 #define DW_VENDOR			BIT(15)
 
+/* SR_XS_PCS_CTRL2 */
+#define DW_PCS_TYPE_SEL			GENMASK(3, 0)
+
 /* VR_XS_PCS */
 #define DW_USXGMII_RST			BIT(10)
 #define DW_USXGMII_EN			BIT(9)
@@ -23,6 +26,9 @@
 #define DW_RXFIFO_ERR			GENMASK(6, 5)
 #define DW_PSEQ_ST			GENMASK(4, 2)
 #define DW_PSEQ_ST_GOOD			FIELD_PREP(GENMASK(4, 2), 0x4)
+#define DW_VR_XS_PCS_KR_CTRL		0x0007
+#define DW_USXG_MODE_SEL		GENMASK(12, 10)
+#define DW_USXG_MODE_10G_SXGMII		0
 
 /* SR_MII */
 #define DW_USXGMII_FULL			BIT(8)
@@ -61,6 +67,7 @@
 
 #define DW_VR_MII_AN_CTRL		0x8001
 #define DW_VR_MII_AN_CTRL_8BIT			BIT(8)
+#define DW_VR_MII_SGMII_LINK_STS		BIT(4)
 #define DW_VR_MII_TX_CONFIG_MASK		BIT(3)
 #define DW_VR_MII_TX_CONFIG_PHY_SIDE_SGMII	0x1
 #define DW_VR_MII_TX_CONFIG_MAC_SIDE_SGMII	0x0
@@ -77,6 +84,14 @@
 #define DW_VR_MII_C37_ANSGM_SP_100		0x1
 #define DW_VR_MII_C37_ANSGM_SP_1000		0x2
 #define DW_VR_MII_C37_ANSGM_SP_LNKSTS		BIT(4)
+#define DW_VR_MII_USXG_SPEED			GENMASK(12, 10)
+#define DW_VR_MII_USXG_SPEED_10			0
+#define DW_VR_MII_USXG_SPEED_100		1
+#define DW_VR_MII_USXG_SPEED_1000		2
+#define DW_VR_MII_USXG_SPEED_10000		3
+#define DW_VR_MII_USXG_SPEED_2500		4
+#define DW_VR_MII_USXG_SPEED_5000		5
+#define DW_VR_MII_USXG_LINK			BIT(14)
 
 #define DW_VR_MII_EEE_MCTRL0		0x8006
 #define DW_VR_MII_EEE_LTX_EN			BIT(0)  /* LPI Tx Enable */
@@ -94,6 +109,9 @@
 #define DW_VR_MII_DIG_CTRL2_TX_POL_INV		BIT(4)
 #define DW_VR_MII_DIG_CTRL2_RX_POL_INV		BIT(0)
 
+/* Platform flags */
+#define DW_XPCS_USXGMII_C37_AN		BIT(0)
+
 struct dw_xpcs_platform_data {
 	struct dw_xpcs_info info;
 	unsigned long flags;
diff --git a/include/linux/pcs/pcs-xpcs.h b/include/linux/pcs/pcs-xpcs.h
index 36073f7b6bb4..4ea995b70150 100644
--- a/include/linux/pcs/pcs-xpcs.h
+++ b/include/linux/pcs/pcs-xpcs.h
@@ -20,6 +20,7 @@
 #define DW_2500BASEX			3
 #define DW_AN_C37_1000BASEX		4
 #define DW_10GBASER			5
+#define DW_AN_C37_USXGMII		6
 
 enum dw_xpcs_pcs_id {
 	DW_XPCS_ID_NATIVE = 0,

-- 
2.34.1


