Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E8DF606A325
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 16:48:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DPVWxu1i;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qioL4S8F
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=vfL2xseCI3t5Kp/r1Cm317QQbXLd+k4gFD2OJHOMrIM=; b=DPVWxu1iAAc/lo
	8XAn5Xuws0cLNY0SA4WY/jcCWF5Nx5lkvSMGJq5BM94C5dLaAXLyuClacEaWE+ZYbvy58nwWxmejN
	fikd7tX6V3mpMum7//bJCBHoOOZtmtpunpnI14uLRjDZhO+weGBpxOfSKEA9530EKQ5f4FpiJfzbH
	ZkLy69W20raWuyEdO27R3tGuFve5OreeZCcoCJjpFtrvMSOY6Dv08SofnYcOwQyuU+1jObJgBP00l
	RGRDGxgGygLgsjrKI6nuO+uPdLOHSGGw18tFE0nnYE4TBmG/BcTb/u0UFqHQV2Jf3ykKcQ8MzAGiL
	TBujJVEgO5OJnQgxi1lQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYOFQ-00000008JqF-3C85;
	Tue, 01 Dec 2026 13:50:20 +0000
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYOFL-00000008Jmi-3Rsd
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 13:50:17 +0000
Received: by mail-wr1-x433.google.com with SMTP id ffacd0b85a97d-48e20ed3b9dso10535512f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 05:50:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796133014; x=1796737814; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vfL2xseCI3t5Kp/r1Cm317QQbXLd+k4gFD2OJHOMrIM=;
        b=qioL4S8FwlmSM0XvGFPLKJwiJ5ySdrgBi6Qrk3rYwwMzeYRAluKbZ5R6rMgJU6Dw96
         K7SpBDTDjac+VAdviiye5JnCc78U2mgjkBgYz8pJElhFhGOsv79PMQp/nhnVgxa41x6z
         Abo8ClBFseHwq1JNP6F+laeQXN9yvNcVCL9ANtIutB3wcZ2Ny580dBdpU7GQFEini7ie
         BxPRVFi+ElxbOF3qybddilCad3O/BbRausHCdcV0a2XnkUxKRIZu47XeoFIm6PnSyzTO
         1aIEu09HkN8Dbi4Lae5XnIXk15oYzY4Er/6sS8L12tkDIaaxagqy5cAWNNEzDSjxUhDN
         scgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796133014; x=1796737814;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vfL2xseCI3t5Kp/r1Cm317QQbXLd+k4gFD2OJHOMrIM=;
        b=j2dz7APNg7B8XRzKU3iNBMGkTQs4C/8950nOkbXYz487q0GK5ztsDklJ4zwfA1EgbZ
         18Mnlk3H0Q+DILU5bhmL8reeisXUrFfVEjSj+mhZrYqXBc0KlQ1SKilSomGDRFSSOveM
         333dENRVrp2D/rTvt7CpaAj0gl8xDXWT1lc08GrzY/+ohHGeRiEUsygPvM0/eLJaBHVi
         kvDkwZlir9CTNe94To075GE1ExYEqvE9mSJuo9PYfKhDOjHnfeeiv3fcTRaFk/o69aFI
         4+FSuADSzvcs+V3SRDzfDibo/J7xlfCQJITChul9ejBBN0h1gajX+S2yY0C6RdlOeOmo
         9DRw==
X-Forwarded-Encrypted: i=1; AL+hErGnjIuAZKMDWG83e1I/JOMTDDsncYfKOnVac0w1+ag9fTmGsB3MK3ROnVRHSuB9H6wiQBhmULbvWmHq1ZhLdI5S@lists.infradead.org
X-Gm-Message-State: APuU4Z8kwVnzq7ydmIsZsr3U8D5XSnEaQ7tEXYx58c8YGQqGc/Fr2fwI
	FhvNBLXfkUPzTDUN8O55j43A+txpLNjfPPIBrRaWkgBrrz+CICAVuOB1
