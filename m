Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A1CE606A336
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 17:06:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Xy4MdERN;
	dkim=pass (2048-bit key) header.d=wanadoo.fr header.i=@wanadoo.fr header.a=rsa-sha256 header.s=t20230301 header.b=mcVcJZ/G
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=oeqtgx92B3bGlJTtkEN5ZmSfOf2y0tx/dLb6oOfKtT8=; b=Xy4MdERNOUEqb6vtL60Zz0EcNX
	KewqmeVSh+3XGZ6jER8NFcfstjq8QyBZh5Lj3XMQU+XCRBkMDf59cPzJDRZ918X8uEwbNip5xdqnd
	9OD6OIFYtpjB0xeDcgiY5NK4Q0dCAc+LY8lUOaZZ2mYbKVJZfAemWqjsjIxmfldbGnrUtl5GsPyq+
	w6wqPHFWwqCpBhp8hsDP776QBRTXH/mhUk6mx6C2UEZUM6YB7uvOde7HxW24L5WCbWNTgLIoSarXS
	ljRVuUeCwiBwiBmmfrefm0KOxfvggRZHsF0DY95QcZSpHA7UPz6bTNr+sJcsIFKtHWYtFXWVbKs8J
	CI+wov6A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc44Y-00000001OqF-2MsP;
	Fri, 11 Dec 2026 17:06:18 +0000
Received: from smtp-72.smtpout.orange.fr ([80.12.242.72] helo=smtp.smtpout.orange.fr)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc44V-00000001OoH-0FF4
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 17:06:17 +0000
Received: from device-42.home ([IPv6:2a01:cb10:785:b00:9f13:a1ff:dc18:901b])
	by smtp.orange.fr with ESMTPSA
	id c44QxmnwFxvp9c44QxQ8pm; Fri, 11 Dec 2026 18:06:11 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=wanadoo.fr;
	s=t20230301; t=1797008771;
	bh=oeqtgx92B3bGlJTtkEN5ZmSfOf2y0tx/dLb6oOfKtT8=;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	b=mcVcJZ/GqpvMvVODi111YRco5L2EfrY6J6sY7B9Uazs7zJt372zQ1fbtVTU3t2Y3M
	 W/qp4Bhb6yuRflxVuxeWzH6sf0uAI6Z7cJR18HxkGE5EyP2pky4odrTJBTCmRlQkLN
	 pZx24WSXYsOBeEd+WK0iepen5Vfhm7xwEVRxIyTASBCO42vGB6P74L6oGtBh1Leply
	 liUht7XQo0071rnVuboEjnOnxaLsYrff2LUzRgj0f+DX4nJLIEm/7reGUSFX0d44ys
	 F3lf9rQbxs+8hHdGJRdvmIF5hi0WYAeltyEceYkD7BqvcegXMCKkKPc77i2MfKgRep
	 iXzxKauvjwYPw==
X-ME-Helo: device-42.home
X-ME-Auth: Y2hyaXN0b3BoZS5qYWlsbGV0QHdhbmFkb28uZnI=
X-ME-Date: Fri, 11 Dec 2026 18:06:11 +0100
X-ME-IP: 2a01:cb10:785:b00:9f13:a1ff:dc18:901b
From: Christophe JAILLET <christophe.jaillet@wanadoo.fr>
To: Claudiu Beznea <claudiu.beznea@tuxon.dev>,
	Andrei Simion <andrei.simion@microchip.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Nicolas Ferre <nicolas.ferre@microchip.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: linux-kernel@vger.kernel.org,
	kernel-janitors@vger.kernel.org,
	Christophe JAILLET <christophe.jaillet@wanadoo.fr>,
	linux-sound@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH] ASoC: atmel: Constify struct snd_kcontrol_new
Date: Fri, 11 Dec 2026 18:03:30 +0100
Message-ID: <8ea5bf4f9d7c5866877d820590b311541f37776b.1797008569.git.christophe.jaillet@wanadoo.fr>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_090615_510833_385350AB 
X-CRM114-Status: GOOD (  11.73  )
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

'struct snd_kcontrol_new' is not modified in these drivers.

Constifying these structures moves some data to a read-only section, so
increases overall security, especially when the structure holds some
function pointers.

On a x86_64, with allmodconfig:
Before:
======
   text	   data	    bss	    dec	    hex	filename
  32739	  11424	    192	  44355	   ad43	sound/soc/atmel/mchp-spdifrx.o
  25972	  10416	    128	  36516	   8ea4	sound/soc/atmel/mchp-spdiftx.o

After:
=====
   text	   data	    bss	    dec	    hex	filename
  33507	  10656	    192	  44355	   ad43	sound/soc/atmel/mchp-spdifrx.o
  26260	  10128	    128	  36516	   8ea4	sound/soc/atmel/mchp-spdiftx.o

Signed-off-by: Christophe JAILLET <christophe.jaillet@wanadoo.fr>
---
Compile tested only.
---
 sound/soc/atmel/mchp-spdifrx.c | 2 +-
 sound/soc/atmel/mchp-spdiftx.c | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/sound/soc/atmel/mchp-spdifrx.c b/sound/soc/atmel/mchp-spdifrx.c
index e37470165717..761ae02fdddc 100644
--- a/sound/soc/atmel/mchp-spdifrx.c
+++ b/sound/soc/atmel/mchp-spdifrx.c
@@ -884,7 +884,7 @@ static int mchp_spdifrx_rate_get(struct snd_kcontrol *kcontrol,
 	return ret;
 }
 
-static struct snd_kcontrol_new mchp_spdifrx_ctrls[] = {
+static const struct snd_kcontrol_new mchp_spdifrx_ctrls[] = {
 	/* Channel status controller */
 	{
 		.iface = SNDRV_CTL_ELEM_IFACE_PCM,
diff --git a/sound/soc/atmel/mchp-spdiftx.c b/sound/soc/atmel/mchp-spdiftx.c
index 0406a11caf7d..cce01e9e2c22 100644
--- a/sound/soc/atmel/mchp-spdiftx.c
+++ b/sound/soc/atmel/mchp-spdiftx.c
@@ -664,7 +664,7 @@ static int mchp_spdiftx_subcode_put(struct snd_kcontrol *kcontrol,
 	return changed;
 }
 
-static struct snd_kcontrol_new mchp_spdiftx_ctrls[] = {
+static const struct snd_kcontrol_new mchp_spdiftx_ctrls[] = {
 	/* Channel status controller */
 	{
 		.iface = SNDRV_CTL_ELEM_IFACE_PCM,
-- 
2.56.1


