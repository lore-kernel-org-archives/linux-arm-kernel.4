Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45CCD606A68B
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 14:53:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EPLDqQLQ;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZYvcmHEa;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OqIRWZ53
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=j0KdSCjlwPfDu6biGRu+U72xWKGZOmVopv6V6zMXQpw=; b=EPLDqQLQvRrP+JCChnVfDplD8L
	JvbXcbto5PjfRqsYvgDr4LQ3nkan4OyQO26gC0KpD1MB/1/Y/J+8L76V0vg8qBrZpfhMJt243g0Sk
	TE/F7zKhesHr6Wd1n5Y9QLuMX69FofwDrGiER+REAXcqxmThvEzL6mZ8UfECS90JHbpWnCfRfXnTX
	xz3i9Efg9wf1azvi28MVNfT3LaCXobJplI4dl6tahPhxI7NcZjhifVofKZo0Tz+8CiY4C775SKBNr
	UN2+h4eC3qa2E1KHaVmkpVuPck8sdgiHYQJpnJk7ESS9i3H/EAu7f56Bk+41QOlk1LbHpjhyx48N+
	YK0g5UvA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7Qi-00000007uLy-0JjR;
	Mon, 14 Dec 2026 14:53:32 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7Qe-00000007uL8-3Qw9
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 14:53:30 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDjrSV3671859
	for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 14:53:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=j0KdSCjlwPfDu6biGRu+U7
	2xWKGZOmVopv6V6zMXQpw=; b=ZYvcmHEaRv8s0NN0xDCH1Gvd0F0dSORxta7Nqf
	79CGySgBMTdf5Ef7HvGDS2BP/E6r7teydVRGsigCGLxhBYF4L2cSOUj6KnsjGwUr
	LtFX0ltp7E2uaKeIlle5wlujlN4nULbh18WvlCXn3UKW6vVesNxCmX59PxqELXb9
	HP5bqZ6CIBtXwEVy6GbwTDI9CrP6S3sspOoV5PYqXGxFrzQnZVOJlqdyOEi73bo5
	ktgOHPSHJE8+9G+8k5XK5/OekjjrJHrq9+F5hmuuKaM2pOKU0p83lSZHZW81NgRd
	Gd0FnHY0XJZqBEjHNHbZYURuO3EspUjekEkCoCBasFxMonVQ==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf1kru0q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 14:53:27 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b4092b645aso2757222a91.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 06:53:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797260006; x=1797864806; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=j0KdSCjlwPfDu6biGRu+U72xWKGZOmVopv6V6zMXQpw=;
        b=OqIRWZ53C7zshUm2WEcRk+wq3Gld5WoKnm4Kyd1SYi2WsDzunsHMg98NR1zPwfz22b
         Xkcv0Y+eTwCjUF8wfaD4xPyp9rgTOlZ/aRCydBQIr3t3Yb+3fXTXkK+ihDpYgcMwi/OF
         lRBcie5rxAwiwuqw/wk6/+w0+wf1cixwkLHwOdbn6PQXPV5EOwBZ5Va40kc11t9g2dhL
         EVh/z4N3v9+WmAOb59x62gUf+8ghQX4qMZTE1BMahpIeV8t0wlE8WQqsBEo9PhsieRaW
         EX6g8X7S7KF2nrvwNFFzBx0h2gdYJIrL53o6aKHJZ4uUIXSO7Lzj98cVQ9Y9VFvK8Y9y
         QPRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260006; x=1797864806;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=j0KdSCjlwPfDu6biGRu+U72xWKGZOmVopv6V6zMXQpw=;
        b=vSMCfRf1TolGR7AAprt0oFwRNtdC7rjK0y9ihRNYpR1xRD6//OA1JpIpshFWX+I8et
         X055VXb8ahsbFmMuxR+OWj1GhpYlRdgUA8ctfN0nQst3XqsASnb+0U7DdBYeX2Aa6LIv
         lIBTg5EcP+nVdOuC/TjgcMcD6I1Y7Bhxubfa+9SeccBXxAat0ZEf+0HytlxaIjUA6SNY
         9wIPbALh2om8iswQ9CF9bkY86rv5JwCiNvfmrd67zj8fMgzQpxN5de89JPb81hqD3oLY
         nr9lIFaVijcgY4gJNVWz/ayM3+FkEyYt3Q5n9BjyckQJ8xtxkiAytBCYA8iQXUsOEy6n
         hUqQ==
