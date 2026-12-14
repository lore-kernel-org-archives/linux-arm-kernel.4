Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 916D060A2607
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 14:53:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kdhjMVNM;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=c6/hokSL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ci8EfOiM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=m9NRauwr13ELGd6nlo5+UWPqnCr39YzrR+otDi3zCsE=; b=kdhjMVNM7j5PyA
	PdOjSfs4x3q1MMpxoeSRZlUL1i/qALFHxpi56kUN0YobR7bX+Mlu6EMaKw8xqvFlA6Ja+VyX+8ZEI
	+GQED8G29XOplC8InvaiKOqg0ENJfP7/0CfbLq64ZZ4St0P4iS3aGtsg8eq/DIbX8XOkC5IzHNEB8
	4+0TcaG+IJALj4YbYth20tizfkaYmCw3AkB8wQyXh9kb+2fp5HbjyBij+7/5gJ8J0G5BtrkGkIqIu
	CNJdNaqWPW8MMdEJTLgKFRSEZQVkkR9P+F2AgZuQpMJkHxyvXwMh0z0+/9UKAf3Z/brC8noPtOho6
	BQdZAI6czEeCB5Vay/ig==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7Qx-00000007uTK-1z6L;
	Mon, 14 Dec 2026 14:53:47 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7Qu-00000007uRq-2gWq
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 14:53:46 +0000
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDk9vn3114167
	for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 14:53:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	m9NRauwr13ELGd6nlo5+UWPqnCr39YzrR+otDi3zCsE=; b=c6/hokSL9TvCctnF
	zfp1++vNu3kNSY9hlSGIFu9xeoNkuC7IyNbDh6FqVXnuBiAHee7DyGOuV84Vf5Yq
	0QfIBRqZtQ0zq8jneowZFGX0D3z7cTEmZsnTybdvYOrXdXoUDCyyzW75Qvq6J788
	eQBLgTH4s0nviRjzagdFAKsoONjZvTamjiOTCijwrw9D41sd5TGelAYV22UA0rvI
	10b/oaUSFR9PzKmkEb0MJFXIQR1JGWZtpP33eX361KnvfljOLu2RK+cM+9OE7OJF
	jTlV1a45avb/rUSxhVJVbojDpFDcACOYs6t5ZQMLKxm60OR1q2vugP/J+6J0wsJD
	8NxVNg==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjgtfge8u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 14:53:43 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e2c860dbd2so62604b3a.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 06:53:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797260022; x=1797864822; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m9NRauwr13ELGd6nlo5+UWPqnCr39YzrR+otDi3zCsE=;
        b=ci8EfOiMZrkDOWIWeLk9xZ6Ik8oyqOoQLtxUYPyUKwz68KMvlLJkiaZjJB6LAZtnz8
         YLjfYfceOj5DqZmYG798vdblKbb0qybrz0BEcnNFW0IDCRoefzRdnw42rqr+HAGTa1GJ
         fKZgZTKJ2cPq6JxIbWB/8MWoNofnF+gTlUhk3Q4+lnAlUMqmWmg1kEZtYanpKTVuMKEg
         iNqpN6aFKPJ1D/K+eSJt2xkJElbIGfGlh2WKbJcf5Dk8IbnxtP7pXrrJOudpbPxMfqCK
         xH1WlTzH2Ttmc22qao/SKCV56M3FuS3+QzFZopKLyu1W5UpfCFdaTh51s20d9/DiTz93
         yuhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260022; x=1797864822;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m9NRauwr13ELGd6nlo5+UWPqnCr39YzrR+otDi3zCsE=;
        b=obK6GkwSRXcuby2Rd3j7FtWV63sO97KDpDI2ZcOQr0pM4Qi8B3POmQBt+gn2wUTiU8
         MZImB9xKo8+/qYsuq22exgUhGd3+q8zKE1CzKcmJsyYW0IYBfun41DbkHEQnQgxghRvR
         EjxjqWRUbOlWb9F5LUeamBAhzygYL7sWNjwlltKk+0CLJoqNkI+k7haihcEsD2Chowm2
         IZ3Xq4FthBFe6JWB1vtrr1VnvUQ1DHvpCTzApxHMwt9O2aHaKwaKEmCTiuCjdaiR+TW9
         9tRdBfpiOoy6XOkQTJ07CqJu2RVdHlYZuEDCuR15DJXxKxJsee8rbqSH5mS22xytInrw
         L/bg==
