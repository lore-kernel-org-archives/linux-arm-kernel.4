Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 727EB606A334
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 17:22:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=G5R4dKCf;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=omHC3UzW;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VhmTs3dy;
	dkim=neutral header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dn9tl/VV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=tJKwGWq7qapVLgCqBG3D+GCdraKz1DEufezyac3+Q0g=; b=G5R4dKCf6Mvwox
	RAKo4Vm01x/9dTVJEiONuDY3ABodX1h9Ylj2LGJvBveaXYRmHI0LhQqeUS4zL74rEV7Z9Apr28xhb
	307GdkxQ3D4LcMmCD55oHtKW90yKZ4cqxtpWdb3QazCXQ7Vv1YcFB+SMzJsRP7IrzpYujTQKfVeB1
	BPjshwYVyy93FV/0Vt5F7xnEB1t9gNqzhe8+36HF3lkuHptENnUI2ZEORbvQrxBC3p+5w1B+usiXj
	iLRKVqaUWV1k9/Ov55/0mBb0q0aZ68JdFIIKdjQvRFqUiHN8H500SOkgRgucYYiQvoa9pas4TKWBS
	qDaJqm/5D1y9zt5vi5UQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg3ZA-0000000BDNf-0faa;
	Tue, 22 Dec 2026 17:22:24 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg3Z5-0000000BDIo-0zs0
	for linux-arm-kernel@bombadil.infradead.org;
	Tue, 22 Dec 2026 17:22:19 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=tJKwGWq7qapVLgCqBG3D+GCdraKz1DEufezyac3+Q0g=; b=omHC3UzWD1JRvNRZZpyinuqHp/
	fl/21/tbM0Rzzq8jQnIyFO2fzlQVE1kQLL2bAleUBWpo/TN2DYPoZq0BdLc0b8Jv+BxeEvIB2b1NB
	P1KFk2RSBVcyOroAEiTcBBwUKmM5c8WBXNi8h/a2vjGLbQN++UsMj3O5H70CmJ9+M4bppMTAP/pXN
	ejAKlYrXFv5mbTi4Sdb9HEJ1lqR7aHNUrGPc//PTCZkakhAnBHRSIGf+B0KsDKAEGU2xd4EqTla0n
	XcsSd2xhqMlkNNyVKnlkBoEh7aCDnfZMMMh2qQzh4EKC3ZiLLk6y5EoTg3Y/nLmLLPL+sWIs6XPAm
	ytb27S7w==;
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg3Z0-0000000BXTx-2rHW
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 17:22:17 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMH4Z2D833705
	for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 17:22:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	tJKwGWq7qapVLgCqBG3D+GCdraKz1DEufezyac3+Q0g=; b=VhmTs3dy+Owgd0xs
	V4kdGTjYWHARYZer2qYh0sm9Spr+IQvphHi60wD2+PD/cLmcy3WKX+f0bXznCZRu
	S3tnC2ekMBKw4WwBAdyVflUIaOYRc+rnXF3EqezidU9Z3SjjEkCboLxABCh/gdAO
	bxwucJJTgSRu598SXDFuGSCiEcq3STpZy9ALmaDslzGae2zQvGQ2/XEF1tCdsZ/2
	9v4l37MWFwnoYHrR/X0dTCY6X7vXgzE14qttyyK/SZYdKx+gN7cFQPDKa5Q/L5Ll
	of5qK3p72TfTyI9Hp1/d0u8bjnC2h0c5hV5B4x81gdf5zksmI/0LCu62iJGjFqju
	P7ijAQ==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqm1tj8jk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 17:22:09 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b9618804bdso1050047a91.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 09:22:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797960129; x=1798564929; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tJKwGWq7qapVLgCqBG3D+GCdraKz1DEufezyac3+Q0g=;
        b=dn9tl/VVZIyLYLdy9SyaMmnAy7te/g7siXkM4CLae74rHrw8eOTBXtLajTGdViQdyy
         y2yt2RZ9jolbWVfwkxNUaP8gn/H4wREw84Z2b8z+cVFmm4Y4Jj8oWBnEi9939Hk3ZFYu
         1iZoAOosnh9qEmT7KxO9SLFyPmKOYoV1NktoZLvetBalJevnlOIK8Rhu5NpETzLohxUt
         iqF1cyTy2KvC7BS/APFZXa2SogpwzoAf4YpC2XWcjf+MzOcdEfXg+KDH2t8Af6X7kt9i
         IxevMQ5dtTmwUsgtqlxuJcSCp6B0F/u3n5xowLx5NNVjeO+gV2iW3N+afK+iQBYzof+B
         8QbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797960129; x=1798564929;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tJKwGWq7qapVLgCqBG3D+GCdraKz1DEufezyac3+Q0g=;
        b=rRzz4NaqLbJ1HrB+jSl2CQ+L3N6MtQTU4w66pUrwB0NynSiZvT7kyGG1LwJSL+uatD
         zbZwfiCcsTuChxFmrj1omZr00LIuepYN6f330Zr2EMy5iVRRLTUMNKP3YMLvw2HCcwoE
         hyUI57zZNDgfmQPgxIpwEa4CH5J57xYm1jLOMQwjZ6qEuIPlkBf06ZcP4btYMgbssoX9
         ktE7lZEB5/R6Ux+I1oXQV01BOf3+obE0rrQtVSE9hhbeqiHFNisf94FwF0PyKmKBTyfD
         V1yi16szZE+wdxlM1fOvThvicc0Jyp/PrVCeGg/JrSuXGQPkgb/m4WKGQrHW2Bzq8KJy
         5L7Q==
