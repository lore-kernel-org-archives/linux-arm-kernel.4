Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ADC9606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 13:51:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=O/cW3wTJ;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=IwkgwPWF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Subject:Cc:From:To:Date:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=OAODCYRp86QGpWVp5tjM59hUTHS/ZDhn1Mjyhx98DkE=; b=O/cW3wTJ/+X1uU+58ZEs6xm5DV
	6RQ03xciDMXCwnziBkSoGGCn/XmumGVN82D9GXrGsYNJnudslSI2eB/MgdGW8MauGEC02aDVUmRbC
	ecaXRKPwcbaqjgH9pr3f0SKpJMfSbyK+g5Vg3p8gxo5XPxAjYluqOIem9k2K4ao+igcI5wKcu6yQT
	8u0LuysE48QSk+7He9PGV9Dp/hf8P8vyDIKqh33FEwq3ZzAekymg6GmP/bzUQr8RFI6Nm5SKAYF8h
	ykKqehebsd8qJXK9V0yyNchm2Vr2g1Esm9YFBu4iArsQmK89iv3l8hzxn1/NAVq5ge70dhSOITLgd
	b4yblJ1Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdpPH-0000000Dv3t-1BtV;
	Wed, 16 Dec 2026 13:50:59 +0000
Received: from mail-4325.protonmail.ch ([185.70.43.25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdpPB-0000000Dv34-2TuV
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 13:50:57 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797429051; x=1797688251;
	bh=OAODCYRp86QGpWVp5tjM59hUTHS/ZDhn1Mjyhx98DkE=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=IwkgwPWFaBqspMT45BrySLrfIns3yN9PS8A9tX9Q1NZpl1lrCZiN9Tow5j4G1NXAo
	 xZaJhVp/xUpcxffHABPBcIYy4P7AuF+jm0tJpq+/xV0V7IsuwUIkdD9GpclSGTF4KC
	 4pWHJmZag50EXWUMRuRP7V2cGVNwywkE9uc86cI84GdWhJNBoL+w6RiT45jy9c2c6T
	 zYkxVxdSA4YP0/KmgFNJHsyCs4Q+T78+7soHkuQ9I9/70Z85L78l2XEoGvdvaeon9i
	 LXb2iToysY04i2FL20kX2HPomUyIPmMixdV7iPC3RL/OnqZMqYUGSP6JCTO5zYlPGH
	 j1JV/PD26WCvA==
Date: Wed, 16 Dec 2026 13:50:46 +0000
To: Viresh Kumar <vireshk@kernel.org>
From: Minwoo Choi <binast.c@proton.me>
Cc: Linus Walleij <linusw@kernel.org>, "linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>, "soc@lists.linux.dev" <soc@lists.linux.dev>, "linux-gpio@vger.kernel.org" <linux-gpio@vger.kernel.org>
Subject: [PATCH] pinctrl: spear: Unprepare PLGPIO clock on IRQ allocation failure
Message-ID: <a4Bb3WfUsCMfqR0P7elZci3TMEvFeeFPUo5xFha2LM4b_MiL3aNqQSl7ukf4wxUQEpS3l6mjNJYTKhcarvasRfLai_jBwTZ3rwyPgnrW55c=@proton.me>
Feedback-ID: 240701770:user:proton
X-Pm-Message-ID: d98849c051b9c0b973a1167b05edabe10d510141
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_055055_818982_CBDB6842 
X-CRM114-Status: UNSURE (   8.32  )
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

plgpio_probe() prepares the controller clock before setting up its GPIO
IRQ parent. If allocating the parent IRQ array fails, the direct
-ENOMEM return bypasses the existing unprepare_clk cleanup label.

Set the error code and use that cleanup path so the clock prepare and
unprepare calls remain balanced.

An x86_64 QEMU KUnit test forced this allocation failure in the real
probe function. The test clock prepare count was one before the change
and zero after it.

OpenAI Codex assisted with source analysis, code and commit-message
drafting, and KUnit test preparation. KUnit was run in QEMU.

Fixes: face7c04b030 ("pinctrl: spear/plgpio: Pass irqchip when adding gpioc=
hip")

Signed-off-by: Minwoo Choi <binast.c@proton.me>
---
 drivers/pinctrl/spear/pinctrl-plgpio.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/pinctrl/spear/pinctrl-plgpio.c b/drivers/pinctrl/spear=
/pinctrl-plgpio.c
index b5fc76e114be2506144d0f70e034dffa8807456d..fa33fecc7a813c5f848fb913fe0=
2bd49d6fa8f51 100644
--- a/drivers/pinctrl/spear/pinctrl-plgpio.c
+++ b/drivers/pinctrl/spear/pinctrl-plgpio.c
@@ -602,8 +602,10 @@ static int plgpio_probe(struct platform_device *pdev)
 =09=09girq->parent_handler =3D plgpio_irq_handler;
 =09=09girq->num_parents =3D 1;
 =09=09girq->parents =3D devm_kzalloc_objs(&pdev->dev, *girq->parents, 1);
-=09=09if (!girq->parents)
-=09=09=09return -ENOMEM;
+=09=09if (!girq->parents) {
+=09=09=09ret =3D -ENOMEM;
+=09=09=09goto unprepare_clk;
+=09=09}
 =09=09girq->parents[0] =3D irq;
 =09=09girq->default_type =3D IRQ_TYPE_NONE;
 =09=09girq->handler =3D handle_simple_irq;

base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
--=20
2.54.0 (Apple Git-157)