X-Forwarded-Encrypted: i=1; AL+hErF/JopHSK/mZ0cFVNMcdv4CpYLbz9bMfXuNLgu5lkxYdIaLJXZSx+lfED4gRT3PoIET7AGV1IWd2YwEpu8HPgi1@lists.infradead.org
X-Gm-Message-State: AB4q+uHUA9gLS8+pLSFpZF9p2M1+GhlWYuF63RCNLga9tZ+/T2c3gGRd
	NZvTEOvSjYVOr81kHcTC8auPsFc3bYvnrCEJtx2Z6eqESlhBAK/wruDHZ4FRxHGCtK3y1+vsUl1
	Z/+HEsiTU/9muIy84ssLnH10najVqxGB3rIDznh3d97PGucpyWqvcNzy9MxTF8VJUjwsWR89Vz2
	uQMQ==
X-Gm-Gg: AZFdTZcYfSX1AyxP+dmE2Plcn7osuelbyT4B42aNdJEWnO0aMgYnZTuxDQhcDs8rYRa
	05EXM1dusXhxtkIPrr2Dj5XHF7bqGsYilXPmZnGLRr+anV1dvbOiEUyWAbKhtfV+K4hanezbFNy
	3BEvc8+4I2U6B6IHlVgi/y9tuUCrNPA1dnnjsokvB44HGSfkIxpUmIftGMlaAvE4ks/5PY61FXU
	m5jcsj3MKkgdHXJzHEG9FAocMFGOqlAGV6JtoW99aE2VUMw2R2Pmljxe2rVrTUJoApp0pR5p5oO
	GT2n3tNcmqNrUzB8DXabaIqpJtDaLj9Bf6mrVVwCKznYZIhQDL1i/+t926ZJwAapKM0nchJEemW
	ALFBxSrK4Yya2PxNX0KFAjoiMLrBq3F5SBQHvkGwAxr7/ZdU77knTEsOyUBwhqDLjgmzr7vE6Dl
	x8iFc=
X-Received: by 2002:a17:90b:54d0:b0:3b5:5c8a:985e with SMTP id 98e67ed59e1d1-3b8e07529b4mr5991822a91.63.1797260006201;
        Mon, 14 Dec 2026 06:53:26 -0800 (PST)
X-Received: by 2002:a17:90b:54d0:b0:3b5:5c8a:985e with SMTP id 98e67ed59e1d1-3b8e07529b4mr5991779a91.63.1797260005585;
        Mon, 14 Dec 2026 06:53:25 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b57f84bsm320236a91.11.2026.12.14.06.53.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:53:25 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Subject: [PATCH net-next v5 00/10] net: stmmac: qcom-ethqos: add Shikra
 EMAC support
Date: Mon, 14 Dec 2026 20:23:07 +0530
Message-Id: <20261214-shikra_ethernet-v5-0-ea0221089a80@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIANMCIGsC/3XN0QqCMBQG4FeRXTc5m5u6rnqPiJh6zFHO2kwM8
 d1bEhFYNwd+/nO+MxGPzqAn22giDgfjTWdDkJuIlI22J6SmCplw4CkoSKhvzNnpI/YNOos91Zg
 ViBJzEEjC1dVhbcZF3JPXgsWxJ4fQNMb3nXssrwa29G9VrNSBUaBaQpZKpVJI5K7zPr7d9aXs2
 jYOYyEH/s3ka4YHpigwSXJVQSr5H0Z8GMZYtmZEYErBFHCUNa/1D2ae5yfap8qATQEAAA==
X-Change-ID: 20260903-shikra_ethernet-ae7bee5e804e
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797259997; l=7916;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=kh+2TK6E2XIfL+kU/Nyyn/NeW2ASVIh9TE+t8/s7o1k=;
 b=xr6ze7TlTDKMjviWaztd7+uXdwEKNSjvOtUum42vAcH2BnqjG/k97Rtjfp7Tcu9cENgR3xj+U
 8vJX8/H4/ooCSjNJ0vAqPJvGc5NI4FeqxYZB2MEw9B8ZbKitglvpIl1
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfXxM/KVMtZZEvf
 +wi1Yl323xTc4vSM/wAWzG46Cly+eB0rvaVun1SNENeluyvURKNYiU1lTG9RlstdKnYqxxqU9+3
 6wWtdW1mY+cy4ILgxKJgHg8FiqSqWEjBryUFFzbF5WoxQ3BLBjW+P50XIhghwlm6bW0mT9Rxdwb
 2tDcmrfMdj90ikdo3/Ie7uVrHtgmKQjgyOAUf+0RNx3iWJcAzR23eSiVKLeBClYukIjsLI9z27J
 fY09JrKWyA1OauK/XSPIapprLn4GRW/3e8frVqL2vb2XDhVpbg2AHcwBr8r6KQG2coKBxMoFY3n
 6d3RR2psNl2ufQuiexxB3In0Vo8bX/bcVbGorc8V/vfAxrOKHyvJTVt0FsOFfHMQ9nLTC8pr0+3
 pz44yMNwOmbD+8OMnZejak4dw3FgISM3al6NEmoSOhQ3KZqMcvZ4H7+hoYM/V6Narx1sNJ/EoF+
 sZg7GJwX9YBfYrbYrhQ==
X-Authority-Analysis: v=2.4 cv=VpS2kO2n c=1 sm=1 tr=0 ts=6b2002e7 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=ee_2aqc6AAAA:8 a=EUspDBNiAAAA:8 a=kesbREgcq9udjDExbegA:9
 a=QEXdDO2ut3YA:10 a=iS9zxrgQBfv6-_F4QbHw:22 a=VOpmJXOdbJOWo2YY3GeN:22
X-Proofpoint-GUID: xP4Wpw-LTKGT7GSfPLmkJ5BCSO-f3lCd
X-Proofpoint-ORIG-GUID: xP4Wpw-LTKGT7GSfPLmkJ5BCSO-f3lCd
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfXwZ4t1je4EcV8
 +axp8p6pHmgqYMFM4OSUfBMyPSfnpUfg8+aylYyDI0i4d5wmPkwYPCZe8k+nSOPIgbVILduttRc
 hOiyuAiGZ+uTCU27vkGejquRA7xVzXw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 impostorscore=0 malwarescore=0 bulkscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140059
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_065329_017646_039FB3CA 
X-CRM114-Status: GOOD (  25.23  )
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

This series incorporates feedback from the RFC and adds the dt-bindings
and driver changes required to enable Gigabit Ethernet support on the
Qualcomm Shikra SoC. DTS changes will be sent out separately.

The series has grown from the RFC and can be broadly divided into three
areas: PHY power supply management, proper support for RGMII ID mode in
the Qualcomm ETHQOS driver, and Shikra specific clock dependencies
required for NOC access.

1. Shikra EVK boards use a GPIO-gated regulator for the DP83867 PHY
power supply. Patches 1 and 2 add supply management to the DP83867
driver so the PHY driver holds the regulator vote at probe. These
changes are largely inspired by similar work done for the QCA8081 PHY:
https://lore.kernel.org/netdev/20261015143849.483339-1-elder@riscstar.com/

2. The generic RGMII fixes from the RFC remain. As suggested, the new
flow to use phy managed delays is protected by a platform specific
boolean to ensure that it affects only tested hardware. Legacy boards
will remain unaffected. Some other optimizations are carried forward
(initial link clock to SPEED_10, common structure for custom
dwmac4_addrs).

3. NOC clock voting (patch 8) now uses dev_pm_opp_set_opp() so the
required VDD_CX performance state can be propagated through the clock
controller. The Shikra binding (patch 3) is updated accordingly: an
if/else block constrains Shikra to exactly six clocks and requires
operating-points-v2 and power-domains.

Testing:
The following boards were tested with the PHY-managed RGMII ID
sequence in earlier revisions:
  - Shikra CQ/IQ variants (with the TI DP83867 PHY)
  - QCS615 Ride (with the Micrel KSZ9031 PHY)
  - Talos EVK (again with the Micrel KSZ9031 PHY)
  - Talos Lyra EVK (TI DP83867 PHY, this board also has a GPIO-gated
    regulator for the PHY power supply)

Changes in v5:
 - Collect Rob and Lorenzo's Reviewed-by tags.
 - In the dp83867 driver change, clarify PHY discovery and
   supply-enable delay in the commit message -- Sashiko.
 - Simplify the Shikra clock-name constraints and retain the four-clock
   limits for existing compatibles -- Rob.
 - Clarify Shikra's RGMII-only hardware support and explain that the
   EMAC RCG clocks gate DMA NOC access outside interconnect-provider
   control -- Rob, Sashiko.
 - Guard the reduced 100M/10M clock rates with phy_managed_delays to
   preserve the existing clock requests on legacy platforms -- Sashiko.
 - Add a probe warning for other RGMII modes on flagged platforms and
   clarify the bypassed delay fields -- Sashiko.
 - Pass the requested frequency into qcom_ethqos_set_opp() -- Lorenzo.
 - Describe the OPP sequence in detail and clarify the implemented
   RGMII_ID support and QCS615 POR omission -- Sashiko.
 - Link to v4: https://lore.kernel.org/netdev/20261117-shikra_ethernet-v4-0-c41902e5f2fa@oss.qualcomm.com/

Changes in v4:
 - Re-added the bindings patch for DP83867 PHY regulators which was
   accidentally dropped in v3.
 - Skip dp83867_power_on() if CONFIG_REGULATOR is disabled to avoid
   unintentional delay due to its code stub: Sashiko.
 - Moved operating-points description to the top-level of ethqos
   bindings: Krzysztof.
 - Added power-domains as a required property for Shikra due to its OPP
   dependency: Sashiko.
 - Protect the phy-managed delay sequence with a platform specific
   boolean to avoid impact on legacy hardware: Andrew.
 - Dropped "net: stmmac: qcom-ethqos: warn about legacy RGMII PHY modes"
   since only Shikra and QCS615 are going to use the RGMII-ID mode.
 - Added additional details to some commit messages to clarify Sashiko
   queries.
 - Since QCS615/Talos was also tested, a new patch adds its platform
   descriptor with phy_managed_delays set to true.
 - Link to v3: https://lore.kernel.org/netdev/20261017-shikra_ethernet-v3-0-26a8beb44b8f@oss.qualcomm.com/

Changes in v3:
 - Remove #ifdef CONFIG_OF from the dp83867_power_on() function. This is
   a result of the recent discussion regarding similar handling in the
   qca808x driver:
   https://lore.kernel.org/netdev/atCSWZQAyqvz62_K@aspen.lan/
 - Clean up the -ENODEV handling in dp83867_power_on() and use a boolean
   to identify if supplies are provided -- Lorenzo.
 - Patch 7's commit message now says set_clk_tx_rate instead of
   fix_mac_speed -- Sashiko.
 - Add a new patch to abstract away the common dwma4_addrs for different
   versions of ethqos rather than duplicating them -- Lorenzo.
 - Use OPP table to set both the required clock rates and power state,
   update ethqos bindings accordingly to specify how the clock rates are
   described in DTS -- Konrad, Lorenzo.
 - Link to v2: https://lore.kernel.org/r/20260908-shikra_ethernet-v2-0-bbe3389d0652@oss.qualcomm.com

