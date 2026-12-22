Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07783606A33D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 17:21:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QiHwmrK6;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VlL50iFh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JSixXRpW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=reka7yCIbdnvjMfHrMkHOQIVtmq7pbeZgj5XBQQdzI8=; b=QiHwmrK62wXanq
	4HbPlKFynJ+khR7trodq5rDsWv3JPpqdDQVlBVHcFFGtidyk+h4ZW/plgykUGgUZzVXv/2G8Gvpw4
	ZfefTyRHLjXa2Lm/Ntry7imi+2eb2/HQBVnQfhiWlQ8a1RIazqSQJaXxxRUyXe8tCUvS7Q+CGAJBt
	kb5rF60YgPKAVrs8Arg1JkGZrBD1RAnVQOtCgIb3QCnIT76BKcPdcVv+IcNfgUYLzdYYiOLFOILeU
	bnQzaDlxlWfYqA6TepZr8yG2tXgtTkJZ6VvZg2CGcUJA6dH4YJLiaU02ZfLwnxmMwnM61vwUBJ3aH
	snB74j6RG6XyX+YLQgtg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg3Yc-0000000BCtG-32xF;
	Tue, 22 Dec 2026 17:21:50 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg3YT-0000000BCmX-3hwW
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 17:21:49 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMH4NUD3091649
	for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 17:21:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	reka7yCIbdnvjMfHrMkHOQIVtmq7pbeZgj5XBQQdzI8=; b=VlL50iFhV3H2gaOJ
	+OtXWybqK1SXSsOPm3LgFE091LC6bUkY4vabyn9Pmr8OuzmaZ4ftEOTRjdMPj6E0
	EArQ30LFz/ObQamf2gZ5No8ojvdw1rFOH+gjzB40BcDpJDOR5pFIkY1APiM9pzs4
	I8qdLPOfGZtWWCeV3Yn5i2ndi54yJQGHw3ML5/2IZluyNRmioNJnawGL5BBFm95k
	TEHsk4YybqMgvVrYnoRPFHHdWVpOQ175ExZOR8MxrUYOyIbX92E5uPUNmAC5J7N3
	0GjcBuUtBZefRxaBJc0ybkPqoYjHROf1+5Efp4WJPae+XQnbYZt+irm3Er1n3m2q
	2+8tqA==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqujj0gnd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 17:21:39 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e18bcbd9d7so832483b3a.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 09:21:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797960099; x=1798564899; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=reka7yCIbdnvjMfHrMkHOQIVtmq7pbeZgj5XBQQdzI8=;
        b=JSixXRpWEMIYnJGMhmueLQA4h0pTkQTbAp2vHF2Xo/ZqmQoEDAN1HtB4+B0aiteRLq
         SW+sxEHwIxmR5FaP1PBSdhIDL5OUYKnPGPi3uy1G7gP7TxzoVZXEyjqJR66+vuReJ2hl
         WjvtI344ENNC4Ve3Mm7OxQkLgBkal5RzPeFAGVrna6o+jXNBUnChLuHtEZRjredp18Zw
         6j1lDXXrhkxHioiIs+PA0AK6xHELI/m+DKkvZwMZ66PEvGm9ItcahkIF530X0BFu0bSh
         TLDI4+vVvFIO3v2mtFJvkUNbN1JxURcJoovRX5pxUKzPbDCYaJ2bL/8j2bMOR8V8dN0t
         v4+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797960099; x=1798564899;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=reka7yCIbdnvjMfHrMkHOQIVtmq7pbeZgj5XBQQdzI8=;
        b=P4UPWrIMOpSWUzUxdrONfK+zjzHc8Dgg78jWDX4gRhpGqCHly9/onXaedTzKyUddmF
         PQnkyqYVOlNMk1gFHdiekZY6R1YoYwQ0fuGB67Gr0wn+D2a2K4PLzYrBzTIe+dK73yez
         e07qpSl2/bTKIU6dNiZPOoFGBsih63XLB+LTTkDS2rD302G1ZtGEwx+usnDUfm81apRl
         MoeFQdodjaaPxruzCFAmrLs0R61T0bXmdbGbWEFDVpvmQCZQRfwUjNLbCyMsAh6WBet0
         zs8PigcEX89jYaHsRSIPZ4VpnxUkKDzwdENZBJ0r5m+eMytYu5vBPwSxeXRmo7xL/EWP
         9TPA==
