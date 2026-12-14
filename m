Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D399B606A336
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 14:54:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=McBMbrEL;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=X8Ui7l/V;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G74+KL2t
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=axGLWmtidPhO3L+75bMr1aFJDxlJul/pLSoRq58+U1g=; b=McBMbrEL+JjMbW
	8j6zIez4RQJu+uP/S2I4jvTLEPcmYuTzPN59pl+jyQ4VsKKv9rwJfkdGc4IbszL+d7GNupX+bi0mU
	xdsgzXRc0N014yojT28QKQm/CjM7rHjKkPwql88EPOrqwfeoZqBeHrb9P1IK63rj6QjjFwGp8TyVW
	pafa8TH0BmZfniChzBFEYEXJUBukmevvg3skx76krnMbPZ03nZPmBlK7L2/SCw9iu7JqWZMIv80jL
	xV5/rO21qNKKLX7HWrGuMPmM2O4VJNPHPN35sEO9eKbx1WYo11b9XmdtgYiIB/jz6Ps6/VMJEY/zB
	8yXp3J9W29px6tDZw6PA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7RC-00000007ubz-37uU;
	Mon, 14 Dec 2026 14:54:02 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7RA-00000007uaG-0fvd
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 14:54:01 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDjrCd3671813
	for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 14:53:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	axGLWmtidPhO3L+75bMr1aFJDxlJul/pLSoRq58+U1g=; b=X8Ui7l/V/w/+H9Mm
	vLVyac/biBCVUrrZZejoQWeqInM5kBjMEN3Bk0o2tQEnANzv0J8FPaoHDgpKvLmA
	DoKQoHuMIOEGcbthUAn+wTZn/pZdNv3qbaTGyQ0zkXu4PrfE7WAD71gqgqJrTEa5
	fw9co/8eO4D+IB9g+7BQ65aBJ+lUhiuagq/9pV/R9+BMzMY2e2T6M+HUil1OfyuQ
	o1dAQD0D1OjRqPFkBMEPyM7W+0oFHR1IDodbkMXRdmLUm4ff7BqqaM7VRNZAINmg
	vd39JfKs56AVAtt4otsN034I8pZ3B3W0rcuNvcy6V6GwlMbIi/mMwTB1rtxq8T6g
	ih9KtA==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf1kru3f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 14:53:59 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b3fd219d07so376040a91.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 06:53:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797260038; x=1797864838; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=axGLWmtidPhO3L+75bMr1aFJDxlJul/pLSoRq58+U1g=;
        b=G74+KL2tbZRbzD03gWn7S8BCm71v288pOUmyQH3nx264DmcFtPylv9IgWeCfNOUddf
         vtYk2Qn5wxs5lLmC2NKvAsTQ8u4PQ/A8dZBN7tbf5E5v12SahXwJ5h0t+rJ15B5ThJVV
         lygyq187kGICM8kzH9l5O0OxmlyL8Z3rPn19FFqE6fj0k7zCg4W1i9jtTbqDEAc6J+Z3
         nYssCJNo2YKXtCcry6aVQ6ETDCYnpSddYfB1DcclEUXbpkSEalmmsV4PQ+ZUEwBremG1
         LKE00t7DS6Y/RuuotTinTCD6PaKZeKS1b3SVcy/x/si2i2YhCV9ypugOkPd4ioVNvyLG
         dyAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260038; x=1797864838;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=axGLWmtidPhO3L+75bMr1aFJDxlJul/pLSoRq58+U1g=;
        b=Ejz5rx8gH6pKsxfTaz/GcHu0E6ZMJkW5q6bNf65sqFvh2QRHbPIjp6cp6LRdLpPP2X
         KM0A/ka1AegkFVPlnDcgJi0XOkaW95Id46JpvRiAEk79d5AuOhXmQK25Wyjq6hQVKrRL
         fp3rO68wlu3G7sps4DCay2H7MfRNNclOa8qOD9uSsbutmyOHH+EZxNZog4CN+uuVilg9
         jyFVx044OaR7F6iPiv4Kcg4rtp4vgSWmCTKNKkT6lEeGcRc1sTDmyB0WfDzVHkenrh45
         WR6e/XBjmjz7eULRGNAmbYXXyQ5DF/Zzm+jmbGIzOa1JsTBHvPPoWxamJ0pG2MvdiXj6
         MOqA==
X-Forwarded-Encrypted: i=1; AL+hErGKAsNtLxcscqYONNacNtNTn5PdPgvwoswWfUNLEdu5ux5AU1CYDs8+YNFISnQWtZhRyb0m6CZmVZliyvJChPh3@lists.infradead.org
X-Gm-Message-State: AB4q+uE+8MW5sBZ2a9n8NSJxC3MFkhFDqHy/z5ZGuF4QwWRnRYFijAZG
	Dq8a1hLTXhK1kPUJ7Y9PLe9Hj8L4Jz69KpChxiOL17Fm/qP+tWAnHY3ilHOXxgoy8wIsIHXz+B7
	wr0My0xPbiNPJAQLzoYXC+go97+6XN2YryQjXK2fXoBJ/FkzB0vLD3QZaV8XCatmJEiarxpmNFt
	ojwQ==