Changes in v2:
  - Collected Maxime's Reviewed-by tags.
  - Updated Patch 9's commit message to explain the double enable vote
    on the "stmmaceth" clock. Open to discussion on how best to handle
    this.
  - Wrapped regulator vote for dp83867 inside an #ifdef CONFIG_OF check
    to avoid adding an unnecessary 200 ms delay on systems where
    devm_regulator_get_enable_optional() would return 0. The change now
    mirrors the QCA8081 patch -- Sashiko.
  - Fixed ethqos_set_clk_tx_rate() to double the rate for all PHY modes
    other than RGMII-ID -- Sashiko.
  - Moved warning about the use of non RGMII-ID mode to probe instead
    of fix_mac_speed to avoid spamming during each link up event --
    Sashiko.
  - Fixed error unwind drops OPP before stopping link_clk -- Sashiko.
  - Fixed OPP vote set in probe not cleaned up on error -- Sashiko.
  - Link to v1: https://lore.kernel.org/netdev/20260904-shikra_ethernet-v1-0-a50765996035@oss.qualcomm.com/#t

Changes since RFC:
  - Two new patches add supply management for the DP83867, replacing
    the gpio-hog approach for PHY power -- Konrad, Andrew.
  - Use dev_pm_opp_set_rate() for the NOC AXI clock and require
    operating-points-v2 for Shikra -- Konrad.
  - Warn on legacy "rgmii"/"rgmii-txid" to encourage DTB migration --
    Andrew, Maxime.
  - Updated binding document for qcom,ethqos and snps,dwmac.
  - Drop the duplicate "axi" clock from Shikra's DT; use "axi-noc" and
    "pcie-tile-axi-noc" as the only additional clock-names.
  - Initialise RGMII link clock at SPEED_10 rather than SPEED_1000 on
    probe.
  - Link to RFC: https://lore.kernel.org/netdev/20260612-shikra_ethernet-v1-0-f0f4a1d19929@oss.qualcomm.com/

Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
Mohd Ayaan Anwar (10):
      dt-bindings: net: ti,dp83867: add supply properties
      net: phy: dp83867: add regulator supply management
      dt-bindings: net: qcom,ethqos: add qcom,shikra-ethqos compatible
      net: stmmac: qcom-ethqos: convert ethqos_rgmii_macro_init() to void
      net: stmmac: qcom-ethqos: add DLL-bypass for PHY-managed RGMII delays
      net: stmmac: qcom-ethqos: set initial RGMII link clock to lowest speed
      net: stmmac: qcom-ethqos: share common GMAC4 address table
      net: stmmac: qcom-ethqos: add per-platform NOC clock voting
      net: stmmac: qcom-ethqos: add Shikra EMAC support
      net: stmmac: qcom-ethqos: add QCS615 EMAC support

 .../devicetree/bindings/net/qcom,ethqos.yaml       |  44 ++-
 .../devicetree/bindings/net/snps,dwmac.yaml        |   2 +
 .../devicetree/bindings/net/ti,dp83867.yaml        |  14 +
 drivers/net/ethernet/stmicro/stmmac/Kconfig        |   1 +
 .../ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c    | 294 ++++++++++++++++-----
 drivers/net/phy/dp83867.c                          |  35 +++
 6 files changed, 325 insertions(+), 65 deletions(-)
---
base-commit: a53bed0517b24acc34c90244e81c675f9afa6056
change-id: 20260903-shikra_ethernet-ae7bee5e804e

Best regards,
--  
Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>