X-Forwarded-Encrypted: i=1; AL+hErE+YBvkeHOdgO4UdUsXCOkTKKkWYPHGjkXdjwM+KKB2qfY1fL09VJ/Pa5Z44rmqXRLCQs5f7PMuMa2naHIJNaNT@lists.infradead.org
X-Gm-Message-State: AB4q+uGhQB+HsyLBhKxBoFT+/fFyClxvNqn7L16yiZKtteu+vFicz6vZ
	+FHKZswt6aR1hmEcl8Ar05HYj/RmVMXxVOKVuK1dAXv4lu1RAu14QR1ftI5vYttTsSFboC6i7ct
	6GSqtqZdUvu9JWv3wFDqKNGnZ6qw8hzPraiIBFWVFmQr8flEMUbH9iAr01IKsPASrtP2rYJFUUC
	aJng==
X-Gm-Gg: AZFdTZdrmer+B7BC/Qjmybw8SgMXb0xWqMmm5NjWiGhdPMr10KhPeFG5Dn2GtJ+ct2k
	2FYi6zgffJD30/sRjvFpmOy7A2YsxfznJ6h5jxdJHzZIoSlSEBTrLO3N53gwuKm5L7/Al1sjFs6
	unGIJuOm51PzAdiT9Tl67+cfnRmyTE7s5nafX0IuPzG0JOI7zwsy9PwfUKwjTzgEiitehJKjSQo
	3eZH1e/aqX1WKRAXcW+jpRVXrIGrVZNfVdU+bpVj/fky/qSiALb+CYB4WS4Q3OA7Mj0uyNLOh1N
	PEimCZv906Ny3XcPCSD4vOjzwCzTozY4t+qZqK8UifG78r0XPOsFwCudegKCOBZSbFnLvvo/JA5
	TvbOSzPQURTk1iFWXTWwnclKneepJ1LSmoRqnQAK3HHZSFH+dwWVjJyhoLE6AErG8K+F//it42p
	aNRVAfvzSW3rRytg==
X-Received: by 2002:a17:90b:3811:b0:3b3:fe22:273d with SMTP id 98e67ed59e1d1-3bbbb7d25aemr2491689a91.41.1797960098564;
        Tue, 22 Dec 2026 09:21:38 -0800 (PST)
X-Received: by 2002:a17:90b:3811:b0:3b3:fe22:273d with SMTP id 98e67ed59e1d1-3bbbb7d25aemr2491627a91.41.1797960097898;
        Tue, 22 Dec 2026 09:21:37 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6afbecfesm14187433a91.17.2026.12.22.09.21.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 09:21:37 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 22:49:52 +0530