X-Forwarded-Encrypted: i=1; AL+hErEA+McJ+RSVn9IVGcIWra7a+h9KaeKpsFqUO9d0t05Hl7pT7CQqaM9LIXP3N2hhbfNwSjGGZvkAqZlXHcysWIRS@lists.infradead.org
X-Gm-Message-State: AB4q+uEddil8TpGo4DwxqR6hQuU5NYilg6QSxZWMVR+EJ0jdsYB2POmu
	z0UFNhQC+WTRlLld4Z3jVyEJXI825VmHvabDhoPSQdewWwh4sQhatxjGdwhv9VDkdRPuFtnSU9/
	+2vHMMpcxctBbHALbH9zHk+brAe8hQmis26R9P55WqLePUnC7+3I/jlpR04zS9/jM4pa40EvKQx
	LSqw==
X-Gm-Gg: AZFdTZfxvazvd6Y1sCh00eQzmBnUbdUd3EU+EOUNrBBMVE8wiQSx5X1l4puQOti/Hkx
	RVVSMAl6HOWoGHszu9eXicNHDvUF9Zgtwz0Hpwi7zPxziScMYKmfJZyj5SSZxEtkvsCEktkPID+
	WxSBB/3MLdvx5QCMft5S8pM76K6VKch9bt0I5q5xQEs5A9Nae5PKzn3X+FQy7PYyzJ+w8EkVqrk
	fBlUuMBl1WoInH2tDwAkSx1Pd04pPqDn1vt52Bxm1+3a2Ji3yBzBHYKL3FBG4s7+oqA9ofKertI
	NF1vBnX6y7mzsDyeo8ce1qlpPk2uvG/fcEdYxpRxt63ZhQeMy28GeGouj1lwbVaOC+o4aZu+1g4
	GVWJ2pF94lh0As78avMiRIvm7K3zWPfk0GoRFpT2iIEK6Mr0A9LMaFxuu7pULghgP44R+UopBYP
	n6Ad8KZIBdfBBiiQ==
X-Received: by 2002:a17:90a:d00c:b0:3bb:8e3c:38c with SMTP id 98e67ed59e1d1-3bbbb9da8b6mr2644707a91.57.1797960128882;
        Tue, 22 Dec 2026 09:22:08 -0800 (PST)
X-Received: by 2002:a17:90a:d00c:b0:3bb:8e3c:38c with SMTP id 98e67ed59e1d1-3bbbb9da8b6mr2644687a91.57.1797960128381;
        Tue, 22 Dec 2026 09:22:08 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6afbecfesm14187433a91.17.2026.12.22.09.21.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 09:22:08 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 22:49:55 +0530
Subject: [PATCH RFC net-next v2 09/11] net: stmmac: qcom-ethqos: Support
 external XPCS
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-qcom_xpcs_nord_emac-v2-9-8c0578d96f8a@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797960026; l=2577;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=KN31fQSRCfE+n9MfOjXYZGvgt83cuEiNbiVt+tF31RQ=;
 b=vMgzdQELF52g9E8ud+F5cbVFkVaM7IRNHPdoFwB4DYSuUGppTmr7HyIc1+bgGVrRGigMeUUr2
 S2dYCJl5s4sDnxZjB/HtAHI3swfO2m0SZb/T3NApVBu+Cx4DjJ7/rjf
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA1MyBTYWx0ZWRfX2bp1+sR1HAXJ
 igs8fd719q0c6EMJ02j/HwNGEOdkIgIcF/UXl/B3oBRJGAXh2r2u4pnxwsiO926KaKx1dcIogEP
 JofAwIqB/i/tfjSgVPXHxZPz6+/ms9o=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA1MyBTYWx0ZWRfXyVNqLMW10lL7
 Uzfg22q/a7ztgVkc93hpGAj2BIFbuCViXbKcJ3SOFdvscoK4dWvttcrCZ896CVi8ZUNciIwxIQe
 nL6BahkFHW4+urFfjbaLQAXNstOjvbhfPVFmxY0eHtABcbgddE097aquFx0JiIl1gV9INhV6Pl9
 NW8bG9vxpbXMfJ4aq49OJU0mkUftF8MBlJvfRea/3fei28jNDWl+GaSfSOy1t+9v2bKeke5nxD6
 2srN+nhFKGJzxoPc30DasMqCqVaSwPGmz/XPx+fqHXapDGpZPkr90aURr5N2AXR6DjsSsh6F4ut
 lWPH59MPJ6lPJfm96QzumBDuH89+29RRP/oTKTbJX8nakcoaXXogdh9XknH/GDlwuBBvzWi2jrZ
 LrG6XLN4yDIri4/JoDGJM6TPUiMde9UacYENdZ/aK1X+tKYNLwoIX54yW2lDaTCAVWhYs0dmxHj
 s1e1pyWFVjtcY8tC1+Q==
