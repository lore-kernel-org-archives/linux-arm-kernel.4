Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD223606A333
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 17:21:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xY6YC4pG;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AIRtxo7R;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LGJFurnm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=KsQxXqaIvxM3NoHu1lIKPswkNBjewjlJtdvCgWI2Cs0=; b=xY6YC4pGQKRFUT
	h6hzhE5crU72fyBRE4tQpneGno/GahClTIP0ScbvePbVDDE+gSo2Wd/A0eouq4++gI+o3iuLo721L
	sCBqRTGTGTNafBE2czzKn6yssui5uhZRWMvz0BGh38lpwPvIw4HG4WzwCD0R0p7HabRiVnF4Qzf5G
	T9dZQoaoNBtUkgAD+bpwhbSzOho3WqiC3WdMEbYGNcZp0RPHC7S5hshwlqNDVXkF9cbfWzeJ5RTKe
	FDu9VmOyKTbBe10GupbeZvsRmlfBJ0ZQWAQHzLXxOC08Jta2xCmR4lErpTaSFBKKFqkClVGBbSOpd
	ZJY2hquNBxiNZ4iywOrw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg3YM-0000000BCfS-1hlG;
	Tue, 22 Dec 2026 17:21:34 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg3YI-0000000BCcI-3uOC
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 17:21:33 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMH4MCw3091643
	for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 17:21:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KsQxXqaIvxM3NoHu1lIKPswkNBjewjlJtdvCgWI2Cs0=; b=AIRtxo7RbNAiZkfJ
	wELWNpKx/qstU6JTxF/lbjVgxp/oCY7nsTttx0t3UH+rDHWAEZtKU5oiz6VdHQHP
	so0tJ4jRd6rZp9PO1dn12pVlbb2n9rOfKj4dnudKpJ+bcu2aiH5yHPqXKWyEydrR
	bqXjB9uzkpRirlKN6a+4D1MvEU5hDbnLzCTPORI43x5IoQGBCWUJ+v2puyeerxyF
	rnejIpxTrVzuN8z4yeW4HuRVF+AeFvdBExj5RGZNjuNBzBxnP27RpIUkJCUTlAJD
	qfUu7p5AFdU/amwJ2WFPhbeH7/N5IXn942AfLH/yvHkc9u7V3xmrCjy5oVP1iMMP
	XZp2zA==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqujj0gm6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 17:21:29 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f71fe5dfaaso15256425ad.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 09:21:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797960089; x=1798564889; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KsQxXqaIvxM3NoHu1lIKPswkNBjewjlJtdvCgWI2Cs0=;
        b=LGJFurnmdHUIQbIPQ42SRcmzQZQFSDUm2WU63/GSdF4yW+fw8a3lLW40hC1MYFtJqq
         gwkD5R6t7kOlw0Q8u5elp4KcA3MRCugdH9Px34Tr98v5tQt0Zgusel/tSozkSqLkQKQl
         G66x/yHkLpWyKScXADV+APMmr0iyGXK8crCvZKgWbFwfrUzjHBT0XTmcywhd4TuvgYED
         3LFcDuqkay9+5mQ6FB/hggWWJN3NkJdkeZHFJETlkRmk01LfwNPA4ZrtVudkZyxf85n5
         OTP4yUAC09HIsGhcdCJsRQs/2p9UxxAFJdtX+lugEpGzHHE3FIUip5bN5LGjcH2LDokQ
         AvKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797960089; x=1798564889;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KsQxXqaIvxM3NoHu1lIKPswkNBjewjlJtdvCgWI2Cs0=;
        b=tdoCydManfff+9tIo/+bLUmC/wHZSGtf+ovgFx38LeeQoRE4fka1W3Fxl4A5XPVH5O
         sY0jnMg+9FcfGyUNuEfKsfCGrat6uETNBGnT99ugWT/PMM+3WVX8qzgVrwVWO5VB0QuO
         drlb7Om0hYAaxFMa9YAimxbg+tdaX2k55a4rUzEVtxG440qUzQBnZwWVk+NT3ac85Wy0
         7QIPFRFY5BJZJyklfvLhDxpFGzInzAl7uHH2WReB2iq3Vz3IM6vdRFOwHvcFszwm5iQA
         RHPzyv4vZ18kJ/yfZenQbz+LHCPPw0jCRvcejYKryQFu5CvxuckC1wpwQuuTUYuVTl7U
         0veA==
