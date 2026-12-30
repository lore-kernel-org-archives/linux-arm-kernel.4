Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 077E5606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 13:16:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PNi+ruTL;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zl/NrZgR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=r7TGyMeQjXyGcjJ+RXHIVVUvi8ZIO16FvZqB7flyQGY=; b=PNi+ruTLQL5tw4WaBcwSOeZNtD
	jweXHRwSlbJ9Ksq9o4vlbbe2Me1IyYQcKv7V/Xc/l1w7fbIKPeXPvLA4tsWBoHJgVMcn8GAvj6sJV
	uITKXzJdu3tT0Y/hvwIc4f2qlWew+2zauUTbeLQWUjoWbSholLLAnNRFq5Km7Q/C5h3ROwSHXoYGD
	7gdZbv6MY10pi3rQXiNhVIn+UUSOfBKHLPhXgRVBM9ILMkmUQ+VCnHJwBOYi+cw1/iIdpszobcmNo
	IFHpq9eYhkEUFQhV7PJ0ikwkmZbwQdec7OgD2aZNFuXAJ7ejhckzjRCp/+64oF1gm8OpMgxSqtI1H
	ZjZeHG1Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xitXc-00000005fxg-2cDr;
	Wed, 30 Dec 2026 13:16:32 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xitXa-00000005fxZ-43Dr
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 13:16:31 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1FFB161945;
	Wed, 30 Dec 2026 13:16:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 724C61F000DA;
	Wed, 30 Dec 2026 13:16:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798636589;
	bh=r7TGyMeQjXyGcjJ+RXHIVVUvi8ZIO16FvZqB7flyQGY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Zl/NrZgRowd5mbUUrGwDC+ujJMdhgyAk6JAFYH1eU/cGKDsmVESfdgdEKUsuiCc7t
	 XP4FTpk7DcYDBeuZieCspPY+3AWEVDBi8FJwr1FPx+h/9fZ+erSXOUWJLL0GDz6gYQ
	 oXWhBe98x9NAlXWAUKeCqa7K+WWCM6snFZrkoIS0Vlts5GcRDXbsRa52hKShSI/iC/
	 5OcyToqdzOIN4ArYo6EN2EY6h541PL+mm1euOwrrZ791ldPGks4j7xOFwxN8Y9Kcqv
	 GDvPpeUP4C+fybKbAPnuJ+CDWpIETYQZ8uZiWZt2IpO7cYPs/v7K94po0lr6WfrQKP
	 ShQTkN93IXxtg==
Date: Wed, 30 Dec 2026 07:16:28 -0600
From: Rob Herring <robh@kernel.org>
To: =?iso-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Alexey Klimov <alexey.klimov@linaro.org>,
	Ulf Hansson <ulfh@kernel.org>, linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v10 0/3] dt-bindings: soc: google: add GS101 DTZPC and
 PMU power-domain bindings
Message-ID: <20261230131628.GA3105846-robh@kernel.org>
References: <20261228-b4-gs101-pmu-bindings-v10-0-7147996543f4@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261228-b4-gs101-pmu-bindings-v10-0-7147996543f4@linaro.org>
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
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 28, 2026 at 04:46:25PM +0000, André Draszik wrote:
> Hi,
> 
> This series prepares the Google GS101 SoC DT bindings for power domain
> support:
> * add the Distributed TrustZone Protection Control (google,gs101-dtzpc)
>   binding,
> * split google,gs101-pmu out of samsung/exynos-pmu.yaml into its own
>   binding file, and
> * allow power-domain@ child nodes under google,gs101-pmu.
> 
> Dual-licensing request (patch 2):
> Patch 2 splits google,gs101-pmu out of GPL-2.0 exynos-pmu.yaml into a
> new google,gs101-pmu.yaml licensed under (GPL-2.0-only OR BSD-2-Clause)
> per DT binding guidelines. Krzysztof Kozlowski and Peter Griffin, please
> provide your Acked-by for dual-licensing the copied and moved lines
> (reboot-mode, syscon-poweroff, syscon-reboot,
> google,pmu-intr-gen-syscon, the reboot-mode pattern, and
> unevaluatedProperties).

I didn't look at the timing of these changes, but anything from Linaro 
can be dual licensed (unless Linaro's position has changed). Copyrights 
are generally tied to employers, not the individual authors.

Rob