X-Forwarded-Encrypted: i=1; AL+hErE8MVh9Pbn1e8g5IfNqf9P+5QMrFe7vOT2FeUiypE+CDMd53XHjR5jOWg8PGcdPp0D+Bntg62LcnIjTw39+H1I0@lists.infradead.org
X-Gm-Message-State: AB4q+uGTuSY50AoxaqxcYrnjuWTMWDVPiYWAKKcn9ESpVaQe+P+8lcMK
	wiVgx4ahvZZgDhyvFmwkTHtH/+1gO0qXrCkA/FHJOlnewZ4xASX03ajk+49CnwCgeFBqUJZdklJ
	MPkEs2dTT0E9I5x6G8ibA4M8paRhgP32SYNrebzov8eRXY38HJuEKLJLd+BtPTXz+NM7zYwCBwX
	uzXg==
X-Gm-Gg: AZFdTZfKDtXI9MKAEmhcTb5ksqcjx4YBn2EQOmhEtNat8C11pnRZFsM6i8YBvCoLyUu
	wNYoMqOhU8CCPsbjuHHA+PcnxeNOVIEEtzgNJVdJXHrZ1K6ti63Y1DUKCu9fzoQyZvGoWKM768J
	4S8sTcFOAzF6nyVt9uSTQBewY8Okqc3H92lt5RLq2OwMtCWvhifxvdgVcW8m8qHLfu0zc2oaM0c
	cMocZcT4PGJXClPFlJoZJI2Yvs2qeQbyNB9sPADcjqZi2mcS26Zs9p98xrA/udfcRcFG0vLHB4+
	HF88bAerCZiuJ3L8878yuwJTXCcAFWKiNSuT0EFR97ku+TkLytK7md+2pCKBnaZnucB3sLofj/o
	VFRCeHT2kN8uQhojWZK1NF8FlxF15LZTL3fUTin3/3qKy0XARAGES4AR1SeolobBEH+ScwtBA4P
	GRDM4=
X-Received: by 2002:a17:90b:4d84:b0:3b3:b414:9aaf with SMTP id 98e67ed59e1d1-3b92b2ec5ebmr156891a91.27.1797260022132;
        Mon, 14 Dec 2026 06:53:42 -0800 (PST)
X-Received: by 2002:a17:90b:4d84:b0:3b3:b414:9aaf with SMTP id 98e67ed59e1d1-3b92b2ec5ebmr156869a91.27.1797260021544;
        Mon, 14 Dec 2026 06:53:41 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b57f84bsm320236a91.11.2026.12.14.06.53.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:53:41 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 20:23:09 +0530
Subject: [PATCH net-next v5 02/10] net: phy: dp83867: add regulator supply
 management
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-shikra_ethernet-v5-2-ea0221089a80@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797259997; l=3213;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=jQNQlA9dq6kjGwrdhAwRCGfA6ud2KOs3osJw+oIMTK4=;
 b=IXqQv4xl0/ArNumQjYsAxpR5Ax3hikOHh/mkvfVG5rMwQrwyRh63NE5tdvq6okJuEFKROYNXO
 5s7OZDFhW2wCSWqmk0l+b73kY7+oYTVmkWD8YEOB/VGblcRSdvLGOgA
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-GUID: WZQ9-SniUHlWyxxZlCfwOvgyzYIYg6Oc
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfXyhzSSrCOfw7C
 waqllUNYahK6qjfllsDRT2awQxAxQGGQXlzc0eS6sfSq3bDcP0DdwYMhjhrBFb7Cv0MOWBtm0U3
 PdhPtUaYYNyqfy6FHSKS2Ui/cmMREAdmrXky3/h+RrpXjAD5J83D8kPjPzp44Le4ZIem2JOCFWw
 8P0l2rBG05ha/037wFYiG+MShtWeeoXjPkL5nhSaJabu94rqzYaG2k6u9Mu6F8QqKYRaR6mx/Nh
 nZsWPdlugPL1SOpPnp5P4H3yvJ6cDHuDoUCRuu39iVLPrA/scXfdAmO0Q8mHyRPp9cCk6BlC+S8
 e3p2/SKWuuhaYtCyLdW88p/27NClkhygVdGQ4cqwODE6T/MXYtGXHWJNxlAaoIDfRXXpbzlSFC0
 Z8eMHaf8T7Zn37S3qixj+XSjdM3p7rQiTifYW9uif8jsMQnc90n7j8svwVS4oFNfTPCreD8gmB4
 DObZYqUkVh49WEerwsA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfX4TfLEZV7Fu8w
 scKO1vnWI9MUW34C8+IBY1q0gPDYFlSIaO+GAu9rzZLTRQdsrkWfy30SRu4IOOvdAsy1chj0f/s
 CGDOLEGhKw3a2/3Nuple7s9L3zR6+H0=