X-Forwarded-Encrypted: i=1; AL+hErGdAb4Itll8hMvvvFlASUurdZ2qv9Diyh4NnY8Idd7oiy67CpVngLZtMa7mDIqw7FC+Rgi6md+EzL5N1iGzzAIB@lists.infradead.org
X-Gm-Message-State: AB4q+uHJ5DtFdXdTo026s5v5YHBCuouN39mwHP4oE2/91Vtm+/geq/aA
	nXa9J9TGbQiyvY7oVxx9bPr7bFkdfdlyraoyI4pRKnJbPNdPdHXVNpj7w5zArFoPcsL+yeUeOaR
	drl103/czhjY95pWXEThZtn5yYvMeRGYIrMJezMEwrDDksmwvu00Ot25+mi6E6NUaGVA8SykPTO
	5W8A==
X-Gm-Gg: AZFdTZcB1tIwCuF2DcRKtTHe+IhAWnPWnvzsM2IDYwrH5mJEXturA/cz0uTMiUnNx5r
	varAKEPwK860Z5lfRxcp+mhwAUoYq4RKfDAGpNbtpSQgetHt5J2DjXtQTR8cuNwn7VxK7wbAEpO
	cwLo7tk5W5MwjOxTmx1FfiS8EJvpBKk2CfmBadaXU0zBbv+A/zJWZBUdpb9hzJn4xztmA6Dtzd1
	DlUapTYQyYw4H3s6aAu3+tp0G/mQ7u5I//ZdMQ6WvS3J4hUUSyey5LkmmmWrAARFAgM72ZPheTC
	tTSdkUgDQnoVPW4OjJkael1yN6whzzqJBMYFawIUyl2WbjMW2jN1eRjoBQnI7UuSU1BNfDhv/7J
	vF3Eq5mtI62zZe5b5FrQJkmxTW+/ma44vsTsoPZiH/tLFEolu/eaf7nxAudkNwSkHsBqmOvjHFS
	uHyPO6r6wNmLJJvQ==
X-Received: by 2002:a17:90b:1c09:b0:3ba:d4f:77e8 with SMTP id 98e67ed59e1d1-3bbbbbcc91dmr2551223a91.67.1797960088386;
        Tue, 22 Dec 2026 09:21:28 -0800 (PST)
X-Received: by 2002:a17:90b:1c09:b0:3ba:d4f:77e8 with SMTP id 98e67ed59e1d1-3bbbbbcc91dmr2551182a91.67.1797960087801;
        Tue, 22 Dec 2026 09:21:27 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6afbecfesm14187433a91.17.2026.12.22.09.21.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 09:21:26 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 22:49:51 +0530