X-Gm-Gg: AZFdTZeUpjifxSp8zags4hE7mObB3gnILAkTzO5pcfY5mex/wPW/UN/6ZC8f1ZbSBx9
	PCyQgoTZW/ObbjNC12QPNHQh0dO2dbcJna0uvLVtFvxLaQnRO3Trwd9fW7GL8Q2kAV7IY4vm3UU
	/3+O1Rdj5UbUFTfh4ILDIcOemVyLSKAoJnzyGPlGKjbxFeXLiBXSH9D9Sju766+V4VD0zU0Sz7H
	v8ZTAtlJqlaKSv3J2mKLBo3L6nCaBE1+7mSMUPjErEjZFY0jPqKcf4ufRxLV1inJKA/Bq85yV3y
	mroc6j4WxCobYrtOt9O2kkp1VYhn6iuIJ//NVNJRBKBbjLvDZMTlMQFMIOe6nESg7c9OpyM0SqN
	VGLtKbWS3oh2NZZzFJMRecIR4C1ECaYSrL4/PTtO3Ru0cqJ7H8DBkpHMBme5SK/U+wxr/Mwhmxb
	cpQMY=
X-Received: by 2002:a17:90b:4c85:b0:3ac:8897:7baa with SMTP id 98e67ed59e1d1-3b8e06c1b80mr5325350a91.40.1797260038047;
        Mon, 14 Dec 2026 06:53:58 -0800 (PST)
X-Received: by 2002:a17:90b:4c85:b0:3ac:8897:7baa with SMTP id 98e67ed59e1d1-3b8e06c1b80mr5325322a91.40.1797260037551;
        Mon, 14 Dec 2026 06:53:57 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b57f84bsm320236a91.11.2026.12.14.06.53.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:53:57 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 20:23:11 +0530
Subject: [PATCH net-next v5 04/10] net: stmmac: qcom-ethqos: convert
 ethqos_rgmii_macro_init() to void
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-shikra_ethernet-v5-4-ea0221089a80@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797259997; l=1924;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=h8iKXwGfP4z+zw3C5X6I1w9ChDSEwoK8RxfNrBe96t8=;
 b=udPed/e1OEADTAGoZc7HUTri8bG7J9xY29xzFXTHNqUKzhWok/Mo4gA0BUtRVDdbBjWh+Ngf1
 3eDIH1wtpdvDP8nNkYW6JGdLcPYJ/T98z4xGgV2j0PtW1Kje8xq+g1B
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfXwVHH5v7Wkwfv
 qr2zLVzcbqMB4gsqyPwyg0czCEiQRGJ0cxf6RPBY9KXgwjUugf1oXRxIFpmm+Nue5GzD8UKZFv3
 uqWQ+Phgl/ozLXjPZzOmIgLLypq59DU7lvXp6eJmEJPpbOL2pMAaUDsMb9yXP55GD09umQbeI17
 QYegC4SSt6AOwBDVvkT778SZ/flupBDyX0Lh/l1Kxm7EAVA672EyF4R05wJ/SSQ0ePEFx+dns+T
 DPyz2tti/AVLmIkGYNsvFAzbj+WyBIig0DEtgJQ72GwE0A6bO6s3qEeZQTbQXB5HrgSJkhOPTfj
 BGFIPE8W7wsFl4JtAEpuB4Ady5gaesvUnXIYwO3xav5lN9WQpcjkjgd1t0cyqIgFSG1ORjqjTsO
 lPcptDx3MEmjp8ivrU6g6FjDGW1/T8sVHTycD/GDObTzPPefIR70MitccPzk2EuCw44W6YPFjwj
 623VrZyP11wpzifXVOA==
X-Authority-Analysis: v=2.4 cv=VpS2kO2n c=1 sm=1 tr=0 ts=6b200307 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=P-IC7800AAAA:8 a=EUspDBNiAAAA:8 a=Vjzh3eGJV6Wj_RHhdNYA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22 a=d3PnA9EDa4IxuAV0gXij:22
X-Proofpoint-GUID: UkwLKmGcGLSdenDxB1x_Z01r5aqdWKt3
X-Proofpoint-ORIG-GUID: UkwLKmGcGLSdenDxB1x_Z01r5aqdWKt3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfX+3i1NH9fiNih
 fFJ1UhfOMBb3XtKulDch7ziFiSyt+U41hGNL0fYyVpruTG0yLjorFg/mNt9S1TVvxI9cnJvoS+b
 3+Nd1y2cCB+RapiEryfONmbiOpUNfZc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 impostorscore=0 malwarescore=0 bulkscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140059
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_065400_335923_877C6FC9 
X-CRM114-Status: GOOD (  16.39  )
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


