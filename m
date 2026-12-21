Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66896606A332
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 09:53:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IGdWrTML;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IasceRvX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=AV7TjrIoIkysWIr4nbDop143l7hzqQpjbiABsNHdDzw=; b=IGdWrTMLnzcucuDQq4nyoYmwJ7
	t16Q2xhkO0zJmFWcWnteRqffklAYraOVYLLKBCLYq+B7Rd8QCJrIkBdYjtDoKsffNTEPlg/YoJb7l
	FEOguqxwE+G2P3kyPIJ1bmqmrwuF3LET+9EZHhxcPoZqwz/Lx+IYT/U5mWY78CvtvzOo36Qpr1oAY
	iG8aUs811H/bmGkVJwu6etgLTrOC1btaPc4juYzCNT+bSRGYWQQ3hVpB349/KrW2yw/6xam5aQOlJ
	eEiPZLt5+SoyRvo/9emFTlNMne+ByODjY8G8QmmsFUdiFCEal1PxJWuU4aRBDIoYgCqQNHKtZBIa8
	ksX3kSmw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfa5P-00000007foE-1vat;
	Mon, 21 Dec 2026 09:53:43 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfa5N-00000007fn8-49ed
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 09:53:42 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 319EC614B0;
	Mon, 21 Dec 2026 09:53:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5CDC21F000DA;
	Mon, 21 Dec 2026 09:53:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797846820;
	bh=AV7TjrIoIkysWIr4nbDop143l7hzqQpjbiABsNHdDzw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=IasceRvXtpYk9O8tlZ75cr/27pmaDtlEwirlD6UYam8k/uf+uIAN9tD2AvcLTMysv
	 EUfFjFspTpd9qCk6DDZ71t9zSwhGSwBoc9ZPGqL6yQOwkJdvCfmWPDcYxnN8jzUn/Z
	 l8NxVslxFyILBPA53qIGJfEP2q62zHDT2AgsEv3W8WaGK3ouL0U0kmdhLZbta1mFON
	 dL2eDajZjDbWqYbYzzdxzmq6UXWVkptr3kr6KrEhXEB47m5hE6xSPIbPw6Xc3hOg9p
	 haNFdm6qp/erJ5ybf4To5tDOaGahTgAMdPd6QFjqYxZygdndEREwUfZbotzTxqPKB+
	 Jqp90YYTLd8sw==
Date: Mon, 21 Dec 2026 10:53:38 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>, 
	Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
	"Joerg Roedel (AMD)" <joro@8bytes.org>, Alex Williamson <alex@shazbot.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Ulf Hansson <ulfh@kernel.org>, Luca Weiss <luca.weiss@fairphone.com>, iommu@lists.linux.dev, 
	linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-clk@vger.kernel.org, 
	=?utf-8?Q?Micha=C5=82?= Szczepaniak <m.szczepaniak.000@gmail.com>
Subject: Re: [PATCH v2 01/18] dt-bindings: iommu: qcom,iommu: document the
 MSM8974 IOMMUs
Message-ID: <20261221-fluffy-pretty-bear-dcdd2f@quoll>
References: <20261219-msm8974-iommu-upstream-v2-0-12882002dc07@oss.qualcomm.com>
 <20261219-msm8974-iommu-upstream-v2-1-12882002dc07@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <20261219-msm8974-iommu-upstream-v2-1-12882002dc07@oss.qualcomm.com>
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 19, 2026 at 01:48:48PM +0200, Dmitry Baryshkov wrote:
> MSM8974 has several IOMMU instances, based on ARM SMMU v1 spec.
> Nevertheless, the combination of implementation-specific registers and
> the way TZ and hypervisor protect those instances make them not
> compatible with the normal ARM SMMU programming sequences (nor with the
> MSM8916 and later programming interfaces).
>=20
> Add per-instance compatibles for the display and Venus MSM8974 IOMMU
> instances. The per-instance (rather than per-SoC) compatibles let the
> driver carry the per-instance prefetch tuning tables, which are not
> derivable from the hardware. Document the meaning of reg on these
> instances.
>=20
> The GPU IOMMU is not secured by TZ and is driven by arm-smmu instead.
>=20
> Tested-by: Micha=C5=82 Szczepaniak <m.szczepaniak.000@gmail.com> # Motoro=
la Moto X 2014 (MSM8974PRO-AC)

Please drop the tag here.

> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>  .../devicetree/bindings/iommu/qcom,iommu.yaml       | 21 +++++++++++++++=
++++++
>  1 file changed, 21 insertions(+)

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof


