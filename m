Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26F25606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 11:27:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=C2TqD/gZ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z1CRpw17
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=GF951xTPH6rhn/zWaWXb7RdOYW4l9RLkacg4/gDBZIE=; b=C2TqD/gZyHn8TF
	fbGefsyBGwEtmbZ67cs+PG0CM+fl+eRXv777CLI65+i1mvikQB0pgYKhlFKdvsWwgQUimNFhZeNIJ
	Z4Qs8NQC6DA69yXL1XsYjE8VY/ALXIPIsKis0qPsG/4WpP5+FaDYqAUWABIcvcJ8WIPvVxKKiIWTA
	VrftLlpOFs9JsDT2Ro1YGVwr01PG91bAUtQr5IPfO2a9DBistglWMnkRv+mEy1oRS6w7JiF0Rl83B
	mUFcpi0fU19FZj+Ea3HjYhXUQTxYTsENJRjoKyE2fy0IlmnEPcTJOmsiAyqseDW6soP2uZ8RXGk+t
	lb+mm+1GIUdmLVuXd3Hw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd4Cy-00000007LiQ-09te;
	Mon, 14 Dec 2026 11:27:08 +0000
Received: from mail-pf1-x42f.google.com ([2607:f8b0:4864:20::42f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd4Cs-00000007LdC-0Tvq
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 11:27:03 +0000
Received: by mail-pf1-x42f.google.com with SMTP id d2e1a72fcca58-8e8f515955eso1692022b3a.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 03:27:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797247621; x=1797852421; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GF951xTPH6rhn/zWaWXb7RdOYW4l9RLkacg4/gDBZIE=;
        b=z1CRpw17qexUaOjlfaiuwP4DGxwgYzevxSCzATVnSjrpAsNouUUzTAxsLer+T3SWxa
         Rbw3ISESHF9M/9Vfj/1guy6qHYaEnX0Ut7LAcDrzgvE58/PO3rQxe3Mx8yjLgaX38UYE
         0HIUrs/C2rZeCXquSU8rWuBSrPNsqrKL6FScLYEXQ6VvdeT79FxCfUBLF8a8w2LyJU0q
         PznO0BSJbY3fjSV6xhs8IkdtlW+Np9LmQsB2kU6sQ7FMGSp+HI7ernm8mQbc52iZ2cW5
         MJddGpxE0n1AcDaswxltKo3BTnY9PsbPJhxVLtjnkpryWS4pcDQzg399Cx+oO2gb3nTN
         5gtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797247621; x=1797852421;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GF951xTPH6rhn/zWaWXb7RdOYW4l9RLkacg4/gDBZIE=;
        b=FM0jBmd53Zl4lVSQWXDH4RYBQpNunZkuQgvHeJYD9F4vnxTUyfbrNGcHQlZbU2BraK
         Q+BKFRuoeySlZRkjBpuB1Mm5ZUg49y9ccGmo3GlcveQlBrv9+rYYVKBOtTaMj6REpJQK
         PKTimYMN1PG/qt1/5atOwIURKqdeTeBXR/w/YtXMIlNsyclfjm8bQHWvS27J2spkvA1F
         6rr4xFaUT/LhKCOJlKEWgsEuhs31ITHGao5fJ4F65NNxZHrf7IpJZjtdbshODNe42rQu
         F59WKIP9R151ycK66fjcRb/WMlN3uq3e/W4vMHSFBnGdS56wjWsNXrzOm0f0SBw0DesQ
         vPKw==
X-Forwarded-Encrypted: i=1; AL+hErGeIhtCD8231OCuRUO7sxlbC45tpRjF5YbIdkT8v+nP5Fr5qsa38+W/JVmiNYf0P3UxqMDOB9yyZIS2Oc4HPlPf@lists.infradead.org
X-Gm-Message-State: AB4q+uH+SZR/X/ppzLIsdrgrRSWSk91ZMiSaDofwEtg1IagZiy4HyYvM
	x+rRmX1L5+JSPM5yrghXU5pbPn2aiqc3DHcgJ01Q01jhPIXQH1zyLGjH
X-Gm-Gg: AZFdTZcomKR9ir912AHxptnCtehTEqDU4H1SC9lLjFnimnHeo315pgYiVQLo33f3XZd
	M+HoaOwK9JFump1y/e/CDFHdGfW/pD/vh7K28e1lqfNn660aLjWIe7gmCqW+Ss4DP1QjTtwC9rF
	B0ZBJnGVB+IAzT55Ul1wyrvVRs/NDoZy48a74fU9rK2I9EDs6YhGNYFEsa3jc3/ukCdl1eHm67q
	b8VQmwfUpUOECuE6CSIKCZw9d9K+7wFUvlT62DkvZeFCgLii9aboaI0QSIRbfZML+CpqCnUu9C8
	uCKYj3W7WkI2We7wncHv1LRSZC7pJK1MuJMrAePdIoTllNboLzRTsRQ06dGJ4B3r85g1Zgjs68H
	tq1YlHSPK+KmKEoQHlCRebp6we33RmKNN27nQE0AdKlNiqrde3RtPlaEtm1j5sCzckwc024AC0t
	6aDwJGxLhhF2pplUIjVWdkSpUKENgXhkO8zvNwOgfVcD3fZDE46bzwRAghy63jT07+2NbpLT+uT
	XteXC9zF1q7277kyya3tM3jUt7wUADVhdI8p6U56sOqCManef1VPNlk2wiJl4I6xWMzMrI1DNSu
	eFeSnFHtcElObuw6Pyg/AVuy9ttQHY+/Ao4AnMZJOhQ/9SiXiSYXAuCoWbqAKOgFUVgeB5c3sZX
	0T/BpSCTTClmtcIInPjKAO8jKbPGqVXF1Hdasie87Qshd
X-Received: by 2002:a05:6a00:ba02:b0:8e0:bb65:66fc with SMTP id d2e1a72fcca58-8e981d21482mr4458827b3a.4.1797247621051;
        Mon, 14 Dec 2026 03:27:01 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea422ff814sm3356527b3a.8.2026.12.14.03.26.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:27:00 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Nicolas Frattaroli <nicolas.frattaroli@collabora.com>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-rockchip@lists.infradead.org
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH 1/3] ASoC: rockchip: rockchip_sai: Hold a runtime PM reference in IRQ handlers
Date: Mon, 14 Dec 2026 18:26:38 +0700
Message-ID: <20261214112640.532744-2-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214112640.532744-1-phucduc.bui@gmail.com>
References: <20261214112640.532744-1-phucduc.bui@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_032702_184032_A209439B 
X-CRM114-Status: GOOD (  12.46  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: bui duc phuc <phucduc.bui@gmail.com>

The SAI IRQ are shared, so the handlers may run while the device
is runtime suspended, when the regmap is cache-only.

Take a runtime PM reference with pm_runtime_get_if_active() in
handler and return IRQ_NONE if the device is not active. This also
prevents the device from suspending while a handler is running.

Tested-by: bui duc phuc <phucduc.bui@gmail.com>
Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/rockchip/rockchip_sai.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/sound/soc/rockchip/rockchip_sai.c b/sound/soc/rockchip/rockchip_sai.c
index 866b68cc706c..d3f7ecb4ed92 100644
--- a/sound/soc/rockchip/rockchip_sai.c
+++ b/sound/soc/rockchip/rockchip_sai.c
@@ -1353,6 +1353,11 @@ static irqreturn_t rockchip_sai_isr(int irq, void *devid)
 	struct rk_sai_dev *sai = (struct rk_sai_dev *)devid;
 	struct snd_pcm_substream *substream;
 	u32 val;
+	int pm_ret;
+
+	pm_ret = pm_runtime_get_if_active(sai->dev);
+	if (IS_ENABLED(CONFIG_PM) && pm_ret <= 0)
+		return IRQ_NONE;
 
 	regmap_read(sai->regmap, SAI_INTSR, &val);
 	if (val & SAI_INTSR_TXUI_ACT) {
@@ -1397,6 +1402,9 @@ static irqreturn_t rockchip_sai_isr(int irq, void *devid)
 				   SAI_INTCR_FSLOST(0));
 	}
 
+	if (pm_ret > 0)
+		pm_runtime_put(sai->dev);
+
 	return IRQ_HANDLED;
 }
 
-- 
2.43.0