Subject: [PATCH RFC net-next v2 06/11] net: stmmac: Support relocated XGMAC
 timestamp registers
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-qcom_xpcs_nord_emac-v2-6-8c0578d96f8a@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797960026; l=8267;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=FEq3y1Rdq0gZNEsGrUHunKOsErSZeNzdaoL4LsqXck0=;
 b=GmcDCseVtrV182wZSNDcotOhIQeLsOZTNS0LHMJ6/W+UGn1aBXVfTq8GB5pPqJqJdx69nPKmw
 UGQynSuOevKBUuo6PLhhxdeghK2W1hhgVAl4fZOspAayZ2QTd/PgtYg
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Authority-Analysis: v=2.4 cv=O5OsLx9W c=1 sm=1 tr=0 ts=6b2ab1a3 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=xEKev2wSPUfvsQHNuvUA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-GUID: JXhi-W16Ydk9589pKDScOvWXVelKRZ84
X-Proofpoint-ORIG-GUID: JXhi-W16Ydk9589pKDScOvWXVelKRZ84
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA1MyBTYWx0ZWRfX/EmiKTJRUMZE
 MVHr9ZM5oZ3ElY6RiOnLO8zkl4jx841yGwPawS2L2pdbyK6KtATmxccU/ffA0XMoY+2yzWHPGPe
 0z/ptoASJ55TH3bwfZuqL0Swpgwjw8w=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA1MyBTYWx0ZWRfXxt7lj+DqjSuV
 D/TlIaXDqWDEVpD4mspumMTjIdlyvaCstTAXWkd93k4bhipDcmMtY1HFL6iujTCDJSzsaR6scyc
 D9TPDWionqimB//7zxigzRvyan0Ertw6lzLQnsXjdWEjxl79HeZz+zGJxA6No4hPpegrVP/y8Zh
 uXRjQUCpD6NmwUMpbEHFCZfcWxl9uYEtU20lI3UdV15Qs4nTzCezgw/+B6OEYwb1DDe6bTzgpKM
 kWHy0H3H8GJ7v7JOHq5o6Xb9GlPIU3nZEwNUpgXQn2C6oNsUFHWCmxjVdG5KL+n6iXT16DtHRq1
 8KPbiepZ9PAJJztZPxRgf6Ml/uBgOXxn5ckerapVfeIfDBuNyOyxV211C8lfudaVPRwbEiURJl3
 bPv2xlTAAVPaVSfle07WZXEMiGE2W/nwkPOXEN/+vtQ/RX57+b/VFoxVkTSfwM6c9/krsv4IOc1
 glBT9wiZAiPtkFhlZcA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_05,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 phishscore=0 lowpriorityscore=0 bulkscore=0
 suspectscore=0 spamscore=0 malwarescore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220053
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_092142_038303_7A9E4DAC 
X-CRM114-Status: GOOD (  23.23  )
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

Allow platforms to override the XGMAC timestamp register base and use
offsets relative to the resolved PTP base for timestamp status, TX
timestamp and PPS accesses.

This prepares for Nord ETHQOS, where the timestamp block is at 0x7000
instead of the standard 0xd00 location.

Update the dwmac-socfpga cross-timestamp status read to use the resolved
PTP base. This prevents a regression when XGMAC_TIMESTAMP_STATUS
becomes relative to that base.

Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
 drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c |  2 +-
 drivers/net/ethernet/stmicro/stmmac/dwmac5.h        | 11 ++++++-----
 drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h      | 17 +++++++++--------
 drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c |  9 +++++----
 drivers/net/ethernet/stmicro/stmmac/hwif.c          |  5 +++++
 drivers/net/ethernet/stmicro/stmmac/stmmac_ptp.c    |  2 +-
 include/linux/stmmac.h                              |  5 +++++
 7 files changed, 32 insertions(+), 19 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c
index f4277896484e..d1051d2d6d23 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c
@@ -370,7 +370,7 @@ static int smtg_crosststamp(ktime_t *device, struct system_counterval_t *system,
 	/* Poll ATSNS instead of the transient TSIS: the ATSNS count is
 	 * the FIFO level and is not cleared by reading the register.
 	 */
-	ret = readl_poll_timeout(ioaddr + XGMAC_TIMESTAMP_STATUS, v,
+	ret = readl_poll_timeout(ptpaddr + XGMAC_TIMESTAMP_STATUS, v,
 				 FIELD_GET(XGMAC_TIMESTAMP_ATSNS_MASK, v),
 				 100, 10000);
 	if (ret) {
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac5.h b/drivers/net/ethernet/stmicro/stmmac/dwmac5.h
index 734e7630f28d..14ff815198b7 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac5.h
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac5.h
@@ -14,7 +14,8 @@
 #define MAC_FSM_ACT_TIMER_TMR		GENMASK(9, 0)
 #define MAC_FSM_ACT_TIMER_NTMRMD	GENMASK(19, 16)
 
-#define MAC_PPS_CONTROL			0x00000b70
+/* PPS offsets relative to the PTP register base. */
+#define MAC_PPS_CONTROL			0x00000070
 #define PPS_MAXIDX(x)			((((x) + 1) * 8) - 1)
 #define PPS_MINIDX(x)			((x) * 8)
 #define PPSx_MASK(x)			GENMASK(PPS_MAXIDX(x), PPS_MINIDX(x))
@@ -26,12 +27,12 @@
 	GENMASK(PPS_MINIDX(x) + 3, PPS_MINIDX(x)) & \
 	((val) << PPS_MINIDX(x))
 #define PPSEN0				BIT(4)
-#define MAC_PPSx_TARGET_TIME_SEC(x)	(0x00000b80 + ((x) * 0x10))
-#define MAC_PPSx_TARGET_TIME_NSEC(x)	(0x00000b84 + ((x) * 0x10))
+#define MAC_PPSx_TARGET_TIME_SEC(x)	(0x00000080 + ((x) * 0x10))
+#define MAC_PPSx_TARGET_TIME_NSEC(x)	(0x00000084 + ((x) * 0x10))
 #define TRGTBUSY0			BIT(31)
 #define TTSL0				GENMASK(30, 0)
-#define MAC_PPSx_INTERVAL(x)		(0x00000b88 + ((x) * 0x10))
-#define MAC_PPSx_WIDTH(x)		(0x00000b8c + ((x) * 0x10))
+#define MAC_PPSx_INTERVAL(x)		(0x00000088 + ((x) * 0x10))
+#define MAC_PPSx_WIDTH(x)		(0x0000008c + ((x) * 0x10))
 
 #define MTL_RXP_CONTROL_STATUS		0x00000ca0
 #define RXPI				BIT(31)
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
index 8acacf4d9f59..c637ff62d521 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
+++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
@@ -226,13 +226,14 @@
 #define XGMAC_CT			BIT(1)
 #define XGMAC_OB			BIT(0)
 #define XGMAC_RSS_DATA			0x00000c8c
-#define XGMAC_TIMESTAMP_STATUS		0x00000d20
+/* Offsets relative to the resolved PTP register base. */
+#define XGMAC_TIMESTAMP_STATUS		0x00000020
 #define XGMAC_TIMESTAMP_ATSNS_MASK	GENMASK(29, 25)
 #define XGMAC_TXTSC			BIT(15)
-#define XGMAC_TXTIMESTAMP_NSEC		0x00000d30
+#define XGMAC_TXTIMESTAMP_NSEC		0x00000030
 #define XGMAC_TXTSSTSLO			GENMASK(30, 0)
-#define XGMAC_TXTIMESTAMP_SEC		0x00000d34
-#define XGMAC_PPS_CONTROL		0x00000d70
+#define XGMAC_TXTIMESTAMP_SEC		0x00000034
+#define XGMAC_PPS_CONTROL		0x00000070
 #define XGMAC_PPS_MAXIDX(x)		((((x) + 1) * 8) - 1)
 #define XGMAC_PPS_MINIDX(x)		((x) * 8)
 #define XGMAC_PPSx_MASK(x)		\
@@ -246,11 +247,11 @@
 #define XGMAC_PPSCMD_START		0x2
 #define XGMAC_PPSCMD_STOP		0x5
 #define XGMAC_PPSENx(x)			BIT(4 + (x) * 8)
-#define XGMAC_PPSx_TARGET_TIME_SEC(x)	(0x00000d80 + (x) * 0x10)
-#define XGMAC_PPSx_TARGET_TIME_NSEC(x)	(0x00000d84 + (x) * 0x10)
+#define XGMAC_PPSx_TARGET_TIME_SEC(x)	(0x00000080 + (x) * 0x10)
+#define XGMAC_PPSx_TARGET_TIME_NSEC(x)	(0x00000084 + (x) * 0x10)
 #define XGMAC_TRGTBUSY0			BIT(31)
-#define XGMAC_PPSx_INTERVAL(x)		(0x00000d88 + (x) * 0x10)
-#define XGMAC_PPSx_WIDTH(x)		(0x00000d8c + (x) * 0x10)
+#define XGMAC_PPSx_INTERVAL(x)		(0x00000088 + (x) * 0x10)
+#define XGMAC_PPSx_WIDTH(x)		(0x0000008c + (x) * 0x10)
 
 /* MTL Registers */
 #define XGMAC_MTL_OPMODE		0x00001000
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
index 3d2e2792a0f4..672842c360a2 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
@@ -1183,19 +1183,20 @@ static void dwxgmac2_timestamp_status(struct stmmac_priv *priv)
 {
 	struct mac_device_info *hw = priv->hw;
 	u32 status, num_snapshot, acr, i;
-	void __iomem *ioaddr = hw->pcsr;
 	struct ptp_clock_event event;
 	unsigned long flags;
 	u64 ts;
 
-	status = readl(ioaddr + XGMAC_TIMESTAMP_STATUS);
+	status = readl(priv->ptpaddr + XGMAC_TIMESTAMP_STATUS);
 
 	/* A waiting TX timestamp holds the interrupt asserted until it is read:
 	 * read it and keep it for the TX path.
 	 */
 	if (status & XGMAC_TXTSC) {
-		ts = readl(ioaddr + XGMAC_TXTIMESTAMP_NSEC) & XGMAC_TXTSSTSLO;
-		ts += readl(ioaddr + XGMAC_TXTIMESTAMP_SEC) * 1000000000ULL;
+		ts = readl(priv->ptpaddr + XGMAC_TXTIMESTAMP_NSEC) &
+		     XGMAC_TXTSSTSLO;
+		ts += readl(priv->ptpaddr + XGMAC_TXTIMESTAMP_SEC) *
+		      1000000000ULL;
 
 		/* If the queue is full, drop the new one, as the MAC does */
 		kfifo_put(&hw->tx_ts, ts);
diff --git a/drivers/net/ethernet/stmicro/stmmac/hwif.c b/drivers/net/ethernet/stmicro/stmmac/hwif.c
index 656050c0fa07..5594fbadf219 100644
--- a/drivers/net/ethernet/stmicro/stmmac/hwif.c
+++ b/drivers/net/ethernet/stmicro/stmmac/hwif.c
@@ -394,6 +394,11 @@ int stmmac_hwif_init(struct stmmac_priv *priv)
 	priv->hw = mac;
 	priv->fpe_cfg.reg = entry->regs.fpe_reg;
 	priv->ptpaddr = priv->ioaddr + entry->regs.ptp_off;
+	if (core_type == DWMAC_CORE_XGMAC &&
+	    priv->plat->dwxgmac_addrs &&
+	    priv->plat->dwxgmac_addrs->timestamp_base)
+		priv->ptpaddr = priv->ioaddr +
+			priv->plat->dwxgmac_addrs->timestamp_base;
 	priv->mmcaddr = priv->ioaddr + entry->regs.mmc_off;
 	memcpy(&priv->ptp_clock_ops, entry->ptp,
 	       sizeof(struct ptp_clock_info));
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_ptp.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_ptp.c
index 1881149c1243..1aec003747db 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_ptp.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_ptp.c
@@ -198,7 +198,7 @@ static int stmmac_enable(struct ptp_clock_info *ptp,
 		cfg->period.tv_nsec = rq->perout.period.nsec;
 
 		write_lock_irqsave(&priv->ptp_lock, flags);
-		ret = stmmac_flex_pps_config(priv, priv->ioaddr,
+		ret = stmmac_flex_pps_config(priv, priv->ptpaddr,
 					     rq->perout.index, cfg, on,
 					     priv->sub_second_inc,
 					     priv->systime_flags);
diff --git a/include/linux/stmmac.h b/include/linux/stmmac.h
index a67f1f71eb28..fc7f468b8e10 100644
--- a/include/linux/stmmac.h
+++ b/include/linux/stmmac.h
@@ -188,6 +188,10 @@ struct dwmac4_addrs {
 	u32 mtl_low_cred_offset;
 };
 
+struct dwxgmac_addrs {
+	u32 timestamp_base;
+};
+
 enum dwmac_core_type {
 	DWMAC_CORE_MAC100,
 	DWMAC_CORE_GMAC,
@@ -361,6 +365,7 @@ struct plat_stmmacenet_data {
 	int msi_rx_base_vec;
 	int msi_tx_base_vec;
 	const struct dwmac4_addrs *dwmac4_addrs;
+	const struct dwxgmac_addrs *dwxgmac_addrs;
 	unsigned int flags;
 	struct stmmac_dma_cfg __dma_cfg;
 };

-- 
2.34.1


