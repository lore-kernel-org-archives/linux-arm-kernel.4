Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 695D3606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 13:56:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BCGFivN9;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=aLL3AYk7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Subject:Cc:From:To:Date:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=HBB23eR67Dy7pLebgIEKQO2i3ibNRnwMJEdVq4uPKmI=; b=BCGFivN9nNM/7KXhmuOGrFKJMb
	NubaSk/5MnpAq4hgijsFu9xl2eK5ztyGTC8XXq1lnlnOg4iGsxy2ccsiaaMW8yinJBEOJ32oAMFgD
	Pis+OohnAmu3SEw2vXN7X8lVMlCtM9yzzqvrJVK4vP6CkYf89vrjKufwRS0mMfTdK+HlPj/Z2LWvR
	laj+zJEVZ016YcCWEqpWARB/V1xaRKvvirS0lyGIKZftCIP9a3QyrDnWsJaxcOq0FfRZErLloGN+a
	vKxuvEpJXZAMfUFsEO/XvVQoMxq+ttQlIZDtyO5B3YWv2wotriYkGSyjcH0Lezw00RSL/3mIdMgbI
	bOTPGu2w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdpU3-0000000Dw7s-0d7w;
	Wed, 16 Dec 2026 13:55:55 +0000
Received: from mail-106104.protonmail.ch ([79.135.106.104])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdpU0-0000000Dw6m-1z4E;
	Wed, 16 Dec 2026 13:55:54 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797429349; x=1797688549;
	bh=HBB23eR67Dy7pLebgIEKQO2i3ibNRnwMJEdVq4uPKmI=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=aLL3AYk7iEO7s+yAbZW1hIH+/fDTm4Bwyc+BzCL1xs2etiyiQegsUAJgmXH0unjyB
	 4i7993y0bATNH0BJ0C6edwQFw6aHDAyfru7I/EP7UgMoPibEvFROsbmpRXbwjiIy8i
	 VKEM6TO2NW6omXUVcj4rjl3Rf8M3Tm4+khWzbLrCRy+EyIWZoAS7y3fRD0KDZzWtVx
	 voJTJwJnxANHVTEygJp2SeoZJaQJi2B/Y99q4baY13PWzY9JeqM4b/rUqS0HUhpgiy
	 w9PboAdfaXU6hE3n+58fDpYKVmpfJSQNzyGKGkK3/mMiS169Ut/AWBRWFDaD251uPF
	 uIupH+86Jj9nA==
Date: Wed, 16 Dec 2026 13:55:45 +0000
To: Liam Girdwood <lgirdwood@gmail.com>
From: Minwoo Choi <binast.c@proton.me>
Cc: Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, Heiko Stuebner <heiko@sntech.de>, "linux-sound@vger.kernel.org" <linux-sound@vger.kernel.org>, "linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>, "linux-rockchip@lists.infradead.org" <linux-rockchip@lists.infradead.org>, Matthias Kaehlcke <mka@chromium.org>, Jeffy Chen <jeffy.chen@rock-chips.com>
Subject: [PATCH] ASoC: rockchip: gru: Release CPU OF node references
Message-ID: <F3lb-E-q3et6ysxWRU9OTCn4kQajFEVabxq1Fbbd-S2CsYRAb3Mk12Mxv9oNz3ar1l4ioJzOdVTIMwpBAKKCwy8s8Olj9bVP30c1wD1mIr8=@proton.me>
Feedback-ID: 240701770:user:proton
X-Pm-Message-ID: 156ba609c5249b2c1625de66df62a2787d6792da
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_055552_879438_D025B7C5 
X-CRM114-Status: UNSURE (   7.81  )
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

rockchip_sound_of_parse_dais() takes references to both rockchip,cpu
nodes. It may store them in DAI links, but neither reference is ever
released, including when no codec link uses a CPU node.

Register device-managed put actions immediately after parsing each
node. The actions run after the managed sound card is unregistered,
so DAI links can retain their nodes throughout the card lifetime.

An x86_64 QEMU KUnit test parsed synthetic CPU nodes and released the
device resources. Each node's put count changed from zero to one.

OpenAI Codex assisted with source analysis, code and commit-message
drafting, and KUnit test preparation. KUnit was run in QEMU.

Fixes: 0d52954ffe80 ("ASoC: rockchip: Parse dai links from dts")

Signed-off-by: Minwoo Choi <binast.c@proton.me>
---
 sound/soc/rockchip/rk3399_gru_sound.c | 19 ++++++++++++++++++-
 1 file changed, 18 insertions(+), 1 deletion(-)

diff --git a/sound/soc/rockchip/rk3399_gru_sound.c b/sound/soc/rockchip/rk3=
399_gru_sound.c
index 0ace657c41c0543551f961559b866e6fb290853d..a3c8632d17faa15be9bd305b107=
052376e0517b2 100644
--- a/sound/soc/rockchip/rk3399_gru_sound.c
+++ b/sound/soc/rockchip/rk3399_gru_sound.c
@@ -505,6 +505,11 @@ static int rockchip_sound_codec_node_match(struct devi=
ce_node *np_codec)
 =09return -1;
 }
=20
+static void rockchip_sound_put_node(void *data)
+{
+=09of_node_put(data);
+}
+
 static int rockchip_sound_of_parse_dais(struct device *dev,
 =09=09=09=09=09struct snd_soc_card *card)
 {
@@ -512,7 +517,7 @@ static int rockchip_sound_of_parse_dais(struct device *=
dev,
 =09struct device_node *np_codec;
 =09struct snd_soc_dai_link *dai;
 =09struct snd_soc_dapm_route *routes;
-=09int i, index;
+=09int i, index, ret;
 =09int num_routes;
=20
 =09card->dai_link =3D devm_kzalloc_objs(dev, *card->dai_link,
@@ -529,7 +534,19 @@ static int rockchip_sound_of_parse_dais(struct device =
*dev,
 =09card->dapm_routes =3D routes;
=20
 =09np_cpu0 =3D of_parse_phandle(dev->of_node, "rockchip,cpu", 0);
+=09if (np_cpu0) {
+=09=09ret =3D devm_add_action_or_reset(dev, rockchip_sound_put_node,
+=09=09=09=09=09       np_cpu0);
+=09=09if (ret)
+=09=09=09return ret;
+=09}
 =09np_cpu1 =3D of_parse_phandle(dev->of_node, "rockchip,cpu", 1);
+=09if (np_cpu1) {
+=09=09ret =3D devm_add_action_or_reset(dev, rockchip_sound_put_node,
+=09=09=09=09=09       np_cpu1);
+=09=09if (ret)
+=09=09=09return ret;
+=09}
=20
 =09card->num_dapm_routes =3D 0;
 =09card->num_links =3D 0;

base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
--=20
2.54.0 (Apple Git-157)



