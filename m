Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AE8B606A330
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 08:42:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ch01iQ8C;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ORBGzr0X
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=pnf3FQ3jNhB9+TTfW//r5dY/UMtEkZB5pgFENLjqf1c=; b=Ch01iQ8C6W/ixw
	Kc7+qtnKt/4PJ2fMO36FDb67HcoMLNPReH/HUlPhZxht7CvsuS9P048M+T9bfA+bjYxsEpiA9iIv+
	tDcUsfDCjtW/e0SAVJAVbfqR4DJioS2PaK8Ubve/U43SYC59sHsUfNkzmbSHu9hd7uEu9TevqHk59
	RXNOOJ2hXnRLFRTSZOWC1qqR/z7UgkotH7L6AOiKh0uy9x4scARq3Vxm4sQ3inrm04FmyZPe+bVbO
	fCZxSJ0fhS87VscDCjtuF0zSbCeYB6bSZIRCwxv0O+MTL7YW2saAFXApPIWh9/tIUIAIADQuJ2s/F
	VbSgIlVyQqZzzcVz5eoA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZlLv-00000002Bsq-0zBe;
	Sat, 05 Dec 2026 08:42:43 +0000
Received: from mail-pf1-x430.google.com ([2607:f8b0:4864:20::430])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZlLt-00000002Brf-1UF2
	for linux-arm-kernel@lists.infradead.org;
	Sat, 05 Dec 2026 08:42:42 +0000
Received: by mail-pf1-x430.google.com with SMTP id d2e1a72fcca58-8c6c06b3321so1073354b3a.3
        for <linux-arm-kernel@lists.infradead.org>; Sat, 05 Dec 2026 00:42:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796460160; x=1797064960; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pnf3FQ3jNhB9+TTfW//r5dY/UMtEkZB5pgFENLjqf1c=;
        b=ORBGzr0XUYLf0gfBdynecUwiG/U6XoVLPal3BhlnUfh/XRCImSgXsKtDGdV3rGFxkm
         m1RQzAlqGyRqlZ97vvGxXVdWAu7MzJpJBVEY5OmxeA4LqXNeHViFlx/4qa9P9cQckzi4
         KHsaDW0rmZ6VV3km6sPoQZ6fFQhW1CZfT8FaK5tn2IVhiDG0JV+8Tx/3TsiqzK9a7kC8
         3BCrrMrDZ+eYORd0yy6WkKa09g/TwUbO6BXT2tESvrPklqJAtxktpSauS4wu4vY00uRm
         fTCPKayYf27VcKlsw85nZHCGKdw3wS/jSxgE0Hhe9rx/KGmQ7lmAyRN+OXzIymMWsGWX
         7LvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796460160; x=1797064960;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pnf3FQ3jNhB9+TTfW//r5dY/UMtEkZB5pgFENLjqf1c=;
        b=ZfGQWQSzXJK0M7w+VuzVOlpCM1cCUI7iD2v87WKuXzq1EeVBvMWb4MIpryI4Svi9it
         TPkhdTYdvTmfHWv+T52/dcP4kOyY5LpldODI2rxHhRwEWQdSgYS64NAHu7+O8BHskrvE
         23qoFIda2kh+JpuZ7/Rtma6fUUUjxy1lddCc0gdH7Wos8cqrGBkAll4oTLdw9j1mvmH1
         E212S7DuBpdtytVZvl54FBJkgvMhvluToDXPBZXWTogOiEMGQcioy0QiGpdFgHqXt/vM
         fAq7tMFhaQhaqCpzCeZ/rLVACu5W+DetkedsXdW7vBlSEgru0DK4SUv5qc4VNoqRPwBq
         UlSw==
X-Forwarded-Encrypted: i=1; AL+hErHnkC+WNl1DcoLxKY5Hi/p8i2h4MJB7HRhWoa+p+/q65c2yOv9vHqi76r11nVI02tRodehGgyh3SgzzW1/oVU5v@lists.infradead.org
X-Gm-Message-State: AB4q+uG9CBTOAuXnF5UihoAMExPQvDvm38OutNh2m/ks3IxW7pPdgz5T
	d8LZAudtzotOoWDwvqY/eu2LyNLYaB01ODdCtarGX1fqDds1YFn75xLC
