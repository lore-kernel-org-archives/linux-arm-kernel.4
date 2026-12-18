Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AA26606A6A8
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 06:57:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bJhKbTz5;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DBQvClCR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Pz/5mNNt1sjabV+5gcsefC/+OTN8JGyDrZwpt498N7w=; b=bJhKbTz5cEtgTcs56ccX0tITmW
	Pj8ziKAZnVorQa4LHkMnSANdYX86W+VMmPFFaqkL1NuuLr3cnvPmf6CUZzKS9Le4FC4uS+K3LZ0m7
	WiJp9lUs7ZnXylhsYs2+NPrNMbrNG/MUT+rr73x7Cn3oWv6szSu/T5hGQKzc8Ta9dlMWlnAmbbspC
	wbm2YFR/LRrYeDnZOlVUaQY03r3DobV6yUhyJvwhXpJcvue47YTxAz5Z5m+lAsV1Tr1Ktdysmktap
	rKyUy8EH0S+FzRcu/GcPccpjjiZoT8zwvHf/Pg4S1RHfCbN6omUQFSzpeeeOnkWRorbzD66pTC8rz
	MrDqewyA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRuP-00000001Ou2-1TSJ;
	Fri, 18 Dec 2026 06:57:41 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRrg-00000001OSM-00lg;
	Fri, 18 Dec 2026 06:54:55 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 03F1645471;
	Fri, 18 Dec 2026 06:54:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2AD8A1F000DA;
	Fri, 18 Dec 2026 06:54:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797576890;
	bh=Pz/5mNNt1sjabV+5gcsefC/+OTN8JGyDrZwpt498N7w=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=DBQvClCRhWsP54jKW4rfWRhms5W+9wy0ULHweCmpxyKjuO310UduTF8mixY1e8Sq2
	 PjDy79jhxRnwP8b8dBsvAVienTZiqSCY8B6bAKSRVmdXWtQ4CUVMlroTl2Mo5YYmJn
	 L8bBJmlzQtHXjoQipRBdfUcMMbKzRyDTZo2vC9uv9YJJpUNZt3tUVDLzNOtRj7neHP
	 OjCq77FUEoIHSZXpW2q6KZs3gXyVbSLqovaB772ncPA0GCHwIXAhbXyFnxCuuxMh4u
	 2MAgs6Jnv71ksYqQJ8lEw81sSi3zv7yHaKz3QmrxvgZn4w4e6kkhRtGfDW+m2ClYNg
	 M+LYnG4p9bULA==
Date: Fri, 18 Dec 2026 07:54:47 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Cc: Mark Brown <broonie@kernel.org>, devicetree@vger.kernel.org, 
	Shane Chien <shane.chien@mediatek.com>, Philipp Zabel <p.zabel@pengutronix.de>, 
	Chen-Yu Tsai <wenst@chromium.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Stephan Gerhold <stephan@gerhold.net>, linux-kernel@vger.kernel.org, David Heidelberg <david@ixit.cz>, 
	bui duc phuc <phucduc.bui@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, linux-mediatek@lists.infradead.org, 
	Rob Herring <robh@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, Takashi Iwai <tiwai@suse.com>, phone-devel@vger.kernel.org, 
	Jiaxin Yu <jiaxin.yu@mediatek.com>, linux-sound@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, Conor Dooley <conor+dt@kernel.org>, 
	Jaroslav Kysela <perex@perex.cz>
Subject: Re: [PATCH v3 05/16] ASoC: dt-bindings: Add MediaTek MT6983 AFE
Message-ID: <20261218-terrific-effective-reindeer-e076ad@quoll>
References: <20261217-aries-audio-v3-0-d756b6ec56c3@yahoo.com>
 <20261217-aries-audio-v3-5-d756b6ec56c3@yahoo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261217-aries-audio-v3-5-d756b6ec56c3@yahoo.com>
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Thu, 17 Dec 2026 02:30:14 +0530, Venkat Yadlapati wrote:
> The AFE of the MT6983 (Dimensity 9000) is close to the MT8192 one, but
> it has no audiosys reset, its bus DCM isn't controlled in infracfg, it
> has no infracfg audio clocks, and it has an audio SRAM for its capture
> buffers.
> 
> Its clock list is the MT8192 one without the two infracfg clocks in the
> middle of it (aud_infra_clk and aud_infra_26m_clk), so describe it in
> its own schema rather than as a variant of the MT8192 one. The clock
> names are kept from MT8192, as the AFE driver is shared with it. The
> audio SRAM is referenced with the generic sram property.
> 
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> ---
>  .../bindings/sound/mediatek,mt6983-audio.yaml      | 288 +++++++++++++++++++++
>  1 file changed, 288 insertions(+)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof





