Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37325606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 13:38:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kROcCddw;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JOKj/RSM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=bDspQhWrhtogIXT/7vXO50IKZQDM3VOgLUaP7Egnf0U=; b=kROcCddwanT6k/
	3e5NW6Bo78C/GZ4zgRKGXW6+YNxkBLg2HAid+qKCpgPzY5ov47Kv9pliDWeR5mnMqeLv8A/soavGx
	+CMIFNuDvKmfRBOw+w3bVr5reWutrp74PiaepHuMQrlMXoJvg2gzSnW3d/YDLu+nkhWPct+9PXple
	sJJnPP0/tlbK30YM9Ns5ZMnoLjmCDUnRlpIbDQdDRTbGn1tslKqf9LooFHf3D9utiQVIrlO7whfqz
	Kt3yQsbE6uks/oNPOBzf+Ww7gaCu8N0a9AYt7nAr7p39b8Me7/SbG9wh5sv6IikwlcdY/sRiVPMyl
	xIC5t9KfWrfa5JCPOJcw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeAwr-0000000Gla1-3LTl;
	Thu, 17 Dec 2026 12:51:05 +0000
Received: from mail-wr1-x42a.google.com ([2a00:1450:4864:20::42a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeAwm-0000000GlWU-2ITj
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 12:51:01 +0000
Received: by mail-wr1-x42a.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso740608f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 04:51:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797511859; x=1798116659; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bDspQhWrhtogIXT/7vXO50IKZQDM3VOgLUaP7Egnf0U=;
        b=JOKj/RSMYk09jHmiMXOlfKu9inXfrxUvpjqiuMlf5gYEe6jvDHLAK0J4hwPltXQ2wj
         JNJiyMP2fQqzoWYTMQ7G7lbBore/PiVYjsk3UL+qJNJlBsuyqYDtLMhDATS9FtfBJdX3
         yzUpPGHlNyQ27BHQQoEYdq18oyJo4rW1jM11Oee9uMWomPDx8Nq9bLeYzt+2EJ5jNbRj
         mYZ7JCyR4Qppubu4z8GUUpEh6Jk6e8hZXGPFZRC0uRzC74CGISdrfKiobrvzbnRYllzE
         JWjA9ruWLGjodlq+uAantN/5bep2S1ylgafL6MU1Jhg6jlpyMzJVrSIPX9kk/oZe4Naw
         zmLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797511859; x=1798116659;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bDspQhWrhtogIXT/7vXO50IKZQDM3VOgLUaP7Egnf0U=;
        b=HlID78f3NDuudTGBHd4uCWnu6s/Jy3u0K7FzluM6D1HYEL601LKOOzFY28O3yvj84r
         56gBcvN/owZcFIE8lu3JoPcamhe0q0B87kccTS9pqlGlFIzdakzdrLrvmFxtmbMjwzan
         Zka0W8w2kzgK1Yl2MDlQZ/yxRLI8ls0YEsyr9SiOEkCD8KqBL2e+ud9w+XlGGNGtxRQJ
         dvssUDNXOABTedWqNNrp24zqy6zzXOrMgMkmdXA3RbpWXoJe6qXQ0qes5PZord1Ge3Fj
         LiqdYFpl7JO27yr9NshXCQmXlJH/52cZKOnYeP37qBm4sUebIedqY1ACNN/1qT/NkEMA
         eB/w==
X-Forwarded-Encrypted: i=1; AL+hErFsEByRytXmKf2/ABz/VsOVF/Fum0EvBsDBrbNdCMCXVHIoR0EC9i+D10zd+blExM2gFoVGwOc1E3mzKAanBi0X@lists.infradead.org
X-Gm-Message-State: AB4q+uGW/EIZ0oK4MjI9cYyDjEQFhpR9otz969D983kDw96u8vPAC2Mb
	RAmxcWBW7UEDp72ZlvMXvK5yGFHNmTjJCiqv9aiPu934J4JKk2Pxcydz
X-Gm-Gg: AZFdTZcyZu21wdOv4XLehBIcim/dgoG5iBMHjB/ntUXDsSIR0ZhcPYkfEB3gtH9FBm1
	zSDA4rO5rDpGhFP6teu2wFZzTLNyEm0QufluxGUNeGojIiZxbdwjSMkUIk4taWiXMAMVtDQXMOG
	dA/6/PDHr3b0ZxkjE7SatrEGWdUC0eZ6m9sB2+hQAqHDKWztE/+panX8cOKtOTmyinIJRCJXEva
	bq9HsPAGo9PdgWILAv4SMIan0x8jxNN4P9pIi8RRWPnVmKOOm72wXqqORtdoMPcBYXZ/YNKkwqd
	cJHQfzGoXDbfNYPjku0ZPY1f3RCOMZBfYR6YYXbeh3J1HIEZGePJ8yHQAYPsnpmRSZ8XeXlTSfc
	5CwgZ5IqmJ1VwNuRSp+/qpWEShTki3Z3H2IZldFdor7Boa0akJj7PWDA2m5DYifc5G4jPccDpby
	71mN907qKoYBozSfLeI27/f0HrLEV3CCeGAnHFrvbx4who3o0bfRXt5a3JbKA0ZkE5Ql19qNMlO
	Pqh7VdPiMUUgMCohdtSQBev7jEtpo6rLqVhmyclJkt9bP/rwTE9aOsPZKtiZy7AA5DjkDmk/Rlf
	YOHawMxkuy8DJ425A/iurN+/U1hP3n514mYpcnrVs+YsQQg8tIsLDPpk/rx/ojehYvJMg6R3xHo
	jTq3QBnAAZI8PS7NXS3KoNERu+1k4CbSjSYDFVEyZ7+bCEkcviRA+N4JVIxuoyfu9JzUzprl2gE
	nncePQ6kVDjlo=
X-Received: by 2002:a5d:5e8f:0:b0:4d0:3569:6982 with SMTP id ffacd0b85a97d-4eb84e00294mr6915678f8f.21.1797511858738;
        Thu, 17 Dec 2026 04:50:58 -0800 (PST)
Received: from bojack.localdomain ([187.13.215.236])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm12870195f8f.40.2026.12.17.04.50.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:50:58 -0800 (PST)
From: Stefano Radaelli <stefano.radaelli21@gmail.com>
X-Google-Original-From: Stefano Radaelli <stefano.r@variscite.com>
To: Frank Li <Frank.Li@nxp.com>,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Cc: pierluigi.p@variscite.com,
	Stefano Radaelli <stefano.r@variscite.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Daniel Baluta <daniel.baluta@nxp.com>,
	Joseph Guo <qijian.guo@nxp.com>,
	Francesco Dolcini <francesco.dolcini@toradex.com>,
	Ernest Van Hoecke <ernest.vanhoecke@toradex.com>,
	Benjamin Hahn <B.Hahn@phytec.de>,
	Mehmet Fide <mehmet.fide@screeningeagle.com>,
	Markus Niebel <Markus.Niebel@ew.tq-group.com>,
	Leonardo Costa <leonardo.costa@toradex.com>,
	Antoine Gouby <antoine.gouby@toradex.com>,
	Hugo Villeneuve <hvilleneuve@dimonoff.com>,
	Marek Vasut <marex@nabladev.com>,
	Qiu Guochang <guochang.qiu@cn.bosch.com>,
	Shawn Guo <shawnguo@kernel.org>,
	Antonin Godard <antonin.godard@bootlin.com>
Subject: [PATCH v7 04/19] ARM: dts: imx6ull: Fix SNVS pin muxing on VAR-SOM-6UL
Date: Thu, 17 Dec 2026 13:50:00 +0100
Message-ID: <36c75e3a2f7755b8a16fc434dce798695bde0c75.1797508448.git.stefano.r@variscite.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797508448.git.stefano.r@variscite.com>
References: <cover.1797508448.git.stefano.r@variscite.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_045100_639259_A76B370F 
X-CRM114-Status: GOOD (  12.66  )
X-Spam-Score: -0.8 (/)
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
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Stefano Radaelli <stefano.r@variscite.com>

The TAMPER pad offsets on i.MX6ULL are relative to the SNVS IOMUX
controller. Using them under the main IOMUX controller writes to
unrelated registers and leaves the TAMPER pads unconfigured.

Move the Broadcom Wi-Fi and Bluetooth control pins and the ENET1
PHY reset pin to the SNVS controller.

Fixes: 235c070343eb ("ARM: dts: imx6ul-var-som: add proper Wifi and Bluetooth support")
Fixes: 38296261b071 ("ARM: dts: imx6ul-var-som: add support for EC configuration option (ENET1)")
Signed-off-by: Stefano Radaelli <stefano.r@variscite.com>
---
v6->v7:
 - Split the SNVS pin muxing fix out of the i.MX6ULL module changes.

v4->v5:
 - Use iomuxc_snvs for the i.MX6ULL TAMPER pads.

 arch/arm/boot/dts/nxp/imx/imx6ull-var-som.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm/boot/dts/nxp/imx/imx6ull-var-som.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ull-var-som.dtsi
index f120b1dca75c..7049ac0283bd 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ull-var-som.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6ull-var-som.dtsi
@@ -14,7 +14,7 @@ / {
 	compatible = "variscite,var-som-imx6ull", "fsl,imx6ull";
 };
 
-&iomuxc {
+&iomuxc_snvs {
 	pinctrl_brcm_bt: brcm-bt-grp {
 		fsl,pins = <
 			MX6ULL_PAD_SNVS_TAMPER4__GPIO5_IO04	0x1b0b0	/* BT_REG_ON (BT_EN) */
-- 
2.47.3


