Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88FB8606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 17:20:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=O4TDD5YS;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e66k0HEL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HwJhKW01
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=P/K2W/Ywz4l40sv51f7YIZWcCfTzkBO+VzhyhOeqm7g=; b=O4TDD5YSDKXMfO
	bosU0IyXpe6gLvP1SxWYYxeu/UrlbYpVxV0GsznHalj5n4VjfzIwWbd70PwBb2fTSa19iDz9MlrRl
	y6bexAHOXpE1CfG8tgavZUwqX51AQRSt/iQhlJp+SRGfbblfskdABmsgtA+a2P9rDNrClh0nvrl5J
	iztIltyHp9U+qqnk1N5x3UNAtatjrjUePdaezkeNEDqRq58Hl69xiiz6/M2q2id2mQ3d2gAAjFZw2
	0YQ7RveQcgn5MKXDQPNS85vGbn98HB6sJtDRwiUsjh3TQSJyTmzzXGmFJX+qHpIym3pSEtEu0BbeW
	T/dyl5W5LArEGAnGPh7g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg3Xf-0000000BC7k-0Vut;
	Tue, 22 Dec 2026 17:20:51 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg3Xc-0000000BC5g-2f5U
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 17:20:50 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMH56nO1076354
	for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 17:20:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	P/K2W/Ywz4l40sv51f7YIZWcCfTzkBO+VzhyhOeqm7g=; b=e66k0HELJWzVTNhK
	rB1j0ktzGrQRDsDW6YVf2sWKf9Kzp+XjysDr7eks1cwX1bFaxK5AIL2OnbJ1h4Fu
	bsp1paFa+eDtmtgjsuD++tRHtKFERGgv95yXACbSHOm+uDJ+nyRu4YXi/PA885ky
	S2FzPAPfTRuV61aHkvpjeSFbV43dJAtf1RLcV10ovpN2hJKvPkMTzO+A7fSlZE+a
	i88iLPSVbFjGYympUDn1MGkiQDCofdcGYV5cRLIcUwdJm5Jaj0r2FzxzJrs6YBqN
	pGWeScWi5Vug8CGg4roILCeUgs9bDENXVi0ZGRTDmBOMf8lQvp0fVnRAmgBTbAAF
	zaE8Tg==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqr0ds9b1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 17:20:48 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3bba327a527so1432446a91.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 09:20:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797960047; x=1798564847; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P/K2W/Ywz4l40sv51f7YIZWcCfTzkBO+VzhyhOeqm7g=;
        b=HwJhKW0168MyFmlwneQxntk8PhQNEXmpjSGgLmqLwOEQnl1zp9bTPfQ/ITKela1JbT
         xsjKNwV2aMVFca8GqJA7luX38JwJX35KRP06bQvSRf8+7lyE57L2dmYFclMZbUjeW2bu
         /ar/AIOaJjx2EH5rPgHpEZhbQLMep1UeudcYulUhlVa6HL14cC3WYgxRuhGWFmibPkCo
         UoOgG8p1qkNzj8ImYMRZDm1bzF7Azs0z65CT/P6/dKRIA3/Yd3UtjsCyCpscQt9be+fI
         lgbOuDL4m4RcckKDdiTHd+rhnBDI1dzrmPCYna+9IadGmA6nbPVPGQN6kMQVcUuNBs6D
         QAaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797960047; x=1798564847;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P/K2W/Ywz4l40sv51f7YIZWcCfTzkBO+VzhyhOeqm7g=;
        b=O843doQ9XUAIFe4D4ywkIKl8ea74eaQi1TCBbvclH7wcWzn436NpA+xTKG0js/C5XK
         Af5R/P/4jazivkPuIuNldFKYxL00y1alnAjttn4y6NGthYuHhpxsEulJHHrYnUuRxMQd
         Xd16AhzExFSLLy2YBb87MGlJ5BG/4++9D2alkiBdaUP70bqlsijhkt14iE585jwY3ywQ
         vo/lS8I5Qa4AJLHpxmPccPGE24sPi7wP4xWRxXCs28r5DD/mXkzZoJt+Vq+qsmdTO9OF
         wDvhP6rmtlG52olD5iaCE+anp5RUn/LjwY9JGZzzWUCGEsvpTt4umdohXyk7qlvabKrL
         5Psg==
X-Forwarded-Encrypted: i=1; AL+hErHkq5LR9RicYJ4TvfLausyI2ONtk79jY4gEWGsZNJIvPnC7ETOKIxcLFP2fDCgZvEk5V1S9+XLBigv76cXxIlHr@lists.infradead.org
X-Gm-Message-State: AB4q+uElZKAQlTwmfytJN5c6fitbE43pOlju4pTcM99BZz096YzJ4E/o
	GFw1hVjEKXcUq9w86FOWmiAkpU5D7903ezImmgmojXnJQY79KskzNeH30BoeK3Z9IU8RVMaxQwp
	BRswW8YA1wTmDJLyYJZDfAInVulbB/Tkq1watMWOEcFmEIuoE85dNGhmhtgpjdHl0ob6rfnbfiU
	k3Vg==
X-Gm-Gg: AZFdTZcSLK05DplaleQRuxUBeTrt8B9RSYSSHf/OyPbUTeUEW/GvBchO05aBrSkh9OP
	WkIS3ryD3J7DkBaO95FPoOlni9dG3Z8Y923rhXh9tp+nYnoE5r9Io74DwUD+737X9yTtaor/1g2
	shNQwtFknFP9KJ2mD2ADqkO+1Vs4NJdxm0AUdNgp0pBQbRYQJP4vznefny0Eo05dGBnW2Hi/jY+
	Or9UaHTtiC+PktuRlp6QIM0xJKbkWx0gdQlS3LJN+V7oAmaAz1lqFf2HD6A0DvrCk0TSl/MDm5T
	gpJNVVVcdvVYKh/pnjf71paJHhpWHWb005NMkjJxhICHbH/KoDHzA5r4Qvek5xOXtgRGSOg5b6p
	Jvzw/BrNHm8BP30GITgiMly7ce3ZZREgo1TGMyNA5yKp8eoukSfK+nrXCZQ9mKOS4xjeKkM1HhA
	5Klb+xYCDpEjdz2Q==
X-Received: by 2002:a17:90a:9513:b0:3bb:7fcd:ba59 with SMTP id 98e67ed59e1d1-3bbbaf8fd45mr1892455a91.6.1797960047416;
        Tue, 22 Dec 2026 09:20:47 -0800 (PST)
X-Received: by 2002:a17:90a:9513:b0:3bb:7fcd:ba59 with SMTP id 98e67ed59e1d1-3bbbaf8fd45mr1892440a91.6.1797960046907;
        Tue, 22 Dec 2026 09:20:46 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6afbecfesm14187433a91.17.2026.12.22.09.20.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 09:20:46 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 22:49:47 +0530
