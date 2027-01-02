Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFCF7606A688
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  2 Jan 2027 08:51:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rJea9HyI;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZL2clsHs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=zzW0pdkXqwIhoYTVkMdhMibPcmdUxvXvWexqczWfEwE=; b=rJea9HyID18bdR0M1BT7aION4o
	3hYzdpLAnRMPINyYB9FIBZt1FJ3D497RDzINONJrqP+kxqRrDkrWuRxyp357IDQGFqZnKTTfRIJg5
	K4X0bUmMtH8EnhPsYTH55wOb5Rgvl3jnslzqNtwoGGePv9zet2AnKUU7alCNIyQu+ggoBQAZLYhKS
	BJkLXjAX/rLGfhX0OdHkPtIG0Iz1bWqZh+PK9Ry2EJb5q6ncFiodGQuudoVFn3V+43oslzeOaz3Zo
	fH3rwKY5w10WlLVC8q71Zg0pwG/fhP3y1RbFMlGkQMd3gjiFfD9Ay48gk1CUEkRp8hz8O/kkuoPb/
	edS93MCw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjupu-00000002GQP-1iRd;
	Sat, 02 Jan 2027 08:51:38 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjupt-00000002GQD-2AMV
	for linux-arm-kernel@lists.infradead.org;
	Sat, 02 Jan 2027 08:51:37 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C23B744344;
	Sat,  2 Jan 2027 08:51:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 740EA1F000D0;
	Sat,  2 Jan 2027 08:51:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798879896;
	bh=zzW0pdkXqwIhoYTVkMdhMibPcmdUxvXvWexqczWfEwE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZL2clsHssDXeM7OMmKINZaTzjAlXu/68XfCIiqIgzEWQ+SQfcC3uIqlIKYa4r0kRi
	 2YgNpEfifNqXJs907pxGcGJ4sIUjgK1X8sZ+e4xwhYiHN6U5sFiRfl72Qmen/gwKDI
	 BlSbd9166dI6AedabtQ1abiCmeVx2m2wpbMAxQXlun95wEbjtU8FJ37u5JpXh2+AXo
	 HAdIrSfXHti4WZUUYgBWbivE7zBpUeeMuLd2cIjQA9HF+2wS5w9W1f6wcBIJinCWlT
	 DgHUnJVuhYATMBZKW9XUmIX4oNBczjKBu0XPDgFZ4ZjD6juIbsJMzvM+fbiV7CytpG
	 hpZanMFoHgGsg==
Date: Sat, 2 Jan 2027 09:51:32 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: =?utf-8?B?QW5kcsOp?= Draszik <andre.draszik@linaro.org>
Cc: Conor Dooley <conor+dt@kernel.org>, 
	Alim Akhtar <alim.akhtar@samsung.com>, Alexey Klimov <alexey.klimov@linaro.org>, 
	Tudor Ambarus <tudor.ambarus@linaro.org>, linux-arm-kernel@lists.infradead.org, 
	linux-samsung-soc@vger.kernel.org, Ulf Hansson <ulfh@kernel.org>, Rob Herring <robh@kernel.org>, 
	Peter Griffin <peter.griffin@linaro.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	devicetree@vger.kernel.org
Subject: Re: [PATCH v10 2/3] dt-bindings: soc: samsung: exynos-pmu: split out
 google,gs101-pmu
Message-ID: <20270102-therapeutic-quaint-macaw-3bbe9a@quoll>
References: <20261228-b4-gs101-pmu-bindings-v10-0-7147996543f4@linaro.org>
 <20261228-b4-gs101-pmu-bindings-v10-2-7147996543f4@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <20261228-b4-gs101-pmu-bindings-v10-2-7147996543f4@linaro.org>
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Mon, 28 Dec 2026 16:46:27 +0000, Andr=C3=A9 Draszik wrote:
> The google,gs101-pmu binding is going to acquire additional (pattern)
> properties that do not apply to other PMUs supported by exynos-pmu.yaml.
>=20
> Split google,gs101-pmu, along with its google,pmu-intr-gen-syscon and
> reboot-mode restrictions, into a separate binding file.
>=20
> Omit the following exynos-pmu.yaml properties that do not apply to
> GS101:
> - clocks, clock-names, and #clock-cells: specific to the legacy
>   Exynos3/4/5 PMU CLKOUT provider and not used on GS101.
> - interrupt-controller and #interrupt-cells: only used by older
>   Exynos3/4/5 PMUs acting as a wakeup interrupt controller. On GS101,
>   PMU interrupt generation uses the separate google,gs101-pmu-intr-gen
>   syscon, and wakeup interrupts are handled by the ALIVE pinctrl nodes.
> - dp-phy and mipi-phy: already disallowed for google,gs101-pmu in
>   exynos-pmu.yaml (specific to older Exynos3/4/5/7870 SoCs).
>=20
> Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
> Reviewed-by: Peter Griffin <peter.griffin@linaro.org>
> Signed-off-by: Andr=C3=A9 Draszik <andre.draszik@linaro.org>
> [...]

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof





