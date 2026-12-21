Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 075F8606A333
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 07:36:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=R+UPGYxt;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z/aBv8or
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=w68qBdm0zQJHjlAAbY/pJi0pp1MobtRj1q+CwQwV2f8=; b=R+UPGYxtXfI2gp4tPg+3eSEn9D
	CAgNoETaxzGaA27Hf5m7XC1/DQqYOwLgvcrSmYrGUJvLyJqKz6wc8tnqPuH4x9b+HJpHy0ylCHckJ
	JqvvbLj7Ou8NRpJtELzzQPUwXitZeusbRo3F8Nqfs1YiU3DHIpfCDOfb/Mvnbz2ete4FNCE93A2d3
	ARPrQwvqSZpGSIWgijnBoI3Oz90hqFRegShDRKcWqgTofXv8aP1zEyFPatt/rB0HXvkWewquAuOCl
	ipo4tfGAA57dqH6dT65AvqL3x6F6yFBjzDzmlKhVNr7CX0Mmry1R4EuagMU4F7Y8B6ajNu/NGy6FF
	/1YGJGbw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfXwu-00000007LmW-1U6S;
	Mon, 21 Dec 2026 07:36:48 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfXwr-00000007LmD-3Lee
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 07:36:45 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 40D08447ED;
	Mon, 21 Dec 2026 07:36:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 781421F000E4;
	Mon, 21 Dec 2026 07:36:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797838605;
	bh=w68qBdm0zQJHjlAAbY/pJi0pp1MobtRj1q+CwQwV2f8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Z/aBv8orY6Rj3XCFe2/w5+gimtDveNgA4II0ClfHmBAIvGu/pP3MPhtG3sXZHYzqu
	 j8GsjPP0IQ4dUWz5686dKHERxOv+UZx4C2k2B4NZVQAbjj9rpx0mPk5bFcW2zRC0+0
	 dBHqNN7B6RKbsnPo6MxAiEiya2iszBWyxYoAQNZ8rRMpxRLMkWbmaiKTQL3yvvdglX
	 hLAHPToNke9V7QpqKVd3/hZ4+vSlEBwrpsPtZ80GgloNcWgQmyAQ6Hgxwcgr1PxSce
	 vDD3JS2QumCcud6kSBerPPzwhJS4chYw8LIO/pgthlo5FIxy5elDAyClyFlpH0nfyX
	 70j0st1tIyFJg==
Date: Mon, 21 Dec 2026 08:36:42 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Eric Chan <ericchancf@google.com>
Cc: linux-arm-kernel@lists.infradead.org, Rob Herring <robh@kernel.org>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	coresight@lists.linaro.org, Mike Leach <mike.leach@arm.com>, devicetree@vger.kernel.org, 
	Leo Yan <leo.yan@arm.com>, linux-kernel@vger.kernel.org, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Conor Dooley <conor+dt@kernel.org>, 
	Mathieu Poirier <mathieu.poirier@linaro.org>, James Clark <james.clark@linaro.org>
Subject: Re: [PATCH v2 1/3] dt-bindings: arm: coresight-tmc: Document ETS
 configuration
Message-ID: <20261221-complex-serpent-of-cubism-fccd88@quoll>
References: <20261215132233.3017967-1-ericchancf@google.com>
 <20261215132233.3017967-2-ericchancf@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261215132233.3017967-2-ericchancf@google.com>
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


On Tue, 15 Dec 2026 13:22:31 +0000, Eric Chan wrote:
> Document the Embedded Trace Streamer (ETS) configuration alongside ETB,
> ETF, and ETR in the Arm CoreSight TMC binding description. Like the
> other TMC configurations, ETS uses the existing arm,coresight-tmc
> compatible and is discovered from DEVID at probe time.
> 
> Signed-off-by: Eric Chan <ericchancf@google.com>
> ---
>  Documentation/devicetree/bindings/arm/arm,coresight-tmc.yaml | 5 +++--
>  1 file changed, 3 insertions(+), 2 deletions(-)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof





