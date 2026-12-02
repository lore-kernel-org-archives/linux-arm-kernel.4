Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F344F606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 07:16:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mx3UjAhe;
	dkim=pass (1024-bit key) header.d=mail.zgclab.edu.cn header.i=@mail.zgclab.edu.cn header.a=rsa-sha256 header.s=dkim header.b=YDt6A8H5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=mV7fSEphoPnN/zsOh8PK5rZcaDdeY4J4GpIgw0aiA5s=; b=mx3UjAhe7N/KCHyvRUUvZStNQC
	v3Z6Q9/hpoO6vnQ0Mb79KcwdlFNK04PhHPPO4QJcsjMvjVgacH4WH7sGCZilSnCRODSOrspn//E+/
	IfvblsR2FgekChe1EwcM2EBT53N+jSd2nV9i/mqmhq5OvTkurB6C6nUjLo2wM7HU73Hc/+izArzwj
	T5Mq7mnuE5nNcjdFX7o8YR4UL5bg2FaxeKei+jzDXXaVhPY0FFdgFuwWFy4fX7baSXi8ZqsryBOqO
	qMQfptwkAt5yuqwQM2oG4Ox/ZDAwal82Nkpnx3nVkcMNxlI7nzZsqY0pVy0uk8JX4Eg8mHyCmWM5p
	uDmO7uxQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYeZE-0000000AUTM-3Sx8;
	Wed, 02 Dec 2026 07:15:52 +0000
Received: from azure-sdnproxy.icoremail.net ([52.187.6.220])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYeZ8-0000000AUT1-0V5Q
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 07:15:51 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.zgclab.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=mV7fSEphoPnN/zsOh8PK5rZcaDdeY4J4GpIgw0aiA5s=; b=YDt6A8H5q2cjy
	buuW9jvNk60wYcXeKjRErm8OcC/5DBX18TbKdB4s0YPKdnZXwIBmSp55QIheV1b8
	Z/mNlLaVzwE8FofTSLFCgL+UfMPUdp2cDuIdtbL473m/WWJFwlR2jTRWo6YFIG9R
	lydqU4neeXAEc4J9TBYYCNRty9O92w=
Received: from stmpe_v3_final.eml (unknown [58.206.202.11])
	by web1 (Coremail) with SMTP id yAQGZQDHPD2VxQ9rAdL+Ag--.33357S2;
	Wed, 02 Dec 2026 15:15:33 +0800 (CST)
From: Haoran Wang <wanghr2026@mail.zgclab.edu.cn>
To: Lee Jones <lee@kernel.org>
Cc: Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, mfd@lists.linux.dev, linux-stm32@st-md-mailman.stormreply.com, linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: [PATCH v3] mfd: stmpe: Disable regulators on probe failure
Date: Wed, 02 Dec 2026 15:15:28 +0800
Message-ID: <179619572843.13140.11186460469603468044@mail.zgclab.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: yAQGZQDHPD2VxQ9rAdL+Ag--.33357S2
X-Coremail-Antispam: 1UD129KBjvJXoWxArW7AFy5Ww4DurWfJw4rGrg_yoWrZFWDpr
	WDXF90kr18ZFWIkan8Ar4xX3ZagrW8t397CrykW3yfXw15ZF9rJryvkF1YvF1rXrykJa1a
	yrZrAr1IkF12vFJanT9S1TB71UUUUUDqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU92b7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVWxJVW8Jr1l84ACjcxK6I
	8E87Iv6xkF7I0E14v26r4UJVWxJr1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8I
	j28IcVAaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_JrI_Jr
	ylYx0Ex4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwCY
	1x0262kKe7AKxVWUAVWUtwCY02Avz4vE14v_GF4l42xK82IYc2Ij64vIr41l4I8I3I0E4I
	kC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWU
	WwC2zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr
	0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE42xK8VAvwI8IcIk0rVWU
	JVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r1j6r4UYx
	BIdaVFxhVjvjDU0xZFpf9x07b5-ewUUUUU=
X-CM-SenderInfo: pzdqwxbusqjlo62juzldeovvfxof0/1tbiAgIGD2sLVtCTdAAEsM
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_231547_032006_055666C0 
X-CRM114-Status: GOOD (  14.86  )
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The VCC and VIO supplies are enabled in stmpe_probe() but were never
disabled if probing failed later, leaking the enabled regulators.

Register a devm action to disable each supply as soon as it has been
successfully enabled, and drop the manual regulator_disable() calls
from stmpe_remove() so the supplies are disabled exactly once via
devres.

Fixes: 9c9e321455fb ("mfd: stmpe: add optional regulators")
Signed-off-by: Haoran Wang <wanghr2026@mail.zgclab.edu.cn>
---
Changes in v3:
- Register a devm action per regulator as soon as it is enabled, using a
  stmpe_disable_regulator() callback, instead of tracking the enabled
  state in vcc_enabled/vio_enabled flags (suggested by Lee Jones).

