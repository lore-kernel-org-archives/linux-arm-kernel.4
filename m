Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 775A0606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 09:57:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kniPhWbo;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZFX5ydEx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kAhAxSmU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=axGLWmtidPhO3L+75bMr1aFJDxlJul/pLSoRq58+U1g=; b=kniPhWbo2VyM8D
	hvRLZl9PSFqZZagOSCo1Xe2VZbq66am5mbh4eGgRZIXLNfvxF/o41qv90wdb1IPttFjUSFFhAxs7p
	aoEyg9TKisKCQzCpjiVSWfy4xeUoGu/+8BeiC7hYrEcAuIWfyk39AXrl2coj0RgTkVJwSd1u/7K6V
	Za693D4Uvquis7rxMLZ+cgmpSi1kYRVUnCbQ3DYebd7XRXSefChiG80JRSletkXC5HH4j9yiIszTG
	UNJ/SdxYsLxWFUxks98x2swI4+YdKiivxrF2cB+4oNCCMVX2vrAnBac9UQLPXunKorZgEoGFnXXQW
	xqBGAtBkUMCnJMH+wbbA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUi7-00000001uhE-2Xx5;
	Fri, 18 Dec 2026 09:57:11 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUhf-00000001uTl-1lGF
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 09:56:45 +0000
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q7c3479557
	for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 09:56:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	axGLWmtidPhO3L+75bMr1aFJDxlJul/pLSoRq58+U1g=; b=ZFX5ydEx95NY8U3h
	xc5Kl4cQt7hil3hw+wf9sqX5ImmhDKiCbDjNaWMU3ux8n0qeaPcyNa1sLdE0aIZi
	LtsCtFLMBnv0X9F1gJdmPbTNXEeOGcT8USxvOGrK/dPtERIqjyJljo/pv9N+61/l
	xzMacJYdWjRbIoHSXWIPzqKSPOv/aJ9AFxrVAZBeCTMdqNz58/0fLU6+MB3CFgz6
	UNT825wFHNPHJCMrW0z06RRusqby+i4VsYQXaCXPeWM4S3xOcKzBqH2YQ8jB5LrI
	Qt+p00lluu7KnNc/FGXVcJrgp8q/9hQctPALtAclOJfqJuynmOZA9EHdGn/PBaP0
	lN1oFw==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7hb2uc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 09:56:42 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f20fbb4420so7396495ad.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 01:56:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797587801; x=1798192601; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=axGLWmtidPhO3L+75bMr1aFJDxlJul/pLSoRq58+U1g=;
        b=kAhAxSmUeP3JgNTnUDMYbuTPYB+bBnLh4fbtHDKWSq4JbJKaf/xF8HyfzD1dD2jl+m
         Zoczyyyl/7H8sGVIjCR1AvdFPxOaFq9G+DbVvZwH7MHdaxdt5m3QNOrpcQdW8oyoj/fz
         cN7CeTuwYhPl7kzn+Ps78xD6nFGUu3ZDNAWSTIFw7JrM6GaMJlPVM1dyYJ+oYcfzVUGF
         iIBlUI7B9n+ueaTFHNgixNXx6jb1wn/eF7NpXJ1PcCFLpntvIEJeE8FHrWcB0zlwB7vK
         RDq8Byq+yfWKXLC81hAvtz5ic4bzoQkMeQNpulP9vswORiCZb3xT0Rh5gPLOWpTsgtG6
         ZWZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797587801; x=1798192601;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=axGLWmtidPhO3L+75bMr1aFJDxlJul/pLSoRq58+U1g=;
        b=pf1tEOP24yQAwlWjItXltEA/aMX9CPjENMOyXBh8ck4K/1L88O24sBmScyJwnHd3YA
         fO66Rbnsit3XlifipROeFvrbRiVE0kTnG6m3P/Q68rAL+ZFd2+ausgcPu2nD42igsS1Y
         A9pBnppjhaUpBK35kDbgsxOs3mTvkxx0IazU8mCkrPRB4WF0zRrteNiWsDx3bNvElE9h
         axJASaNNfTdan1MMS9YmMLnO/p5ugxgUAHogTTjguiNCf/iJWox69ngaDTwuSOlrQ0MY
         3VFV/fgz9+jja1kZO/aExEA5NM11tzvcwBfqqF3hWhr3RPO67cBiQnQTUJEvCToh4a+x
         3w1w==