X-Gm-Gg: AZFdTZeRkCQQk860qQfW3fhhOX5NLJe1ht7VCCjEKKNAlSyFkUFOMGiWYlgx5HrQlxk
	ivHTthULpcJW8U0luKSdX0anDJG9/fyo+LlZymrYR0upRl1tP/GViEWvI59X0p3Lkyv8iQon4i6
	rXVhBLsL0BYPyAmPIIUNcCjyX8yorPvgICjJCvbCTxMUjxb6Klp8J02c5HrCjDJIoaD9vW28TQl
	f9EJB2KLuAxN6gGnR9peALY/wIzB4h14Cd8ldlCOiRyrJEoVRJpXEaQwO+BsZmD5QmlA/WIDYK7
	OQYJD7b2yYj56V4vxKTGLOSBZ90zewh8Mb8Z+48HSCGP/YMx5fnhg1JcRCaJNwc1OuE/KXUo82c
	A7KZhwVqx87yDcaTvodliEIoos+2egiWnDRoBnfvkRCMX6BgKZ5rQrHDEeN3v+KVJEZYR359TjW
	U/91BBJRjDxx5QbNRrNEFatXVmIOnhUAyfAp2nVtjCMbATDmdahH6cFhsyQRInAP6Q2kk/FP/XE
	nvT/J88KKbNwgcnnG2oO23CoeBW+XouDZ4M9t489XzxUvI4abW+wZ9NKGS/ghP2bOgwG4j0CgUx
	J3PixGHttapvEsDnm3WQ6Ny2NNE5tN6c6QzHZuWgsQDlpjZsvKlu+XwhMjRLcwxWdRZk/JoKtDD
	saYIvOc/e0WEcwzICCAmLfs2exMg8MhgLZPkC+5bRalc=
X-Received: by 2002:a17:90b:2d8e:b0:3ae:533e:7e40 with SMTP id 98e67ed59e1d1-3b5e0649eaamr4101819a91.23.1796460160341;
        Sat, 05 Dec 2026 00:42:40 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:4635:cacc:386:30e9])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc15f49sm7753670a91.5.2026.12.05.00.42.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 00:42:40 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>
Cc: devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Ho Jie Feng <hjf3108@gmail.com>
Subject: [PATCH 1/5] ARM: dts: bcm47622: Add iproc rng
Date: Sat,  5 Dec 2026 16:42:17 +0800
Message-ID: <20261205084221.1564842-2-hjf3108@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205084221.1564842-1-hjf3108@gmail.com>
References: <20261205084221.1564842-1-hjf3108@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_004241_463621_01BF1036 
X-CRM114-Status: UNSURE (   9.68  )
X-CRM114-Notice: Please train this message.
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

The BCM47622 has a standard iProc RNG200 block matching the
existing brcm,iproc-rng200 binding.

Add it to the BCM47622 DTSI file.

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 arch/arm/boot/dts/broadcom/bcm47622.dtsi | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/arch/arm/boot/dts/broadcom/bcm47622.dtsi b/arch/arm/boot/dts/broadcom/bcm47622.dtsi
index 485863f9c4..f7953effc1 100644
--- a/arch/arm/boot/dts/broadcom/bcm47622.dtsi
+++ b/arch/arm/boot/dts/broadcom/bcm47622.dtsi
@@ -126,6 +126,12 @@ bus@ff800000 {
 		#size-cells = <1>;
 		ranges = <0 0xff800000 0x800000>;
 
+		rng: rng@b80 {
+			compatible = "brcm,iproc-rng200";
+			reg = <0xb80 0x28>;
+			interrupts = <GIC_SPI 81 IRQ_TYPE_LEVEL_HIGH>;
+		};
+
 		hsspi: spi@1000 {
 			#address-cells = <1>;
 			#size-cells = <0>;
-- 
2.53.0