Subject: [PATCH RFC net-next v2 05/11] net: pcs: Add Qualcomm XPCS platform
 driver
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-qcom_xpcs_nord_emac-v2-5-8c0578d96f8a@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797960026; l=13579;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=KGIMltLAd9BiUxiFj8ZFkWOretbARwaytYgmk3f5tAI=;
 b=NpdOOmATAZPkUkAF1YUpp/wI1779xSl0cqiRcuDEn+hHTvye3JyNuwX6MlU7a9uk5q/vqf3LZ
 ztrvPUNSLbjABNhYtIqCffFo9ljydp3PINVAVaYtbLyGSO3rmMOkxl9
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Authority-Analysis: v=2.4 cv=O5OsLx9W c=1 sm=1 tr=0 ts=6b2ab199 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=em3MdkrXUpVMBVDMnisA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-GUID: uUW3R6zgMwP4MmR2Yyz0FdOJhIDCXFxY
X-Proofpoint-ORIG-GUID: uUW3R6zgMwP4MmR2Yyz0FdOJhIDCXFxY
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA1MyBTYWx0ZWRfX4sa6wt6ns05j
 RN0s69QvM89c+iJDKMLJho1upsduG9v8yxU8rBBmx/zYK3uUzZNOSPKHfpc2sRg6iu7AGn51e6o
 30bEV/ZndS2b9vAVue3jdbNr17EOW44=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA1MyBTYWx0ZWRfX42r4J5C6RFhY
 fBmvohxbsaQWsPP6Gh2CTWUY1yPV2Fnz5Sv3jzFocsl3R+jltxdnGw9pW0wFKHsVkVSi2C5tRxL
 wmjSzZWPoCEXsZXAXci2t8Wkd90skDJgtdwzepiUsuFLrkt9lLJB+IxxVQxX+CaltdsHpLT5y9j
 f3ue/4g18YaYOqL/yQg/Rqb3E52dlAh9ujK+MuurHB/g0ca1e0ZdbutB64yKU96wCwyFMgLysXC
 3JmZSw9gg83H1jW5ua9cJ4nHi1hzvmyEIAeNOM0DnVL9Qy7fCZ7nx6VqL7Q265edMY8NgLdfIYs
 VQoZO7q5M0Wo+tt8pqJwtnE8jD7DoomND/OFQCL1JrgbgQM/UasWbFFC2PgJYZOxdmyUnqsGD3T
 LhETG/AmYVRhM9La3YFHEo10kEGMW2F13IcVPJ00fUgZu2W1r4RscxTyI8rbSqMZAfdisu/PkRq
 bzvMo5Fe5+lthvLcMtA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_05,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 phishscore=0 lowpriorityscore=0 bulkscore=0
 suspectscore=0 spamscore=0 malwarescore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220053
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_092131_184248_65D0FE71 
X-CRM114-Status: GOOD (  23.13  )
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

Add support for the Qualcomm XPCS driver that accesses memory-mapped PCS
registers through a virtual MDIO bus. It has a very specific translation
mechanism to convert MDIO read/writes to the actual MMIO location.
Additionally, ensure that the accesses don't cross the 0x5100 size
aperture.

The list of implemented registers in this IP is added as a comment to
make reviewing it easier.

The XPCS provider owns its CSR clock and keeps the optional eee clock
enabled for the provider lifetime.

While the IP supports additional modes such as 10GBASE-R, 5GBASE-R and
even SGMII, the current implementation only advertises support for
USXGMII. Since it supports USXGMII with CL37 AN, it sets the platform
flag to select it. Support for additional modes is deferred until they
can be tested on actual hardware.

Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
 drivers/net/pcs/Kconfig         |  11 ++
 drivers/net/pcs/Makefile        |   1 +
 drivers/net/pcs/pcs-xpcs-qcom.c | 367 ++++++++++++++++++++++++++++++++++++++++
 3 files changed, 379 insertions(+)

diff --git a/drivers/net/pcs/Kconfig b/drivers/net/pcs/Kconfig
index 108d47257bee..c11b677c99d5 100644
--- a/drivers/net/pcs/Kconfig
+++ b/drivers/net/pcs/Kconfig
@@ -33,6 +33,17 @@ config PCS_XPCS_ROCKCHIP
 
 	  If you have a Rockchip SoC with this interface, say Y or M here.
 