Subject: [PATCH RFC net-next v2 01/11] dt-bindings: net: pcs: describe
 Qualcomm XPCS
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-qcom_xpcs_nord_emac-v2-1-8c0578d96f8a@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797960026; l=2405;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=Y/cDPmI4wnef6HlE3HqYYbK49FjDsIUz5jxzowN+cuk=;
 b=YkqcwPg0NuEbNK8y1KhBwaRs3zg6ufRdbJhLK6K7S7AnS7II+RNkD7v569OhsFZVQJJpcpU8X
 ToTQNYRt1vGA8yl0Wo1/MhraWcp9TPqYKh0VDBKGZEn8TLTFRsuFkxm
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-GUID: hsMetQn5tgYLGPrhwgnQh2ciId_jOoLH
X-Authority-Analysis: v=2.4 cv=Lq0HWXdc c=1 sm=1 tr=0 ts=6b2ab170 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=S20prIfZlSYRO2Q4JxwA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-ORIG-GUID: hsMetQn5tgYLGPrhwgnQh2ciId_jOoLH
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA1MyBTYWx0ZWRfXxNJVgduUXX3D
 gGCfciQWEynBS/f16KwyAVaah8Fm5TTxGRJ57LoUrDovBptKZVvqOxD2g77Xbg34eKQjitpXNCJ
 thF0IPv0iaG362decGcicxvKO+1tbu4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA1MyBTYWx0ZWRfX+EcOWh0rXFpH
 7vnT7AvVmElwD55Ud7QwxlmyvPZwbyDsfMJKdgls+i7mzYSJhQOvv7uOWcya/8H+X78rSr452Dh
 0EYBI6qQEuwvAE4mRrBMlznmJ5OphOhAR8INUFa8PwtD8i7UmC54dC3l0T0U8U8uGIhJmTxlvjL
 eCiomj0UtcNkKrKkKtLxVO4Hi94t9tL07r1Ln/rIhwOHO2OyuCB80G8gdmEPgTHokOeEDTqt4h2
 JXdb7slrqhU98h/1FEPyWmGFRM2g+exeE+B5e4QXhrN14M9GP6y7y1e5UsrBk6eATONCwaRKVnv
 FaHeNoR+sNk3Xi02Z1ZL4a1FOREQ0J4L3J8lXCXoiLeuPNlOfx6qRckI/sVw7skI3BcXR/E5V0k
 VSiL2L7nsLDWeWYb2xYK0+u3Fh4yk65SROsPcRQvXdM3PKmzEpp9Ze2Am/p1VCD3koYgS/LZ+O+
 +iIhTWpqaAcoQ1Sw8Eg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_05,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 malwarescore=0 phishscore=0 impostorscore=0
 lowpriorityscore=0 priorityscore=1501 adultscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220053
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_092048_687383_65E1B908 
X-CRM114-Status: GOOD (  16.74  )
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

Describe the Qualcomm DesignWare XPCS register aperture, its
register-interface clock and the optional EEE clock. Nord is the first
supported SoC integration.

This binding is derived from rockchip,rk3568-xpcs.yaml, with one notable
difference: the SerDes is owned by the MAC rather than the Qualcomm
XPCS.

Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
 .../bindings/net/pcs/qcom,nord-dw-xpcs.yaml        | 65 ++++++++++++++++++++++
 1 file changed, 65 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/pcs/qcom,nord-dw-xpcs.yaml b/Documentation/devicetree/bindings/net/pcs/qcom,nord-dw-xpcs.yaml
new file mode 100644
index 000000000000..4d19efa2ae40
--- /dev/null
+++ b/Documentation/devicetree/bindings/net/pcs/qcom,nord-dw-xpcs.yaml
@@ -0,0 +1,65 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/net/pcs/qcom,nord-dw-xpcs.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm DesignWare Ethernet PCS
+
+maintainers:
+  - Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
+
+description:
+  Qualcomm SoCs implement a Synopsys DesignWare XPCS with separate memory
+  windows for the IEEE Clause 45 PCS registers and the vendor PCS and MII
+  registers. Each 16-bit register occupies a 32-bit word. The PMA is provided
+  by an external SerDes.
+
+properties:
+  compatible:
+    const: qcom,nord-dw-xpcs
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    minItems: 1
+    items:
+      - description: Register interface clock
+      - description: Optional XPCS EEE clock
+
+  clock-names:
+    minItems: 1
+    items:
+      - const: csr
+      - const: eee
+
+  power-domains:
+    maxItems: 1
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - clock-names
+  - power-domains
+
+additionalProperties: false
+
+examples:
+  - |
+    ethernet-pcs@1a14000 {
+      compatible = "qcom,nord-dw-xpcs";
+      reg = <0x01a14000 0x5100>;
+      clocks = <&csr_clk>, <&eee_clk>;
+      clock-names = "csr", "eee";
+      power-domains = <&power_controller 0>;
+    };
+  - |
+    ethernet-pcs@1a94000 {
+      compatible = "qcom,nord-dw-xpcs";
+      reg = <0x01a94000 0x5100>;
+      clocks = <&csr_clk>;
+      clock-names = "csr";
+      power-domains = <&power_controller 0>;
+    };

-- 
2.34.1


