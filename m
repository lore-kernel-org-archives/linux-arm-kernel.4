Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1C3A606A322
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 13:52:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bHA+KzrI;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=Qqf4TbwJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Subject:Cc:From:To:Date:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=7miNUv1SjkdgwyWHjvccs0MhsiktyU3T1oLyYzCqeVo=; b=bHA+KzrI9W+01+oqbJEAuFh5aX
	3Oo9RW+stwB54phTTH9oLNhDq99fObweIse2dhq6Irc3OufzzMJLd30ip9vi1Z/f/x4MrgrbrEaup
	UxvYF2fHZKrguyyz20yoBdcjKzC5Uk46uJekvF7brm62IDfkMqrj9JVEBhZGfqa2iUJoj8JsP7r5s
	b+sAOajd0YNt0608eY294mXlt3PrtdqrZbz6jtiw212wrs/WbvnOaJ0yDMTpXiJvZnjCts7yIc6EZ
	6Hqa3YZJtD4pxDOSVoXIDDK8fc+h7VWSd8lPn++DJ+mOVGcfTcHa4teFUMimKRZgdunvkYQBWjNkW
	FpW/cUnA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdpQZ-0000000DvLT-3Gar;
	Wed, 16 Dec 2026 13:52:19 +0000
Received: from mail-106101.protonmail.ch ([79.135.106.101])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdpQU-0000000DvKF-2kQC
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 13:52:18 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797429125; x=1797688325;
	bh=7miNUv1SjkdgwyWHjvccs0MhsiktyU3T1oLyYzCqeVo=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=Qqf4TbwJAmPsK6E4vq/V4AHkLEzhEZJVuhjg1bWOJ9iCwzYYxjKcs7AGj/pPmn0RB
	 7NgeKRlVtlNYcAZ5hUDalROe3tmcCP/xYfvhQPlDpxOGwpooV8nG66oFW9eo0jgE33
	 +rWtVzg1y6AMmZ1/26Gcvv7ZEcTkPDiBWhAa5P95AwLg8SaRk1UPiEn7UH9i2+uqKV
	 ffN83WF6pJOV2i5Eb5w4fu5RDzU6kdnfpbnKp7uEnxRieRWQAYLFBlGfrZG2lm5Xjk
	 weJyRA5e7XZ0HyqqnLgamJkgb0ho9+kSHuqKtN505sp4vL/Rcwb0rMOiFTFQVUiuFN
	 MqvpZ0DFp4/AQ==
Date: Wed, 16 Dec 2026 13:51:58 +0000
To: =?utf-8?Q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
From: Minwoo Choi <binast.c@proton.me>
Cc: Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, Pengutronix Kernel Team <kernel@pengutronix.de>, Fabio Estevam <festevam@gmail.com>, "linux-pwm@vger.kernel.org" <linux-pwm@vger.kernel.org>, "imx@lists.linux.dev" <imx@lists.linux.dev>, "linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>, Thierry Reding <thierry.reding@gmail.com>
Subject: [PATCH] pwm: imx27: Disable clocks if PWM registration fails
Message-ID: <N7vSC00efTO42cuCOxhJ8Org8kP55zLJW0d3uupwBeBp_mVIJ5Ag_geHxvUwcqnfEcyah_35h0j4REwR_0JbN_3bkAdInKmNwVN5g2zY98k=@proton.me>
Feedback-ID: 240701770:user:proton
X-Pm-Message-ID: 05e3843191f663515845bb65585c4b9354308ea7
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_055217_222161_FA02C905 
X-CRM114-Status: UNSURE (   8.40  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When firmware left a PWM running, pwm_imx27_probe() keeps its clocks
prepared and enabled. If devm_pwmchip_add() then fails, the probe
returns without balancing those clock references. For a disabled PWM,
the clocks were already released before registration.

Disable and unprepare the clocks on registration failure only when the
PWM enable bit caused the probe to keep them on.

An x86_64 QEMU KUnit test forced registration failure with the enable
bit set. The test clock prepare count remained one before this change
and returned to zero after it.

OpenAI Codex assisted with source analysis, code and commit-message
drafting, and KUnit test preparation. KUnit was run in QEMU.

Fixes: 2cb5cd90f4cd ("pwm: imx27: Ensure clocks being on iff the PWM is on"=
)

Signed-off-by: Minwoo Choi <binast.c@proton.me>
---
 drivers/pwm/pwm-imx27.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/pwm/pwm-imx27.c b/drivers/pwm/pwm-imx27.c
index 7c1ad15008d283d1e7c6d8d58489910833603301..9364f03188ee4f9d5221a3f516f=
7b01f819b1f36 100644
--- a/drivers/pwm/pwm-imx27.c
+++ b/drivers/pwm/pwm-imx27.c
@@ -421,7 +421,11 @@ static int pwm_imx27_probe(struct platform_device *pde=
v)
 =09if (!(pwmcr & MX3_PWMCR_EN))
 =09=09clk_bulk_disable_unprepare(imx->clks_cnt, imx->clks);
=20
-=09return devm_pwmchip_add(&pdev->dev, chip);
+=09ret =3D devm_pwmchip_add(&pdev->dev, chip);
+=09if (ret && (pwmcr & MX3_PWMCR_EN))
+=09=09clk_bulk_disable_unprepare(imx->clks_cnt, imx->clks);
+
+=09return ret;
 }
=20
 static struct platform_driver imx_pwm_driver =3D {

base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
--=20
2.54.0 (Apple Git-157)