X-Authority-Analysis: v=2.4 cv=e+GT2qp/ c=1 sm=1 tr=0 ts=6b2002f7 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=sozttTNsAAAA:8 a=y6wJ1eYo4dAahB2yVe8A:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-ORIG-GUID: WZQ9-SniUHlWyxxZlCfwOvgyzYIYg6Oc
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 priorityscore=1501 phishscore=0 malwarescore=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140059
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_065344_850755_0518B00A 
X-CRM114-Status: GOOD (  21.82  )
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

Some embedded board designs use GPIO-controlled regulators for the
DP83867 power rails. Add dp83867_power_on() to enable all four supply
domains at probe time. Absent supplies are silently skipped, so boards
that do not describe them are unaffected.

When any supply is acquired and enabled the driver sleeps for 200 ms
before returning. The enable vote does not tell us whether the rail
was already on, so the delay covers both cases. This satisfies the
post power-up stabilisation requirement mentioned in section 6.6 of
the DP83867E/IS/CS datasheet. No delay is added when no supplies are
acquired or CONFIG_REGULATOR is disabled.

The PHY driver can only enable these supplies after PHY discovery.
Boards where the PHY cannot respond on MDIO until it is powered must
provide an explicit PHY-ID compatible so discovery does not depend on
reading the unpowered PHY.

Acked-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Acked-by: Andrew Davis <afd@ti.com>
Reviewed-by: Andrew Lunn <andrew@lunn.ch>
Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
v5: made the commit message more verbose to cover concerns around PHY
discovery and supply-enabled delay which were raised by AI review.
No code changes.

v4: Sashiko suggested adding a check to skip dp83867_power_on if
CONFIG_REGULATOR was not enabled, to avoid unintentional delay due to
its code stub.
I have kept the Acked- and Reviewed-by tags since it's a small if check
requested by the AI review. I can drop them if required, please let me
know.
---
 drivers/net/phy/dp83867.c | 35 +++++++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/drivers/net/phy/dp83867.c b/drivers/net/phy/dp83867.c
index b4b4931c6f8c..ed8b3089e8e0 100644
--- a/drivers/net/phy/dp83867.c
+++ b/drivers/net/phy/dp83867.c
@@ -16,6 +16,7 @@
 #include <linux/etherdevice.h>
 #include <linux/bitfield.h>
 #include <linux/nvmem-consumer.h>
+#include <linux/regulator/consumer.h>
 
 #include <dt-bindings/net/ti-dp83867.h>
 
@@ -730,11 +731,45 @@ static int dp83867_resume(struct phy_device *phydev)
 	return 0;
 }
 
+static int dp83867_power_on(struct phy_device *phydev)
+{
+	static const char * const supply_names[] = {
+		"vdda-2p5", "vdd-1p0", "vdda-1p8", "vddio",
+	};
+	struct device *dev = &phydev->mdio.dev;
+	bool supplies_enabled = false;
+	int i, ret;
+
+	if (!IS_ENABLED(CONFIG_REGULATOR))
+		return 0;
+
+	for (i = 0; i < ARRAY_SIZE(supply_names); i++) {
+		ret = devm_regulator_get_enable_optional(dev, supply_names[i]);
+		if (ret == -ENODEV)
+			continue;
+		if (ret)
+			return dev_err_probe(dev, ret,
+					     "failed to enable %s supply\n",
+					     supply_names[i]);
+		supplies_enabled = true;
+	}
+
+	/* Datasheet section 6.6 suggests a 200ms post power-up stabilization */
+	if (supplies_enabled)
+		fsleep(200000);
+
+	return 0;
+}
+
 static int dp83867_probe(struct phy_device *phydev)
 {
 	struct dp83867_private *dp83867;
 	int ret;
 
+	ret = dp83867_power_on(phydev);
+	if (ret)
+		return ret;
+
 	dp83867 = devm_kzalloc_obj(&phydev->mdio.dev, *dp83867);
 	if (!dp83867)
 		return -ENOMEM;

-- 
2.34.1


