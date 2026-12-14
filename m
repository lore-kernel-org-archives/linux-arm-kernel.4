Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06E38606D19F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 09:18:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JbkQtVuk;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=e6X6/PKW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Date:Subject:Cc
	:To:From:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=vwtRuLaB3+lZ47EkOsoMS3nrd/6Bf3Wro9H3sXjtzmY=; b=JbkQtVuk4nLkNkh699xnqjz/U0
	B4qJCjI7FH1JsvN5/cZHFKv3GOj5DpqBRLi1ft1dn7eVy3izANxCE18/8aSg+NTv3JIXmH68JPVPs
	uqRVkw0IiYnS4I4gDn8QQNhQXf4fBFwy36rE5npJYkdFaZWy+KTDuUGey7pL9uNu1rUOyI7iHEsF3
	Cj65baou7vEbjkhCix+T7pVZIcnNYQlVY4xqoymMJrDNaOHZgvamkqKcgm6KvnuZ3tqJNn7eShxrE
	hrQZoFArW3EC2iTGLSUTXtI+g/UYR63pExF8qbE1ciD9pcibV0FdGS9DNcQuhybuMySV1vWZIigoL
	kS6OAycw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd2Cn-00000006sda-3JiC;
	Mon, 14 Dec 2026 09:18:49 +0000
Received: from perceval.ideasonboard.com ([213.167.242.64])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd2Ck-00000006scx-1Fs9
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 09:18:48 +0000
Received: from killaraus.ideasonboard.com (p7838222-ipoefx.ipoe.ocn.ne.jp [123.225.39.221])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 65ABFC59;
	Mon, 14 Dec 2026 10:15:52 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1797239753;
	bh=fMn89/XusJfaa2lD4fISVD8lqF4Gb+/2uqbakvynauQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=e6X6/PKWoiuL3iWy5hrtEca5HW3zAC//x1zQ+NY7JczeQuKhTZ/O4ILFqVowEbp+R
	 72/6KgglgzjgJM6mzVR6NDNz1saBpKCGl7vUf+KYdiIf7Ur96epYfSKMcikSOA2zhf
	 kWtrryv8dH8aZNQ+QkNypM0buctuPRGUkaPLH2+4=
Message-ID: <d8fe4bc970be4d819fa6b7c06ed95049@killaraus.ideasonboard.com>
From: laurent.pinchart@ideasonboard.com
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>,
 dri-devel@lists.freedesktop.org,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Michal Simek <michal.simek@amd.com>, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] drm: xlnx: zynqmp_dpsub: fix the audio drvdata lookup
Date: Mon, 14 Dec 2026 18:18:24 +0900
In-Reply-To: <20261214082922.2497339-1-yuanfuxie@stu.pku.edu.cn>
References: <20261214082922.2497339-1-yuanfuxie@stu.pku.edu.cn>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_011846_817815_5803FD4F 
X-CRM114-Status: GOOD (  26.62  )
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

This is an automated reply.

You have sent a patch or bug report that appears to have been generated
by an LLM. The commit message, code and/or problem description show
little to no real understanding of the issue and changes being proposed,
and lacks adequate testing on real hardware.

Such patches or reports require a large amount of work to handle. They
rely on maintainers to propose - and often even implement - a proper
design. The probability that the author will learn from the experience
to improve their future contributions is close to zero.

As a result, to make good use of maintainer time and keep the kernel
development process sustainable, your contribution has been rejected.

If you believe the change you proposed is important, take time to study
the problem, learn, and develop a solution without AI assistance.
Answering this e-mail or generating a new version of a patch by feeding
this reply to an LLM will only result in your e-mails being ignored.

Please note that if your patch attempted to address an important
problem, maintainers or other contributors can submit and merge a
similar or entirely different fix without crediting you.

Your contributions to the Linux kernel will be welcome if you genuinely
desire to invest your time and learn. If you however persist wasting
maintainer and reviewer time, your e-mail address will be added to my
block list.

Thank you,

Laurent's mail bot

