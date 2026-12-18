Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 682B6606A685
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 09:56:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YvNo+WrK;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=g8d28aJK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TEu7gIJt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=m9NRauwr13ELGd6nlo5+UWPqnCr39YzrR+otDi3zCsE=; b=YvNo+WrKXU9vY8
	WDwFQStkJog+nsY6VHviXhCYQ4goD4m9bPhNZMjJHIvHaRgWRA70RuCT2Z3zzK3Ud9ya8nDz8b9/t
	GpAv3vgKr40OYrpXqLcvZQQWk1Nfnu3H1HHAetQY5SAcgdDldsIN7FLqRs54x9ADfA1pAptIFI59A
	MqtokPg2dFz+ev4io275SckiRJ1CUvDf0pYRnwMaAvXaNz88GTctg+NNC/QssZ8z8lG9iwcasxxGA
	baCDkF3y7KleA195zTz4zQnZjGPjdKeKXuY00DZyFKtTiWKXzV5sMOxKTp65bzW1/6hW/FMgNyE1h
	pxF1PDYJFhpcXKuLvlcQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUhZ-00000001uQP-048S;
	Fri, 18 Dec 2026 09:56:37 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUhO-00000001uNr-1ZeP
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 09:56:30 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QelY3767983
	for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 09:56:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	m9NRauwr13ELGd6nlo5+UWPqnCr39YzrR+otDi3zCsE=; b=g8d28aJKOtr9FymG
	9ghLPDHrFgewHBlNbPOlSSvXuQHI2rjPO53sBs1LL3iMONcXpSp6vHR5D4yrymwb
	a/T5WDRZfA32XYYUXSr0dqZLKQw0eJcoYJ9mpAf9WNWsYsHArsoVxcVQYKDbHCqL
	jDsx8vk0NQ3bjH0ssz5OSJVGuHmOwGt8Cdewmkw4dNlcYBflKA0PkOyTP1ppgTnd
	Pe4YT3AUwlv6yxdqWlewCZ+QBMYEMVfucLkZHGdFcGE7+zAk2xXF52lW9NjGO/sT
	6BmTw2k2LWwd1qnTtB2Ktr1hbPp61q/i+GJBDLVo45W1gKOvn6ekeXp6lPI+/x2q
	xvaKqw==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmj90v5h4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 09:56:25 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f400b34631so24078325ad.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 01:56:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797587785; x=1798192585; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m9NRauwr13ELGd6nlo5+UWPqnCr39YzrR+otDi3zCsE=;
        b=TEu7gIJtfN4BoTAT9LfHk6ED1aM8zsq7FZT3OeC9H434uNIolWj7+azt7RyU8qHIwS
         LMdWYcQkG+aNJvkbIMftBUDkSUjS5BfuI5jnHNJHZVwnkRcLNH/Eqn9n1QRs1W5uRRMk
         NKB+oX+yckgkFV6YE7QDSouDmMDCjrLBBavkKWhv1x5IKuKuvhN+KTH94riNggOxoNe+
         PPUrwrct/68o3VIINEduC+Z+l8tpo068rVvD+aI8HHq7GTYt7/G8ch0hfX6VvgjiSYSe
         VR9BXjDok7QJBIzzjFiM6gjwwvgjoZYDYBUPNovdujVbFUkyp9dytl+dXCiLFFJSYzSm
         8yoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797587785; x=1798192585;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m9NRauwr13ELGd6nlo5+UWPqnCr39YzrR+otDi3zCsE=;
        b=QMYGJFBocRPWD5I/eJNYm5mH/38Cw2W4BR1WBKkcGatM17g7Pg3D6nsSrsMfXUhA5R
         gIxh3gjTqwLWqF5gQuxKuzeB5q9rAGGGyCtQozs05xbeYr6AE/NvqWCAwu6qsYlQYyGR
         e+sL74eKfERKt0Gdg4uRji/givnUmhL/OJCErgul8JgAcokHUFCyPwzS/RpUAhZGzYvS
         pyY4LUNh0woTboiwehnasUzXoIuYC1LMRzIW8RYrTQDcYdtoYuf1ThdRF+Pu3gMvvK+Q
         U2m60ukZmtCFvKT4mQ2UkP2YGDMQsbKs8p0SEflzjEZEvarte47Uy/1y7zc2U6Vs+r4d
         nyFw==
X-Forwarded-Encrypted: i=1; AL+hErF5u+xThmAocSxIFvzDgvfjGF105iT73e39DYuwU913mweoQJGlkoirYR1bPcZa1CxduYNX2waON2OHmdBShZJm@lists.infradead.org
X-Gm-Message-State: AB4q+uFwuNBsW74T20kEpezINS5zXPKCchQaUhLVgDTCu34FGfQL6TEx
	LaCrl2Yx2urco0alr5eIALv/41BhVsvK186fviE62jOavd0vnv4yyrRD/57AcaONk8c67oZM3Jk
	m9CCbGomc8g3aX7YZ3h05E9cZ5JMJgoKGf/jePnrWqyEg2ou/NcmSTK8e0ALD+yoyx46qI+wze6
	GT0Q==
X-Gm-Gg: AZFdTZcOhpcRjGaKm6QilzoFo/2YdSgXnErAVl8oKRpIQ+0JmExYS3BNUur9V6C/Y2/
	PcTAQpgqcmKzmhzFJirCIZ3efsypurDLRp0FWJsiEAJlA5Aza67Jdq2w6gvdOWylgibpEzPWNop
	Z2fbiOThJQw9E7e0+AmAbPY/9m2adEM78w+k8hC7+q4bQ+jSrmIIuv3InrUDi+a1+LorFyuuKD+
	WY5lCGuQw6ghHa3jSDbYot63M5moD0UCh0L5hOnjL2wBEX3qghEOhvUK5i1+dlMOHnOeCYdLUVG
	xMpIVtAvqrxIxezK+ILm3gN931qMnMsbl9QaRRklbJZNsm2//45QPadoRsUD6q2Oh0V197jQth6
	5+wq4ClKl/KqXTIjZ/43qX9cBF2jP+Dp/s4MYqOtQFi+bHsUNpwmBFPP4N34azEnvA219fZc3he
	HC66AJjydHBi/R
X-Received: by 2002:a17:903:240b:b0:2ed:118e:7faa with SMTP id d9443c01a7336-2f548cc549emr44709815ad.37.1797587784770;
        Fri, 18 Dec 2026 01:56:24 -0800 (PST)
X-Received: by 2002:a17:903:240b:b0:2ed:118e:7faa with SMTP id d9443c01a7336-2f548cc549emr44709565ad.37.1797587784245;
        Fri, 18 Dec 2026 01:56:24 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f52901d98fsm66469815ad.14.2026.12.18.01.56.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:56:23 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 15:25:45 +0530
Subject: [PATCH net-next v6 02/10] net: phy: dp83867: add regulator supply
 management
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-shikra_ethernet-v6-2-c0f7e076b0b3@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797587759; l=3213;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=jQNQlA9dq6kjGwrdhAwRCGfA6ud2KOs3osJw+oIMTK4=;
 b=Y8bJxlMFKoP8XDNDZu16ZuH1ArX2B/a3cMiifeN0dcJQwydeuRyR17IsJA3qRgdXEXdvXQ+VR
 CLMy7tTC3UUDkrTPejmpGD+IGTdm7itHb3WJNYYkmP4i4Cav5mNQNqF
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-ORIG-GUID: G56BBhKLco7k1Y77ydE6vuYRrqPEKcVA
X-Proofpoint-GUID: G56BBhKLco7k1Y77ydE6vuYRrqPEKcVA
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfXy4nBnNarX3Zg
 2FE+MTa9294/QoPatfx8cvoiuYmtXcBi00hwrvYKFRWhTkbzEVAKWM32ChhcYty7kSHGmn7QQ6x
 qKWV/M+opYcJyx8ZzkVq+ck3anIfcUNmDi3RJ3I/dD1AAodIhksZkHTmhtRvqyR42khmdE/mj3u
 IVTyUkC3h3Cac1Rl3HT5OD1klAifJljPmuCNsxhozlxB9U+WHRL7BQb6P2qacsLqOPq2i7WJ7PM
 C3/djw1atDBX03fNZG2Kv+BQl9vlrHgliTybGHY3fVFQ1c3iJVbIyxCurZ++nskjRyZPCeSsYYc
 hn+PJVSDDHeLMVe2MBf8KAj6eE//2sP9/0SFYveSFXk8NSNWo01HVcQIxavk/CEiCd7t6PguCCz
 3B0tFifjBAKbMmEraZONPebXYqPAaqUwHIolwhsdFzbPZjf81XNrNQFtCwqFK8RVLmMq9AYQO+Z
 hex4wkhQcLaoW+hcNmw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX2sKVO9lraN92
 h29IDvKl0fHr8LtAxTVluWA8FNvJsFjCmsSnwmC0P9BnQBfpejJurc5ekLFkLTQe/g6QND4W8xz
 OtHTHnGvCKTiQ3p+xnJF9myU0NkDJfQ=
X-Authority-Analysis: v=2.4 cv=HpzjiETS c=1 sm=1 tr=0 ts=6b250349 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=sozttTNsAAAA:8 a=y6wJ1eYo4dAahB2yVe8A:9 a=QEXdDO2ut3YA:10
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
X-CRM114-CacheID: sfid-20261218_015628_814784_1DA93F13 
X-CRM114-Status: GOOD (  22.09  )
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


