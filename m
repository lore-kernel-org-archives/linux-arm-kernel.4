Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37F01606A332
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 11:05:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kSbGnMGb;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z5QakoFj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=dgD8D7OOufNqlKIWuVW/MVnUA2n8d5wD7zOj+w3tSQI=; b=kSbGnMGbf8kvDRJocwlfXF0B9H
	ofj2qw7rvoMxnMXbB+hb81tlr7QTO167fH33occ8wP0NfxMns2JmJ6P2tilQUeDSKCqrALgt2y+7h
	kqo6iBcKQRLj/N5kNxhbGJJAJRODfCh05ok29plnIlut4Yp6d8Wo2DrPioWMYz7ofT8uoRdYNW/Zv
	Fr80toyDB8/IpUVn+Zq6RrJVkdfUyZr7biOXrGm8x6Inh2mKnoW8ppENdZ9rN7yJ7U5IJIH4jkIJV
	J/Zu5Y43O4iu8EjuJbIdAZUdnKD8ZEZNcDyVgZ8ju7XO6dOm2eKO9VgBdWKzYz/QV4K95BiQnzA1w
	80D64dDA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xesFx-00000004e6p-2cMd;
	Sat, 19 Dec 2026 11:05:41 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xesFt-00000004e4R-0fHI;
	Sat, 19 Dec 2026 11:05:37 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3000B43DBF;
	Sat, 19 Dec 2026 11:05:36 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797678336;
	b=ZFeaAcE/RnrA58RZ9lpPxXHziGdumTEWQigLkzgHyFQwLcCCW33hXyFioSQAxyugKajG
	 3wUl6n4uvxdkodpgv2b5LXd7FQJuZhn1XoYgZyCupEji7q0PPn7HPy8Wbf678gsThw2WU
	 DxYpzJ+TcEqtolBpJVWIEmmB51/yjDhna+P5mxAoJqxHCyFk2i64oOiIpHXgoFOplFgKw
	 xftzTFYxFWW6HD2I1jkmvFjNnaxhy28hgZLd9dfjwmqxUs7jN7VP2Vk4zbrvhzt7gVo2w
	 HIFH5ekeQrYoOxAjMENQLQLrQQhSRuo9zqSH5z5ueZdQ2gmM5ZkHg2L9twQr87PSTkw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797678336;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=dgD8D7OOufNqlKIWuVW/MVnUA2n8d5wD7zOj+w3tSQI=;
	b=npFfXfjZiqcxKDmPXkGDaqMue/iMl56xQgYcwL4Y601LXMi/FKWkmq7BLhywJrqf8lP7
	 5vSKnZdUwdYHvVneqG1s6h0D0Oj7u643v4jJoQmb4oNFFJYEaQ4ROJ4sBTJSheDuvkauF
	 Qa+jWFoIxbC28Tc7y4NBNNH9t3BcTfgoE2yaB+fuH+/UZrDkc4p1XYWFUz5j3CeN4ydwc
	 430PGkc0oWxO4BPwFLS2zIcwAbNtwZGf8cWQM5ZJuQx7GlJ5CMGc+gKmKwllbEl3ZgZuh
	 rc/ooY6guTqrIfT4FP+xJq/gVKchMcmSH1I/8l0pe/X41AIhKlqc+c36nRPGiJ03oaQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 597AB1F000DB;
	Sat, 19 Dec 2026 11:05:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797678336;
	bh=dgD8D7OOufNqlKIWuVW/MVnUA2n8d5wD7zOj+w3tSQI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Z5QakoFjX+3G0pV/Jv2zcRmq5UIazOx0giYwLjMRadO+q+fFWB6VU49HdJWlgOSGn
	 GnzywcCufMmnPJ644KJhhUCGzyTmz7PiXkrUUyzg0dbbX3KcODlGBjwEtBqs6osppX
	 USi+rrxD2AslBAGnH+p26yq6U1dKPDm2Yhu9HUHvKmYF8FkfIEtzbo71IZvyuTZCBR
	 WOOioYI88RrlfHrxn1Haj7erAscQk7K+oCW2uo/UECilQqrw9gJs/9rnwZ5PEJIa9+
	 WhR2GCZlvNTXvB8ROxNTXzIPHSTCvslaMqpEI5Xn4MP4su8zR1flXMFMdedsHZ11d8
	 7jNmybf1vI2OQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DA3C555840;
	Sat, 19 Dec 2026 11:05:34 +0000 (UTC)
