Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAAB5606A69D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 14:04:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XiFz+bqH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=uLnMC9I9je0dNI0MLnaX0SfrRLGqe3vIcfdRw4R/3rU=; b=XiFz+bqH6tnnBuecG7XNVIzBPT
	jh5YWdOVwOd+iA/26bG7169Cuj/2nnIiGkW5dtc3IZDGVaYsROuDCQ1Dma3+/6XfEEKy4KDVo31x3
	UzQF+2lkaWYNk3FUR6AhLwzpFJhTdDf06n11VUYZHW0nGTq2IRqBZmg9+4l0v/r/bAwWmcD6V6G93
	TK3Nyt1IwkSzQ6Dr/3Hf52cY4wBqnyM6oLxJZxpMgP5J6EavGd6pdHbl5JU4QvW+RIa4WRia8MwZh
	ra1PYlYFHwtgLI/0i2RZqz4GLK93EEW3CX4NBD6dhCRZJ+42VYc6QS8+H0KmcXaKtACVWrHkyDwoM
	gC4xw7Kg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiuHl-00000005pf6-1RWX;
	Wed, 30 Dec 2026 14:04:13 +0000
Received: from [64.106.246.77] (helo=mailsc.amlogic.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiuHj-00000005peV-0FAw;
	Wed, 30 Dec 2026 14:04:12 +0000
Received: from droid17-sz (10.28.11.139) by mailsc.amlogic.com (10.8.11.35)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 30 Dec
 2026 06:04:03 -0800
From: Cheng Li <cheng.li@amlogic.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
CC: <vkoul@kernel.org>, <neil.armstrong@linaro.org>, <mani@kernel.org>,
	<robh@kernel.org>, <krzk+dt@kernel.org>, <conor+dt@kernel.org>,
	<khilman@baylibre.com>, <jbrunet@baylibre.com>,
	<martin.blumenstingl@googlemail.com>, <maarten.lankhorst@linux.intel.com>,
	<mripard@kernel.org>, <tzimmermann@suse.de>, <airlied@gmail.com>,
	<simona@ffwll.ch>, <linux-phy@lists.infradead.org>,
	<devicetree@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<linux-amlogic@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	<dri-devel@lists.freedesktop.org>
Subject: Re: [PATCH v3 1/6] dt-bindings: phy: Add bindings for the Amlogic Meson CVBS DAC
Date: Wed, 30 Dec 2026 14:03:50 +0000
Message-ID: <20261230140350.1299809-1-cheng.li@amlogic.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230-imperial-delightful-seal-fef4ff@quoll>
References: <20261229-cvbs-community-v3-0-04e920cf14ea@amlogic.com> <20261229-cvbs-community-v3-1-04e920cf14ea@amlogic.com> <20261230-imperial-delightful-seal-fef4ff@quoll>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: mailsh.amlogic.com (10.18.11.5) To mailsc.amlogic.com
 (10.8.11.35)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_060411_096438_1C60440A 
X-CRM114-Status: GOOD (  10.81  )
X-Spam-Score: -1.1 (-)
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
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 30 Dec 2026 09:40:49 +0100, Krzysztof Kozlowski wrote:
> On Tue, Dec 29, 2026 at 08:50:34AM +0000, Cheng Li wrote:
> >   GXM reuses the GXL programming interface and is therefore described using
> >   the amlogic,meson-gxl-cvbs-dac compatible.
>
> Do not write schema in free form text.

Ack, I'll remove that sentence from description in v4 and express it in
compatible below.

> > properties:
> >   compatible:
> >     enum:
> >       - amlogic,meson8-cvbs-dac
> >       - amlogic,meson8b-cvbs-dac
> >       - amlogic,meson-gxbb-cvbs-dac
> >       - amlogic,meson-gxl-cvbs-dac
> >       - amlogic,meson-g12a-cvbs-dac
> >       - amlogic,meson-s4-cvbs-dac
>
> What happened with the fallback compatible? First you claim ALL of these
> were compatible. Now you claim NOTHING is compatible.

Sorry, I misread your v2 comment and dropped all fallbacks instead of
only removing the generic one. The register layouts and programming
differ between meson8, gxbb, gxl, g12a and s4, while gxm matches gxl
and meson8b matches meson8 in the driver. In v4 I'll use:

  compatible:
    oneOf:
      - enum:
          - amlogic,meson8-cvbs-dac
          - amlogic,meson-gxbb-cvbs-dac
          - amlogic,meson-gxl-cvbs-dac
          - amlogic,meson-g12a-cvbs-dac
          - amlogic,meson-s4-cvbs-dac
      - items:
          - const: amlogic,meson-gxm-cvbs-dac
          - const: amlogic,meson-gxl-cvbs-dac
      - items:
          - const: amlogic,meson8b-cvbs-dac
          - const: amlogic,meson8-cvbs-dac

> This is just confusing and with several comments unaddressed I am
> assuming you just send us slop.

Fair enough. I already dropped $nodename, trimmed the parent syscon
text, reduced to one example and updated the HHI sysctrl example in v3,
and ran dt_binding_check/CHECK_DTBS=y, though I missed the free-form
text and over-corrected the fallback compatible. I'll fix both and
wait for any other reviews before sending v4 next week.

Best regards,
Cheng Li