X-Gm-Gg: AZFdTZdtuKzeOjW/TmdD4mBdkIMclPRIr2QZBG/BX+EJipS0MfCr5E7XKiW0t6h0FEZ
	srgEBbv0U5tnuC1D0/ylLZntDbt5kHjGyeSL0XvFz18EJt7AEezYndHawTWk/nc3jFTSR+tfJHL
	X4ux6ugPyQZWP8UcSDAILAZny1mm/fd6nMcv5ZHC4A16SBdn/OFW6j7qMmd0nd5YlGgtV+zNjQk
	RP0lgcVLpLK71zNu5oZAn5yNDg7uWQzuDpAdy2O3bmfEgYA4cDgCdVsUCzuTrrE8d+ieiadU8wv
	88YL0kxfQYcN/dpIwOOVHJuDekWvM2JcCdutE+Kqn3xqYLatWPOUO3fYcsCuXm9vxQiEM36M/Ix
	dy1JAGgwL1n+uYUpG67CYVnkn/XArpZJdqFXXp4Ld1mZ0o4fMPVmFl8yCtaWrSC3w9XJhUcB+XH
	sudHyou8fhejTzEx+O6fNn1J9aStSfMbDPTJD+n2yaK4JocQrmaM1CiTHJEfS2V3nQc10unKcd8
	fJhwarzsGvWblDmBbXcdAA8SFqLPrnaUE0Z5hWkLGZtZ4DiqaukicBcTjsAPsJhwDry7m16dSXa
	GnyDuWNFm/+Gp4LzVgB9aqkNA3reQwCPW3OOFnFwhvuwa02J2denSHuTxZd5SznEXZy+GokNnpG
	Q6Xp6WwkfvCqifKM=
X-Received: by 2002:a05:600c:4e93:b0:4a2:190f:cf6a with SMTP id 5b1f17b1804b1-4bb8894283emr745025805e9.35.1796133013686;
        Tue, 01 Dec 2026 05:50:13 -0800 (PST)
Received: from zeus.unificl3slsbnxe8mz.com (212.71.14.70.adsl.dyn.edpnet.net. [212.71.14.70])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8533579csm861351085e9.2.2026.12.01.05.50.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:50:13 -0800 (PST)
From: Sander Speetjens <sander.speetjens@gmail.com>
Date: Tue, 01 Dec 2026 14:49:43 +0100
Subject: [PATCH v6 2/3] firmware: raspberrypi: Register PMIC hwmon driver
 on Pi 5
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-hwmon-da9091-v6-2-3e08054ea066@gmail.com>
References: <20261201-hwmon-da9091-v6-0-3e08054ea066@gmail.com>
In-Reply-To: <20261201-hwmon-da9091-v6-0-3e08054ea066@gmail.com>
To: Florian Fainelli <florian.fainelli@broadcom.com>, 
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
 Stefan Wahren <wahrenst@gmx.net>, Guenter Roeck <linux@roeck-us.net>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: linux-kernel@vger.kernel.org, linux-rpi-kernel@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-hwmon@vger.kernel.org, 
 linux-doc@vger.kernel.org, Peter Robinson <pbrobinson@gmail.com>, 
 Sander Speetjens <sander.speetjens@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=2331;
 i=sander.speetjens@gmail.com; h=from:subject:message-id;
 bh=tAIZr08b4pJaY3BEjHKxazc3qU+0b5EDIvtMZHmGC7A=;
 b=owEBbQKS/ZANAwAKAXjNeEUMBchnAcsmYgBrDtCTQnd2FGlDnhGZXWlRLGmO2vay0/pCePdJG
 5TrJSXpitaJAjMEAAEKAB0WIQRWUkqLABoRw+7JUQF4zXhFDAXIZwUCaw7QkwAKCRB4zXhFDAXI
 Z0iND/9azD0lwPzvzrOaeBtvOsdp3vcNP48ER/6IQVCGyFUSYImZWsLAgt2Lx9zGUu8DVzdGVVt
 E6Ttwz7g3Tl8C2KPGjD3wcfhjlk3KkOLrjVYtEu/LUAA/Cv1XOM5XkBB8gezUR3+oOjCOhHdqyM
 cgxFJGssZyVGEvjhn0/JS97fpetVdqcCiKonSBlLDCWPt/son4NieyZKNjjKjcgsjpQauJgwKyZ
 Ta5fZcXUf9iakTdydBzp2I01/VZsAI0MkO1mnPp5OYwppJNNkXzUD9/BBFY2opV2pQdU64w6Jqu
 +PRNsKB/6QO8EkC9d8IrDTVZUl8kx3kd4tqr4m1f4jGSG3Hn0bxczycN+KMz6vLp79zwfiLN3N1
 0Q/xot9vquAYJ/xsyN2glDkRRCurORclpnw4vxJnB36oB+7xfE+6SC7rZU34agf3LlV5QPPvYHf
 sp3gfcxB0goAtE07+YochG3fxLrzLInGCk7TwUo2eJ22+h3D5ZqXxHuB4Z9HenVMmhvGYMif4gL
 neJvUEg94HT8uqEPY6gkLQcfj4A1MD5wEDggsiLY5nB95kBIYWIxqgVtrw7GtUwILzRTZPV9F+W
 USJ1iN8OqozSMJoarDZ01W36pnbNBashCM6VK3EWgJWpvLxBPSmp49yv7g3uNEAuiHRlj8Kopiw
 UwgCUp/rPNaPnVA==
X-Developer-Key: i=sander.speetjens@gmail.com; a=openpgp;
 fpr=56524A8B001A11C3EEC9510178CD78450C05C867
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_055015_883596_138DBF47 
X-CRM114-Status: GOOD (  14.92  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Register the raspberrypi-pmic-hwmon platform device
on BCM2712-based Raspberry Pi 5 systems,
including the BCM2712 D0 revision.

Store the registered device in the firmware state
and unregister it during driver removal
to ensure proper resource cleanup.

Signed-off-by: Sander Speetjens <sander.speetjens@gmail.com>
---
 drivers/firmware/raspberrypi.c | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/drivers/firmware/raspberrypi.c b/drivers/firmware/raspberrypi.c
index 68512224e3ce..6c5989cbbd92 100644
--- a/drivers/firmware/raspberrypi.c
+++ b/drivers/firmware/raspberrypi.c
@@ -34,6 +34,7 @@ struct rpi_firmware {
 
 	struct platform_device *hwmon_dev;
 	struct platform_device *clk_dev;
+	struct platform_device *pmic_dev;
 	struct platform_device *rtc_dev;
 };
 
@@ -249,6 +250,30 @@ static void rpi_register_clk_driver(struct device *dev, struct rpi_firmware *fw)
 	fw->clk_dev = pdev;
 }
 
+static void rpi_register_pmic_driver(struct device *dev, struct rpi_firmware *fw)
+{
+	struct platform_device *pdev;
+	u32 packet;
+	int ret;
+
+	/* Only present on Pi 5 (bcm2712) */
+	if (!(of_machine_is_compatible("brcm,bcm2712") ||
+	      of_machine_is_compatible("brcm,bcm2712-d0")))
+		return;
+
+	ret = rpi_firmware_property(fw, RPI_FIRMWARE_GET_PMIC_ADC,
+				    &packet, sizeof(packet));
+	if (ret)
+		return;
+
+	pdev = platform_device_register_data(dev, "raspberrypi-pmic-hwmon",
+					     -1, NULL, 0);
+	if (IS_ERR(pdev))
+		return;
+
+	fw->pmic_dev = pdev;
+}
+
 static void rpi_register_rtc_driver(struct device *dev, struct rpi_firmware *fw)
 {
 	struct platform_device *pdev;
@@ -371,6 +396,7 @@ static int rpi_firmware_probe(struct platform_device *pdev)
 	rpi_firmware_print_firmware_revision(fw);
 	rpi_register_hwmon_driver(dev, fw);
 	rpi_register_clk_driver(dev, fw);
+	rpi_register_pmic_driver(dev, fw);
 	rpi_register_rtc_driver(dev, fw);
 	rpi_register_reboot_mode(dev, fw);
 
@@ -395,6 +421,8 @@ static void rpi_firmware_remove(struct platform_device *pdev)
 	fw->hwmon_dev = NULL;
 	platform_device_unregister(fw->clk_dev);
 	fw->clk_dev = NULL;
+	platform_device_unregister(fw->pmic_dev);
+	fw->pmic_dev = NULL;
 	platform_device_unregister(fw->rtc_dev);
 	fw->rtc_dev = NULL;
 

-- 
2.56.1