From: Mayank Raut via B4 Relay <devnull+msingh2127.gmail.com@kernel.org>
Date: Sat, 19 Dec 2026 11:05:35 +0000
Subject: [PATCH 2/2] pmdomain: amlogic: meson-secure-pwrc: Add SC2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261219-sc2-pmdomain-v1-2-2f7aaddbde47@gmail.com>
References: <20261219-sc2-pmdomain-v1-0-2f7aaddbde47@gmail.com>
In-Reply-To: <20261219-sc2-pmdomain-v1-0-2f7aaddbde47@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Ulf Hansson <ulfh@kernel.org>
Cc: Kevin Hilman <khilman@baylibre.com>, 
 Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jianxin Pan <jianxin.pan@amlogic.com>, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797678335; l=2483;
 i=msingh2127@gmail.com; s=20261216; h=from:subject:message-id;
 bh=FdhhE8XBt5DYYSz2OFozfr1DuC3rj1WNeq+zZamldJI=;
 b=OD8Fb8ZGLJreNWbJUAeglvF92zBHKU4QYVYBYP111TQTvUSVyUkW6C35JY3rmdiyj3BXl1BBM
 kdB9kCRrWfsBfJne+KFCroG6sRtLw9WrRJiD+x3kRpTTZ2Bs3rWuBzm
X-Developer-Key: i=msingh2127@gmail.com; a=ed25519;
 pk=ovdfAebwOSneWpC4XMCc7d3WfD6+yQ/WxX4HXjHzoWc=
X-Endpoint-Received: by B4 Relay for msingh2127@gmail.com/20261216 with
 auth_id=1898
X-Original-From: Mayank Raut <msingh2127@gmail.com>
Content-Transfer-Encoding: 7bit
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: msingh2127@gmail.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mayank Raut <msingh2127@gmail.com>

Add the power domains of the Amlogic SC2 (S905X4) SoC. The domain list
and the always-on ethernet domain follow the Amlogic vendor kernel.

Signed-off-by: Mayank Raut <msingh2127@gmail.com>
---
 drivers/pmdomain/amlogic/meson-secure-pwrc.c | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/drivers/pmdomain/amlogic/meson-secure-pwrc.c b/drivers/pmdomain/amlogic/meson-secure-pwrc.c
index 53e3fa10328e..54791f728469 100644
--- a/drivers/pmdomain/amlogic/meson-secure-pwrc.c
+++ b/drivers/pmdomain/amlogic/meson-secure-pwrc.c
@@ -13,6 +13,7 @@
 #include <dt-bindings/power/meson-a1-power.h>
 #include <dt-bindings/power/amlogic,c3-pwrc.h>
 #include <dt-bindings/power/meson-s4-power.h>
+#include <dt-bindings/power/amlogic,sc2-pwrc.h>
 #include <dt-bindings/power/amlogic,t7-pwrc.h>
 #include <dt-bindings/power/amlogic,a4-pwrc.h>
 #include <dt-bindings/power/amlogic,a5-pwrc.h>
@@ -264,6 +265,21 @@ static const struct meson_secure_pwrc_domain_desc s4_pwrc_domains[] = {
 	SEC_PD(S4_AUDIO,	0),
 };
 
+static const struct meson_secure_pwrc_domain_desc sc2_pwrc_domains[] = {
+	SEC_PD(SC2_DSP,		0),
+	SEC_PD(SC2_DOS_HCODEC,	0),
+	SEC_PD(SC2_DOS_HEVC,	0),
+	SEC_PD(SC2_DOS_VDEC,	0),
+	SEC_PD(SC2_DOS_WAVE,	0),
+	SEC_PD(SC2_VPU_HDMI,	0),
+	SEC_PD(SC2_USB_COMB,	0),
+	SEC_PD(SC2_PCIE,	0),
+	SEC_PD(SC2_GE2D,	0),
+	/* ETH is for ethernet online wakeup, and should be always on */
+	SEC_PD(SC2_ETH,		GENPD_FLAG_ALWAYS_ON),
+	SEC_PD(SC2_AUDIO,	0),
+};
+
 static const struct meson_secure_pwrc_domain_desc s6_pwrc_domains[] = {
 	SEC_PD(S6_DSPA,		0),
 	SEC_PD(S6_DOS_HEVC,	0),
@@ -524,6 +540,11 @@ static const struct meson_secure_pwrc_domain_data amlogic_secure_c3_pwrc_data =
 	.count = ARRAY_SIZE(c3_pwrc_domains),
 };
 
+static const struct meson_secure_pwrc_domain_data meson_secure_sc2_pwrc_data = {
+	.domains = sc2_pwrc_domains,
+	.count = ARRAY_SIZE(sc2_pwrc_domains),
+};
+
 static const struct meson_secure_pwrc_domain_data meson_secure_s4_pwrc_data = {
 	.domains = s4_pwrc_domains,
 	.count = ARRAY_SIZE(s4_pwrc_domains),
@@ -574,6 +595,10 @@ static const struct of_device_id meson_secure_pwrc_match_table[] = {
 		.compatible = "amlogic,meson-s4-pwrc",
 		.data = &meson_secure_s4_pwrc_data,
 	},
+	{
+		.compatible = "amlogic,meson-sc2-pwrc",
+		.data = &meson_secure_sc2_pwrc_data,
+	},
 	{
 		.compatible = "amlogic,s6-pwrc",
 		.data = &amlogic_secure_s6_pwrc_data,

-- 
2.43.0