On Mon, 14 Dec 2026 16:29:22 +0800, Yuanfu Xie <yuanfuxie@stu.pku.edu.cn> wro=
te:
> snd_soc_register_card() overwrites the DP device's driver data with the
> snd_soc_card while it exposes the ALSA control and PCM devices, so the
> volume read/write callbacks and dp_dai_hw_params()/hw_free(), which
> fetch the zynqmp_dpsub pointer with dev_get_drvdata(), operate on the
> wrong object while the card is being registered.
>=20
> Store the dpsub backpointer in the card's private data and read it back
> from component->card and rtd->card in the callbacks instead.
>=20
> Fixes: 3ec5c1579305 ("drm: xlnx: zynqmp_dpsub: Add DP audio support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
>=20
> Compile-tested (default and W=3D1) with the patch on v7.3
> (c03c1a14507d), with the required ASoC and clock options enabled; no
> new warnings.  The patch applies to v7.4-rc6 (292ac9b693fa) and to the
> master snapshot b3b75d4f18c4.  Runtime testing was not possible: the
> shared test kernel cannot link the module, and reaching
> zynqmp_audio_init() needs a ZynqMP DP device with clocks, resets and
> DMA.  checkpatch --strict is clean.
>=20
>  drivers/gpu/drm/xlnx/zynqmp_dp_audio.c | 21 +++++++++++----------
>  1 file changed, 11 insertions(+), 10 deletions(-)
>=20
> diff --git a/drivers/gpu/drm/xlnx/zynqmp_dp_audio.c b/drivers/gpu/drm/xlnx/=
zynqmp_dp_audio.c
> index 1a46a046103f..afc5c6801bf1 100644
> --- a/drivers/gpu/drm/xlnx/zynqmp_dp_audio.c
> +++ b/drivers/gpu/drm/xlnx/zynqmp_dp_audio.c
> @@ -31,6 +31,7 @@
> =20
>  struct zynqmp_dpsub_audio {
>  	void __iomem *base;
> +	struct zynqmp_dpsub *dpsub;
> =20
>  	struct snd_soc_card card;
> =20
> @@ -102,9 +103,8 @@ static int dp_dai_hw_params(struct snd_pcm_substream *s=
ubstream,
>  			    struct snd_soc_dai *socdai)
>  {
>  	struct snd_soc_pcm_runtime *rtd =3D snd_soc_substream_to_rtd(substream);
> -	struct zynqmp_dpsub *dpsub =3D
> -		snd_soc_dai_get_drvdata(snd_soc_rtd_to_cpu(rtd, 0));
> -	struct zynqmp_dpsub_audio *audio =3D dpsub->audio;
> +	struct zynqmp_dpsub_audio *audio =3D snd_soc_card_get_drvdata(rtd->card);
> +	struct zynqmp_dpsub *dpsub =3D audio->dpsub;
>  	int ret;
>  	u32 sample_rate;
>  	struct snd_aes_iec958 iec =3D { 0 };
> @@ -194,9 +194,8 @@ static int dp_dai_hw_free(struct snd_pcm_substream *sub=
stream,
>  			  struct snd_soc_dai *socdai)
>  {
>  	struct snd_soc_pcm_runtime *rtd =3D snd_soc_substream_to_rtd(substream);
> -	struct zynqmp_dpsub *dpsub =3D
> -		snd_soc_dai_get_drvdata(snd_soc_rtd_to_cpu(rtd, 0));
> -	struct zynqmp_dpsub_audio *audio =3D dpsub->audio;
> +	struct zynqmp_dpsub_audio *audio =3D snd_soc_card_get_drvdata(rtd->card);
> +	struct zynqmp_dpsub *dpsub =3D audio->dpsub;
> =20
>  	guard(mutex)(&audio->enable_lock);
> =20
> @@ -262,8 +261,8 @@ static const struct snd_kcontrol_new zynqmp_dp_snd_cont=
rols[] =3D {
>  static unsigned int zynqmp_dp_dai_read(struct snd_soc_component *component,
>  				       unsigned int reg)
>  {
> -	struct zynqmp_dpsub *dpsub =3D dev_get_drvdata(component->dev);
> -	struct zynqmp_dpsub_audio *audio =3D dpsub->audio;
> +	struct zynqmp_dpsub_audio *audio =3D
> +		snd_soc_card_get_drvdata(component->card);
> =20
>  	return audio->volumes[reg];
>  }
> @@ -271,8 +270,8 @@ static unsigned int zynqmp_dp_dai_read(struct snd_soc_c=
omponent *component,
>  static int zynqmp_dp_dai_write(struct snd_soc_component *component,
>  			       unsigned int reg, unsigned int val)
>  {
> -	struct zynqmp_dpsub *dpsub =3D dev_get_drvdata(component->dev);
> -	struct zynqmp_dpsub_audio *audio =3D dpsub->audio;
> +	struct zynqmp_dpsub_audio *audio =3D
> +		snd_soc_card_get_drvdata(component->card);
> =20
>  	guard(mutex)(&audio->enable_lock);
> =20
> @@ -313,6 +312,7 @@ int zynqmp_audio_init(struct zynqmp_dpsub *dpsub)
>  		return -ENOMEM;
> =20
>  	dpsub->audio =3D audio;
> +	audio->dpsub =3D dpsub;
> =20
>  	mutex_init(&audio->enable_lock);
> =20
> @@ -414,6 +414,7 @@ int zynqmp_audio_init(struct zynqmp_dpsub *dpsub)
>  	 * HACK: devm_snd_soc_register_card() overwrites current drvdata
>  	 * so we need to hack it back.
>  	 */
> +	snd_soc_card_set_drvdata(card, audio);
>  	dev_data =3D dev_get_drvdata(dev);
>  	ret =3D devm_snd_soc_register_card(dev, card);
>  	dev_set_drvdata(dev, dev_data);

