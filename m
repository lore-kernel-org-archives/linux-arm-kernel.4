Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00C1E606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 00:32:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bDw7wfFd;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H9Cb4r0c
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=PbFbAPst34bcNS77Zxl6uVF9aodH05jBrqtRpFOJ9/4=; b=bDw7wfFdHtXjR/
	/U+HQxIYiCBu9ZZ9o66MvSeLDOrbWUjpNyrKTZ3Er1vR4afNPpot3Q8ExBIsgA9GqhtVeEIalVV0j
	vqV0KvtqEPrHj5d/74e/6PAFmuHTl8hHESJHJP68ZbwrjFTB++kbaTzzmkkeTf9msuWMjSptvZd6X
	foCYLT5OwqcWlLIcg59fyI0xl9kX7uEs0XaZkVVgQ3ClHL4K6yJphI2VAbmsutT7Gwp8e6/LY54QQ
	h53oMAaqCCBln+ROKZQsY1LTU6Z2TQ/ClpIJeqSahxcISWLUWr1PSjtbfDHsv/PGSEgeqEvLxscuR
	iRODmhBOij8stKok0aTw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhFi6-0000000GriE-3LVI;
	Sat, 26 Dec 2026 00:32:34 +0000
Received: from mail-ed1-x530.google.com ([2a00:1450:4864:20::530])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhFi3-0000000Grfc-3MnK
	for linux-arm-kernel@lists.infradead.org;
	Sat, 26 Dec 2026 00:32:33 +0000
Received: by mail-ed1-x530.google.com with SMTP id 4fb4d7f45d1cf-6b8a2518f7cso3721774a12.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 25 Dec 2026 16:32:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798245150; x=1798849950; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PbFbAPst34bcNS77Zxl6uVF9aodH05jBrqtRpFOJ9/4=;
        b=H9Cb4r0cqMwjIjsye/JWMwM9QGjKa4nckXZ6qNwc6UqxpWTu6IWIXv1n4pIXGBMTum
         RwfssoI+iZBMTryF+lGHvgmd+d6LQSlF6jGz7xJzz3u+RmPuVfLJdyw9Va8ywYF5dpH+
         Ohl69hehwyiVg9jAtEpoeoZgjdc+mFZhIeS79mABuH5iG7sWra/0F3uCT6aNwCGd8Wdy
         9KM3mL++xYOWoRU6UBozOtOVu6HmMhiKKmANsywUudMmxlGDiUv8IrNqH9s7ZSi7mSkt
         HBDTkStaso+7ibg5MzbxjLy+oU8fV5z9JkzUb7S463ZiOy3m3KiuiiYjcfFvK1+Tiqmi
         oL2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798245150; x=1798849950;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PbFbAPst34bcNS77Zxl6uVF9aodH05jBrqtRpFOJ9/4=;
        b=fpPXYboI6SAc3UPpKNI4NMXwUXAl6yMYzPMUAwwhtx3h0HInIHDCFWuGaWkCVy38ok
         TK9+h8ABp+nMGCZvJISDPIJ35lp5UUIEPSNl8B0QKoprJVdesHpYH45SIwvsNkaWWAYX
         6wHvZUvYZwQyO5wSY1h4tmxTUHgm5kBaLNmWFGrg6ptHprnsSS8tD1i1E9z3mxRH+4gi
         yqAvXnHoz8ajESHacHMMBu0zjcjqxCUh7NEQFKgjuULH+zAl90DuQ9r74gC/TevOfogo
         gA0eoInogIwyWTzn9RUYki6wgQ4HKe/8vUUUvgp1RJ7nfhyMdSRQEkgaOKXEfTn2uWUA
         bkNQ==
X-Forwarded-Encrypted: i=1; AL+hErHRfPsFPJBtdd7v6ykgYYhySrry/F5QI1g0o+jPEs/NT2WpVMSs+CsiTHWIQ+/JN4yDnglGkBw4ow7aEnc7BQmd@lists.infradead.org
X-Gm-Message-State: AB4q+uHRqxWQXx63PTGWD7vMQmujbbsn5CA9Mv9UU1BRQhDt2w+fd7zG
	pt7c45w1Yb0GRgCocq10g2M8lSN/0HzzBCSmWPxBoEQQSDh4fLmoSS1l
X-Gm-Gg: AZFdTZdwZTlkmX0q4gn0HusW7QhlaXUnVBxFoV7mm+l81zGLUBQbqW99zfW7atD48x/
	HbNwYT/niVNOqW7zAQUFV40alOXqIC7oqWG3JJTTHZ3+2Mc7DI3QF+FkS65GY/mW9fx1tkbOkJ3
	sG/exB58H1g7p7eRIZnb32h5IuvOwkoyzb8yxkyx/nY4eSTiiaCGuyn6Sh4GfFtmL8XWlS4AVmf
	+xGrkXHwYRKF68BGKyDwNpdEmSPHhfpUTsqQiHwepSs0aT66QqF0mitZmSdQ6cEe2yp8GW/p63D
	twU6HQJa16Ns+YBOfhRfoaEbj3vi6NBZYxw74++xz/ZmsPMzCIX98c/G+JbrbVjd/6ztwfoPP2h
	SKN3ay4bG4glEaM5V+KssKkBYQLbmZp4DR0Hav6/F9lfYLr+D60KTkdNGuR/NLAtNkxI4pJz5a0
	f5HgzmG8Rsog4rwRqh79nMpqYTk93nWtIlszn5l86hIJAEnvpVc/w+D83JLR5bQIUywUpTskO/D
	GVqjNXp/5NO1w8bO251HDaOKwRmlfOXJyKieTG3thRHVyi1UVM88WyEv1clKdxmLuKG3c7mJRjt
	QQ0YDxGuZx1Xgor8yZuUezr/nO0yqOXg2ueHJyj5JSG8ZtOh0xgpyc+WOfVHRYDF2+rXVa7Sisp
	J/A5DshzDQTOa1GRf+m7k/g==
X-Received: by 2002:a05:6402:234c:b0:6d2:9149:4415 with SMTP id 4fb4d7f45d1cf-6d300086841mr6807807a12.29.1798245149725;
        Fri, 25 Dec 2026 16:32:29 -0800 (PST)
Received: from kordpc.lan ([80.248.138.39])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d36dba61c4sm3414853a12.10.2026.12.25.16.32.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 16:32:29 -0800 (PST)
From: Kordian Chmielewski <kudzo51@gmail.com>
To: Jim Quinlan <jim2101024@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>
Cc: Rob Herring <robh@kernel.org>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	Anatoliy Shulika <shulikaa@icloud.com>,
	bcm-kernel-feedback-list@broadcom.com,
	linux-pci@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH 1/2] PCI: brcmstb: Enable the inbound windows on BCM4908
Date: Sat, 26 Dec 2026 01:32:25 +0100
Message-ID: <20261226003226.2560732-2-kudzo51@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261226003226.2560732-1-kudzo51@gmail.com>
References: <20261226003226.2560732-1-kudzo51@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_163231_871591_F98CCE14 
X-CRM114-Status: GOOD (  18.29  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On BCM4908, an inbound window stays closed until the access enable bit in
its UBUS remap register is set. The driver sets this bit on BCM7712 and
BCM2712 only. On BCM4908, the link comes up and the device behind the port
is found, but its DMA does not reach the memory.

Make the check for these two SoCs a flag and set it for BCM4908, too. Skip
the windows of size zero: on BCM4908, these are the ones that the driver
keeps disabled, and the other two do not have any.

Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>
---
 drivers/pci/controller/pcie-brcmstb.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/drivers/pci/controller/pcie-brcmstb.c b/drivers/pci/controller/pcie-brcmstb.c
index 1c142f52f227..99495281013d 100644
--- a/drivers/pci/controller/pcie-brcmstb.c
+++ b/drivers/pci/controller/pcie-brcmstb.c
@@ -310,6 +310,8 @@ struct inbound_win {
 #define CFG_FLG_HAS_ERR_REPORT			BIT(1)
 /* SoC uses a Broadcom variant of the MIPS-1 ISA */
 #define CFG_FLG_IS_BMIPS			BIT(2)
+/* The inbound windows must also be enabled in their UBUS remap registers */
+#define CFG_FLG_HAS_UBUS_REMAP			BIT(3)
 
 struct pcie_cfg_data {
 	const int *offsets;
@@ -1132,10 +1134,10 @@ static void set_inbound_win_registers(struct brcm_pcie *pcie,
 		/*
 		 * Most STB chips:
 		 *     Do nothing.
-		 * 7712:
-		 *     All of their BARs need to be set.
+		 * 4908 and 7712:
+		 *     All of their enabled BARs need to be set.
 		 */
-		if (pcie->cfg->soc_base == BCM7712) {
+		if (size && BFLAG(pcie, HAS_UBUS_REMAP)) {
 			/* BUS remap register settings */
 			reg_offset = brcm_ubus_reg_offset(i);
 			tmp = lower_32_bits(cpu_addr) & ~0xfff;
@@ -1980,6 +1982,7 @@ static const struct pcie_cfg_data bcm2712_cfg = {
 	.post_setup	= brcm_pcie_post_setup_bcm2712,
 	.quirks		= CFG_QUIRK_AVOID_BRIDGE_SHUTDOWN |
 		CFG_QUIRK_NO_RGR1_TIMER,
+	.flags		= CFG_FLG_HAS_UBUS_REMAP,
 	.num_inbound_wins = 10,
 };
 
@@ -1990,6 +1993,7 @@ static const struct pcie_cfg_data bcm4908_cfg = {
 	.bridge_sw_init_set = brcm_pcie_bridge_sw_init_set_generic,
 	.num_inbound_wins = 3,
 	.quirks		= CFG_QUIRK_PERST_PCIE_REV_CUTOFF,
+	.flags		= CFG_FLG_HAS_UBUS_REMAP,
 };
 
 static const struct pcie_cfg_data bcm7278_cfg = {
@@ -2038,6 +2042,7 @@ static const struct pcie_cfg_data bcm7712_cfg = {
 	.soc_base	= BCM7712,
 	.num_inbound_wins = 10,
 	.quirks		= CFG_QUIRK_NO_RGR1_TIMER,
+	.flags		= CFG_FLG_HAS_UBUS_REMAP,
 };
 
 static const struct of_device_id brcm_pcie_match[] = {
-- 
2.98.0