+config PCS_XPCS_QCOM
+	tristate "Qualcomm XPCS controller support"
+	depends on OF && (ARCH_QCOM || COMPILE_TEST)
+	select PM_GENERIC_DOMAINS if PM
+	help
+	  Support for the memory-mapped DesignWare XPCS on Qualcomm Nord.
+	  This driver provides a register access bus for the XPCS core and
+	  manages the clocks needed for USXGMII link operation.
+
+	  If you have a Qualcomm SoC with this interface, say Y or M here.
+
 endif # PCS_XPCS
 
 config PCS_LYNX
diff --git a/drivers/net/pcs/Makefile b/drivers/net/pcs/Makefile
index f9f6cf2578d7..95d404d46aba 100644
--- a/drivers/net/pcs/Makefile
+++ b/drivers/net/pcs/Makefile
@@ -5,6 +5,7 @@ pcs_xpcs-$(CONFIG_PCS_XPCS)	:= pcs-xpcs.o pcs-xpcs-nxp.o pcs-xpcs-wx.o
 
 obj-$(CONFIG_PCS_XPCS)		+= pcs_xpcs.o
 obj-$(CONFIG_PCS_XPCS_PLATFORM) += pcs-xpcs-plat.o
+obj-$(CONFIG_PCS_XPCS_QCOM)	+= pcs-xpcs-qcom.o
 obj-$(CONFIG_PCS_XPCS_ROCKCHIP) += pcs-xpcs-rk.o
 obj-$(CONFIG_PCS_LYNX)		+= pcs-lynx.o
 obj-$(CONFIG_PCS_MTK_LYNXI)	+= pcs-mtk-lynxi.o
diff --git a/drivers/net/pcs/pcs-xpcs-qcom.c b/drivers/net/pcs/pcs-xpcs-qcom.c
new file mode 100644
index 000000000000..7b8d8d344491
--- /dev/null
+++ b/drivers/net/pcs/pcs-xpcs-qcom.c
@@ -0,0 +1,367 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Qualcomm Nord DesignWare XPCS platform driver
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#include <linux/atomic.h>
+#include <linux/clk.h>
+#include <linux/device.h>
+#include <linux/io.h>
+#include <linux/mdio.h>
+#include <linux/module.h>
+#include <linux/platform_device.h>
+#include <linux/pm_domain.h>
+#include <linux/pm_runtime.h>
+#include <linux/property.h>
+
+#include "pcs-xpcs.h"
+
+/* Byte offsets and sizes of the 32-bit register windows. */
+#define QCOM_XPCS_SR_PCS_BASE	0x0000
+#define QCOM_XPCS_SR_PCS_SIZE	0x2000
+#define QCOM_XPCS_VR_PCS_BASE	0x2000
+#define QCOM_XPCS_VR_PCS_SIZE	0x1000
+#define QCOM_XPCS_SR_MII_BASE	0x4000
+#define QCOM_XPCS_SR_MII_SIZE	0x1000
+#define QCOM_XPCS_VR_MII_BASE	0x5000
+#define QCOM_XPCS_VR_MII_SIZE	0x0100
+#define QCOM_XPCS_REG_SIZE	0x5100
+#define QCOM_XPCS_VENDOR		0x8000
+
+struct qcom_xpcs {
+	struct device *dev;
+	void __iomem *base;
+	struct clk *csr_clk;
+	const struct dw_xpcs_platform_data *pdata;
+};
+
+/*
+ * Temporarily document all registers implemented by this IP to aid review.
+ *
+ * MMD 3 (PCS), standard register window: 38 registers
+ * C45     MMIO    Register
+ * 0x0000  0x0000  SR_XS_PCS_CTRL1
+ * 0x0001  0x0004  SR_XS_PCS_STS1
+ * 0x0002  0x0008  SR_XS_PCS_DEV_ID1
+ * 0x0003  0x000c  SR_XS_PCS_DEV_ID2
+ * 0x0004  0x0010  SR_XS_PCS_SPD_ABL
+ * 0x0005  0x0014  SR_XS_PCS_DEV_PKG1
+ * 0x0006  0x0018  SR_XS_PCS_DEV_PKG2
+ * 0x0007  0x001c  SR_XS_PCS_CTRL2
+ * 0x0008  0x0020  SR_XS_PCS_STS2
+ * 0x0009  0x0024  SR_XS_PCS_STS3
+ * 0x000e  0x0038  SR_XS_PCS_PKG1
+ * 0x000f  0x003c  SR_XS_PCS_PKG2
+ * 0x0014  0x0050  SR_XS_PCS_EEE_ABL
+ * 0x0015  0x0054  SR_XS_PCS_EEE_ABL2
+ * 0x0016  0x0058  SR_XS_PCS_EEE_WKERR
+ * 0x0018  0x0060  SR_XS_PCS_LSTS
+ * 0x0019  0x0064  SR_XS_PCS_TCTRL
+ * 0x0020  0x0080  SR_XS_PCS_KR_STS1
+ * 0x0021  0x0084  SR_XS_PCS_KR_STS2
+ * 0x0022  0x0088  SR_XS_PCS_TP_A0
+ * 0x0023  0x008c  SR_XS_PCS_TP_A1
+ * 0x0024  0x0090  SR_XS_PCS_TP_A2
+ * 0x0025  0x0094  SR_XS_PCS_TP_A3
+ * 0x0026  0x0098  SR_XS_PCS_TP_B0
+ * 0x0027  0x009c  SR_XS_PCS_TP_B1
+ * 0x0028  0x00a0  SR_XS_PCS_TP_B2
+ * 0x0029  0x00a4  SR_XS_PCS_TP_B3
+ * 0x002a  0x00a8  SR_XS_PCS_TP_CTRL
+ * 0x002b  0x00ac  SR_XS_PCS_TP_ERRCTR
+ * 0x0708  0x1c20  SR_PCS_TIME_SYNC_PCS_ABL
+ * 0x0709  0x1c24  SR_PCS_TIME_SYNC_TX_MAX_DLY_LWR
+ * 0x070a  0x1c28  SR_PCS_TIME_SYNC_TX_MAX_DLY_UPR
+ * 0x070b  0x1c2c  SR_PCS_TIME_SYNC_TX_MIN_DLY_LWR
+ * 0x070c  0x1c30  SR_PCS_TIME_SYNC_TX_MIN_DLY_UPR
+ * 0x070d  0x1c34  SR_PCS_TIME_SYNC_RX_MAX_DLY_LWR
+ * 0x070e  0x1c38  SR_PCS_TIME_SYNC_RX_MAX_DLY_UPR
+ * 0x070f  0x1c3c  SR_PCS_TIME_SYNC_RX_MIN_DLY_LWR
+ * 0x0710  0x1c40  SR_PCS_TIME_SYNC_RX_MIN_DLY_UPR
+ *
+ * MMD 3 (PCS), vendor-specific register window: 23 registers
+ * C45     MMIO    Register
+ * 0x8000  0x2000  VR_XS_PCS_DIG_CTRL1
+ * 0x8001  0x2004  VR_XS_PCS_DIG_CTRL2
+ * 0x8002  0x2008  VR_XS_PCS_DIG_ERRCNT_SEL
+ * 0x8004  0x2010  VR_XS_PCS_XAUI_CTRL
+ * 0x8005  0x2014  VR_XS_PCS_DEBUG_CTRL
+ * 0x8006  0x2018  VR_XS_PCS_EEE_MCTRL0
+ * 0x8007  0x201c  VR_XS_PCS_KR_CTRL
+ * 0x8008  0x2020  VR_XS_PCS_EEE_TXTIMER
+ * 0x8009  0x2024  VR_XS_PCS_EEE_RXTIMER
+ * 0x800b  0x202c  VR_XS_PCS_EEE_MCTRL1
+ * 0x8010  0x2040  VR_XS_PCS_DIG_STS
+ * 0x8011  0x2044  VR_XS_PCS_ICG_ERRCNT1
+ * 0x8015  0x2054  VR_XS_PCS_GPIO
+ * 0x8018  0x2060  VR_XS_PCS_CDT_STS
+ * 0x8019  0x2064  VR_XS_PCS_MISC_STS
+ * 0x801f  0x207c  VR_XS_PCS_NSNPS_EEE_CTRL
+ * 0x80f0  0x23c0  VR_XS_PCS_SFTY_UE_INTR0
+ * 0x80f1  0x23c4  VR_XS_PCS_SFTY_ERR_INJ
+ * 0x80f2  0x23c8  VR_XS_PCS_SFTY_CE_INTR
+ * 0x80f3  0x23cc  VR_XS_PCS_SFTY_DBG_CTRL
+ * 0x80f4  0x23d0  VR_XS_PCS_SFTY_DISABLE
+ * 0x80f5  0x23d4  VR_XS_PCS_SFTY_TMR_CTRL
+ * 0x80f8  0x23e0  VR_XS_PCS_SFTY_UE_INTR1
+ *
+ * MMD 31 (VEND2), SR_MII register window: 8 registers
+ * C45     MMIO    Register
+ * 0x0000  0x4000  SR_MII_CTRL
+ * 0x0001  0x4004  SR_MII_STS
+ * 0x0002  0x4008  SR_MII_DEV_ID1
+ * 0x0003  0x400c  SR_MII_DEV_ID2
+ * 0x0004  0x4010  SR_MII_AN_ADV
+ * 0x0005  0x4014  SR_MII_LP_BABL
+ * 0x0006  0x4018  SR_MII_AN_EXPN
+ * 0x000f  0x403c  SR_MII_EXT_STS
+ *
+ * MMD 31 (VEND2), VR_MII register window: 5 registers
+ * C45     MMIO    Register
+ * 0x8000  0x5000  VR_MII_DIG_CTRL1
+ * 0x8001  0x5004  VR_MII_AN_CTRL
+ * 0x8002  0x5008  VR_MII_AN_INTR_STS
+ * 0x8004  0x5010  VR_MII_DIG_CTRL3
+ * 0x800a  0x5028  VR_MII_LINK_TIMER_CTRL
+ *
+ */
+static int qcom_xpcs_reg_offset(int devad, int reg)
+{
+	unsigned int base, size;
+
+	if (reg < 0 || reg > 0xffff)
+		return -EINVAL;
+
+	switch (devad) {
+	case MDIO_MMD_PCS:
+		if (reg & QCOM_XPCS_VENDOR) {
+			base = QCOM_XPCS_VR_PCS_BASE;
+			size = QCOM_XPCS_VR_PCS_SIZE;
+		} else {
+			base = QCOM_XPCS_SR_PCS_BASE;
+			size = QCOM_XPCS_SR_PCS_SIZE;
+		}
+		break;
+	case MDIO_MMD_VEND2:
+		if (reg & QCOM_XPCS_VENDOR) {
+			base = QCOM_XPCS_VR_MII_BASE;
+			size = QCOM_XPCS_VR_MII_SIZE;
+		} else {
+			base = QCOM_XPCS_SR_MII_BASE;
+			size = QCOM_XPCS_SR_MII_SIZE;
+		}
+		break;
+	default:
+		return -EINVAL;
+	}
+
+	reg &= ~QCOM_XPCS_VENDOR;
+	if ((unsigned int)reg >= size / sizeof(u32))
+		return -EINVAL;
+
+	return base + reg * sizeof(u32);
+}
+
+static int qcom_xpcs_read_c45(struct mii_bus *bus, int addr, int devad, int reg)
+{
+	struct qcom_xpcs *xpcs = bus->priv;
+	int offset, ret;
+
+	if (addr != 0)
+		return -ENODEV;
+
+	/* IEEE 802.3 clause 45.2: undefined registers read as zero. */
+	offset = qcom_xpcs_reg_offset(devad, reg);
+	if (offset < 0)
+		return 0;
+
+	ret = pm_runtime_resume_and_get(xpcs->dev);
+	if (ret < 0)
+		return ret;
+
+	ret = readl(xpcs->base + offset) & 0xffff;
+	pm_runtime_put(xpcs->dev);
+	return ret;
+}
+
+static int qcom_xpcs_write_c45(struct mii_bus *bus, int addr, int devad, int reg,
+			       u16 val)
+{
+	struct qcom_xpcs *xpcs = bus->priv;
+	int offset, ret;
+
+	if (addr != 0)
+		return -ENODEV;
+
+	offset = qcom_xpcs_reg_offset(devad, reg);
+	if (offset < 0)
+		return 0;
+
+	ret = pm_runtime_resume_and_get(xpcs->dev);
+	if (ret < 0)
+		return ret;
+
+	writel(val, xpcs->base + offset);
+	pm_runtime_put(xpcs->dev);
+	return 0;
+}
+
+static int qcom_xpcs_read_c22(struct mii_bus *bus, int addr, int reg)
+{
+	return qcom_xpcs_read_c45(bus, addr, MDIO_MMD_VEND2, reg);
+}
+
+static int qcom_xpcs_write_c22(struct mii_bus *bus, int addr, int reg, u16 val)
+{
+	return qcom_xpcs_write_c45(bus, addr, MDIO_MMD_VEND2, reg, val);
+}
+
+static void qcom_xpcs_exit_pm(void *data)
+{
+	struct qcom_xpcs *xpcs = data;
+
+	pm_runtime_disable(xpcs->dev);
+	if (!pm_runtime_status_suspended(xpcs->dev))
+		clk_disable_unprepare(xpcs->csr_clk);
+	pm_runtime_set_suspended(xpcs->dev);
+	if (IS_ENABLED(CONFIG_PM))
+		dev_pm_genpd_rpm_always_on(xpcs->dev, false);
+}
+
+static int qcom_xpcs_probe(struct platform_device *pdev)
+{
+	static atomic_t id = ATOMIC_INIT(-1);
+	struct device *dev = &pdev->dev;
+	struct mdio_device *mdiodev;
+	struct qcom_xpcs *xpcs;
+	struct resource *res;
+	struct mii_bus *bus;
+	struct clk *eee_clk;
+	int ret;
+
+	xpcs = devm_kzalloc_obj(dev, *xpcs);
+	if (!xpcs)
+		return -ENOMEM;
+	xpcs->dev = dev;
+	platform_set_drvdata(pdev, xpcs);
+	xpcs->pdata = device_get_match_data(dev);
+	if (!xpcs->pdata)
+		return -EINVAL;
+
+	res = platform_get_resource(pdev, IORESOURCE_MEM, 0);
+	if (!res || resource_size(res) < QCOM_XPCS_REG_SIZE)
+		return dev_err_probe(dev, -EINVAL, "Invalid register aperture\n");
+	xpcs->base = devm_ioremap_resource(dev, res);
+	if (IS_ERR(xpcs->base))
+		return PTR_ERR(xpcs->base);
+
+	/* Keep the optional EEE clock enabled while the PCS provider is active. */
+	eee_clk = devm_clk_get_optional_enabled(dev, "eee");
+	if (IS_ERR(eee_clk))
+		return dev_err_probe(dev, PTR_ERR(eee_clk), "Failed to enable EEE clock\n");
+	xpcs->csr_clk = devm_clk_get(dev, "csr");
+	if (IS_ERR(xpcs->csr_clk))
+		return dev_err_probe(dev, PTR_ERR(xpcs->csr_clk), "Failed to get CSR clock\n");
+
+	ret = clk_prepare_enable(xpcs->csr_clk);
+	if (ret)
+		return ret;
+	ret = pm_runtime_set_active(dev);
+	if (ret)
+		goto err_clk;
+
+	/* Gate CSR access at runtime without losing the PCS state. */
+	if (IS_ENABLED(CONFIG_PM)) {
+		ret = dev_pm_genpd_rpm_always_on(dev, true);
+		if (ret)
+			goto err_clk;
+	}
+	pm_runtime_enable(dev);
+	ret = devm_add_action_or_reset(dev, qcom_xpcs_exit_pm, xpcs);
+	if (ret)
+		return ret;
+
+	bus = devm_mdiobus_alloc_size(dev, 0);
+	if (!bus)
+		return -ENOMEM;
+	bus->name = "Qualcomm Nord DW XPCS MCI/APB3";
+	bus->parent = dev;
+	bus->priv = xpcs;
+	bus->phy_mask = ~0;
+	bus->read = qcom_xpcs_read_c22;
+	bus->write = qcom_xpcs_write_c22;
+	bus->read_c45 = qcom_xpcs_read_c45;
+	bus->write_c45 = qcom_xpcs_write_c45;
+	snprintf(bus->id, MII_BUS_ID_SIZE, "qcom-xpcs-%x", atomic_inc_return(&id));
+	ret = devm_mdiobus_register(dev, bus);
+	if (ret)
+		return ret;
+
+	mdiodev = mdio_device_create(bus, 0);
+	if (IS_ERR(mdiodev))
+		return PTR_ERR(mdiodev);
+	device_set_node(&mdiodev->dev, fwnode_handle_get(dev_fwnode(dev)));
+	dev_set_of_node_reused(&mdiodev->dev);
+	/* Consumers find this child with xpcs_create_fwnode(). */
+	mdiodev->dev.platform_data = (void *)xpcs->pdata;
+	ret = mdio_device_register(mdiodev);
+	if (ret) {
+		mdio_device_free(mdiodev);
+		return ret;
+	}
+
+	pm_runtime_idle(dev);
+	return 0;
+
+err_clk:
+	clk_disable_unprepare(xpcs->csr_clk);
+	pm_runtime_set_suspended(dev);
+	return ret;
+}
+
+static int qcom_xpcs_runtime_suspend(struct device *dev)
+{
+	struct qcom_xpcs *xpcs = dev_get_drvdata(dev);
+
+	clk_disable_unprepare(xpcs->csr_clk);
+	return 0;
+}
+
+static int qcom_xpcs_runtime_resume(struct device *dev)
+{
+	struct qcom_xpcs *xpcs = dev_get_drvdata(dev);
+
+	return clk_prepare_enable(xpcs->csr_clk);
+}
+
+static DEFINE_RUNTIME_DEV_PM_OPS(qcom_xpcs_pm_ops,
+				qcom_xpcs_runtime_suspend,
+				qcom_xpcs_runtime_resume, NULL);
+
+static const struct dw_xpcs_platform_data qcom_nord_xpcs_data = {
+	.info = {
+		.pcs = DW_XPCS_ID_NATIVE,
+		.pma = DW_XPCS_PMA_ID_NATIVE,
+	},
+	.flags = DW_XPCS_USXGMII_C37_AN,
+};
+
+static const struct of_device_id qcom_xpcs_of_match[] = {
+	{ .compatible = "qcom,nord-dw-xpcs", .data = &qcom_nord_xpcs_data },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, qcom_xpcs_of_match);
+
+static struct platform_driver qcom_xpcs_driver = {
+	.probe = qcom_xpcs_probe,
+	.driver = {
+		.name = "qcom-xpcs",
+		.of_match_table = qcom_xpcs_of_match,
+		.pm = pm_ptr(&qcom_xpcs_pm_ops),
+	},
+};
+module_platform_driver(qcom_xpcs_driver);
+
+MODULE_DESCRIPTION("Qualcomm Nord DesignWare XPCS platform driver");
+MODULE_LICENSE("GPL");

-- 
2.34.1