Changes in v2:
- Track whether each supply was enabled in dedicated flags rather than
  consulting regulator_is_enabled(), which reports hardware state.
- Drop the manual regulator_disable() calls from stmpe_remove() so the
  supplies are disabled exactly once.

 drivers/mfd/stmpe.c | 28 +++++++++++++++++++++-------
 1 file changed, 21 insertions(+), 7 deletions(-)

diff --git a/drivers/mfd/stmpe.c b/drivers/mfd/stmpe.c
index fd51ba74275c..e28419263ef5 100644
--- a/drivers/mfd/stmpe.c
+++ b/drivers/mfd/stmpe.c
@@ -1362,6 +1362,11 @@ static void stmpe_of_probe(struct stmpe_platform_data *pdata,
 	}
 }

+static void stmpe_disable_regulator(void *regulator)
+{
+	regulator_disable(regulator);
+}
+
 /* Called from client specific probe routines */
 int stmpe_probe(struct stmpe_client_info *ci, enum stmpe_partnum partnum)
 {
@@ -1408,14 +1413,28 @@ int stmpe_probe(struct stmpe_client_info *ci, enum stmpe_partnum partnum)
 	stmpe->vcc = devm_regulator_get_optional(ci->dev, "vcc");
 	if (!IS_ERR(stmpe->vcc)) {
 		ret = regulator_enable(stmpe->vcc);
-		if (ret)
+		if (ret) {
 			dev_warn(ci->dev, "failed to enable VCC supply\n");
+		} else {
+			ret = devm_add_action_or_reset(ci->dev,
+						       stmpe_disable_regulator,
+						       stmpe->vcc);
+			if (ret)
+				return ret;
+		}
 	}
 	stmpe->vio = devm_regulator_get_optional(ci->dev, "vio");
 	if (!IS_ERR(stmpe->vio)) {
 		ret = regulator_enable(stmpe->vio);
-		if (ret)
+		if (ret) {
 			dev_warn(ci->dev, "failed to enable VIO supply\n");
+		} else {
+			ret = devm_add_action_or_reset(ci->dev,
+						       stmpe_disable_regulator,
+						       stmpe->vio);
+			if (ret)
+				return ret;
+		}
 	}
 	dev_set_drvdata(stmpe->dev, stmpe);

@@ -1489,11 +1508,6 @@ void stmpe_remove(struct stmpe *stmpe)
 	if (stmpe->domain)
 		irq_domain_remove(stmpe->domain);

-	if (!IS_ERR(stmpe->vio) && regulator_is_enabled(stmpe->vio))
-		regulator_disable(stmpe->vio);
-	if (!IS_ERR(stmpe->vcc) && regulator_is_enabled(stmpe->vcc))
-		regulator_disable(stmpe->vcc);
-
 	__stmpe_disable(stmpe, STMPE_BLOCK_ADC);

 	mfd_remove_devices(stmpe->dev);

---

PoC reproduction (7.4.0-rc2, arm64 QEMU virt, unmodified kernel):

Device tree injection, spliced into the QEMU virt machine DT:

    reg_vcc: regulator-0 { compatible = "regulator-fixed";
        regulator-name = "stmpe-vcc"; regulator-min-microvolt = <3300000>;
        regulator-max-microvolt = <3300000>; };

    reg_vio: regulator-1 { compatible = "regulator-fixed";
        regulator-name = "stmpe-vio"; regulator-min-microvolt = <1800000>;
        regulator-max-microvolt = <1800000>; };

    i2c@0 { compatible = "i2c-gpio";
        sda-gpios = <&gpio0 0 0>; scl-gpios = <&gpio0 1 0>;
        i2c-gpio,delay-us = <2>; #address-cells = <1>; #size-cells = <0>;
        stmpe811@41 { compatible = "st,stmpe811"; reg = <0x41>;
            vcc-supply = <&reg_vcc>; vio-supply = <&reg_vio>; }; };

The stmpe811 node has no interrupts property, so the probe enables both
rails and then returns -ENODEV on the no-irq check.

Trigger:

    modprobe i2c-gpio
    modprobe stmpe-i2c

Result:

    stmpe-i2c 0-0041: stmpe811 configured in no-irq mode by platform data
    stmpe-i2c 0-0041: stmpe811 does not support no-irq mode!
    WARNING: drivers/regulator/core.c:2678 at _regulator_put
    WARNING: drivers/regulator/core.c:2678 at _regulator_put

Two warnings, one per leaked rail, and the regulator use counts go from
1 to 2 after the failed probe.

Note: the PoC was generated with AI assistance and the vulnerability was
found by static analysis. The device tree is trusted input (a bad DT
requires root or physical access), so this is not a security fix, but it
prevents a potential resource leak or system failure on a failed probe or
an old or malformed DT.


