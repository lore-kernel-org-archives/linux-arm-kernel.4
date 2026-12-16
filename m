Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79BFE606A33C
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 13:58:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Z34jNl0q;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=Ig4L0Ync
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Subject:Cc:From:To:Date:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=73y+bAw5hHk3XhMHuWJ234qljucNZ7eWjhJ85AbMpss=; b=Z34jNl0qHtlNwTXMHC1FEkiaPy
	L4NmLRVA9lObtee4wNozZuzaWaHhhnO1+uKP49kcShUozZwFcvL805unhda3gxesHkSEpr9YNyobO
	u/XL5Qj1A/RihMAAtE/ieYVQKNVKZV10UJ5UfvYY9nfxEbEA4u1kdIGvtRdGlQkaOaBeICUU6qbYT
	fAt6dKdmKGqWuBuoj5iaU3LUcRBC2guQMgwH0wB4X3+YZsmoyzIQO9LiWRBNonz+e3mbJBKPuzTZs
	1Z4pzSSWXJS3EC4vvYtueSfAa2YvySWs7oWM/j0uzLujgH+xn10yk7+ewzqB6fdnvqeRLkYFnExdl
	1+NTFmOA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdpWW-0000000Dwpa-0V4o;
	Wed, 16 Dec 2026 13:58:28 +0000
Received: from mail-4325.protonmail.ch ([185.70.43.25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdpWT-0000000Dwmx-0Khk
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 13:58:26 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797429502; x=1797688702;
	bh=73y+bAw5hHk3XhMHuWJ234qljucNZ7eWjhJ85AbMpss=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=Ig4L0YncpDjybDRxX4WcneiYWdYnA4I4vtj2ZXgvwW8lrguBg6DQlRQ4sJJSR0NXK
	 xjyYKlmQhcIE1BgFxHhz3uEZe3Q/S9H+F0BHJK278ZyNN7l+vDAhCCb+kwfXSlZGwh
	 kwaR+nWO83ULnT4Mz+KRlDD/5aBcXfGr/9B3VVlMefID0Tcx3HLbWEbzgT0uHmwW7J
	 JM5xBMSf+y2eOCSLoL5UHRn3wegaPWGisXBpRMu/AAXYdo90dlifDeIi++CM/LcFHv
	 L7owb7m1a9PHXnT2/83dgN9esrdvqWWbqQjj3q+M6y4QcBy0YlJASIlPD1EU0R4KuS
	 NzGGVZuqBvd4w==
Date: Wed, 16 Dec 2026 13:58:19 +0000
To: Shengjiu Wang <shengjiu.wang@gmail.com>
From: Minwoo Choi <binast.c@proton.me>
Cc: Xiubo Li <Xiubo.Lee@gmail.com>, Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, Fabio Estevam <festevam@gmail.com>, Nicolin Chen <nicoleotsuka@gmail.com>, Pengutronix Kernel Team <kernel@pengutronix.de>, "linux-sound@vger.kernel.org" <linux-sound@vger.kernel.org>, "linuxppc-dev@lists.ozlabs.org" <linuxppc-dev@lists.ozlabs.org>, "imx@lists.linux.dev" <imx@lists.linux.dev>, "linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>
Subject: [PATCH] ASoC: fsl: imx-rpmsg: Release codec OF node after card teardown
Message-ID: <BBvyHAMYgveeNEeXY7pj48ExWZevWszFG9UeTmTUGTdlrjEb7yrBaHBAWVerxhh0bzgY_8vkLRp2Csic5M8i37od6DOYy-1rVImzzMdcLoA=@proton.me>
Feedback-ID: 240701770:user:proton
X-Pm-Message-ID: b02f945fc3343ab3564fa3a794f7acaca3a5c68a
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_055825_402686_6CCFF9C1 
X-CRM114-Status: UNSURE (   9.82  )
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

The RPMsg machine driver retains a referenced codec node after phandle
parsing. A deferred codec lookup and normal card removal both leave that
reference behind.

Register a managed node put before card registration. The node remains
available to the DAI link until the card is torn down. A QEMU KUnit test
checks the deferred lookup path.

OpenAI Codex assisted with source analysis, code and commit-message
drafting, and KUnit test preparation. KUnit was run in QEMU.

Fixes: 39f8405c3e50 ("ASoC: imx-rpmsg: Add machine driver for audio base on=
 rpmsg")

Signed-off-by: Minwoo Choi <binast.c@proton.me>
---
 sound/soc/fsl/imx-rpmsg.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/sound/soc/fsl/imx-rpmsg.c b/sound/soc/fsl/imx-rpmsg.c
index f6a2633bb812d26b705db4a4a233350044fd4f5d..bab0417ed447aaeff06e28d1786=
86b144ae8b7ce 100644
--- a/sound/soc/fsl/imx-rpmsg.c
+++ b/sound/soc/fsl/imx-rpmsg.c
@@ -23,6 +23,11 @@ struct imx_rpmsg {
 =09struct simple_util_jack hp_jack;
 };
=20
+static void imx_rpmsg_put_codec_node(void *data)
+{
+=09of_node_put(data);
+}
+
 static struct dev_pm_ops lpa_pm;
=20
 static const struct snd_soc_dapm_widget imx_rpmsg_dapm_widgets[] =3D {
@@ -210,6 +215,12 @@ static int imx_rpmsg_probe(struct platform_device *pde=
v)
 =09} else {
 =09=09struct clk *clk;
=20
+=09=09/* Keep the node until the card using the codec is unregistered. */
+=09=09ret =3D devm_add_action_or_reset(&pdev->dev,
+=09=09=09=09=09       imx_rpmsg_put_codec_node, args.np);
+=09=09if (ret)
+=09=09=09goto fail;
+
 =09=09ret =3D snd_soc_get_dlc(&args, data->dai.codecs);
 =09=09if (ret) {
 =09=09=09dev_err(&pdev->dev, "Unable to get codec_dai_name\n");

base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
--=20
2.54.0 (Apple Git-157)