X-Authority-Analysis: v=2.4 cv=FpuQbGrq c=1 sm=1 tr=0 ts=6b2ab1c1 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=FcZ8Y1R_wLkId1s34sQA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-GUID: FLq0nK2yXQVtPuIhIPygRGqahAZRRBMC
X-Proofpoint-ORIG-GUID: FLq0nK2yXQVtPuIhIPygRGqahAZRRBMC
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
X-CRM114-CacheID: sfid-20261222_172215_220140_3DDE42D9 
X-CRM114-Status: GOOD (  19.54  )
X-Spam-Score: -0.9 (/)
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

Add support for an external XPCS, following the Intel stmmac glue
driver.

Resolve pcs-handle in the PCS initialization callback and create the
XPCS with xpcs_create_fwnode(). Destroy it through the matching exit
callback and return the phylink PCS from select_pcs().

Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
 .../ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c    | 45 ++++++++++++++++++++++
 1 file changed, 45 insertions(+)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
index d24509a4b4d7..a5f0be3dbfd1 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
@@ -5,9 +5,11 @@
 #include <linux/of.h>
 #include <linux/of_net.h>
 #include <linux/platform_device.h>
+#include <linux/pcs/pcs-xpcs.h>
 #include <linux/pm_domain.h>
 #include <linux/phy.h>
 #include <linux/phy/phy.h>
+#include <linux/property.h>
 
 #include "stmmac.h"
 #include "stmmac_platform.h"
@@ -869,6 +871,43 @@ static int ethqos_scmi_setup(struct qcom_ethqos *ethqos,
 	return 0;
 }
 
+static int qcom_ethqos_pcs_init(struct stmmac_priv *priv)
+{
+	struct fwnode_handle *pcsnode;
+	struct dw_xpcs *xpcs;
+
+	pcsnode = fwnode_find_reference(dev_fwnode(priv->device),
+					"pcs-handle", 0);
+	if (IS_ERR(pcsnode))
+		return PTR_ERR(pcsnode);
+
+	xpcs = xpcs_create_fwnode(pcsnode);
+	fwnode_handle_put(pcsnode);
+	if (IS_ERR(xpcs))
+		return PTR_ERR(xpcs);
+
+	priv->hw->xpcs = xpcs;
+	return 0;
+}
+
+static void qcom_ethqos_pcs_exit(struct stmmac_priv *priv)
+{
+	if (!priv->hw->xpcs)
+		return;
+
+	xpcs_destroy(priv->hw->xpcs);
+	priv->hw->xpcs = NULL;
+}
+
+static struct phylink_pcs *
+qcom_ethqos_select_pcs(struct stmmac_priv *priv, phy_interface_t interface)
+{
+	if (!priv->hw->xpcs)
+		return NULL;
+
+	return xpcs_to_phylink_pcs(priv->hw->xpcs);
+}
+
 static int qcom_ethqos_probe(struct platform_device *pdev)
 {
 	struct device_node *np = pdev->dev.of_node;
@@ -956,6 +995,12 @@ static int qcom_ethqos_probe(struct platform_device *pdev)
 	for (i = 1; i < plat_dat->tx_queues_to_use; i++)
 		plat_dat->tx_queues_cfg[i].tbs_en = 1;
 
+	if (fwnode_property_present(dev_fwnode(dev), "pcs-handle")) {
+		plat_dat->pcs_init = qcom_ethqos_pcs_init;
+		plat_dat->pcs_exit = qcom_ethqos_pcs_exit;
+		plat_dat->select_pcs = qcom_ethqos_select_pcs;
+	}
+
 	return devm_stmmac_pltfr_probe(pdev, plat_dat, &stmmac_res);
 }
 

-- 
2.34.1


