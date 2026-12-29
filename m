Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A623606A689
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 20:27:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=P6DWHaA6;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YUJvbSpX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=7plM3yM6j2D41wBhW+S7ORU+mwtcaj+GSdPi82sKpJc=; b=P6DWHaA6hzt+Gu
	H4yaRqVNi0GmFa83mExlEZv8T7O7fErTlpL2ZWe6Bn/fqbzJ1zh5uBtGiyShhmPGbbqVNGspODdQf
	lBoyq5mD9cqxC9er0dkkkzObbkdGyKxApxqq88hr8SNhVVzfxHuwmwkLfsoQZwhZepCsQpTGRxNCr
	uScuNaMp2AETo+UjqSaWrhnrDZM9XBE6XEeLYgnI0YA33K0TQneKNSTts5QHmeJ6hUODheUvM6JEY
	L2jfh3T5Mt+NI+1ETLLa3Hp+AHOFjlKvlnaERq2zpPrRBM1IgtTx7mDOo1Gg4nKipDRY9WbBUvTrh
	Ztv3GMBYrTyLnwg5sMbQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xidn9-00000004Yx9-1YfA;
	Tue, 29 Dec 2026 20:27:31 +0000
Received: from mail-qv1-xf36.google.com ([2607:f8b0:4864:20::f36])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xidmL-00000004YVb-3Kex
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 20:26:43 +0000
Received: by mail-qv1-xf36.google.com with SMTP id 6a1803df08f44-9266a65edb5so37586776d6.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 12:26:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798576000; x=1799180800; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7plM3yM6j2D41wBhW+S7ORU+mwtcaj+GSdPi82sKpJc=;
        b=YUJvbSpXykw3szjAKB9Wbb9AYvLFAWN4KJhAG2Q//y9cPs9TRqOSP+di4gPtkFDV++
         LFez4E6zA3h3bCu7B/bnRdW4Gp8E8EMYbr0uvNRr/lgIbRC65LqWB0jXP1ptaPXg/cIz
         YJnRZQwVD4ITI1st6qNZE/2Ax3PdotJ7gEtUlo2a/NN7ZYyN08u6kvvGSvAyPsoKzc41
         FjcGtUFYrYUeDhTZU/xBdaeQeQb+YSmyF5eAUmkckuDg/5PuWXLvFRRFHzQoPpL3C4KV
         ghAg23pGj3X8uwBGvkft2YXhsm8btI2NUycKB0lhCSJfAuEYSvSdPpEThMZLr/4Ga6Od
         nAYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798576000; x=1799180800;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7plM3yM6j2D41wBhW+S7ORU+mwtcaj+GSdPi82sKpJc=;
        b=ZvqQx0EdbB8DHEFBy3VKK2mn9TBiIW7kQjiOplltzsK+fDh/eX/8qgqOLbR54uJ8k7
         wv2zZCya2mafzmS6H9XCrYMwXC8n6GRda6OHIF2KNio6RuRS881yimLDeyTFX22fVxnW
         g+G3O2QqbMtmQ0nHbZWq4DeS0Z+G5aQ7+uaIhw2WlcCunhaFhyivErmZOlN76QAvb/mV
         Z4ftkdbFXfjYZ2+d+Wb0iZX9X6cWNMGsygqB6hP4IFDGZoyd0DJ+VINX1xxr6pcGUfd4
         nPD7L35cYt4e58UWmt1yy22eyqJq19oTRKrG51/k2d/7ZQ5Ot8vK0x7PTB8hObaoYpS0
         +9fw==
X-Forwarded-Encrypted: i=1; AL+hErH8sj075WCQKF86ib/rLuZ2zxLcWpJ+Y1Ed967oAkEy4aMwZF7qhSa/W/QLxwwNFyy0+lOMXbeG6oTVFFMnnCI/@lists.infradead.org
X-Gm-Message-State: AB4q+uFIAo3oz0n41YSNdf3gerL78BrKt2N4d1hdcpw/mHol6LpEmN2/
	xjzEZQsSauvsTpHZZH6NR0hfldJDCNh2pcCJ8TEN7PZNjVe1e91lNOss
X-Gm-Gg: AZFdTZeiQUYQt0kYfWWAa929sJp5jR5my7V36ujeIasf1T8j4XNIXRzCKvU2yDIzUvl
	Z1fdynFUH+tBi7+E8CaJFsNE/KL/t+6RFuRq+k5BeYSkGM9EDxOrokb+c/LRJ4dZmEeNjWsYmET
	+ZXP/1q+zbDSRI8nOwfqO13cdeN2maGrMEMB6E2i+WSIWX1hBGfO5P8IvKc4GirvPOqUOh935De
	OhebbaDntE45SlRcm37wEfNHs+RMztS8NxKOpcOjSOtNsvN5hpJnK/HNYm8BO6I6Wjmp9wuRcrm
	m1nmAeg98xbL7h65UG2F7VorFwgfcRNQd6+7VQ3JCQ2nCwPuxRtKQ+v0xevaxTBBWvRwVQOTxkP
	NiBDrjtUZMGLOUUBKAPfnxOL2WdZRIo68VrLgaaglY4C7RFnrgzTLX47shNbCBsn1MIxxWlzHP5
	Yl37Eh3Dl3jNiSq7a98hMhFo+phqk2WOmuzjnTgmbTAvRjf+1CUUVDVEA/3pgXD/4IdU1sVt+wy
	5VyAnqVJxeXDTPm9YkULJKq7iIWUCf30KINLp8TJ7GsNaajaowCpKIEifc+LRcw4ZBFmAdzA5wk
	mDvhcM4VVQP4UxfG560GZxXLXC51mfQ7hZM8LyBBijRbu2LtSxI8aySXDsYHtbzR4+qu22zawKc
	f9woOKyvL18IXdtWUS+RfVk4xjvc4855qt472SNrF9vbcucOPly01N2r3Bb7p
X-Received: by 2002:a05:6214:4b09:b0:926:55a2:b9d2 with SMTP id 6a1803df08f44-92655a2bad6mr363169516d6.26.1798576000416;
        Tue, 29 Dec 2026 12:26:40 -0800 (PST)
Received: from cachyos-mpg-x870e ([142.188.21.115])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef15f87sm268036966d6.8.2026.12.29.12.26.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 12:26:39 -0800 (PST)
From: Trijal Saha <trijalsaha2012@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Peter Griffin <peter.griffin@linaro.org>,
	Linus Walleij <linusw@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	=?UTF-8?q?Andr=C3=A9=20Draszik?= <andre.draszik@linaro.org>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Trijal Saha <trijalsaha2012@gmail.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Tomasz Figa <tomasz.figa@gmail.com>,
	Marcus Ramberg <marcus@means.no>,
	Luka Gejak <luka.gejak@linux.dev>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Arjun Talekar <arjun22talekar@gmail.com>
Subject: [PATCH v2 6/6] pinctrl: samsung: Add gs301 and gs401 SoC pinctrl configuration
Date: Tue, 29 Dec 2026 15:26:27 -0500
Message-ID: <20261229202627.735341-7-trijalsaha2012@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229202627.735341-1-trijalsaha2012@gmail.com>
References: <20261229202627.735341-1-trijalsaha2012@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_122641_870322_B0F3823D 
X-CRM114-Status: GOOD (  15.83  )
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add support for the pin-controller found on Google Tensor G3 (GS301), used
in Pixel 8 phones, and on Google Tensor G4 (GS401), used in Pixel 9 phones.
Both have the same banks, with the same register layout as the ones of
gs101.

The wakeup mask registers cover these wakeup interrupts:

EINT_WAKEUP_MASK  0x3A80 EINT[31:0]
EINT_WAKEUP_MASK2 0x3A84 EINT[57:32]

The gpn banks are numbered from EINT 192 and have no mask bits. The third
register of gs101 has no interrupts here and the firmware refuses writes to
it, so use only two. Set syscore_pm, because the firmware resets the banks
in suspend-to-RAM.

Tested-by: Arjun Talekar <arjun22talekar@gmail.com> # Google Pixel 8, Tensor G3 (gs301)
Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
---
 .../pinctrl/samsung/pinctrl-exynos-arm64.c    | 197 ++++++++++++++++++
 drivers/pinctrl/samsung/pinctrl-exynos.c      |  22 ++
 drivers/pinctrl/samsung/pinctrl-samsung.c     |   2 +
 drivers/pinctrl/samsung/pinctrl-samsung.h     |   1 +
 4 files changed, 222 insertions(+)

diff --git a/drivers/pinctrl/samsung/pinctrl-exynos-arm64.c b/drivers/pinctrl/samsung/pinctrl-exynos-arm64.c
index 73d935bd900c..343e9ce7bc80 100644
--- a/drivers/pinctrl/samsung/pinctrl-exynos-arm64.c
+++ b/drivers/pinctrl/samsung/pinctrl-exynos-arm64.c
@@ -2351,6 +2351,203 @@ const struct samsung_pinctrl_of_match_data gs101_of_data __initconst = {
 	.num_ctrl	= ARRAY_SIZE(gs101_pin_ctrl),
 };
 
+/* pin banks of gs301 pin-controller (ALIVE) */
+static const struct samsung_pin_bank_data gs301_pin_alive[] = {
+	GS101_PIN_BANK_EINTW_NUM(4, 0x0, "gpa0", 0x00, 0x00, 0),
+	GS101_PIN_BANK_EINTW_NUM(6, 0x20, "gpa1", 0x04, 0x04, 4),
+	GS101_PIN_BANK_EINTW_NUM(4, 0x40, "gpa2", 0x08, 0x0c, 10),
+	GS101_PIN_BANK_EINTW_NUM(4, 0x60, "gpa3", 0x0c, 0x10, 14),
+	GS101_PIN_BANK_EINTW_NUM(2, 0x80, "gpa4", 0x10, 0x14, 18),
+	GS101_PIN_BANK_EINTW_NUM(6, 0xa0, "gpa6", 0x14, 0x18, 20),
+	GS101_PIN_BANK_EINTW_NUM(8, 0xc0, "gpa7", 0x18, 0x20, 26),
+	GS101_PIN_BANK_EINTW_NUM(4, 0xe0, "gpa8", 0x1c, 0x28, 34),
+	GS101_PIN_BANK_EINTW_NUM(7, 0x100, "gpa9", 0x20, 0x2c, 38),
+	GS101_PIN_BANK_EINTW_NUM(5, 0x120, "gpa10", 0x24, 0x34, 45),
+};
+
+/* pin banks of gs301 pin-controller (CUSTOM_ALIVE) */
+static const struct samsung_pin_bank_data gs301_pin_custom_alive[] = {
+	GS101_PIN_BANK_EINTW_NUM(1, 0x0, "gpn0", 0x00, 0x00, 192),
+	GS101_PIN_BANK_EINTW_NUM(1, 0x20, "gpn1", 0x04, 0x04, 193),
+	GS101_PIN_BANK_EINTW_NUM(1, 0x40, "gpn2", 0x08, 0x08, 194),
+	GS101_PIN_BANK_EINTW_NUM(1, 0x60, "gpn3", 0x0c, 0x0c, 195),
+	GS101_PIN_BANK_EINTW_NUM(1, 0x80, "gpn4", 0x10, 0x10, 196),
+	GS101_PIN_BANK_EINTW_NUM(1, 0xa0, "gpn5", 0x14, 0x14, 197),
+	GS101_PIN_BANK_EINTW_NUM(1, 0xc0, "gpn6", 0x18, 0x18, 198),
+	GS101_PIN_BANK_EINTW_NUM(1, 0xe0, "gpn7", 0x1c, 0x1c, 199),
+	GS101_PIN_BANK_EINTW_NUM(1, 0x100, "gpn8", 0x20, 0x20, 200),
+	GS101_PIN_BANK_EINTW_NUM(1, 0x120, "gpn9", 0x24, 0x24, 201),
+};
+
+/* pin banks of gs301 pin-controller (FAR_ALIVE) */
+static const struct samsung_pin_bank_data gs301_pin_far_alive[] = {
+	GS101_PIN_BANK_EINTW_NUM(8, 0x0, "gpa5", 0x00, 0x00, 50),
+};
+
+/* pin banks of gs301 pin-controller (GSACORE0) */
+static const struct samsung_pin_bank_data gs301_pin_gsacore0[] = {
+	GS101_PIN_BANK_EINTG(2, 0x0, "gps0", 0x00, 0x00),
+};
+
+/* pin banks of gs301 pin-controller (GSACORE1) */
+static const struct samsung_pin_bank_data gs301_pin_gsacore1[] = {
+	GS101_PIN_BANK_EINTG(4, 0x0, "gps1", 0x00, 0x00),
+};
+
+/* pin banks of gs301 pin-controller (GSACORE2) */
+static const struct samsung_pin_bank_data gs301_pin_gsacore2[] = {
+	GS101_PIN_BANK_EINTG(4, 0x0, "gps2", 0x00, 0x00),
+};
+
+/* pin banks of gs301 pin-controller (GSACORE3) */
+static const struct samsung_pin_bank_data gs301_pin_gsacore3[] = {
+	GS101_PIN_BANK_EINTG(3, 0x0, "gps3", 0x00, 0x00),
+};
+
+/* pin banks of gs301 pin-controller (GSACTRL) */
+static const struct samsung_pin_bank_data gs301_pin_gsactrl[] = {
+	GS101_PIN_BANK_EINTW(4, 0x0, "gps4", 0x00, 0x00),
+};
+
+/* pin banks of gs301 pin-controller (PERIC0) */
+static const struct samsung_pin_bank_data gs301_pin_peric0[] = {
+	GS101_PIN_BANK_EINTG(5, 0x0, "gpp0", 0x00, 0x00),
+	GS101_PIN_BANK_EINTG(4, 0x20, "gpp1", 0x04, 0x08),
+	GS101_PIN_BANK_EINTG(4, 0x40, "gpp2", 0x08, 0x0c),
+	GS101_PIN_BANK_EINTG(2, 0x60, "gpp3", 0x0c, 0x10),
+	GS101_PIN_BANK_EINTG(4, 0x80, "gpp4", 0x10, 0x14),
+	GS101_PIN_BANK_EINTG(2, 0xa0, "gpp5", 0x14, 0x18),
+	GS101_PIN_BANK_EINTG(4, 0xc0, "gpp6", 0x18, 0x1c),
+	GS101_PIN_BANK_EINTG(2, 0xe0, "gpp7", 0x1c, 0x20),
+	GS101_PIN_BANK_EINTG(4, 0x100, "gpp8", 0x20, 0x24),
+	GS101_PIN_BANK_EINTG(2, 0x120, "gpp9", 0x24, 0x28),
+	GS101_PIN_BANK_EINTG(4, 0x140, "gpp10", 0x28, 0x2c),
+	GS101_PIN_BANK_EINTG(2, 0x160, "gpp11", 0x2c, 0x30),
+	GS101_PIN_BANK_EINTG(4, 0x180, "gpp12", 0x30, 0x34),
+	GS101_PIN_BANK_EINTG(2, 0x1a0, "gpp13", 0x34, 0x38),
+	GS101_PIN_BANK_EINTG(2, 0x1c0, "gpp14", 0x38, 0x3c),
+	GS101_PIN_BANK_EINTG(2, 0x1e0, "gpp15", 0x3c, 0x40),
+	GS101_PIN_BANK_EINTG(2, 0x200, "gpp17", 0x40, 0x44),
+	GS101_PIN_BANK_EINTG(4, 0x220, "gpp16", 0x44, 0x48),
+};
+
+/* pin banks of gs301 pin-controller (PERIC1) */
+static const struct samsung_pin_bank_data gs301_pin_peric1[] = {
+	GS101_PIN_BANK_EINTG(8, 0x0, "gpp19", 0x00, 0x00),
+	GS101_PIN_BANK_EINTG(4, 0x20, "gpp20", 0x04, 0x08),
+	GS101_PIN_BANK_EINTG(8, 0x40, "gpp21", 0x08, 0x0c),
+	GS101_PIN_BANK_EINTG(4, 0x60, "gpp24", 0x0c, 0x14),
+	GS101_PIN_BANK_EINTG(4, 0x80, "gpp22", 0x10, 0x18),
+	GS101_PIN_BANK_EINTG(4, 0xa0, "gpp23", 0x14, 0x1c),
+};
+
+/* pin banks of gs301 pin-controller (HSI1) */
+static const struct samsung_pin_bank_data gs301_pin_hsi1[] = {
+	GS101_PIN_BANK_EINTG(4, 0x0, "gph0", 0x00, 0x00),
+	GS101_PIN_BANK_EINTG(8, 0x20, "gph1", 0x04, 0x04),
+	GS101_PIN_BANK_EINTG(4, 0x40, "gph2", 0x08, 0x0c),
+};
+
+/* pin banks of gs301 pin-controller (HSI2) */
+static const struct samsung_pin_bank_data gs301_pin_hsi2[] = {
+	GS101_PIN_BANK_EINTG(6, 0x0, "gph3", 0x00, 0x00),
+	GS101_PIN_BANK_EINTG(7, 0x20, "gph4", 0x04, 0x08),
+};
+
+/* pin banks of gs301 pin-controller (HSI2UFS) */
+static const struct samsung_pin_bank_data gs301_pin_hsi2ufs[] = {
+	GS101_PIN_BANK_EINTG(2, 0x0, "gph5", 0x00, 0x00),
+};
+
+static const struct samsung_pin_ctrl gs301_pin_ctrl[] __initconst = {
+	{
+		/* pin banks of gs301 pin-controller (ALIVE) */
+		.pin_banks	= gs301_pin_alive,
+		.nr_banks	= ARRAY_SIZE(gs301_pin_alive),
+		.eint_wkup_init = exynos_eint_wkup_init,
+		.suspend	= gs101_pinctrl_suspend,
+		.resume		= gs101_pinctrl_resume,
+		.retention_data = &no_retention_data,
+	}, {
+		/* pin banks of gs301 pin-controller (CUSTOM_ALIVE) */
+		.pin_banks	= gs301_pin_custom_alive,
+		.nr_banks	= ARRAY_SIZE(gs301_pin_custom_alive),
+		.eint_wkup_init = exynos_eint_wkup_init,
+		.suspend	= gs101_pinctrl_suspend,
+		.resume		= gs101_pinctrl_resume,
+		.retention_data = &no_retention_data,
+	}, {
+		/* pin banks of gs301 pin-controller (FAR_ALIVE) */
+		.pin_banks	= gs301_pin_far_alive,
+		.nr_banks	= ARRAY_SIZE(gs301_pin_far_alive),
+		.eint_wkup_init = exynos_eint_wkup_init,
+		.suspend	= gs101_pinctrl_suspend,
+		.resume		= gs101_pinctrl_resume,
+		.retention_data = &no_retention_data,
+	}, {
+		/* pin banks of gs301 pin-controller (GSACORE0) */
+		.pin_banks	= gs301_pin_gsacore0,
+		.nr_banks	= ARRAY_SIZE(gs301_pin_gsacore0),
+	}, {
+		/* pin banks of gs301 pin-controller (GSACORE1) */
+		.pin_banks	= gs301_pin_gsacore1,
+		.nr_banks	= ARRAY_SIZE(gs301_pin_gsacore1),
+	}, {
+		/* pin banks of gs301 pin-controller (GSACORE2) */
+		.pin_banks	= gs301_pin_gsacore2,
+		.nr_banks	= ARRAY_SIZE(gs301_pin_gsacore2),
+	}, {
+		/* pin banks of gs301 pin-controller (GSACORE3) */
+		.pin_banks	= gs301_pin_gsacore3,
+		.nr_banks	= ARRAY_SIZE(gs301_pin_gsacore3),
+	}, {
+		/* pin banks of gs301 pin-controller (GSACTRL) */
+		.pin_banks	= gs301_pin_gsactrl,
+		.nr_banks	= ARRAY_SIZE(gs301_pin_gsactrl),
+	}, {
+		/* pin banks of gs301 pin-controller (PERIC0) */
+		.pin_banks	= gs301_pin_peric0,
+		.nr_banks	= ARRAY_SIZE(gs301_pin_peric0),
+		.eint_gpio_init = exynos_eint_gpio_init,
+		.suspend	= gs101_pinctrl_suspend,
+		.resume		= gs101_pinctrl_resume,
+	}, {
+		/* pin banks of gs301 pin-controller (PERIC1) */
+		.pin_banks	= gs301_pin_peric1,
+		.nr_banks	= ARRAY_SIZE(gs301_pin_peric1),
+		.eint_gpio_init = exynos_eint_gpio_init,
+		.suspend	= gs101_pinctrl_suspend,
+		.resume		= gs101_pinctrl_resume,
+	}, {
+		/* pin banks of gs301 pin-controller (HSI1) */
+		.pin_banks	= gs301_pin_hsi1,
+		.nr_banks	= ARRAY_SIZE(gs301_pin_hsi1),
+		.eint_gpio_init = exynos_eint_gpio_init,
+		.suspend	= gs101_pinctrl_suspend,
+		.resume		= gs101_pinctrl_resume,
+	}, {
+		/* pin banks of gs301 pin-controller (HSI2) */
+		.pin_banks	= gs301_pin_hsi2,
+		.nr_banks	= ARRAY_SIZE(gs301_pin_hsi2),
+		.eint_gpio_init = exynos_eint_gpio_init,
+		.suspend	= gs101_pinctrl_suspend,
+		.resume		= gs101_pinctrl_resume,
+	}, {
+		/* pin banks of gs301 pin-controller (HSI2UFS) */
+		.pin_banks	= gs301_pin_hsi2ufs,
+		.nr_banks	= ARRAY_SIZE(gs301_pin_hsi2ufs),
+		.eint_gpio_init = exynos_eint_gpio_init,
+		.suspend	= gs101_pinctrl_suspend,
+		.resume		= gs101_pinctrl_resume,
+	},
+};
+
+const struct samsung_pinctrl_of_match_data gs301_of_data __initconst = {
+	.ctrl		= gs301_pin_ctrl,
+	.num_ctrl	= ARRAY_SIZE(gs301_pin_ctrl),
+	.syscore_pm	= true,
+};
+
 /* pin banks of artpec8 pin-controller (FSYS0) */
 static const struct samsung_pin_bank_data artpec8_pin_banks0[] __initconst = {
 	ARTPEC_PIN_BANK_EINTG(5, 0x000, "gpf0", 0x00),
diff --git a/drivers/pinctrl/samsung/pinctrl-exynos.c b/drivers/pinctrl/samsung/pinctrl-exynos.c
index 61ecd2aac25a..91a5b6a473d6 100644
--- a/drivers/pinctrl/samsung/pinctrl-exynos.c
+++ b/drivers/pinctrl/samsung/pinctrl-exynos.c
@@ -619,10 +619,32 @@ static const struct exynos_irq_chip gs101_wkup_irq_chip __initconst = {
 	.set_eint_wakeup_mask = gs101_pinctrl_set_eint_wakeup_mask,
 };
 
+/* The firmware refuses writes to the third mask register, which has no pins */
+static const struct exynos_irq_chip gs301_wkup_irq_chip __initconst = {
+	.chip = {
+		.name = "gs301_wkup_irq_chip",
+		.irq_unmask = exynos_irq_unmask,
+		.irq_mask = exynos_irq_mask,
+		.irq_ack = exynos_irq_ack,
+		.irq_set_type = exynos_irq_set_type,
+		.irq_set_wake = gs101_wkup_irq_set_wake,
+		.irq_request_resources = exynos_irq_request_resources,
+		.irq_release_resources = exynos_irq_release_resources,
+	},
+	.eint_con = EXYNOS7_WKUP_ECON_OFFSET,
+	.eint_mask = EXYNOS7_WKUP_EMASK_OFFSET,
+	.eint_pend = EXYNOS7_WKUP_EPEND_OFFSET,
+	.eint_num_wakeup_reg = 2,
+	.eint_wake_mask_reg = GS101_EINT_WAKEUP_MASK,
+	.set_eint_wakeup_mask = gs101_pinctrl_set_eint_wakeup_mask,
+};
+
 /* list of external wakeup controllers supported */
 static const struct of_device_id exynos_wkup_irq_ids[] = {
 	{ .compatible = "google,gs101-wakeup-eint",
 			.data = &gs101_wkup_irq_chip },
+	{ .compatible = "google,gs301-wakeup-eint",
+			.data = &gs301_wkup_irq_chip },
 	{ .compatible = "samsung,s5pv210-wakeup-eint",
 			.data = &s5pv210_wkup_irq_chip },
 	{ .compatible = "samsung,exynos4210-wakeup-eint",
diff --git a/drivers/pinctrl/samsung/pinctrl-samsung.c b/drivers/pinctrl/samsung/pinctrl-samsung.c
index db90c17ffc02..7f81b875be11 100644
--- a/drivers/pinctrl/samsung/pinctrl-samsung.c
+++ b/drivers/pinctrl/samsung/pinctrl-samsung.c
@@ -1450,6 +1450,8 @@ static const struct of_device_id samsung_pinctrl_dt_match[] = {
 		.data = &artpec9_of_data },
 	{ .compatible = "google,gs101-pinctrl",
 		.data = &gs101_of_data },
+	{ .compatible = "google,gs301-pinctrl",
+		.data = &gs301_of_data },
 	{ .compatible = "samsung,exynos2200-pinctrl",
 		.data = &exynos2200_of_data },
 	{ .compatible = "samsung,exynos5433-pinctrl",
diff --git a/drivers/pinctrl/samsung/pinctrl-samsung.h b/drivers/pinctrl/samsung/pinctrl-samsung.h
index 58a546853c2c..f3eb710754c6 100644
--- a/drivers/pinctrl/samsung/pinctrl-samsung.h
+++ b/drivers/pinctrl/samsung/pinctrl-samsung.h
@@ -413,6 +413,7 @@ extern const struct samsung_pinctrl_of_match_data exynosautov9_of_data;
 extern const struct samsung_pinctrl_of_match_data exynosautov920_of_data;
 extern const struct samsung_pinctrl_of_match_data fsd_of_data;
 extern const struct samsung_pinctrl_of_match_data gs101_of_data;
+extern const struct samsung_pinctrl_of_match_data gs301_of_data;
 extern const struct samsung_pinctrl_of_match_data s3c64xx_of_data;
 extern const struct samsung_pinctrl_of_match_data s5pv210_of_data;
 
-- 
2.98.0