X-Forwarded-Encrypted: i=1; AL+hErFnJdnYtuzZUIeUTp3q+Qii4yDq9j4o+MFGMyt+3ovfKL/XHa1RnQyOlYIZrujod67sKkdba605sTFQIWUK0yr5@lists.infradead.org
X-Gm-Message-State: AB4q+uHtqLzfu8YdjAP9iqlwZWL3U0RafyK4HT7/thumJMzxT9EinVtT
	/aDXiYfj/WJ6SVjV0h6thtWQkSVsUDv4AHQEf9y6xDo2aTuxAiijUiHtbTg+uypwLo+DZTRvseQ
	1jIeIjUWLzCMxz4QCsDMTmbn4jq5G0fLzx/uV8ldOB+MxNeurCkeUy9HfFyub7Ofgzq8VghVpPu
	r7VQ==
X-Gm-Gg: AZFdTZfzFYxNC5jSxvGTuu6CYJ+v8h3ngDLrnW3tqFtt9iX9hFzOasGsYUFHQBFLX+l
	KsicGR+Q1DprBdtJbxC01S5C35IzrR+BKFGT/J2rQUyfTA+s2fdcBApiTUqXJnr00TsGIQS8k5L
	e0QEGW5oWQZpF1cSc9Ezp1tdkX5pMHype6lvPJLpxefXT0iKXp6GUqmFuM5iEQdnKAEQ7KIltnI
	ImzDyV2e2Rs9QOg6ebtinINWstqOukYvm2Q9mstWxDRcT2oYGqymRBWZ7n7j1aQwU6FoFUQD2JO
	t8zXQ8X3WgU26C+IIitk4AlOWaRJ5ThDvS6oSJfUjhs81A7ZJWSLmYurRzAXGaDMTE0OaFXunBF
	OpEK/d99R7Yjxz9m4C0LwhDkOfxUL5eK0e6TVwqDP1eQHfyRuTRV5d4aTAb2kfDxHoYa6U4n5Ne
	ZgkLkQf4Zg/z+m
X-Received: by 2002:a17:902:ce08:b0:2f5:331f:f60f with SMTP id d9443c01a7336-2f53b454cf6mr42288615ad.17.1797587801177;
        Fri, 18 Dec 2026 01:56:41 -0800 (PST)
X-Received: by 2002:a17:902:ce08:b0:2f5:331f:f60f with SMTP id d9443c01a7336-2f53b454cf6mr42288215ad.17.1797587800646;
        Fri, 18 Dec 2026 01:56:40 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f52901d98fsm66469815ad.14.2026.12.18.01.56.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:56:40 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 15:25:47 +0530
Subject: [PATCH net-next v6 04/10] net: stmmac: qcom-ethqos: convert
 ethqos_rgmii_macro_init() to void
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-shikra_ethernet-v6-4-c0f7e076b0b3@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797587759; l=1924;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=h8iKXwGfP4z+zw3C5X6I1w9ChDSEwoK8RxfNrBe96t8=;
 b=+RVvc3LtDXptJ2P2LQr6tUS+SJL7uHmQrS0q5pg7x8FZ8ae4KDRRcFDhM/jVZE8Ymy3ej2dGF
 Pq1bSCyP/jlBYSz4OjCqYsX1X0SudubWHrxbe7yKg+/jLKtrzRPja6l
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX5A8eUeABccWZ
 flZ46T4hXt29D0DDV9P996rw+xKq4jRD0GQyZg2iNVMcyY+FponqqwN5pNMlWRKm6ihEJiQs+GN
 qb+Hm8SoJcgmDBr2L5H9n34z7xDJs+SXpVIAk8XumTCfBMiVN7m22xYXlEzbQhSPE+1xqr9IqM1
 4ItLqVbm5Qrg0ieBO0Ht2gZSdBpcXoOm67tEmQM/bB/5SSHoDtLQbXsH1wbvd3YTgtifuv35w/o
 gPEt2S2myXS06wLOyI4pzzlSctL4KQLbkRym1GvDUJ5NLqkD5X1U17gpurYSIc+JHd4xvM8aPrj
 arU8EhHTMtYpsWbdWa9qBg+lOIigZCKbEjU6q0TRrUiDrweCmjSMAatuO/8vOec4S+1vELBjxu3
 pB2dMSZQQJXG1cYDhAgbTCBw0Tjscalq40jE/rEBzkayaVkexAa1ETWsYAyecDj/3X1+o2wdjzk
 At8ucRSc9o6Ps4THSXA==
X-Proofpoint-ORIG-GUID: CRMkH3vkQt62EX3NA-XZ4yTp1DYH2ahl
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b25035a cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=P-IC7800AAAA:8 a=EUspDBNiAAAA:8 a=Vjzh3eGJV6Wj_RHhdNYA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22 a=d3PnA9EDa4IxuAV0gXij:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfXxwbPXwfLHTxw
 7VS2jCq3e1NPJaZ7yhNs5EeKvSbEZE+GoR/u/tOn3/gHupb/96Gqnq8vfyuibb/GwOk3iuP9x2U
 6bMzjxS2PCTe4hHe5ziK4tuiOeZcDh4=
X-Proofpoint-GUID: CRMkH3vkQt62EX3NA-XZ4yTp1DYH2ahl
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 lowpriorityscore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180039
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_015643_666912_6B993A6A 
X-CRM114-Status: GOOD (  15.63  )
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

The return value is never checked by its sole caller and the speed
validation duplicates a check higher up the call stack.  Convert to
void and remove the dead code.

Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
Acked-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
 drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c | 10 +---------
 1 file changed, 1 insertion(+), 9 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
index d24509a4b4d7..f2428f0467bb 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
@@ -411,9 +411,8 @@ static int ethqos_dll_configure(struct qcom_ethqos *ethqos)
 	return 0;
 }
 
-static int ethqos_rgmii_macro_init(struct qcom_ethqos *ethqos, int speed)
+static void ethqos_rgmii_macro_init(struct qcom_ethqos *ethqos, int speed)
 {
-	struct device *dev = &ethqos->pdev->dev;
 	unsigned int prg_rclk_dly, loopback;
 	unsigned int phase_shift;
 
@@ -424,11 +423,6 @@ static int ethqos_rgmii_macro_init(struct qcom_ethqos *ethqos, int speed)
 	/* Select RGMII, write 0 to interface select */
 	rgmii_clrmask(ethqos, RGMII_CONFIG_INTF_SEL, RGMII_IO_MACRO_CONFIG);
 
-	if (speed != SPEED_1000 && speed != SPEED_100 && speed != SPEED_10) {
-		dev_err(dev, "Invalid speed %d\n", speed);
-		return -EINVAL;
-	}
-
 	rgmii_setmask(ethqos, RGMII_CONFIG_DDR_MODE, RGMII_IO_MACRO_CONFIG);
 
 	if (speed == SPEED_1000) {
@@ -519,8 +513,6 @@ static int ethqos_rgmii_macro_init(struct qcom_ethqos *ethqos, int speed)
 
 	rgmii_updatel(ethqos, RGMII_CONFIG_LOOPBACK_EN, loopback,
 		      RGMII_IO_MACRO_CONFIG);
-
-	return 0;
 }
 
 static void ethqos_fix_mac_speed_rgmii(void *bsp_priv,

-- 
2.34.1


