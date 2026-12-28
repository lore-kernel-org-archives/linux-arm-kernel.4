Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 898F5606A69E
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 05:37:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jbOFyrkr;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ag8GBvVd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=FcaG/+Dyae+owsolfI6jcp8/hgKLca0mTv91iE0hTTQ=; b=jbOFyrkriIAQ4cq9JwbPbTsCDR
	79KiXbRjLphlyHhAQAkm4pz9ieUVhz2Ftnt1Qzy3ks77gmWutbobAejg+n5pq31wPh7gF/mDxgCBV
	yj2UZuXM7FqccQJS4B8bhD6fEynosIkLPR2hfZ8Bv73Gi+LWF8F286rdYliftfzyMUqtJUyWd436E
	6Bm52Oxvqfr5KoAUklgZWaBBQe7kZUa+s+DMhUl/Orz2E82CCxXqAxwUk0TEjVRhOD0ZPhvmdX3n7
	EhZJiHLmSPUQsMJtpy1xrIYPHXZcANryFw04mIL3Q844uHDaMwfxVtBoZOiu2fCFcIzT+MwmGSbhm
	Sv4plyhQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi3QP-00000001dVx-3eb6;
	Mon, 28 Dec 2026 05:37:37 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi3QN-00000001dVU-3XjE
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 05:37:36 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5D04D42DB5;
	Mon, 28 Dec 2026 05:37:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 172D61F008B4;
	Mon, 28 Dec 2026 05:37:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798436255;
	bh=FcaG/+Dyae+owsolfI6jcp8/hgKLca0mTv91iE0hTTQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ag8GBvVdAUJzUTHvZt9EvDX3Q1vv2jbkOoH3d49SFzPpOiVd02Xx4Xk4lh+HlMRWt
	 uVHCCkBkghW1ustFyaItBkk+EG3nwECt3YQvwqVu+6uLX8XB8l/6bx0hK+hjAfAJ0d
	 jccWCyIBLtsg6b5I2+4x+OV4Mb/wm4YjLNdMSyibJ4b4+uar6TJYzOwEObMYvE0rAF
	 VSM+CIapKDojthPm4d0JhajPYkRMpBXIukpbcHXUHkBODGTjo/SPjlTH26S6oVc1X0
	 c3RHL1EbSbam7TgT/ohFfLWulkEMC7w4AqwxLlSmPJe3NGe73nLkwvy+1W/ds0ZwGo
	 mH8NQIIlhpcVw==
Date: Mon, 28 Dec 2026 06:37:30 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: =?utf-8?B?QW5kcsOp?= Draszik <andre.draszik@linaro.org>
Cc: linux-samsung-soc@vger.kernel.org, 
	Alexey Klimov <alexey.klimov@linaro.org>, Peter Griffin <peter.griffin@linaro.org>, 
	Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Ulf Hansson <ulfh@kernel.org>, linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Alim Akhtar <alim.akhtar@samsung.com>, 
	linux-kernel@vger.kernel.org, Tudor Ambarus <tudor.ambarus@linaro.org>
Subject: Re: [PATCH v9 3/3] dt-bindings: soc: google: gs101-pmu: allow power
 domains as children
Message-ID: <20261228-chamois-of-majestic-reputation-be2f25@quoll>
References: <20261226-b4-gs101-pmu-bindings-v9-0-838d7d490cd5@linaro.org>
 <20261226-b4-gs101-pmu-bindings-v9-3-838d7d490cd5@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <20261226-b4-gs101-pmu-bindings-v9-3-838d7d490cd5@linaro.org>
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Sat, 26 Dec 2026 08:25:12 +0000, Andr=C3=A9 Draszik wrote:
> Power domains on Google GS101 are implemented in the PMU and should be
> modelled as child nodes of the PMU.
>=20
> Allow power-domain@ child nodes (requiring compatible) and the
> corresponding ranges, #address-cells, and #size-cells properties.
> Conditionally require ranges, #address-cells, and #size-cells when any
> power-domain@ child node is present, and link them via dependentRequired
> so partial bus properties without children are also caught while
> existing GS101 DTS files without power-domain children continue to
> validate cleanly.
>=20
> Signed-off-by: Andr=C3=A9 Draszik <andre.draszik@linaro.org>
> ---
>  .../bindings/soc/google/google,gs101-pmu.yaml      | 63 ++++++++++++++++=
++++++
>  1 file changed, 63 insertions(+)
>=20

My bot found errors running 'make DT_CHECKER_FLAGS=3D-m dt_binding_check'
on your patch (DT_CHECKER_FLAGS is new in v5.13):

yamllint warnings/errors:

dtschema/dtc warnings/errors:
Documentation/devicetree/bindings/soc/google/google,gs101-pmu.example.dtb: =
power-domain@1e00 (google,gs101-pd): samsung,dtzpc: {"$bytes":[255,255,255,=
255]} is not of types "null", "boolean", "integer", "array", "object"
	from schema $id: http://devicetree.org/schemas/dt-core.yaml

doc reference errors (make refcheckdocs):

See https://patchwork.kernel.org/project/devicetree/patch/20261226-b4-gs101=
-pmu-bindings-v9-3-838d7d490cd5@linaro.org

This check can fail if there are any dependencies. The base for a patch
series is generally the most recent rc1.

If you already ran 'make dt_binding_check' and didn't see the above
error(s), then make sure 'yamllint' is installed and dt-schema is up to
date:

pip3 install dtschema --upgrade

Please check and re-submit.


